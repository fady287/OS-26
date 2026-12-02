
obj/user/game:     file format elf32-i386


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
  800031:	e8 98 00 00 00       	call   8000ce <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	int i=28;
  80003e:	c7 45 f4 1c 00 00 00 	movl   $0x1c,-0xc(%ebp)
	int txtClr = TEXT_black;
  800045:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	for(;i<128; i++)
  80004c:	eb 77                	jmp    8000c5 <_main+0x8d>
	{
		txtClr = (txtClr + 1) % 16;
  80004e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800051:	40                   	inc    %eax
  800052:	25 0f 00 00 80       	and    $0x8000000f,%eax
  800057:	85 c0                	test   %eax,%eax
  800059:	79 05                	jns    800060 <_main+0x28>
  80005b:	48                   	dec    %eax
  80005c:	83 c8 f0             	or     $0xfffffff0,%eax
  80005f:	40                   	inc    %eax
  800060:	89 45 f0             	mov    %eax,-0x10(%ebp)
		int c=0;
  800063:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for(;c<10; c++)
  80006a:	eb 19                	jmp    800085 <_main+0x4d>
		{
			cprintf_colored(txtClr, "%~%c",i);
  80006c:	83 ec 04             	sub    $0x4,%esp
  80006f:	ff 75 f4             	pushl  -0xc(%ebp)
  800072:	68 c0 1c 80 00       	push   $0x801cc0
  800077:	ff 75 f0             	pushl  -0x10(%ebp)
  80007a:	e8 bd 03 00 00       	call   80043c <cprintf_colored>
  80007f:	83 c4 10             	add    $0x10,%esp
	int txtClr = TEXT_black;
	for(;i<128; i++)
	{
		txtClr = (txtClr + 1) % 16;
		int c=0;
		for(;c<10; c++)
  800082:	ff 45 ec             	incl   -0x14(%ebp)
  800085:	83 7d ec 09          	cmpl   $0x9,-0x14(%ebp)
  800089:	7e e1                	jle    80006c <_main+0x34>
		{
			cprintf_colored(txtClr, "%~%c",i);
		}
		int d=0;
  80008b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		for(; d< 5000000; d++);
  800092:	eb 03                	jmp    800097 <_main+0x5f>
  800094:	ff 45 e8             	incl   -0x18(%ebp)
  800097:	81 7d e8 3f 4b 4c 00 	cmpl   $0x4c4b3f,-0x18(%ebp)
  80009e:	7e f4                	jle    800094 <_main+0x5c>
		c=0;
  8000a0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for(;c<10; c++)
  8000a7:	eb 13                	jmp    8000bc <_main+0x84>
		{
			cprintf("%~\b");
  8000a9:	83 ec 0c             	sub    $0xc,%esp
  8000ac:	68 c5 1c 80 00       	push   $0x801cc5
  8000b1:	e8 59 03 00 00       	call   80040f <cprintf>
  8000b6:	83 c4 10             	add    $0x10,%esp
			cprintf_colored(txtClr, "%~%c",i);
		}
		int d=0;
		for(; d< 5000000; d++);
		c=0;
		for(;c<10; c++)
  8000b9:	ff 45 ec             	incl   -0x14(%ebp)
  8000bc:	83 7d ec 09          	cmpl   $0x9,-0x14(%ebp)
  8000c0:	7e e7                	jle    8000a9 <_main+0x71>
void
_main(void)
{
	int i=28;
	int txtClr = TEXT_black;
	for(;i<128; i++)
  8000c2:	ff 45 f4             	incl   -0xc(%ebp)
  8000c5:	83 7d f4 7f          	cmpl   $0x7f,-0xc(%ebp)
  8000c9:	7e 83                	jle    80004e <_main+0x16>
		{
			cprintf("%~\b");
		}
	}

	return;
  8000cb:	90                   	nop
}
  8000cc:	c9                   	leave  
  8000cd:	c3                   	ret    

008000ce <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000ce:	55                   	push   %ebp
  8000cf:	89 e5                	mov    %esp,%ebp
  8000d1:	57                   	push   %edi
  8000d2:	56                   	push   %esi
  8000d3:	53                   	push   %ebx
  8000d4:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000da:	e8 fc 14 00 00       	call   8015db <sys_getenvindex>
  8000df:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000e2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000e5:	89 d0                	mov    %edx,%eax
  8000e7:	c1 e0 03             	shl    $0x3,%eax
  8000ea:	01 d0                	add    %edx,%eax
  8000ec:	c1 e0 07             	shl    $0x7,%eax
  8000ef:	01 d0                	add    %edx,%eax
  8000f1:	c1 e0 02             	shl    $0x2,%eax
  8000f4:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000f9:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000fe:	a1 20 30 80 00       	mov    0x803020,%eax
  800103:	8a 40 18             	mov    0x18(%eax),%al
  800106:	84 c0                	test   %al,%al
  800108:	74 0d                	je     800117 <libmain+0x49>
		binaryname = myEnv->prog_name;
  80010a:	a1 20 30 80 00       	mov    0x803020,%eax
  80010f:	83 c0 18             	add    $0x18,%eax
  800112:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800117:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80011b:	7e 0a                	jle    800127 <libmain+0x59>
		binaryname = argv[0];
  80011d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800120:	8b 00                	mov    (%eax),%eax
  800122:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800127:	83 ec 08             	sub    $0x8,%esp
  80012a:	ff 75 0c             	pushl  0xc(%ebp)
  80012d:	ff 75 08             	pushl  0x8(%ebp)
  800130:	e8 03 ff ff ff       	call   800038 <_main>
  800135:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800138:	a1 00 30 80 00       	mov    0x803000,%eax
  80013d:	85 c0                	test   %eax,%eax
  80013f:	0f 84 b8 01 00 00    	je     8002fd <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800145:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80014b:	bb 08 1e 80 00       	mov    $0x801e08,%ebx
  800150:	ba 0e 00 00 00       	mov    $0xe,%edx
  800155:	89 c7                	mov    %eax,%edi
  800157:	89 de                	mov    %ebx,%esi
  800159:	89 d1                	mov    %edx,%ecx
  80015b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80015d:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800163:	b9 56 00 00 00       	mov    $0x56,%ecx
  800168:	b0 00                	mov    $0x0,%al
  80016a:	89 d7                	mov    %edx,%edi
  80016c:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80016e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800175:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800178:	83 ec 08             	sub    $0x8,%esp
  80017b:	50                   	push   %eax
  80017c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800182:	50                   	push   %eax
  800183:	e8 53 16 00 00       	call   8017db <sys_utilities>
  800188:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80018b:	e8 d3 11 00 00       	call   801363 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800190:	83 ec 0c             	sub    $0xc,%esp
  800193:	68 e4 1c 80 00       	push   $0x801ce4
  800198:	e8 72 02 00 00       	call   80040f <cprintf>
  80019d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001a3:	85 c0                	test   %eax,%eax
  8001a5:	74 58                	je     8001ff <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001a7:	e8 4d 16 00 00       	call   8017f9 <sys_get_optimal_num_faults>
  8001ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001af:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b5:	bb 6c 1e 80 00       	mov    $0x801e6c,%ebx
  8001ba:	ba 11 00 00 00       	mov    $0x11,%edx
  8001bf:	89 c7                	mov    %eax,%edi
  8001c1:	89 de                	mov    %ebx,%esi
  8001c3:	89 d1                	mov    %edx,%ecx
  8001c5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c7:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001ca:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001cf:	b0 00                	mov    $0x0,%al
  8001d1:	89 d7                	mov    %edx,%edi
  8001d3:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	ff 75 dc             	pushl  -0x24(%ebp)
  8001db:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001e1:	50                   	push   %eax
  8001e2:	e8 f4 15 00 00       	call   8017db <sys_utilities>
  8001e7:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001ea:	83 ec 08             	sub    $0x8,%esp
  8001ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f0:	68 0c 1d 80 00       	push   $0x801d0c
  8001f5:	e8 15 02 00 00       	call   80040f <cprintf>
  8001fa:	83 c4 10             	add    $0x10,%esp
  8001fd:	eb 59                	jmp    800258 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800204:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80020a:	a1 20 30 80 00       	mov    0x803020,%eax
  80020f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800215:	83 ec 04             	sub    $0x4,%esp
  800218:	52                   	push   %edx
  800219:	50                   	push   %eax
  80021a:	68 30 1d 80 00       	push   $0x801d30
  80021f:	e8 eb 01 00 00       	call   80040f <cprintf>
  800224:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800227:	a1 20 30 80 00       	mov    0x803020,%eax
  80022c:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800232:	a1 20 30 80 00       	mov    0x803020,%eax
  800237:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80023d:	a1 20 30 80 00       	mov    0x803020,%eax
  800242:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800248:	51                   	push   %ecx
  800249:	52                   	push   %edx
  80024a:	50                   	push   %eax
  80024b:	68 58 1d 80 00       	push   $0x801d58
  800250:	e8 ba 01 00 00       	call   80040f <cprintf>
  800255:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800258:	a1 20 30 80 00       	mov    0x803020,%eax
  80025d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800263:	83 ec 08             	sub    $0x8,%esp
  800266:	50                   	push   %eax
  800267:	68 b0 1d 80 00       	push   $0x801db0
  80026c:	e8 9e 01 00 00       	call   80040f <cprintf>
  800271:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800274:	83 ec 0c             	sub    $0xc,%esp
  800277:	68 c4 1d 80 00       	push   $0x801dc4
  80027c:	e8 8e 01 00 00       	call   80040f <cprintf>
  800281:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800284:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80028b:	eb 29                	jmp    8002b6 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80028d:	a1 20 30 80 00       	mov    0x803020,%eax
  800292:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800295:	81 c2 74 04 00 00    	add    $0x474,%edx
  80029b:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80029f:	83 ec 04             	sub    $0x4,%esp
  8002a2:	50                   	push   %eax
  8002a3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a6:	68 db 1d 80 00       	push   $0x801ddb
  8002ab:	e8 5f 01 00 00       	call   80040f <cprintf>
  8002b0:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002b3:	ff 45 e4             	incl   -0x1c(%ebp)
  8002b6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002ba:	7e d1                	jle    80028d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002bc:	83 ec 0c             	sub    $0xc,%esp
  8002bf:	68 ea 1d 80 00       	push   $0x801dea
  8002c4:	e8 46 01 00 00       	call   80040f <cprintf>
  8002c9:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d1:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002d7:	83 ec 08             	sub    $0x8,%esp
  8002da:	50                   	push   %eax
  8002db:	68 ee 1d 80 00       	push   $0x801dee
  8002e0:	e8 2a 01 00 00       	call   80040f <cprintf>
  8002e5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002e8:	83 ec 0c             	sub    $0xc,%esp
  8002eb:	68 e4 1c 80 00       	push   $0x801ce4
  8002f0:	e8 1a 01 00 00       	call   80040f <cprintf>
  8002f5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002f8:	e8 80 10 00 00       	call   80137d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002fd:	e8 1f 00 00 00       	call   800321 <exit>
}
  800302:	90                   	nop
  800303:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800306:	5b                   	pop    %ebx
  800307:	5e                   	pop    %esi
  800308:	5f                   	pop    %edi
  800309:	5d                   	pop    %ebp
  80030a:	c3                   	ret    

0080030b <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80030b:	55                   	push   %ebp
  80030c:	89 e5                	mov    %esp,%ebp
  80030e:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800311:	83 ec 0c             	sub    $0xc,%esp
  800314:	6a 00                	push   $0x0
  800316:	e8 8c 12 00 00       	call   8015a7 <sys_destroy_env>
  80031b:	83 c4 10             	add    $0x10,%esp
}
  80031e:	90                   	nop
  80031f:	c9                   	leave  
  800320:	c3                   	ret    

00800321 <exit>:

void
exit(void)
{
  800321:	55                   	push   %ebp
  800322:	89 e5                	mov    %esp,%ebp
  800324:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800327:	e8 e1 12 00 00       	call   80160d <sys_exit_env>
}
  80032c:	90                   	nop
  80032d:	c9                   	leave  
  80032e:	c3                   	ret    

0080032f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80032f:	55                   	push   %ebp
  800330:	89 e5                	mov    %esp,%ebp
  800332:	53                   	push   %ebx
  800333:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800336:	8b 45 0c             	mov    0xc(%ebp),%eax
  800339:	8b 00                	mov    (%eax),%eax
  80033b:	8d 48 01             	lea    0x1(%eax),%ecx
  80033e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800341:	89 0a                	mov    %ecx,(%edx)
  800343:	8b 55 08             	mov    0x8(%ebp),%edx
  800346:	88 d1                	mov    %dl,%cl
  800348:	8b 55 0c             	mov    0xc(%ebp),%edx
  80034b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80034f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800352:	8b 00                	mov    (%eax),%eax
  800354:	3d ff 00 00 00       	cmp    $0xff,%eax
  800359:	75 30                	jne    80038b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80035b:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  800361:	a0 40 30 80 00       	mov    0x803040,%al
  800366:	0f b6 c0             	movzbl %al,%eax
  800369:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80036c:	8b 09                	mov    (%ecx),%ecx
  80036e:	89 cb                	mov    %ecx,%ebx
  800370:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800373:	83 c1 08             	add    $0x8,%ecx
  800376:	52                   	push   %edx
  800377:	50                   	push   %eax
  800378:	53                   	push   %ebx
  800379:	51                   	push   %ecx
  80037a:	e8 a0 0f 00 00       	call   80131f <sys_cputs>
  80037f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800382:	8b 45 0c             	mov    0xc(%ebp),%eax
  800385:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80038b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038e:	8b 40 04             	mov    0x4(%eax),%eax
  800391:	8d 50 01             	lea    0x1(%eax),%edx
  800394:	8b 45 0c             	mov    0xc(%ebp),%eax
  800397:	89 50 04             	mov    %edx,0x4(%eax)
}
  80039a:	90                   	nop
  80039b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80039e:	c9                   	leave  
  80039f:	c3                   	ret    

008003a0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003a0:	55                   	push   %ebp
  8003a1:	89 e5                	mov    %esp,%ebp
  8003a3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003a9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003b0:	00 00 00 
	b.cnt = 0;
  8003b3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003ba:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003bd:	ff 75 0c             	pushl  0xc(%ebp)
  8003c0:	ff 75 08             	pushl  0x8(%ebp)
  8003c3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003c9:	50                   	push   %eax
  8003ca:	68 2f 03 80 00       	push   $0x80032f
  8003cf:	e8 5a 02 00 00       	call   80062e <vprintfmt>
  8003d4:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003d7:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8003dd:	a0 40 30 80 00       	mov    0x803040,%al
  8003e2:	0f b6 c0             	movzbl %al,%eax
  8003e5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003eb:	52                   	push   %edx
  8003ec:	50                   	push   %eax
  8003ed:	51                   	push   %ecx
  8003ee:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003f4:	83 c0 08             	add    $0x8,%eax
  8003f7:	50                   	push   %eax
  8003f8:	e8 22 0f 00 00       	call   80131f <sys_cputs>
  8003fd:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800400:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800407:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80040d:	c9                   	leave  
  80040e:	c3                   	ret    

