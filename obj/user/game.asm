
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
  800072:	68 e0 1c 80 00       	push   $0x801ce0
  800077:	ff 75 f0             	pushl  -0x10(%ebp)
  80007a:	e8 d9 03 00 00       	call   800458 <cprintf_colored>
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
  8000ac:	68 e5 1c 80 00       	push   $0x801ce5
  8000b1:	e8 75 03 00 00       	call   80042b <cprintf>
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
  8000da:	e8 18 15 00 00       	call   8015f7 <sys_getenvindex>
  8000df:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000e2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000e5:	89 d0                	mov    %edx,%eax
  8000e7:	c1 e0 03             	shl    $0x3,%eax
  8000ea:	01 d0                	add    %edx,%eax
  8000ec:	c1 e0 05             	shl    $0x5,%eax
  8000ef:	01 d0                	add    %edx,%eax
  8000f1:	c1 e0 04             	shl    $0x4,%eax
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
  80013f:	0f 84 d4 01 00 00    	je     800319 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800145:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80014b:	bb 67 1e 80 00       	mov    $0x801e67,%ebx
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
  800183:	e8 6f 16 00 00       	call   8017f7 <sys_utilities>
  800188:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80018b:	e8 ef 11 00 00       	call   80137f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800190:	83 ec 0c             	sub    $0xc,%esp
  800193:	68 04 1d 80 00       	push   $0x801d04
  800198:	e8 8e 02 00 00       	call   80042b <cprintf>
  80019d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001a3:	85 c0                	test   %eax,%eax
  8001a5:	74 58                	je     8001ff <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001a7:	e8 69 16 00 00       	call   801815 <sys_get_optimal_num_faults>
  8001ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001af:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b5:	bb cb 1e 80 00       	mov    $0x801ecb,%ebx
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
  8001e2:	e8 10 16 00 00       	call   8017f7 <sys_utilities>
  8001e7:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001ea:	83 ec 08             	sub    $0x8,%esp
  8001ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f0:	68 2c 1d 80 00       	push   $0x801d2c
  8001f5:	e8 31 02 00 00       	call   80042b <cprintf>
  8001fa:	83 c4 10             	add    $0x10,%esp
  8001fd:	eb 59                	jmp    800258 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800204:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  80020a:	a1 20 30 80 00       	mov    0x803020,%eax
  80020f:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800215:	83 ec 04             	sub    $0x4,%esp
  800218:	52                   	push   %edx
  800219:	50                   	push   %eax
  80021a:	68 50 1d 80 00       	push   $0x801d50
  80021f:	e8 07 02 00 00       	call   80042b <cprintf>
  800224:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800227:	a1 20 30 80 00       	mov    0x803020,%eax
  80022c:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  800232:	a1 20 30 80 00       	mov    0x803020,%eax
  800237:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80023d:	a1 20 30 80 00       	mov    0x803020,%eax
  800242:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800248:	51                   	push   %ecx
  800249:	52                   	push   %edx
  80024a:	50                   	push   %eax
  80024b:	68 7c 1d 80 00       	push   $0x801d7c
  800250:	e8 d6 01 00 00       	call   80042b <cprintf>
  800255:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800258:	a1 20 30 80 00       	mov    0x803020,%eax
  80025d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800263:	83 ec 08             	sub    $0x8,%esp
  800266:	50                   	push   %eax
  800267:	68 d9 1d 80 00       	push   $0x801dd9
  80026c:	e8 ba 01 00 00       	call   80042b <cprintf>
  800271:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800274:	83 ec 0c             	sub    $0xc,%esp
  800277:	68 f2 1d 80 00       	push   $0x801df2
  80027c:	e8 aa 01 00 00       	call   80042b <cprintf>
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
  8002a6:	68 0e 1e 80 00       	push   $0x801e0e
  8002ab:	e8 7b 01 00 00       	call   80042b <cprintf>
  8002b0:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002b3:	ff 45 e4             	incl   -0x1c(%ebp)
  8002b6:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002ba:	7e d1                	jle    80028d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002bc:	83 ec 0c             	sub    $0xc,%esp
  8002bf:	68 1d 1e 80 00       	push   $0x801e1d
  8002c4:	e8 62 01 00 00       	call   80042b <cprintf>
  8002c9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d1:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002d7:	83 ec 08             	sub    $0x8,%esp
  8002da:	50                   	push   %eax
  8002db:	68 24 1e 80 00       	push   $0x801e24
  8002e0:	e8 46 01 00 00       	call   80042b <cprintf>
  8002e5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002e8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ed:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8002f3:	83 ec 08             	sub    $0x8,%esp
  8002f6:	50                   	push   %eax
  8002f7:	68 44 1e 80 00       	push   $0x801e44
  8002fc:	e8 2a 01 00 00       	call   80042b <cprintf>
  800301:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800304:	83 ec 0c             	sub    $0xc,%esp
  800307:	68 04 1d 80 00       	push   $0x801d04
  80030c:	e8 1a 01 00 00       	call   80042b <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800314:	e8 80 10 00 00       	call   801399 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800319:	e8 1f 00 00 00       	call   80033d <exit>
}
  80031e:	90                   	nop
  80031f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800322:	5b                   	pop    %ebx
  800323:	5e                   	pop    %esi
  800324:	5f                   	pop    %edi
  800325:	5d                   	pop    %ebp
  800326:	c3                   	ret    

00800327 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800327:	55                   	push   %ebp
  800328:	89 e5                	mov    %esp,%ebp
  80032a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80032d:	83 ec 0c             	sub    $0xc,%esp
  800330:	6a 00                	push   $0x0
  800332:	e8 8c 12 00 00       	call   8015c3 <sys_destroy_env>
  800337:	83 c4 10             	add    $0x10,%esp
}
  80033a:	90                   	nop
  80033b:	c9                   	leave  
  80033c:	c3                   	ret    

0080033d <exit>:

void
exit(void)
{
  80033d:	55                   	push   %ebp
  80033e:	89 e5                	mov    %esp,%ebp
  800340:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800343:	e8 e1 12 00 00       	call   801629 <sys_exit_env>
}
  800348:	90                   	nop
  800349:	c9                   	leave  
  80034a:	c3                   	ret    

0080034b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80034b:	55                   	push   %ebp
  80034c:	89 e5                	mov    %esp,%ebp
  80034e:	53                   	push   %ebx
  80034f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800352:	8b 45 0c             	mov    0xc(%ebp),%eax
  800355:	8b 00                	mov    (%eax),%eax
  800357:	8d 48 01             	lea    0x1(%eax),%ecx
  80035a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80035d:	89 0a                	mov    %ecx,(%edx)
  80035f:	8b 55 08             	mov    0x8(%ebp),%edx
  800362:	88 d1                	mov    %dl,%cl
  800364:	8b 55 0c             	mov    0xc(%ebp),%edx
  800367:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80036b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036e:	8b 00                	mov    (%eax),%eax
  800370:	3d ff 00 00 00       	cmp    $0xff,%eax
  800375:	75 30                	jne    8003a7 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800377:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80037d:	a0 40 30 80 00       	mov    0x803040,%al
  800382:	0f b6 c0             	movzbl %al,%eax
  800385:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800388:	8b 09                	mov    (%ecx),%ecx
  80038a:	89 cb                	mov    %ecx,%ebx
  80038c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80038f:	83 c1 08             	add    $0x8,%ecx
  800392:	52                   	push   %edx
  800393:	50                   	push   %eax
  800394:	53                   	push   %ebx
  800395:	51                   	push   %ecx
  800396:	e8 a0 0f 00 00       	call   80133b <sys_cputs>
  80039b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80039e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003aa:	8b 40 04             	mov    0x4(%eax),%eax
  8003ad:	8d 50 01             	lea    0x1(%eax),%edx
  8003b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b3:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003b6:	90                   	nop
  8003b7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003ba:	c9                   	leave  
  8003bb:	c3                   	ret    

008003bc <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003bc:	55                   	push   %ebp
  8003bd:	89 e5                	mov    %esp,%ebp
  8003bf:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003c5:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003cc:	00 00 00 
	b.cnt = 0;
  8003cf:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003d6:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003d9:	ff 75 0c             	pushl  0xc(%ebp)
  8003dc:	ff 75 08             	pushl  0x8(%ebp)
  8003df:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003e5:	50                   	push   %eax
  8003e6:	68 4b 03 80 00       	push   $0x80034b
  8003eb:	e8 5a 02 00 00       	call   80064a <vprintfmt>
  8003f0:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003f3:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003f9:	a0 40 30 80 00       	mov    0x803040,%al
  8003fe:	0f b6 c0             	movzbl %al,%eax
  800401:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800407:	52                   	push   %edx
  800408:	50                   	push   %eax
  800409:	51                   	push   %ecx
  80040a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800410:	83 c0 08             	add    $0x8,%eax
  800413:	50                   	push   %eax
  800414:	e8 22 0f 00 00       	call   80133b <sys_cputs>
  800419:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80041c:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800423:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800429:	c9                   	leave  
  80042a:	c3                   	ret    

0080042b <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80042b:	55                   	push   %ebp
  80042c:	89 e5                	mov    %esp,%ebp
  80042e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800431:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800438:	8d 45 0c             	lea    0xc(%ebp),%eax
  80043b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80043e:	8b 45 08             	mov    0x8(%ebp),%eax
  800441:	83 ec 08             	sub    $0x8,%esp
  800444:	ff 75 f4             	pushl  -0xc(%ebp)
  800447:	50                   	push   %eax
  800448:	e8 6f ff ff ff       	call   8003bc <vcprintf>
  80044d:	83 c4 10             	add    $0x10,%esp
  800450:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800453:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800456:	c9                   	leave  
  800457:	c3                   	ret    

00800458 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800458:	55                   	push   %ebp
  800459:	89 e5                	mov    %esp,%ebp
  80045b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80045e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800465:	8b 45 08             	mov    0x8(%ebp),%eax
  800468:	c1 e0 08             	shl    $0x8,%eax
  80046b:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  800470:	8d 45 0c             	lea    0xc(%ebp),%eax
  800473:	83 c0 04             	add    $0x4,%eax
  800476:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800479:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047c:	83 ec 08             	sub    $0x8,%esp
  80047f:	ff 75 f4             	pushl  -0xc(%ebp)
  800482:	50                   	push   %eax
  800483:	e8 34 ff ff ff       	call   8003bc <vcprintf>
  800488:	83 c4 10             	add    $0x10,%esp
  80048b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80048e:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800495:	07 00 00 

	return cnt;
  800498:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80049b:	c9                   	leave  
  80049c:	c3                   	ret    

0080049d <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80049d:	55                   	push   %ebp
  80049e:	89 e5                	mov    %esp,%ebp
  8004a0:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004a3:	e8 d7 0e 00 00       	call   80137f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004a8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8004b1:	83 ec 08             	sub    $0x8,%esp
  8004b4:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b7:	50                   	push   %eax
  8004b8:	e8 ff fe ff ff       	call   8003bc <vcprintf>
  8004bd:	83 c4 10             	add    $0x10,%esp
  8004c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004c3:	e8 d1 0e 00 00       	call   801399 <sys_unlock_cons>
	return cnt;
  8004c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004cb:	c9                   	leave  
  8004cc:	c3                   	ret    

008004cd <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004cd:	55                   	push   %ebp
  8004ce:	89 e5                	mov    %esp,%ebp
  8004d0:	53                   	push   %ebx
  8004d1:	83 ec 14             	sub    $0x14,%esp
  8004d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8004d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004da:	8b 45 14             	mov    0x14(%ebp),%eax
  8004dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004e0:	8b 45 18             	mov    0x18(%ebp),%eax
  8004e3:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004eb:	77 55                	ja     800542 <printnum+0x75>
  8004ed:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004f0:	72 05                	jb     8004f7 <printnum+0x2a>
  8004f2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004f5:	77 4b                	ja     800542 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004f7:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004fa:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004fd:	8b 45 18             	mov    0x18(%ebp),%eax
  800500:	ba 00 00 00 00       	mov    $0x0,%edx
  800505:	52                   	push   %edx
  800506:	50                   	push   %eax
  800507:	ff 75 f4             	pushl  -0xc(%ebp)
  80050a:	ff 75 f0             	pushl  -0x10(%ebp)
  80050d:	e8 62 15 00 00       	call   801a74 <__udivdi3>
  800512:	83 c4 10             	add    $0x10,%esp
  800515:	83 ec 04             	sub    $0x4,%esp
  800518:	ff 75 20             	pushl  0x20(%ebp)
  80051b:	53                   	push   %ebx
  80051c:	ff 75 18             	pushl  0x18(%ebp)
  80051f:	52                   	push   %edx
  800520:	50                   	push   %eax
  800521:	ff 75 0c             	pushl  0xc(%ebp)
  800524:	ff 75 08             	pushl  0x8(%ebp)
  800527:	e8 a1 ff ff ff       	call   8004cd <printnum>
  80052c:	83 c4 20             	add    $0x20,%esp
  80052f:	eb 1a                	jmp    80054b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800531:	83 ec 08             	sub    $0x8,%esp
  800534:	ff 75 0c             	pushl  0xc(%ebp)
  800537:	ff 75 20             	pushl  0x20(%ebp)
  80053a:	8b 45 08             	mov    0x8(%ebp),%eax
  80053d:	ff d0                	call   *%eax
  80053f:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800542:	ff 4d 1c             	decl   0x1c(%ebp)
  800545:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800549:	7f e6                	jg     800531 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80054b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80054e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800553:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800556:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800559:	53                   	push   %ebx
  80055a:	51                   	push   %ecx
  80055b:	52                   	push   %edx
  80055c:	50                   	push   %eax
  80055d:	e8 22 16 00 00       	call   801b84 <__umoddi3>
  800562:	83 c4 10             	add    $0x10,%esp
  800565:	05 54 21 80 00       	add    $0x802154,%eax
  80056a:	8a 00                	mov    (%eax),%al
  80056c:	0f be c0             	movsbl %al,%eax
  80056f:	83 ec 08             	sub    $0x8,%esp
  800572:	ff 75 0c             	pushl  0xc(%ebp)
  800575:	50                   	push   %eax
  800576:	8b 45 08             	mov    0x8(%ebp),%eax
  800579:	ff d0                	call   *%eax
  80057b:	83 c4 10             	add    $0x10,%esp
}
  80057e:	90                   	nop
  80057f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800582:	c9                   	leave  
  800583:	c3                   	ret    

