
obj/user/fos_input:     file format elf32-i386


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
  800031:	e8 a5 00 00 00       	call   8000db <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{	
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 04 00 00    	sub    $0x418,%esp
	int i1=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int i2=0;
  800048:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char buff1[512];
	char buff2[512];


	atomic_readline("Please enter first number :", buff1);
  80004f:	83 ec 08             	sub    $0x8,%esp
  800052:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800058:	50                   	push   %eax
  800059:	68 e0 1f 80 00       	push   $0x801fe0
  80005e:	e8 91 0b 00 00       	call   800bf4 <atomic_readline>
  800063:	83 c4 10             	add    $0x10,%esp
	i1 = strtol(buff1, NULL, 10);
  800066:	83 ec 04             	sub    $0x4,%esp
  800069:	6a 0a                	push   $0xa
  80006b:	6a 00                	push   $0x0
  80006d:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800073:	50                   	push   %eax
  800074:	e8 93 10 00 00       	call   80110c <strtol>
  800079:	83 c4 10             	add    $0x10,%esp
  80007c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	//sleep
	env_sleep(2800);
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	68 f0 0a 00 00       	push   $0xaf0
  800087:	e8 f0 19 00 00       	call   801a7c <env_sleep>
  80008c:	83 c4 10             	add    $0x10,%esp

	atomic_readline("Please enter second number :", buff2);
  80008f:	83 ec 08             	sub    $0x8,%esp
  800092:	8d 85 f0 fb ff ff    	lea    -0x410(%ebp),%eax
  800098:	50                   	push   %eax
  800099:	68 fc 1f 80 00       	push   $0x801ffc
  80009e:	e8 51 0b 00 00       	call   800bf4 <atomic_readline>
  8000a3:	83 c4 10             	add    $0x10,%esp
	
	i2 = strtol(buff2, NULL, 10);
  8000a6:	83 ec 04             	sub    $0x4,%esp
  8000a9:	6a 0a                	push   $0xa
  8000ab:	6a 00                	push   $0x0
  8000ad:	8d 85 f0 fb ff ff    	lea    -0x410(%ebp),%eax
  8000b3:	50                   	push   %eax
  8000b4:	e8 53 10 00 00       	call   80110c <strtol>
  8000b9:	83 c4 10             	add    $0x10,%esp
  8000bc:	89 45 f0             	mov    %eax,-0x10(%ebp)

	atomic_cprintf("number 1 + number 2 = %d\n",i1+i2);
  8000bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c5:	01 d0                	add    %edx,%eax
  8000c7:	83 ec 08             	sub    $0x8,%esp
  8000ca:	50                   	push   %eax
  8000cb:	68 19 20 80 00       	push   $0x802019
  8000d0:	e8 b9 03 00 00       	call   80048e <atomic_cprintf>
  8000d5:	83 c4 10             	add    $0x10,%esp
	return;	
  8000d8:	90                   	nop
}
  8000d9:	c9                   	leave  
  8000da:	c3                   	ret    

008000db <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000db:	55                   	push   %ebp
  8000dc:	89 e5                	mov    %esp,%ebp
  8000de:	57                   	push   %edi
  8000df:	56                   	push   %esi
  8000e0:	53                   	push   %ebx
  8000e1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000e7:	e8 04 17 00 00       	call   8017f0 <sys_getenvindex>
  8000ec:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000ef:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000f2:	89 d0                	mov    %edx,%eax
  8000f4:	c1 e0 03             	shl    $0x3,%eax
  8000f7:	01 d0                	add    %edx,%eax
  8000f9:	c1 e0 07             	shl    $0x7,%eax
  8000fc:	01 d0                	add    %edx,%eax
  8000fe:	c1 e0 02             	shl    $0x2,%eax
  800101:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800106:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80010b:	a1 20 30 80 00       	mov    0x803020,%eax
  800110:	8a 40 18             	mov    0x18(%eax),%al
  800113:	84 c0                	test   %al,%al
  800115:	74 0d                	je     800124 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800117:	a1 20 30 80 00       	mov    0x803020,%eax
  80011c:	83 c0 18             	add    $0x18,%eax
  80011f:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800124:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800128:	7e 0a                	jle    800134 <libmain+0x59>
		binaryname = argv[0];
  80012a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80012d:	8b 00                	mov    (%eax),%eax
  80012f:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800134:	83 ec 08             	sub    $0x8,%esp
  800137:	ff 75 0c             	pushl  0xc(%ebp)
  80013a:	ff 75 08             	pushl  0x8(%ebp)
  80013d:	e8 f6 fe ff ff       	call   800038 <_main>
  800142:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800145:	a1 00 30 80 00       	mov    0x803000,%eax
  80014a:	85 c0                	test   %eax,%eax
  80014c:	0f 84 b8 01 00 00    	je     80030a <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800152:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800158:	bb 70 21 80 00       	mov    $0x802170,%ebx
  80015d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800162:	89 c7                	mov    %eax,%edi
  800164:	89 de                	mov    %ebx,%esi
  800166:	89 d1                	mov    %edx,%ecx
  800168:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80016a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800170:	b9 56 00 00 00       	mov    $0x56,%ecx
  800175:	b0 00                	mov    $0x0,%al
  800177:	89 d7                	mov    %edx,%edi
  800179:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80017b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800182:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800185:	83 ec 08             	sub    $0x8,%esp
  800188:	50                   	push   %eax
  800189:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80018f:	50                   	push   %eax
  800190:	e8 5b 18 00 00       	call   8019f0 <sys_utilities>
  800195:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800198:	e8 db 13 00 00       	call   801578 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80019d:	83 ec 0c             	sub    $0xc,%esp
  8001a0:	68 4c 20 80 00       	push   $0x80204c
  8001a5:	e8 72 02 00 00       	call   80041c <cprintf>
  8001aa:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b0:	85 c0                	test   %eax,%eax
  8001b2:	74 58                	je     80020c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001b4:	e8 55 18 00 00       	call   801a0e <sys_get_optimal_num_faults>
  8001b9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001bc:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001c2:	bb d4 21 80 00       	mov    $0x8021d4,%ebx
  8001c7:	ba 11 00 00 00       	mov    $0x11,%edx
  8001cc:	89 c7                	mov    %eax,%edi
  8001ce:	89 de                	mov    %ebx,%esi
  8001d0:	89 d1                	mov    %edx,%ecx
  8001d2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001d4:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001d7:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001dc:	b0 00                	mov    $0x0,%al
  8001de:	89 d7                	mov    %edx,%edi
  8001e0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001e2:	83 ec 08             	sub    $0x8,%esp
  8001e5:	ff 75 dc             	pushl  -0x24(%ebp)
  8001e8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ee:	50                   	push   %eax
  8001ef:	e8 fc 17 00 00       	call   8019f0 <sys_utilities>
  8001f4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001f7:	83 ec 08             	sub    $0x8,%esp
  8001fa:	ff 75 dc             	pushl  -0x24(%ebp)
  8001fd:	68 74 20 80 00       	push   $0x802074
  800202:	e8 15 02 00 00       	call   80041c <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
  80020a:	eb 59                	jmp    800265 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80020c:	a1 20 30 80 00       	mov    0x803020,%eax
  800211:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800217:	a1 20 30 80 00       	mov    0x803020,%eax
  80021c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800222:	83 ec 04             	sub    $0x4,%esp
  800225:	52                   	push   %edx
  800226:	50                   	push   %eax
  800227:	68 98 20 80 00       	push   $0x802098
  80022c:	e8 eb 01 00 00       	call   80041c <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800234:	a1 20 30 80 00       	mov    0x803020,%eax
  800239:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80023f:	a1 20 30 80 00       	mov    0x803020,%eax
  800244:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80024a:	a1 20 30 80 00       	mov    0x803020,%eax
  80024f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800255:	51                   	push   %ecx
  800256:	52                   	push   %edx
  800257:	50                   	push   %eax
  800258:	68 c0 20 80 00       	push   $0x8020c0
  80025d:	e8 ba 01 00 00       	call   80041c <cprintf>
  800262:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800265:	a1 20 30 80 00       	mov    0x803020,%eax
  80026a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800270:	83 ec 08             	sub    $0x8,%esp
  800273:	50                   	push   %eax
  800274:	68 18 21 80 00       	push   $0x802118
  800279:	e8 9e 01 00 00       	call   80041c <cprintf>
  80027e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	68 2c 21 80 00       	push   $0x80212c
  800289:	e8 8e 01 00 00       	call   80041c <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800291:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800298:	eb 29                	jmp    8002c3 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80029a:	a1 20 30 80 00       	mov    0x803020,%eax
  80029f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002a2:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002a8:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8002ac:	83 ec 04             	sub    $0x4,%esp
  8002af:	50                   	push   %eax
  8002b0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002b3:	68 43 21 80 00       	push   $0x802143
  8002b8:	e8 5f 01 00 00       	call   80041c <cprintf>
  8002bd:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002c0:	ff 45 e4             	incl   -0x1c(%ebp)
  8002c3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002c7:	7e d1                	jle    80029a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002c9:	83 ec 0c             	sub    $0xc,%esp
  8002cc:	68 52 21 80 00       	push   $0x802152
  8002d1:	e8 46 01 00 00       	call   80041c <cprintf>
  8002d6:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002d9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002de:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002e4:	83 ec 08             	sub    $0x8,%esp
  8002e7:	50                   	push   %eax
  8002e8:	68 56 21 80 00       	push   $0x802156
  8002ed:	e8 2a 01 00 00       	call   80041c <cprintf>
  8002f2:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002f5:	83 ec 0c             	sub    $0xc,%esp
  8002f8:	68 4c 20 80 00       	push   $0x80204c
  8002fd:	e8 1a 01 00 00       	call   80041c <cprintf>
  800302:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800305:	e8 88 12 00 00       	call   801592 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80030a:	e8 1f 00 00 00       	call   80032e <exit>
}
  80030f:	90                   	nop
  800310:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800313:	5b                   	pop    %ebx
  800314:	5e                   	pop    %esi
  800315:	5f                   	pop    %edi
  800316:	5d                   	pop    %ebp
  800317:	c3                   	ret    

00800318 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800318:	55                   	push   %ebp
  800319:	89 e5                	mov    %esp,%ebp
  80031b:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80031e:	83 ec 0c             	sub    $0xc,%esp
  800321:	6a 00                	push   $0x0
  800323:	e8 94 14 00 00       	call   8017bc <sys_destroy_env>
  800328:	83 c4 10             	add    $0x10,%esp
}
  80032b:	90                   	nop
  80032c:	c9                   	leave  
  80032d:	c3                   	ret    

0080032e <exit>:

void
exit(void)
{
  80032e:	55                   	push   %ebp
  80032f:	89 e5                	mov    %esp,%ebp
  800331:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800334:	e8 e9 14 00 00       	call   801822 <sys_exit_env>
}
  800339:	90                   	nop
  80033a:	c9                   	leave  
  80033b:	c3                   	ret    

0080033c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80033c:	55                   	push   %ebp
  80033d:	89 e5                	mov    %esp,%ebp
  80033f:	53                   	push   %ebx
  800340:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800343:	8b 45 0c             	mov    0xc(%ebp),%eax
  800346:	8b 00                	mov    (%eax),%eax
  800348:	8d 48 01             	lea    0x1(%eax),%ecx
  80034b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80034e:	89 0a                	mov    %ecx,(%edx)
  800350:	8b 55 08             	mov    0x8(%ebp),%edx
  800353:	88 d1                	mov    %dl,%cl
  800355:	8b 55 0c             	mov    0xc(%ebp),%edx
  800358:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80035c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80035f:	8b 00                	mov    (%eax),%eax
  800361:	3d ff 00 00 00       	cmp    $0xff,%eax
  800366:	75 30                	jne    800398 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800368:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  80036e:	a0 40 30 80 00       	mov    0x803040,%al
  800373:	0f b6 c0             	movzbl %al,%eax
  800376:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800379:	8b 09                	mov    (%ecx),%ecx
  80037b:	89 cb                	mov    %ecx,%ebx
  80037d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800380:	83 c1 08             	add    $0x8,%ecx
  800383:	52                   	push   %edx
  800384:	50                   	push   %eax
  800385:	53                   	push   %ebx
  800386:	51                   	push   %ecx
  800387:	e8 a8 11 00 00       	call   801534 <sys_cputs>
  80038c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80038f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800392:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800398:	8b 45 0c             	mov    0xc(%ebp),%eax
  80039b:	8b 40 04             	mov    0x4(%eax),%eax
  80039e:	8d 50 01             	lea    0x1(%eax),%edx
  8003a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a4:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003a7:	90                   	nop
  8003a8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003ab:	c9                   	leave  
  8003ac:	c3                   	ret    

008003ad <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003ad:	55                   	push   %ebp
  8003ae:	89 e5                	mov    %esp,%ebp
  8003b0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003b6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003bd:	00 00 00 
	b.cnt = 0;
  8003c0:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003c7:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003ca:	ff 75 0c             	pushl  0xc(%ebp)
  8003cd:	ff 75 08             	pushl  0x8(%ebp)
  8003d0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003d6:	50                   	push   %eax
  8003d7:	68 3c 03 80 00       	push   $0x80033c
  8003dc:	e8 5a 02 00 00       	call   80063b <vprintfmt>
  8003e1:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003e4:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8003ea:	a0 40 30 80 00       	mov    0x803040,%al
  8003ef:	0f b6 c0             	movzbl %al,%eax
  8003f2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003f8:	52                   	push   %edx
  8003f9:	50                   	push   %eax
  8003fa:	51                   	push   %ecx
  8003fb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800401:	83 c0 08             	add    $0x8,%eax
  800404:	50                   	push   %eax
  800405:	e8 2a 11 00 00       	call   801534 <sys_cputs>
  80040a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80040d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800414:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80041a:	c9                   	leave  
  80041b:	c3                   	ret    

0080041c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80041c:	55                   	push   %ebp
  80041d:	89 e5                	mov    %esp,%ebp
  80041f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800422:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800429:	8d 45 0c             	lea    0xc(%ebp),%eax
  80042c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80042f:	8b 45 08             	mov    0x8(%ebp),%eax
  800432:	83 ec 08             	sub    $0x8,%esp
  800435:	ff 75 f4             	pushl  -0xc(%ebp)
  800438:	50                   	push   %eax
  800439:	e8 6f ff ff ff       	call   8003ad <vcprintf>
  80043e:	83 c4 10             	add    $0x10,%esp
  800441:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800444:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800447:	c9                   	leave  
  800448:	c3                   	ret    

00800449 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800449:	55                   	push   %ebp
  80044a:	89 e5                	mov    %esp,%ebp
  80044c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80044f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800456:	8b 45 08             	mov    0x8(%ebp),%eax
  800459:	c1 e0 08             	shl    $0x8,%eax
  80045c:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  800461:	8d 45 0c             	lea    0xc(%ebp),%eax
  800464:	83 c0 04             	add    $0x4,%eax
  800467:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80046a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046d:	83 ec 08             	sub    $0x8,%esp
  800470:	ff 75 f4             	pushl  -0xc(%ebp)
  800473:	50                   	push   %eax
  800474:	e8 34 ff ff ff       	call   8003ad <vcprintf>
  800479:	83 c4 10             	add    $0x10,%esp
  80047c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80047f:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800486:	07 00 00 

	return cnt;
  800489:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80048c:	c9                   	leave  
  80048d:	c3                   	ret    

0080048e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80048e:	55                   	push   %ebp
  80048f:	89 e5                	mov    %esp,%ebp
  800491:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800494:	e8 df 10 00 00       	call   801578 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800499:	8d 45 0c             	lea    0xc(%ebp),%eax
  80049c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80049f:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a2:	83 ec 08             	sub    $0x8,%esp
  8004a5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a8:	50                   	push   %eax
  8004a9:	e8 ff fe ff ff       	call   8003ad <vcprintf>
  8004ae:	83 c4 10             	add    $0x10,%esp
  8004b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004b4:	e8 d9 10 00 00       	call   801592 <sys_unlock_cons>
	return cnt;
  8004b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004bc:	c9                   	leave  
  8004bd:	c3                   	ret    