0080040f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80040f:	55                   	push   %ebp
  800410:	89 e5                	mov    %esp,%ebp
  800412:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800415:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80041c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80041f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800422:	8b 45 08             	mov    0x8(%ebp),%eax
  800425:	83 ec 08             	sub    $0x8,%esp
  800428:	ff 75 f4             	pushl  -0xc(%ebp)
  80042b:	50                   	push   %eax
  80042c:	e8 6f ff ff ff       	call   8003a0 <vcprintf>
  800431:	83 c4 10             	add    $0x10,%esp
  800434:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800437:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80043a:	c9                   	leave  
  80043b:	c3                   	ret    

0080043c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80043c:	55                   	push   %ebp
  80043d:	89 e5                	mov    %esp,%ebp
  80043f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800442:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800449:	8b 45 08             	mov    0x8(%ebp),%eax
  80044c:	c1 e0 08             	shl    $0x8,%eax
  80044f:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  800454:	8d 45 0c             	lea    0xc(%ebp),%eax
  800457:	83 c0 04             	add    $0x4,%eax
  80045a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80045d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800460:	83 ec 08             	sub    $0x8,%esp
  800463:	ff 75 f4             	pushl  -0xc(%ebp)
  800466:	50                   	push   %eax
  800467:	e8 34 ff ff ff       	call   8003a0 <vcprintf>
  80046c:	83 c4 10             	add    $0x10,%esp
  80046f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800472:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800479:	07 00 00 

	return cnt;
  80047c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80047f:	c9                   	leave  
  800480:	c3                   	ret    

00800481 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800481:	55                   	push   %ebp
  800482:	89 e5                	mov    %esp,%ebp
  800484:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800487:	e8 d7 0e 00 00       	call   801363 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80048c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80048f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800492:	8b 45 08             	mov    0x8(%ebp),%eax
  800495:	83 ec 08             	sub    $0x8,%esp
  800498:	ff 75 f4             	pushl  -0xc(%ebp)
  80049b:	50                   	push   %eax
  80049c:	e8 ff fe ff ff       	call   8003a0 <vcprintf>
  8004a1:	83 c4 10             	add    $0x10,%esp
  8004a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004a7:	e8 d1 0e 00 00       	call   80137d <sys_unlock_cons>
	return cnt;
  8004ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004af:	c9                   	leave  
  8004b0:	c3                   	ret    

008004b1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004b1:	55                   	push   %ebp
  8004b2:	89 e5                	mov    %esp,%ebp
  8004b4:	53                   	push   %ebx
  8004b5:	83 ec 14             	sub    $0x14,%esp
  8004b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8004bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004be:	8b 45 14             	mov    0x14(%ebp),%eax
  8004c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004c4:	8b 45 18             	mov    0x18(%ebp),%eax
  8004c7:	ba 00 00 00 00       	mov    $0x0,%edx
  8004cc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004cf:	77 55                	ja     800526 <printnum+0x75>
  8004d1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004d4:	72 05                	jb     8004db <printnum+0x2a>
  8004d6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004d9:	77 4b                	ja     800526 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004db:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004de:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004e1:	8b 45 18             	mov    0x18(%ebp),%eax
  8004e4:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e9:	52                   	push   %edx
  8004ea:	50                   	push   %eax
  8004eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ee:	ff 75 f0             	pushl  -0x10(%ebp)
  8004f1:	e8 62 15 00 00       	call   801a58 <__udivdi3>
  8004f6:	83 c4 10             	add    $0x10,%esp
  8004f9:	83 ec 04             	sub    $0x4,%esp
  8004fc:	ff 75 20             	pushl  0x20(%ebp)
  8004ff:	53                   	push   %ebx
  800500:	ff 75 18             	pushl  0x18(%ebp)
  800503:	52                   	push   %edx
  800504:	50                   	push   %eax
  800505:	ff 75 0c             	pushl  0xc(%ebp)
  800508:	ff 75 08             	pushl  0x8(%ebp)
  80050b:	e8 a1 ff ff ff       	call   8004b1 <printnum>
  800510:	83 c4 20             	add    $0x20,%esp
  800513:	eb 1a                	jmp    80052f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800515:	83 ec 08             	sub    $0x8,%esp
  800518:	ff 75 0c             	pushl  0xc(%ebp)
  80051b:	ff 75 20             	pushl  0x20(%ebp)
  80051e:	8b 45 08             	mov    0x8(%ebp),%eax
  800521:	ff d0                	call   *%eax
  800523:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800526:	ff 4d 1c             	decl   0x1c(%ebp)
  800529:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80052d:	7f e6                	jg     800515 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80052f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800532:	bb 00 00 00 00       	mov    $0x0,%ebx
  800537:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80053a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80053d:	53                   	push   %ebx
  80053e:	51                   	push   %ecx
  80053f:	52                   	push   %edx
  800540:	50                   	push   %eax
  800541:	e8 22 16 00 00       	call   801b68 <__umoddi3>
  800546:	83 c4 10             	add    $0x10,%esp
  800549:	05 f4 20 80 00       	add    $0x8020f4,%eax
  80054e:	8a 00                	mov    (%eax),%al
  800550:	0f be c0             	movsbl %al,%eax
  800553:	83 ec 08             	sub    $0x8,%esp
  800556:	ff 75 0c             	pushl  0xc(%ebp)
  800559:	50                   	push   %eax
  80055a:	8b 45 08             	mov    0x8(%ebp),%eax
  80055d:	ff d0                	call   *%eax
  80055f:	83 c4 10             	add    $0x10,%esp
}
  800562:	90                   	nop
  800563:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800566:	c9                   	leave  
  800567:	c3                   	ret    

00800568 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800568:	55                   	push   %ebp
  800569:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80056b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80056f:	7e 1c                	jle    80058d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800571:	8b 45 08             	mov    0x8(%ebp),%eax
  800574:	8b 00                	mov    (%eax),%eax
  800576:	8d 50 08             	lea    0x8(%eax),%edx
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	89 10                	mov    %edx,(%eax)
  80057e:	8b 45 08             	mov    0x8(%ebp),%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	83 e8 08             	sub    $0x8,%eax
  800586:	8b 50 04             	mov    0x4(%eax),%edx
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	eb 40                	jmp    8005cd <getuint+0x65>
	else if (lflag)
  80058d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800591:	74 1e                	je     8005b1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800593:	8b 45 08             	mov    0x8(%ebp),%eax
  800596:	8b 00                	mov    (%eax),%eax
  800598:	8d 50 04             	lea    0x4(%eax),%edx
  80059b:	8b 45 08             	mov    0x8(%ebp),%eax
  80059e:	89 10                	mov    %edx,(%eax)
  8005a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	83 e8 04             	sub    $0x4,%eax
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	ba 00 00 00 00       	mov    $0x0,%edx
  8005af:	eb 1c                	jmp    8005cd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b4:	8b 00                	mov    (%eax),%eax
  8005b6:	8d 50 04             	lea    0x4(%eax),%edx
  8005b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bc:	89 10                	mov    %edx,(%eax)
  8005be:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c1:	8b 00                	mov    (%eax),%eax
  8005c3:	83 e8 04             	sub    $0x4,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005cd:	5d                   	pop    %ebp
  8005ce:	c3                   	ret    

008005cf <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005cf:	55                   	push   %ebp
  8005d0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005d2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005d6:	7e 1c                	jle    8005f4 <getint+0x25>
		return va_arg(*ap, long long);
  8005d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005db:	8b 00                	mov    (%eax),%eax
  8005dd:	8d 50 08             	lea    0x8(%eax),%edx
  8005e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e3:	89 10                	mov    %edx,(%eax)
  8005e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e8:	8b 00                	mov    (%eax),%eax
  8005ea:	83 e8 08             	sub    $0x8,%eax
  8005ed:	8b 50 04             	mov    0x4(%eax),%edx
  8005f0:	8b 00                	mov    (%eax),%eax
  8005f2:	eb 38                	jmp    80062c <getint+0x5d>
	else if (lflag)
  8005f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005f8:	74 1a                	je     800614 <getint+0x45>
		return va_arg(*ap, long);
  8005fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fd:	8b 00                	mov    (%eax),%eax
  8005ff:	8d 50 04             	lea    0x4(%eax),%edx
  800602:	8b 45 08             	mov    0x8(%ebp),%eax
  800605:	89 10                	mov    %edx,(%eax)
  800607:	8b 45 08             	mov    0x8(%ebp),%eax
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	83 e8 04             	sub    $0x4,%eax
  80060f:	8b 00                	mov    (%eax),%eax
  800611:	99                   	cltd   
  800612:	eb 18                	jmp    80062c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800614:	8b 45 08             	mov    0x8(%ebp),%eax
  800617:	8b 00                	mov    (%eax),%eax
  800619:	8d 50 04             	lea    0x4(%eax),%edx
  80061c:	8b 45 08             	mov    0x8(%ebp),%eax
  80061f:	89 10                	mov    %edx,(%eax)
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	8b 00                	mov    (%eax),%eax
  800626:	83 e8 04             	sub    $0x4,%eax
  800629:	8b 00                	mov    (%eax),%eax
  80062b:	99                   	cltd   
}
  80062c:	5d                   	pop    %ebp
  80062d:	c3                   	ret    