00800584 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800584:	55                   	push   %ebp
  800585:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800587:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80058b:	7e 1c                	jle    8005a9 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80058d:	8b 45 08             	mov    0x8(%ebp),%eax
  800590:	8b 00                	mov    (%eax),%eax
  800592:	8d 50 08             	lea    0x8(%eax),%edx
  800595:	8b 45 08             	mov    0x8(%ebp),%eax
  800598:	89 10                	mov    %edx,(%eax)
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	8b 00                	mov    (%eax),%eax
  80059f:	83 e8 08             	sub    $0x8,%eax
  8005a2:	8b 50 04             	mov    0x4(%eax),%edx
  8005a5:	8b 00                	mov    (%eax),%eax
  8005a7:	eb 40                	jmp    8005e9 <getuint+0x65>
	else if (lflag)
  8005a9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005ad:	74 1e                	je     8005cd <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005af:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b2:	8b 00                	mov    (%eax),%eax
  8005b4:	8d 50 04             	lea    0x4(%eax),%edx
  8005b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ba:	89 10                	mov    %edx,(%eax)
  8005bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bf:	8b 00                	mov    (%eax),%eax
  8005c1:	83 e8 04             	sub    $0x4,%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	ba 00 00 00 00       	mov    $0x0,%edx
  8005cb:	eb 1c                	jmp    8005e9 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d0:	8b 00                	mov    (%eax),%eax
  8005d2:	8d 50 04             	lea    0x4(%eax),%edx
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	89 10                	mov    %edx,(%eax)
  8005da:	8b 45 08             	mov    0x8(%ebp),%eax
  8005dd:	8b 00                	mov    (%eax),%eax
  8005df:	83 e8 04             	sub    $0x4,%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005e9:	5d                   	pop    %ebp
  8005ea:	c3                   	ret    

008005eb <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005eb:	55                   	push   %ebp
  8005ec:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005ee:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005f2:	7e 1c                	jle    800610 <getint+0x25>
		return va_arg(*ap, long long);
  8005f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f7:	8b 00                	mov    (%eax),%eax
  8005f9:	8d 50 08             	lea    0x8(%eax),%edx
  8005fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ff:	89 10                	mov    %edx,(%eax)
  800601:	8b 45 08             	mov    0x8(%ebp),%eax
  800604:	8b 00                	mov    (%eax),%eax
  800606:	83 e8 08             	sub    $0x8,%eax
  800609:	8b 50 04             	mov    0x4(%eax),%edx
  80060c:	8b 00                	mov    (%eax),%eax
  80060e:	eb 38                	jmp    800648 <getint+0x5d>
	else if (lflag)
  800610:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800614:	74 1a                	je     800630 <getint+0x45>
		return va_arg(*ap, long);
  800616:	8b 45 08             	mov    0x8(%ebp),%eax
  800619:	8b 00                	mov    (%eax),%eax
  80061b:	8d 50 04             	lea    0x4(%eax),%edx
  80061e:	8b 45 08             	mov    0x8(%ebp),%eax
  800621:	89 10                	mov    %edx,(%eax)
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	8b 00                	mov    (%eax),%eax
  800628:	83 e8 04             	sub    $0x4,%eax
  80062b:	8b 00                	mov    (%eax),%eax
  80062d:	99                   	cltd   
  80062e:	eb 18                	jmp    800648 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800630:	8b 45 08             	mov    0x8(%ebp),%eax
  800633:	8b 00                	mov    (%eax),%eax
  800635:	8d 50 04             	lea    0x4(%eax),%edx
  800638:	8b 45 08             	mov    0x8(%ebp),%eax
  80063b:	89 10                	mov    %edx,(%eax)
  80063d:	8b 45 08             	mov    0x8(%ebp),%eax
  800640:	8b 00                	mov    (%eax),%eax
  800642:	83 e8 04             	sub    $0x4,%eax
  800645:	8b 00                	mov    (%eax),%eax
  800647:	99                   	cltd   
}
  800648:	5d                   	pop    %ebp
  800649:	c3                   	ret    

0080064a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80064a:	55                   	push   %ebp
  80064b:	89 e5                	mov    %esp,%ebp
  80064d:	56                   	push   %esi
  80064e:	53                   	push   %ebx
  80064f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800652:	eb 17                	jmp    80066b <vprintfmt+0x21>
			if (ch == '\0')
  800654:	85 db                	test   %ebx,%ebx
  800656:	0f 84 c1 03 00 00    	je     800a1d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80065c:	83 ec 08             	sub    $0x8,%esp
  80065f:	ff 75 0c             	pushl  0xc(%ebp)
  800662:	53                   	push   %ebx
  800663:	8b 45 08             	mov    0x8(%ebp),%eax
  800666:	ff d0                	call   *%eax
  800668:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80066b:	8b 45 10             	mov    0x10(%ebp),%eax
  80066e:	8d 50 01             	lea    0x1(%eax),%edx
  800671:	89 55 10             	mov    %edx,0x10(%ebp)
  800674:	8a 00                	mov    (%eax),%al
  800676:	0f b6 d8             	movzbl %al,%ebx
  800679:	83 fb 25             	cmp    $0x25,%ebx
  80067c:	75 d6                	jne    800654 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80067e:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800682:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800689:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800690:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800697:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80069e:	8b 45 10             	mov    0x10(%ebp),%eax
  8006a1:	8d 50 01             	lea    0x1(%eax),%edx
  8006a4:	89 55 10             	mov    %edx,0x10(%ebp)
  8006a7:	8a 00                	mov    (%eax),%al
  8006a9:	0f b6 d8             	movzbl %al,%ebx
  8006ac:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006af:	83 f8 5b             	cmp    $0x5b,%eax
  8006b2:	0f 87 3d 03 00 00    	ja     8009f5 <vprintfmt+0x3ab>
  8006b8:	8b 04 85 78 21 80 00 	mov    0x802178(,%eax,4),%eax
  8006bf:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006c1:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006c5:	eb d7                	jmp    80069e <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006c7:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006cb:	eb d1                	jmp    80069e <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006cd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006d4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006d7:	89 d0                	mov    %edx,%eax
  8006d9:	c1 e0 02             	shl    $0x2,%eax
  8006dc:	01 d0                	add    %edx,%eax
  8006de:	01 c0                	add    %eax,%eax
  8006e0:	01 d8                	add    %ebx,%eax
  8006e2:	83 e8 30             	sub    $0x30,%eax
  8006e5:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006eb:	8a 00                	mov    (%eax),%al
  8006ed:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006f0:	83 fb 2f             	cmp    $0x2f,%ebx
  8006f3:	7e 3e                	jle    800733 <vprintfmt+0xe9>
  8006f5:	83 fb 39             	cmp    $0x39,%ebx
  8006f8:	7f 39                	jg     800733 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006fa:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006fd:	eb d5                	jmp    8006d4 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006ff:	8b 45 14             	mov    0x14(%ebp),%eax
  800702:	83 c0 04             	add    $0x4,%eax
  800705:	89 45 14             	mov    %eax,0x14(%ebp)
  800708:	8b 45 14             	mov    0x14(%ebp),%eax
  80070b:	83 e8 04             	sub    $0x4,%eax
  80070e:	8b 00                	mov    (%eax),%eax
  800710:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800713:	eb 1f                	jmp    800734 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800715:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800719:	79 83                	jns    80069e <vprintfmt+0x54>
				width = 0;
  80071b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800722:	e9 77 ff ff ff       	jmp    80069e <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800727:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80072e:	e9 6b ff ff ff       	jmp    80069e <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800733:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800734:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800738:	0f 89 60 ff ff ff    	jns    80069e <vprintfmt+0x54>
				width = precision, precision = -1;
  80073e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800741:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800744:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80074b:	e9 4e ff ff ff       	jmp    80069e <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800750:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800753:	e9 46 ff ff ff       	jmp    80069e <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800758:	8b 45 14             	mov    0x14(%ebp),%eax
  80075b:	83 c0 04             	add    $0x4,%eax
  80075e:	89 45 14             	mov    %eax,0x14(%ebp)
  800761:	8b 45 14             	mov    0x14(%ebp),%eax
  800764:	83 e8 04             	sub    $0x4,%eax
  800767:	8b 00                	mov    (%eax),%eax
  800769:	83 ec 08             	sub    $0x8,%esp
  80076c:	ff 75 0c             	pushl  0xc(%ebp)
  80076f:	50                   	push   %eax
  800770:	8b 45 08             	mov    0x8(%ebp),%eax
  800773:	ff d0                	call   *%eax
  800775:	83 c4 10             	add    $0x10,%esp
			break;
  800778:	e9 9b 02 00 00       	jmp    800a18 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80077d:	8b 45 14             	mov    0x14(%ebp),%eax
  800780:	83 c0 04             	add    $0x4,%eax
  800783:	89 45 14             	mov    %eax,0x14(%ebp)
  800786:	8b 45 14             	mov    0x14(%ebp),%eax
  800789:	83 e8 04             	sub    $0x4,%eax
  80078c:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80078e:	85 db                	test   %ebx,%ebx
  800790:	79 02                	jns    800794 <vprintfmt+0x14a>
				err = -err;
  800792:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800794:	83 fb 64             	cmp    $0x64,%ebx
  800797:	7f 0b                	jg     8007a4 <vprintfmt+0x15a>
  800799:	8b 34 9d c0 1f 80 00 	mov    0x801fc0(,%ebx,4),%esi
  8007a0:	85 f6                	test   %esi,%esi
  8007a2:	75 19                	jne    8007bd <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007a4:	53                   	push   %ebx
  8007a5:	68 65 21 80 00       	push   $0x802165
  8007aa:	ff 75 0c             	pushl  0xc(%ebp)
  8007ad:	ff 75 08             	pushl  0x8(%ebp)
  8007b0:	e8 70 02 00 00       	call   800a25 <printfmt>
  8007b5:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007b8:	e9 5b 02 00 00       	jmp    800a18 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007bd:	56                   	push   %esi
  8007be:	68 6e 21 80 00       	push   $0x80216e
  8007c3:	ff 75 0c             	pushl  0xc(%ebp)
  8007c6:	ff 75 08             	pushl  0x8(%ebp)
  8007c9:	e8 57 02 00 00       	call   800a25 <printfmt>
  8007ce:	83 c4 10             	add    $0x10,%esp
			break;
  8007d1:	e9 42 02 00 00       	jmp    800a18 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d9:	83 c0 04             	add    $0x4,%eax
  8007dc:	89 45 14             	mov    %eax,0x14(%ebp)
  8007df:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e2:	83 e8 04             	sub    $0x4,%eax
  8007e5:	8b 30                	mov    (%eax),%esi
  8007e7:	85 f6                	test   %esi,%esi
  8007e9:	75 05                	jne    8007f0 <vprintfmt+0x1a6>
				p = "(null)";
  8007eb:	be 71 21 80 00       	mov    $0x802171,%esi
			if (width > 0 && padc != '-')
  8007f0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f4:	7e 6d                	jle    800863 <vprintfmt+0x219>
  8007f6:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007fa:	74 67                	je     800863 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007ff:	83 ec 08             	sub    $0x8,%esp
  800802:	50                   	push   %eax
  800803:	56                   	push   %esi
  800804:	e8 1e 03 00 00       	call   800b27 <strnlen>
  800809:	83 c4 10             	add    $0x10,%esp
  80080c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80080f:	eb 16                	jmp    800827 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800811:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800815:	83 ec 08             	sub    $0x8,%esp
  800818:	ff 75 0c             	pushl  0xc(%ebp)
  80081b:	50                   	push   %eax
  80081c:	8b 45 08             	mov    0x8(%ebp),%eax
  80081f:	ff d0                	call   *%eax
  800821:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800824:	ff 4d e4             	decl   -0x1c(%ebp)
  800827:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80082b:	7f e4                	jg     800811 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80082d:	eb 34                	jmp    800863 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80082f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800833:	74 1c                	je     800851 <vprintfmt+0x207>
  800835:	83 fb 1f             	cmp    $0x1f,%ebx
  800838:	7e 05                	jle    80083f <vprintfmt+0x1f5>
  80083a:	83 fb 7e             	cmp    $0x7e,%ebx
  80083d:	7e 12                	jle    800851 <vprintfmt+0x207>
					putch('?', putdat);
  80083f:	83 ec 08             	sub    $0x8,%esp
  800842:	ff 75 0c             	pushl  0xc(%ebp)
  800845:	6a 3f                	push   $0x3f
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	ff d0                	call   *%eax
  80084c:	83 c4 10             	add    $0x10,%esp
  80084f:	eb 0f                	jmp    800860 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800851:	83 ec 08             	sub    $0x8,%esp
  800854:	ff 75 0c             	pushl  0xc(%ebp)
  800857:	53                   	push   %ebx
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	ff d0                	call   *%eax
  80085d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800860:	ff 4d e4             	decl   -0x1c(%ebp)
  800863:	89 f0                	mov    %esi,%eax
  800865:	8d 70 01             	lea    0x1(%eax),%esi
  800868:	8a 00                	mov    (%eax),%al
  80086a:	0f be d8             	movsbl %al,%ebx
  80086d:	85 db                	test   %ebx,%ebx
  80086f:	74 24                	je     800895 <vprintfmt+0x24b>
  800871:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800875:	78 b8                	js     80082f <vprintfmt+0x1e5>
  800877:	ff 4d e0             	decl   -0x20(%ebp)
  80087a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80087e:	79 af                	jns    80082f <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800880:	eb 13                	jmp    800895 <vprintfmt+0x24b>
				putch(' ', putdat);
  800882:	83 ec 08             	sub    $0x8,%esp
  800885:	ff 75 0c             	pushl  0xc(%ebp)
  800888:	6a 20                	push   $0x20
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	ff d0                	call   *%eax
  80088f:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800892:	ff 4d e4             	decl   -0x1c(%ebp)
  800895:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800899:	7f e7                	jg     800882 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80089b:	e9 78 01 00 00       	jmp    800a18 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a6:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a9:	50                   	push   %eax
  8008aa:	e8 3c fd ff ff       	call   8005eb <getint>
  8008af:	83 c4 10             	add    $0x10,%esp
  8008b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008be:	85 d2                	test   %edx,%edx
  8008c0:	79 23                	jns    8008e5 <vprintfmt+0x29b>
				putch('-', putdat);
  8008c2:	83 ec 08             	sub    $0x8,%esp
  8008c5:	ff 75 0c             	pushl  0xc(%ebp)
  8008c8:	6a 2d                	push   $0x2d
  8008ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cd:	ff d0                	call   *%eax
  8008cf:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d8:	f7 d8                	neg    %eax
  8008da:	83 d2 00             	adc    $0x0,%edx
  8008dd:	f7 da                	neg    %edx
  8008df:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008e5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ec:	e9 bc 00 00 00       	jmp    8009ad <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008f1:	83 ec 08             	sub    $0x8,%esp
  8008f4:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f7:	8d 45 14             	lea    0x14(%ebp),%eax
  8008fa:	50                   	push   %eax
  8008fb:	e8 84 fc ff ff       	call   800584 <getuint>
  800900:	83 c4 10             	add    $0x10,%esp
  800903:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800906:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800909:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800910:	e9 98 00 00 00       	jmp    8009ad <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800915:	83 ec 08             	sub    $0x8,%esp
  800918:	ff 75 0c             	pushl  0xc(%ebp)
  80091b:	6a 58                	push   $0x58
  80091d:	8b 45 08             	mov    0x8(%ebp),%eax
  800920:	ff d0                	call   *%eax
  800922:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800925:	83 ec 08             	sub    $0x8,%esp
  800928:	ff 75 0c             	pushl  0xc(%ebp)
  80092b:	6a 58                	push   $0x58
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	ff d0                	call   *%eax
  800932:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800935:	83 ec 08             	sub    $0x8,%esp
  800938:	ff 75 0c             	pushl  0xc(%ebp)
  80093b:	6a 58                	push   $0x58
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	ff d0                	call   *%eax
  800942:	83 c4 10             	add    $0x10,%esp
			break;
  800945:	e9 ce 00 00 00       	jmp    800a18 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80094a:	83 ec 08             	sub    $0x8,%esp
  80094d:	ff 75 0c             	pushl  0xc(%ebp)
  800950:	6a 30                	push   $0x30
  800952:	8b 45 08             	mov    0x8(%ebp),%eax
  800955:	ff d0                	call   *%eax
  800957:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80095a:	83 ec 08             	sub    $0x8,%esp
  80095d:	ff 75 0c             	pushl  0xc(%ebp)
  800960:	6a 78                	push   $0x78
  800962:	8b 45 08             	mov    0x8(%ebp),%eax
  800965:	ff d0                	call   *%eax
  800967:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80096a:	8b 45 14             	mov    0x14(%ebp),%eax
  80096d:	83 c0 04             	add    $0x4,%eax
  800970:	89 45 14             	mov    %eax,0x14(%ebp)
  800973:	8b 45 14             	mov    0x14(%ebp),%eax
  800976:	83 e8 04             	sub    $0x4,%eax
  800979:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80097b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80097e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800985:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80098c:	eb 1f                	jmp    8009ad <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80098e:	83 ec 08             	sub    $0x8,%esp
  800991:	ff 75 e8             	pushl  -0x18(%ebp)
  800994:	8d 45 14             	lea    0x14(%ebp),%eax
  800997:	50                   	push   %eax
  800998:	e8 e7 fb ff ff       	call   800584 <getuint>
  80099d:	83 c4 10             	add    $0x10,%esp
  8009a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009a3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009a6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009ad:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009b4:	83 ec 04             	sub    $0x4,%esp
  8009b7:	52                   	push   %edx
  8009b8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009bb:	50                   	push   %eax
  8009bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8009bf:	ff 75 f0             	pushl  -0x10(%ebp)
  8009c2:	ff 75 0c             	pushl  0xc(%ebp)
  8009c5:	ff 75 08             	pushl  0x8(%ebp)
  8009c8:	e8 00 fb ff ff       	call   8004cd <printnum>
  8009cd:	83 c4 20             	add    $0x20,%esp
			break;
  8009d0:	eb 46                	jmp    800a18 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009d2:	83 ec 08             	sub    $0x8,%esp
  8009d5:	ff 75 0c             	pushl  0xc(%ebp)
  8009d8:	53                   	push   %ebx
  8009d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dc:	ff d0                	call   *%eax
  8009de:	83 c4 10             	add    $0x10,%esp
			break;
  8009e1:	eb 35                	jmp    800a18 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009e3:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009ea:	eb 2c                	jmp    800a18 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009ec:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009f3:	eb 23                	jmp    800a18 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009f5:	83 ec 08             	sub    $0x8,%esp
  8009f8:	ff 75 0c             	pushl  0xc(%ebp)
  8009fb:	6a 25                	push   $0x25
  8009fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800a00:	ff d0                	call   *%eax
  800a02:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a05:	ff 4d 10             	decl   0x10(%ebp)
  800a08:	eb 03                	jmp    800a0d <vprintfmt+0x3c3>
  800a0a:	ff 4d 10             	decl   0x10(%ebp)
  800a0d:	8b 45 10             	mov    0x10(%ebp),%eax
  800a10:	48                   	dec    %eax
  800a11:	8a 00                	mov    (%eax),%al
  800a13:	3c 25                	cmp    $0x25,%al
  800a15:	75 f3                	jne    800a0a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a17:	90                   	nop
		}
	}
  800a18:	e9 35 fc ff ff       	jmp    800652 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a1d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a1e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a21:	5b                   	pop    %ebx
  800a22:	5e                   	pop    %esi
  800a23:	5d                   	pop    %ebp
  800a24:	c3                   	ret    