008004be <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004be:	55                   	push   %ebp
  8004bf:	89 e5                	mov    %esp,%ebp
  8004c1:	53                   	push   %ebx
  8004c2:	83 ec 14             	sub    $0x14,%esp
  8004c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8004c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8004ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004d1:	8b 45 18             	mov    0x18(%ebp),%eax
  8004d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8004d9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004dc:	77 55                	ja     800533 <printnum+0x75>
  8004de:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004e1:	72 05                	jb     8004e8 <printnum+0x2a>
  8004e3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004e6:	77 4b                	ja     800533 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004e8:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004eb:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004ee:	8b 45 18             	mov    0x18(%ebp),%eax
  8004f1:	ba 00 00 00 00       	mov    $0x0,%edx
  8004f6:	52                   	push   %edx
  8004f7:	50                   	push   %eax
  8004f8:	ff 75 f4             	pushl  -0xc(%ebp)
  8004fb:	ff 75 f0             	pushl  -0x10(%ebp)
  8004fe:	e8 69 18 00 00       	call   801d6c <__udivdi3>
  800503:	83 c4 10             	add    $0x10,%esp
  800506:	83 ec 04             	sub    $0x4,%esp
  800509:	ff 75 20             	pushl  0x20(%ebp)
  80050c:	53                   	push   %ebx
  80050d:	ff 75 18             	pushl  0x18(%ebp)
  800510:	52                   	push   %edx
  800511:	50                   	push   %eax
  800512:	ff 75 0c             	pushl  0xc(%ebp)
  800515:	ff 75 08             	pushl  0x8(%ebp)
  800518:	e8 a1 ff ff ff       	call   8004be <printnum>
  80051d:	83 c4 20             	add    $0x20,%esp
  800520:	eb 1a                	jmp    80053c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800522:	83 ec 08             	sub    $0x8,%esp
  800525:	ff 75 0c             	pushl  0xc(%ebp)
  800528:	ff 75 20             	pushl  0x20(%ebp)
  80052b:	8b 45 08             	mov    0x8(%ebp),%eax
  80052e:	ff d0                	call   *%eax
  800530:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800533:	ff 4d 1c             	decl   0x1c(%ebp)
  800536:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80053a:	7f e6                	jg     800522 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80053c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80053f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800544:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800547:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80054a:	53                   	push   %ebx
  80054b:	51                   	push   %ecx
  80054c:	52                   	push   %edx
  80054d:	50                   	push   %eax
  80054e:	e8 29 19 00 00       	call   801e7c <__umoddi3>
  800553:	83 c4 10             	add    $0x10,%esp
  800556:	05 54 24 80 00       	add    $0x802454,%eax
  80055b:	8a 00                	mov    (%eax),%al
  80055d:	0f be c0             	movsbl %al,%eax
  800560:	83 ec 08             	sub    $0x8,%esp
  800563:	ff 75 0c             	pushl  0xc(%ebp)
  800566:	50                   	push   %eax
  800567:	8b 45 08             	mov    0x8(%ebp),%eax
  80056a:	ff d0                	call   *%eax
  80056c:	83 c4 10             	add    $0x10,%esp
}
  80056f:	90                   	nop
  800570:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800573:	c9                   	leave  
  800574:	c3                   	ret    

00800575 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800575:	55                   	push   %ebp
  800576:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800578:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80057c:	7e 1c                	jle    80059a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80057e:	8b 45 08             	mov    0x8(%ebp),%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	8d 50 08             	lea    0x8(%eax),%edx
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	89 10                	mov    %edx,(%eax)
  80058b:	8b 45 08             	mov    0x8(%ebp),%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	83 e8 08             	sub    $0x8,%eax
  800593:	8b 50 04             	mov    0x4(%eax),%edx
  800596:	8b 00                	mov    (%eax),%eax
  800598:	eb 40                	jmp    8005da <getuint+0x65>
	else if (lflag)
  80059a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80059e:	74 1e                	je     8005be <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	8d 50 04             	lea    0x4(%eax),%edx
  8005a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ab:	89 10                	mov    %edx,(%eax)
  8005ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b0:	8b 00                	mov    (%eax),%eax
  8005b2:	83 e8 04             	sub    $0x4,%eax
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	ba 00 00 00 00       	mov    $0x0,%edx
  8005bc:	eb 1c                	jmp    8005da <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005be:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c1:	8b 00                	mov    (%eax),%eax
  8005c3:	8d 50 04             	lea    0x4(%eax),%edx
  8005c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c9:	89 10                	mov    %edx,(%eax)
  8005cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ce:	8b 00                	mov    (%eax),%eax
  8005d0:	83 e8 04             	sub    $0x4,%eax
  8005d3:	8b 00                	mov    (%eax),%eax
  8005d5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005da:	5d                   	pop    %ebp
  8005db:	c3                   	ret    

008005dc <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005dc:	55                   	push   %ebp
  8005dd:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005df:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005e3:	7e 1c                	jle    800601 <getint+0x25>
		return va_arg(*ap, long long);
  8005e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e8:	8b 00                	mov    (%eax),%eax
  8005ea:	8d 50 08             	lea    0x8(%eax),%edx
  8005ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f0:	89 10                	mov    %edx,(%eax)
  8005f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f5:	8b 00                	mov    (%eax),%eax
  8005f7:	83 e8 08             	sub    $0x8,%eax
  8005fa:	8b 50 04             	mov    0x4(%eax),%edx
  8005fd:	8b 00                	mov    (%eax),%eax
  8005ff:	eb 38                	jmp    800639 <getint+0x5d>
	else if (lflag)
  800601:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800605:	74 1a                	je     800621 <getint+0x45>
		return va_arg(*ap, long);
  800607:	8b 45 08             	mov    0x8(%ebp),%eax
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	8d 50 04             	lea    0x4(%eax),%edx
  80060f:	8b 45 08             	mov    0x8(%ebp),%eax
  800612:	89 10                	mov    %edx,(%eax)
  800614:	8b 45 08             	mov    0x8(%ebp),%eax
  800617:	8b 00                	mov    (%eax),%eax
  800619:	83 e8 04             	sub    $0x4,%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	99                   	cltd   
  80061f:	eb 18                	jmp    800639 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	8b 00                	mov    (%eax),%eax
  800626:	8d 50 04             	lea    0x4(%eax),%edx
  800629:	8b 45 08             	mov    0x8(%ebp),%eax
  80062c:	89 10                	mov    %edx,(%eax)
  80062e:	8b 45 08             	mov    0x8(%ebp),%eax
  800631:	8b 00                	mov    (%eax),%eax
  800633:	83 e8 04             	sub    $0x4,%eax
  800636:	8b 00                	mov    (%eax),%eax
  800638:	99                   	cltd   
}
  800639:	5d                   	pop    %ebp
  80063a:	c3                   	ret    

0080063b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80063b:	55                   	push   %ebp
  80063c:	89 e5                	mov    %esp,%ebp
  80063e:	56                   	push   %esi
  80063f:	53                   	push   %ebx
  800640:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800643:	eb 17                	jmp    80065c <vprintfmt+0x21>
			if (ch == '\0')
  800645:	85 db                	test   %ebx,%ebx
  800647:	0f 84 c1 03 00 00    	je     800a0e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80064d:	83 ec 08             	sub    $0x8,%esp
  800650:	ff 75 0c             	pushl  0xc(%ebp)
  800653:	53                   	push   %ebx
  800654:	8b 45 08             	mov    0x8(%ebp),%eax
  800657:	ff d0                	call   *%eax
  800659:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80065c:	8b 45 10             	mov    0x10(%ebp),%eax
  80065f:	8d 50 01             	lea    0x1(%eax),%edx
  800662:	89 55 10             	mov    %edx,0x10(%ebp)
  800665:	8a 00                	mov    (%eax),%al
  800667:	0f b6 d8             	movzbl %al,%ebx
  80066a:	83 fb 25             	cmp    $0x25,%ebx
  80066d:	75 d6                	jne    800645 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80066f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800673:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80067a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800681:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800688:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80068f:	8b 45 10             	mov    0x10(%ebp),%eax
  800692:	8d 50 01             	lea    0x1(%eax),%edx
  800695:	89 55 10             	mov    %edx,0x10(%ebp)
  800698:	8a 00                	mov    (%eax),%al
  80069a:	0f b6 d8             	movzbl %al,%ebx
  80069d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006a0:	83 f8 5b             	cmp    $0x5b,%eax
  8006a3:	0f 87 3d 03 00 00    	ja     8009e6 <vprintfmt+0x3ab>
  8006a9:	8b 04 85 78 24 80 00 	mov    0x802478(,%eax,4),%eax
  8006b0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006b2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006b6:	eb d7                	jmp    80068f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006b8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006bc:	eb d1                	jmp    80068f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006be:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006c5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006c8:	89 d0                	mov    %edx,%eax
  8006ca:	c1 e0 02             	shl    $0x2,%eax
  8006cd:	01 d0                	add    %edx,%eax
  8006cf:	01 c0                	add    %eax,%eax
  8006d1:	01 d8                	add    %ebx,%eax
  8006d3:	83 e8 30             	sub    $0x30,%eax
  8006d6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8006dc:	8a 00                	mov    (%eax),%al
  8006de:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006e1:	83 fb 2f             	cmp    $0x2f,%ebx
  8006e4:	7e 3e                	jle    800724 <vprintfmt+0xe9>
  8006e6:	83 fb 39             	cmp    $0x39,%ebx
  8006e9:	7f 39                	jg     800724 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006eb:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006ee:	eb d5                	jmp    8006c5 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8006f3:	83 c0 04             	add    $0x4,%eax
  8006f6:	89 45 14             	mov    %eax,0x14(%ebp)
  8006f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8006fc:	83 e8 04             	sub    $0x4,%eax
  8006ff:	8b 00                	mov    (%eax),%eax
  800701:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800704:	eb 1f                	jmp    800725 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800706:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80070a:	79 83                	jns    80068f <vprintfmt+0x54>
				width = 0;
  80070c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800713:	e9 77 ff ff ff       	jmp    80068f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800718:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80071f:	e9 6b ff ff ff       	jmp    80068f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800724:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800725:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800729:	0f 89 60 ff ff ff    	jns    80068f <vprintfmt+0x54>
				width = precision, precision = -1;
  80072f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800732:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800735:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80073c:	e9 4e ff ff ff       	jmp    80068f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800741:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800744:	e9 46 ff ff ff       	jmp    80068f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800749:	8b 45 14             	mov    0x14(%ebp),%eax
  80074c:	83 c0 04             	add    $0x4,%eax
  80074f:	89 45 14             	mov    %eax,0x14(%ebp)
  800752:	8b 45 14             	mov    0x14(%ebp),%eax
  800755:	83 e8 04             	sub    $0x4,%eax
  800758:	8b 00                	mov    (%eax),%eax
  80075a:	83 ec 08             	sub    $0x8,%esp
  80075d:	ff 75 0c             	pushl  0xc(%ebp)
  800760:	50                   	push   %eax
  800761:	8b 45 08             	mov    0x8(%ebp),%eax
  800764:	ff d0                	call   *%eax
  800766:	83 c4 10             	add    $0x10,%esp
			break;
  800769:	e9 9b 02 00 00       	jmp    800a09 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80076e:	8b 45 14             	mov    0x14(%ebp),%eax
  800771:	83 c0 04             	add    $0x4,%eax
  800774:	89 45 14             	mov    %eax,0x14(%ebp)
  800777:	8b 45 14             	mov    0x14(%ebp),%eax
  80077a:	83 e8 04             	sub    $0x4,%eax
  80077d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80077f:	85 db                	test   %ebx,%ebx
  800781:	79 02                	jns    800785 <vprintfmt+0x14a>
				err = -err;
  800783:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800785:	83 fb 64             	cmp    $0x64,%ebx
  800788:	7f 0b                	jg     800795 <vprintfmt+0x15a>
  80078a:	8b 34 9d c0 22 80 00 	mov    0x8022c0(,%ebx,4),%esi
  800791:	85 f6                	test   %esi,%esi
  800793:	75 19                	jne    8007ae <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800795:	53                   	push   %ebx
  800796:	68 65 24 80 00       	push   $0x802465
  80079b:	ff 75 0c             	pushl  0xc(%ebp)
  80079e:	ff 75 08             	pushl  0x8(%ebp)
  8007a1:	e8 70 02 00 00       	call   800a16 <printfmt>
  8007a6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007a9:	e9 5b 02 00 00       	jmp    800a09 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007ae:	56                   	push   %esi
  8007af:	68 6e 24 80 00       	push   $0x80246e
  8007b4:	ff 75 0c             	pushl  0xc(%ebp)
  8007b7:	ff 75 08             	pushl  0x8(%ebp)
  8007ba:	e8 57 02 00 00       	call   800a16 <printfmt>
  8007bf:	83 c4 10             	add    $0x10,%esp
			break;
  8007c2:	e9 42 02 00 00       	jmp    800a09 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ca:	83 c0 04             	add    $0x4,%eax
  8007cd:	89 45 14             	mov    %eax,0x14(%ebp)
  8007d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d3:	83 e8 04             	sub    $0x4,%eax
  8007d6:	8b 30                	mov    (%eax),%esi
  8007d8:	85 f6                	test   %esi,%esi
  8007da:	75 05                	jne    8007e1 <vprintfmt+0x1a6>
				p = "(null)";
  8007dc:	be 71 24 80 00       	mov    $0x802471,%esi
			if (width > 0 && padc != '-')
  8007e1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007e5:	7e 6d                	jle    800854 <vprintfmt+0x219>
  8007e7:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007eb:	74 67                	je     800854 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007f0:	83 ec 08             	sub    $0x8,%esp
  8007f3:	50                   	push   %eax
  8007f4:	56                   	push   %esi
  8007f5:	e8 26 05 00 00       	call   800d20 <strnlen>
  8007fa:	83 c4 10             	add    $0x10,%esp
  8007fd:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800800:	eb 16                	jmp    800818 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800802:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800806:	83 ec 08             	sub    $0x8,%esp
  800809:	ff 75 0c             	pushl  0xc(%ebp)
  80080c:	50                   	push   %eax
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	ff d0                	call   *%eax
  800812:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800815:	ff 4d e4             	decl   -0x1c(%ebp)
  800818:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081c:	7f e4                	jg     800802 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80081e:	eb 34                	jmp    800854 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800820:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800824:	74 1c                	je     800842 <vprintfmt+0x207>
  800826:	83 fb 1f             	cmp    $0x1f,%ebx
  800829:	7e 05                	jle    800830 <vprintfmt+0x1f5>
  80082b:	83 fb 7e             	cmp    $0x7e,%ebx
  80082e:	7e 12                	jle    800842 <vprintfmt+0x207>
					putch('?', putdat);
  800830:	83 ec 08             	sub    $0x8,%esp
  800833:	ff 75 0c             	pushl  0xc(%ebp)
  800836:	6a 3f                	push   $0x3f
  800838:	8b 45 08             	mov    0x8(%ebp),%eax
  80083b:	ff d0                	call   *%eax
  80083d:	83 c4 10             	add    $0x10,%esp
  800840:	eb 0f                	jmp    800851 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	ff 75 0c             	pushl  0xc(%ebp)
  800848:	53                   	push   %ebx
  800849:	8b 45 08             	mov    0x8(%ebp),%eax
  80084c:	ff d0                	call   *%eax
  80084e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800851:	ff 4d e4             	decl   -0x1c(%ebp)
  800854:	89 f0                	mov    %esi,%eax
  800856:	8d 70 01             	lea    0x1(%eax),%esi
  800859:	8a 00                	mov    (%eax),%al
  80085b:	0f be d8             	movsbl %al,%ebx
  80085e:	85 db                	test   %ebx,%ebx
  800860:	74 24                	je     800886 <vprintfmt+0x24b>
  800862:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800866:	78 b8                	js     800820 <vprintfmt+0x1e5>
  800868:	ff 4d e0             	decl   -0x20(%ebp)
  80086b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80086f:	79 af                	jns    800820 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800871:	eb 13                	jmp    800886 <vprintfmt+0x24b>
				putch(' ', putdat);
  800873:	83 ec 08             	sub    $0x8,%esp
  800876:	ff 75 0c             	pushl  0xc(%ebp)
  800879:	6a 20                	push   $0x20
  80087b:	8b 45 08             	mov    0x8(%ebp),%eax
  80087e:	ff d0                	call   *%eax
  800880:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800883:	ff 4d e4             	decl   -0x1c(%ebp)
  800886:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80088a:	7f e7                	jg     800873 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80088c:	e9 78 01 00 00       	jmp    800a09 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800891:	83 ec 08             	sub    $0x8,%esp
  800894:	ff 75 e8             	pushl  -0x18(%ebp)
  800897:	8d 45 14             	lea    0x14(%ebp),%eax
  80089a:	50                   	push   %eax
  80089b:	e8 3c fd ff ff       	call   8005dc <getint>
  8008a0:	83 c4 10             	add    $0x10,%esp
  8008a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008af:	85 d2                	test   %edx,%edx
  8008b1:	79 23                	jns    8008d6 <vprintfmt+0x29b>
				putch('-', putdat);
  8008b3:	83 ec 08             	sub    $0x8,%esp
  8008b6:	ff 75 0c             	pushl  0xc(%ebp)
  8008b9:	6a 2d                	push   $0x2d
  8008bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008be:	ff d0                	call   *%eax
  8008c0:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008c9:	f7 d8                	neg    %eax
  8008cb:	83 d2 00             	adc    $0x0,%edx
  8008ce:	f7 da                	neg    %edx
  8008d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008d6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008dd:	e9 bc 00 00 00       	jmp    80099e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008e2:	83 ec 08             	sub    $0x8,%esp
  8008e5:	ff 75 e8             	pushl  -0x18(%ebp)
  8008e8:	8d 45 14             	lea    0x14(%ebp),%eax
  8008eb:	50                   	push   %eax
  8008ec:	e8 84 fc ff ff       	call   800575 <getuint>
  8008f1:	83 c4 10             	add    $0x10,%esp
  8008f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008f7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008fa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800901:	e9 98 00 00 00       	jmp    80099e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800906:	83 ec 08             	sub    $0x8,%esp
  800909:	ff 75 0c             	pushl  0xc(%ebp)
  80090c:	6a 58                	push   $0x58
  80090e:	8b 45 08             	mov    0x8(%ebp),%eax
  800911:	ff d0                	call   *%eax
  800913:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800916:	83 ec 08             	sub    $0x8,%esp
  800919:	ff 75 0c             	pushl  0xc(%ebp)
  80091c:	6a 58                	push   $0x58
  80091e:	8b 45 08             	mov    0x8(%ebp),%eax
  800921:	ff d0                	call   *%eax
  800923:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800926:	83 ec 08             	sub    $0x8,%esp
  800929:	ff 75 0c             	pushl  0xc(%ebp)
  80092c:	6a 58                	push   $0x58
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	ff d0                	call   *%eax
  800933:	83 c4 10             	add    $0x10,%esp
			break;
  800936:	e9 ce 00 00 00       	jmp    800a09 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80093b:	83 ec 08             	sub    $0x8,%esp
  80093e:	ff 75 0c             	pushl  0xc(%ebp)
  800941:	6a 30                	push   $0x30
  800943:	8b 45 08             	mov    0x8(%ebp),%eax
  800946:	ff d0                	call   *%eax
  800948:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80094b:	83 ec 08             	sub    $0x8,%esp
  80094e:	ff 75 0c             	pushl  0xc(%ebp)
  800951:	6a 78                	push   $0x78
  800953:	8b 45 08             	mov    0x8(%ebp),%eax
  800956:	ff d0                	call   *%eax
  800958:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80095b:	8b 45 14             	mov    0x14(%ebp),%eax
  80095e:	83 c0 04             	add    $0x4,%eax
  800961:	89 45 14             	mov    %eax,0x14(%ebp)
  800964:	8b 45 14             	mov    0x14(%ebp),%eax
  800967:	83 e8 04             	sub    $0x4,%eax
  80096a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80096c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80096f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800976:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80097d:	eb 1f                	jmp    80099e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80097f:	83 ec 08             	sub    $0x8,%esp
  800982:	ff 75 e8             	pushl  -0x18(%ebp)
  800985:	8d 45 14             	lea    0x14(%ebp),%eax
  800988:	50                   	push   %eax
  800989:	e8 e7 fb ff ff       	call   800575 <getuint>
  80098e:	83 c4 10             	add    $0x10,%esp
  800991:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800994:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800997:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80099e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009a5:	83 ec 04             	sub    $0x4,%esp
  8009a8:	52                   	push   %edx
  8009a9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009ac:	50                   	push   %eax
  8009ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8009b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8009b3:	ff 75 0c             	pushl  0xc(%ebp)
  8009b6:	ff 75 08             	pushl  0x8(%ebp)
  8009b9:	e8 00 fb ff ff       	call   8004be <printnum>
  8009be:	83 c4 20             	add    $0x20,%esp
			break;
  8009c1:	eb 46                	jmp    800a09 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009c3:	83 ec 08             	sub    $0x8,%esp
  8009c6:	ff 75 0c             	pushl  0xc(%ebp)
  8009c9:	53                   	push   %ebx
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	ff d0                	call   *%eax
  8009cf:	83 c4 10             	add    $0x10,%esp
			break;
  8009d2:	eb 35                	jmp    800a09 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009d4:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009db:	eb 2c                	jmp    800a09 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009dd:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009e4:	eb 23                	jmp    800a09 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009e6:	83 ec 08             	sub    $0x8,%esp
  8009e9:	ff 75 0c             	pushl  0xc(%ebp)
  8009ec:	6a 25                	push   $0x25
  8009ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f1:	ff d0                	call   *%eax
  8009f3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009f6:	ff 4d 10             	decl   0x10(%ebp)
  8009f9:	eb 03                	jmp    8009fe <vprintfmt+0x3c3>
  8009fb:	ff 4d 10             	decl   0x10(%ebp)
  8009fe:	8b 45 10             	mov    0x10(%ebp),%eax
  800a01:	48                   	dec    %eax
  800a02:	8a 00                	mov    (%eax),%al
  800a04:	3c 25                	cmp    $0x25,%al
  800a06:	75 f3                	jne    8009fb <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a08:	90                   	nop
		}
	}
  800a09:	e9 35 fc ff ff       	jmp    800643 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a0e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a0f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a12:	5b                   	pop    %ebx
  800a13:	5e                   	pop    %esi
  800a14:	5d                   	pop    %ebp
  800a15:	c3                   	ret    