0080062e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80062e:	55                   	push   %ebp
  80062f:	89 e5                	mov    %esp,%ebp
  800631:	56                   	push   %esi
  800632:	53                   	push   %ebx
  800633:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800636:	eb 17                	jmp    80064f <vprintfmt+0x21>
			if (ch == '\0')
  800638:	85 db                	test   %ebx,%ebx
  80063a:	0f 84 c1 03 00 00    	je     800a01 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800640:	83 ec 08             	sub    $0x8,%esp
  800643:	ff 75 0c             	pushl  0xc(%ebp)
  800646:	53                   	push   %ebx
  800647:	8b 45 08             	mov    0x8(%ebp),%eax
  80064a:	ff d0                	call   *%eax
  80064c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80064f:	8b 45 10             	mov    0x10(%ebp),%eax
  800652:	8d 50 01             	lea    0x1(%eax),%edx
  800655:	89 55 10             	mov    %edx,0x10(%ebp)
  800658:	8a 00                	mov    (%eax),%al
  80065a:	0f b6 d8             	movzbl %al,%ebx
  80065d:	83 fb 25             	cmp    $0x25,%ebx
  800660:	75 d6                	jne    800638 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800662:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800666:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80066d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800674:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80067b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800682:	8b 45 10             	mov    0x10(%ebp),%eax
  800685:	8d 50 01             	lea    0x1(%eax),%edx
  800688:	89 55 10             	mov    %edx,0x10(%ebp)
  80068b:	8a 00                	mov    (%eax),%al
  80068d:	0f b6 d8             	movzbl %al,%ebx
  800690:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800693:	83 f8 5b             	cmp    $0x5b,%eax
  800696:	0f 87 3d 03 00 00    	ja     8009d9 <vprintfmt+0x3ab>
  80069c:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  8006a3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006a5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006a9:	eb d7                	jmp    800682 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006ab:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006af:	eb d1                	jmp    800682 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006b1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006b8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006bb:	89 d0                	mov    %edx,%eax
  8006bd:	c1 e0 02             	shl    $0x2,%eax
  8006c0:	01 d0                	add    %edx,%eax
  8006c2:	01 c0                	add    %eax,%eax
  8006c4:	01 d8                	add    %ebx,%eax
  8006c6:	83 e8 30             	sub    $0x30,%eax
  8006c9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8006cf:	8a 00                	mov    (%eax),%al
  8006d1:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006d4:	83 fb 2f             	cmp    $0x2f,%ebx
  8006d7:	7e 3e                	jle    800717 <vprintfmt+0xe9>
  8006d9:	83 fb 39             	cmp    $0x39,%ebx
  8006dc:	7f 39                	jg     800717 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006de:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006e1:	eb d5                	jmp    8006b8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e6:	83 c0 04             	add    $0x4,%eax
  8006e9:	89 45 14             	mov    %eax,0x14(%ebp)
  8006ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ef:	83 e8 04             	sub    $0x4,%eax
  8006f2:	8b 00                	mov    (%eax),%eax
  8006f4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006f7:	eb 1f                	jmp    800718 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006fd:	79 83                	jns    800682 <vprintfmt+0x54>
				width = 0;
  8006ff:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800706:	e9 77 ff ff ff       	jmp    800682 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80070b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800712:	e9 6b ff ff ff       	jmp    800682 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800717:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800718:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80071c:	0f 89 60 ff ff ff    	jns    800682 <vprintfmt+0x54>
				width = precision, precision = -1;
  800722:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800725:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800728:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80072f:	e9 4e ff ff ff       	jmp    800682 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800734:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800737:	e9 46 ff ff ff       	jmp    800682 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80073c:	8b 45 14             	mov    0x14(%ebp),%eax
  80073f:	83 c0 04             	add    $0x4,%eax
  800742:	89 45 14             	mov    %eax,0x14(%ebp)
  800745:	8b 45 14             	mov    0x14(%ebp),%eax
  800748:	83 e8 04             	sub    $0x4,%eax
  80074b:	8b 00                	mov    (%eax),%eax
  80074d:	83 ec 08             	sub    $0x8,%esp
  800750:	ff 75 0c             	pushl  0xc(%ebp)
  800753:	50                   	push   %eax
  800754:	8b 45 08             	mov    0x8(%ebp),%eax
  800757:	ff d0                	call   *%eax
  800759:	83 c4 10             	add    $0x10,%esp
			break;
  80075c:	e9 9b 02 00 00       	jmp    8009fc <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800761:	8b 45 14             	mov    0x14(%ebp),%eax
  800764:	83 c0 04             	add    $0x4,%eax
  800767:	89 45 14             	mov    %eax,0x14(%ebp)
  80076a:	8b 45 14             	mov    0x14(%ebp),%eax
  80076d:	83 e8 04             	sub    $0x4,%eax
  800770:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800772:	85 db                	test   %ebx,%ebx
  800774:	79 02                	jns    800778 <vprintfmt+0x14a>
				err = -err;
  800776:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800778:	83 fb 64             	cmp    $0x64,%ebx
  80077b:	7f 0b                	jg     800788 <vprintfmt+0x15a>
  80077d:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800784:	85 f6                	test   %esi,%esi
  800786:	75 19                	jne    8007a1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800788:	53                   	push   %ebx
  800789:	68 05 21 80 00       	push   $0x802105
  80078e:	ff 75 0c             	pushl  0xc(%ebp)
  800791:	ff 75 08             	pushl  0x8(%ebp)
  800794:	e8 70 02 00 00       	call   800a09 <printfmt>
  800799:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80079c:	e9 5b 02 00 00       	jmp    8009fc <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007a1:	56                   	push   %esi
  8007a2:	68 0e 21 80 00       	push   $0x80210e
  8007a7:	ff 75 0c             	pushl  0xc(%ebp)
  8007aa:	ff 75 08             	pushl  0x8(%ebp)
  8007ad:	e8 57 02 00 00       	call   800a09 <printfmt>
  8007b2:	83 c4 10             	add    $0x10,%esp
			break;
  8007b5:	e9 42 02 00 00       	jmp    8009fc <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8007bd:	83 c0 04             	add    $0x4,%eax
  8007c0:	89 45 14             	mov    %eax,0x14(%ebp)
  8007c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c6:	83 e8 04             	sub    $0x4,%eax
  8007c9:	8b 30                	mov    (%eax),%esi
  8007cb:	85 f6                	test   %esi,%esi
  8007cd:	75 05                	jne    8007d4 <vprintfmt+0x1a6>
				p = "(null)";
  8007cf:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  8007d4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007d8:	7e 6d                	jle    800847 <vprintfmt+0x219>
  8007da:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007de:	74 67                	je     800847 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007e3:	83 ec 08             	sub    $0x8,%esp
  8007e6:	50                   	push   %eax
  8007e7:	56                   	push   %esi
  8007e8:	e8 1e 03 00 00       	call   800b0b <strnlen>
  8007ed:	83 c4 10             	add    $0x10,%esp
  8007f0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007f3:	eb 16                	jmp    80080b <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007f5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007f9:	83 ec 08             	sub    $0x8,%esp
  8007fc:	ff 75 0c             	pushl  0xc(%ebp)
  8007ff:	50                   	push   %eax
  800800:	8b 45 08             	mov    0x8(%ebp),%eax
  800803:	ff d0                	call   *%eax
  800805:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800808:	ff 4d e4             	decl   -0x1c(%ebp)
  80080b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80080f:	7f e4                	jg     8007f5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800811:	eb 34                	jmp    800847 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800813:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800817:	74 1c                	je     800835 <vprintfmt+0x207>
  800819:	83 fb 1f             	cmp    $0x1f,%ebx
  80081c:	7e 05                	jle    800823 <vprintfmt+0x1f5>
  80081e:	83 fb 7e             	cmp    $0x7e,%ebx
  800821:	7e 12                	jle    800835 <vprintfmt+0x207>
					putch('?', putdat);
  800823:	83 ec 08             	sub    $0x8,%esp
  800826:	ff 75 0c             	pushl  0xc(%ebp)
  800829:	6a 3f                	push   $0x3f
  80082b:	8b 45 08             	mov    0x8(%ebp),%eax
  80082e:	ff d0                	call   *%eax
  800830:	83 c4 10             	add    $0x10,%esp
  800833:	eb 0f                	jmp    800844 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800835:	83 ec 08             	sub    $0x8,%esp
  800838:	ff 75 0c             	pushl  0xc(%ebp)
  80083b:	53                   	push   %ebx
  80083c:	8b 45 08             	mov    0x8(%ebp),%eax
  80083f:	ff d0                	call   *%eax
  800841:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800844:	ff 4d e4             	decl   -0x1c(%ebp)
  800847:	89 f0                	mov    %esi,%eax
  800849:	8d 70 01             	lea    0x1(%eax),%esi
  80084c:	8a 00                	mov    (%eax),%al
  80084e:	0f be d8             	movsbl %al,%ebx
  800851:	85 db                	test   %ebx,%ebx
  800853:	74 24                	je     800879 <vprintfmt+0x24b>
  800855:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800859:	78 b8                	js     800813 <vprintfmt+0x1e5>
  80085b:	ff 4d e0             	decl   -0x20(%ebp)
  80085e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800862:	79 af                	jns    800813 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800864:	eb 13                	jmp    800879 <vprintfmt+0x24b>
				putch(' ', putdat);
  800866:	83 ec 08             	sub    $0x8,%esp
  800869:	ff 75 0c             	pushl  0xc(%ebp)
  80086c:	6a 20                	push   $0x20
  80086e:	8b 45 08             	mov    0x8(%ebp),%eax
  800871:	ff d0                	call   *%eax
  800873:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800876:	ff 4d e4             	decl   -0x1c(%ebp)
  800879:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80087d:	7f e7                	jg     800866 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80087f:	e9 78 01 00 00       	jmp    8009fc <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800884:	83 ec 08             	sub    $0x8,%esp
  800887:	ff 75 e8             	pushl  -0x18(%ebp)
  80088a:	8d 45 14             	lea    0x14(%ebp),%eax
  80088d:	50                   	push   %eax
  80088e:	e8 3c fd ff ff       	call   8005cf <getint>
  800893:	83 c4 10             	add    $0x10,%esp
  800896:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800899:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80089c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80089f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008a2:	85 d2                	test   %edx,%edx
  8008a4:	79 23                	jns    8008c9 <vprintfmt+0x29b>
				putch('-', putdat);
  8008a6:	83 ec 08             	sub    $0x8,%esp
  8008a9:	ff 75 0c             	pushl  0xc(%ebp)
  8008ac:	6a 2d                	push   $0x2d
  8008ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b1:	ff d0                	call   *%eax
  8008b3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008bc:	f7 d8                	neg    %eax
  8008be:	83 d2 00             	adc    $0x0,%edx
  8008c1:	f7 da                	neg    %edx
  8008c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008c9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008d0:	e9 bc 00 00 00       	jmp    800991 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008d5:	83 ec 08             	sub    $0x8,%esp
  8008d8:	ff 75 e8             	pushl  -0x18(%ebp)
  8008db:	8d 45 14             	lea    0x14(%ebp),%eax
  8008de:	50                   	push   %eax
  8008df:	e8 84 fc ff ff       	call   800568 <getuint>
  8008e4:	83 c4 10             	add    $0x10,%esp
  8008e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ea:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008ed:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008f4:	e9 98 00 00 00       	jmp    800991 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008f9:	83 ec 08             	sub    $0x8,%esp
  8008fc:	ff 75 0c             	pushl  0xc(%ebp)
  8008ff:	6a 58                	push   $0x58
  800901:	8b 45 08             	mov    0x8(%ebp),%eax
  800904:	ff d0                	call   *%eax
  800906:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800909:	83 ec 08             	sub    $0x8,%esp
  80090c:	ff 75 0c             	pushl  0xc(%ebp)
  80090f:	6a 58                	push   $0x58
  800911:	8b 45 08             	mov    0x8(%ebp),%eax
  800914:	ff d0                	call   *%eax
  800916:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	ff 75 0c             	pushl  0xc(%ebp)
  80091f:	6a 58                	push   $0x58
  800921:	8b 45 08             	mov    0x8(%ebp),%eax
  800924:	ff d0                	call   *%eax
  800926:	83 c4 10             	add    $0x10,%esp
			break;
  800929:	e9 ce 00 00 00       	jmp    8009fc <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80092e:	83 ec 08             	sub    $0x8,%esp
  800931:	ff 75 0c             	pushl  0xc(%ebp)
  800934:	6a 30                	push   $0x30
  800936:	8b 45 08             	mov    0x8(%ebp),%eax
  800939:	ff d0                	call   *%eax
  80093b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80093e:	83 ec 08             	sub    $0x8,%esp
  800941:	ff 75 0c             	pushl  0xc(%ebp)
  800944:	6a 78                	push   $0x78
  800946:	8b 45 08             	mov    0x8(%ebp),%eax
  800949:	ff d0                	call   *%eax
  80094b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80094e:	8b 45 14             	mov    0x14(%ebp),%eax
  800951:	83 c0 04             	add    $0x4,%eax
  800954:	89 45 14             	mov    %eax,0x14(%ebp)
  800957:	8b 45 14             	mov    0x14(%ebp),%eax
  80095a:	83 e8 04             	sub    $0x4,%eax
  80095d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80095f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800962:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800969:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800970:	eb 1f                	jmp    800991 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800972:	83 ec 08             	sub    $0x8,%esp
  800975:	ff 75 e8             	pushl  -0x18(%ebp)
  800978:	8d 45 14             	lea    0x14(%ebp),%eax
  80097b:	50                   	push   %eax
  80097c:	e8 e7 fb ff ff       	call   800568 <getuint>
  800981:	83 c4 10             	add    $0x10,%esp
  800984:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800987:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80098a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800991:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800995:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800998:	83 ec 04             	sub    $0x4,%esp
  80099b:	52                   	push   %edx
  80099c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80099f:	50                   	push   %eax
  8009a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8009a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8009a6:	ff 75 0c             	pushl  0xc(%ebp)
  8009a9:	ff 75 08             	pushl  0x8(%ebp)
  8009ac:	e8 00 fb ff ff       	call   8004b1 <printnum>
  8009b1:	83 c4 20             	add    $0x20,%esp
			break;
  8009b4:	eb 46                	jmp    8009fc <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009b6:	83 ec 08             	sub    $0x8,%esp
  8009b9:	ff 75 0c             	pushl  0xc(%ebp)
  8009bc:	53                   	push   %ebx
  8009bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c0:	ff d0                	call   *%eax
  8009c2:	83 c4 10             	add    $0x10,%esp
			break;
  8009c5:	eb 35                	jmp    8009fc <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009c7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009ce:	eb 2c                	jmp    8009fc <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009d0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009d7:	eb 23                	jmp    8009fc <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009d9:	83 ec 08             	sub    $0x8,%esp
  8009dc:	ff 75 0c             	pushl  0xc(%ebp)
  8009df:	6a 25                	push   $0x25
  8009e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e4:	ff d0                	call   *%eax
  8009e6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009e9:	ff 4d 10             	decl   0x10(%ebp)
  8009ec:	eb 03                	jmp    8009f1 <vprintfmt+0x3c3>
  8009ee:	ff 4d 10             	decl   0x10(%ebp)
  8009f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8009f4:	48                   	dec    %eax
  8009f5:	8a 00                	mov    (%eax),%al
  8009f7:	3c 25                	cmp    $0x25,%al
  8009f9:	75 f3                	jne    8009ee <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009fb:	90                   	nop
		}
	}
  8009fc:	e9 35 fc ff ff       	jmp    800636 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a01:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a02:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a05:	5b                   	pop    %ebx
  800a06:	5e                   	pop    %esi
  800a07:	5d                   	pop    %ebp
  800a08:	c3                   	ret    

00800a09 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a09:	55                   	push   %ebp
  800a0a:	89 e5                	mov    %esp,%ebp
  800a0c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a0f:	8d 45 10             	lea    0x10(%ebp),%eax
  800a12:	83 c0 04             	add    $0x4,%eax
  800a15:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a18:	8b 45 10             	mov    0x10(%ebp),%eax
  800a1b:	ff 75 f4             	pushl  -0xc(%ebp)
  800a1e:	50                   	push   %eax
  800a1f:	ff 75 0c             	pushl  0xc(%ebp)
  800a22:	ff 75 08             	pushl  0x8(%ebp)
  800a25:	e8 04 fc ff ff       	call   80062e <vprintfmt>
  800a2a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a2d:	90                   	nop
  800a2e:	c9                   	leave  
  800a2f:	c3                   	ret    

00800a30 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a30:	55                   	push   %ebp
  800a31:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a36:	8b 40 08             	mov    0x8(%eax),%eax
  800a39:	8d 50 01             	lea    0x1(%eax),%edx
  800a3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a45:	8b 10                	mov    (%eax),%edx
  800a47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4a:	8b 40 04             	mov    0x4(%eax),%eax
  800a4d:	39 c2                	cmp    %eax,%edx
  800a4f:	73 12                	jae    800a63 <sprintputch+0x33>
		*b->buf++ = ch;
  800a51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a54:	8b 00                	mov    (%eax),%eax
  800a56:	8d 48 01             	lea    0x1(%eax),%ecx
  800a59:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a5c:	89 0a                	mov    %ecx,(%edx)
  800a5e:	8b 55 08             	mov    0x8(%ebp),%edx
  800a61:	88 10                	mov    %dl,(%eax)
}
  800a63:	90                   	nop
  800a64:	5d                   	pop    %ebp
  800a65:	c3                   	ret    

00800a66 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a66:	55                   	push   %ebp
  800a67:	89 e5                	mov    %esp,%ebp
  800a69:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a75:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a78:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7b:	01 d0                	add    %edx,%eax
  800a7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a80:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a87:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a8b:	74 06                	je     800a93 <vsnprintf+0x2d>
  800a8d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a91:	7f 07                	jg     800a9a <vsnprintf+0x34>
		return -E_INVAL;
  800a93:	b8 03 00 00 00       	mov    $0x3,%eax
  800a98:	eb 20                	jmp    800aba <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a9a:	ff 75 14             	pushl  0x14(%ebp)
  800a9d:	ff 75 10             	pushl  0x10(%ebp)
  800aa0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800aa3:	50                   	push   %eax
  800aa4:	68 30 0a 80 00       	push   $0x800a30
  800aa9:	e8 80 fb ff ff       	call   80062e <vprintfmt>
  800aae:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ab1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ab4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ab7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800aba:	c9                   	leave  
  800abb:	c3                   	ret    

00800abc <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800abc:	55                   	push   %ebp
  800abd:	89 e5                	mov    %esp,%ebp
  800abf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ac2:	8d 45 10             	lea    0x10(%ebp),%eax
  800ac5:	83 c0 04             	add    $0x4,%eax
  800ac8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800acb:	8b 45 10             	mov    0x10(%ebp),%eax
  800ace:	ff 75 f4             	pushl  -0xc(%ebp)
  800ad1:	50                   	push   %eax
  800ad2:	ff 75 0c             	pushl  0xc(%ebp)
  800ad5:	ff 75 08             	pushl  0x8(%ebp)
  800ad8:	e8 89 ff ff ff       	call   800a66 <vsnprintf>
  800add:	83 c4 10             	add    $0x10,%esp
  800ae0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ae3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ae6:	c9                   	leave  
  800ae7:	c3                   	ret    

00800ae8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ae8:	55                   	push   %ebp
  800ae9:	89 e5                	mov    %esp,%ebp
  800aeb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800aee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800af5:	eb 06                	jmp    800afd <strlen+0x15>
		n++;
  800af7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800afa:	ff 45 08             	incl   0x8(%ebp)
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	8a 00                	mov    (%eax),%al
  800b02:	84 c0                	test   %al,%al
  800b04:	75 f1                	jne    800af7 <strlen+0xf>
		n++;
	return n;
  800b06:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b09:	c9                   	leave  
  800b0a:	c3                   	ret    

00800b0b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b0b:	55                   	push   %ebp
  800b0c:	89 e5                	mov    %esp,%ebp
  800b0e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b11:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b18:	eb 09                	jmp    800b23 <strnlen+0x18>
		n++;
  800b1a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b1d:	ff 45 08             	incl   0x8(%ebp)
  800b20:	ff 4d 0c             	decl   0xc(%ebp)
  800b23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b27:	74 09                	je     800b32 <strnlen+0x27>
  800b29:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2c:	8a 00                	mov    (%eax),%al
  800b2e:	84 c0                	test   %al,%al
  800b30:	75 e8                	jne    800b1a <strnlen+0xf>
		n++;
	return n;
  800b32:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b35:	c9                   	leave  
  800b36:	c3                   	ret    