00800a25 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a25:	55                   	push   %ebp
  800a26:	89 e5                	mov    %esp,%ebp
  800a28:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a2b:	8d 45 10             	lea    0x10(%ebp),%eax
  800a2e:	83 c0 04             	add    $0x4,%eax
  800a31:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a34:	8b 45 10             	mov    0x10(%ebp),%eax
  800a37:	ff 75 f4             	pushl  -0xc(%ebp)
  800a3a:	50                   	push   %eax
  800a3b:	ff 75 0c             	pushl  0xc(%ebp)
  800a3e:	ff 75 08             	pushl  0x8(%ebp)
  800a41:	e8 04 fc ff ff       	call   80064a <vprintfmt>
  800a46:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a49:	90                   	nop
  800a4a:	c9                   	leave  
  800a4b:	c3                   	ret    

00800a4c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a4c:	55                   	push   %ebp
  800a4d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a52:	8b 40 08             	mov    0x8(%eax),%eax
  800a55:	8d 50 01             	lea    0x1(%eax),%edx
  800a58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a61:	8b 10                	mov    (%eax),%edx
  800a63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a66:	8b 40 04             	mov    0x4(%eax),%eax
  800a69:	39 c2                	cmp    %eax,%edx
  800a6b:	73 12                	jae    800a7f <sprintputch+0x33>
		*b->buf++ = ch;
  800a6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a70:	8b 00                	mov    (%eax),%eax
  800a72:	8d 48 01             	lea    0x1(%eax),%ecx
  800a75:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a78:	89 0a                	mov    %ecx,(%edx)
  800a7a:	8b 55 08             	mov    0x8(%ebp),%edx
  800a7d:	88 10                	mov    %dl,(%eax)
}
  800a7f:	90                   	nop
  800a80:	5d                   	pop    %ebp
  800a81:	c3                   	ret    

00800a82 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a82:	55                   	push   %ebp
  800a83:	89 e5                	mov    %esp,%ebp
  800a85:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a88:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a91:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a94:	8b 45 08             	mov    0x8(%ebp),%eax
  800a97:	01 d0                	add    %edx,%eax
  800a99:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a9c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800aa3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aa7:	74 06                	je     800aaf <vsnprintf+0x2d>
  800aa9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aad:	7f 07                	jg     800ab6 <vsnprintf+0x34>
		return -E_INVAL;
  800aaf:	b8 03 00 00 00       	mov    $0x3,%eax
  800ab4:	eb 20                	jmp    800ad6 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ab6:	ff 75 14             	pushl  0x14(%ebp)
  800ab9:	ff 75 10             	pushl  0x10(%ebp)
  800abc:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800abf:	50                   	push   %eax
  800ac0:	68 4c 0a 80 00       	push   $0x800a4c
  800ac5:	e8 80 fb ff ff       	call   80064a <vprintfmt>
  800aca:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800acd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ad0:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ad3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ad6:	c9                   	leave  
  800ad7:	c3                   	ret    

00800ad8 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ad8:	55                   	push   %ebp
  800ad9:	89 e5                	mov    %esp,%ebp
  800adb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ade:	8d 45 10             	lea    0x10(%ebp),%eax
  800ae1:	83 c0 04             	add    $0x4,%eax
  800ae4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ae7:	8b 45 10             	mov    0x10(%ebp),%eax
  800aea:	ff 75 f4             	pushl  -0xc(%ebp)
  800aed:	50                   	push   %eax
  800aee:	ff 75 0c             	pushl  0xc(%ebp)
  800af1:	ff 75 08             	pushl  0x8(%ebp)
  800af4:	e8 89 ff ff ff       	call   800a82 <vsnprintf>
  800af9:	83 c4 10             	add    $0x10,%esp
  800afc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800aff:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b02:	c9                   	leave  
  800b03:	c3                   	ret    

00800b04 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b04:	55                   	push   %ebp
  800b05:	89 e5                	mov    %esp,%ebp
  800b07:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b0a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b11:	eb 06                	jmp    800b19 <strlen+0x15>
		n++;
  800b13:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b16:	ff 45 08             	incl   0x8(%ebp)
  800b19:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1c:	8a 00                	mov    (%eax),%al
  800b1e:	84 c0                	test   %al,%al
  800b20:	75 f1                	jne    800b13 <strlen+0xf>
		n++;
	return n;
  800b22:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b25:	c9                   	leave  
  800b26:	c3                   	ret    

00800b27 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b27:	55                   	push   %ebp
  800b28:	89 e5                	mov    %esp,%ebp
  800b2a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b2d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b34:	eb 09                	jmp    800b3f <strnlen+0x18>
		n++;
  800b36:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b39:	ff 45 08             	incl   0x8(%ebp)
  800b3c:	ff 4d 0c             	decl   0xc(%ebp)
  800b3f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b43:	74 09                	je     800b4e <strnlen+0x27>
  800b45:	8b 45 08             	mov    0x8(%ebp),%eax
  800b48:	8a 00                	mov    (%eax),%al
  800b4a:	84 c0                	test   %al,%al
  800b4c:	75 e8                	jne    800b36 <strnlen+0xf>
		n++;
	return n;
  800b4e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b51:	c9                   	leave  
  800b52:	c3                   	ret    

00800b53 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b53:	55                   	push   %ebp
  800b54:	89 e5                	mov    %esp,%ebp
  800b56:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b59:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b5f:	90                   	nop
  800b60:	8b 45 08             	mov    0x8(%ebp),%eax
  800b63:	8d 50 01             	lea    0x1(%eax),%edx
  800b66:	89 55 08             	mov    %edx,0x8(%ebp)
  800b69:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b72:	8a 12                	mov    (%edx),%dl
  800b74:	88 10                	mov    %dl,(%eax)
  800b76:	8a 00                	mov    (%eax),%al
  800b78:	84 c0                	test   %al,%al
  800b7a:	75 e4                	jne    800b60 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b7f:	c9                   	leave  
  800b80:	c3                   	ret    

00800b81 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b81:	55                   	push   %ebp
  800b82:	89 e5                	mov    %esp,%ebp
  800b84:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b87:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b8d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b94:	eb 1f                	jmp    800bb5 <strncpy+0x34>
		*dst++ = *src;
  800b96:	8b 45 08             	mov    0x8(%ebp),%eax
  800b99:	8d 50 01             	lea    0x1(%eax),%edx
  800b9c:	89 55 08             	mov    %edx,0x8(%ebp)
  800b9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba2:	8a 12                	mov    (%edx),%dl
  800ba4:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ba6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba9:	8a 00                	mov    (%eax),%al
  800bab:	84 c0                	test   %al,%al
  800bad:	74 03                	je     800bb2 <strncpy+0x31>
			src++;
  800baf:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bb2:	ff 45 fc             	incl   -0x4(%ebp)
  800bb5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bb8:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bbb:	72 d9                	jb     800b96 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bbd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bc0:	c9                   	leave  
  800bc1:	c3                   	ret    

00800bc2 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bc2:	55                   	push   %ebp
  800bc3:	89 e5                	mov    %esp,%ebp
  800bc5:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bd2:	74 30                	je     800c04 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bd4:	eb 16                	jmp    800bec <strlcpy+0x2a>
			*dst++ = *src++;
  800bd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd9:	8d 50 01             	lea    0x1(%eax),%edx
  800bdc:	89 55 08             	mov    %edx,0x8(%ebp)
  800bdf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800be5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800be8:	8a 12                	mov    (%edx),%dl
  800bea:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bec:	ff 4d 10             	decl   0x10(%ebp)
  800bef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bf3:	74 09                	je     800bfe <strlcpy+0x3c>
  800bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf8:	8a 00                	mov    (%eax),%al
  800bfa:	84 c0                	test   %al,%al
  800bfc:	75 d8                	jne    800bd6 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800c01:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c04:	8b 55 08             	mov    0x8(%ebp),%edx
  800c07:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c0a:	29 c2                	sub    %eax,%edx
  800c0c:	89 d0                	mov    %edx,%eax
}
  800c0e:	c9                   	leave  
  800c0f:	c3                   	ret    