00800a16 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a16:	55                   	push   %ebp
  800a17:	89 e5                	mov    %esp,%ebp
  800a19:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a1c:	8d 45 10             	lea    0x10(%ebp),%eax
  800a1f:	83 c0 04             	add    $0x4,%eax
  800a22:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a25:	8b 45 10             	mov    0x10(%ebp),%eax
  800a28:	ff 75 f4             	pushl  -0xc(%ebp)
  800a2b:	50                   	push   %eax
  800a2c:	ff 75 0c             	pushl  0xc(%ebp)
  800a2f:	ff 75 08             	pushl  0x8(%ebp)
  800a32:	e8 04 fc ff ff       	call   80063b <vprintfmt>
  800a37:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a3a:	90                   	nop
  800a3b:	c9                   	leave  
  800a3c:	c3                   	ret    

00800a3d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a3d:	55                   	push   %ebp
  800a3e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a43:	8b 40 08             	mov    0x8(%eax),%eax
  800a46:	8d 50 01             	lea    0x1(%eax),%edx
  800a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a52:	8b 10                	mov    (%eax),%edx
  800a54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a57:	8b 40 04             	mov    0x4(%eax),%eax
  800a5a:	39 c2                	cmp    %eax,%edx
  800a5c:	73 12                	jae    800a70 <sprintputch+0x33>
		*b->buf++ = ch;
  800a5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a61:	8b 00                	mov    (%eax),%eax
  800a63:	8d 48 01             	lea    0x1(%eax),%ecx
  800a66:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a69:	89 0a                	mov    %ecx,(%edx)
  800a6b:	8b 55 08             	mov    0x8(%ebp),%edx
  800a6e:	88 10                	mov    %dl,(%eax)
}
  800a70:	90                   	nop
  800a71:	5d                   	pop    %ebp
  800a72:	c3                   	ret    

00800a73 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a73:	55                   	push   %ebp
  800a74:	89 e5                	mov    %esp,%ebp
  800a76:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a79:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a82:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a85:	8b 45 08             	mov    0x8(%ebp),%eax
  800a88:	01 d0                	add    %edx,%eax
  800a8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a8d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a94:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a98:	74 06                	je     800aa0 <vsnprintf+0x2d>
  800a9a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a9e:	7f 07                	jg     800aa7 <vsnprintf+0x34>
		return -E_INVAL;
  800aa0:	b8 03 00 00 00       	mov    $0x3,%eax
  800aa5:	eb 20                	jmp    800ac7 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800aa7:	ff 75 14             	pushl  0x14(%ebp)
  800aaa:	ff 75 10             	pushl  0x10(%ebp)
  800aad:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ab0:	50                   	push   %eax
  800ab1:	68 3d 0a 80 00       	push   $0x800a3d
  800ab6:	e8 80 fb ff ff       	call   80063b <vprintfmt>
  800abb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800abe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ac1:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ac4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ac7:	c9                   	leave  
  800ac8:	c3                   	ret    

00800ac9 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ac9:	55                   	push   %ebp
  800aca:	89 e5                	mov    %esp,%ebp
  800acc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800acf:	8d 45 10             	lea    0x10(%ebp),%eax
  800ad2:	83 c0 04             	add    $0x4,%eax
  800ad5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ad8:	8b 45 10             	mov    0x10(%ebp),%eax
  800adb:	ff 75 f4             	pushl  -0xc(%ebp)
  800ade:	50                   	push   %eax
  800adf:	ff 75 0c             	pushl  0xc(%ebp)
  800ae2:	ff 75 08             	pushl  0x8(%ebp)
  800ae5:	e8 89 ff ff ff       	call   800a73 <vsnprintf>
  800aea:	83 c4 10             	add    $0x10,%esp
  800aed:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800af0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800af3:	c9                   	leave  
  800af4:	c3                   	ret    

00800af5 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800af5:	55                   	push   %ebp
  800af6:	89 e5                	mov    %esp,%ebp
  800af8:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800afb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aff:	74 13                	je     800b14 <readline+0x1f>
		cprintf("%s", prompt);
  800b01:	83 ec 08             	sub    $0x8,%esp
  800b04:	ff 75 08             	pushl  0x8(%ebp)
  800b07:	68 e8 25 80 00       	push   $0x8025e8
  800b0c:	e8 0b f9 ff ff       	call   80041c <cprintf>
  800b11:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800b14:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800b1b:	83 ec 0c             	sub    $0xc,%esp
  800b1e:	6a 00                	push   $0x0
  800b20:	e8 4d 10 00 00       	call   801b72 <iscons>
  800b25:	83 c4 10             	add    $0x10,%esp
  800b28:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800b2b:	e8 29 10 00 00       	call   801b59 <getchar>
  800b30:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800b33:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b37:	79 22                	jns    800b5b <readline+0x66>
			if (c != -E_EOF)
  800b39:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800b3d:	0f 84 ad 00 00 00    	je     800bf0 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800b43:	83 ec 08             	sub    $0x8,%esp
  800b46:	ff 75 ec             	pushl  -0x14(%ebp)
  800b49:	68 eb 25 80 00       	push   $0x8025eb
  800b4e:	e8 c9 f8 ff ff       	call   80041c <cprintf>
  800b53:	83 c4 10             	add    $0x10,%esp
			break;
  800b56:	e9 95 00 00 00       	jmp    800bf0 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800b5b:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800b5f:	7e 34                	jle    800b95 <readline+0xa0>
  800b61:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800b68:	7f 2b                	jg     800b95 <readline+0xa0>
			if (echoing)
  800b6a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b6e:	74 0e                	je     800b7e <readline+0x89>
				cputchar(c);
  800b70:	83 ec 0c             	sub    $0xc,%esp
  800b73:	ff 75 ec             	pushl  -0x14(%ebp)
  800b76:	e8 bf 0f 00 00       	call   801b3a <cputchar>
  800b7b:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800b7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b81:	8d 50 01             	lea    0x1(%eax),%edx
  800b84:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800b87:	89 c2                	mov    %eax,%edx
  800b89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b8c:	01 d0                	add    %edx,%eax
  800b8e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800b91:	88 10                	mov    %dl,(%eax)
  800b93:	eb 56                	jmp    800beb <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800b95:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800b99:	75 1f                	jne    800bba <readline+0xc5>
  800b9b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800b9f:	7e 19                	jle    800bba <readline+0xc5>
			if (echoing)
  800ba1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ba5:	74 0e                	je     800bb5 <readline+0xc0>
				cputchar(c);
  800ba7:	83 ec 0c             	sub    $0xc,%esp
  800baa:	ff 75 ec             	pushl  -0x14(%ebp)
  800bad:	e8 88 0f 00 00       	call   801b3a <cputchar>
  800bb2:	83 c4 10             	add    $0x10,%esp

			i--;
  800bb5:	ff 4d f4             	decl   -0xc(%ebp)
  800bb8:	eb 31                	jmp    800beb <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800bba:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800bbe:	74 0a                	je     800bca <readline+0xd5>
  800bc0:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800bc4:	0f 85 61 ff ff ff    	jne    800b2b <readline+0x36>
			if (echoing)
  800bca:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bce:	74 0e                	je     800bde <readline+0xe9>
				cputchar(c);
  800bd0:	83 ec 0c             	sub    $0xc,%esp
  800bd3:	ff 75 ec             	pushl  -0x14(%ebp)
  800bd6:	e8 5f 0f 00 00       	call   801b3a <cputchar>
  800bdb:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800bde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800be1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be4:	01 d0                	add    %edx,%eax
  800be6:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800be9:	eb 06                	jmp    800bf1 <readline+0xfc>
		}
	}
  800beb:	e9 3b ff ff ff       	jmp    800b2b <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800bf0:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800bf1:	90                   	nop
  800bf2:	c9                   	leave  
  800bf3:	c3                   	ret    