00800b37 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b37:	55                   	push   %ebp
  800b38:	89 e5                	mov    %esp,%ebp
  800b3a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b40:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b43:	90                   	nop
  800b44:	8b 45 08             	mov    0x8(%ebp),%eax
  800b47:	8d 50 01             	lea    0x1(%eax),%edx
  800b4a:	89 55 08             	mov    %edx,0x8(%ebp)
  800b4d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b50:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b53:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b56:	8a 12                	mov    (%edx),%dl
  800b58:	88 10                	mov    %dl,(%eax)
  800b5a:	8a 00                	mov    (%eax),%al
  800b5c:	84 c0                	test   %al,%al
  800b5e:	75 e4                	jne    800b44 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b60:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b63:	c9                   	leave  
  800b64:	c3                   	ret    

00800b65 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b65:	55                   	push   %ebp
  800b66:	89 e5                	mov    %esp,%ebp
  800b68:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b71:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b78:	eb 1f                	jmp    800b99 <strncpy+0x34>
		*dst++ = *src;
  800b7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7d:	8d 50 01             	lea    0x1(%eax),%edx
  800b80:	89 55 08             	mov    %edx,0x8(%ebp)
  800b83:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b86:	8a 12                	mov    (%edx),%dl
  800b88:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b8d:	8a 00                	mov    (%eax),%al
  800b8f:	84 c0                	test   %al,%al
  800b91:	74 03                	je     800b96 <strncpy+0x31>
			src++;
  800b93:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b96:	ff 45 fc             	incl   -0x4(%ebp)
  800b99:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b9c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b9f:	72 d9                	jb     800b7a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800ba1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ba4:	c9                   	leave  
  800ba5:	c3                   	ret    

00800ba6 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800ba6:	55                   	push   %ebp
  800ba7:	89 e5                	mov    %esp,%ebp
  800ba9:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bac:	8b 45 08             	mov    0x8(%ebp),%eax
  800baf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bb2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bb6:	74 30                	je     800be8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bb8:	eb 16                	jmp    800bd0 <strlcpy+0x2a>
			*dst++ = *src++;
  800bba:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbd:	8d 50 01             	lea    0x1(%eax),%edx
  800bc0:	89 55 08             	mov    %edx,0x8(%ebp)
  800bc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bc9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bcc:	8a 12                	mov    (%edx),%dl
  800bce:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bd0:	ff 4d 10             	decl   0x10(%ebp)
  800bd3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bd7:	74 09                	je     800be2 <strlcpy+0x3c>
  800bd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdc:	8a 00                	mov    (%eax),%al
  800bde:	84 c0                	test   %al,%al
  800be0:	75 d8                	jne    800bba <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800be2:	8b 45 08             	mov    0x8(%ebp),%eax
  800be5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800be8:	8b 55 08             	mov    0x8(%ebp),%edx
  800beb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bee:	29 c2                	sub    %eax,%edx
  800bf0:	89 d0                	mov    %edx,%eax
}
  800bf2:	c9                   	leave  
  800bf3:	c3                   	ret    

00800bf4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bf4:	55                   	push   %ebp
  800bf5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bf7:	eb 06                	jmp    800bff <strcmp+0xb>
		p++, q++;
  800bf9:	ff 45 08             	incl   0x8(%ebp)
  800bfc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bff:	8b 45 08             	mov    0x8(%ebp),%eax
  800c02:	8a 00                	mov    (%eax),%al
  800c04:	84 c0                	test   %al,%al
  800c06:	74 0e                	je     800c16 <strcmp+0x22>
  800c08:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0b:	8a 10                	mov    (%eax),%dl
  800c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c10:	8a 00                	mov    (%eax),%al
  800c12:	38 c2                	cmp    %al,%dl
  800c14:	74 e3                	je     800bf9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c16:	8b 45 08             	mov    0x8(%ebp),%eax
  800c19:	8a 00                	mov    (%eax),%al
  800c1b:	0f b6 d0             	movzbl %al,%edx
  800c1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c21:	8a 00                	mov    (%eax),%al
  800c23:	0f b6 c0             	movzbl %al,%eax
  800c26:	29 c2                	sub    %eax,%edx
  800c28:	89 d0                	mov    %edx,%eax
}
  800c2a:	5d                   	pop    %ebp
  800c2b:	c3                   	ret    

00800c2c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c2c:	55                   	push   %ebp
  800c2d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c2f:	eb 09                	jmp    800c3a <strncmp+0xe>
		n--, p++, q++;
  800c31:	ff 4d 10             	decl   0x10(%ebp)
  800c34:	ff 45 08             	incl   0x8(%ebp)
  800c37:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c3e:	74 17                	je     800c57 <strncmp+0x2b>
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	8a 00                	mov    (%eax),%al
  800c45:	84 c0                	test   %al,%al
  800c47:	74 0e                	je     800c57 <strncmp+0x2b>
  800c49:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4c:	8a 10                	mov    (%eax),%dl
  800c4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c51:	8a 00                	mov    (%eax),%al
  800c53:	38 c2                	cmp    %al,%dl
  800c55:	74 da                	je     800c31 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c5b:	75 07                	jne    800c64 <strncmp+0x38>
		return 0;
  800c5d:	b8 00 00 00 00       	mov    $0x0,%eax
  800c62:	eb 14                	jmp    800c78 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	8a 00                	mov    (%eax),%al
  800c69:	0f b6 d0             	movzbl %al,%edx
  800c6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6f:	8a 00                	mov    (%eax),%al
  800c71:	0f b6 c0             	movzbl %al,%eax
  800c74:	29 c2                	sub    %eax,%edx
  800c76:	89 d0                	mov    %edx,%eax
}
  800c78:	5d                   	pop    %ebp
  800c79:	c3                   	ret    

00800c7a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c7a:	55                   	push   %ebp
  800c7b:	89 e5                	mov    %esp,%ebp
  800c7d:	83 ec 04             	sub    $0x4,%esp
  800c80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c83:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c86:	eb 12                	jmp    800c9a <strchr+0x20>
		if (*s == c)
  800c88:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8b:	8a 00                	mov    (%eax),%al
  800c8d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c90:	75 05                	jne    800c97 <strchr+0x1d>
			return (char *) s;
  800c92:	8b 45 08             	mov    0x8(%ebp),%eax
  800c95:	eb 11                	jmp    800ca8 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c97:	ff 45 08             	incl   0x8(%ebp)
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	8a 00                	mov    (%eax),%al
  800c9f:	84 c0                	test   %al,%al
  800ca1:	75 e5                	jne    800c88 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ca3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ca8:	c9                   	leave  
  800ca9:	c3                   	ret    

00800caa <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800caa:	55                   	push   %ebp
  800cab:	89 e5                	mov    %esp,%ebp
  800cad:	83 ec 04             	sub    $0x4,%esp
  800cb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cb6:	eb 0d                	jmp    800cc5 <strfind+0x1b>
		if (*s == c)
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	8a 00                	mov    (%eax),%al
  800cbd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cc0:	74 0e                	je     800cd0 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cc2:	ff 45 08             	incl   0x8(%ebp)
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8a 00                	mov    (%eax),%al
  800cca:	84 c0                	test   %al,%al
  800ccc:	75 ea                	jne    800cb8 <strfind+0xe>
  800cce:	eb 01                	jmp    800cd1 <strfind+0x27>
		if (*s == c)
			break;
  800cd0:	90                   	nop
	return (char *) s;
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cd4:	c9                   	leave  
  800cd5:	c3                   	ret    

00800cd6 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cd6:	55                   	push   %ebp
  800cd7:	89 e5                	mov    %esp,%ebp
  800cd9:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ce2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ce6:	76 63                	jbe    800d4b <memset+0x75>
		uint64 data_block = c;
  800ce8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ceb:	99                   	cltd   
  800cec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cef:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cf2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cf5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cfc:	c1 e0 08             	shl    $0x8,%eax
  800cff:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d02:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d05:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d08:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d0b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d0f:	c1 e0 10             	shl    $0x10,%eax
  800d12:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d15:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d1b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d1e:	89 c2                	mov    %eax,%edx
  800d20:	b8 00 00 00 00       	mov    $0x0,%eax
  800d25:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d28:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d2b:	eb 18                	jmp    800d45 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d2d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d30:	8d 41 08             	lea    0x8(%ecx),%eax
  800d33:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d39:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d3c:	89 01                	mov    %eax,(%ecx)
  800d3e:	89 51 04             	mov    %edx,0x4(%ecx)
  800d41:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d45:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d49:	77 e2                	ja     800d2d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d4b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d4f:	74 23                	je     800d74 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d51:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d54:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d57:	eb 0e                	jmp    800d67 <memset+0x91>
			*p8++ = (uint8)c;
  800d59:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d5c:	8d 50 01             	lea    0x1(%eax),%edx
  800d5f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d62:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d65:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d67:	8b 45 10             	mov    0x10(%ebp),%eax
  800d6a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d6d:	89 55 10             	mov    %edx,0x10(%ebp)
  800d70:	85 c0                	test   %eax,%eax
  800d72:	75 e5                	jne    800d59 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d74:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d77:	c9                   	leave  
  800d78:	c3                   	ret    