00800c10 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c10:	55                   	push   %ebp
  800c11:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c13:	eb 06                	jmp    800c1b <strcmp+0xb>
		p++, q++;
  800c15:	ff 45 08             	incl   0x8(%ebp)
  800c18:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1e:	8a 00                	mov    (%eax),%al
  800c20:	84 c0                	test   %al,%al
  800c22:	74 0e                	je     800c32 <strcmp+0x22>
  800c24:	8b 45 08             	mov    0x8(%ebp),%eax
  800c27:	8a 10                	mov    (%eax),%dl
  800c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2c:	8a 00                	mov    (%eax),%al
  800c2e:	38 c2                	cmp    %al,%dl
  800c30:	74 e3                	je     800c15 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c32:	8b 45 08             	mov    0x8(%ebp),%eax
  800c35:	8a 00                	mov    (%eax),%al
  800c37:	0f b6 d0             	movzbl %al,%edx
  800c3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3d:	8a 00                	mov    (%eax),%al
  800c3f:	0f b6 c0             	movzbl %al,%eax
  800c42:	29 c2                	sub    %eax,%edx
  800c44:	89 d0                	mov    %edx,%eax
}
  800c46:	5d                   	pop    %ebp
  800c47:	c3                   	ret    

00800c48 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c48:	55                   	push   %ebp
  800c49:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c4b:	eb 09                	jmp    800c56 <strncmp+0xe>
		n--, p++, q++;
  800c4d:	ff 4d 10             	decl   0x10(%ebp)
  800c50:	ff 45 08             	incl   0x8(%ebp)
  800c53:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c5a:	74 17                	je     800c73 <strncmp+0x2b>
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	8a 00                	mov    (%eax),%al
  800c61:	84 c0                	test   %al,%al
  800c63:	74 0e                	je     800c73 <strncmp+0x2b>
  800c65:	8b 45 08             	mov    0x8(%ebp),%eax
  800c68:	8a 10                	mov    (%eax),%dl
  800c6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6d:	8a 00                	mov    (%eax),%al
  800c6f:	38 c2                	cmp    %al,%dl
  800c71:	74 da                	je     800c4d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c73:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c77:	75 07                	jne    800c80 <strncmp+0x38>
		return 0;
  800c79:	b8 00 00 00 00       	mov    $0x0,%eax
  800c7e:	eb 14                	jmp    800c94 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c80:	8b 45 08             	mov    0x8(%ebp),%eax
  800c83:	8a 00                	mov    (%eax),%al
  800c85:	0f b6 d0             	movzbl %al,%edx
  800c88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8b:	8a 00                	mov    (%eax),%al
  800c8d:	0f b6 c0             	movzbl %al,%eax
  800c90:	29 c2                	sub    %eax,%edx
  800c92:	89 d0                	mov    %edx,%eax
}
  800c94:	5d                   	pop    %ebp
  800c95:	c3                   	ret    

00800c96 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c96:	55                   	push   %ebp
  800c97:	89 e5                	mov    %esp,%ebp
  800c99:	83 ec 04             	sub    $0x4,%esp
  800c9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ca2:	eb 12                	jmp    800cb6 <strchr+0x20>
		if (*s == c)
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	8a 00                	mov    (%eax),%al
  800ca9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cac:	75 05                	jne    800cb3 <strchr+0x1d>
			return (char *) s;
  800cae:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb1:	eb 11                	jmp    800cc4 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cb3:	ff 45 08             	incl   0x8(%ebp)
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	8a 00                	mov    (%eax),%al
  800cbb:	84 c0                	test   %al,%al
  800cbd:	75 e5                	jne    800ca4 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cbf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cc4:	c9                   	leave  
  800cc5:	c3                   	ret    

00800cc6 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cc6:	55                   	push   %ebp
  800cc7:	89 e5                	mov    %esp,%ebp
  800cc9:	83 ec 04             	sub    $0x4,%esp
  800ccc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccf:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cd2:	eb 0d                	jmp    800ce1 <strfind+0x1b>
		if (*s == c)
  800cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd7:	8a 00                	mov    (%eax),%al
  800cd9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cdc:	74 0e                	je     800cec <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cde:	ff 45 08             	incl   0x8(%ebp)
  800ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce4:	8a 00                	mov    (%eax),%al
  800ce6:	84 c0                	test   %al,%al
  800ce8:	75 ea                	jne    800cd4 <strfind+0xe>
  800cea:	eb 01                	jmp    800ced <strfind+0x27>
		if (*s == c)
			break;
  800cec:	90                   	nop
	return (char *) s;
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cf0:	c9                   	leave  
  800cf1:	c3                   	ret    

00800cf2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cf2:	55                   	push   %ebp
  800cf3:	89 e5                	mov    %esp,%ebp
  800cf5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cfe:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d02:	76 63                	jbe    800d67 <memset+0x75>
		uint64 data_block = c;
  800d04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d07:	99                   	cltd   
  800d08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d11:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d14:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d18:	c1 e0 08             	shl    $0x8,%eax
  800d1b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d1e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d24:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d27:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d2b:	c1 e0 10             	shl    $0x10,%eax
  800d2e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d31:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d37:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d3a:	89 c2                	mov    %eax,%edx
  800d3c:	b8 00 00 00 00       	mov    $0x0,%eax
  800d41:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d44:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d47:	eb 18                	jmp    800d61 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d49:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d4c:	8d 41 08             	lea    0x8(%ecx),%eax
  800d4f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d58:	89 01                	mov    %eax,(%ecx)
  800d5a:	89 51 04             	mov    %edx,0x4(%ecx)
  800d5d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d61:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d65:	77 e2                	ja     800d49 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d67:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d6b:	74 23                	je     800d90 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d70:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d73:	eb 0e                	jmp    800d83 <memset+0x91>
			*p8++ = (uint8)c;
  800d75:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d78:	8d 50 01             	lea    0x1(%eax),%edx
  800d7b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d81:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d83:	8b 45 10             	mov    0x10(%ebp),%eax
  800d86:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d89:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8c:	85 c0                	test   %eax,%eax
  800d8e:	75 e5                	jne    800d75 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d90:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d93:	c9                   	leave  
  800d94:	c3                   	ret    