00800bf4 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800bf4:	55                   	push   %ebp
  800bf5:	89 e5                	mov    %esp,%ebp
  800bf7:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800bfa:	e8 79 09 00 00       	call   801578 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800bff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c03:	74 13                	je     800c18 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800c05:	83 ec 08             	sub    $0x8,%esp
  800c08:	ff 75 08             	pushl  0x8(%ebp)
  800c0b:	68 e8 25 80 00       	push   $0x8025e8
  800c10:	e8 07 f8 ff ff       	call   80041c <cprintf>
  800c15:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800c18:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800c1f:	83 ec 0c             	sub    $0xc,%esp
  800c22:	6a 00                	push   $0x0
  800c24:	e8 49 0f 00 00       	call   801b72 <iscons>
  800c29:	83 c4 10             	add    $0x10,%esp
  800c2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800c2f:	e8 25 0f 00 00       	call   801b59 <getchar>
  800c34:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800c37:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c3b:	79 22                	jns    800c5f <atomic_readline+0x6b>
				if (c != -E_EOF)
  800c3d:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c41:	0f 84 ad 00 00 00    	je     800cf4 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800c47:	83 ec 08             	sub    $0x8,%esp
  800c4a:	ff 75 ec             	pushl  -0x14(%ebp)
  800c4d:	68 eb 25 80 00       	push   $0x8025eb
  800c52:	e8 c5 f7 ff ff       	call   80041c <cprintf>
  800c57:	83 c4 10             	add    $0x10,%esp
				break;
  800c5a:	e9 95 00 00 00       	jmp    800cf4 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800c5f:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c63:	7e 34                	jle    800c99 <atomic_readline+0xa5>
  800c65:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c6c:	7f 2b                	jg     800c99 <atomic_readline+0xa5>
				if (echoing)
  800c6e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c72:	74 0e                	je     800c82 <atomic_readline+0x8e>
					cputchar(c);
  800c74:	83 ec 0c             	sub    $0xc,%esp
  800c77:	ff 75 ec             	pushl  -0x14(%ebp)
  800c7a:	e8 bb 0e 00 00       	call   801b3a <cputchar>
  800c7f:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800c82:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c85:	8d 50 01             	lea    0x1(%eax),%edx
  800c88:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c8b:	89 c2                	mov    %eax,%edx
  800c8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c90:	01 d0                	add    %edx,%eax
  800c92:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c95:	88 10                	mov    %dl,(%eax)
  800c97:	eb 56                	jmp    800cef <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800c99:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c9d:	75 1f                	jne    800cbe <atomic_readline+0xca>
  800c9f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800ca3:	7e 19                	jle    800cbe <atomic_readline+0xca>
				if (echoing)
  800ca5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ca9:	74 0e                	je     800cb9 <atomic_readline+0xc5>
					cputchar(c);
  800cab:	83 ec 0c             	sub    $0xc,%esp
  800cae:	ff 75 ec             	pushl  -0x14(%ebp)
  800cb1:	e8 84 0e 00 00       	call   801b3a <cputchar>
  800cb6:	83 c4 10             	add    $0x10,%esp
				i--;
  800cb9:	ff 4d f4             	decl   -0xc(%ebp)
  800cbc:	eb 31                	jmp    800cef <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800cbe:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cc2:	74 0a                	je     800cce <atomic_readline+0xda>
  800cc4:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cc8:	0f 85 61 ff ff ff    	jne    800c2f <atomic_readline+0x3b>
				if (echoing)
  800cce:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cd2:	74 0e                	je     800ce2 <atomic_readline+0xee>
					cputchar(c);
  800cd4:	83 ec 0c             	sub    $0xc,%esp
  800cd7:	ff 75 ec             	pushl  -0x14(%ebp)
  800cda:	e8 5b 0e 00 00       	call   801b3a <cputchar>
  800cdf:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800ce2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce8:	01 d0                	add    %edx,%eax
  800cea:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800ced:	eb 06                	jmp    800cf5 <atomic_readline+0x101>
			}
		}
  800cef:	e9 3b ff ff ff       	jmp    800c2f <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800cf4:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800cf5:	e8 98 08 00 00       	call   801592 <sys_unlock_cons>
}
  800cfa:	90                   	nop
  800cfb:	c9                   	leave  
  800cfc:	c3                   	ret    

00800cfd <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cfd:	55                   	push   %ebp
  800cfe:	89 e5                	mov    %esp,%ebp
  800d00:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d0a:	eb 06                	jmp    800d12 <strlen+0x15>
		n++;
  800d0c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d0f:	ff 45 08             	incl   0x8(%ebp)
  800d12:	8b 45 08             	mov    0x8(%ebp),%eax
  800d15:	8a 00                	mov    (%eax),%al
  800d17:	84 c0                	test   %al,%al
  800d19:	75 f1                	jne    800d0c <strlen+0xf>
		n++;
	return n;
  800d1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d1e:	c9                   	leave  
  800d1f:	c3                   	ret    

00800d20 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d20:	55                   	push   %ebp
  800d21:	89 e5                	mov    %esp,%ebp
  800d23:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d26:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d2d:	eb 09                	jmp    800d38 <strnlen+0x18>
		n++;
  800d2f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d32:	ff 45 08             	incl   0x8(%ebp)
  800d35:	ff 4d 0c             	decl   0xc(%ebp)
  800d38:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d3c:	74 09                	je     800d47 <strnlen+0x27>
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	8a 00                	mov    (%eax),%al
  800d43:	84 c0                	test   %al,%al
  800d45:	75 e8                	jne    800d2f <strnlen+0xf>
		n++;
	return n;
  800d47:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d4a:	c9                   	leave  
  800d4b:	c3                   	ret    

00800d4c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d4c:	55                   	push   %ebp
  800d4d:	89 e5                	mov    %esp,%ebp
  800d4f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d52:	8b 45 08             	mov    0x8(%ebp),%eax
  800d55:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d58:	90                   	nop
  800d59:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5c:	8d 50 01             	lea    0x1(%eax),%edx
  800d5f:	89 55 08             	mov    %edx,0x8(%ebp)
  800d62:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d65:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d68:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d6b:	8a 12                	mov    (%edx),%dl
  800d6d:	88 10                	mov    %dl,(%eax)
  800d6f:	8a 00                	mov    (%eax),%al
  800d71:	84 c0                	test   %al,%al
  800d73:	75 e4                	jne    800d59 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d75:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d78:	c9                   	leave  
  800d79:	c3                   	ret    

00800d7a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d7a:	55                   	push   %ebp
  800d7b:	89 e5                	mov    %esp,%ebp
  800d7d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d80:	8b 45 08             	mov    0x8(%ebp),%eax
  800d83:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d86:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d8d:	eb 1f                	jmp    800dae <strncpy+0x34>
		*dst++ = *src;
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d92:	8d 50 01             	lea    0x1(%eax),%edx
  800d95:	89 55 08             	mov    %edx,0x8(%ebp)
  800d98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d9b:	8a 12                	mov    (%edx),%dl
  800d9d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da2:	8a 00                	mov    (%eax),%al
  800da4:	84 c0                	test   %al,%al
  800da6:	74 03                	je     800dab <strncpy+0x31>
			src++;
  800da8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dab:	ff 45 fc             	incl   -0x4(%ebp)
  800dae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db1:	3b 45 10             	cmp    0x10(%ebp),%eax
  800db4:	72 d9                	jb     800d8f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800db6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800db9:	c9                   	leave  
  800dba:	c3                   	ret    

00800dbb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dbb:	55                   	push   %ebp
  800dbc:	89 e5                	mov    %esp,%ebp
  800dbe:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dc7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dcb:	74 30                	je     800dfd <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dcd:	eb 16                	jmp    800de5 <strlcpy+0x2a>
			*dst++ = *src++;
  800dcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd2:	8d 50 01             	lea    0x1(%eax),%edx
  800dd5:	89 55 08             	mov    %edx,0x8(%ebp)
  800dd8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ddb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dde:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800de1:	8a 12                	mov    (%edx),%dl
  800de3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800de5:	ff 4d 10             	decl   0x10(%ebp)
  800de8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dec:	74 09                	je     800df7 <strlcpy+0x3c>
  800dee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df1:	8a 00                	mov    (%eax),%al
  800df3:	84 c0                	test   %al,%al
  800df5:	75 d8                	jne    800dcf <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800df7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfa:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dfd:	8b 55 08             	mov    0x8(%ebp),%edx
  800e00:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e03:	29 c2                	sub    %eax,%edx
  800e05:	89 d0                	mov    %edx,%eax
}
  800e07:	c9                   	leave  
  800e08:	c3                   	ret    

00800e09 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e09:	55                   	push   %ebp
  800e0a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e0c:	eb 06                	jmp    800e14 <strcmp+0xb>
		p++, q++;
  800e0e:	ff 45 08             	incl   0x8(%ebp)
  800e11:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	8a 00                	mov    (%eax),%al
  800e19:	84 c0                	test   %al,%al
  800e1b:	74 0e                	je     800e2b <strcmp+0x22>
  800e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e20:	8a 10                	mov    (%eax),%dl
  800e22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e25:	8a 00                	mov    (%eax),%al
  800e27:	38 c2                	cmp    %al,%dl
  800e29:	74 e3                	je     800e0e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8a 00                	mov    (%eax),%al
  800e30:	0f b6 d0             	movzbl %al,%edx
  800e33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e36:	8a 00                	mov    (%eax),%al
  800e38:	0f b6 c0             	movzbl %al,%eax
  800e3b:	29 c2                	sub    %eax,%edx
  800e3d:	89 d0                	mov    %edx,%eax
}
  800e3f:	5d                   	pop    %ebp
  800e40:	c3                   	ret    

00800e41 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e41:	55                   	push   %ebp
  800e42:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e44:	eb 09                	jmp    800e4f <strncmp+0xe>
		n--, p++, q++;
  800e46:	ff 4d 10             	decl   0x10(%ebp)
  800e49:	ff 45 08             	incl   0x8(%ebp)
  800e4c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e4f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e53:	74 17                	je     800e6c <strncmp+0x2b>
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	8a 00                	mov    (%eax),%al
  800e5a:	84 c0                	test   %al,%al
  800e5c:	74 0e                	je     800e6c <strncmp+0x2b>
  800e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e61:	8a 10                	mov    (%eax),%dl
  800e63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e66:	8a 00                	mov    (%eax),%al
  800e68:	38 c2                	cmp    %al,%dl
  800e6a:	74 da                	je     800e46 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e6c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e70:	75 07                	jne    800e79 <strncmp+0x38>
		return 0;
  800e72:	b8 00 00 00 00       	mov    $0x0,%eax
  800e77:	eb 14                	jmp    800e8d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	8a 00                	mov    (%eax),%al
  800e7e:	0f b6 d0             	movzbl %al,%edx
  800e81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e84:	8a 00                	mov    (%eax),%al
  800e86:	0f b6 c0             	movzbl %al,%eax
  800e89:	29 c2                	sub    %eax,%edx
  800e8b:	89 d0                	mov    %edx,%eax
}
  800e8d:	5d                   	pop    %ebp
  800e8e:	c3                   	ret    

00800e8f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e8f:	55                   	push   %ebp
  800e90:	89 e5                	mov    %esp,%ebp
  800e92:	83 ec 04             	sub    $0x4,%esp
  800e95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e98:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e9b:	eb 12                	jmp    800eaf <strchr+0x20>
		if (*s == c)
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	8a 00                	mov    (%eax),%al
  800ea2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ea5:	75 05                	jne    800eac <strchr+0x1d>
			return (char *) s;
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	eb 11                	jmp    800ebd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800eac:	ff 45 08             	incl   0x8(%ebp)
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	84 c0                	test   %al,%al
  800eb6:	75 e5                	jne    800e9d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800eb8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ebd:	c9                   	leave  
  800ebe:	c3                   	ret    

00800ebf <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ebf:	55                   	push   %ebp
  800ec0:	89 e5                	mov    %esp,%ebp
  800ec2:	83 ec 04             	sub    $0x4,%esp
  800ec5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ecb:	eb 0d                	jmp    800eda <strfind+0x1b>
		if (*s == c)
  800ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed5:	74 0e                	je     800ee5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ed7:	ff 45 08             	incl   0x8(%ebp)
  800eda:	8b 45 08             	mov    0x8(%ebp),%eax
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	84 c0                	test   %al,%al
  800ee1:	75 ea                	jne    800ecd <strfind+0xe>
  800ee3:	eb 01                	jmp    800ee6 <strfind+0x27>
		if (*s == c)
			break;
  800ee5:	90                   	nop
	return (char *) s;
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ee9:	c9                   	leave  
  800eea:	c3                   	ret    

00800eeb <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800eeb:	55                   	push   %ebp
  800eec:	89 e5                	mov    %esp,%ebp
  800eee:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ef7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800efb:	76 63                	jbe    800f60 <memset+0x75>
		uint64 data_block = c;
  800efd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f00:	99                   	cltd   
  800f01:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f04:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f11:	c1 e0 08             	shl    $0x8,%eax
  800f14:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f17:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f1d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f20:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f24:	c1 e0 10             	shl    $0x10,%eax
  800f27:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f2a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f30:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f33:	89 c2                	mov    %eax,%edx
  800f35:	b8 00 00 00 00       	mov    $0x0,%eax
  800f3a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f3d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f40:	eb 18                	jmp    800f5a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f42:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f45:	8d 41 08             	lea    0x8(%ecx),%eax
  800f48:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f51:	89 01                	mov    %eax,(%ecx)
  800f53:	89 51 04             	mov    %edx,0x4(%ecx)
  800f56:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f5a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f5e:	77 e2                	ja     800f42 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f60:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f64:	74 23                	je     800f89 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f69:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f6c:	eb 0e                	jmp    800f7c <memset+0x91>
			*p8++ = (uint8)c;
  800f6e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f71:	8d 50 01             	lea    0x1(%eax),%edx
  800f74:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f77:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f7a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f7c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f7f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f82:	89 55 10             	mov    %edx,0x10(%ebp)
  800f85:	85 c0                	test   %eax,%eax
  800f87:	75 e5                	jne    800f6e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f8c:	c9                   	leave  
  800f8d:	c3                   	ret    