00800d79 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d79:	55                   	push   %ebp
  800d7a:	89 e5                	mov    %esp,%ebp
  800d7c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d85:	8b 45 08             	mov    0x8(%ebp),%eax
  800d88:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d8b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d8f:	76 24                	jbe    800db5 <memcpy+0x3c>
		while(n >= 8){
  800d91:	eb 1c                	jmp    800daf <memcpy+0x36>
			*d64 = *s64;
  800d93:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d96:	8b 50 04             	mov    0x4(%eax),%edx
  800d99:	8b 00                	mov    (%eax),%eax
  800d9b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d9e:	89 01                	mov    %eax,(%ecx)
  800da0:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800da3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800da7:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800dab:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800daf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800db3:	77 de                	ja     800d93 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800db5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db9:	74 31                	je     800dec <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dbb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800dc1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800dc7:	eb 16                	jmp    800ddf <memcpy+0x66>
			*d8++ = *s8++;
  800dc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dcc:	8d 50 01             	lea    0x1(%eax),%edx
  800dcf:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dd2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dd5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dd8:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800ddb:	8a 12                	mov    (%edx),%dl
  800ddd:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800ddf:	8b 45 10             	mov    0x10(%ebp),%eax
  800de2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de5:	89 55 10             	mov    %edx,0x10(%ebp)
  800de8:	85 c0                	test   %eax,%eax
  800dea:	75 dd                	jne    800dc9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800def:	c9                   	leave  
  800df0:	c3                   	ret    

00800df1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800df1:	55                   	push   %ebp
  800df2:	89 e5                	mov    %esp,%ebp
  800df4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800df7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800e00:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e03:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e06:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e09:	73 50                	jae    800e5b <memmove+0x6a>
  800e0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e0e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e11:	01 d0                	add    %edx,%eax
  800e13:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e16:	76 43                	jbe    800e5b <memmove+0x6a>
		s += n;
  800e18:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e1e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e21:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e24:	eb 10                	jmp    800e36 <memmove+0x45>
			*--d = *--s;
  800e26:	ff 4d f8             	decl   -0x8(%ebp)
  800e29:	ff 4d fc             	decl   -0x4(%ebp)
  800e2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e2f:	8a 10                	mov    (%eax),%dl
  800e31:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e34:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e36:	8b 45 10             	mov    0x10(%ebp),%eax
  800e39:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e3c:	89 55 10             	mov    %edx,0x10(%ebp)
  800e3f:	85 c0                	test   %eax,%eax
  800e41:	75 e3                	jne    800e26 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e43:	eb 23                	jmp    800e68 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e45:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e48:	8d 50 01             	lea    0x1(%eax),%edx
  800e4b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e4e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e51:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e54:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e57:	8a 12                	mov    (%edx),%dl
  800e59:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e5b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e5e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e61:	89 55 10             	mov    %edx,0x10(%ebp)
  800e64:	85 c0                	test   %eax,%eax
  800e66:	75 dd                	jne    800e45 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e6b:	c9                   	leave  
  800e6c:	c3                   	ret    

00800e6d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e6d:	55                   	push   %ebp
  800e6e:	89 e5                	mov    %esp,%ebp
  800e70:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e73:	8b 45 08             	mov    0x8(%ebp),%eax
  800e76:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e7f:	eb 2a                	jmp    800eab <memcmp+0x3e>
		if (*s1 != *s2)
  800e81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e84:	8a 10                	mov    (%eax),%dl
  800e86:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e89:	8a 00                	mov    (%eax),%al
  800e8b:	38 c2                	cmp    %al,%dl
  800e8d:	74 16                	je     800ea5 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e92:	8a 00                	mov    (%eax),%al
  800e94:	0f b6 d0             	movzbl %al,%edx
  800e97:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e9a:	8a 00                	mov    (%eax),%al
  800e9c:	0f b6 c0             	movzbl %al,%eax
  800e9f:	29 c2                	sub    %eax,%edx
  800ea1:	89 d0                	mov    %edx,%eax
  800ea3:	eb 18                	jmp    800ebd <memcmp+0x50>
		s1++, s2++;
  800ea5:	ff 45 fc             	incl   -0x4(%ebp)
  800ea8:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800eab:	8b 45 10             	mov    0x10(%ebp),%eax
  800eae:	8d 50 ff             	lea    -0x1(%eax),%edx
  800eb1:	89 55 10             	mov    %edx,0x10(%ebp)
  800eb4:	85 c0                	test   %eax,%eax
  800eb6:	75 c9                	jne    800e81 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800eb8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ebd:	c9                   	leave  
  800ebe:	c3                   	ret    

00800ebf <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ebf:	55                   	push   %ebp
  800ec0:	89 e5                	mov    %esp,%ebp
  800ec2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ec5:	8b 55 08             	mov    0x8(%ebp),%edx
  800ec8:	8b 45 10             	mov    0x10(%ebp),%eax
  800ecb:	01 d0                	add    %edx,%eax
  800ecd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800ed0:	eb 15                	jmp    800ee7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	0f b6 d0             	movzbl %al,%edx
  800eda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edd:	0f b6 c0             	movzbl %al,%eax
  800ee0:	39 c2                	cmp    %eax,%edx
  800ee2:	74 0d                	je     800ef1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800ee4:	ff 45 08             	incl   0x8(%ebp)
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800eed:	72 e3                	jb     800ed2 <memfind+0x13>
  800eef:	eb 01                	jmp    800ef2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800ef1:	90                   	nop
	return (void *) s;
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ef5:	c9                   	leave  
  800ef6:	c3                   	ret    

00800ef7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800ef7:	55                   	push   %ebp
  800ef8:	89 e5                	mov    %esp,%ebp
  800efa:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800efd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f04:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f0b:	eb 03                	jmp    800f10 <strtol+0x19>
		s++;
  800f0d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f10:	8b 45 08             	mov    0x8(%ebp),%eax
  800f13:	8a 00                	mov    (%eax),%al
  800f15:	3c 20                	cmp    $0x20,%al
  800f17:	74 f4                	je     800f0d <strtol+0x16>
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	3c 09                	cmp    $0x9,%al
  800f20:	74 eb                	je     800f0d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	8a 00                	mov    (%eax),%al
  800f27:	3c 2b                	cmp    $0x2b,%al
  800f29:	75 05                	jne    800f30 <strtol+0x39>
		s++;
  800f2b:	ff 45 08             	incl   0x8(%ebp)
  800f2e:	eb 13                	jmp    800f43 <strtol+0x4c>
	else if (*s == '-')
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 00                	mov    (%eax),%al
  800f35:	3c 2d                	cmp    $0x2d,%al
  800f37:	75 0a                	jne    800f43 <strtol+0x4c>
		s++, neg = 1;
  800f39:	ff 45 08             	incl   0x8(%ebp)
  800f3c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f43:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f47:	74 06                	je     800f4f <strtol+0x58>
  800f49:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f4d:	75 20                	jne    800f6f <strtol+0x78>
  800f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f52:	8a 00                	mov    (%eax),%al
  800f54:	3c 30                	cmp    $0x30,%al
  800f56:	75 17                	jne    800f6f <strtol+0x78>
  800f58:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5b:	40                   	inc    %eax
  800f5c:	8a 00                	mov    (%eax),%al
  800f5e:	3c 78                	cmp    $0x78,%al
  800f60:	75 0d                	jne    800f6f <strtol+0x78>
		s += 2, base = 16;
  800f62:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f66:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f6d:	eb 28                	jmp    800f97 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f6f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f73:	75 15                	jne    800f8a <strtol+0x93>
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	8a 00                	mov    (%eax),%al
  800f7a:	3c 30                	cmp    $0x30,%al
  800f7c:	75 0c                	jne    800f8a <strtol+0x93>
		s++, base = 8;
  800f7e:	ff 45 08             	incl   0x8(%ebp)
  800f81:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f88:	eb 0d                	jmp    800f97 <strtol+0xa0>
	else if (base == 0)
  800f8a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8e:	75 07                	jne    800f97 <strtol+0xa0>
		base = 10;
  800f90:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f97:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9a:	8a 00                	mov    (%eax),%al
  800f9c:	3c 2f                	cmp    $0x2f,%al
  800f9e:	7e 19                	jle    800fb9 <strtol+0xc2>
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	8a 00                	mov    (%eax),%al
  800fa5:	3c 39                	cmp    $0x39,%al
  800fa7:	7f 10                	jg     800fb9 <strtol+0xc2>
			dig = *s - '0';
  800fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fac:	8a 00                	mov    (%eax),%al
  800fae:	0f be c0             	movsbl %al,%eax
  800fb1:	83 e8 30             	sub    $0x30,%eax
  800fb4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fb7:	eb 42                	jmp    800ffb <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbc:	8a 00                	mov    (%eax),%al
  800fbe:	3c 60                	cmp    $0x60,%al
  800fc0:	7e 19                	jle    800fdb <strtol+0xe4>
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	3c 7a                	cmp    $0x7a,%al
  800fc9:	7f 10                	jg     800fdb <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fce:	8a 00                	mov    (%eax),%al
  800fd0:	0f be c0             	movsbl %al,%eax
  800fd3:	83 e8 57             	sub    $0x57,%eax
  800fd6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fd9:	eb 20                	jmp    800ffb <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fde:	8a 00                	mov    (%eax),%al
  800fe0:	3c 40                	cmp    $0x40,%al
  800fe2:	7e 39                	jle    80101d <strtol+0x126>
  800fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe7:	8a 00                	mov    (%eax),%al
  800fe9:	3c 5a                	cmp    $0x5a,%al
  800feb:	7f 30                	jg     80101d <strtol+0x126>
			dig = *s - 'A' + 10;
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	8a 00                	mov    (%eax),%al
  800ff2:	0f be c0             	movsbl %al,%eax
  800ff5:	83 e8 37             	sub    $0x37,%eax
  800ff8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800ffb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ffe:	3b 45 10             	cmp    0x10(%ebp),%eax
  801001:	7d 19                	jge    80101c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801003:	ff 45 08             	incl   0x8(%ebp)
  801006:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801009:	0f af 45 10          	imul   0x10(%ebp),%eax
  80100d:	89 c2                	mov    %eax,%edx
  80100f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801012:	01 d0                	add    %edx,%eax
  801014:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801017:	e9 7b ff ff ff       	jmp    800f97 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80101c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80101d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801021:	74 08                	je     80102b <strtol+0x134>
		*endptr = (char *) s;
  801023:	8b 45 0c             	mov    0xc(%ebp),%eax
  801026:	8b 55 08             	mov    0x8(%ebp),%edx
  801029:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80102b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80102f:	74 07                	je     801038 <strtol+0x141>
  801031:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801034:	f7 d8                	neg    %eax
  801036:	eb 03                	jmp    80103b <strtol+0x144>
  801038:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80103b:	c9                   	leave  
  80103c:	c3                   	ret    

0080103d <ltostr>:

void
ltostr(long value, char *str)
{
  80103d:	55                   	push   %ebp
  80103e:	89 e5                	mov    %esp,%ebp
  801040:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801043:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80104a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801051:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801055:	79 13                	jns    80106a <ltostr+0x2d>
	{
		neg = 1;
  801057:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80105e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801061:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801064:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801067:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80106a:	8b 45 08             	mov    0x8(%ebp),%eax
  80106d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801072:	99                   	cltd   
  801073:	f7 f9                	idiv   %ecx
  801075:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801078:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80107b:	8d 50 01             	lea    0x1(%eax),%edx
  80107e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801081:	89 c2                	mov    %eax,%edx
  801083:	8b 45 0c             	mov    0xc(%ebp),%eax
  801086:	01 d0                	add    %edx,%eax
  801088:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80108b:	83 c2 30             	add    $0x30,%edx
  80108e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801090:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801093:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801098:	f7 e9                	imul   %ecx
  80109a:	c1 fa 02             	sar    $0x2,%edx
  80109d:	89 c8                	mov    %ecx,%eax
  80109f:	c1 f8 1f             	sar    $0x1f,%eax
  8010a2:	29 c2                	sub    %eax,%edx
  8010a4:	89 d0                	mov    %edx,%eax
  8010a6:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010a9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010ad:	75 bb                	jne    80106a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010af:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b9:	48                   	dec    %eax
  8010ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010bd:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010c1:	74 3d                	je     801100 <ltostr+0xc3>
		start = 1 ;
  8010c3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010ca:	eb 34                	jmp    801100 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d2:	01 d0                	add    %edx,%eax
  8010d4:	8a 00                	mov    (%eax),%al
  8010d6:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010df:	01 c2                	add    %eax,%edx
  8010e1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e7:	01 c8                	add    %ecx,%eax
  8010e9:	8a 00                	mov    (%eax),%al
  8010eb:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010ed:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f3:	01 c2                	add    %eax,%edx
  8010f5:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010f8:	88 02                	mov    %al,(%edx)
		start++ ;
  8010fa:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010fd:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801100:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801103:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801106:	7c c4                	jl     8010cc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801108:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80110b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110e:	01 d0                	add    %edx,%eax
  801110:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801113:	90                   	nop
  801114:	c9                   	leave  
  801115:	c3                   	ret    

00801116 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801116:	55                   	push   %ebp
  801117:	89 e5                	mov    %esp,%ebp
  801119:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80111c:	ff 75 08             	pushl  0x8(%ebp)
  80111f:	e8 c4 f9 ff ff       	call   800ae8 <strlen>
  801124:	83 c4 04             	add    $0x4,%esp
  801127:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80112a:	ff 75 0c             	pushl  0xc(%ebp)
  80112d:	e8 b6 f9 ff ff       	call   800ae8 <strlen>
  801132:	83 c4 04             	add    $0x4,%esp
  801135:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801138:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80113f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801146:	eb 17                	jmp    80115f <strcconcat+0x49>
		final[s] = str1[s] ;
  801148:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80114b:	8b 45 10             	mov    0x10(%ebp),%eax
  80114e:	01 c2                	add    %eax,%edx
  801150:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801153:	8b 45 08             	mov    0x8(%ebp),%eax
  801156:	01 c8                	add    %ecx,%eax
  801158:	8a 00                	mov    (%eax),%al
  80115a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80115c:	ff 45 fc             	incl   -0x4(%ebp)
  80115f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801162:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801165:	7c e1                	jl     801148 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801167:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80116e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801175:	eb 1f                	jmp    801196 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801177:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117a:	8d 50 01             	lea    0x1(%eax),%edx
  80117d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801180:	89 c2                	mov    %eax,%edx
  801182:	8b 45 10             	mov    0x10(%ebp),%eax
  801185:	01 c2                	add    %eax,%edx
  801187:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80118a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118d:	01 c8                	add    %ecx,%eax
  80118f:	8a 00                	mov    (%eax),%al
  801191:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801193:	ff 45 f8             	incl   -0x8(%ebp)
  801196:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801199:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80119c:	7c d9                	jl     801177 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80119e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a4:	01 d0                	add    %edx,%eax
  8011a6:	c6 00 00             	movb   $0x0,(%eax)
}
  8011a9:	90                   	nop
  8011aa:	c9                   	leave  
  8011ab:	c3                   	ret    

008011ac <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011ac:	55                   	push   %ebp
  8011ad:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011af:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8011bb:	8b 00                	mov    (%eax),%eax
  8011bd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c7:	01 d0                	add    %edx,%eax
  8011c9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011cf:	eb 0c                	jmp    8011dd <strsplit+0x31>
			*string++ = 0;
  8011d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d4:	8d 50 01             	lea    0x1(%eax),%edx
  8011d7:	89 55 08             	mov    %edx,0x8(%ebp)
  8011da:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	84 c0                	test   %al,%al
  8011e4:	74 18                	je     8011fe <strsplit+0x52>
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8a 00                	mov    (%eax),%al
  8011eb:	0f be c0             	movsbl %al,%eax
  8011ee:	50                   	push   %eax
  8011ef:	ff 75 0c             	pushl  0xc(%ebp)
  8011f2:	e8 83 fa ff ff       	call   800c7a <strchr>
  8011f7:	83 c4 08             	add    $0x8,%esp
  8011fa:	85 c0                	test   %eax,%eax
  8011fc:	75 d3                	jne    8011d1 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	84 c0                	test   %al,%al
  801205:	74 5a                	je     801261 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801207:	8b 45 14             	mov    0x14(%ebp),%eax
  80120a:	8b 00                	mov    (%eax),%eax
  80120c:	83 f8 0f             	cmp    $0xf,%eax
  80120f:	75 07                	jne    801218 <strsplit+0x6c>
		{
			return 0;
  801211:	b8 00 00 00 00       	mov    $0x0,%eax
  801216:	eb 66                	jmp    80127e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801218:	8b 45 14             	mov    0x14(%ebp),%eax
  80121b:	8b 00                	mov    (%eax),%eax
  80121d:	8d 48 01             	lea    0x1(%eax),%ecx
  801220:	8b 55 14             	mov    0x14(%ebp),%edx
  801223:	89 0a                	mov    %ecx,(%edx)
  801225:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80122c:	8b 45 10             	mov    0x10(%ebp),%eax
  80122f:	01 c2                	add    %eax,%edx
  801231:	8b 45 08             	mov    0x8(%ebp),%eax
  801234:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801236:	eb 03                	jmp    80123b <strsplit+0x8f>
			string++;
  801238:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	8a 00                	mov    (%eax),%al
  801240:	84 c0                	test   %al,%al
  801242:	74 8b                	je     8011cf <strsplit+0x23>
  801244:	8b 45 08             	mov    0x8(%ebp),%eax
  801247:	8a 00                	mov    (%eax),%al
  801249:	0f be c0             	movsbl %al,%eax
  80124c:	50                   	push   %eax
  80124d:	ff 75 0c             	pushl  0xc(%ebp)
  801250:	e8 25 fa ff ff       	call   800c7a <strchr>
  801255:	83 c4 08             	add    $0x8,%esp
  801258:	85 c0                	test   %eax,%eax
  80125a:	74 dc                	je     801238 <strsplit+0x8c>
			string++;
	}
  80125c:	e9 6e ff ff ff       	jmp    8011cf <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801261:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801262:	8b 45 14             	mov    0x14(%ebp),%eax
  801265:	8b 00                	mov    (%eax),%eax
  801267:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80126e:	8b 45 10             	mov    0x10(%ebp),%eax
  801271:	01 d0                	add    %edx,%eax
  801273:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801279:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80127e:	c9                   	leave  
  80127f:	c3                   	ret    

00801280 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801280:	55                   	push   %ebp
  801281:	89 e5                	mov    %esp,%ebp
  801283:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801286:	8b 45 08             	mov    0x8(%ebp),%eax
  801289:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80128c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801293:	eb 4a                	jmp    8012df <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801295:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801298:	8b 45 08             	mov    0x8(%ebp),%eax
  80129b:	01 c2                	add    %eax,%edx
  80129d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a3:	01 c8                	add    %ecx,%eax
  8012a5:	8a 00                	mov    (%eax),%al
  8012a7:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012af:	01 d0                	add    %edx,%eax
  8012b1:	8a 00                	mov    (%eax),%al
  8012b3:	3c 40                	cmp    $0x40,%al
  8012b5:	7e 25                	jle    8012dc <str2lower+0x5c>
  8012b7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bd:	01 d0                	add    %edx,%eax
  8012bf:	8a 00                	mov    (%eax),%al
  8012c1:	3c 5a                	cmp    $0x5a,%al
  8012c3:	7f 17                	jg     8012dc <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cb:	01 d0                	add    %edx,%eax
  8012cd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d3:	01 ca                	add    %ecx,%edx
  8012d5:	8a 12                	mov    (%edx),%dl
  8012d7:	83 c2 20             	add    $0x20,%edx
  8012da:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012dc:	ff 45 fc             	incl   -0x4(%ebp)
  8012df:	ff 75 0c             	pushl  0xc(%ebp)
  8012e2:	e8 01 f8 ff ff       	call   800ae8 <strlen>
  8012e7:	83 c4 04             	add    $0x4,%esp
  8012ea:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ed:	7f a6                	jg     801295 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012f2:	c9                   	leave  
  8012f3:	c3                   	ret    

008012f4 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012f4:	55                   	push   %ebp
  8012f5:	89 e5                	mov    %esp,%ebp
  8012f7:	57                   	push   %edi
  8012f8:	56                   	push   %esi
  8012f9:	53                   	push   %ebx
  8012fa:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801300:	8b 55 0c             	mov    0xc(%ebp),%edx
  801303:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801306:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801309:	8b 7d 18             	mov    0x18(%ebp),%edi
  80130c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80130f:	cd 30                	int    $0x30
  801311:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801314:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801317:	83 c4 10             	add    $0x10,%esp
  80131a:	5b                   	pop    %ebx
  80131b:	5e                   	pop    %esi
  80131c:	5f                   	pop    %edi
  80131d:	5d                   	pop    %ebp
  80131e:	c3                   	ret    

0080131f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80131f:	55                   	push   %ebp
  801320:	89 e5                	mov    %esp,%ebp
  801322:	83 ec 04             	sub    $0x4,%esp
  801325:	8b 45 10             	mov    0x10(%ebp),%eax
  801328:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80132b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80132e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	6a 00                	push   $0x0
  801337:	51                   	push   %ecx
  801338:	52                   	push   %edx
  801339:	ff 75 0c             	pushl  0xc(%ebp)
  80133c:	50                   	push   %eax
  80133d:	6a 00                	push   $0x0
  80133f:	e8 b0 ff ff ff       	call   8012f4 <syscall>
  801344:	83 c4 18             	add    $0x18,%esp
}
  801347:	90                   	nop
  801348:	c9                   	leave  
  801349:	c3                   	ret    

0080134a <sys_cgetc>:

int
sys_cgetc(void)
{
  80134a:	55                   	push   %ebp
  80134b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80134d:	6a 00                	push   $0x0
  80134f:	6a 00                	push   $0x0
  801351:	6a 00                	push   $0x0
  801353:	6a 00                	push   $0x0
  801355:	6a 00                	push   $0x0
  801357:	6a 02                	push   $0x2
  801359:	e8 96 ff ff ff       	call   8012f4 <syscall>
  80135e:	83 c4 18             	add    $0x18,%esp
}
  801361:	c9                   	leave  
  801362:	c3                   	ret    

00801363 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801363:	55                   	push   %ebp
  801364:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801366:	6a 00                	push   $0x0
  801368:	6a 00                	push   $0x0
  80136a:	6a 00                	push   $0x0
  80136c:	6a 00                	push   $0x0
  80136e:	6a 00                	push   $0x0
  801370:	6a 03                	push   $0x3
  801372:	e8 7d ff ff ff       	call   8012f4 <syscall>
  801377:	83 c4 18             	add    $0x18,%esp
}
  80137a:	90                   	nop
  80137b:	c9                   	leave  
  80137c:	c3                   	ret    