00800d95 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d95:	55                   	push   %ebp
  800d96:	89 e5                	mov    %esp,%ebp
  800d98:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800da1:	8b 45 08             	mov    0x8(%ebp),%eax
  800da4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800da7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dab:	76 24                	jbe    800dd1 <memcpy+0x3c>
		while(n >= 8){
  800dad:	eb 1c                	jmp    800dcb <memcpy+0x36>
			*d64 = *s64;
  800daf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db2:	8b 50 04             	mov    0x4(%eax),%edx
  800db5:	8b 00                	mov    (%eax),%eax
  800db7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800dba:	89 01                	mov    %eax,(%ecx)
  800dbc:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dbf:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dc3:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800dc7:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800dcb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dcf:	77 de                	ja     800daf <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dd1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd5:	74 31                	je     800e08 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dd7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dda:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800ddd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800de0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800de3:	eb 16                	jmp    800dfb <memcpy+0x66>
			*d8++ = *s8++;
  800de5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de8:	8d 50 01             	lea    0x1(%eax),%edx
  800deb:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800df1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800df7:	8a 12                	mov    (%edx),%dl
  800df9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dfb:	8b 45 10             	mov    0x10(%ebp),%eax
  800dfe:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e01:	89 55 10             	mov    %edx,0x10(%ebp)
  800e04:	85 c0                	test   %eax,%eax
  800e06:	75 dd                	jne    800de5 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e08:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e0b:	c9                   	leave  
  800e0c:	c3                   	ret    

00800e0d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e0d:	55                   	push   %ebp
  800e0e:	89 e5                	mov    %esp,%ebp
  800e10:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e16:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e1f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e22:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e25:	73 50                	jae    800e77 <memmove+0x6a>
  800e27:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e2a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e2d:	01 d0                	add    %edx,%eax
  800e2f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e32:	76 43                	jbe    800e77 <memmove+0x6a>
		s += n;
  800e34:	8b 45 10             	mov    0x10(%ebp),%eax
  800e37:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e3a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e3d:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e40:	eb 10                	jmp    800e52 <memmove+0x45>
			*--d = *--s;
  800e42:	ff 4d f8             	decl   -0x8(%ebp)
  800e45:	ff 4d fc             	decl   -0x4(%ebp)
  800e48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4b:	8a 10                	mov    (%eax),%dl
  800e4d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e50:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e52:	8b 45 10             	mov    0x10(%ebp),%eax
  800e55:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e58:	89 55 10             	mov    %edx,0x10(%ebp)
  800e5b:	85 c0                	test   %eax,%eax
  800e5d:	75 e3                	jne    800e42 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e5f:	eb 23                	jmp    800e84 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e61:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e64:	8d 50 01             	lea    0x1(%eax),%edx
  800e67:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e6a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e6d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e70:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e73:	8a 12                	mov    (%edx),%dl
  800e75:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e77:	8b 45 10             	mov    0x10(%ebp),%eax
  800e7a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e7d:	89 55 10             	mov    %edx,0x10(%ebp)
  800e80:	85 c0                	test   %eax,%eax
  800e82:	75 dd                	jne    800e61 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e84:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e87:	c9                   	leave  
  800e88:	c3                   	ret    

00800e89 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e89:	55                   	push   %ebp
  800e8a:	89 e5                	mov    %esp,%ebp
  800e8c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e92:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e98:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e9b:	eb 2a                	jmp    800ec7 <memcmp+0x3e>
		if (*s1 != *s2)
  800e9d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea0:	8a 10                	mov    (%eax),%dl
  800ea2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ea5:	8a 00                	mov    (%eax),%al
  800ea7:	38 c2                	cmp    %al,%dl
  800ea9:	74 16                	je     800ec1 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800eab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eae:	8a 00                	mov    (%eax),%al
  800eb0:	0f b6 d0             	movzbl %al,%edx
  800eb3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb6:	8a 00                	mov    (%eax),%al
  800eb8:	0f b6 c0             	movzbl %al,%eax
  800ebb:	29 c2                	sub    %eax,%edx
  800ebd:	89 d0                	mov    %edx,%eax
  800ebf:	eb 18                	jmp    800ed9 <memcmp+0x50>
		s1++, s2++;
  800ec1:	ff 45 fc             	incl   -0x4(%ebp)
  800ec4:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ec7:	8b 45 10             	mov    0x10(%ebp),%eax
  800eca:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ecd:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed0:	85 c0                	test   %eax,%eax
  800ed2:	75 c9                	jne    800e9d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ed4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed9:	c9                   	leave  
  800eda:	c3                   	ret    

00800edb <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800edb:	55                   	push   %ebp
  800edc:	89 e5                	mov    %esp,%ebp
  800ede:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ee1:	8b 55 08             	mov    0x8(%ebp),%edx
  800ee4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee7:	01 d0                	add    %edx,%eax
  800ee9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800eec:	eb 15                	jmp    800f03 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	8a 00                	mov    (%eax),%al
  800ef3:	0f b6 d0             	movzbl %al,%edx
  800ef6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef9:	0f b6 c0             	movzbl %al,%eax
  800efc:	39 c2                	cmp    %eax,%edx
  800efe:	74 0d                	je     800f0d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f00:	ff 45 08             	incl   0x8(%ebp)
  800f03:	8b 45 08             	mov    0x8(%ebp),%eax
  800f06:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f09:	72 e3                	jb     800eee <memfind+0x13>
  800f0b:	eb 01                	jmp    800f0e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f0d:	90                   	nop
	return (void *) s;
  800f0e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f11:	c9                   	leave  
  800f12:	c3                   	ret    

00800f13 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f13:	55                   	push   %ebp
  800f14:	89 e5                	mov    %esp,%ebp
  800f16:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f19:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f20:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f27:	eb 03                	jmp    800f2c <strtol+0x19>
		s++;
  800f29:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2f:	8a 00                	mov    (%eax),%al
  800f31:	3c 20                	cmp    $0x20,%al
  800f33:	74 f4                	je     800f29 <strtol+0x16>
  800f35:	8b 45 08             	mov    0x8(%ebp),%eax
  800f38:	8a 00                	mov    (%eax),%al
  800f3a:	3c 09                	cmp    $0x9,%al
  800f3c:	74 eb                	je     800f29 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	8a 00                	mov    (%eax),%al
  800f43:	3c 2b                	cmp    $0x2b,%al
  800f45:	75 05                	jne    800f4c <strtol+0x39>
		s++;
  800f47:	ff 45 08             	incl   0x8(%ebp)
  800f4a:	eb 13                	jmp    800f5f <strtol+0x4c>
	else if (*s == '-')
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	8a 00                	mov    (%eax),%al
  800f51:	3c 2d                	cmp    $0x2d,%al
  800f53:	75 0a                	jne    800f5f <strtol+0x4c>
		s++, neg = 1;
  800f55:	ff 45 08             	incl   0x8(%ebp)
  800f58:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f5f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f63:	74 06                	je     800f6b <strtol+0x58>
  800f65:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f69:	75 20                	jne    800f8b <strtol+0x78>
  800f6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6e:	8a 00                	mov    (%eax),%al
  800f70:	3c 30                	cmp    $0x30,%al
  800f72:	75 17                	jne    800f8b <strtol+0x78>
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	40                   	inc    %eax
  800f78:	8a 00                	mov    (%eax),%al
  800f7a:	3c 78                	cmp    $0x78,%al
  800f7c:	75 0d                	jne    800f8b <strtol+0x78>
		s += 2, base = 16;
  800f7e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f82:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f89:	eb 28                	jmp    800fb3 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f8b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8f:	75 15                	jne    800fa6 <strtol+0x93>
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	3c 30                	cmp    $0x30,%al
  800f98:	75 0c                	jne    800fa6 <strtol+0x93>
		s++, base = 8;
  800f9a:	ff 45 08             	incl   0x8(%ebp)
  800f9d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fa4:	eb 0d                	jmp    800fb3 <strtol+0xa0>
	else if (base == 0)
  800fa6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800faa:	75 07                	jne    800fb3 <strtol+0xa0>
		base = 10;
  800fac:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb6:	8a 00                	mov    (%eax),%al
  800fb8:	3c 2f                	cmp    $0x2f,%al
  800fba:	7e 19                	jle    800fd5 <strtol+0xc2>
  800fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbf:	8a 00                	mov    (%eax),%al
  800fc1:	3c 39                	cmp    $0x39,%al
  800fc3:	7f 10                	jg     800fd5 <strtol+0xc2>
			dig = *s - '0';
  800fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc8:	8a 00                	mov    (%eax),%al
  800fca:	0f be c0             	movsbl %al,%eax
  800fcd:	83 e8 30             	sub    $0x30,%eax
  800fd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fd3:	eb 42                	jmp    801017 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd8:	8a 00                	mov    (%eax),%al
  800fda:	3c 60                	cmp    $0x60,%al
  800fdc:	7e 19                	jle    800ff7 <strtol+0xe4>
  800fde:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe1:	8a 00                	mov    (%eax),%al
  800fe3:	3c 7a                	cmp    $0x7a,%al
  800fe5:	7f 10                	jg     800ff7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fea:	8a 00                	mov    (%eax),%al
  800fec:	0f be c0             	movsbl %al,%eax
  800fef:	83 e8 57             	sub    $0x57,%eax
  800ff2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800ff5:	eb 20                	jmp    801017 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	8a 00                	mov    (%eax),%al
  800ffc:	3c 40                	cmp    $0x40,%al
  800ffe:	7e 39                	jle    801039 <strtol+0x126>
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	8a 00                	mov    (%eax),%al
  801005:	3c 5a                	cmp    $0x5a,%al
  801007:	7f 30                	jg     801039 <strtol+0x126>
			dig = *s - 'A' + 10;
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	8a 00                	mov    (%eax),%al
  80100e:	0f be c0             	movsbl %al,%eax
  801011:	83 e8 37             	sub    $0x37,%eax
  801014:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801017:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80101a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80101d:	7d 19                	jge    801038 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80101f:	ff 45 08             	incl   0x8(%ebp)
  801022:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801025:	0f af 45 10          	imul   0x10(%ebp),%eax
  801029:	89 c2                	mov    %eax,%edx
  80102b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80102e:	01 d0                	add    %edx,%eax
  801030:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801033:	e9 7b ff ff ff       	jmp    800fb3 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801038:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801039:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80103d:	74 08                	je     801047 <strtol+0x134>
		*endptr = (char *) s;
  80103f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801042:	8b 55 08             	mov    0x8(%ebp),%edx
  801045:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801047:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80104b:	74 07                	je     801054 <strtol+0x141>
  80104d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801050:	f7 d8                	neg    %eax
  801052:	eb 03                	jmp    801057 <strtol+0x144>
  801054:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801057:	c9                   	leave  
  801058:	c3                   	ret    

00801059 <ltostr>:

void
ltostr(long value, char *str)
{
  801059:	55                   	push   %ebp
  80105a:	89 e5                	mov    %esp,%ebp
  80105c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80105f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801066:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80106d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801071:	79 13                	jns    801086 <ltostr+0x2d>
	{
		neg = 1;
  801073:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80107a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801080:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801083:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801086:	8b 45 08             	mov    0x8(%ebp),%eax
  801089:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80108e:	99                   	cltd   
  80108f:	f7 f9                	idiv   %ecx
  801091:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801094:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801097:	8d 50 01             	lea    0x1(%eax),%edx
  80109a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80109d:	89 c2                	mov    %eax,%edx
  80109f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a2:	01 d0                	add    %edx,%eax
  8010a4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010a7:	83 c2 30             	add    $0x30,%edx
  8010aa:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010ac:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010af:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010b4:	f7 e9                	imul   %ecx
  8010b6:	c1 fa 02             	sar    $0x2,%edx
  8010b9:	89 c8                	mov    %ecx,%eax
  8010bb:	c1 f8 1f             	sar    $0x1f,%eax
  8010be:	29 c2                	sub    %eax,%edx
  8010c0:	89 d0                	mov    %edx,%eax
  8010c2:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010c5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010c9:	75 bb                	jne    801086 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d5:	48                   	dec    %eax
  8010d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010d9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010dd:	74 3d                	je     80111c <ltostr+0xc3>
		start = 1 ;
  8010df:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010e6:	eb 34                	jmp    80111c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010e8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ee:	01 d0                	add    %edx,%eax
  8010f0:	8a 00                	mov    (%eax),%al
  8010f2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010f5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fb:	01 c2                	add    %eax,%edx
  8010fd:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801100:	8b 45 0c             	mov    0xc(%ebp),%eax
  801103:	01 c8                	add    %ecx,%eax
  801105:	8a 00                	mov    (%eax),%al
  801107:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801109:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80110c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110f:	01 c2                	add    %eax,%edx
  801111:	8a 45 eb             	mov    -0x15(%ebp),%al
  801114:	88 02                	mov    %al,(%edx)
		start++ ;
  801116:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801119:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80111c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80111f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801122:	7c c4                	jl     8010e8 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801124:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801127:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112a:	01 d0                	add    %edx,%eax
  80112c:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80112f:	90                   	nop
  801130:	c9                   	leave  
  801131:	c3                   	ret    

00801132 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801132:	55                   	push   %ebp
  801133:	89 e5                	mov    %esp,%ebp
  801135:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801138:	ff 75 08             	pushl  0x8(%ebp)
  80113b:	e8 c4 f9 ff ff       	call   800b04 <strlen>
  801140:	83 c4 04             	add    $0x4,%esp
  801143:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801146:	ff 75 0c             	pushl  0xc(%ebp)
  801149:	e8 b6 f9 ff ff       	call   800b04 <strlen>
  80114e:	83 c4 04             	add    $0x4,%esp
  801151:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801154:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80115b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801162:	eb 17                	jmp    80117b <strcconcat+0x49>
		final[s] = str1[s] ;
  801164:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801167:	8b 45 10             	mov    0x10(%ebp),%eax
  80116a:	01 c2                	add    %eax,%edx
  80116c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80116f:	8b 45 08             	mov    0x8(%ebp),%eax
  801172:	01 c8                	add    %ecx,%eax
  801174:	8a 00                	mov    (%eax),%al
  801176:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801178:	ff 45 fc             	incl   -0x4(%ebp)
  80117b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801181:	7c e1                	jl     801164 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801183:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80118a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801191:	eb 1f                	jmp    8011b2 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801193:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801196:	8d 50 01             	lea    0x1(%eax),%edx
  801199:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80119c:	89 c2                	mov    %eax,%edx
  80119e:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a1:	01 c2                	add    %eax,%edx
  8011a3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a9:	01 c8                	add    %ecx,%eax
  8011ab:	8a 00                	mov    (%eax),%al
  8011ad:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011af:	ff 45 f8             	incl   -0x8(%ebp)
  8011b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011b8:	7c d9                	jl     801193 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c0:	01 d0                	add    %edx,%eax
  8011c2:	c6 00 00             	movb   $0x0,(%eax)
}
  8011c5:	90                   	nop
  8011c6:	c9                   	leave  
  8011c7:	c3                   	ret    

008011c8 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011c8:	55                   	push   %ebp
  8011c9:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ce:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d7:	8b 00                	mov    (%eax),%eax
  8011d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e3:	01 d0                	add    %edx,%eax
  8011e5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011eb:	eb 0c                	jmp    8011f9 <strsplit+0x31>
			*string++ = 0;
  8011ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f0:	8d 50 01             	lea    0x1(%eax),%edx
  8011f3:	89 55 08             	mov    %edx,0x8(%ebp)
  8011f6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	8a 00                	mov    (%eax),%al
  8011fe:	84 c0                	test   %al,%al
  801200:	74 18                	je     80121a <strsplit+0x52>
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	0f be c0             	movsbl %al,%eax
  80120a:	50                   	push   %eax
  80120b:	ff 75 0c             	pushl  0xc(%ebp)
  80120e:	e8 83 fa ff ff       	call   800c96 <strchr>
  801213:	83 c4 08             	add    $0x8,%esp
  801216:	85 c0                	test   %eax,%eax
  801218:	75 d3                	jne    8011ed <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	84 c0                	test   %al,%al
  801221:	74 5a                	je     80127d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801223:	8b 45 14             	mov    0x14(%ebp),%eax
  801226:	8b 00                	mov    (%eax),%eax
  801228:	83 f8 0f             	cmp    $0xf,%eax
  80122b:	75 07                	jne    801234 <strsplit+0x6c>
		{
			return 0;
  80122d:	b8 00 00 00 00       	mov    $0x0,%eax
  801232:	eb 66                	jmp    80129a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801234:	8b 45 14             	mov    0x14(%ebp),%eax
  801237:	8b 00                	mov    (%eax),%eax
  801239:	8d 48 01             	lea    0x1(%eax),%ecx
  80123c:	8b 55 14             	mov    0x14(%ebp),%edx
  80123f:	89 0a                	mov    %ecx,(%edx)
  801241:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801248:	8b 45 10             	mov    0x10(%ebp),%eax
  80124b:	01 c2                	add    %eax,%edx
  80124d:	8b 45 08             	mov    0x8(%ebp),%eax
  801250:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801252:	eb 03                	jmp    801257 <strsplit+0x8f>
			string++;
  801254:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801257:	8b 45 08             	mov    0x8(%ebp),%eax
  80125a:	8a 00                	mov    (%eax),%al
  80125c:	84 c0                	test   %al,%al
  80125e:	74 8b                	je     8011eb <strsplit+0x23>
  801260:	8b 45 08             	mov    0x8(%ebp),%eax
  801263:	8a 00                	mov    (%eax),%al
  801265:	0f be c0             	movsbl %al,%eax
  801268:	50                   	push   %eax
  801269:	ff 75 0c             	pushl  0xc(%ebp)
  80126c:	e8 25 fa ff ff       	call   800c96 <strchr>
  801271:	83 c4 08             	add    $0x8,%esp
  801274:	85 c0                	test   %eax,%eax
  801276:	74 dc                	je     801254 <strsplit+0x8c>
			string++;
	}
  801278:	e9 6e ff ff ff       	jmp    8011eb <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80127d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80127e:	8b 45 14             	mov    0x14(%ebp),%eax
  801281:	8b 00                	mov    (%eax),%eax
  801283:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80128a:	8b 45 10             	mov    0x10(%ebp),%eax
  80128d:	01 d0                	add    %edx,%eax
  80128f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801295:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80129a:	c9                   	leave  
  80129b:	c3                   	ret    

0080129c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80129c:	55                   	push   %ebp
  80129d:	89 e5                	mov    %esp,%ebp
  80129f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012a8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012af:	eb 4a                	jmp    8012fb <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b7:	01 c2                	add    %eax,%edx
  8012b9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bf:	01 c8                	add    %ecx,%eax
  8012c1:	8a 00                	mov    (%eax),%al
  8012c3:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cb:	01 d0                	add    %edx,%eax
  8012cd:	8a 00                	mov    (%eax),%al
  8012cf:	3c 40                	cmp    $0x40,%al
  8012d1:	7e 25                	jle    8012f8 <str2lower+0x5c>
  8012d3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d9:	01 d0                	add    %edx,%eax
  8012db:	8a 00                	mov    (%eax),%al
  8012dd:	3c 5a                	cmp    $0x5a,%al
  8012df:	7f 17                	jg     8012f8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012e1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	01 d0                	add    %edx,%eax
  8012e9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ef:	01 ca                	add    %ecx,%edx
  8012f1:	8a 12                	mov    (%edx),%dl
  8012f3:	83 c2 20             	add    $0x20,%edx
  8012f6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012f8:	ff 45 fc             	incl   -0x4(%ebp)
  8012fb:	ff 75 0c             	pushl  0xc(%ebp)
  8012fe:	e8 01 f8 ff ff       	call   800b04 <strlen>
  801303:	83 c4 04             	add    $0x4,%esp
  801306:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801309:	7f a6                	jg     8012b1 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80130b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80130e:	c9                   	leave  
  80130f:	c3                   	ret    

00801310 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801310:	55                   	push   %ebp
  801311:	89 e5                	mov    %esp,%ebp
  801313:	57                   	push   %edi
  801314:	56                   	push   %esi
  801315:	53                   	push   %ebx
  801316:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801319:	8b 45 08             	mov    0x8(%ebp),%eax
  80131c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80131f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801322:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801325:	8b 7d 18             	mov    0x18(%ebp),%edi
  801328:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80132b:	cd 30                	int    $0x30
  80132d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801330:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801333:	83 c4 10             	add    $0x10,%esp
  801336:	5b                   	pop    %ebx
  801337:	5e                   	pop    %esi
  801338:	5f                   	pop    %edi
  801339:	5d                   	pop    %ebp
  80133a:	c3                   	ret    

0080133b <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80133b:	55                   	push   %ebp
  80133c:	89 e5                	mov    %esp,%ebp
  80133e:	83 ec 04             	sub    $0x4,%esp
  801341:	8b 45 10             	mov    0x10(%ebp),%eax
  801344:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801347:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80134a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	6a 00                	push   $0x0
  801353:	51                   	push   %ecx
  801354:	52                   	push   %edx
  801355:	ff 75 0c             	pushl  0xc(%ebp)
  801358:	50                   	push   %eax
  801359:	6a 00                	push   $0x0
  80135b:	e8 b0 ff ff ff       	call   801310 <syscall>
  801360:	83 c4 18             	add    $0x18,%esp
}
  801363:	90                   	nop
  801364:	c9                   	leave  
  801365:	c3                   	ret    

00801366 <sys_cgetc>:

int
sys_cgetc(void)
{
  801366:	55                   	push   %ebp
  801367:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801369:	6a 00                	push   $0x0
  80136b:	6a 00                	push   $0x0
  80136d:	6a 00                	push   $0x0
  80136f:	6a 00                	push   $0x0
  801371:	6a 00                	push   $0x0
  801373:	6a 02                	push   $0x2
  801375:	e8 96 ff ff ff       	call   801310 <syscall>
  80137a:	83 c4 18             	add    $0x18,%esp
}
  80137d:	c9                   	leave  
  80137e:	c3                   	ret    

0080137f <sys_lock_cons>:

void sys_lock_cons(void)
{
  80137f:	55                   	push   %ebp
  801380:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 00                	push   $0x0
  801388:	6a 00                	push   $0x0
  80138a:	6a 00                	push   $0x0
  80138c:	6a 03                	push   $0x3
  80138e:	e8 7d ff ff ff       	call   801310 <syscall>
  801393:	83 c4 18             	add    $0x18,%esp
}
  801396:	90                   	nop
  801397:	c9                   	leave  
  801398:	c3                   	ret    

00801399 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801399:	55                   	push   %ebp
  80139a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 00                	push   $0x0
  8013a2:	6a 00                	push   $0x0
  8013a4:	6a 00                	push   $0x0
  8013a6:	6a 04                	push   $0x4
  8013a8:	e8 63 ff ff ff       	call   801310 <syscall>
  8013ad:	83 c4 18             	add    $0x18,%esp
}
  8013b0:	90                   	nop
  8013b1:	c9                   	leave  
  8013b2:	c3                   	ret    