00800f8e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f8e:	55                   	push   %ebp
  800f8f:	89 e5                	mov    %esp,%ebp
  800f91:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fa0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa4:	76 24                	jbe    800fca <memcpy+0x3c>
		while(n >= 8){
  800fa6:	eb 1c                	jmp    800fc4 <memcpy+0x36>
			*d64 = *s64;
  800fa8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fab:	8b 50 04             	mov    0x4(%eax),%edx
  800fae:	8b 00                	mov    (%eax),%eax
  800fb0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fb3:	89 01                	mov    %eax,(%ecx)
  800fb5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fb8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fbc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fc0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fc4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fc8:	77 de                	ja     800fa8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fce:	74 31                	je     801001 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fd0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fd6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fdc:	eb 16                	jmp    800ff4 <memcpy+0x66>
			*d8++ = *s8++;
  800fde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe1:	8d 50 01             	lea    0x1(%eax),%edx
  800fe4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fe7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fea:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fed:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800ff0:	8a 12                	mov    (%edx),%dl
  800ff2:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800ff4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ffa:	89 55 10             	mov    %edx,0x10(%ebp)
  800ffd:	85 c0                	test   %eax,%eax
  800fff:	75 dd                	jne    800fde <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801001:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801004:	c9                   	leave  
  801005:	c3                   	ret    

00801006 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801006:	55                   	push   %ebp
  801007:	89 e5                	mov    %esp,%ebp
  801009:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80100c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801012:	8b 45 08             	mov    0x8(%ebp),%eax
  801015:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801018:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80101e:	73 50                	jae    801070 <memmove+0x6a>
  801020:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801023:	8b 45 10             	mov    0x10(%ebp),%eax
  801026:	01 d0                	add    %edx,%eax
  801028:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80102b:	76 43                	jbe    801070 <memmove+0x6a>
		s += n;
  80102d:	8b 45 10             	mov    0x10(%ebp),%eax
  801030:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801033:	8b 45 10             	mov    0x10(%ebp),%eax
  801036:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801039:	eb 10                	jmp    80104b <memmove+0x45>
			*--d = *--s;
  80103b:	ff 4d f8             	decl   -0x8(%ebp)
  80103e:	ff 4d fc             	decl   -0x4(%ebp)
  801041:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801044:	8a 10                	mov    (%eax),%dl
  801046:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801049:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80104b:	8b 45 10             	mov    0x10(%ebp),%eax
  80104e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801051:	89 55 10             	mov    %edx,0x10(%ebp)
  801054:	85 c0                	test   %eax,%eax
  801056:	75 e3                	jne    80103b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801058:	eb 23                	jmp    80107d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80105a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105d:	8d 50 01             	lea    0x1(%eax),%edx
  801060:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801063:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801066:	8d 4a 01             	lea    0x1(%edx),%ecx
  801069:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80106c:	8a 12                	mov    (%edx),%dl
  80106e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801070:	8b 45 10             	mov    0x10(%ebp),%eax
  801073:	8d 50 ff             	lea    -0x1(%eax),%edx
  801076:	89 55 10             	mov    %edx,0x10(%ebp)
  801079:	85 c0                	test   %eax,%eax
  80107b:	75 dd                	jne    80105a <memmove+0x54>
			*d++ = *s++;

	return dst;
  80107d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801080:	c9                   	leave  
  801081:	c3                   	ret    

00801082 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801082:	55                   	push   %ebp
  801083:	89 e5                	mov    %esp,%ebp
  801085:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801088:	8b 45 08             	mov    0x8(%ebp),%eax
  80108b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80108e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801091:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801094:	eb 2a                	jmp    8010c0 <memcmp+0x3e>
		if (*s1 != *s2)
  801096:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801099:	8a 10                	mov    (%eax),%dl
  80109b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109e:	8a 00                	mov    (%eax),%al
  8010a0:	38 c2                	cmp    %al,%dl
  8010a2:	74 16                	je     8010ba <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a7:	8a 00                	mov    (%eax),%al
  8010a9:	0f b6 d0             	movzbl %al,%edx
  8010ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010af:	8a 00                	mov    (%eax),%al
  8010b1:	0f b6 c0             	movzbl %al,%eax
  8010b4:	29 c2                	sub    %eax,%edx
  8010b6:	89 d0                	mov    %edx,%eax
  8010b8:	eb 18                	jmp    8010d2 <memcmp+0x50>
		s1++, s2++;
  8010ba:	ff 45 fc             	incl   -0x4(%ebp)
  8010bd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c6:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c9:	85 c0                	test   %eax,%eax
  8010cb:	75 c9                	jne    801096 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010cd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010d2:	c9                   	leave  
  8010d3:	c3                   	ret    

008010d4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010d4:	55                   	push   %ebp
  8010d5:	89 e5                	mov    %esp,%ebp
  8010d7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010da:	8b 55 08             	mov    0x8(%ebp),%edx
  8010dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e0:	01 d0                	add    %edx,%eax
  8010e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010e5:	eb 15                	jmp    8010fc <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	8a 00                	mov    (%eax),%al
  8010ec:	0f b6 d0             	movzbl %al,%edx
  8010ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f2:	0f b6 c0             	movzbl %al,%eax
  8010f5:	39 c2                	cmp    %eax,%edx
  8010f7:	74 0d                	je     801106 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010f9:	ff 45 08             	incl   0x8(%ebp)
  8010fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801102:	72 e3                	jb     8010e7 <memfind+0x13>
  801104:	eb 01                	jmp    801107 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801106:	90                   	nop
	return (void *) s;
  801107:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80110a:	c9                   	leave  
  80110b:	c3                   	ret    

0080110c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80110c:	55                   	push   %ebp
  80110d:	89 e5                	mov    %esp,%ebp
  80110f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801112:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801119:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801120:	eb 03                	jmp    801125 <strtol+0x19>
		s++;
  801122:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801125:	8b 45 08             	mov    0x8(%ebp),%eax
  801128:	8a 00                	mov    (%eax),%al
  80112a:	3c 20                	cmp    $0x20,%al
  80112c:	74 f4                	je     801122 <strtol+0x16>
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	8a 00                	mov    (%eax),%al
  801133:	3c 09                	cmp    $0x9,%al
  801135:	74 eb                	je     801122 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801137:	8b 45 08             	mov    0x8(%ebp),%eax
  80113a:	8a 00                	mov    (%eax),%al
  80113c:	3c 2b                	cmp    $0x2b,%al
  80113e:	75 05                	jne    801145 <strtol+0x39>
		s++;
  801140:	ff 45 08             	incl   0x8(%ebp)
  801143:	eb 13                	jmp    801158 <strtol+0x4c>
	else if (*s == '-')
  801145:	8b 45 08             	mov    0x8(%ebp),%eax
  801148:	8a 00                	mov    (%eax),%al
  80114a:	3c 2d                	cmp    $0x2d,%al
  80114c:	75 0a                	jne    801158 <strtol+0x4c>
		s++, neg = 1;
  80114e:	ff 45 08             	incl   0x8(%ebp)
  801151:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801158:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80115c:	74 06                	je     801164 <strtol+0x58>
  80115e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801162:	75 20                	jne    801184 <strtol+0x78>
  801164:	8b 45 08             	mov    0x8(%ebp),%eax
  801167:	8a 00                	mov    (%eax),%al
  801169:	3c 30                	cmp    $0x30,%al
  80116b:	75 17                	jne    801184 <strtol+0x78>
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	40                   	inc    %eax
  801171:	8a 00                	mov    (%eax),%al
  801173:	3c 78                	cmp    $0x78,%al
  801175:	75 0d                	jne    801184 <strtol+0x78>
		s += 2, base = 16;
  801177:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80117b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801182:	eb 28                	jmp    8011ac <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801184:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801188:	75 15                	jne    80119f <strtol+0x93>
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	8a 00                	mov    (%eax),%al
  80118f:	3c 30                	cmp    $0x30,%al
  801191:	75 0c                	jne    80119f <strtol+0x93>
		s++, base = 8;
  801193:	ff 45 08             	incl   0x8(%ebp)
  801196:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80119d:	eb 0d                	jmp    8011ac <strtol+0xa0>
	else if (base == 0)
  80119f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a3:	75 07                	jne    8011ac <strtol+0xa0>
		base = 10;
  8011a5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	8a 00                	mov    (%eax),%al
  8011b1:	3c 2f                	cmp    $0x2f,%al
  8011b3:	7e 19                	jle    8011ce <strtol+0xc2>
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	8a 00                	mov    (%eax),%al
  8011ba:	3c 39                	cmp    $0x39,%al
  8011bc:	7f 10                	jg     8011ce <strtol+0xc2>
			dig = *s - '0';
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	0f be c0             	movsbl %al,%eax
  8011c6:	83 e8 30             	sub    $0x30,%eax
  8011c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011cc:	eb 42                	jmp    801210 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d1:	8a 00                	mov    (%eax),%al
  8011d3:	3c 60                	cmp    $0x60,%al
  8011d5:	7e 19                	jle    8011f0 <strtol+0xe4>
  8011d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011da:	8a 00                	mov    (%eax),%al
  8011dc:	3c 7a                	cmp    $0x7a,%al
  8011de:	7f 10                	jg     8011f0 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e3:	8a 00                	mov    (%eax),%al
  8011e5:	0f be c0             	movsbl %al,%eax
  8011e8:	83 e8 57             	sub    $0x57,%eax
  8011eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ee:	eb 20                	jmp    801210 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f3:	8a 00                	mov    (%eax),%al
  8011f5:	3c 40                	cmp    $0x40,%al
  8011f7:	7e 39                	jle    801232 <strtol+0x126>
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	8a 00                	mov    (%eax),%al
  8011fe:	3c 5a                	cmp    $0x5a,%al
  801200:	7f 30                	jg     801232 <strtol+0x126>
			dig = *s - 'A' + 10;
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	0f be c0             	movsbl %al,%eax
  80120a:	83 e8 37             	sub    $0x37,%eax
  80120d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801210:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801213:	3b 45 10             	cmp    0x10(%ebp),%eax
  801216:	7d 19                	jge    801231 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801218:	ff 45 08             	incl   0x8(%ebp)
  80121b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801222:	89 c2                	mov    %eax,%edx
  801224:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801227:	01 d0                	add    %edx,%eax
  801229:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80122c:	e9 7b ff ff ff       	jmp    8011ac <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801231:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801232:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801236:	74 08                	je     801240 <strtol+0x134>
		*endptr = (char *) s;
  801238:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123b:	8b 55 08             	mov    0x8(%ebp),%edx
  80123e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801240:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801244:	74 07                	je     80124d <strtol+0x141>
  801246:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801249:	f7 d8                	neg    %eax
  80124b:	eb 03                	jmp    801250 <strtol+0x144>
  80124d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801250:	c9                   	leave  
  801251:	c3                   	ret    

00801252 <ltostr>:

void
ltostr(long value, char *str)
{
  801252:	55                   	push   %ebp
  801253:	89 e5                	mov    %esp,%ebp
  801255:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801258:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80125f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801266:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80126a:	79 13                	jns    80127f <ltostr+0x2d>
	{
		neg = 1;
  80126c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801273:	8b 45 0c             	mov    0xc(%ebp),%eax
  801276:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801279:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80127c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801287:	99                   	cltd   
  801288:	f7 f9                	idiv   %ecx
  80128a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80128d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801290:	8d 50 01             	lea    0x1(%eax),%edx
  801293:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801296:	89 c2                	mov    %eax,%edx
  801298:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129b:	01 d0                	add    %edx,%eax
  80129d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012a0:	83 c2 30             	add    $0x30,%edx
  8012a3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012a5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012a8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012ad:	f7 e9                	imul   %ecx
  8012af:	c1 fa 02             	sar    $0x2,%edx
  8012b2:	89 c8                	mov    %ecx,%eax
  8012b4:	c1 f8 1f             	sar    $0x1f,%eax
  8012b7:	29 c2                	sub    %eax,%edx
  8012b9:	89 d0                	mov    %edx,%eax
  8012bb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012be:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012c2:	75 bb                	jne    80127f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012c4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ce:	48                   	dec    %eax
  8012cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012d2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d6:	74 3d                	je     801315 <ltostr+0xc3>
		start = 1 ;
  8012d8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012df:	eb 34                	jmp    801315 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e7:	01 d0                	add    %edx,%eax
  8012e9:	8a 00                	mov    (%eax),%al
  8012eb:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f4:	01 c2                	add    %eax,%edx
  8012f6:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fc:	01 c8                	add    %ecx,%eax
  8012fe:	8a 00                	mov    (%eax),%al
  801300:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801302:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801305:	8b 45 0c             	mov    0xc(%ebp),%eax
  801308:	01 c2                	add    %eax,%edx
  80130a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80130d:	88 02                	mov    %al,(%edx)
		start++ ;
  80130f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801312:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801315:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801318:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80131b:	7c c4                	jl     8012e1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80131d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801320:	8b 45 0c             	mov    0xc(%ebp),%eax
  801323:	01 d0                	add    %edx,%eax
  801325:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801328:	90                   	nop
  801329:	c9                   	leave  
  80132a:	c3                   	ret    

0080132b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80132b:	55                   	push   %ebp
  80132c:	89 e5                	mov    %esp,%ebp
  80132e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801331:	ff 75 08             	pushl  0x8(%ebp)
  801334:	e8 c4 f9 ff ff       	call   800cfd <strlen>
  801339:	83 c4 04             	add    $0x4,%esp
  80133c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80133f:	ff 75 0c             	pushl  0xc(%ebp)
  801342:	e8 b6 f9 ff ff       	call   800cfd <strlen>
  801347:	83 c4 04             	add    $0x4,%esp
  80134a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80134d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801354:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80135b:	eb 17                	jmp    801374 <strcconcat+0x49>
		final[s] = str1[s] ;
  80135d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801360:	8b 45 10             	mov    0x10(%ebp),%eax
  801363:	01 c2                	add    %eax,%edx
  801365:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801368:	8b 45 08             	mov    0x8(%ebp),%eax
  80136b:	01 c8                	add    %ecx,%eax
  80136d:	8a 00                	mov    (%eax),%al
  80136f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801371:	ff 45 fc             	incl   -0x4(%ebp)
  801374:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801377:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80137a:	7c e1                	jl     80135d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80137c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801383:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80138a:	eb 1f                	jmp    8013ab <strcconcat+0x80>
		final[s++] = str2[i] ;
  80138c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80138f:	8d 50 01             	lea    0x1(%eax),%edx
  801392:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801395:	89 c2                	mov    %eax,%edx
  801397:	8b 45 10             	mov    0x10(%ebp),%eax
  80139a:	01 c2                	add    %eax,%edx
  80139c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80139f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a2:	01 c8                	add    %ecx,%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013a8:	ff 45 f8             	incl   -0x8(%ebp)
  8013ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ae:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013b1:	7c d9                	jl     80138c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b9:	01 d0                	add    %edx,%eax
  8013bb:	c6 00 00             	movb   $0x0,(%eax)
}
  8013be:	90                   	nop
  8013bf:	c9                   	leave  
  8013c0:	c3                   	ret    

008013c1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013c1:	55                   	push   %ebp
  8013c2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8013c7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8013d0:	8b 00                	mov    (%eax),%eax
  8013d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8013dc:	01 d0                	add    %edx,%eax
  8013de:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013e4:	eb 0c                	jmp    8013f2 <strsplit+0x31>
			*string++ = 0;
  8013e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e9:	8d 50 01             	lea    0x1(%eax),%edx
  8013ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ef:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f5:	8a 00                	mov    (%eax),%al
  8013f7:	84 c0                	test   %al,%al
  8013f9:	74 18                	je     801413 <strsplit+0x52>
  8013fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fe:	8a 00                	mov    (%eax),%al
  801400:	0f be c0             	movsbl %al,%eax
  801403:	50                   	push   %eax
  801404:	ff 75 0c             	pushl  0xc(%ebp)
  801407:	e8 83 fa ff ff       	call   800e8f <strchr>
  80140c:	83 c4 08             	add    $0x8,%esp
  80140f:	85 c0                	test   %eax,%eax
  801411:	75 d3                	jne    8013e6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801413:	8b 45 08             	mov    0x8(%ebp),%eax
  801416:	8a 00                	mov    (%eax),%al
  801418:	84 c0                	test   %al,%al
  80141a:	74 5a                	je     801476 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80141c:	8b 45 14             	mov    0x14(%ebp),%eax
  80141f:	8b 00                	mov    (%eax),%eax
  801421:	83 f8 0f             	cmp    $0xf,%eax
  801424:	75 07                	jne    80142d <strsplit+0x6c>
		{
			return 0;
  801426:	b8 00 00 00 00       	mov    $0x0,%eax
  80142b:	eb 66                	jmp    801493 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80142d:	8b 45 14             	mov    0x14(%ebp),%eax
  801430:	8b 00                	mov    (%eax),%eax
  801432:	8d 48 01             	lea    0x1(%eax),%ecx
  801435:	8b 55 14             	mov    0x14(%ebp),%edx
  801438:	89 0a                	mov    %ecx,(%edx)
  80143a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801441:	8b 45 10             	mov    0x10(%ebp),%eax
  801444:	01 c2                	add    %eax,%edx
  801446:	8b 45 08             	mov    0x8(%ebp),%eax
  801449:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80144b:	eb 03                	jmp    801450 <strsplit+0x8f>
			string++;
  80144d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801450:	8b 45 08             	mov    0x8(%ebp),%eax
  801453:	8a 00                	mov    (%eax),%al
  801455:	84 c0                	test   %al,%al
  801457:	74 8b                	je     8013e4 <strsplit+0x23>
  801459:	8b 45 08             	mov    0x8(%ebp),%eax
  80145c:	8a 00                	mov    (%eax),%al
  80145e:	0f be c0             	movsbl %al,%eax
  801461:	50                   	push   %eax
  801462:	ff 75 0c             	pushl  0xc(%ebp)
  801465:	e8 25 fa ff ff       	call   800e8f <strchr>
  80146a:	83 c4 08             	add    $0x8,%esp
  80146d:	85 c0                	test   %eax,%eax
  80146f:	74 dc                	je     80144d <strsplit+0x8c>
			string++;
	}
  801471:	e9 6e ff ff ff       	jmp    8013e4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801476:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801477:	8b 45 14             	mov    0x14(%ebp),%eax
  80147a:	8b 00                	mov    (%eax),%eax
  80147c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801483:	8b 45 10             	mov    0x10(%ebp),%eax
  801486:	01 d0                	add    %edx,%eax
  801488:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80148e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801493:	c9                   	leave  
  801494:	c3                   	ret    

00801495 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801495:	55                   	push   %ebp
  801496:	89 e5                	mov    %esp,%ebp
  801498:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80149b:	8b 45 08             	mov    0x8(%ebp),%eax
  80149e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014a8:	eb 4a                	jmp    8014f4 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014aa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b0:	01 c2                	add    %eax,%edx
  8014b2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b8:	01 c8                	add    %ecx,%eax
  8014ba:	8a 00                	mov    (%eax),%al
  8014bc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	01 d0                	add    %edx,%eax
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	3c 40                	cmp    $0x40,%al
  8014ca:	7e 25                	jle    8014f1 <str2lower+0x5c>
  8014cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d2:	01 d0                	add    %edx,%eax
  8014d4:	8a 00                	mov    (%eax),%al
  8014d6:	3c 5a                	cmp    $0x5a,%al
  8014d8:	7f 17                	jg     8014f1 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e0:	01 d0                	add    %edx,%eax
  8014e2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8014e8:	01 ca                	add    %ecx,%edx
  8014ea:	8a 12                	mov    (%edx),%dl
  8014ec:	83 c2 20             	add    $0x20,%edx
  8014ef:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014f1:	ff 45 fc             	incl   -0x4(%ebp)
  8014f4:	ff 75 0c             	pushl  0xc(%ebp)
  8014f7:	e8 01 f8 ff ff       	call   800cfd <strlen>
  8014fc:	83 c4 04             	add    $0x4,%esp
  8014ff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801502:	7f a6                	jg     8014aa <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801504:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801507:	c9                   	leave  
  801508:	c3                   	ret    

00801509 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801509:	55                   	push   %ebp
  80150a:	89 e5                	mov    %esp,%ebp
  80150c:	57                   	push   %edi
  80150d:	56                   	push   %esi
  80150e:	53                   	push   %ebx
  80150f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	8b 55 0c             	mov    0xc(%ebp),%edx
  801518:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80151b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80151e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801521:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801524:	cd 30                	int    $0x30
  801526:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801529:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80152c:	83 c4 10             	add    $0x10,%esp
  80152f:	5b                   	pop    %ebx
  801530:	5e                   	pop    %esi
  801531:	5f                   	pop    %edi
  801532:	5d                   	pop    %ebp
  801533:	c3                   	ret    

00801534 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801534:	55                   	push   %ebp
  801535:	89 e5                	mov    %esp,%ebp
  801537:	83 ec 04             	sub    $0x4,%esp
  80153a:	8b 45 10             	mov    0x10(%ebp),%eax
  80153d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801540:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801543:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
  80154a:	6a 00                	push   $0x0
  80154c:	51                   	push   %ecx
  80154d:	52                   	push   %edx
  80154e:	ff 75 0c             	pushl  0xc(%ebp)
  801551:	50                   	push   %eax
  801552:	6a 00                	push   $0x0
  801554:	e8 b0 ff ff ff       	call   801509 <syscall>
  801559:	83 c4 18             	add    $0x18,%esp
}
  80155c:	90                   	nop
  80155d:	c9                   	leave  
  80155e:	c3                   	ret    

0080155f <sys_cgetc>:

int
sys_cgetc(void)
{
  80155f:	55                   	push   %ebp
  801560:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801562:	6a 00                	push   $0x0
  801564:	6a 00                	push   $0x0
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 02                	push   $0x2
  80156e:	e8 96 ff ff ff       	call   801509 <syscall>
  801573:	83 c4 18             	add    $0x18,%esp
}
  801576:	c9                   	leave  
  801577:	c3                   	ret    

00801578 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801578:	55                   	push   %ebp
  801579:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80157b:	6a 00                	push   $0x0
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 03                	push   $0x3
  801587:	e8 7d ff ff ff       	call   801509 <syscall>
  80158c:	83 c4 18             	add    $0x18,%esp
}
  80158f:	90                   	nop
  801590:	c9                   	leave  
  801591:	c3                   	ret    