0080137d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80137d:	55                   	push   %ebp
  80137e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801380:	6a 00                	push   $0x0
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 00                	push   $0x0
  801388:	6a 00                	push   $0x0
  80138a:	6a 04                	push   $0x4
  80138c:	e8 63 ff ff ff       	call   8012f4 <syscall>
  801391:	83 c4 18             	add    $0x18,%esp
}
  801394:	90                   	nop
  801395:	c9                   	leave  
  801396:	c3                   	ret    

00801397 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801397:	55                   	push   %ebp
  801398:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80139a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80139d:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a0:	6a 00                	push   $0x0
  8013a2:	6a 00                	push   $0x0
  8013a4:	6a 00                	push   $0x0
  8013a6:	52                   	push   %edx
  8013a7:	50                   	push   %eax
  8013a8:	6a 08                	push   $0x8
  8013aa:	e8 45 ff ff ff       	call   8012f4 <syscall>
  8013af:	83 c4 18             	add    $0x18,%esp
}
  8013b2:	c9                   	leave  
  8013b3:	c3                   	ret    

008013b4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013b4:	55                   	push   %ebp
  8013b5:	89 e5                	mov    %esp,%ebp
  8013b7:	56                   	push   %esi
  8013b8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013b9:	8b 75 18             	mov    0x18(%ebp),%esi
  8013bc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013bf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c8:	56                   	push   %esi
  8013c9:	53                   	push   %ebx
  8013ca:	51                   	push   %ecx
  8013cb:	52                   	push   %edx
  8013cc:	50                   	push   %eax
  8013cd:	6a 09                	push   $0x9
  8013cf:	e8 20 ff ff ff       	call   8012f4 <syscall>
  8013d4:	83 c4 18             	add    $0x18,%esp
}
  8013d7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013da:	5b                   	pop    %ebx
  8013db:	5e                   	pop    %esi
  8013dc:	5d                   	pop    %ebp
  8013dd:	c3                   	ret    

008013de <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013de:	55                   	push   %ebp
  8013df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013e1:	6a 00                	push   $0x0
  8013e3:	6a 00                	push   $0x0
  8013e5:	6a 00                	push   $0x0
  8013e7:	6a 00                	push   $0x0
  8013e9:	ff 75 08             	pushl  0x8(%ebp)
  8013ec:	6a 0a                	push   $0xa
  8013ee:	e8 01 ff ff ff       	call   8012f4 <syscall>
  8013f3:	83 c4 18             	add    $0x18,%esp
}
  8013f6:	c9                   	leave  
  8013f7:	c3                   	ret    

008013f8 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013f8:	55                   	push   %ebp
  8013f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013fb:	6a 00                	push   $0x0
  8013fd:	6a 00                	push   $0x0
  8013ff:	6a 00                	push   $0x0
  801401:	ff 75 0c             	pushl  0xc(%ebp)
  801404:	ff 75 08             	pushl  0x8(%ebp)
  801407:	6a 0b                	push   $0xb
  801409:	e8 e6 fe ff ff       	call   8012f4 <syscall>
  80140e:	83 c4 18             	add    $0x18,%esp
}
  801411:	c9                   	leave  
  801412:	c3                   	ret    

00801413 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801413:	55                   	push   %ebp
  801414:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801416:	6a 00                	push   $0x0
  801418:	6a 00                	push   $0x0
  80141a:	6a 00                	push   $0x0
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	6a 0c                	push   $0xc
  801422:	e8 cd fe ff ff       	call   8012f4 <syscall>
  801427:	83 c4 18             	add    $0x18,%esp
}
  80142a:	c9                   	leave  
  80142b:	c3                   	ret    

0080142c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80142c:	55                   	push   %ebp
  80142d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80142f:	6a 00                	push   $0x0
  801431:	6a 00                	push   $0x0
  801433:	6a 00                	push   $0x0
  801435:	6a 00                	push   $0x0
  801437:	6a 00                	push   $0x0
  801439:	6a 0d                	push   $0xd
  80143b:	e8 b4 fe ff ff       	call   8012f4 <syscall>
  801440:	83 c4 18             	add    $0x18,%esp
}
  801443:	c9                   	leave  
  801444:	c3                   	ret    

00801445 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801445:	55                   	push   %ebp
  801446:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801448:	6a 00                	push   $0x0
  80144a:	6a 00                	push   $0x0
  80144c:	6a 00                	push   $0x0
  80144e:	6a 00                	push   $0x0
  801450:	6a 00                	push   $0x0
  801452:	6a 0e                	push   $0xe
  801454:	e8 9b fe ff ff       	call   8012f4 <syscall>
  801459:	83 c4 18             	add    $0x18,%esp
}
  80145c:	c9                   	leave  
  80145d:	c3                   	ret    

0080145e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80145e:	55                   	push   %ebp
  80145f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 00                	push   $0x0
  80146b:	6a 0f                	push   $0xf
  80146d:	e8 82 fe ff ff       	call   8012f4 <syscall>
  801472:	83 c4 18             	add    $0x18,%esp
}
  801475:	c9                   	leave  
  801476:	c3                   	ret    

00801477 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801477:	55                   	push   %ebp
  801478:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80147a:	6a 00                	push   $0x0
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 00                	push   $0x0
  801482:	ff 75 08             	pushl  0x8(%ebp)
  801485:	6a 10                	push   $0x10
  801487:	e8 68 fe ff ff       	call   8012f4 <syscall>
  80148c:	83 c4 18             	add    $0x18,%esp
}
  80148f:	c9                   	leave  
  801490:	c3                   	ret    

00801491 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801491:	55                   	push   %ebp
  801492:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801494:	6a 00                	push   $0x0
  801496:	6a 00                	push   $0x0
  801498:	6a 00                	push   $0x0
  80149a:	6a 00                	push   $0x0
  80149c:	6a 00                	push   $0x0
  80149e:	6a 11                	push   $0x11
  8014a0:	e8 4f fe ff ff       	call   8012f4 <syscall>
  8014a5:	83 c4 18             	add    $0x18,%esp
}
  8014a8:	90                   	nop
  8014a9:	c9                   	leave  
  8014aa:	c3                   	ret    

008014ab <sys_cputc>:

void
sys_cputc(const char c)
{
  8014ab:	55                   	push   %ebp
  8014ac:	89 e5                	mov    %esp,%ebp
  8014ae:	83 ec 04             	sub    $0x4,%esp
  8014b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014b7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014bb:	6a 00                	push   $0x0
  8014bd:	6a 00                	push   $0x0
  8014bf:	6a 00                	push   $0x0
  8014c1:	6a 00                	push   $0x0
  8014c3:	50                   	push   %eax
  8014c4:	6a 01                	push   $0x1
  8014c6:	e8 29 fe ff ff       	call   8012f4 <syscall>
  8014cb:	83 c4 18             	add    $0x18,%esp
}
  8014ce:	90                   	nop
  8014cf:	c9                   	leave  
  8014d0:	c3                   	ret    

008014d1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014d1:	55                   	push   %ebp
  8014d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014d4:	6a 00                	push   $0x0
  8014d6:	6a 00                	push   $0x0
  8014d8:	6a 00                	push   $0x0
  8014da:	6a 00                	push   $0x0
  8014dc:	6a 00                	push   $0x0
  8014de:	6a 14                	push   $0x14
  8014e0:	e8 0f fe ff ff       	call   8012f4 <syscall>
  8014e5:	83 c4 18             	add    $0x18,%esp
}
  8014e8:	90                   	nop
  8014e9:	c9                   	leave  
  8014ea:	c3                   	ret    

008014eb <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014eb:	55                   	push   %ebp
  8014ec:	89 e5                	mov    %esp,%ebp
  8014ee:	83 ec 04             	sub    $0x4,%esp
  8014f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f4:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014f7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014fa:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801501:	6a 00                	push   $0x0
  801503:	51                   	push   %ecx
  801504:	52                   	push   %edx
  801505:	ff 75 0c             	pushl  0xc(%ebp)
  801508:	50                   	push   %eax
  801509:	6a 15                	push   $0x15
  80150b:	e8 e4 fd ff ff       	call   8012f4 <syscall>
  801510:	83 c4 18             	add    $0x18,%esp
}
  801513:	c9                   	leave  
  801514:	c3                   	ret    

00801515 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801515:	55                   	push   %ebp
  801516:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801518:	8b 55 10             	mov    0x10(%ebp),%edx
  80151b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151e:	6a 00                	push   $0x0
  801520:	6a 00                	push   $0x0
  801522:	52                   	push   %edx
  801523:	50                   	push   %eax
  801524:	ff 75 08             	pushl  0x8(%ebp)
  801527:	6a 16                	push   $0x16
  801529:	e8 c6 fd ff ff       	call   8012f4 <syscall>
  80152e:	83 c4 18             	add    $0x18,%esp
}
  801531:	c9                   	leave  
  801532:	c3                   	ret    

00801533 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801533:	55                   	push   %ebp
  801534:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801536:	8b 55 0c             	mov    0xc(%ebp),%edx
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	6a 00                	push   $0x0
  80153e:	6a 00                	push   $0x0
  801540:	6a 00                	push   $0x0
  801542:	52                   	push   %edx
  801543:	50                   	push   %eax
  801544:	6a 17                	push   $0x17
  801546:	e8 a9 fd ff ff       	call   8012f4 <syscall>
  80154b:	83 c4 18             	add    $0x18,%esp
}
  80154e:	c9                   	leave  
  80154f:	c3                   	ret    

00801550 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801550:	55                   	push   %ebp
  801551:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801553:	8b 55 0c             	mov    0xc(%ebp),%edx
  801556:	8b 45 08             	mov    0x8(%ebp),%eax
  801559:	6a 00                	push   $0x0
  80155b:	6a 00                	push   $0x0
  80155d:	6a 00                	push   $0x0
  80155f:	52                   	push   %edx
  801560:	50                   	push   %eax
  801561:	6a 18                	push   $0x18
  801563:	e8 8c fd ff ff       	call   8012f4 <syscall>
  801568:	83 c4 18             	add    $0x18,%esp
}
  80156b:	c9                   	leave  
  80156c:	c3                   	ret    

0080156d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80156d:	55                   	push   %ebp
  80156e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801570:	8b 45 08             	mov    0x8(%ebp),%eax
  801573:	6a 00                	push   $0x0
  801575:	ff 75 14             	pushl  0x14(%ebp)
  801578:	ff 75 10             	pushl  0x10(%ebp)
  80157b:	ff 75 0c             	pushl  0xc(%ebp)
  80157e:	50                   	push   %eax
  80157f:	6a 19                	push   $0x19
  801581:	e8 6e fd ff ff       	call   8012f4 <syscall>
  801586:	83 c4 18             	add    $0x18,%esp
}
  801589:	c9                   	leave  
  80158a:	c3                   	ret    

0080158b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80158e:	8b 45 08             	mov    0x8(%ebp),%eax
  801591:	6a 00                	push   $0x0
  801593:	6a 00                	push   $0x0
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	50                   	push   %eax
  80159a:	6a 1a                	push   $0x1a
  80159c:	e8 53 fd ff ff       	call   8012f4 <syscall>
  8015a1:	83 c4 18             	add    $0x18,%esp
}
  8015a4:	90                   	nop
  8015a5:	c9                   	leave  
  8015a6:	c3                   	ret    

008015a7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015a7:	55                   	push   %ebp
  8015a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	50                   	push   %eax
  8015b6:	6a 1b                	push   $0x1b
  8015b8:	e8 37 fd ff ff       	call   8012f4 <syscall>
  8015bd:	83 c4 18             	add    $0x18,%esp
}
  8015c0:	c9                   	leave  
  8015c1:	c3                   	ret    

008015c2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015c2:	55                   	push   %ebp
  8015c3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 05                	push   $0x5
  8015d1:	e8 1e fd ff ff       	call   8012f4 <syscall>
  8015d6:	83 c4 18             	add    $0x18,%esp
}
  8015d9:	c9                   	leave  
  8015da:	c3                   	ret    

008015db <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015db:	55                   	push   %ebp
  8015dc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	6a 06                	push   $0x6
  8015ea:	e8 05 fd ff ff       	call   8012f4 <syscall>
  8015ef:	83 c4 18             	add    $0x18,%esp
}
  8015f2:	c9                   	leave  
  8015f3:	c3                   	ret    

008015f4 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015f4:	55                   	push   %ebp
  8015f5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 00                	push   $0x0
  801601:	6a 07                	push   $0x7
  801603:	e8 ec fc ff ff       	call   8012f4 <syscall>
  801608:	83 c4 18             	add    $0x18,%esp
}
  80160b:	c9                   	leave  
  80160c:	c3                   	ret    