008013b3 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013b3:	55                   	push   %ebp
  8013b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 00                	push   $0x0
  8013c0:	6a 00                	push   $0x0
  8013c2:	52                   	push   %edx
  8013c3:	50                   	push   %eax
  8013c4:	6a 08                	push   $0x8
  8013c6:	e8 45 ff ff ff       	call   801310 <syscall>
  8013cb:	83 c4 18             	add    $0x18,%esp
}
  8013ce:	c9                   	leave  
  8013cf:	c3                   	ret    

008013d0 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013d0:	55                   	push   %ebp
  8013d1:	89 e5                	mov    %esp,%ebp
  8013d3:	56                   	push   %esi
  8013d4:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013d5:	8b 75 18             	mov    0x18(%ebp),%esi
  8013d8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013db:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e4:	56                   	push   %esi
  8013e5:	53                   	push   %ebx
  8013e6:	51                   	push   %ecx
  8013e7:	52                   	push   %edx
  8013e8:	50                   	push   %eax
  8013e9:	6a 09                	push   $0x9
  8013eb:	e8 20 ff ff ff       	call   801310 <syscall>
  8013f0:	83 c4 18             	add    $0x18,%esp
}
  8013f3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013f6:	5b                   	pop    %ebx
  8013f7:	5e                   	pop    %esi
  8013f8:	5d                   	pop    %ebp
  8013f9:	c3                   	ret    

008013fa <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013fa:	55                   	push   %ebp
  8013fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013fd:	6a 00                	push   $0x0
  8013ff:	6a 00                	push   $0x0
  801401:	6a 00                	push   $0x0
  801403:	6a 00                	push   $0x0
  801405:	ff 75 08             	pushl  0x8(%ebp)
  801408:	6a 0a                	push   $0xa
  80140a:	e8 01 ff ff ff       	call   801310 <syscall>
  80140f:	83 c4 18             	add    $0x18,%esp
}
  801412:	c9                   	leave  
  801413:	c3                   	ret    

00801414 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801414:	55                   	push   %ebp
  801415:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801417:	6a 00                	push   $0x0
  801419:	6a 00                	push   $0x0
  80141b:	6a 00                	push   $0x0
  80141d:	ff 75 0c             	pushl  0xc(%ebp)
  801420:	ff 75 08             	pushl  0x8(%ebp)
  801423:	6a 0b                	push   $0xb
  801425:	e8 e6 fe ff ff       	call   801310 <syscall>
  80142a:	83 c4 18             	add    $0x18,%esp
}
  80142d:	c9                   	leave  
  80142e:	c3                   	ret    

0080142f <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80142f:	55                   	push   %ebp
  801430:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801432:	6a 00                	push   $0x0
  801434:	6a 00                	push   $0x0
  801436:	6a 00                	push   $0x0
  801438:	6a 00                	push   $0x0
  80143a:	6a 00                	push   $0x0
  80143c:	6a 0c                	push   $0xc
  80143e:	e8 cd fe ff ff       	call   801310 <syscall>
  801443:	83 c4 18             	add    $0x18,%esp
}
  801446:	c9                   	leave  
  801447:	c3                   	ret    

00801448 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801448:	55                   	push   %ebp
  801449:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80144b:	6a 00                	push   $0x0
  80144d:	6a 00                	push   $0x0
  80144f:	6a 00                	push   $0x0
  801451:	6a 00                	push   $0x0
  801453:	6a 00                	push   $0x0
  801455:	6a 0d                	push   $0xd
  801457:	e8 b4 fe ff ff       	call   801310 <syscall>
  80145c:	83 c4 18             	add    $0x18,%esp
}
  80145f:	c9                   	leave  
  801460:	c3                   	ret    

00801461 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801461:	55                   	push   %ebp
  801462:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801464:	6a 00                	push   $0x0
  801466:	6a 00                	push   $0x0
  801468:	6a 00                	push   $0x0
  80146a:	6a 00                	push   $0x0
  80146c:	6a 00                	push   $0x0
  80146e:	6a 0e                	push   $0xe
  801470:	e8 9b fe ff ff       	call   801310 <syscall>
  801475:	83 c4 18             	add    $0x18,%esp
}
  801478:	c9                   	leave  
  801479:	c3                   	ret    

0080147a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80147a:	55                   	push   %ebp
  80147b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 00                	push   $0x0
  801483:	6a 00                	push   $0x0
  801485:	6a 00                	push   $0x0
  801487:	6a 0f                	push   $0xf
  801489:	e8 82 fe ff ff       	call   801310 <syscall>
  80148e:	83 c4 18             	add    $0x18,%esp
}
  801491:	c9                   	leave  
  801492:	c3                   	ret    

00801493 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801493:	55                   	push   %ebp
  801494:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801496:	6a 00                	push   $0x0
  801498:	6a 00                	push   $0x0
  80149a:	6a 00                	push   $0x0
  80149c:	6a 00                	push   $0x0
  80149e:	ff 75 08             	pushl  0x8(%ebp)
  8014a1:	6a 10                	push   $0x10
  8014a3:	e8 68 fe ff ff       	call   801310 <syscall>
  8014a8:	83 c4 18             	add    $0x18,%esp
}
  8014ab:	c9                   	leave  
  8014ac:	c3                   	ret    

008014ad <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014ad:	55                   	push   %ebp
  8014ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014b0:	6a 00                	push   $0x0
  8014b2:	6a 00                	push   $0x0
  8014b4:	6a 00                	push   $0x0
  8014b6:	6a 00                	push   $0x0
  8014b8:	6a 00                	push   $0x0
  8014ba:	6a 11                	push   $0x11
  8014bc:	e8 4f fe ff ff       	call   801310 <syscall>
  8014c1:	83 c4 18             	add    $0x18,%esp
}
  8014c4:	90                   	nop
  8014c5:	c9                   	leave  
  8014c6:	c3                   	ret    

008014c7 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014c7:	55                   	push   %ebp
  8014c8:	89 e5                	mov    %esp,%ebp
  8014ca:	83 ec 04             	sub    $0x4,%esp
  8014cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014d3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014d7:	6a 00                	push   $0x0
  8014d9:	6a 00                	push   $0x0
  8014db:	6a 00                	push   $0x0
  8014dd:	6a 00                	push   $0x0
  8014df:	50                   	push   %eax
  8014e0:	6a 01                	push   $0x1
  8014e2:	e8 29 fe ff ff       	call   801310 <syscall>
  8014e7:	83 c4 18             	add    $0x18,%esp
}
  8014ea:	90                   	nop
  8014eb:	c9                   	leave  
  8014ec:	c3                   	ret    

008014ed <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014ed:	55                   	push   %ebp
  8014ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014f0:	6a 00                	push   $0x0
  8014f2:	6a 00                	push   $0x0
  8014f4:	6a 00                	push   $0x0
  8014f6:	6a 00                	push   $0x0
  8014f8:	6a 00                	push   $0x0
  8014fa:	6a 14                	push   $0x14
  8014fc:	e8 0f fe ff ff       	call   801310 <syscall>
  801501:	83 c4 18             	add    $0x18,%esp
}
  801504:	90                   	nop
  801505:	c9                   	leave  
  801506:	c3                   	ret    

00801507 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801507:	55                   	push   %ebp
  801508:	89 e5                	mov    %esp,%ebp
  80150a:	83 ec 04             	sub    $0x4,%esp
  80150d:	8b 45 10             	mov    0x10(%ebp),%eax
  801510:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801513:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801516:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80151a:	8b 45 08             	mov    0x8(%ebp),%eax
  80151d:	6a 00                	push   $0x0
  80151f:	51                   	push   %ecx
  801520:	52                   	push   %edx
  801521:	ff 75 0c             	pushl  0xc(%ebp)
  801524:	50                   	push   %eax
  801525:	6a 15                	push   $0x15
  801527:	e8 e4 fd ff ff       	call   801310 <syscall>
  80152c:	83 c4 18             	add    $0x18,%esp
}
  80152f:	c9                   	leave  
  801530:	c3                   	ret    

00801531 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801531:	55                   	push   %ebp
  801532:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801534:	8b 55 10             	mov    0x10(%ebp),%edx
  801537:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153a:	6a 00                	push   $0x0
  80153c:	6a 00                	push   $0x0
  80153e:	52                   	push   %edx
  80153f:	50                   	push   %eax
  801540:	ff 75 08             	pushl  0x8(%ebp)
  801543:	6a 16                	push   $0x16
  801545:	e8 c6 fd ff ff       	call   801310 <syscall>
  80154a:	83 c4 18             	add    $0x18,%esp
}
  80154d:	c9                   	leave  
  80154e:	c3                   	ret    

0080154f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80154f:	55                   	push   %ebp
  801550:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801552:	8b 55 0c             	mov    0xc(%ebp),%edx
  801555:	8b 45 08             	mov    0x8(%ebp),%eax
  801558:	6a 00                	push   $0x0
  80155a:	6a 00                	push   $0x0
  80155c:	6a 00                	push   $0x0
  80155e:	52                   	push   %edx
  80155f:	50                   	push   %eax
  801560:	6a 17                	push   $0x17
  801562:	e8 a9 fd ff ff       	call   801310 <syscall>
  801567:	83 c4 18             	add    $0x18,%esp
}
  80156a:	c9                   	leave  
  80156b:	c3                   	ret    

0080156c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80156c:	55                   	push   %ebp
  80156d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80156f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801572:	8b 45 08             	mov    0x8(%ebp),%eax
  801575:	6a 00                	push   $0x0
  801577:	6a 00                	push   $0x0
  801579:	6a 00                	push   $0x0
  80157b:	52                   	push   %edx
  80157c:	50                   	push   %eax
  80157d:	6a 18                	push   $0x18
  80157f:	e8 8c fd ff ff       	call   801310 <syscall>
  801584:	83 c4 18             	add    $0x18,%esp
}
  801587:	c9                   	leave  
  801588:	c3                   	ret    

00801589 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801589:	55                   	push   %ebp
  80158a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80158c:	8b 45 08             	mov    0x8(%ebp),%eax
  80158f:	6a 00                	push   $0x0
  801591:	ff 75 14             	pushl  0x14(%ebp)
  801594:	ff 75 10             	pushl  0x10(%ebp)
  801597:	ff 75 0c             	pushl  0xc(%ebp)
  80159a:	50                   	push   %eax
  80159b:	6a 19                	push   $0x19
  80159d:	e8 6e fd ff ff       	call   801310 <syscall>
  8015a2:	83 c4 18             	add    $0x18,%esp
}
  8015a5:	c9                   	leave  
  8015a6:	c3                   	ret    

008015a7 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015a7:	55                   	push   %ebp
  8015a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	50                   	push   %eax
  8015b6:	6a 1a                	push   $0x1a
  8015b8:	e8 53 fd ff ff       	call   801310 <syscall>
  8015bd:	83 c4 18             	add    $0x18,%esp
}
  8015c0:	90                   	nop
  8015c1:	c9                   	leave  
  8015c2:	c3                   	ret    

008015c3 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015c3:	55                   	push   %ebp
  8015c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	50                   	push   %eax
  8015d2:	6a 1b                	push   $0x1b
  8015d4:	e8 37 fd ff ff       	call   801310 <syscall>
  8015d9:	83 c4 18             	add    $0x18,%esp
}
  8015dc:	c9                   	leave  
  8015dd:	c3                   	ret    

008015de <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015de:	55                   	push   %ebp
  8015df:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 05                	push   $0x5
  8015ed:	e8 1e fd ff ff       	call   801310 <syscall>
  8015f2:	83 c4 18             	add    $0x18,%esp
}
  8015f5:	c9                   	leave  
  8015f6:	c3                   	ret    

008015f7 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015f7:	55                   	push   %ebp
  8015f8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 00                	push   $0x0
  801602:	6a 00                	push   $0x0
  801604:	6a 06                	push   $0x6
  801606:	e8 05 fd ff ff       	call   801310 <syscall>
  80160b:	83 c4 18             	add    $0x18,%esp
}
  80160e:	c9                   	leave  
  80160f:	c3                   	ret    

00801610 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 00                	push   $0x0
  80161b:	6a 00                	push   $0x0
  80161d:	6a 07                	push   $0x7
  80161f:	e8 ec fc ff ff       	call   801310 <syscall>
  801624:	83 c4 18             	add    $0x18,%esp
}
  801627:	c9                   	leave  
  801628:	c3                   	ret    

00801629 <sys_exit_env>:


void sys_exit_env(void)
{
  801629:	55                   	push   %ebp
  80162a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 00                	push   $0x0
  801636:	6a 1c                	push   $0x1c
  801638:	e8 d3 fc ff ff       	call   801310 <syscall>
  80163d:	83 c4 18             	add    $0x18,%esp
}
  801640:	90                   	nop
  801641:	c9                   	leave  
  801642:	c3                   	ret    

00801643 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	ff 75 10             	pushl  0x10(%ebp)
  80164d:	ff 75 0c             	pushl  0xc(%ebp)
  801650:	ff 75 08             	pushl  0x8(%ebp)
  801653:	6a 13                	push   $0x13
  801655:	e8 b6 fc ff ff       	call   801310 <syscall>
  80165a:	83 c4 18             	add    $0x18,%esp
	return ;
  80165d:	90                   	nop
}
  80165e:	c9                   	leave  
  80165f:	c3                   	ret    

00801660 <sys_rcr2>:
uint32 sys_rcr2()
{
  801660:	55                   	push   %ebp
  801661:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 1e                	push   $0x1e
  80166f:	e8 9c fc ff ff       	call   801310 <syscall>
  801674:	83 c4 18             	add    $0x18,%esp
}
  801677:	c9                   	leave  
  801678:	c3                   	ret    