00801592 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801592:	55                   	push   %ebp
  801593:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 04                	push   $0x4
  8015a1:	e8 63 ff ff ff       	call   801509 <syscall>
  8015a6:	83 c4 18             	add    $0x18,%esp
}
  8015a9:	90                   	nop
  8015aa:	c9                   	leave  
  8015ab:	c3                   	ret    

008015ac <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015ac:	55                   	push   %ebp
  8015ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 00                	push   $0x0
  8015bb:	52                   	push   %edx
  8015bc:	50                   	push   %eax
  8015bd:	6a 08                	push   $0x8
  8015bf:	e8 45 ff ff ff       	call   801509 <syscall>
  8015c4:	83 c4 18             	add    $0x18,%esp
}
  8015c7:	c9                   	leave  
  8015c8:	c3                   	ret    

008015c9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015c9:	55                   	push   %ebp
  8015ca:	89 e5                	mov    %esp,%ebp
  8015cc:	56                   	push   %esi
  8015cd:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015ce:	8b 75 18             	mov    0x18(%ebp),%esi
  8015d1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015d4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015da:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dd:	56                   	push   %esi
  8015de:	53                   	push   %ebx
  8015df:	51                   	push   %ecx
  8015e0:	52                   	push   %edx
  8015e1:	50                   	push   %eax
  8015e2:	6a 09                	push   $0x9
  8015e4:	e8 20 ff ff ff       	call   801509 <syscall>
  8015e9:	83 c4 18             	add    $0x18,%esp
}
  8015ec:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015ef:	5b                   	pop    %ebx
  8015f0:	5e                   	pop    %esi
  8015f1:	5d                   	pop    %ebp
  8015f2:	c3                   	ret    

008015f3 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015f3:	55                   	push   %ebp
  8015f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	ff 75 08             	pushl  0x8(%ebp)
  801601:	6a 0a                	push   $0xa
  801603:	e8 01 ff ff ff       	call   801509 <syscall>
  801608:	83 c4 18             	add    $0x18,%esp
}
  80160b:	c9                   	leave  
  80160c:	c3                   	ret    

0080160d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80160d:	55                   	push   %ebp
  80160e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	ff 75 0c             	pushl  0xc(%ebp)
  801619:	ff 75 08             	pushl  0x8(%ebp)
  80161c:	6a 0b                	push   $0xb
  80161e:	e8 e6 fe ff ff       	call   801509 <syscall>
  801623:	83 c4 18             	add    $0x18,%esp
}
  801626:	c9                   	leave  
  801627:	c3                   	ret    

00801628 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801628:	55                   	push   %ebp
  801629:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 00                	push   $0x0
  801635:	6a 0c                	push   $0xc
  801637:	e8 cd fe ff ff       	call   801509 <syscall>
  80163c:	83 c4 18             	add    $0x18,%esp
}
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 00                	push   $0x0
  80164e:	6a 0d                	push   $0xd
  801650:	e8 b4 fe ff ff       	call   801509 <syscall>
  801655:	83 c4 18             	add    $0x18,%esp
}
  801658:	c9                   	leave  
  801659:	c3                   	ret    

0080165a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80165a:	55                   	push   %ebp
  80165b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 0e                	push   $0xe
  801669:	e8 9b fe ff ff       	call   801509 <syscall>
  80166e:	83 c4 18             	add    $0x18,%esp
}
  801671:	c9                   	leave  
  801672:	c3                   	ret    

00801673 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801673:	55                   	push   %ebp
  801674:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 0f                	push   $0xf
  801682:	e8 82 fe ff ff       	call   801509 <syscall>
  801687:	83 c4 18             	add    $0x18,%esp
}
  80168a:	c9                   	leave  
  80168b:	c3                   	ret    

0080168c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80168c:	55                   	push   %ebp
  80168d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	ff 75 08             	pushl  0x8(%ebp)
  80169a:	6a 10                	push   $0x10
  80169c:	e8 68 fe ff ff       	call   801509 <syscall>
  8016a1:	83 c4 18             	add    $0x18,%esp
}
  8016a4:	c9                   	leave  
  8016a5:	c3                   	ret    

008016a6 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016a6:	55                   	push   %ebp
  8016a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	6a 11                	push   $0x11
  8016b5:	e8 4f fe ff ff       	call   801509 <syscall>
  8016ba:	83 c4 18             	add    $0x18,%esp
}
  8016bd:	90                   	nop
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
  8016c3:	83 ec 04             	sub    $0x4,%esp
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016cc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	6a 00                	push   $0x0
  8016d8:	50                   	push   %eax
  8016d9:	6a 01                	push   $0x1
  8016db:	e8 29 fe ff ff       	call   801509 <syscall>
  8016e0:	83 c4 18             	add    $0x18,%esp
}
  8016e3:	90                   	nop
  8016e4:	c9                   	leave  
  8016e5:	c3                   	ret    

008016e6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 00                	push   $0x0
  8016f3:	6a 14                	push   $0x14
  8016f5:	e8 0f fe ff ff       	call   801509 <syscall>
  8016fa:	83 c4 18             	add    $0x18,%esp
}
  8016fd:	90                   	nop
  8016fe:	c9                   	leave  
  8016ff:	c3                   	ret    

00801700 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801700:	55                   	push   %ebp
  801701:	89 e5                	mov    %esp,%ebp
  801703:	83 ec 04             	sub    $0x4,%esp
  801706:	8b 45 10             	mov    0x10(%ebp),%eax
  801709:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80170c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80170f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801713:	8b 45 08             	mov    0x8(%ebp),%eax
  801716:	6a 00                	push   $0x0
  801718:	51                   	push   %ecx
  801719:	52                   	push   %edx
  80171a:	ff 75 0c             	pushl  0xc(%ebp)
  80171d:	50                   	push   %eax
  80171e:	6a 15                	push   $0x15
  801720:	e8 e4 fd ff ff       	call   801509 <syscall>
  801725:	83 c4 18             	add    $0x18,%esp
}
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80172d:	8b 55 10             	mov    0x10(%ebp),%edx
  801730:	8b 45 0c             	mov    0xc(%ebp),%eax
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	52                   	push   %edx
  801738:	50                   	push   %eax
  801739:	ff 75 08             	pushl  0x8(%ebp)
  80173c:	6a 16                	push   $0x16
  80173e:	e8 c6 fd ff ff       	call   801509 <syscall>
  801743:	83 c4 18             	add    $0x18,%esp
}
  801746:	c9                   	leave  
  801747:	c3                   	ret    

00801748 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801748:	55                   	push   %ebp
  801749:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80174b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174e:	8b 45 08             	mov    0x8(%ebp),%eax
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	52                   	push   %edx
  801758:	50                   	push   %eax
  801759:	6a 17                	push   $0x17
  80175b:	e8 a9 fd ff ff       	call   801509 <syscall>
  801760:	83 c4 18             	add    $0x18,%esp
}
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801768:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176b:	8b 45 08             	mov    0x8(%ebp),%eax
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	52                   	push   %edx
  801775:	50                   	push   %eax
  801776:	6a 18                	push   $0x18
  801778:	e8 8c fd ff ff       	call   801509 <syscall>
  80177d:	83 c4 18             	add    $0x18,%esp
}
  801780:	c9                   	leave  
  801781:	c3                   	ret    

00801782 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801782:	55                   	push   %ebp
  801783:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	6a 00                	push   $0x0
  80178a:	ff 75 14             	pushl  0x14(%ebp)
  80178d:	ff 75 10             	pushl  0x10(%ebp)
  801790:	ff 75 0c             	pushl  0xc(%ebp)
  801793:	50                   	push   %eax
  801794:	6a 19                	push   $0x19
  801796:	e8 6e fd ff ff       	call   801509 <syscall>
  80179b:	83 c4 18             	add    $0x18,%esp
}
  80179e:	c9                   	leave  
  80179f:	c3                   	ret    

008017a0 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017a0:	55                   	push   %ebp
  8017a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	50                   	push   %eax
  8017af:	6a 1a                	push   $0x1a
  8017b1:	e8 53 fd ff ff       	call   801509 <syscall>
  8017b6:	83 c4 18             	add    $0x18,%esp
}
  8017b9:	90                   	nop
  8017ba:	c9                   	leave  
  8017bb:	c3                   	ret    

008017bc <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	50                   	push   %eax
  8017cb:	6a 1b                	push   $0x1b
  8017cd:	e8 37 fd ff ff       	call   801509 <syscall>
  8017d2:	83 c4 18             	add    $0x18,%esp
}
  8017d5:	c9                   	leave  
  8017d6:	c3                   	ret    

008017d7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017d7:	55                   	push   %ebp
  8017d8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 05                	push   $0x5
  8017e6:	e8 1e fd ff ff       	call   801509 <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
}
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 06                	push   $0x6
  8017ff:	e8 05 fd ff ff       	call   801509 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	c9                   	leave  
  801808:	c3                   	ret    

00801809 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 07                	push   $0x7
  801818:	e8 ec fc ff ff       	call   801509 <syscall>
  80181d:	83 c4 18             	add    $0x18,%esp
}
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <sys_exit_env>:


void sys_exit_env(void)
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 1c                	push   $0x1c
  801831:	e8 d3 fc ff ff       	call   801509 <syscall>
  801836:	83 c4 18             	add    $0x18,%esp
}
  801839:	90                   	nop
  80183a:	c9                   	leave  
  80183b:	c3                   	ret    

0080183c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80183c:	55                   	push   %ebp
  80183d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	ff 75 10             	pushl  0x10(%ebp)
  801846:	ff 75 0c             	pushl  0xc(%ebp)
  801849:	ff 75 08             	pushl  0x8(%ebp)
  80184c:	6a 13                	push   $0x13
  80184e:	e8 b6 fc ff ff       	call   801509 <syscall>
  801853:	83 c4 18             	add    $0x18,%esp
	return ;
  801856:	90                   	nop
}
  801857:	c9                   	leave  
  801858:	c3                   	ret    

00801859 <sys_rcr2>:
uint32 sys_rcr2()
{
  801859:	55                   	push   %ebp
  80185a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 1e                	push   $0x1e
  801868:	e8 9c fc ff ff       	call   801509 <syscall>
  80186d:	83 c4 18             	add    $0x18,%esp
}
  801870:	c9                   	leave  
  801871:	c3                   	ret    

00801872 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801872:	55                   	push   %ebp
  801873:	89 e5                	mov    %esp,%ebp
  801875:	83 ec 04             	sub    $0x4,%esp
  801878:	8b 45 08             	mov    0x8(%ebp),%eax
  80187b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80187e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	50                   	push   %eax
  80188b:	6a 1f                	push   $0x1f
  80188d:	e8 77 fc ff ff       	call   801509 <syscall>
  801892:	83 c4 18             	add    $0x18,%esp
	return ;
  801895:	90                   	nop
}
  801896:	c9                   	leave  
  801897:	c3                   	ret    

00801898 <rsttst>:
void rsttst()
{
  801898:	55                   	push   %ebp
  801899:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80189b:	6a 00                	push   $0x0
  80189d:	6a 00                	push   $0x0
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 21                	push   $0x21
  8018a7:	e8 5d fc ff ff       	call   801509 <syscall>
  8018ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8018af:	90                   	nop
}
  8018b0:	c9                   	leave  
  8018b1:	c3                   	ret    

008018b2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018b2:	55                   	push   %ebp
  8018b3:	89 e5                	mov    %esp,%ebp
  8018b5:	83 ec 04             	sub    $0x4,%esp
  8018b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8018bb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018be:	8b 55 18             	mov    0x18(%ebp),%edx
  8018c1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018c5:	52                   	push   %edx
  8018c6:	50                   	push   %eax
  8018c7:	ff 75 10             	pushl  0x10(%ebp)
  8018ca:	ff 75 0c             	pushl  0xc(%ebp)
  8018cd:	ff 75 08             	pushl  0x8(%ebp)
  8018d0:	6a 20                	push   $0x20
  8018d2:	e8 32 fc ff ff       	call   801509 <syscall>
  8018d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8018da:	90                   	nop
}
  8018db:	c9                   	leave  
  8018dc:	c3                   	ret    