0080160d <sys_exit_env>:


void sys_exit_env(void)
{
  80160d:	55                   	push   %ebp
  80160e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 00                	push   $0x0
  80161a:	6a 1c                	push   $0x1c
  80161c:	e8 d3 fc ff ff       	call   8012f4 <syscall>
  801621:	83 c4 18             	add    $0x18,%esp
}
  801624:	90                   	nop
  801625:	c9                   	leave  
  801626:	c3                   	ret    

00801627 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801627:	55                   	push   %ebp
  801628:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	ff 75 10             	pushl  0x10(%ebp)
  801631:	ff 75 0c             	pushl  0xc(%ebp)
  801634:	ff 75 08             	pushl  0x8(%ebp)
  801637:	6a 13                	push   $0x13
  801639:	e8 b6 fc ff ff       	call   8012f4 <syscall>
  80163e:	83 c4 18             	add    $0x18,%esp
	return ;
  801641:	90                   	nop
}
  801642:	c9                   	leave  
  801643:	c3                   	ret    

00801644 <sys_rcr2>:
uint32 sys_rcr2()
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	6a 00                	push   $0x0
  801651:	6a 1e                	push   $0x1e
  801653:	e8 9c fc ff ff       	call   8012f4 <syscall>
  801658:	83 c4 18             	add    $0x18,%esp
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
  801660:	83 ec 04             	sub    $0x4,%esp
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801669:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	50                   	push   %eax
  801676:	6a 1f                	push   $0x1f
  801678:	e8 77 fc ff ff       	call   8012f4 <syscall>
  80167d:	83 c4 18             	add    $0x18,%esp
	return ;
  801680:	90                   	nop
}
  801681:	c9                   	leave  
  801682:	c3                   	ret    

00801683 <rsttst>:
void rsttst()
{
  801683:	55                   	push   %ebp
  801684:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 21                	push   $0x21
  801692:	e8 5d fc ff ff       	call   8012f4 <syscall>
  801697:	83 c4 18             	add    $0x18,%esp
	return ;
  80169a:	90                   	nop
}
  80169b:	c9                   	leave  
  80169c:	c3                   	ret    

0080169d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80169d:	55                   	push   %ebp
  80169e:	89 e5                	mov    %esp,%ebp
  8016a0:	83 ec 04             	sub    $0x4,%esp
  8016a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8016a6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016a9:	8b 55 18             	mov    0x18(%ebp),%edx
  8016ac:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016b0:	52                   	push   %edx
  8016b1:	50                   	push   %eax
  8016b2:	ff 75 10             	pushl  0x10(%ebp)
  8016b5:	ff 75 0c             	pushl  0xc(%ebp)
  8016b8:	ff 75 08             	pushl  0x8(%ebp)
  8016bb:	6a 20                	push   $0x20
  8016bd:	e8 32 fc ff ff       	call   8012f4 <syscall>
  8016c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8016c5:	90                   	nop
}
  8016c6:	c9                   	leave  
  8016c7:	c3                   	ret    

008016c8 <chktst>:
void chktst(uint32 n)
{
  8016c8:	55                   	push   %ebp
  8016c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	ff 75 08             	pushl  0x8(%ebp)
  8016d6:	6a 22                	push   $0x22
  8016d8:	e8 17 fc ff ff       	call   8012f4 <syscall>
  8016dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8016e0:	90                   	nop
}
  8016e1:	c9                   	leave  
  8016e2:	c3                   	ret    

008016e3 <inctst>:

void inctst()
{
  8016e3:	55                   	push   %ebp
  8016e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 23                	push   $0x23
  8016f2:	e8 fd fb ff ff       	call   8012f4 <syscall>
  8016f7:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fa:	90                   	nop
}
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <gettst>:
uint32 gettst()
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 24                	push   $0x24
  80170c:	e8 e3 fb ff ff       	call   8012f4 <syscall>
  801711:	83 c4 18             	add    $0x18,%esp
}
  801714:	c9                   	leave  
  801715:	c3                   	ret    

00801716 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801716:	55                   	push   %ebp
  801717:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	6a 00                	push   $0x0
  801723:	6a 25                	push   $0x25
  801725:	e8 ca fb ff ff       	call   8012f4 <syscall>
  80172a:	83 c4 18             	add    $0x18,%esp
  80172d:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801732:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801737:	c9                   	leave  
  801738:	c3                   	ret    

00801739 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801739:	55                   	push   %ebp
  80173a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80173c:	8b 45 08             	mov    0x8(%ebp),%eax
  80173f:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	6a 00                	push   $0x0
  80174c:	ff 75 08             	pushl  0x8(%ebp)
  80174f:	6a 26                	push   $0x26
  801751:	e8 9e fb ff ff       	call   8012f4 <syscall>
  801756:	83 c4 18             	add    $0x18,%esp
	return ;
  801759:	90                   	nop
}
  80175a:	c9                   	leave  
  80175b:	c3                   	ret    

0080175c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80175c:	55                   	push   %ebp
  80175d:	89 e5                	mov    %esp,%ebp
  80175f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801760:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801763:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801766:	8b 55 0c             	mov    0xc(%ebp),%edx
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	6a 00                	push   $0x0
  80176e:	53                   	push   %ebx
  80176f:	51                   	push   %ecx
  801770:	52                   	push   %edx
  801771:	50                   	push   %eax
  801772:	6a 27                	push   $0x27
  801774:	e8 7b fb ff ff       	call   8012f4 <syscall>
  801779:	83 c4 18             	add    $0x18,%esp
}
  80177c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801784:	8b 55 0c             	mov    0xc(%ebp),%edx
  801787:	8b 45 08             	mov    0x8(%ebp),%eax
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	52                   	push   %edx
  801791:	50                   	push   %eax
  801792:	6a 28                	push   $0x28
  801794:	e8 5b fb ff ff       	call   8012f4 <syscall>
  801799:	83 c4 18             	add    $0x18,%esp
}
  80179c:	c9                   	leave  
  80179d:	c3                   	ret    

0080179e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017a1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017aa:	6a 00                	push   $0x0
  8017ac:	51                   	push   %ecx
  8017ad:	ff 75 10             	pushl  0x10(%ebp)
  8017b0:	52                   	push   %edx
  8017b1:	50                   	push   %eax
  8017b2:	6a 29                	push   $0x29
  8017b4:	e8 3b fb ff ff       	call   8012f4 <syscall>
  8017b9:	83 c4 18             	add    $0x18,%esp
}
  8017bc:	c9                   	leave  
  8017bd:	c3                   	ret    

008017be <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017be:	55                   	push   %ebp
  8017bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	ff 75 10             	pushl  0x10(%ebp)
  8017c8:	ff 75 0c             	pushl  0xc(%ebp)
  8017cb:	ff 75 08             	pushl  0x8(%ebp)
  8017ce:	6a 12                	push   $0x12
  8017d0:	e8 1f fb ff ff       	call   8012f4 <syscall>
  8017d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8017d8:	90                   	nop
}
  8017d9:	c9                   	leave  
  8017da:	c3                   	ret    

008017db <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017db:	55                   	push   %ebp
  8017dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 00                	push   $0x0
  8017ea:	52                   	push   %edx
  8017eb:	50                   	push   %eax
  8017ec:	6a 2a                	push   $0x2a
  8017ee:	e8 01 fb ff ff       	call   8012f4 <syscall>
  8017f3:	83 c4 18             	add    $0x18,%esp
	return;
  8017f6:	90                   	nop
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	6a 2b                	push   $0x2b
  801808:	e8 e7 fa ff ff       	call   8012f4 <syscall>
  80180d:	83 c4 18             	add    $0x18,%esp
}
  801810:	c9                   	leave  
  801811:	c3                   	ret    

00801812 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801812:	55                   	push   %ebp
  801813:	89 e5                	mov    %esp,%ebp
  801815:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801818:	83 ec 04             	sub    $0x4,%esp
  80181b:	68 88 22 80 00       	push   $0x802288
  801820:	68 0a 01 00 00       	push   $0x10a
  801825:	68 98 22 80 00       	push   $0x802298
  80182a:	e8 38 00 00 00       	call   801867 <_panic>

0080182f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80182f:	55                   	push   %ebp
  801830:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 00                	push   $0x0
  801838:	ff 75 0c             	pushl  0xc(%ebp)
  80183b:	ff 75 08             	pushl  0x8(%ebp)
  80183e:	6a 33                	push   $0x33
  801840:	e8 af fa ff ff       	call   8012f4 <syscall>
  801845:	83 c4 18             	add    $0x18,%esp
	return;
  801848:	90                   	nop
}
  801849:	c9                   	leave  
  80184a:	c3                   	ret    

0080184b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80184b:	55                   	push   %ebp
  80184c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	ff 75 0c             	pushl  0xc(%ebp)
  801857:	ff 75 08             	pushl  0x8(%ebp)
  80185a:	6a 34                	push   $0x34
  80185c:	e8 93 fa ff ff       	call   8012f4 <syscall>
  801861:	83 c4 18             	add    $0x18,%esp
	return ;
  801864:	90                   	nop
}
  801865:	c9                   	leave  
  801866:	c3                   	ret    

00801867 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801867:	55                   	push   %ebp
  801868:	89 e5                	mov    %esp,%ebp
  80186a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80186d:	8d 45 10             	lea    0x10(%ebp),%eax
  801870:	83 c0 04             	add    $0x4,%eax
  801873:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801876:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  80187b:	85 c0                	test   %eax,%eax
  80187d:	74 16                	je     801895 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80187f:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801884:	83 ec 08             	sub    $0x8,%esp
  801887:	50                   	push   %eax
  801888:	68 a8 22 80 00       	push   $0x8022a8
  80188d:	e8 7d eb ff ff       	call   80040f <cprintf>
  801892:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801895:	a1 04 30 80 00       	mov    0x803004,%eax
  80189a:	83 ec 0c             	sub    $0xc,%esp
  80189d:	ff 75 0c             	pushl  0xc(%ebp)
  8018a0:	ff 75 08             	pushl  0x8(%ebp)
  8018a3:	50                   	push   %eax
  8018a4:	68 b0 22 80 00       	push   $0x8022b0
  8018a9:	6a 74                	push   $0x74
  8018ab:	e8 8c eb ff ff       	call   80043c <cprintf_colored>
  8018b0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b6:	83 ec 08             	sub    $0x8,%esp
  8018b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8018bc:	50                   	push   %eax
  8018bd:	e8 de ea ff ff       	call   8003a0 <vcprintf>
  8018c2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018c5:	83 ec 08             	sub    $0x8,%esp
  8018c8:	6a 00                	push   $0x0
  8018ca:	68 d8 22 80 00       	push   $0x8022d8
  8018cf:	e8 cc ea ff ff       	call   8003a0 <vcprintf>
  8018d4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018d7:	e8 45 ea ff ff       	call   800321 <exit>

	// should not return here
	while (1) ;
  8018dc:	eb fe                	jmp    8018dc <_panic+0x75>

008018de <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018de:	55                   	push   %ebp
  8018df:	89 e5                	mov    %esp,%ebp
  8018e1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018e4:	a1 20 30 80 00       	mov    0x803020,%eax
  8018e9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8018ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f2:	39 c2                	cmp    %eax,%edx
  8018f4:	74 14                	je     80190a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018f6:	83 ec 04             	sub    $0x4,%esp
  8018f9:	68 dc 22 80 00       	push   $0x8022dc
  8018fe:	6a 26                	push   $0x26
  801900:	68 28 23 80 00       	push   $0x802328
  801905:	e8 5d ff ff ff       	call   801867 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80190a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801911:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801918:	e9 c5 00 00 00       	jmp    8019e2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80191d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801920:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801927:	8b 45 08             	mov    0x8(%ebp),%eax
  80192a:	01 d0                	add    %edx,%eax
  80192c:	8b 00                	mov    (%eax),%eax
  80192e:	85 c0                	test   %eax,%eax
  801930:	75 08                	jne    80193a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801932:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801935:	e9 a5 00 00 00       	jmp    8019df <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80193a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801941:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801948:	eb 69                	jmp    8019b3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80194a:	a1 20 30 80 00       	mov    0x803020,%eax
  80194f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801955:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801958:	89 d0                	mov    %edx,%eax
  80195a:	01 c0                	add    %eax,%eax
  80195c:	01 d0                	add    %edx,%eax
  80195e:	c1 e0 03             	shl    $0x3,%eax
  801961:	01 c8                	add    %ecx,%eax
  801963:	8a 40 04             	mov    0x4(%eax),%al
  801966:	84 c0                	test   %al,%al
  801968:	75 46                	jne    8019b0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80196a:	a1 20 30 80 00       	mov    0x803020,%eax
  80196f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801975:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801978:	89 d0                	mov    %edx,%eax
  80197a:	01 c0                	add    %eax,%eax
  80197c:	01 d0                	add    %edx,%eax
  80197e:	c1 e0 03             	shl    $0x3,%eax
  801981:	01 c8                	add    %ecx,%eax
  801983:	8b 00                	mov    (%eax),%eax
  801985:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801988:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80198b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801990:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801992:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801995:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80199c:	8b 45 08             	mov    0x8(%ebp),%eax
  80199f:	01 c8                	add    %ecx,%eax
  8019a1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019a3:	39 c2                	cmp    %eax,%edx
  8019a5:	75 09                	jne    8019b0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019a7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019ae:	eb 15                	jmp    8019c5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019b0:	ff 45 e8             	incl   -0x18(%ebp)
  8019b3:	a1 20 30 80 00       	mov    0x803020,%eax
  8019b8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019c1:	39 c2                	cmp    %eax,%edx
  8019c3:	77 85                	ja     80194a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019c5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019c9:	75 14                	jne    8019df <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019cb:	83 ec 04             	sub    $0x4,%esp
  8019ce:	68 34 23 80 00       	push   $0x802334
  8019d3:	6a 3a                	push   $0x3a
  8019d5:	68 28 23 80 00       	push   $0x802328
  8019da:	e8 88 fe ff ff       	call   801867 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019df:	ff 45 f0             	incl   -0x10(%ebp)
  8019e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019e5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019e8:	0f 8c 2f ff ff ff    	jl     80191d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019f5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019fc:	eb 26                	jmp    801a24 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019fe:	a1 20 30 80 00       	mov    0x803020,%eax
  801a03:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a09:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a0c:	89 d0                	mov    %edx,%eax
  801a0e:	01 c0                	add    %eax,%eax
  801a10:	01 d0                	add    %edx,%eax
  801a12:	c1 e0 03             	shl    $0x3,%eax
  801a15:	01 c8                	add    %ecx,%eax
  801a17:	8a 40 04             	mov    0x4(%eax),%al
  801a1a:	3c 01                	cmp    $0x1,%al
  801a1c:	75 03                	jne    801a21 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a1e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a21:	ff 45 e0             	incl   -0x20(%ebp)
  801a24:	a1 20 30 80 00       	mov    0x803020,%eax
  801a29:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a2f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a32:	39 c2                	cmp    %eax,%edx
  801a34:	77 c8                	ja     8019fe <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a39:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a3c:	74 14                	je     801a52 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a3e:	83 ec 04             	sub    $0x4,%esp
  801a41:	68 88 23 80 00       	push   $0x802388
  801a46:	6a 44                	push   $0x44
  801a48:	68 28 23 80 00       	push   $0x802328
  801a4d:	e8 15 fe ff ff       	call   801867 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a52:	90                   	nop
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    
  801a55:	66 90                	xchg   %ax,%ax
  801a57:	90                   	nop