00801679 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801679:	55                   	push   %ebp
  80167a:	89 e5                	mov    %esp,%ebp
  80167c:	83 ec 04             	sub    $0x4,%esp
  80167f:	8b 45 08             	mov    0x8(%ebp),%eax
  801682:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801685:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	50                   	push   %eax
  801692:	6a 1f                	push   $0x1f
  801694:	e8 77 fc ff ff       	call   801310 <syscall>
  801699:	83 c4 18             	add    $0x18,%esp
	return ;
  80169c:	90                   	nop
}
  80169d:	c9                   	leave  
  80169e:	c3                   	ret    

0080169f <rsttst>:
void rsttst()
{
  80169f:	55                   	push   %ebp
  8016a0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 21                	push   $0x21
  8016ae:	e8 5d fc ff ff       	call   801310 <syscall>
  8016b3:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b6:	90                   	nop
}
  8016b7:	c9                   	leave  
  8016b8:	c3                   	ret    

008016b9 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016b9:	55                   	push   %ebp
  8016ba:	89 e5                	mov    %esp,%ebp
  8016bc:	83 ec 04             	sub    $0x4,%esp
  8016bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8016c2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016c5:	8b 55 18             	mov    0x18(%ebp),%edx
  8016c8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016cc:	52                   	push   %edx
  8016cd:	50                   	push   %eax
  8016ce:	ff 75 10             	pushl  0x10(%ebp)
  8016d1:	ff 75 0c             	pushl  0xc(%ebp)
  8016d4:	ff 75 08             	pushl  0x8(%ebp)
  8016d7:	6a 20                	push   $0x20
  8016d9:	e8 32 fc ff ff       	call   801310 <syscall>
  8016de:	83 c4 18             	add    $0x18,%esp
	return ;
  8016e1:	90                   	nop
}
  8016e2:	c9                   	leave  
  8016e3:	c3                   	ret    

008016e4 <chktst>:
void chktst(uint32 n)
{
  8016e4:	55                   	push   %ebp
  8016e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	ff 75 08             	pushl  0x8(%ebp)
  8016f2:	6a 22                	push   $0x22
  8016f4:	e8 17 fc ff ff       	call   801310 <syscall>
  8016f9:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fc:	90                   	nop
}
  8016fd:	c9                   	leave  
  8016fe:	c3                   	ret    

008016ff <inctst>:

void inctst()
{
  8016ff:	55                   	push   %ebp
  801700:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 23                	push   $0x23
  80170e:	e8 fd fb ff ff       	call   801310 <syscall>
  801713:	83 c4 18             	add    $0x18,%esp
	return ;
  801716:	90                   	nop
}
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <gettst>:
uint32 gettst()
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 24                	push   $0x24
  801728:	e8 e3 fb ff ff       	call   801310 <syscall>
  80172d:	83 c4 18             	add    $0x18,%esp
}
  801730:	c9                   	leave  
  801731:	c3                   	ret    

00801732 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801732:	55                   	push   %ebp
  801733:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 00                	push   $0x0
  80173d:	6a 00                	push   $0x0
  80173f:	6a 25                	push   $0x25
  801741:	e8 ca fb ff ff       	call   801310 <syscall>
  801746:	83 c4 18             	add    $0x18,%esp
  801749:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80174e:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801753:	c9                   	leave  
  801754:	c3                   	ret    

00801755 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801755:	55                   	push   %ebp
  801756:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801758:	8b 45 08             	mov    0x8(%ebp),%eax
  80175b:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	6a 00                	push   $0x0
  801768:	ff 75 08             	pushl  0x8(%ebp)
  80176b:	6a 26                	push   $0x26
  80176d:	e8 9e fb ff ff       	call   801310 <syscall>
  801772:	83 c4 18             	add    $0x18,%esp
	return ;
  801775:	90                   	nop
}
  801776:	c9                   	leave  
  801777:	c3                   	ret    

00801778 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801778:	55                   	push   %ebp
  801779:	89 e5                	mov    %esp,%ebp
  80177b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80177c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80177f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801782:	8b 55 0c             	mov    0xc(%ebp),%edx
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	6a 00                	push   $0x0
  80178a:	53                   	push   %ebx
  80178b:	51                   	push   %ecx
  80178c:	52                   	push   %edx
  80178d:	50                   	push   %eax
  80178e:	6a 27                	push   $0x27
  801790:	e8 7b fb ff ff       	call   801310 <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8017a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	52                   	push   %edx
  8017ad:	50                   	push   %eax
  8017ae:	6a 28                	push   $0x28
  8017b0:	e8 5b fb ff ff       	call   801310 <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017bd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c6:	6a 00                	push   $0x0
  8017c8:	51                   	push   %ecx
  8017c9:	ff 75 10             	pushl  0x10(%ebp)
  8017cc:	52                   	push   %edx
  8017cd:	50                   	push   %eax
  8017ce:	6a 29                	push   $0x29
  8017d0:	e8 3b fb ff ff       	call   801310 <syscall>
  8017d5:	83 c4 18             	add    $0x18,%esp
}
  8017d8:	c9                   	leave  
  8017d9:	c3                   	ret    

008017da <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017da:	55                   	push   %ebp
  8017db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	ff 75 10             	pushl  0x10(%ebp)
  8017e4:	ff 75 0c             	pushl  0xc(%ebp)
  8017e7:	ff 75 08             	pushl  0x8(%ebp)
  8017ea:	6a 12                	push   $0x12
  8017ec:	e8 1f fb ff ff       	call   801310 <syscall>
  8017f1:	83 c4 18             	add    $0x18,%esp
	return ;
  8017f4:	90                   	nop
}
  8017f5:	c9                   	leave  
  8017f6:	c3                   	ret    

008017f7 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017f7:	55                   	push   %ebp
  8017f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	52                   	push   %edx
  801807:	50                   	push   %eax
  801808:	6a 2a                	push   $0x2a
  80180a:	e8 01 fb ff ff       	call   801310 <syscall>
  80180f:	83 c4 18             	add    $0x18,%esp
	return;
  801812:	90                   	nop
}
  801813:	c9                   	leave  
  801814:	c3                   	ret    

00801815 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801815:	55                   	push   %ebp
  801816:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 2b                	push   $0x2b
  801824:	e8 e7 fa ff ff       	call   801310 <syscall>
  801829:	83 c4 18             	add    $0x18,%esp
}
  80182c:	c9                   	leave  
  80182d:	c3                   	ret    

0080182e <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80182e:	55                   	push   %ebp
  80182f:	89 e5                	mov    %esp,%ebp
  801831:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801834:	83 ec 04             	sub    $0x4,%esp
  801837:	68 e8 22 80 00       	push   $0x8022e8
  80183c:	68 0a 01 00 00       	push   $0x10a
  801841:	68 f8 22 80 00       	push   $0x8022f8
  801846:	e8 38 00 00 00       	call   801883 <_panic>

0080184b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80184b:	55                   	push   %ebp
  80184c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	ff 75 0c             	pushl  0xc(%ebp)
  801857:	ff 75 08             	pushl  0x8(%ebp)
  80185a:	6a 33                	push   $0x33
  80185c:	e8 af fa ff ff       	call   801310 <syscall>
  801861:	83 c4 18             	add    $0x18,%esp
	return;
  801864:	90                   	nop
}
  801865:	c9                   	leave  
  801866:	c3                   	ret    

00801867 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801867:	55                   	push   %ebp
  801868:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	ff 75 0c             	pushl  0xc(%ebp)
  801873:	ff 75 08             	pushl  0x8(%ebp)
  801876:	6a 34                	push   $0x34
  801878:	e8 93 fa ff ff       	call   801310 <syscall>
  80187d:	83 c4 18             	add    $0x18,%esp
	return ;
  801880:	90                   	nop
}
  801881:	c9                   	leave  
  801882:	c3                   	ret    

00801883 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801883:	55                   	push   %ebp
  801884:	89 e5                	mov    %esp,%ebp
  801886:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801889:	8d 45 10             	lea    0x10(%ebp),%eax
  80188c:	83 c0 04             	add    $0x4,%eax
  80188f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801892:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801897:	85 c0                	test   %eax,%eax
  801899:	74 16                	je     8018b1 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80189b:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018a0:	83 ec 08             	sub    $0x8,%esp
  8018a3:	50                   	push   %eax
  8018a4:	68 08 23 80 00       	push   $0x802308
  8018a9:	e8 7d eb ff ff       	call   80042b <cprintf>
  8018ae:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018b1:	a1 04 30 80 00       	mov    0x803004,%eax
  8018b6:	83 ec 0c             	sub    $0xc,%esp
  8018b9:	ff 75 0c             	pushl  0xc(%ebp)
  8018bc:	ff 75 08             	pushl  0x8(%ebp)
  8018bf:	50                   	push   %eax
  8018c0:	68 10 23 80 00       	push   $0x802310
  8018c5:	6a 74                	push   $0x74
  8018c7:	e8 8c eb ff ff       	call   800458 <cprintf_colored>
  8018cc:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d2:	83 ec 08             	sub    $0x8,%esp
  8018d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	e8 de ea ff ff       	call   8003bc <vcprintf>
  8018de:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018e1:	83 ec 08             	sub    $0x8,%esp
  8018e4:	6a 00                	push   $0x0
  8018e6:	68 38 23 80 00       	push   $0x802338
  8018eb:	e8 cc ea ff ff       	call   8003bc <vcprintf>
  8018f0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018f3:	e8 45 ea ff ff       	call   80033d <exit>

	// should not return here
	while (1) ;
  8018f8:	eb fe                	jmp    8018f8 <_panic+0x75>

008018fa <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018fa:	55                   	push   %ebp
  8018fb:	89 e5                	mov    %esp,%ebp
  8018fd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801900:	a1 20 30 80 00       	mov    0x803020,%eax
  801905:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80190b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80190e:	39 c2                	cmp    %eax,%edx
  801910:	74 14                	je     801926 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801912:	83 ec 04             	sub    $0x4,%esp
  801915:	68 3c 23 80 00       	push   $0x80233c
  80191a:	6a 26                	push   $0x26
  80191c:	68 88 23 80 00       	push   $0x802388
  801921:	e8 5d ff ff ff       	call   801883 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801926:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80192d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801934:	e9 c5 00 00 00       	jmp    8019fe <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801939:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801943:	8b 45 08             	mov    0x8(%ebp),%eax
  801946:	01 d0                	add    %edx,%eax
  801948:	8b 00                	mov    (%eax),%eax
  80194a:	85 c0                	test   %eax,%eax
  80194c:	75 08                	jne    801956 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80194e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801951:	e9 a5 00 00 00       	jmp    8019fb <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801956:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80195d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801964:	eb 69                	jmp    8019cf <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801966:	a1 20 30 80 00       	mov    0x803020,%eax
  80196b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801971:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801974:	89 d0                	mov    %edx,%eax
  801976:	01 c0                	add    %eax,%eax
  801978:	01 d0                	add    %edx,%eax
  80197a:	c1 e0 03             	shl    $0x3,%eax
  80197d:	01 c8                	add    %ecx,%eax
  80197f:	8a 40 04             	mov    0x4(%eax),%al
  801982:	84 c0                	test   %al,%al
  801984:	75 46                	jne    8019cc <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801986:	a1 20 30 80 00       	mov    0x803020,%eax
  80198b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801991:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801994:	89 d0                	mov    %edx,%eax
  801996:	01 c0                	add    %eax,%eax
  801998:	01 d0                	add    %edx,%eax
  80199a:	c1 e0 03             	shl    $0x3,%eax
  80199d:	01 c8                	add    %ecx,%eax
  80199f:	8b 00                	mov    (%eax),%eax
  8019a1:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019a4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019a7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019ac:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019b1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bb:	01 c8                	add    %ecx,%eax
  8019bd:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019bf:	39 c2                	cmp    %eax,%edx
  8019c1:	75 09                	jne    8019cc <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019c3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019ca:	eb 15                	jmp    8019e1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019cc:	ff 45 e8             	incl   -0x18(%ebp)
  8019cf:	a1 20 30 80 00       	mov    0x803020,%eax
  8019d4:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019dd:	39 c2                	cmp    %eax,%edx
  8019df:	77 85                	ja     801966 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019e1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019e5:	75 14                	jne    8019fb <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019e7:	83 ec 04             	sub    $0x4,%esp
  8019ea:	68 94 23 80 00       	push   $0x802394
  8019ef:	6a 3a                	push   $0x3a
  8019f1:	68 88 23 80 00       	push   $0x802388
  8019f6:	e8 88 fe ff ff       	call   801883 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019fb:	ff 45 f0             	incl   -0x10(%ebp)
  8019fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a01:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a04:	0f 8c 2f ff ff ff    	jl     801939 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a0a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a11:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a18:	eb 26                	jmp    801a40 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a1a:	a1 20 30 80 00       	mov    0x803020,%eax
  801a1f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a25:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a28:	89 d0                	mov    %edx,%eax
  801a2a:	01 c0                	add    %eax,%eax
  801a2c:	01 d0                	add    %edx,%eax
  801a2e:	c1 e0 03             	shl    $0x3,%eax
  801a31:	01 c8                	add    %ecx,%eax
  801a33:	8a 40 04             	mov    0x4(%eax),%al
  801a36:	3c 01                	cmp    $0x1,%al
  801a38:	75 03                	jne    801a3d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a3a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a3d:	ff 45 e0             	incl   -0x20(%ebp)
  801a40:	a1 20 30 80 00       	mov    0x803020,%eax
  801a45:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a4b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a4e:	39 c2                	cmp    %eax,%edx
  801a50:	77 c8                	ja     801a1a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a55:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a58:	74 14                	je     801a6e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a5a:	83 ec 04             	sub    $0x4,%esp
  801a5d:	68 e8 23 80 00       	push   $0x8023e8
  801a62:	6a 44                	push   $0x44
  801a64:	68 88 23 80 00       	push   $0x802388
  801a69:	e8 15 fe ff ff       	call   801883 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a6e:	90                   	nop
  801a6f:	c9                   	leave  
  801a70:	c3                   	ret    
  801a71:	66 90                	xchg   %ax,%ax
  801a73:	90                   	nop