008018dd <chktst>:
void chktst(uint32 n)
{
  8018dd:	55                   	push   %ebp
  8018de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 00                	push   $0x0
  8018e8:	ff 75 08             	pushl  0x8(%ebp)
  8018eb:	6a 22                	push   $0x22
  8018ed:	e8 17 fc ff ff       	call   801509 <syscall>
  8018f2:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f5:	90                   	nop
}
  8018f6:	c9                   	leave  
  8018f7:	c3                   	ret    

008018f8 <inctst>:

void inctst()
{
  8018f8:	55                   	push   %ebp
  8018f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 00                	push   $0x0
  801901:	6a 00                	push   $0x0
  801903:	6a 00                	push   $0x0
  801905:	6a 23                	push   $0x23
  801907:	e8 fd fb ff ff       	call   801509 <syscall>
  80190c:	83 c4 18             	add    $0x18,%esp
	return ;
  80190f:	90                   	nop
}
  801910:	c9                   	leave  
  801911:	c3                   	ret    

00801912 <gettst>:
uint32 gettst()
{
  801912:	55                   	push   %ebp
  801913:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801915:	6a 00                	push   $0x0
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	6a 24                	push   $0x24
  801921:	e8 e3 fb ff ff       	call   801509 <syscall>
  801926:	83 c4 18             	add    $0x18,%esp
}
  801929:	c9                   	leave  
  80192a:	c3                   	ret    

0080192b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80192b:	55                   	push   %ebp
  80192c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	6a 00                	push   $0x0
  801938:	6a 25                	push   $0x25
  80193a:	e8 ca fb ff ff       	call   801509 <syscall>
  80193f:	83 c4 18             	add    $0x18,%esp
  801942:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801947:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  80194c:	c9                   	leave  
  80194d:	c3                   	ret    

0080194e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80194e:	55                   	push   %ebp
  80194f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801951:	8b 45 08             	mov    0x8(%ebp),%eax
  801954:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	ff 75 08             	pushl  0x8(%ebp)
  801964:	6a 26                	push   $0x26
  801966:	e8 9e fb ff ff       	call   801509 <syscall>
  80196b:	83 c4 18             	add    $0x18,%esp
	return ;
  80196e:	90                   	nop
}
  80196f:	c9                   	leave  
  801970:	c3                   	ret    

00801971 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801971:	55                   	push   %ebp
  801972:	89 e5                	mov    %esp,%ebp
  801974:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801975:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801978:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80197b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	6a 00                	push   $0x0
  801983:	53                   	push   %ebx
  801984:	51                   	push   %ecx
  801985:	52                   	push   %edx
  801986:	50                   	push   %eax
  801987:	6a 27                	push   $0x27
  801989:	e8 7b fb ff ff       	call   801509 <syscall>
  80198e:	83 c4 18             	add    $0x18,%esp
}
  801991:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801994:	c9                   	leave  
  801995:	c3                   	ret    

00801996 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801996:	55                   	push   %ebp
  801997:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801999:	8b 55 0c             	mov    0xc(%ebp),%edx
  80199c:	8b 45 08             	mov    0x8(%ebp),%eax
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 00                	push   $0x0
  8019a5:	52                   	push   %edx
  8019a6:	50                   	push   %eax
  8019a7:	6a 28                	push   $0x28
  8019a9:	e8 5b fb ff ff       	call   801509 <syscall>
  8019ae:	83 c4 18             	add    $0x18,%esp
}
  8019b1:	c9                   	leave  
  8019b2:	c3                   	ret    

008019b3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019b3:	55                   	push   %ebp
  8019b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019b6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bf:	6a 00                	push   $0x0
  8019c1:	51                   	push   %ecx
  8019c2:	ff 75 10             	pushl  0x10(%ebp)
  8019c5:	52                   	push   %edx
  8019c6:	50                   	push   %eax
  8019c7:	6a 29                	push   $0x29
  8019c9:	e8 3b fb ff ff       	call   801509 <syscall>
  8019ce:	83 c4 18             	add    $0x18,%esp
}
  8019d1:	c9                   	leave  
  8019d2:	c3                   	ret    

008019d3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019d3:	55                   	push   %ebp
  8019d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	ff 75 10             	pushl  0x10(%ebp)
  8019dd:	ff 75 0c             	pushl  0xc(%ebp)
  8019e0:	ff 75 08             	pushl  0x8(%ebp)
  8019e3:	6a 12                	push   $0x12
  8019e5:	e8 1f fb ff ff       	call   801509 <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ed:	90                   	nop
}
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	52                   	push   %edx
  801a00:	50                   	push   %eax
  801a01:	6a 2a                	push   $0x2a
  801a03:	e8 01 fb ff ff       	call   801509 <syscall>
  801a08:	83 c4 18             	add    $0x18,%esp
	return;
  801a0b:	90                   	nop
}
  801a0c:	c9                   	leave  
  801a0d:	c3                   	ret    

00801a0e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a0e:	55                   	push   %ebp
  801a0f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 2b                	push   $0x2b
  801a1d:	e8 e7 fa ff ff       	call   801509 <syscall>
  801a22:	83 c4 18             	add    $0x18,%esp
}
  801a25:	c9                   	leave  
  801a26:	c3                   	ret    

00801a27 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a27:	55                   	push   %ebp
  801a28:	89 e5                	mov    %esp,%ebp
  801a2a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a2d:	83 ec 04             	sub    $0x4,%esp
  801a30:	68 fb 25 80 00       	push   $0x8025fb
  801a35:	68 0a 01 00 00       	push   $0x10a
  801a3a:	68 0b 26 80 00       	push   $0x80260b
  801a3f:	e8 38 01 00 00       	call   801b7c <_panic>

00801a44 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a44:	55                   	push   %ebp
  801a45:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a47:	6a 00                	push   $0x0
  801a49:	6a 00                	push   $0x0
  801a4b:	6a 00                	push   $0x0
  801a4d:	ff 75 0c             	pushl  0xc(%ebp)
  801a50:	ff 75 08             	pushl  0x8(%ebp)
  801a53:	6a 33                	push   $0x33
  801a55:	e8 af fa ff ff       	call   801509 <syscall>
  801a5a:	83 c4 18             	add    $0x18,%esp
	return;
  801a5d:	90                   	nop
}
  801a5e:	c9                   	leave  
  801a5f:	c3                   	ret    

00801a60 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a60:	55                   	push   %ebp
  801a61:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a63:	6a 00                	push   $0x0
  801a65:	6a 00                	push   $0x0
  801a67:	6a 00                	push   $0x0
  801a69:	ff 75 0c             	pushl  0xc(%ebp)
  801a6c:	ff 75 08             	pushl  0x8(%ebp)
  801a6f:	6a 34                	push   $0x34
  801a71:	e8 93 fa ff ff       	call   801509 <syscall>
  801a76:	83 c4 18             	add    $0x18,%esp
	return ;
  801a79:	90                   	nop
}
  801a7a:	c9                   	leave  
  801a7b:	c3                   	ret    

00801a7c <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801a7c:	55                   	push   %ebp
  801a7d:	89 e5                	mov    %esp,%ebp
  801a7f:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801a82:	8b 55 08             	mov    0x8(%ebp),%edx
  801a85:	89 d0                	mov    %edx,%eax
  801a87:	c1 e0 02             	shl    $0x2,%eax
  801a8a:	01 d0                	add    %edx,%eax
  801a8c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a93:	01 d0                	add    %edx,%eax
  801a95:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a9c:	01 d0                	add    %edx,%eax
  801a9e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aa5:	01 d0                	add    %edx,%eax
  801aa7:	c1 e0 04             	shl    $0x4,%eax
  801aaa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801aad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ab4:	0f 31                	rdtsc  
  801ab6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ab9:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801abc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801abf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801ac2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801ac5:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801ac8:	eb 46                	jmp    801b10 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801aca:	0f 31                	rdtsc  
  801acc:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801acf:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801ad2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ad5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801ad8:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801adb:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801ade:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ae1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ae4:	29 c2                	sub    %eax,%edx
  801ae6:	89 d0                	mov    %edx,%eax
  801ae8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801aeb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801aee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801af1:	89 d1                	mov    %edx,%ecx
  801af3:	29 c1                	sub    %eax,%ecx
  801af5:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801af8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801afb:	39 c2                	cmp    %eax,%edx
  801afd:	0f 97 c0             	seta   %al
  801b00:	0f b6 c0             	movzbl %al,%eax
  801b03:	29 c1                	sub    %eax,%ecx
  801b05:	89 c8                	mov    %ecx,%eax
  801b07:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801b0a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801b10:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b13:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801b16:	72 b2                	jb     801aca <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801b18:	90                   	nop
  801b19:	c9                   	leave  
  801b1a:	c3                   	ret    

00801b1b <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801b1b:	55                   	push   %ebp
  801b1c:	89 e5                	mov    %esp,%ebp
  801b1e:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801b21:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801b28:	eb 03                	jmp    801b2d <busy_wait+0x12>
  801b2a:	ff 45 fc             	incl   -0x4(%ebp)
  801b2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b30:	3b 45 08             	cmp    0x8(%ebp),%eax
  801b33:	72 f5                	jb     801b2a <busy_wait+0xf>
	return i;
  801b35:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801b38:	c9                   	leave  
  801b39:	c3                   	ret    

00801b3a <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801b3a:	55                   	push   %ebp
  801b3b:	89 e5                	mov    %esp,%ebp
  801b3d:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801b40:	8b 45 08             	mov    0x8(%ebp),%eax
  801b43:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801b46:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801b4a:	83 ec 0c             	sub    $0xc,%esp
  801b4d:	50                   	push   %eax
  801b4e:	e8 6d fb ff ff       	call   8016c0 <sys_cputc>
  801b53:	83 c4 10             	add    $0x10,%esp
}
  801b56:	90                   	nop
  801b57:	c9                   	leave  
  801b58:	c3                   	ret    

00801b59 <getchar>:


int
getchar(void)
{
  801b59:	55                   	push   %ebp
  801b5a:	89 e5                	mov    %esp,%ebp
  801b5c:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  801b5f:	e8 fb f9 ff ff       	call   80155f <sys_cgetc>
  801b64:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b67:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801b6b:	74 f2                	je     801b5f <getchar+0x6>
	return c;
  801b6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801b70:	c9                   	leave  
  801b71:	c3                   	ret    

00801b72 <iscons>:

int iscons(int fdnum)
{
  801b72:	55                   	push   %ebp
  801b73:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801b75:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b7a:	5d                   	pop    %ebp
  801b7b:	c3                   	ret    

00801b7c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b7c:	55                   	push   %ebp
  801b7d:	89 e5                	mov    %esp,%ebp
  801b7f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b82:	8d 45 10             	lea    0x10(%ebp),%eax
  801b85:	83 c0 04             	add    $0x4,%eax
  801b88:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b8b:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801b90:	85 c0                	test   %eax,%eax
  801b92:	74 16                	je     801baa <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b94:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801b99:	83 ec 08             	sub    $0x8,%esp
  801b9c:	50                   	push   %eax
  801b9d:	68 1c 26 80 00       	push   $0x80261c
  801ba2:	e8 75 e8 ff ff       	call   80041c <cprintf>
  801ba7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801baa:	a1 04 30 80 00       	mov    0x803004,%eax
  801baf:	83 ec 0c             	sub    $0xc,%esp
  801bb2:	ff 75 0c             	pushl  0xc(%ebp)
  801bb5:	ff 75 08             	pushl  0x8(%ebp)
  801bb8:	50                   	push   %eax
  801bb9:	68 24 26 80 00       	push   $0x802624
  801bbe:	6a 74                	push   $0x74
  801bc0:	e8 84 e8 ff ff       	call   800449 <cprintf_colored>
  801bc5:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801bc8:	8b 45 10             	mov    0x10(%ebp),%eax
  801bcb:	83 ec 08             	sub    $0x8,%esp
  801bce:	ff 75 f4             	pushl  -0xc(%ebp)
  801bd1:	50                   	push   %eax
  801bd2:	e8 d6 e7 ff ff       	call   8003ad <vcprintf>
  801bd7:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801bda:	83 ec 08             	sub    $0x8,%esp
  801bdd:	6a 00                	push   $0x0
  801bdf:	68 4c 26 80 00       	push   $0x80264c
  801be4:	e8 c4 e7 ff ff       	call   8003ad <vcprintf>
  801be9:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801bec:	e8 3d e7 ff ff       	call   80032e <exit>

	// should not return here
	while (1) ;
  801bf1:	eb fe                	jmp    801bf1 <_panic+0x75>

00801bf3 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801bf3:	55                   	push   %ebp
  801bf4:	89 e5                	mov    %esp,%ebp
  801bf6:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801bf9:	a1 20 30 80 00       	mov    0x803020,%eax
  801bfe:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c07:	39 c2                	cmp    %eax,%edx
  801c09:	74 14                	je     801c1f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801c0b:	83 ec 04             	sub    $0x4,%esp
  801c0e:	68 50 26 80 00       	push   $0x802650
  801c13:	6a 26                	push   $0x26
  801c15:	68 9c 26 80 00       	push   $0x80269c
  801c1a:	e8 5d ff ff ff       	call   801b7c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801c1f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801c26:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c2d:	e9 c5 00 00 00       	jmp    801cf7 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801c32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c35:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3f:	01 d0                	add    %edx,%eax
  801c41:	8b 00                	mov    (%eax),%eax
  801c43:	85 c0                	test   %eax,%eax
  801c45:	75 08                	jne    801c4f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801c47:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801c4a:	e9 a5 00 00 00       	jmp    801cf4 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801c4f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c56:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801c5d:	eb 69                	jmp    801cc8 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801c5f:	a1 20 30 80 00       	mov    0x803020,%eax
  801c64:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c6a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c6d:	89 d0                	mov    %edx,%eax
  801c6f:	01 c0                	add    %eax,%eax
  801c71:	01 d0                	add    %edx,%eax
  801c73:	c1 e0 03             	shl    $0x3,%eax
  801c76:	01 c8                	add    %ecx,%eax
  801c78:	8a 40 04             	mov    0x4(%eax),%al
  801c7b:	84 c0                	test   %al,%al
  801c7d:	75 46                	jne    801cc5 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c7f:	a1 20 30 80 00       	mov    0x803020,%eax
  801c84:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c8a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c8d:	89 d0                	mov    %edx,%eax
  801c8f:	01 c0                	add    %eax,%eax
  801c91:	01 d0                	add    %edx,%eax
  801c93:	c1 e0 03             	shl    $0x3,%eax
  801c96:	01 c8                	add    %ecx,%eax
  801c98:	8b 00                	mov    (%eax),%eax
  801c9a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c9d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ca0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801ca5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801ca7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801caa:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb4:	01 c8                	add    %ecx,%eax
  801cb6:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cb8:	39 c2                	cmp    %eax,%edx
  801cba:	75 09                	jne    801cc5 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801cbc:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801cc3:	eb 15                	jmp    801cda <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cc5:	ff 45 e8             	incl   -0x18(%ebp)
  801cc8:	a1 20 30 80 00       	mov    0x803020,%eax
  801ccd:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cd3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cd6:	39 c2                	cmp    %eax,%edx
  801cd8:	77 85                	ja     801c5f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801cda:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801cde:	75 14                	jne    801cf4 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801ce0:	83 ec 04             	sub    $0x4,%esp
  801ce3:	68 a8 26 80 00       	push   $0x8026a8
  801ce8:	6a 3a                	push   $0x3a
  801cea:	68 9c 26 80 00       	push   $0x80269c
  801cef:	e8 88 fe ff ff       	call   801b7c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801cf4:	ff 45 f0             	incl   -0x10(%ebp)
  801cf7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cfa:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801cfd:	0f 8c 2f ff ff ff    	jl     801c32 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801d03:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d0a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801d11:	eb 26                	jmp    801d39 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801d13:	a1 20 30 80 00       	mov    0x803020,%eax
  801d18:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d1e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d21:	89 d0                	mov    %edx,%eax
  801d23:	01 c0                	add    %eax,%eax
  801d25:	01 d0                	add    %edx,%eax
  801d27:	c1 e0 03             	shl    $0x3,%eax
  801d2a:	01 c8                	add    %ecx,%eax
  801d2c:	8a 40 04             	mov    0x4(%eax),%al
  801d2f:	3c 01                	cmp    $0x1,%al
  801d31:	75 03                	jne    801d36 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801d33:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d36:	ff 45 e0             	incl   -0x20(%ebp)
  801d39:	a1 20 30 80 00       	mov    0x803020,%eax
  801d3e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d47:	39 c2                	cmp    %eax,%edx
  801d49:	77 c8                	ja     801d13 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801d4b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d4e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801d51:	74 14                	je     801d67 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801d53:	83 ec 04             	sub    $0x4,%esp
  801d56:	68 fc 26 80 00       	push   $0x8026fc
  801d5b:	6a 44                	push   $0x44
  801d5d:	68 9c 26 80 00       	push   $0x80269c
  801d62:	e8 15 fe ff ff       	call   801b7c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801d67:	90                   	nop
  801d68:	c9                   	leave  
  801d69:	c3                   	ret    
  801d6a:	66 90                	xchg   %ax,%ax

00801d6c <__udivdi3>:
  801d6c:	55                   	push   %ebp
  801d6d:	57                   	push   %edi
  801d6e:	56                   	push   %esi
  801d6f:	53                   	push   %ebx
  801d70:	83 ec 1c             	sub    $0x1c,%esp
  801d73:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d77:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d7b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d7f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d83:	89 ca                	mov    %ecx,%edx
  801d85:	89 f8                	mov    %edi,%eax
  801d87:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d8b:	85 f6                	test   %esi,%esi
  801d8d:	75 2d                	jne    801dbc <__udivdi3+0x50>
  801d8f:	39 cf                	cmp    %ecx,%edi
  801d91:	77 65                	ja     801df8 <__udivdi3+0x8c>
  801d93:	89 fd                	mov    %edi,%ebp
  801d95:	85 ff                	test   %edi,%edi
  801d97:	75 0b                	jne    801da4 <__udivdi3+0x38>
  801d99:	b8 01 00 00 00       	mov    $0x1,%eax
  801d9e:	31 d2                	xor    %edx,%edx
  801da0:	f7 f7                	div    %edi
  801da2:	89 c5                	mov    %eax,%ebp
  801da4:	31 d2                	xor    %edx,%edx
  801da6:	89 c8                	mov    %ecx,%eax
  801da8:	f7 f5                	div    %ebp
  801daa:	89 c1                	mov    %eax,%ecx
  801dac:	89 d8                	mov    %ebx,%eax
  801dae:	f7 f5                	div    %ebp
  801db0:	89 cf                	mov    %ecx,%edi
  801db2:	89 fa                	mov    %edi,%edx
  801db4:	83 c4 1c             	add    $0x1c,%esp
  801db7:	5b                   	pop    %ebx
  801db8:	5e                   	pop    %esi
  801db9:	5f                   	pop    %edi
  801dba:	5d                   	pop    %ebp
  801dbb:	c3                   	ret    
  801dbc:	39 ce                	cmp    %ecx,%esi
  801dbe:	77 28                	ja     801de8 <__udivdi3+0x7c>
  801dc0:	0f bd fe             	bsr    %esi,%edi
  801dc3:	83 f7 1f             	xor    $0x1f,%edi
  801dc6:	75 40                	jne    801e08 <__udivdi3+0x9c>
  801dc8:	39 ce                	cmp    %ecx,%esi
  801dca:	72 0a                	jb     801dd6 <__udivdi3+0x6a>
  801dcc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801dd0:	0f 87 9e 00 00 00    	ja     801e74 <__udivdi3+0x108>
  801dd6:	b8 01 00 00 00       	mov    $0x1,%eax
  801ddb:	89 fa                	mov    %edi,%edx
  801ddd:	83 c4 1c             	add    $0x1c,%esp
  801de0:	5b                   	pop    %ebx
  801de1:	5e                   	pop    %esi
  801de2:	5f                   	pop    %edi
  801de3:	5d                   	pop    %ebp
  801de4:	c3                   	ret    
  801de5:	8d 76 00             	lea    0x0(%esi),%esi
  801de8:	31 ff                	xor    %edi,%edi
  801dea:	31 c0                	xor    %eax,%eax
  801dec:	89 fa                	mov    %edi,%edx
  801dee:	83 c4 1c             	add    $0x1c,%esp
  801df1:	5b                   	pop    %ebx
  801df2:	5e                   	pop    %esi
  801df3:	5f                   	pop    %edi
  801df4:	5d                   	pop    %ebp
  801df5:	c3                   	ret    
  801df6:	66 90                	xchg   %ax,%ax
  801df8:	89 d8                	mov    %ebx,%eax
  801dfa:	f7 f7                	div    %edi
  801dfc:	31 ff                	xor    %edi,%edi
  801dfe:	89 fa                	mov    %edi,%edx
  801e00:	83 c4 1c             	add    $0x1c,%esp
  801e03:	5b                   	pop    %ebx
  801e04:	5e                   	pop    %esi
  801e05:	5f                   	pop    %edi
  801e06:	5d                   	pop    %ebp
  801e07:	c3                   	ret    
  801e08:	bd 20 00 00 00       	mov    $0x20,%ebp
  801e0d:	89 eb                	mov    %ebp,%ebx
  801e0f:	29 fb                	sub    %edi,%ebx
  801e11:	89 f9                	mov    %edi,%ecx
  801e13:	d3 e6                	shl    %cl,%esi
  801e15:	89 c5                	mov    %eax,%ebp
  801e17:	88 d9                	mov    %bl,%cl
  801e19:	d3 ed                	shr    %cl,%ebp
  801e1b:	89 e9                	mov    %ebp,%ecx
  801e1d:	09 f1                	or     %esi,%ecx
  801e1f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801e23:	89 f9                	mov    %edi,%ecx
  801e25:	d3 e0                	shl    %cl,%eax
  801e27:	89 c5                	mov    %eax,%ebp
  801e29:	89 d6                	mov    %edx,%esi
  801e2b:	88 d9                	mov    %bl,%cl
  801e2d:	d3 ee                	shr    %cl,%esi
  801e2f:	89 f9                	mov    %edi,%ecx
  801e31:	d3 e2                	shl    %cl,%edx
  801e33:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e37:	88 d9                	mov    %bl,%cl
  801e39:	d3 e8                	shr    %cl,%eax
  801e3b:	09 c2                	or     %eax,%edx
  801e3d:	89 d0                	mov    %edx,%eax
  801e3f:	89 f2                	mov    %esi,%edx
  801e41:	f7 74 24 0c          	divl   0xc(%esp)
  801e45:	89 d6                	mov    %edx,%esi
  801e47:	89 c3                	mov    %eax,%ebx
  801e49:	f7 e5                	mul    %ebp
  801e4b:	39 d6                	cmp    %edx,%esi
  801e4d:	72 19                	jb     801e68 <__udivdi3+0xfc>
  801e4f:	74 0b                	je     801e5c <__udivdi3+0xf0>
  801e51:	89 d8                	mov    %ebx,%eax
  801e53:	31 ff                	xor    %edi,%edi
  801e55:	e9 58 ff ff ff       	jmp    801db2 <__udivdi3+0x46>
  801e5a:	66 90                	xchg   %ax,%ax
  801e5c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e60:	89 f9                	mov    %edi,%ecx
  801e62:	d3 e2                	shl    %cl,%edx
  801e64:	39 c2                	cmp    %eax,%edx
  801e66:	73 e9                	jae    801e51 <__udivdi3+0xe5>
  801e68:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e6b:	31 ff                	xor    %edi,%edi
  801e6d:	e9 40 ff ff ff       	jmp    801db2 <__udivdi3+0x46>
  801e72:	66 90                	xchg   %ax,%ax
  801e74:	31 c0                	xor    %eax,%eax
  801e76:	e9 37 ff ff ff       	jmp    801db2 <__udivdi3+0x46>
  801e7b:	90                   	nop

00801e7c <__umoddi3>:
  801e7c:	55                   	push   %ebp
  801e7d:	57                   	push   %edi
  801e7e:	56                   	push   %esi
  801e7f:	53                   	push   %ebx
  801e80:	83 ec 1c             	sub    $0x1c,%esp
  801e83:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e87:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e8f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e93:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e97:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e9b:	89 f3                	mov    %esi,%ebx
  801e9d:	89 fa                	mov    %edi,%edx
  801e9f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ea3:	89 34 24             	mov    %esi,(%esp)
  801ea6:	85 c0                	test   %eax,%eax
  801ea8:	75 1a                	jne    801ec4 <__umoddi3+0x48>
  801eaa:	39 f7                	cmp    %esi,%edi
  801eac:	0f 86 a2 00 00 00    	jbe    801f54 <__umoddi3+0xd8>
  801eb2:	89 c8                	mov    %ecx,%eax
  801eb4:	89 f2                	mov    %esi,%edx
  801eb6:	f7 f7                	div    %edi
  801eb8:	89 d0                	mov    %edx,%eax
  801eba:	31 d2                	xor    %edx,%edx
  801ebc:	83 c4 1c             	add    $0x1c,%esp
  801ebf:	5b                   	pop    %ebx
  801ec0:	5e                   	pop    %esi
  801ec1:	5f                   	pop    %edi
  801ec2:	5d                   	pop    %ebp
  801ec3:	c3                   	ret    
  801ec4:	39 f0                	cmp    %esi,%eax
  801ec6:	0f 87 ac 00 00 00    	ja     801f78 <__umoddi3+0xfc>
  801ecc:	0f bd e8             	bsr    %eax,%ebp
  801ecf:	83 f5 1f             	xor    $0x1f,%ebp
  801ed2:	0f 84 ac 00 00 00    	je     801f84 <__umoddi3+0x108>
  801ed8:	bf 20 00 00 00       	mov    $0x20,%edi
  801edd:	29 ef                	sub    %ebp,%edi
  801edf:	89 fe                	mov    %edi,%esi
  801ee1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ee5:	89 e9                	mov    %ebp,%ecx
  801ee7:	d3 e0                	shl    %cl,%eax
  801ee9:	89 d7                	mov    %edx,%edi
  801eeb:	89 f1                	mov    %esi,%ecx
  801eed:	d3 ef                	shr    %cl,%edi
  801eef:	09 c7                	or     %eax,%edi
  801ef1:	89 e9                	mov    %ebp,%ecx
  801ef3:	d3 e2                	shl    %cl,%edx
  801ef5:	89 14 24             	mov    %edx,(%esp)
  801ef8:	89 d8                	mov    %ebx,%eax
  801efa:	d3 e0                	shl    %cl,%eax
  801efc:	89 c2                	mov    %eax,%edx
  801efe:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f02:	d3 e0                	shl    %cl,%eax
  801f04:	89 44 24 04          	mov    %eax,0x4(%esp)
  801f08:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f0c:	89 f1                	mov    %esi,%ecx
  801f0e:	d3 e8                	shr    %cl,%eax
  801f10:	09 d0                	or     %edx,%eax
  801f12:	d3 eb                	shr    %cl,%ebx
  801f14:	89 da                	mov    %ebx,%edx
  801f16:	f7 f7                	div    %edi
  801f18:	89 d3                	mov    %edx,%ebx
  801f1a:	f7 24 24             	mull   (%esp)
  801f1d:	89 c6                	mov    %eax,%esi
  801f1f:	89 d1                	mov    %edx,%ecx
  801f21:	39 d3                	cmp    %edx,%ebx
  801f23:	0f 82 87 00 00 00    	jb     801fb0 <__umoddi3+0x134>
  801f29:	0f 84 91 00 00 00    	je     801fc0 <__umoddi3+0x144>
  801f2f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801f33:	29 f2                	sub    %esi,%edx
  801f35:	19 cb                	sbb    %ecx,%ebx
  801f37:	89 d8                	mov    %ebx,%eax
  801f39:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801f3d:	d3 e0                	shl    %cl,%eax
  801f3f:	89 e9                	mov    %ebp,%ecx
  801f41:	d3 ea                	shr    %cl,%edx
  801f43:	09 d0                	or     %edx,%eax
  801f45:	89 e9                	mov    %ebp,%ecx
  801f47:	d3 eb                	shr    %cl,%ebx
  801f49:	89 da                	mov    %ebx,%edx
  801f4b:	83 c4 1c             	add    $0x1c,%esp
  801f4e:	5b                   	pop    %ebx
  801f4f:	5e                   	pop    %esi
  801f50:	5f                   	pop    %edi
  801f51:	5d                   	pop    %ebp
  801f52:	c3                   	ret    
  801f53:	90                   	nop
  801f54:	89 fd                	mov    %edi,%ebp
  801f56:	85 ff                	test   %edi,%edi
  801f58:	75 0b                	jne    801f65 <__umoddi3+0xe9>
  801f5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801f5f:	31 d2                	xor    %edx,%edx
  801f61:	f7 f7                	div    %edi
  801f63:	89 c5                	mov    %eax,%ebp
  801f65:	89 f0                	mov    %esi,%eax
  801f67:	31 d2                	xor    %edx,%edx
  801f69:	f7 f5                	div    %ebp
  801f6b:	89 c8                	mov    %ecx,%eax
  801f6d:	f7 f5                	div    %ebp
  801f6f:	89 d0                	mov    %edx,%eax
  801f71:	e9 44 ff ff ff       	jmp    801eba <__umoddi3+0x3e>
  801f76:	66 90                	xchg   %ax,%ax
  801f78:	89 c8                	mov    %ecx,%eax
  801f7a:	89 f2                	mov    %esi,%edx
  801f7c:	83 c4 1c             	add    $0x1c,%esp
  801f7f:	5b                   	pop    %ebx
  801f80:	5e                   	pop    %esi
  801f81:	5f                   	pop    %edi
  801f82:	5d                   	pop    %ebp
  801f83:	c3                   	ret    
  801f84:	3b 04 24             	cmp    (%esp),%eax
  801f87:	72 06                	jb     801f8f <__umoddi3+0x113>
  801f89:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f8d:	77 0f                	ja     801f9e <__umoddi3+0x122>
  801f8f:	89 f2                	mov    %esi,%edx
  801f91:	29 f9                	sub    %edi,%ecx
  801f93:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f97:	89 14 24             	mov    %edx,(%esp)
  801f9a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f9e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801fa2:	8b 14 24             	mov    (%esp),%edx
  801fa5:	83 c4 1c             	add    $0x1c,%esp
  801fa8:	5b                   	pop    %ebx
  801fa9:	5e                   	pop    %esi
  801faa:	5f                   	pop    %edi
  801fab:	5d                   	pop    %ebp
  801fac:	c3                   	ret    
  801fad:	8d 76 00             	lea    0x0(%esi),%esi
  801fb0:	2b 04 24             	sub    (%esp),%eax
  801fb3:	19 fa                	sbb    %edi,%edx
  801fb5:	89 d1                	mov    %edx,%ecx
  801fb7:	89 c6                	mov    %eax,%esi
  801fb9:	e9 71 ff ff ff       	jmp    801f2f <__umoddi3+0xb3>
  801fbe:	66 90                	xchg   %ax,%ax
  801fc0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801fc4:	72 ea                	jb     801fb0 <__umoddi3+0x134>
  801fc6:	89 d9                	mov    %ebx,%ecx
  801fc8:	e9 62 ff ff ff       	jmp    801f2f <__umoddi3+0xb3>