00801a58 <__udivdi3>:
  801a58:	55                   	push   %ebp
  801a59:	57                   	push   %edi
  801a5a:	56                   	push   %esi
  801a5b:	53                   	push   %ebx
  801a5c:	83 ec 1c             	sub    $0x1c,%esp
  801a5f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a63:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a67:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a6b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a6f:	89 ca                	mov    %ecx,%edx
  801a71:	89 f8                	mov    %edi,%eax
  801a73:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a77:	85 f6                	test   %esi,%esi
  801a79:	75 2d                	jne    801aa8 <__udivdi3+0x50>
  801a7b:	39 cf                	cmp    %ecx,%edi
  801a7d:	77 65                	ja     801ae4 <__udivdi3+0x8c>
  801a7f:	89 fd                	mov    %edi,%ebp
  801a81:	85 ff                	test   %edi,%edi
  801a83:	75 0b                	jne    801a90 <__udivdi3+0x38>
  801a85:	b8 01 00 00 00       	mov    $0x1,%eax
  801a8a:	31 d2                	xor    %edx,%edx
  801a8c:	f7 f7                	div    %edi
  801a8e:	89 c5                	mov    %eax,%ebp
  801a90:	31 d2                	xor    %edx,%edx
  801a92:	89 c8                	mov    %ecx,%eax
  801a94:	f7 f5                	div    %ebp
  801a96:	89 c1                	mov    %eax,%ecx
  801a98:	89 d8                	mov    %ebx,%eax
  801a9a:	f7 f5                	div    %ebp
  801a9c:	89 cf                	mov    %ecx,%edi
  801a9e:	89 fa                	mov    %edi,%edx
  801aa0:	83 c4 1c             	add    $0x1c,%esp
  801aa3:	5b                   	pop    %ebx
  801aa4:	5e                   	pop    %esi
  801aa5:	5f                   	pop    %edi
  801aa6:	5d                   	pop    %ebp
  801aa7:	c3                   	ret    
  801aa8:	39 ce                	cmp    %ecx,%esi
  801aaa:	77 28                	ja     801ad4 <__udivdi3+0x7c>
  801aac:	0f bd fe             	bsr    %esi,%edi
  801aaf:	83 f7 1f             	xor    $0x1f,%edi
  801ab2:	75 40                	jne    801af4 <__udivdi3+0x9c>
  801ab4:	39 ce                	cmp    %ecx,%esi
  801ab6:	72 0a                	jb     801ac2 <__udivdi3+0x6a>
  801ab8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801abc:	0f 87 9e 00 00 00    	ja     801b60 <__udivdi3+0x108>
  801ac2:	b8 01 00 00 00       	mov    $0x1,%eax
  801ac7:	89 fa                	mov    %edi,%edx
  801ac9:	83 c4 1c             	add    $0x1c,%esp
  801acc:	5b                   	pop    %ebx
  801acd:	5e                   	pop    %esi
  801ace:	5f                   	pop    %edi
  801acf:	5d                   	pop    %ebp
  801ad0:	c3                   	ret    
  801ad1:	8d 76 00             	lea    0x0(%esi),%esi
  801ad4:	31 ff                	xor    %edi,%edi
  801ad6:	31 c0                	xor    %eax,%eax
  801ad8:	89 fa                	mov    %edi,%edx
  801ada:	83 c4 1c             	add    $0x1c,%esp
  801add:	5b                   	pop    %ebx
  801ade:	5e                   	pop    %esi
  801adf:	5f                   	pop    %edi
  801ae0:	5d                   	pop    %ebp
  801ae1:	c3                   	ret    
  801ae2:	66 90                	xchg   %ax,%ax
  801ae4:	89 d8                	mov    %ebx,%eax
  801ae6:	f7 f7                	div    %edi
  801ae8:	31 ff                	xor    %edi,%edi
  801aea:	89 fa                	mov    %edi,%edx
  801aec:	83 c4 1c             	add    $0x1c,%esp
  801aef:	5b                   	pop    %ebx
  801af0:	5e                   	pop    %esi
  801af1:	5f                   	pop    %edi
  801af2:	5d                   	pop    %ebp
  801af3:	c3                   	ret    
  801af4:	bd 20 00 00 00       	mov    $0x20,%ebp
  801af9:	89 eb                	mov    %ebp,%ebx
  801afb:	29 fb                	sub    %edi,%ebx
  801afd:	89 f9                	mov    %edi,%ecx
  801aff:	d3 e6                	shl    %cl,%esi
  801b01:	89 c5                	mov    %eax,%ebp
  801b03:	88 d9                	mov    %bl,%cl
  801b05:	d3 ed                	shr    %cl,%ebp
  801b07:	89 e9                	mov    %ebp,%ecx
  801b09:	09 f1                	or     %esi,%ecx
  801b0b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b0f:	89 f9                	mov    %edi,%ecx
  801b11:	d3 e0                	shl    %cl,%eax
  801b13:	89 c5                	mov    %eax,%ebp
  801b15:	89 d6                	mov    %edx,%esi
  801b17:	88 d9                	mov    %bl,%cl
  801b19:	d3 ee                	shr    %cl,%esi
  801b1b:	89 f9                	mov    %edi,%ecx
  801b1d:	d3 e2                	shl    %cl,%edx
  801b1f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b23:	88 d9                	mov    %bl,%cl
  801b25:	d3 e8                	shr    %cl,%eax
  801b27:	09 c2                	or     %eax,%edx
  801b29:	89 d0                	mov    %edx,%eax
  801b2b:	89 f2                	mov    %esi,%edx
  801b2d:	f7 74 24 0c          	divl   0xc(%esp)
  801b31:	89 d6                	mov    %edx,%esi
  801b33:	89 c3                	mov    %eax,%ebx
  801b35:	f7 e5                	mul    %ebp
  801b37:	39 d6                	cmp    %edx,%esi
  801b39:	72 19                	jb     801b54 <__udivdi3+0xfc>
  801b3b:	74 0b                	je     801b48 <__udivdi3+0xf0>
  801b3d:	89 d8                	mov    %ebx,%eax
  801b3f:	31 ff                	xor    %edi,%edi
  801b41:	e9 58 ff ff ff       	jmp    801a9e <__udivdi3+0x46>
  801b46:	66 90                	xchg   %ax,%ax
  801b48:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b4c:	89 f9                	mov    %edi,%ecx
  801b4e:	d3 e2                	shl    %cl,%edx
  801b50:	39 c2                	cmp    %eax,%edx
  801b52:	73 e9                	jae    801b3d <__udivdi3+0xe5>
  801b54:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b57:	31 ff                	xor    %edi,%edi
  801b59:	e9 40 ff ff ff       	jmp    801a9e <__udivdi3+0x46>
  801b5e:	66 90                	xchg   %ax,%ax
  801b60:	31 c0                	xor    %eax,%eax
  801b62:	e9 37 ff ff ff       	jmp    801a9e <__udivdi3+0x46>
  801b67:	90                   	nop

00801b68 <__umoddi3>:
  801b68:	55                   	push   %ebp
  801b69:	57                   	push   %edi
  801b6a:	56                   	push   %esi
  801b6b:	53                   	push   %ebx
  801b6c:	83 ec 1c             	sub    $0x1c,%esp
  801b6f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b73:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b77:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b7b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b7f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b83:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b87:	89 f3                	mov    %esi,%ebx
  801b89:	89 fa                	mov    %edi,%edx
  801b8b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b8f:	89 34 24             	mov    %esi,(%esp)
  801b92:	85 c0                	test   %eax,%eax
  801b94:	75 1a                	jne    801bb0 <__umoddi3+0x48>
  801b96:	39 f7                	cmp    %esi,%edi
  801b98:	0f 86 a2 00 00 00    	jbe    801c40 <__umoddi3+0xd8>
  801b9e:	89 c8                	mov    %ecx,%eax
  801ba0:	89 f2                	mov    %esi,%edx
  801ba2:	f7 f7                	div    %edi
  801ba4:	89 d0                	mov    %edx,%eax
  801ba6:	31 d2                	xor    %edx,%edx
  801ba8:	83 c4 1c             	add    $0x1c,%esp
  801bab:	5b                   	pop    %ebx
  801bac:	5e                   	pop    %esi
  801bad:	5f                   	pop    %edi
  801bae:	5d                   	pop    %ebp
  801baf:	c3                   	ret    
  801bb0:	39 f0                	cmp    %esi,%eax
  801bb2:	0f 87 ac 00 00 00    	ja     801c64 <__umoddi3+0xfc>
  801bb8:	0f bd e8             	bsr    %eax,%ebp
  801bbb:	83 f5 1f             	xor    $0x1f,%ebp
  801bbe:	0f 84 ac 00 00 00    	je     801c70 <__umoddi3+0x108>
  801bc4:	bf 20 00 00 00       	mov    $0x20,%edi
  801bc9:	29 ef                	sub    %ebp,%edi
  801bcb:	89 fe                	mov    %edi,%esi
  801bcd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bd1:	89 e9                	mov    %ebp,%ecx
  801bd3:	d3 e0                	shl    %cl,%eax
  801bd5:	89 d7                	mov    %edx,%edi
  801bd7:	89 f1                	mov    %esi,%ecx
  801bd9:	d3 ef                	shr    %cl,%edi
  801bdb:	09 c7                	or     %eax,%edi
  801bdd:	89 e9                	mov    %ebp,%ecx
  801bdf:	d3 e2                	shl    %cl,%edx
  801be1:	89 14 24             	mov    %edx,(%esp)
  801be4:	89 d8                	mov    %ebx,%eax
  801be6:	d3 e0                	shl    %cl,%eax
  801be8:	89 c2                	mov    %eax,%edx
  801bea:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bee:	d3 e0                	shl    %cl,%eax
  801bf0:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bf4:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bf8:	89 f1                	mov    %esi,%ecx
  801bfa:	d3 e8                	shr    %cl,%eax
  801bfc:	09 d0                	or     %edx,%eax
  801bfe:	d3 eb                	shr    %cl,%ebx
  801c00:	89 da                	mov    %ebx,%edx
  801c02:	f7 f7                	div    %edi
  801c04:	89 d3                	mov    %edx,%ebx
  801c06:	f7 24 24             	mull   (%esp)
  801c09:	89 c6                	mov    %eax,%esi
  801c0b:	89 d1                	mov    %edx,%ecx
  801c0d:	39 d3                	cmp    %edx,%ebx
  801c0f:	0f 82 87 00 00 00    	jb     801c9c <__umoddi3+0x134>
  801c15:	0f 84 91 00 00 00    	je     801cac <__umoddi3+0x144>
  801c1b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c1f:	29 f2                	sub    %esi,%edx
  801c21:	19 cb                	sbb    %ecx,%ebx
  801c23:	89 d8                	mov    %ebx,%eax
  801c25:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c29:	d3 e0                	shl    %cl,%eax
  801c2b:	89 e9                	mov    %ebp,%ecx
  801c2d:	d3 ea                	shr    %cl,%edx
  801c2f:	09 d0                	or     %edx,%eax
  801c31:	89 e9                	mov    %ebp,%ecx
  801c33:	d3 eb                	shr    %cl,%ebx
  801c35:	89 da                	mov    %ebx,%edx
  801c37:	83 c4 1c             	add    $0x1c,%esp
  801c3a:	5b                   	pop    %ebx
  801c3b:	5e                   	pop    %esi
  801c3c:	5f                   	pop    %edi
  801c3d:	5d                   	pop    %ebp
  801c3e:	c3                   	ret    
  801c3f:	90                   	nop
  801c40:	89 fd                	mov    %edi,%ebp
  801c42:	85 ff                	test   %edi,%edi
  801c44:	75 0b                	jne    801c51 <__umoddi3+0xe9>
  801c46:	b8 01 00 00 00       	mov    $0x1,%eax
  801c4b:	31 d2                	xor    %edx,%edx
  801c4d:	f7 f7                	div    %edi
  801c4f:	89 c5                	mov    %eax,%ebp
  801c51:	89 f0                	mov    %esi,%eax
  801c53:	31 d2                	xor    %edx,%edx
  801c55:	f7 f5                	div    %ebp
  801c57:	89 c8                	mov    %ecx,%eax
  801c59:	f7 f5                	div    %ebp
  801c5b:	89 d0                	mov    %edx,%eax
  801c5d:	e9 44 ff ff ff       	jmp    801ba6 <__umoddi3+0x3e>
  801c62:	66 90                	xchg   %ax,%ax
  801c64:	89 c8                	mov    %ecx,%eax
  801c66:	89 f2                	mov    %esi,%edx
  801c68:	83 c4 1c             	add    $0x1c,%esp
  801c6b:	5b                   	pop    %ebx
  801c6c:	5e                   	pop    %esi
  801c6d:	5f                   	pop    %edi
  801c6e:	5d                   	pop    %ebp
  801c6f:	c3                   	ret    
  801c70:	3b 04 24             	cmp    (%esp),%eax
  801c73:	72 06                	jb     801c7b <__umoddi3+0x113>
  801c75:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c79:	77 0f                	ja     801c8a <__umoddi3+0x122>
  801c7b:	89 f2                	mov    %esi,%edx
  801c7d:	29 f9                	sub    %edi,%ecx
  801c7f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c83:	89 14 24             	mov    %edx,(%esp)
  801c86:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c8a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c8e:	8b 14 24             	mov    (%esp),%edx
  801c91:	83 c4 1c             	add    $0x1c,%esp
  801c94:	5b                   	pop    %ebx
  801c95:	5e                   	pop    %esi
  801c96:	5f                   	pop    %edi
  801c97:	5d                   	pop    %ebp
  801c98:	c3                   	ret    
  801c99:	8d 76 00             	lea    0x0(%esi),%esi
  801c9c:	2b 04 24             	sub    (%esp),%eax
  801c9f:	19 fa                	sbb    %edi,%edx
  801ca1:	89 d1                	mov    %edx,%ecx
  801ca3:	89 c6                	mov    %eax,%esi
  801ca5:	e9 71 ff ff ff       	jmp    801c1b <__umoddi3+0xb3>
  801caa:	66 90                	xchg   %ax,%ax
  801cac:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cb0:	72 ea                	jb     801c9c <__umoddi3+0x134>
  801cb2:	89 d9                	mov    %ebx,%ecx
  801cb4:	e9 62 ff ff ff       	jmp    801c1b <__umoddi3+0xb3>