00801a74 <__udivdi3>:
  801a74:	55                   	push   %ebp
  801a75:	57                   	push   %edi
  801a76:	56                   	push   %esi
  801a77:	53                   	push   %ebx
  801a78:	83 ec 1c             	sub    $0x1c,%esp
  801a7b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a7f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a83:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a87:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a8b:	89 ca                	mov    %ecx,%edx
  801a8d:	89 f8                	mov    %edi,%eax
  801a8f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a93:	85 f6                	test   %esi,%esi
  801a95:	75 2d                	jne    801ac4 <__udivdi3+0x50>
  801a97:	39 cf                	cmp    %ecx,%edi
  801a99:	77 65                	ja     801b00 <__udivdi3+0x8c>
  801a9b:	89 fd                	mov    %edi,%ebp
  801a9d:	85 ff                	test   %edi,%edi
  801a9f:	75 0b                	jne    801aac <__udivdi3+0x38>
  801aa1:	b8 01 00 00 00       	mov    $0x1,%eax
  801aa6:	31 d2                	xor    %edx,%edx
  801aa8:	f7 f7                	div    %edi
  801aaa:	89 c5                	mov    %eax,%ebp
  801aac:	31 d2                	xor    %edx,%edx
  801aae:	89 c8                	mov    %ecx,%eax
  801ab0:	f7 f5                	div    %ebp
  801ab2:	89 c1                	mov    %eax,%ecx
  801ab4:	89 d8                	mov    %ebx,%eax
  801ab6:	f7 f5                	div    %ebp
  801ab8:	89 cf                	mov    %ecx,%edi
  801aba:	89 fa                	mov    %edi,%edx
  801abc:	83 c4 1c             	add    $0x1c,%esp
  801abf:	5b                   	pop    %ebx
  801ac0:	5e                   	pop    %esi
  801ac1:	5f                   	pop    %edi
  801ac2:	5d                   	pop    %ebp
  801ac3:	c3                   	ret    
  801ac4:	39 ce                	cmp    %ecx,%esi
  801ac6:	77 28                	ja     801af0 <__udivdi3+0x7c>
  801ac8:	0f bd fe             	bsr    %esi,%edi
  801acb:	83 f7 1f             	xor    $0x1f,%edi
  801ace:	75 40                	jne    801b10 <__udivdi3+0x9c>
  801ad0:	39 ce                	cmp    %ecx,%esi
  801ad2:	72 0a                	jb     801ade <__udivdi3+0x6a>
  801ad4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ad8:	0f 87 9e 00 00 00    	ja     801b7c <__udivdi3+0x108>
  801ade:	b8 01 00 00 00       	mov    $0x1,%eax
  801ae3:	89 fa                	mov    %edi,%edx
  801ae5:	83 c4 1c             	add    $0x1c,%esp
  801ae8:	5b                   	pop    %ebx
  801ae9:	5e                   	pop    %esi
  801aea:	5f                   	pop    %edi
  801aeb:	5d                   	pop    %ebp
  801aec:	c3                   	ret    
  801aed:	8d 76 00             	lea    0x0(%esi),%esi
  801af0:	31 ff                	xor    %edi,%edi
  801af2:	31 c0                	xor    %eax,%eax
  801af4:	89 fa                	mov    %edi,%edx
  801af6:	83 c4 1c             	add    $0x1c,%esp
  801af9:	5b                   	pop    %ebx
  801afa:	5e                   	pop    %esi
  801afb:	5f                   	pop    %edi
  801afc:	5d                   	pop    %ebp
  801afd:	c3                   	ret    
  801afe:	66 90                	xchg   %ax,%ax
  801b00:	89 d8                	mov    %ebx,%eax
  801b02:	f7 f7                	div    %edi
  801b04:	31 ff                	xor    %edi,%edi
  801b06:	89 fa                	mov    %edi,%edx
  801b08:	83 c4 1c             	add    $0x1c,%esp
  801b0b:	5b                   	pop    %ebx
  801b0c:	5e                   	pop    %esi
  801b0d:	5f                   	pop    %edi
  801b0e:	5d                   	pop    %ebp
  801b0f:	c3                   	ret    
  801b10:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b15:	89 eb                	mov    %ebp,%ebx
  801b17:	29 fb                	sub    %edi,%ebx
  801b19:	89 f9                	mov    %edi,%ecx
  801b1b:	d3 e6                	shl    %cl,%esi
  801b1d:	89 c5                	mov    %eax,%ebp
  801b1f:	88 d9                	mov    %bl,%cl
  801b21:	d3 ed                	shr    %cl,%ebp
  801b23:	89 e9                	mov    %ebp,%ecx
  801b25:	09 f1                	or     %esi,%ecx
  801b27:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b2b:	89 f9                	mov    %edi,%ecx
  801b2d:	d3 e0                	shl    %cl,%eax
  801b2f:	89 c5                	mov    %eax,%ebp
  801b31:	89 d6                	mov    %edx,%esi
  801b33:	88 d9                	mov    %bl,%cl
  801b35:	d3 ee                	shr    %cl,%esi
  801b37:	89 f9                	mov    %edi,%ecx
  801b39:	d3 e2                	shl    %cl,%edx
  801b3b:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b3f:	88 d9                	mov    %bl,%cl
  801b41:	d3 e8                	shr    %cl,%eax
  801b43:	09 c2                	or     %eax,%edx
  801b45:	89 d0                	mov    %edx,%eax
  801b47:	89 f2                	mov    %esi,%edx
  801b49:	f7 74 24 0c          	divl   0xc(%esp)
  801b4d:	89 d6                	mov    %edx,%esi
  801b4f:	89 c3                	mov    %eax,%ebx
  801b51:	f7 e5                	mul    %ebp
  801b53:	39 d6                	cmp    %edx,%esi
  801b55:	72 19                	jb     801b70 <__udivdi3+0xfc>
  801b57:	74 0b                	je     801b64 <__udivdi3+0xf0>
  801b59:	89 d8                	mov    %ebx,%eax
  801b5b:	31 ff                	xor    %edi,%edi
  801b5d:	e9 58 ff ff ff       	jmp    801aba <__udivdi3+0x46>
  801b62:	66 90                	xchg   %ax,%ax
  801b64:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b68:	89 f9                	mov    %edi,%ecx
  801b6a:	d3 e2                	shl    %cl,%edx
  801b6c:	39 c2                	cmp    %eax,%edx
  801b6e:	73 e9                	jae    801b59 <__udivdi3+0xe5>
  801b70:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b73:	31 ff                	xor    %edi,%edi
  801b75:	e9 40 ff ff ff       	jmp    801aba <__udivdi3+0x46>
  801b7a:	66 90                	xchg   %ax,%ax
  801b7c:	31 c0                	xor    %eax,%eax
  801b7e:	e9 37 ff ff ff       	jmp    801aba <__udivdi3+0x46>
  801b83:	90                   	nop

00801b84 <__umoddi3>:
  801b84:	55                   	push   %ebp
  801b85:	57                   	push   %edi
  801b86:	56                   	push   %esi
  801b87:	53                   	push   %ebx
  801b88:	83 ec 1c             	sub    $0x1c,%esp
  801b8b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b8f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b93:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b97:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b9b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b9f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801ba3:	89 f3                	mov    %esi,%ebx
  801ba5:	89 fa                	mov    %edi,%edx
  801ba7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bab:	89 34 24             	mov    %esi,(%esp)
  801bae:	85 c0                	test   %eax,%eax
  801bb0:	75 1a                	jne    801bcc <__umoddi3+0x48>
  801bb2:	39 f7                	cmp    %esi,%edi
  801bb4:	0f 86 a2 00 00 00    	jbe    801c5c <__umoddi3+0xd8>
  801bba:	89 c8                	mov    %ecx,%eax
  801bbc:	89 f2                	mov    %esi,%edx
  801bbe:	f7 f7                	div    %edi
  801bc0:	89 d0                	mov    %edx,%eax
  801bc2:	31 d2                	xor    %edx,%edx
  801bc4:	83 c4 1c             	add    $0x1c,%esp
  801bc7:	5b                   	pop    %ebx
  801bc8:	5e                   	pop    %esi
  801bc9:	5f                   	pop    %edi
  801bca:	5d                   	pop    %ebp
  801bcb:	c3                   	ret    
  801bcc:	39 f0                	cmp    %esi,%eax
  801bce:	0f 87 ac 00 00 00    	ja     801c80 <__umoddi3+0xfc>
  801bd4:	0f bd e8             	bsr    %eax,%ebp
  801bd7:	83 f5 1f             	xor    $0x1f,%ebp
  801bda:	0f 84 ac 00 00 00    	je     801c8c <__umoddi3+0x108>
  801be0:	bf 20 00 00 00       	mov    $0x20,%edi
  801be5:	29 ef                	sub    %ebp,%edi
  801be7:	89 fe                	mov    %edi,%esi
  801be9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bed:	89 e9                	mov    %ebp,%ecx
  801bef:	d3 e0                	shl    %cl,%eax
  801bf1:	89 d7                	mov    %edx,%edi
  801bf3:	89 f1                	mov    %esi,%ecx
  801bf5:	d3 ef                	shr    %cl,%edi
  801bf7:	09 c7                	or     %eax,%edi
  801bf9:	89 e9                	mov    %ebp,%ecx
  801bfb:	d3 e2                	shl    %cl,%edx
  801bfd:	89 14 24             	mov    %edx,(%esp)
  801c00:	89 d8                	mov    %ebx,%eax
  801c02:	d3 e0                	shl    %cl,%eax
  801c04:	89 c2                	mov    %eax,%edx
  801c06:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c0a:	d3 e0                	shl    %cl,%eax
  801c0c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c10:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c14:	89 f1                	mov    %esi,%ecx
  801c16:	d3 e8                	shr    %cl,%eax
  801c18:	09 d0                	or     %edx,%eax
  801c1a:	d3 eb                	shr    %cl,%ebx
  801c1c:	89 da                	mov    %ebx,%edx
  801c1e:	f7 f7                	div    %edi
  801c20:	89 d3                	mov    %edx,%ebx
  801c22:	f7 24 24             	mull   (%esp)
  801c25:	89 c6                	mov    %eax,%esi
  801c27:	89 d1                	mov    %edx,%ecx
  801c29:	39 d3                	cmp    %edx,%ebx
  801c2b:	0f 82 87 00 00 00    	jb     801cb8 <__umoddi3+0x134>
  801c31:	0f 84 91 00 00 00    	je     801cc8 <__umoddi3+0x144>
  801c37:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c3b:	29 f2                	sub    %esi,%edx
  801c3d:	19 cb                	sbb    %ecx,%ebx
  801c3f:	89 d8                	mov    %ebx,%eax
  801c41:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c45:	d3 e0                	shl    %cl,%eax
  801c47:	89 e9                	mov    %ebp,%ecx
  801c49:	d3 ea                	shr    %cl,%edx
  801c4b:	09 d0                	or     %edx,%eax
  801c4d:	89 e9                	mov    %ebp,%ecx
  801c4f:	d3 eb                	shr    %cl,%ebx
  801c51:	89 da                	mov    %ebx,%edx
  801c53:	83 c4 1c             	add    $0x1c,%esp
  801c56:	5b                   	pop    %ebx
  801c57:	5e                   	pop    %esi
  801c58:	5f                   	pop    %edi
  801c59:	5d                   	pop    %ebp
  801c5a:	c3                   	ret    
  801c5b:	90                   	nop
  801c5c:	89 fd                	mov    %edi,%ebp
  801c5e:	85 ff                	test   %edi,%edi
  801c60:	75 0b                	jne    801c6d <__umoddi3+0xe9>
  801c62:	b8 01 00 00 00       	mov    $0x1,%eax
  801c67:	31 d2                	xor    %edx,%edx
  801c69:	f7 f7                	div    %edi
  801c6b:	89 c5                	mov    %eax,%ebp
  801c6d:	89 f0                	mov    %esi,%eax
  801c6f:	31 d2                	xor    %edx,%edx
  801c71:	f7 f5                	div    %ebp
  801c73:	89 c8                	mov    %ecx,%eax
  801c75:	f7 f5                	div    %ebp
  801c77:	89 d0                	mov    %edx,%eax
  801c79:	e9 44 ff ff ff       	jmp    801bc2 <__umoddi3+0x3e>
  801c7e:	66 90                	xchg   %ax,%ax
  801c80:	89 c8                	mov    %ecx,%eax
  801c82:	89 f2                	mov    %esi,%edx
  801c84:	83 c4 1c             	add    $0x1c,%esp
  801c87:	5b                   	pop    %ebx
  801c88:	5e                   	pop    %esi
  801c89:	5f                   	pop    %edi
  801c8a:	5d                   	pop    %ebp
  801c8b:	c3                   	ret    
  801c8c:	3b 04 24             	cmp    (%esp),%eax
  801c8f:	72 06                	jb     801c97 <__umoddi3+0x113>
  801c91:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c95:	77 0f                	ja     801ca6 <__umoddi3+0x122>
  801c97:	89 f2                	mov    %esi,%edx
  801c99:	29 f9                	sub    %edi,%ecx
  801c9b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c9f:	89 14 24             	mov    %edx,(%esp)
  801ca2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ca6:	8b 44 24 04          	mov    0x4(%esp),%eax
  801caa:	8b 14 24             	mov    (%esp),%edx
  801cad:	83 c4 1c             	add    $0x1c,%esp
  801cb0:	5b                   	pop    %ebx
  801cb1:	5e                   	pop    %esi
  801cb2:	5f                   	pop    %edi
  801cb3:	5d                   	pop    %ebp
  801cb4:	c3                   	ret    
  801cb5:	8d 76 00             	lea    0x0(%esi),%esi
  801cb8:	2b 04 24             	sub    (%esp),%eax
  801cbb:	19 fa                	sbb    %edi,%edx
  801cbd:	89 d1                	mov    %edx,%ecx
  801cbf:	89 c6                	mov    %eax,%esi
  801cc1:	e9 71 ff ff ff       	jmp    801c37 <__umoddi3+0xb3>
  801cc6:	66 90                	xchg   %ax,%ax
  801cc8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ccc:	72 ea                	jb     801cb8 <__umoddi3+0x134>
  801cce:	89 d9                	mov    %ebx,%ecx
  801cd0:	e9 62 ff ff ff       	jmp    801c37 <__umoddi3+0xb3>
