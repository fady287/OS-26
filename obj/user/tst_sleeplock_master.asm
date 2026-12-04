
obj/user/tst_sleeplock_master:     file format elf32-i386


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
  800031:	e8 6c 02 00 00       	call   8002a2 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#define __AUTOGRADE__ 1
extern volatile bool printStats ;

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec fc 00 00 00    	sub    $0xfc,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	cprintf_colored(TEXT_yellow,"==============================================\n");
  80004e:	83 ec 08             	sub    $0x8,%esp
  800051:	68 80 1f 80 00       	push   $0x801f80
  800056:	6a 0e                	push   $0xe
  800058:	e8 bd 07 00 00       	call   80081a <cprintf_colored>
  80005d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 b0 1f 80 00       	push   $0x801fb0
  800068:	6a 0e                	push   $0xe
  80006a:	e8 ab 07 00 00       	call   80081a <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"==============================================\n");
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 80 1f 80 00       	push   $0x801f80
  80007a:	6a 0e                	push   $0xe
  80007c:	e8 99 07 00 00       	call   80081a <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp

	int envID = sys_getenvid();
  800084:	e8 17 19 00 00       	call   8019a0 <sys_getenvid>
  800089:	89 45 dc             	mov    %eax,-0x24(%ebp)
	char slavesCnt[10];
#if __AUTOGRADE__
	int numOfSlaves = 7 ;
  80008c:	c7 45 c8 07 00 00 00 	movl   $0x7,-0x38(%ebp)
	cprintf("Enter the number of Slave Programs: %d\n", numOfSlaves);
  800093:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	50                   	push   %eax
  80009a:	68 0c 20 80 00       	push   $0x80200c
  80009f:	e8 49 07 00 00       	call   8007ed <cprintf>
  8000a4:	83 c4 10             	add    $0x10,%esp
#else
	readline("Enter the number of Slave Programs: ", slavesCnt);
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif
	//Save number of slaved to be checked later
	char cmd1[64] = "__NumOfSlaves@Set";
  8000a7:	8d 45 88             	lea    -0x78(%ebp),%eax
  8000aa:	bb a8 21 80 00       	mov    $0x8021a8,%ebx
  8000af:	ba 12 00 00 00       	mov    $0x12,%edx
  8000b4:	89 c7                	mov    %eax,%edi
  8000b6:	89 de                	mov    %ebx,%esi
  8000b8:	89 d1                	mov    %edx,%ecx
  8000ba:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000bc:	8d 55 9a             	lea    -0x66(%ebp),%edx
  8000bf:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  8000c4:	b0 00                	mov    $0x0,%al
  8000c6:	89 d7                	mov    %edx,%edi
  8000c8:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, (uint32)(&numOfSlaves));
  8000ca:	8d 45 c8             	lea    -0x38(%ebp),%eax
  8000cd:	83 ec 08             	sub    $0x8,%esp
  8000d0:	50                   	push   %eax
  8000d1:	8d 45 88             	lea    -0x78(%ebp),%eax
  8000d4:	50                   	push   %eax
  8000d5:	e8 df 1a 00 00       	call   801bb9 <sys_utilities>
  8000da:	83 c4 10             	add    $0x10,%esp

	rsttst();
  8000dd:	e8 7f 19 00 00       	call   801a61 <rsttst>

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  8000e2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8000e9:	eb 68                	jmp    800153 <_main+0x11b>
	{
		id = sys_create_env("tstSleepLockSlave", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8000eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8000f0:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  8000f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000fb:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800101:	a1 20 30 80 00       	mov    0x803020,%eax
  800106:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80010c:	51                   	push   %ecx
  80010d:	52                   	push   %edx
  80010e:	50                   	push   %eax
  80010f:	68 34 20 80 00       	push   $0x802034
  800114:	e8 32 18 00 00       	call   80194b <sys_create_env>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  80011f:	83 7d d8 ee          	cmpl   $0xffffffee,-0x28(%ebp)
  800123:	75 1d                	jne    800142 <_main+0x10a>
		{
			cprintf_colored(TEXT_TESTERR_CLR,"\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  800125:	83 ec 04             	sub    $0x4,%esp
  800128:	ff 75 e4             	pushl  -0x1c(%ebp)
  80012b:	68 48 20 80 00       	push   $0x802048
  800130:	6a 0c                	push   $0xc
  800132:	e8 e3 06 00 00       	call   80081a <cprintf_colored>
  800137:	83 c4 10             	add    $0x10,%esp
			numOfSlaves = i;
  80013a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80013d:	89 45 c8             	mov    %eax,-0x38(%ebp)
			break;
  800140:	eb 19                	jmp    80015b <_main+0x123>
		}
		sys_run_env(id);
  800142:	83 ec 0c             	sub    $0xc,%esp
  800145:	ff 75 d8             	pushl  -0x28(%ebp)
  800148:	e8 1c 18 00 00       	call   801969 <sys_run_env>
  80014d:	83 c4 10             	add    $0x10,%esp

	rsttst();

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  800150:	ff 45 e4             	incl   -0x1c(%ebp)
  800153:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800156:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  800159:	7c 90                	jl     8000eb <_main+0xb3>
		}
		sys_run_env(id);
	}

	//Wait until all slaves, except the one inside C.S., are blocked
	int numOfBlockedProcesses = 0;
  80015b:	c7 45 84 00 00 00 00 	movl   $0x0,-0x7c(%ebp)
	char cmd2[64] = "__GetLockQueueSize__";
  800162:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800168:	bb e8 21 80 00       	mov    $0x8021e8,%ebx
  80016d:	ba 15 00 00 00       	mov    $0x15,%edx
  800172:	89 c7                	mov    %eax,%edi
  800174:	89 de                	mov    %ebx,%esi
  800176:	89 d1                	mov    %edx,%ecx
  800178:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80017a:	8d 95 59 ff ff ff    	lea    -0xa7(%ebp),%edx
  800180:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800185:	b0 00                	mov    $0x0,%al
  800187:	89 d7                	mov    %edx,%edi
  800189:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
  80018b:	8d 45 84             	lea    -0x7c(%ebp),%eax
  80018e:	83 ec 08             	sub    $0x8,%esp
  800191:	50                   	push   %eax
  800192:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800198:	50                   	push   %eax
  800199:	e8 1b 1a 00 00       	call   801bb9 <sys_utilities>
  80019e:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  8001a1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (numOfBlockedProcesses != numOfSlaves-1)
  8001a8:	eb 77                	jmp    800221 <_main+0x1e9>
	{
		env_sleep(5000);
  8001aa:	83 ec 0c             	sub    $0xc,%esp
  8001ad:	68 88 13 00 00       	push   $0x1388
  8001b2:	e8 8e 1a 00 00       	call   801c45 <env_sleep>
  8001b7:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  8001ba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001bd:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  8001c0:	75 1d                	jne    8001df <_main+0x1a7>
		{
			panic("%~test sleeplock failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves-1, numOfBlockedProcesses);
  8001c2:	8b 45 84             	mov    -0x7c(%ebp),%eax
  8001c5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8001c8:	4a                   	dec    %edx
  8001c9:	83 ec 0c             	sub    $0xc,%esp
  8001cc:	50                   	push   %eax
  8001cd:	52                   	push   %edx
  8001ce:	68 a0 20 80 00       	push   $0x8020a0
  8001d3:	6a 37                	push   $0x37
  8001d5:	68 fa 20 80 00       	push   $0x8020fa
  8001da:	e8 40 03 00 00       	call   80051f <_panic>
		}
		char cmd3[64] = "__GetLockQueueSize__";
  8001df:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001e5:	bb e8 21 80 00       	mov    $0x8021e8,%ebx
  8001ea:	ba 15 00 00 00       	mov    $0x15,%edx
  8001ef:	89 c7                	mov    %eax,%edi
  8001f1:	89 de                	mov    %ebx,%esi
  8001f3:	89 d1                	mov    %edx,%ecx
  8001f5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001f7:	8d 95 19 ff ff ff    	lea    -0xe7(%ebp),%edx
  8001fd:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800202:	b0 00                	mov    $0x0,%al
  800204:	89 d7                	mov    %edx,%edi
  800206:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
  800208:	8d 45 84             	lea    -0x7c(%ebp),%eax
  80020b:	83 ec 08             	sub    $0x8,%esp
  80020e:	50                   	push   %eax
  80020f:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  800215:	50                   	push   %eax
  800216:	e8 9e 19 00 00       	call   801bb9 <sys_utilities>
  80021b:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  80021e:	ff 45 e0             	incl   -0x20(%ebp)
	//Wait until all slaves, except the one inside C.S., are blocked
	int numOfBlockedProcesses = 0;
	char cmd2[64] = "__GetLockQueueSize__";
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
	int cnt = 0;
	while (numOfBlockedProcesses != numOfSlaves-1)
  800221:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800224:	8d 50 ff             	lea    -0x1(%eax),%edx
  800227:	8b 45 84             	mov    -0x7c(%ebp),%eax
  80022a:	39 c2                	cmp    %eax,%edx
  80022c:	0f 85 78 ff ff ff    	jne    8001aa <_main+0x172>
		cnt++ ;
	}
	//cprintf("\numOfBlockedProcesses = %d\n", numOfBlockedProcesses);

	//signal the slave inside the critical section to leave it
	inctst();
  800232:	e8 8a 18 00 00       	call   801ac1 <inctst>

	//Wait until all slave finished
	cnt = 0;
  800237:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (gettst() != numOfSlaves +1/*since master already increment it by 1*/)
  80023e:	eb 3a                	jmp    80027a <_main+0x242>
	{
		env_sleep(15000);
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 98 3a 00 00       	push   $0x3a98
  800248:	e8 f8 19 00 00       	call   801c45 <env_sleep>
  80024d:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  800250:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800253:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  800256:	75 1f                	jne    800277 <_main+0x23f>
		{
			panic("%~test sleeplock failed! not all processes finished. Expected %d, Actual %d", numOfSlaves +1, gettst());
  800258:	e8 7e 18 00 00       	call   801adb <gettst>
  80025d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  800260:	42                   	inc    %edx
  800261:	83 ec 0c             	sub    $0xc,%esp
  800264:	50                   	push   %eax
  800265:	52                   	push   %edx
  800266:	68 18 21 80 00       	push   $0x802118
  80026b:	6a 49                	push   $0x49
  80026d:	68 fa 20 80 00       	push   $0x8020fa
  800272:	e8 a8 02 00 00       	call   80051f <_panic>
		}
		cnt++ ;
  800277:	ff 45 e0             	incl   -0x20(%ebp)
	//signal the slave inside the critical section to leave it
	inctst();

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves +1/*since master already increment it by 1*/)
  80027a:	e8 5c 18 00 00       	call   801adb <gettst>
  80027f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  800282:	42                   	inc    %edx
  800283:	39 d0                	cmp    %edx,%eax
  800285:	75 b9                	jne    800240 <_main+0x208>
			panic("%~test sleeplock failed! not all processes finished. Expected %d, Actual %d", numOfSlaves +1, gettst());
		}
		cnt++ ;
	}

	cprintf_colored(TEXT_light_green, "%~\n\nCongratulations!! Test of Sleep Lock completed successfully!!\n\n");
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	68 64 21 80 00       	push   $0x802164
  80028f:	6a 0a                	push   $0xa
  800291:	e8 84 05 00 00       	call   80081a <cprintf_colored>
  800296:	83 c4 10             	add    $0x10,%esp
}
  800299:	90                   	nop
  80029a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80029d:	5b                   	pop    %ebx
  80029e:	5e                   	pop    %esi
  80029f:	5f                   	pop    %edi
  8002a0:	5d                   	pop    %ebp
  8002a1:	c3                   	ret    

008002a2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002a2:	55                   	push   %ebp
  8002a3:	89 e5                	mov    %esp,%ebp
  8002a5:	57                   	push   %edi
  8002a6:	56                   	push   %esi
  8002a7:	53                   	push   %ebx
  8002a8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002ae:	e8 06 17 00 00       	call   8019b9 <sys_getenvindex>
  8002b3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002b9:	89 d0                	mov    %edx,%eax
  8002bb:	c1 e0 03             	shl    $0x3,%eax
  8002be:	01 d0                	add    %edx,%eax
  8002c0:	c1 e0 05             	shl    $0x5,%eax
  8002c3:	01 d0                	add    %edx,%eax
  8002c5:	c1 e0 04             	shl    $0x4,%eax
  8002c8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002cd:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d7:	8a 40 18             	mov    0x18(%eax),%al
  8002da:	84 c0                	test   %al,%al
  8002dc:	74 0d                	je     8002eb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002de:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e3:	83 c0 18             	add    $0x18,%eax
  8002e6:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002eb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002ef:	7e 0a                	jle    8002fb <libmain+0x59>
		binaryname = argv[0];
  8002f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f4:	8b 00                	mov    (%eax),%eax
  8002f6:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002fb:	83 ec 08             	sub    $0x8,%esp
  8002fe:	ff 75 0c             	pushl  0xc(%ebp)
  800301:	ff 75 08             	pushl  0x8(%ebp)
  800304:	e8 2f fd ff ff       	call   800038 <_main>
  800309:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030c:	a1 00 30 80 00       	mov    0x803000,%eax
  800311:	85 c0                	test   %eax,%eax
  800313:	0f 84 d4 01 00 00    	je     8004ed <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800319:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80031f:	bb a3 23 80 00       	mov    $0x8023a3,%ebx
  800324:	ba 0e 00 00 00       	mov    $0xe,%edx
  800329:	89 c7                	mov    %eax,%edi
  80032b:	89 de                	mov    %ebx,%esi
  80032d:	89 d1                	mov    %edx,%ecx
  80032f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800331:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800337:	b9 56 00 00 00       	mov    $0x56,%ecx
  80033c:	b0 00                	mov    $0x0,%al
  80033e:	89 d7                	mov    %edx,%edi
  800340:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800342:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800349:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80034c:	83 ec 08             	sub    $0x8,%esp
  80034f:	50                   	push   %eax
  800350:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800356:	50                   	push   %eax
  800357:	e8 5d 18 00 00       	call   801bb9 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 dd 13 00 00       	call   801741 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 40 22 80 00       	push   $0x802240
  80036c:	e8 7c 04 00 00       	call   8007ed <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 57 18 00 00       	call   801bd7 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb 07 24 80 00       	mov    $0x802407,%ebx
  80038e:	ba 11 00 00 00       	mov    $0x11,%edx
  800393:	89 c7                	mov    %eax,%edi
  800395:	89 de                	mov    %ebx,%esi
  800397:	89 d1                	mov    %edx,%ecx
  800399:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80039b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80039e:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003a3:	b0 00                	mov    $0x0,%al
  8003a5:	89 d7                	mov    %edx,%edi
  8003a7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003a9:	83 ec 08             	sub    $0x8,%esp
  8003ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8003af:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b5:	50                   	push   %eax
  8003b6:	e8 fe 17 00 00       	call   801bb9 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 68 22 80 00       	push   $0x802268
  8003c9:	e8 1f 04 00 00       	call   8007ed <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d8:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  8003de:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e3:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 8c 22 80 00       	push   $0x80228c
  8003f3:	e8 f5 03 00 00       	call   8007ed <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 30 80 00       	mov    0x803020,%eax
  800400:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  800406:	a1 20 30 80 00       	mov    0x803020,%eax
  80040b:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800411:	a1 20 30 80 00       	mov    0x803020,%eax
  800416:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 b8 22 80 00       	push   $0x8022b8
  800424:	e8 c4 03 00 00       	call   8007ed <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 30 80 00       	mov    0x803020,%eax
  800431:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 15 23 80 00       	push   $0x802315
  800440:	e8 a8 03 00 00       	call   8007ed <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 2e 23 80 00       	push   $0x80232e
  800450:	e8 98 03 00 00       	call   8007ed <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80045f:	eb 29                	jmp    80048a <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800461:	a1 20 30 80 00       	mov    0x803020,%eax
  800466:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800469:	81 c2 74 04 00 00    	add    $0x474,%edx
  80046f:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800473:	83 ec 04             	sub    $0x4,%esp
  800476:	50                   	push   %eax
  800477:	ff 75 e4             	pushl  -0x1c(%ebp)
  80047a:	68 4a 23 80 00       	push   $0x80234a
  80047f:	e8 69 03 00 00       	call   8007ed <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800487:	ff 45 e4             	incl   -0x1c(%ebp)
  80048a:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80048e:	7e d1                	jle    800461 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 59 23 80 00       	push   $0x802359
  800498:	e8 50 03 00 00       	call   8007ed <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a5:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 60 23 80 00       	push   $0x802360
  8004b4:	e8 34 03 00 00       	call   8007ed <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bc:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c1:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	50                   	push   %eax
  8004cb:	68 80 23 80 00       	push   $0x802380
  8004d0:	e8 18 03 00 00       	call   8007ed <cprintf>
  8004d5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d8:	83 ec 0c             	sub    $0xc,%esp
  8004db:	68 40 22 80 00       	push   $0x802240
  8004e0:	e8 08 03 00 00       	call   8007ed <cprintf>
  8004e5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e8:	e8 6e 12 00 00       	call   80175b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ed:	e8 1f 00 00 00       	call   800511 <exit>
}
  8004f2:	90                   	nop
  8004f3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f6:	5b                   	pop    %ebx
  8004f7:	5e                   	pop    %esi
  8004f8:	5f                   	pop    %edi
  8004f9:	5d                   	pop    %ebp
  8004fa:	c3                   	ret    

008004fb <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	6a 00                	push   $0x0
  800506:	e8 7a 14 00 00       	call   801985 <sys_destroy_env>
  80050b:	83 c4 10             	add    $0x10,%esp
}
  80050e:	90                   	nop
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <exit>:

void
exit(void)
{
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800517:	e8 cf 14 00 00       	call   8019eb <sys_exit_env>
}
  80051c:	90                   	nop
  80051d:	c9                   	leave  
  80051e:	c3                   	ret    

0080051f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800525:	8d 45 10             	lea    0x10(%ebp),%eax
  800528:	83 c0 04             	add    $0x4,%eax
  80052b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80052e:	a1 28 31 80 00       	mov    0x803128,%eax
  800533:	85 c0                	test   %eax,%eax
  800535:	74 16                	je     80054d <_panic+0x2e>
		cprintf("%s: ", argv0);
  800537:	a1 28 31 80 00       	mov    0x803128,%eax
  80053c:	83 ec 08             	sub    $0x8,%esp
  80053f:	50                   	push   %eax
  800540:	68 6c 24 80 00       	push   $0x80246c
  800545:	e8 a3 02 00 00       	call   8007ed <cprintf>
  80054a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80054d:	a1 04 30 80 00       	mov    0x803004,%eax
  800552:	83 ec 0c             	sub    $0xc,%esp
  800555:	ff 75 0c             	pushl  0xc(%ebp)
  800558:	ff 75 08             	pushl  0x8(%ebp)
  80055b:	50                   	push   %eax
  80055c:	68 74 24 80 00       	push   $0x802474
  800561:	6a 74                	push   $0x74
  800563:	e8 b2 02 00 00       	call   80081a <cprintf_colored>
  800568:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80056b:	8b 45 10             	mov    0x10(%ebp),%eax
  80056e:	83 ec 08             	sub    $0x8,%esp
  800571:	ff 75 f4             	pushl  -0xc(%ebp)
  800574:	50                   	push   %eax
  800575:	e8 04 02 00 00       	call   80077e <vcprintf>
  80057a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80057d:	83 ec 08             	sub    $0x8,%esp
  800580:	6a 00                	push   $0x0
  800582:	68 9c 24 80 00       	push   $0x80249c
  800587:	e8 f2 01 00 00       	call   80077e <vcprintf>
  80058c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80058f:	e8 7d ff ff ff       	call   800511 <exit>

	// should not return here
	while (1) ;
  800594:	eb fe                	jmp    800594 <_panic+0x75>

00800596 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800596:	55                   	push   %ebp
  800597:	89 e5                	mov    %esp,%ebp
  800599:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80059c:	a1 20 30 80 00       	mov    0x803020,%eax
  8005a1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005aa:	39 c2                	cmp    %eax,%edx
  8005ac:	74 14                	je     8005c2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005ae:	83 ec 04             	sub    $0x4,%esp
  8005b1:	68 a0 24 80 00       	push   $0x8024a0
  8005b6:	6a 26                	push   $0x26
  8005b8:	68 ec 24 80 00       	push   $0x8024ec
  8005bd:	e8 5d ff ff ff       	call   80051f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005c2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005c9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005d0:	e9 c5 00 00 00       	jmp    80069a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005d8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005df:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e2:	01 d0                	add    %edx,%eax
  8005e4:	8b 00                	mov    (%eax),%eax
  8005e6:	85 c0                	test   %eax,%eax
  8005e8:	75 08                	jne    8005f2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005ea:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005ed:	e9 a5 00 00 00       	jmp    800697 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005f2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800600:	eb 69                	jmp    80066b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800602:	a1 20 30 80 00       	mov    0x803020,%eax
  800607:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80060d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800610:	89 d0                	mov    %edx,%eax
  800612:	01 c0                	add    %eax,%eax
  800614:	01 d0                	add    %edx,%eax
  800616:	c1 e0 03             	shl    $0x3,%eax
  800619:	01 c8                	add    %ecx,%eax
  80061b:	8a 40 04             	mov    0x4(%eax),%al
  80061e:	84 c0                	test   %al,%al
  800620:	75 46                	jne    800668 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800622:	a1 20 30 80 00       	mov    0x803020,%eax
  800627:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80062d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800630:	89 d0                	mov    %edx,%eax
  800632:	01 c0                	add    %eax,%eax
  800634:	01 d0                	add    %edx,%eax
  800636:	c1 e0 03             	shl    $0x3,%eax
  800639:	01 c8                	add    %ecx,%eax
  80063b:	8b 00                	mov    (%eax),%eax
  80063d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800640:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800643:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800648:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80064a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80064d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800654:	8b 45 08             	mov    0x8(%ebp),%eax
  800657:	01 c8                	add    %ecx,%eax
  800659:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80065b:	39 c2                	cmp    %eax,%edx
  80065d:	75 09                	jne    800668 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80065f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800666:	eb 15                	jmp    80067d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800668:	ff 45 e8             	incl   -0x18(%ebp)
  80066b:	a1 20 30 80 00       	mov    0x803020,%eax
  800670:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800676:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800679:	39 c2                	cmp    %eax,%edx
  80067b:	77 85                	ja     800602 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80067d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800681:	75 14                	jne    800697 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800683:	83 ec 04             	sub    $0x4,%esp
  800686:	68 f8 24 80 00       	push   $0x8024f8
  80068b:	6a 3a                	push   $0x3a
  80068d:	68 ec 24 80 00       	push   $0x8024ec
  800692:	e8 88 fe ff ff       	call   80051f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800697:	ff 45 f0             	incl   -0x10(%ebp)
  80069a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006a0:	0f 8c 2f ff ff ff    	jl     8005d5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006a6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006ad:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006b4:	eb 26                	jmp    8006dc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8006bb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006c1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006c4:	89 d0                	mov    %edx,%eax
  8006c6:	01 c0                	add    %eax,%eax
  8006c8:	01 d0                	add    %edx,%eax
  8006ca:	c1 e0 03             	shl    $0x3,%eax
  8006cd:	01 c8                	add    %ecx,%eax
  8006cf:	8a 40 04             	mov    0x4(%eax),%al
  8006d2:	3c 01                	cmp    $0x1,%al
  8006d4:	75 03                	jne    8006d9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006d6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d9:	ff 45 e0             	incl   -0x20(%ebp)
  8006dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8006e1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ea:	39 c2                	cmp    %eax,%edx
  8006ec:	77 c8                	ja     8006b6 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006f4:	74 14                	je     80070a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006f6:	83 ec 04             	sub    $0x4,%esp
  8006f9:	68 4c 25 80 00       	push   $0x80254c
  8006fe:	6a 44                	push   $0x44
  800700:	68 ec 24 80 00       	push   $0x8024ec
  800705:	e8 15 fe ff ff       	call   80051f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80070a:	90                   	nop
  80070b:	c9                   	leave  
  80070c:	c3                   	ret    

0080070d <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80070d:	55                   	push   %ebp
  80070e:	89 e5                	mov    %esp,%ebp
  800710:	53                   	push   %ebx
  800711:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800714:	8b 45 0c             	mov    0xc(%ebp),%eax
  800717:	8b 00                	mov    (%eax),%eax
  800719:	8d 48 01             	lea    0x1(%eax),%ecx
  80071c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80071f:	89 0a                	mov    %ecx,(%edx)
  800721:	8b 55 08             	mov    0x8(%ebp),%edx
  800724:	88 d1                	mov    %dl,%cl
  800726:	8b 55 0c             	mov    0xc(%ebp),%edx
  800729:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80072d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800730:	8b 00                	mov    (%eax),%eax
  800732:	3d ff 00 00 00       	cmp    $0xff,%eax
  800737:	75 30                	jne    800769 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800739:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80073f:	a0 40 30 80 00       	mov    0x803040,%al
  800744:	0f b6 c0             	movzbl %al,%eax
  800747:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80074a:	8b 09                	mov    (%ecx),%ecx
  80074c:	89 cb                	mov    %ecx,%ebx
  80074e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800751:	83 c1 08             	add    $0x8,%ecx
  800754:	52                   	push   %edx
  800755:	50                   	push   %eax
  800756:	53                   	push   %ebx
  800757:	51                   	push   %ecx
  800758:	e8 a0 0f 00 00       	call   8016fd <sys_cputs>
  80075d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800760:	8b 45 0c             	mov    0xc(%ebp),%eax
  800763:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800769:	8b 45 0c             	mov    0xc(%ebp),%eax
  80076c:	8b 40 04             	mov    0x4(%eax),%eax
  80076f:	8d 50 01             	lea    0x1(%eax),%edx
  800772:	8b 45 0c             	mov    0xc(%ebp),%eax
  800775:	89 50 04             	mov    %edx,0x4(%eax)
}
  800778:	90                   	nop
  800779:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80077c:	c9                   	leave  
  80077d:	c3                   	ret    

0080077e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80077e:	55                   	push   %ebp
  80077f:	89 e5                	mov    %esp,%ebp
  800781:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800787:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80078e:	00 00 00 
	b.cnt = 0;
  800791:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800798:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80079b:	ff 75 0c             	pushl  0xc(%ebp)
  80079e:	ff 75 08             	pushl  0x8(%ebp)
  8007a1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007a7:	50                   	push   %eax
  8007a8:	68 0d 07 80 00       	push   $0x80070d
  8007ad:	e8 5a 02 00 00       	call   800a0c <vprintfmt>
  8007b2:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007b5:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007bb:	a0 40 30 80 00       	mov    0x803040,%al
  8007c0:	0f b6 c0             	movzbl %al,%eax
  8007c3:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007c9:	52                   	push   %edx
  8007ca:	50                   	push   %eax
  8007cb:	51                   	push   %ecx
  8007cc:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007d2:	83 c0 08             	add    $0x8,%eax
  8007d5:	50                   	push   %eax
  8007d6:	e8 22 0f 00 00       	call   8016fd <sys_cputs>
  8007db:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007de:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007e5:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007eb:	c9                   	leave  
  8007ec:	c3                   	ret    

008007ed <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007ed:	55                   	push   %ebp
  8007ee:	89 e5                	mov    %esp,%ebp
  8007f0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007f3:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007fa:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800800:	8b 45 08             	mov    0x8(%ebp),%eax
  800803:	83 ec 08             	sub    $0x8,%esp
  800806:	ff 75 f4             	pushl  -0xc(%ebp)
  800809:	50                   	push   %eax
  80080a:	e8 6f ff ff ff       	call   80077e <vcprintf>
  80080f:	83 c4 10             	add    $0x10,%esp
  800812:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800815:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800818:	c9                   	leave  
  800819:	c3                   	ret    

0080081a <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80081a:	55                   	push   %ebp
  80081b:	89 e5                	mov    %esp,%ebp
  80081d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800820:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800827:	8b 45 08             	mov    0x8(%ebp),%eax
  80082a:	c1 e0 08             	shl    $0x8,%eax
  80082d:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800832:	8d 45 0c             	lea    0xc(%ebp),%eax
  800835:	83 c0 04             	add    $0x4,%eax
  800838:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80083b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083e:	83 ec 08             	sub    $0x8,%esp
  800841:	ff 75 f4             	pushl  -0xc(%ebp)
  800844:	50                   	push   %eax
  800845:	e8 34 ff ff ff       	call   80077e <vcprintf>
  80084a:	83 c4 10             	add    $0x10,%esp
  80084d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800850:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800857:	07 00 00 

	return cnt;
  80085a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085d:	c9                   	leave  
  80085e:	c3                   	ret    

0080085f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80085f:	55                   	push   %ebp
  800860:	89 e5                	mov    %esp,%ebp
  800862:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800865:	e8 d7 0e 00 00       	call   801741 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80086a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800870:	8b 45 08             	mov    0x8(%ebp),%eax
  800873:	83 ec 08             	sub    $0x8,%esp
  800876:	ff 75 f4             	pushl  -0xc(%ebp)
  800879:	50                   	push   %eax
  80087a:	e8 ff fe ff ff       	call   80077e <vcprintf>
  80087f:	83 c4 10             	add    $0x10,%esp
  800882:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800885:	e8 d1 0e 00 00       	call   80175b <sys_unlock_cons>
	return cnt;
  80088a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80088d:	c9                   	leave  
  80088e:	c3                   	ret    

0080088f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80088f:	55                   	push   %ebp
  800890:	89 e5                	mov    %esp,%ebp
  800892:	53                   	push   %ebx
  800893:	83 ec 14             	sub    $0x14,%esp
  800896:	8b 45 10             	mov    0x10(%ebp),%eax
  800899:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80089c:	8b 45 14             	mov    0x14(%ebp),%eax
  80089f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008a2:	8b 45 18             	mov    0x18(%ebp),%eax
  8008a5:	ba 00 00 00 00       	mov    $0x0,%edx
  8008aa:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008ad:	77 55                	ja     800904 <printnum+0x75>
  8008af:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008b2:	72 05                	jb     8008b9 <printnum+0x2a>
  8008b4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008b7:	77 4b                	ja     800904 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008b9:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008bc:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008bf:	8b 45 18             	mov    0x18(%ebp),%eax
  8008c2:	ba 00 00 00 00       	mov    $0x0,%edx
  8008c7:	52                   	push   %edx
  8008c8:	50                   	push   %eax
  8008c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8008cc:	ff 75 f0             	pushl  -0x10(%ebp)
  8008cf:	e8 30 14 00 00       	call   801d04 <__udivdi3>
  8008d4:	83 c4 10             	add    $0x10,%esp
  8008d7:	83 ec 04             	sub    $0x4,%esp
  8008da:	ff 75 20             	pushl  0x20(%ebp)
  8008dd:	53                   	push   %ebx
  8008de:	ff 75 18             	pushl  0x18(%ebp)
  8008e1:	52                   	push   %edx
  8008e2:	50                   	push   %eax
  8008e3:	ff 75 0c             	pushl  0xc(%ebp)
  8008e6:	ff 75 08             	pushl  0x8(%ebp)
  8008e9:	e8 a1 ff ff ff       	call   80088f <printnum>
  8008ee:	83 c4 20             	add    $0x20,%esp
  8008f1:	eb 1a                	jmp    80090d <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008f3:	83 ec 08             	sub    $0x8,%esp
  8008f6:	ff 75 0c             	pushl  0xc(%ebp)
  8008f9:	ff 75 20             	pushl  0x20(%ebp)
  8008fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ff:	ff d0                	call   *%eax
  800901:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800904:	ff 4d 1c             	decl   0x1c(%ebp)
  800907:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80090b:	7f e6                	jg     8008f3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80090d:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800910:	bb 00 00 00 00       	mov    $0x0,%ebx
  800915:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800918:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80091b:	53                   	push   %ebx
  80091c:	51                   	push   %ecx
  80091d:	52                   	push   %edx
  80091e:	50                   	push   %eax
  80091f:	e8 f0 14 00 00       	call   801e14 <__umoddi3>
  800924:	83 c4 10             	add    $0x10,%esp
  800927:	05 b4 27 80 00       	add    $0x8027b4,%eax
  80092c:	8a 00                	mov    (%eax),%al
  80092e:	0f be c0             	movsbl %al,%eax
  800931:	83 ec 08             	sub    $0x8,%esp
  800934:	ff 75 0c             	pushl  0xc(%ebp)
  800937:	50                   	push   %eax
  800938:	8b 45 08             	mov    0x8(%ebp),%eax
  80093b:	ff d0                	call   *%eax
  80093d:	83 c4 10             	add    $0x10,%esp
}
  800940:	90                   	nop
  800941:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800944:	c9                   	leave  
  800945:	c3                   	ret    

00800946 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800946:	55                   	push   %ebp
  800947:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800949:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80094d:	7e 1c                	jle    80096b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80094f:	8b 45 08             	mov    0x8(%ebp),%eax
  800952:	8b 00                	mov    (%eax),%eax
  800954:	8d 50 08             	lea    0x8(%eax),%edx
  800957:	8b 45 08             	mov    0x8(%ebp),%eax
  80095a:	89 10                	mov    %edx,(%eax)
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	8b 00                	mov    (%eax),%eax
  800961:	83 e8 08             	sub    $0x8,%eax
  800964:	8b 50 04             	mov    0x4(%eax),%edx
  800967:	8b 00                	mov    (%eax),%eax
  800969:	eb 40                	jmp    8009ab <getuint+0x65>
	else if (lflag)
  80096b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80096f:	74 1e                	je     80098f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	8b 00                	mov    (%eax),%eax
  800976:	8d 50 04             	lea    0x4(%eax),%edx
  800979:	8b 45 08             	mov    0x8(%ebp),%eax
  80097c:	89 10                	mov    %edx,(%eax)
  80097e:	8b 45 08             	mov    0x8(%ebp),%eax
  800981:	8b 00                	mov    (%eax),%eax
  800983:	83 e8 04             	sub    $0x4,%eax
  800986:	8b 00                	mov    (%eax),%eax
  800988:	ba 00 00 00 00       	mov    $0x0,%edx
  80098d:	eb 1c                	jmp    8009ab <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80098f:	8b 45 08             	mov    0x8(%ebp),%eax
  800992:	8b 00                	mov    (%eax),%eax
  800994:	8d 50 04             	lea    0x4(%eax),%edx
  800997:	8b 45 08             	mov    0x8(%ebp),%eax
  80099a:	89 10                	mov    %edx,(%eax)
  80099c:	8b 45 08             	mov    0x8(%ebp),%eax
  80099f:	8b 00                	mov    (%eax),%eax
  8009a1:	83 e8 04             	sub    $0x4,%eax
  8009a4:	8b 00                	mov    (%eax),%eax
  8009a6:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009ab:	5d                   	pop    %ebp
  8009ac:	c3                   	ret    

008009ad <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009ad:	55                   	push   %ebp
  8009ae:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009b0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009b4:	7e 1c                	jle    8009d2 <getint+0x25>
		return va_arg(*ap, long long);
  8009b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b9:	8b 00                	mov    (%eax),%eax
  8009bb:	8d 50 08             	lea    0x8(%eax),%edx
  8009be:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c1:	89 10                	mov    %edx,(%eax)
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	8b 00                	mov    (%eax),%eax
  8009c8:	83 e8 08             	sub    $0x8,%eax
  8009cb:	8b 50 04             	mov    0x4(%eax),%edx
  8009ce:	8b 00                	mov    (%eax),%eax
  8009d0:	eb 38                	jmp    800a0a <getint+0x5d>
	else if (lflag)
  8009d2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009d6:	74 1a                	je     8009f2 <getint+0x45>
		return va_arg(*ap, long);
  8009d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009db:	8b 00                	mov    (%eax),%eax
  8009dd:	8d 50 04             	lea    0x4(%eax),%edx
  8009e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e3:	89 10                	mov    %edx,(%eax)
  8009e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e8:	8b 00                	mov    (%eax),%eax
  8009ea:	83 e8 04             	sub    $0x4,%eax
  8009ed:	8b 00                	mov    (%eax),%eax
  8009ef:	99                   	cltd   
  8009f0:	eb 18                	jmp    800a0a <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	8d 50 04             	lea    0x4(%eax),%edx
  8009fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fd:	89 10                	mov    %edx,(%eax)
  8009ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800a02:	8b 00                	mov    (%eax),%eax
  800a04:	83 e8 04             	sub    $0x4,%eax
  800a07:	8b 00                	mov    (%eax),%eax
  800a09:	99                   	cltd   
}
  800a0a:	5d                   	pop    %ebp
  800a0b:	c3                   	ret    

00800a0c <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a0c:	55                   	push   %ebp
  800a0d:	89 e5                	mov    %esp,%ebp
  800a0f:	56                   	push   %esi
  800a10:	53                   	push   %ebx
  800a11:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a14:	eb 17                	jmp    800a2d <vprintfmt+0x21>
			if (ch == '\0')
  800a16:	85 db                	test   %ebx,%ebx
  800a18:	0f 84 c1 03 00 00    	je     800ddf <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a1e:	83 ec 08             	sub    $0x8,%esp
  800a21:	ff 75 0c             	pushl  0xc(%ebp)
  800a24:	53                   	push   %ebx
  800a25:	8b 45 08             	mov    0x8(%ebp),%eax
  800a28:	ff d0                	call   *%eax
  800a2a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a2d:	8b 45 10             	mov    0x10(%ebp),%eax
  800a30:	8d 50 01             	lea    0x1(%eax),%edx
  800a33:	89 55 10             	mov    %edx,0x10(%ebp)
  800a36:	8a 00                	mov    (%eax),%al
  800a38:	0f b6 d8             	movzbl %al,%ebx
  800a3b:	83 fb 25             	cmp    $0x25,%ebx
  800a3e:	75 d6                	jne    800a16 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a40:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a44:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a4b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a52:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a59:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a60:	8b 45 10             	mov    0x10(%ebp),%eax
  800a63:	8d 50 01             	lea    0x1(%eax),%edx
  800a66:	89 55 10             	mov    %edx,0x10(%ebp)
  800a69:	8a 00                	mov    (%eax),%al
  800a6b:	0f b6 d8             	movzbl %al,%ebx
  800a6e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a71:	83 f8 5b             	cmp    $0x5b,%eax
  800a74:	0f 87 3d 03 00 00    	ja     800db7 <vprintfmt+0x3ab>
  800a7a:	8b 04 85 d8 27 80 00 	mov    0x8027d8(,%eax,4),%eax
  800a81:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a83:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a87:	eb d7                	jmp    800a60 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a89:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a8d:	eb d1                	jmp    800a60 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a8f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a96:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a99:	89 d0                	mov    %edx,%eax
  800a9b:	c1 e0 02             	shl    $0x2,%eax
  800a9e:	01 d0                	add    %edx,%eax
  800aa0:	01 c0                	add    %eax,%eax
  800aa2:	01 d8                	add    %ebx,%eax
  800aa4:	83 e8 30             	sub    $0x30,%eax
  800aa7:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800aaa:	8b 45 10             	mov    0x10(%ebp),%eax
  800aad:	8a 00                	mov    (%eax),%al
  800aaf:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ab2:	83 fb 2f             	cmp    $0x2f,%ebx
  800ab5:	7e 3e                	jle    800af5 <vprintfmt+0xe9>
  800ab7:	83 fb 39             	cmp    $0x39,%ebx
  800aba:	7f 39                	jg     800af5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800abc:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800abf:	eb d5                	jmp    800a96 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ac1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac4:	83 c0 04             	add    $0x4,%eax
  800ac7:	89 45 14             	mov    %eax,0x14(%ebp)
  800aca:	8b 45 14             	mov    0x14(%ebp),%eax
  800acd:	83 e8 04             	sub    $0x4,%eax
  800ad0:	8b 00                	mov    (%eax),%eax
  800ad2:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ad5:	eb 1f                	jmp    800af6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ad7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800adb:	79 83                	jns    800a60 <vprintfmt+0x54>
				width = 0;
  800add:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ae4:	e9 77 ff ff ff       	jmp    800a60 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ae9:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800af0:	e9 6b ff ff ff       	jmp    800a60 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800af5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800af6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800afa:	0f 89 60 ff ff ff    	jns    800a60 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b03:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b06:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b0d:	e9 4e ff ff ff       	jmp    800a60 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b12:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b15:	e9 46 ff ff ff       	jmp    800a60 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b1a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1d:	83 c0 04             	add    $0x4,%eax
  800b20:	89 45 14             	mov    %eax,0x14(%ebp)
  800b23:	8b 45 14             	mov    0x14(%ebp),%eax
  800b26:	83 e8 04             	sub    $0x4,%eax
  800b29:	8b 00                	mov    (%eax),%eax
  800b2b:	83 ec 08             	sub    $0x8,%esp
  800b2e:	ff 75 0c             	pushl  0xc(%ebp)
  800b31:	50                   	push   %eax
  800b32:	8b 45 08             	mov    0x8(%ebp),%eax
  800b35:	ff d0                	call   *%eax
  800b37:	83 c4 10             	add    $0x10,%esp
			break;
  800b3a:	e9 9b 02 00 00       	jmp    800dda <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b3f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b42:	83 c0 04             	add    $0x4,%eax
  800b45:	89 45 14             	mov    %eax,0x14(%ebp)
  800b48:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4b:	83 e8 04             	sub    $0x4,%eax
  800b4e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b50:	85 db                	test   %ebx,%ebx
  800b52:	79 02                	jns    800b56 <vprintfmt+0x14a>
				err = -err;
  800b54:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b56:	83 fb 64             	cmp    $0x64,%ebx
  800b59:	7f 0b                	jg     800b66 <vprintfmt+0x15a>
  800b5b:	8b 34 9d 20 26 80 00 	mov    0x802620(,%ebx,4),%esi
  800b62:	85 f6                	test   %esi,%esi
  800b64:	75 19                	jne    800b7f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b66:	53                   	push   %ebx
  800b67:	68 c5 27 80 00       	push   $0x8027c5
  800b6c:	ff 75 0c             	pushl  0xc(%ebp)
  800b6f:	ff 75 08             	pushl  0x8(%ebp)
  800b72:	e8 70 02 00 00       	call   800de7 <printfmt>
  800b77:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b7a:	e9 5b 02 00 00       	jmp    800dda <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b7f:	56                   	push   %esi
  800b80:	68 ce 27 80 00       	push   $0x8027ce
  800b85:	ff 75 0c             	pushl  0xc(%ebp)
  800b88:	ff 75 08             	pushl  0x8(%ebp)
  800b8b:	e8 57 02 00 00       	call   800de7 <printfmt>
  800b90:	83 c4 10             	add    $0x10,%esp
			break;
  800b93:	e9 42 02 00 00       	jmp    800dda <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b98:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9b:	83 c0 04             	add    $0x4,%eax
  800b9e:	89 45 14             	mov    %eax,0x14(%ebp)
  800ba1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba4:	83 e8 04             	sub    $0x4,%eax
  800ba7:	8b 30                	mov    (%eax),%esi
  800ba9:	85 f6                	test   %esi,%esi
  800bab:	75 05                	jne    800bb2 <vprintfmt+0x1a6>
				p = "(null)";
  800bad:	be d1 27 80 00       	mov    $0x8027d1,%esi
			if (width > 0 && padc != '-')
  800bb2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bb6:	7e 6d                	jle    800c25 <vprintfmt+0x219>
  800bb8:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bbc:	74 67                	je     800c25 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bbe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bc1:	83 ec 08             	sub    $0x8,%esp
  800bc4:	50                   	push   %eax
  800bc5:	56                   	push   %esi
  800bc6:	e8 1e 03 00 00       	call   800ee9 <strnlen>
  800bcb:	83 c4 10             	add    $0x10,%esp
  800bce:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bd1:	eb 16                	jmp    800be9 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bd3:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bd7:	83 ec 08             	sub    $0x8,%esp
  800bda:	ff 75 0c             	pushl  0xc(%ebp)
  800bdd:	50                   	push   %eax
  800bde:	8b 45 08             	mov    0x8(%ebp),%eax
  800be1:	ff d0                	call   *%eax
  800be3:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800be6:	ff 4d e4             	decl   -0x1c(%ebp)
  800be9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bed:	7f e4                	jg     800bd3 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bef:	eb 34                	jmp    800c25 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bf1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bf5:	74 1c                	je     800c13 <vprintfmt+0x207>
  800bf7:	83 fb 1f             	cmp    $0x1f,%ebx
  800bfa:	7e 05                	jle    800c01 <vprintfmt+0x1f5>
  800bfc:	83 fb 7e             	cmp    $0x7e,%ebx
  800bff:	7e 12                	jle    800c13 <vprintfmt+0x207>
					putch('?', putdat);
  800c01:	83 ec 08             	sub    $0x8,%esp
  800c04:	ff 75 0c             	pushl  0xc(%ebp)
  800c07:	6a 3f                	push   $0x3f
  800c09:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0c:	ff d0                	call   *%eax
  800c0e:	83 c4 10             	add    $0x10,%esp
  800c11:	eb 0f                	jmp    800c22 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c13:	83 ec 08             	sub    $0x8,%esp
  800c16:	ff 75 0c             	pushl  0xc(%ebp)
  800c19:	53                   	push   %ebx
  800c1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1d:	ff d0                	call   *%eax
  800c1f:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c22:	ff 4d e4             	decl   -0x1c(%ebp)
  800c25:	89 f0                	mov    %esi,%eax
  800c27:	8d 70 01             	lea    0x1(%eax),%esi
  800c2a:	8a 00                	mov    (%eax),%al
  800c2c:	0f be d8             	movsbl %al,%ebx
  800c2f:	85 db                	test   %ebx,%ebx
  800c31:	74 24                	je     800c57 <vprintfmt+0x24b>
  800c33:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c37:	78 b8                	js     800bf1 <vprintfmt+0x1e5>
  800c39:	ff 4d e0             	decl   -0x20(%ebp)
  800c3c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c40:	79 af                	jns    800bf1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c42:	eb 13                	jmp    800c57 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	ff 75 0c             	pushl  0xc(%ebp)
  800c4a:	6a 20                	push   $0x20
  800c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4f:	ff d0                	call   *%eax
  800c51:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c54:	ff 4d e4             	decl   -0x1c(%ebp)
  800c57:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c5b:	7f e7                	jg     800c44 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c5d:	e9 78 01 00 00       	jmp    800dda <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c62:	83 ec 08             	sub    $0x8,%esp
  800c65:	ff 75 e8             	pushl  -0x18(%ebp)
  800c68:	8d 45 14             	lea    0x14(%ebp),%eax
  800c6b:	50                   	push   %eax
  800c6c:	e8 3c fd ff ff       	call   8009ad <getint>
  800c71:	83 c4 10             	add    $0x10,%esp
  800c74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c77:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c80:	85 d2                	test   %edx,%edx
  800c82:	79 23                	jns    800ca7 <vprintfmt+0x29b>
				putch('-', putdat);
  800c84:	83 ec 08             	sub    $0x8,%esp
  800c87:	ff 75 0c             	pushl  0xc(%ebp)
  800c8a:	6a 2d                	push   $0x2d
  800c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8f:	ff d0                	call   *%eax
  800c91:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9a:	f7 d8                	neg    %eax
  800c9c:	83 d2 00             	adc    $0x0,%edx
  800c9f:	f7 da                	neg    %edx
  800ca1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ca7:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cae:	e9 bc 00 00 00       	jmp    800d6f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cb3:	83 ec 08             	sub    $0x8,%esp
  800cb6:	ff 75 e8             	pushl  -0x18(%ebp)
  800cb9:	8d 45 14             	lea    0x14(%ebp),%eax
  800cbc:	50                   	push   %eax
  800cbd:	e8 84 fc ff ff       	call   800946 <getuint>
  800cc2:	83 c4 10             	add    $0x10,%esp
  800cc5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ccb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cd2:	e9 98 00 00 00       	jmp    800d6f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cd7:	83 ec 08             	sub    $0x8,%esp
  800cda:	ff 75 0c             	pushl  0xc(%ebp)
  800cdd:	6a 58                	push   $0x58
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	ff d0                	call   *%eax
  800ce4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ce7:	83 ec 08             	sub    $0x8,%esp
  800cea:	ff 75 0c             	pushl  0xc(%ebp)
  800ced:	6a 58                	push   $0x58
  800cef:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf2:	ff d0                	call   *%eax
  800cf4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cf7:	83 ec 08             	sub    $0x8,%esp
  800cfa:	ff 75 0c             	pushl  0xc(%ebp)
  800cfd:	6a 58                	push   $0x58
  800cff:	8b 45 08             	mov    0x8(%ebp),%eax
  800d02:	ff d0                	call   *%eax
  800d04:	83 c4 10             	add    $0x10,%esp
			break;
  800d07:	e9 ce 00 00 00       	jmp    800dda <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d0c:	83 ec 08             	sub    $0x8,%esp
  800d0f:	ff 75 0c             	pushl  0xc(%ebp)
  800d12:	6a 30                	push   $0x30
  800d14:	8b 45 08             	mov    0x8(%ebp),%eax
  800d17:	ff d0                	call   *%eax
  800d19:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d1c:	83 ec 08             	sub    $0x8,%esp
  800d1f:	ff 75 0c             	pushl  0xc(%ebp)
  800d22:	6a 78                	push   $0x78
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	ff d0                	call   *%eax
  800d29:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800d2f:	83 c0 04             	add    $0x4,%eax
  800d32:	89 45 14             	mov    %eax,0x14(%ebp)
  800d35:	8b 45 14             	mov    0x14(%ebp),%eax
  800d38:	83 e8 04             	sub    $0x4,%eax
  800d3b:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d40:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d47:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d4e:	eb 1f                	jmp    800d6f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d50:	83 ec 08             	sub    $0x8,%esp
  800d53:	ff 75 e8             	pushl  -0x18(%ebp)
  800d56:	8d 45 14             	lea    0x14(%ebp),%eax
  800d59:	50                   	push   %eax
  800d5a:	e8 e7 fb ff ff       	call   800946 <getuint>
  800d5f:	83 c4 10             	add    $0x10,%esp
  800d62:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d65:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d68:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d6f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d76:	83 ec 04             	sub    $0x4,%esp
  800d79:	52                   	push   %edx
  800d7a:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d7d:	50                   	push   %eax
  800d7e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d81:	ff 75 f0             	pushl  -0x10(%ebp)
  800d84:	ff 75 0c             	pushl  0xc(%ebp)
  800d87:	ff 75 08             	pushl  0x8(%ebp)
  800d8a:	e8 00 fb ff ff       	call   80088f <printnum>
  800d8f:	83 c4 20             	add    $0x20,%esp
			break;
  800d92:	eb 46                	jmp    800dda <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d94:	83 ec 08             	sub    $0x8,%esp
  800d97:	ff 75 0c             	pushl  0xc(%ebp)
  800d9a:	53                   	push   %ebx
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	ff d0                	call   *%eax
  800da0:	83 c4 10             	add    $0x10,%esp
			break;
  800da3:	eb 35                	jmp    800dda <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800da5:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800dac:	eb 2c                	jmp    800dda <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dae:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800db5:	eb 23                	jmp    800dda <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800db7:	83 ec 08             	sub    $0x8,%esp
  800dba:	ff 75 0c             	pushl  0xc(%ebp)
  800dbd:	6a 25                	push   $0x25
  800dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc2:	ff d0                	call   *%eax
  800dc4:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dc7:	ff 4d 10             	decl   0x10(%ebp)
  800dca:	eb 03                	jmp    800dcf <vprintfmt+0x3c3>
  800dcc:	ff 4d 10             	decl   0x10(%ebp)
  800dcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd2:	48                   	dec    %eax
  800dd3:	8a 00                	mov    (%eax),%al
  800dd5:	3c 25                	cmp    $0x25,%al
  800dd7:	75 f3                	jne    800dcc <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dd9:	90                   	nop
		}
	}
  800dda:	e9 35 fc ff ff       	jmp    800a14 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ddf:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800de0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800de3:	5b                   	pop    %ebx
  800de4:	5e                   	pop    %esi
  800de5:	5d                   	pop    %ebp
  800de6:	c3                   	ret    

00800de7 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800de7:	55                   	push   %ebp
  800de8:	89 e5                	mov    %esp,%ebp
  800dea:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ded:	8d 45 10             	lea    0x10(%ebp),%eax
  800df0:	83 c0 04             	add    $0x4,%eax
  800df3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800df6:	8b 45 10             	mov    0x10(%ebp),%eax
  800df9:	ff 75 f4             	pushl  -0xc(%ebp)
  800dfc:	50                   	push   %eax
  800dfd:	ff 75 0c             	pushl  0xc(%ebp)
  800e00:	ff 75 08             	pushl  0x8(%ebp)
  800e03:	e8 04 fc ff ff       	call   800a0c <vprintfmt>
  800e08:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e0b:	90                   	nop
  800e0c:	c9                   	leave  
  800e0d:	c3                   	ret    

00800e0e <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e0e:	55                   	push   %ebp
  800e0f:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e14:	8b 40 08             	mov    0x8(%eax),%eax
  800e17:	8d 50 01             	lea    0x1(%eax),%edx
  800e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1d:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e23:	8b 10                	mov    (%eax),%edx
  800e25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e28:	8b 40 04             	mov    0x4(%eax),%eax
  800e2b:	39 c2                	cmp    %eax,%edx
  800e2d:	73 12                	jae    800e41 <sprintputch+0x33>
		*b->buf++ = ch;
  800e2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e32:	8b 00                	mov    (%eax),%eax
  800e34:	8d 48 01             	lea    0x1(%eax),%ecx
  800e37:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e3a:	89 0a                	mov    %ecx,(%edx)
  800e3c:	8b 55 08             	mov    0x8(%ebp),%edx
  800e3f:	88 10                	mov    %dl,(%eax)
}
  800e41:	90                   	nop
  800e42:	5d                   	pop    %ebp
  800e43:	c3                   	ret    

00800e44 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e44:	55                   	push   %ebp
  800e45:	89 e5                	mov    %esp,%ebp
  800e47:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e50:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e53:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e56:	8b 45 08             	mov    0x8(%ebp),%eax
  800e59:	01 d0                	add    %edx,%eax
  800e5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e5e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e65:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e69:	74 06                	je     800e71 <vsnprintf+0x2d>
  800e6b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6f:	7f 07                	jg     800e78 <vsnprintf+0x34>
		return -E_INVAL;
  800e71:	b8 03 00 00 00       	mov    $0x3,%eax
  800e76:	eb 20                	jmp    800e98 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e78:	ff 75 14             	pushl  0x14(%ebp)
  800e7b:	ff 75 10             	pushl  0x10(%ebp)
  800e7e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e81:	50                   	push   %eax
  800e82:	68 0e 0e 80 00       	push   $0x800e0e
  800e87:	e8 80 fb ff ff       	call   800a0c <vprintfmt>
  800e8c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e8f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e92:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e95:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e98:	c9                   	leave  
  800e99:	c3                   	ret    

00800e9a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
  800e9d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ea0:	8d 45 10             	lea    0x10(%ebp),%eax
  800ea3:	83 c0 04             	add    $0x4,%eax
  800ea6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ea9:	8b 45 10             	mov    0x10(%ebp),%eax
  800eac:	ff 75 f4             	pushl  -0xc(%ebp)
  800eaf:	50                   	push   %eax
  800eb0:	ff 75 0c             	pushl  0xc(%ebp)
  800eb3:	ff 75 08             	pushl  0x8(%ebp)
  800eb6:	e8 89 ff ff ff       	call   800e44 <vsnprintf>
  800ebb:	83 c4 10             	add    $0x10,%esp
  800ebe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ec1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ec4:	c9                   	leave  
  800ec5:	c3                   	ret    

00800ec6 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ec6:	55                   	push   %ebp
  800ec7:	89 e5                	mov    %esp,%ebp
  800ec9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ecc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ed3:	eb 06                	jmp    800edb <strlen+0x15>
		n++;
  800ed5:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ed8:	ff 45 08             	incl   0x8(%ebp)
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	8a 00                	mov    (%eax),%al
  800ee0:	84 c0                	test   %al,%al
  800ee2:	75 f1                	jne    800ed5 <strlen+0xf>
		n++;
	return n;
  800ee4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee7:	c9                   	leave  
  800ee8:	c3                   	ret    

00800ee9 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ee9:	55                   	push   %ebp
  800eea:	89 e5                	mov    %esp,%ebp
  800eec:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eef:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ef6:	eb 09                	jmp    800f01 <strnlen+0x18>
		n++;
  800ef8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800efb:	ff 45 08             	incl   0x8(%ebp)
  800efe:	ff 4d 0c             	decl   0xc(%ebp)
  800f01:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f05:	74 09                	je     800f10 <strnlen+0x27>
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	8a 00                	mov    (%eax),%al
  800f0c:	84 c0                	test   %al,%al
  800f0e:	75 e8                	jne    800ef8 <strnlen+0xf>
		n++;
	return n;
  800f10:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f13:	c9                   	leave  
  800f14:	c3                   	ret    

00800f15 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f15:	55                   	push   %ebp
  800f16:	89 e5                	mov    %esp,%ebp
  800f18:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f21:	90                   	nop
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	8d 50 01             	lea    0x1(%eax),%edx
  800f28:	89 55 08             	mov    %edx,0x8(%ebp)
  800f2b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f2e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f31:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f34:	8a 12                	mov    (%edx),%dl
  800f36:	88 10                	mov    %dl,(%eax)
  800f38:	8a 00                	mov    (%eax),%al
  800f3a:	84 c0                	test   %al,%al
  800f3c:	75 e4                	jne    800f22 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f41:	c9                   	leave  
  800f42:	c3                   	ret    

00800f43 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f43:	55                   	push   %ebp
  800f44:	89 e5                	mov    %esp,%ebp
  800f46:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f49:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f4f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f56:	eb 1f                	jmp    800f77 <strncpy+0x34>
		*dst++ = *src;
  800f58:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5b:	8d 50 01             	lea    0x1(%eax),%edx
  800f5e:	89 55 08             	mov    %edx,0x8(%ebp)
  800f61:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f64:	8a 12                	mov    (%edx),%dl
  800f66:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6b:	8a 00                	mov    (%eax),%al
  800f6d:	84 c0                	test   %al,%al
  800f6f:	74 03                	je     800f74 <strncpy+0x31>
			src++;
  800f71:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f74:	ff 45 fc             	incl   -0x4(%ebp)
  800f77:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f7a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f7d:	72 d9                	jb     800f58 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f7f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f82:	c9                   	leave  
  800f83:	c3                   	ret    

00800f84 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f84:	55                   	push   %ebp
  800f85:	89 e5                	mov    %esp,%ebp
  800f87:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f90:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f94:	74 30                	je     800fc6 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f96:	eb 16                	jmp    800fae <strlcpy+0x2a>
			*dst++ = *src++;
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	8d 50 01             	lea    0x1(%eax),%edx
  800f9e:	89 55 08             	mov    %edx,0x8(%ebp)
  800fa1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fa4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fa7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800faa:	8a 12                	mov    (%edx),%dl
  800fac:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fae:	ff 4d 10             	decl   0x10(%ebp)
  800fb1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb5:	74 09                	je     800fc0 <strlcpy+0x3c>
  800fb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fba:	8a 00                	mov    (%eax),%al
  800fbc:	84 c0                	test   %al,%al
  800fbe:	75 d8                	jne    800f98 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc3:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fc6:	8b 55 08             	mov    0x8(%ebp),%edx
  800fc9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fcc:	29 c2                	sub    %eax,%edx
  800fce:	89 d0                	mov    %edx,%eax
}
  800fd0:	c9                   	leave  
  800fd1:	c3                   	ret    

00800fd2 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fd2:	55                   	push   %ebp
  800fd3:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fd5:	eb 06                	jmp    800fdd <strcmp+0xb>
		p++, q++;
  800fd7:	ff 45 08             	incl   0x8(%ebp)
  800fda:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe0:	8a 00                	mov    (%eax),%al
  800fe2:	84 c0                	test   %al,%al
  800fe4:	74 0e                	je     800ff4 <strcmp+0x22>
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	8a 10                	mov    (%eax),%dl
  800feb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fee:	8a 00                	mov    (%eax),%al
  800ff0:	38 c2                	cmp    %al,%dl
  800ff2:	74 e3                	je     800fd7 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff7:	8a 00                	mov    (%eax),%al
  800ff9:	0f b6 d0             	movzbl %al,%edx
  800ffc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fff:	8a 00                	mov    (%eax),%al
  801001:	0f b6 c0             	movzbl %al,%eax
  801004:	29 c2                	sub    %eax,%edx
  801006:	89 d0                	mov    %edx,%eax
}
  801008:	5d                   	pop    %ebp
  801009:	c3                   	ret    

0080100a <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80100a:	55                   	push   %ebp
  80100b:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80100d:	eb 09                	jmp    801018 <strncmp+0xe>
		n--, p++, q++;
  80100f:	ff 4d 10             	decl   0x10(%ebp)
  801012:	ff 45 08             	incl   0x8(%ebp)
  801015:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801018:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101c:	74 17                	je     801035 <strncmp+0x2b>
  80101e:	8b 45 08             	mov    0x8(%ebp),%eax
  801021:	8a 00                	mov    (%eax),%al
  801023:	84 c0                	test   %al,%al
  801025:	74 0e                	je     801035 <strncmp+0x2b>
  801027:	8b 45 08             	mov    0x8(%ebp),%eax
  80102a:	8a 10                	mov    (%eax),%dl
  80102c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102f:	8a 00                	mov    (%eax),%al
  801031:	38 c2                	cmp    %al,%dl
  801033:	74 da                	je     80100f <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801035:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801039:	75 07                	jne    801042 <strncmp+0x38>
		return 0;
  80103b:	b8 00 00 00 00       	mov    $0x0,%eax
  801040:	eb 14                	jmp    801056 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801042:	8b 45 08             	mov    0x8(%ebp),%eax
  801045:	8a 00                	mov    (%eax),%al
  801047:	0f b6 d0             	movzbl %al,%edx
  80104a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104d:	8a 00                	mov    (%eax),%al
  80104f:	0f b6 c0             	movzbl %al,%eax
  801052:	29 c2                	sub    %eax,%edx
  801054:	89 d0                	mov    %edx,%eax
}
  801056:	5d                   	pop    %ebp
  801057:	c3                   	ret    

00801058 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801058:	55                   	push   %ebp
  801059:	89 e5                	mov    %esp,%ebp
  80105b:	83 ec 04             	sub    $0x4,%esp
  80105e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801061:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801064:	eb 12                	jmp    801078 <strchr+0x20>
		if (*s == c)
  801066:	8b 45 08             	mov    0x8(%ebp),%eax
  801069:	8a 00                	mov    (%eax),%al
  80106b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80106e:	75 05                	jne    801075 <strchr+0x1d>
			return (char *) s;
  801070:	8b 45 08             	mov    0x8(%ebp),%eax
  801073:	eb 11                	jmp    801086 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801075:	ff 45 08             	incl   0x8(%ebp)
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	8a 00                	mov    (%eax),%al
  80107d:	84 c0                	test   %al,%al
  80107f:	75 e5                	jne    801066 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801081:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801086:	c9                   	leave  
  801087:	c3                   	ret    

00801088 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801088:	55                   	push   %ebp
  801089:	89 e5                	mov    %esp,%ebp
  80108b:	83 ec 04             	sub    $0x4,%esp
  80108e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801091:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801094:	eb 0d                	jmp    8010a3 <strfind+0x1b>
		if (*s == c)
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	8a 00                	mov    (%eax),%al
  80109b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80109e:	74 0e                	je     8010ae <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010a0:	ff 45 08             	incl   0x8(%ebp)
  8010a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a6:	8a 00                	mov    (%eax),%al
  8010a8:	84 c0                	test   %al,%al
  8010aa:	75 ea                	jne    801096 <strfind+0xe>
  8010ac:	eb 01                	jmp    8010af <strfind+0x27>
		if (*s == c)
			break;
  8010ae:	90                   	nop
	return (char *) s;
  8010af:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b2:	c9                   	leave  
  8010b3:	c3                   	ret    

008010b4 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010b4:	55                   	push   %ebp
  8010b5:	89 e5                	mov    %esp,%ebp
  8010b7:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010c0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010c4:	76 63                	jbe    801129 <memset+0x75>
		uint64 data_block = c;
  8010c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c9:	99                   	cltd   
  8010ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010cd:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d6:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010da:	c1 e0 08             	shl    $0x8,%eax
  8010dd:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010e0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e9:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010ed:	c1 e0 10             	shl    $0x10,%eax
  8010f0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010f3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fc:	89 c2                	mov    %eax,%edx
  8010fe:	b8 00 00 00 00       	mov    $0x0,%eax
  801103:	09 45 f0             	or     %eax,-0x10(%ebp)
  801106:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801109:	eb 18                	jmp    801123 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80110b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80110e:	8d 41 08             	lea    0x8(%ecx),%eax
  801111:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801114:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801117:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111a:	89 01                	mov    %eax,(%ecx)
  80111c:	89 51 04             	mov    %edx,0x4(%ecx)
  80111f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801123:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801127:	77 e2                	ja     80110b <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801129:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80112d:	74 23                	je     801152 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80112f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801132:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801135:	eb 0e                	jmp    801145 <memset+0x91>
			*p8++ = (uint8)c;
  801137:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113a:	8d 50 01             	lea    0x1(%eax),%edx
  80113d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801140:	8b 55 0c             	mov    0xc(%ebp),%edx
  801143:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801145:	8b 45 10             	mov    0x10(%ebp),%eax
  801148:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114b:	89 55 10             	mov    %edx,0x10(%ebp)
  80114e:	85 c0                	test   %eax,%eax
  801150:	75 e5                	jne    801137 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801152:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801155:	c9                   	leave  
  801156:	c3                   	ret    

00801157 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801157:	55                   	push   %ebp
  801158:	89 e5                	mov    %esp,%ebp
  80115a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80115d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801160:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801163:	8b 45 08             	mov    0x8(%ebp),%eax
  801166:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801169:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80116d:	76 24                	jbe    801193 <memcpy+0x3c>
		while(n >= 8){
  80116f:	eb 1c                	jmp    80118d <memcpy+0x36>
			*d64 = *s64;
  801171:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801174:	8b 50 04             	mov    0x4(%eax),%edx
  801177:	8b 00                	mov    (%eax),%eax
  801179:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80117c:	89 01                	mov    %eax,(%ecx)
  80117e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801181:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801185:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801189:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80118d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801191:	77 de                	ja     801171 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801193:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801197:	74 31                	je     8011ca <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801199:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80119f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011a5:	eb 16                	jmp    8011bd <memcpy+0x66>
			*d8++ = *s8++;
  8011a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011aa:	8d 50 01             	lea    0x1(%eax),%edx
  8011ad:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011b3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011b6:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011b9:	8a 12                	mov    (%edx),%dl
  8011bb:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c6:	85 c0                	test   %eax,%eax
  8011c8:	75 dd                	jne    8011a7 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011cd:	c9                   	leave  
  8011ce:	c3                   	ret    

008011cf <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011cf:	55                   	push   %ebp
  8011d0:	89 e5                	mov    %esp,%ebp
  8011d2:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011db:	8b 45 08             	mov    0x8(%ebp),%eax
  8011de:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011e1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011e7:	73 50                	jae    801239 <memmove+0x6a>
  8011e9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ef:	01 d0                	add    %edx,%eax
  8011f1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011f4:	76 43                	jbe    801239 <memmove+0x6a>
		s += n;
  8011f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ff:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801202:	eb 10                	jmp    801214 <memmove+0x45>
			*--d = *--s;
  801204:	ff 4d f8             	decl   -0x8(%ebp)
  801207:	ff 4d fc             	decl   -0x4(%ebp)
  80120a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80120d:	8a 10                	mov    (%eax),%dl
  80120f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801212:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801214:	8b 45 10             	mov    0x10(%ebp),%eax
  801217:	8d 50 ff             	lea    -0x1(%eax),%edx
  80121a:	89 55 10             	mov    %edx,0x10(%ebp)
  80121d:	85 c0                	test   %eax,%eax
  80121f:	75 e3                	jne    801204 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801221:	eb 23                	jmp    801246 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801223:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801226:	8d 50 01             	lea    0x1(%eax),%edx
  801229:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80122c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80122f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801232:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801235:	8a 12                	mov    (%edx),%dl
  801237:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801239:	8b 45 10             	mov    0x10(%ebp),%eax
  80123c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123f:	89 55 10             	mov    %edx,0x10(%ebp)
  801242:	85 c0                	test   %eax,%eax
  801244:	75 dd                	jne    801223 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801249:	c9                   	leave  
  80124a:	c3                   	ret    

0080124b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80124b:	55                   	push   %ebp
  80124c:	89 e5                	mov    %esp,%ebp
  80124e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801257:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80125d:	eb 2a                	jmp    801289 <memcmp+0x3e>
		if (*s1 != *s2)
  80125f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801262:	8a 10                	mov    (%eax),%dl
  801264:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801267:	8a 00                	mov    (%eax),%al
  801269:	38 c2                	cmp    %al,%dl
  80126b:	74 16                	je     801283 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80126d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801270:	8a 00                	mov    (%eax),%al
  801272:	0f b6 d0             	movzbl %al,%edx
  801275:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	0f b6 c0             	movzbl %al,%eax
  80127d:	29 c2                	sub    %eax,%edx
  80127f:	89 d0                	mov    %edx,%eax
  801281:	eb 18                	jmp    80129b <memcmp+0x50>
		s1++, s2++;
  801283:	ff 45 fc             	incl   -0x4(%ebp)
  801286:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801289:	8b 45 10             	mov    0x10(%ebp),%eax
  80128c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80128f:	89 55 10             	mov    %edx,0x10(%ebp)
  801292:	85 c0                	test   %eax,%eax
  801294:	75 c9                	jne    80125f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801296:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80129b:	c9                   	leave  
  80129c:	c3                   	ret    

0080129d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80129d:	55                   	push   %ebp
  80129e:	89 e5                	mov    %esp,%ebp
  8012a0:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012a3:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a9:	01 d0                	add    %edx,%eax
  8012ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012ae:	eb 15                	jmp    8012c5 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	8a 00                	mov    (%eax),%al
  8012b5:	0f b6 d0             	movzbl %al,%edx
  8012b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bb:	0f b6 c0             	movzbl %al,%eax
  8012be:	39 c2                	cmp    %eax,%edx
  8012c0:	74 0d                	je     8012cf <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012c2:	ff 45 08             	incl   0x8(%ebp)
  8012c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012cb:	72 e3                	jb     8012b0 <memfind+0x13>
  8012cd:	eb 01                	jmp    8012d0 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012cf:	90                   	nop
	return (void *) s;
  8012d0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012d3:	c9                   	leave  
  8012d4:	c3                   	ret    

008012d5 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012d5:	55                   	push   %ebp
  8012d6:	89 e5                	mov    %esp,%ebp
  8012d8:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012db:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012e2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012e9:	eb 03                	jmp    8012ee <strtol+0x19>
		s++;
  8012eb:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f1:	8a 00                	mov    (%eax),%al
  8012f3:	3c 20                	cmp    $0x20,%al
  8012f5:	74 f4                	je     8012eb <strtol+0x16>
  8012f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fa:	8a 00                	mov    (%eax),%al
  8012fc:	3c 09                	cmp    $0x9,%al
  8012fe:	74 eb                	je     8012eb <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801300:	8b 45 08             	mov    0x8(%ebp),%eax
  801303:	8a 00                	mov    (%eax),%al
  801305:	3c 2b                	cmp    $0x2b,%al
  801307:	75 05                	jne    80130e <strtol+0x39>
		s++;
  801309:	ff 45 08             	incl   0x8(%ebp)
  80130c:	eb 13                	jmp    801321 <strtol+0x4c>
	else if (*s == '-')
  80130e:	8b 45 08             	mov    0x8(%ebp),%eax
  801311:	8a 00                	mov    (%eax),%al
  801313:	3c 2d                	cmp    $0x2d,%al
  801315:	75 0a                	jne    801321 <strtol+0x4c>
		s++, neg = 1;
  801317:	ff 45 08             	incl   0x8(%ebp)
  80131a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801321:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801325:	74 06                	je     80132d <strtol+0x58>
  801327:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80132b:	75 20                	jne    80134d <strtol+0x78>
  80132d:	8b 45 08             	mov    0x8(%ebp),%eax
  801330:	8a 00                	mov    (%eax),%al
  801332:	3c 30                	cmp    $0x30,%al
  801334:	75 17                	jne    80134d <strtol+0x78>
  801336:	8b 45 08             	mov    0x8(%ebp),%eax
  801339:	40                   	inc    %eax
  80133a:	8a 00                	mov    (%eax),%al
  80133c:	3c 78                	cmp    $0x78,%al
  80133e:	75 0d                	jne    80134d <strtol+0x78>
		s += 2, base = 16;
  801340:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801344:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80134b:	eb 28                	jmp    801375 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80134d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801351:	75 15                	jne    801368 <strtol+0x93>
  801353:	8b 45 08             	mov    0x8(%ebp),%eax
  801356:	8a 00                	mov    (%eax),%al
  801358:	3c 30                	cmp    $0x30,%al
  80135a:	75 0c                	jne    801368 <strtol+0x93>
		s++, base = 8;
  80135c:	ff 45 08             	incl   0x8(%ebp)
  80135f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801366:	eb 0d                	jmp    801375 <strtol+0xa0>
	else if (base == 0)
  801368:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136c:	75 07                	jne    801375 <strtol+0xa0>
		base = 10;
  80136e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801375:	8b 45 08             	mov    0x8(%ebp),%eax
  801378:	8a 00                	mov    (%eax),%al
  80137a:	3c 2f                	cmp    $0x2f,%al
  80137c:	7e 19                	jle    801397 <strtol+0xc2>
  80137e:	8b 45 08             	mov    0x8(%ebp),%eax
  801381:	8a 00                	mov    (%eax),%al
  801383:	3c 39                	cmp    $0x39,%al
  801385:	7f 10                	jg     801397 <strtol+0xc2>
			dig = *s - '0';
  801387:	8b 45 08             	mov    0x8(%ebp),%eax
  80138a:	8a 00                	mov    (%eax),%al
  80138c:	0f be c0             	movsbl %al,%eax
  80138f:	83 e8 30             	sub    $0x30,%eax
  801392:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801395:	eb 42                	jmp    8013d9 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801397:	8b 45 08             	mov    0x8(%ebp),%eax
  80139a:	8a 00                	mov    (%eax),%al
  80139c:	3c 60                	cmp    $0x60,%al
  80139e:	7e 19                	jle    8013b9 <strtol+0xe4>
  8013a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a3:	8a 00                	mov    (%eax),%al
  8013a5:	3c 7a                	cmp    $0x7a,%al
  8013a7:	7f 10                	jg     8013b9 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ac:	8a 00                	mov    (%eax),%al
  8013ae:	0f be c0             	movsbl %al,%eax
  8013b1:	83 e8 57             	sub    $0x57,%eax
  8013b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013b7:	eb 20                	jmp    8013d9 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bc:	8a 00                	mov    (%eax),%al
  8013be:	3c 40                	cmp    $0x40,%al
  8013c0:	7e 39                	jle    8013fb <strtol+0x126>
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	8a 00                	mov    (%eax),%al
  8013c7:	3c 5a                	cmp    $0x5a,%al
  8013c9:	7f 30                	jg     8013fb <strtol+0x126>
			dig = *s - 'A' + 10;
  8013cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ce:	8a 00                	mov    (%eax),%al
  8013d0:	0f be c0             	movsbl %al,%eax
  8013d3:	83 e8 37             	sub    $0x37,%eax
  8013d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013dc:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013df:	7d 19                	jge    8013fa <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013e1:	ff 45 08             	incl   0x8(%ebp)
  8013e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e7:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013eb:	89 c2                	mov    %eax,%edx
  8013ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013f0:	01 d0                	add    %edx,%eax
  8013f2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013f5:	e9 7b ff ff ff       	jmp    801375 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013fa:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013fb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013ff:	74 08                	je     801409 <strtol+0x134>
		*endptr = (char *) s;
  801401:	8b 45 0c             	mov    0xc(%ebp),%eax
  801404:	8b 55 08             	mov    0x8(%ebp),%edx
  801407:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801409:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80140d:	74 07                	je     801416 <strtol+0x141>
  80140f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801412:	f7 d8                	neg    %eax
  801414:	eb 03                	jmp    801419 <strtol+0x144>
  801416:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801419:	c9                   	leave  
  80141a:	c3                   	ret    

0080141b <ltostr>:

void
ltostr(long value, char *str)
{
  80141b:	55                   	push   %ebp
  80141c:	89 e5                	mov    %esp,%ebp
  80141e:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801421:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801428:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80142f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801433:	79 13                	jns    801448 <ltostr+0x2d>
	{
		neg = 1;
  801435:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80143c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801442:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801445:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801448:	8b 45 08             	mov    0x8(%ebp),%eax
  80144b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801450:	99                   	cltd   
  801451:	f7 f9                	idiv   %ecx
  801453:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801456:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801459:	8d 50 01             	lea    0x1(%eax),%edx
  80145c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80145f:	89 c2                	mov    %eax,%edx
  801461:	8b 45 0c             	mov    0xc(%ebp),%eax
  801464:	01 d0                	add    %edx,%eax
  801466:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801469:	83 c2 30             	add    $0x30,%edx
  80146c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80146e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801471:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801476:	f7 e9                	imul   %ecx
  801478:	c1 fa 02             	sar    $0x2,%edx
  80147b:	89 c8                	mov    %ecx,%eax
  80147d:	c1 f8 1f             	sar    $0x1f,%eax
  801480:	29 c2                	sub    %eax,%edx
  801482:	89 d0                	mov    %edx,%eax
  801484:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801487:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80148b:	75 bb                	jne    801448 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80148d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801494:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801497:	48                   	dec    %eax
  801498:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80149b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80149f:	74 3d                	je     8014de <ltostr+0xc3>
		start = 1 ;
  8014a1:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014a8:	eb 34                	jmp    8014de <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b0:	01 d0                	add    %edx,%eax
  8014b2:	8a 00                	mov    (%eax),%al
  8014b4:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bd:	01 c2                	add    %eax,%edx
  8014bf:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c5:	01 c8                	add    %ecx,%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014cb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d1:	01 c2                	add    %eax,%edx
  8014d3:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014d6:	88 02                	mov    %al,(%edx)
		start++ ;
  8014d8:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014db:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014e1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014e4:	7c c4                	jl     8014aa <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014e6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ec:	01 d0                	add    %edx,%eax
  8014ee:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014f1:	90                   	nop
  8014f2:	c9                   	leave  
  8014f3:	c3                   	ret    

008014f4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014f4:	55                   	push   %ebp
  8014f5:	89 e5                	mov    %esp,%ebp
  8014f7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014fa:	ff 75 08             	pushl  0x8(%ebp)
  8014fd:	e8 c4 f9 ff ff       	call   800ec6 <strlen>
  801502:	83 c4 04             	add    $0x4,%esp
  801505:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801508:	ff 75 0c             	pushl  0xc(%ebp)
  80150b:	e8 b6 f9 ff ff       	call   800ec6 <strlen>
  801510:	83 c4 04             	add    $0x4,%esp
  801513:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801516:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80151d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801524:	eb 17                	jmp    80153d <strcconcat+0x49>
		final[s] = str1[s] ;
  801526:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801529:	8b 45 10             	mov    0x10(%ebp),%eax
  80152c:	01 c2                	add    %eax,%edx
  80152e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801531:	8b 45 08             	mov    0x8(%ebp),%eax
  801534:	01 c8                	add    %ecx,%eax
  801536:	8a 00                	mov    (%eax),%al
  801538:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80153a:	ff 45 fc             	incl   -0x4(%ebp)
  80153d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801540:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801543:	7c e1                	jl     801526 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801545:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80154c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801553:	eb 1f                	jmp    801574 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801555:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801558:	8d 50 01             	lea    0x1(%eax),%edx
  80155b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80155e:	89 c2                	mov    %eax,%edx
  801560:	8b 45 10             	mov    0x10(%ebp),%eax
  801563:	01 c2                	add    %eax,%edx
  801565:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801568:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156b:	01 c8                	add    %ecx,%eax
  80156d:	8a 00                	mov    (%eax),%al
  80156f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801571:	ff 45 f8             	incl   -0x8(%ebp)
  801574:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801577:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80157a:	7c d9                	jl     801555 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80157c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157f:	8b 45 10             	mov    0x10(%ebp),%eax
  801582:	01 d0                	add    %edx,%eax
  801584:	c6 00 00             	movb   $0x0,(%eax)
}
  801587:	90                   	nop
  801588:	c9                   	leave  
  801589:	c3                   	ret    

0080158a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80158a:	55                   	push   %ebp
  80158b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80158d:	8b 45 14             	mov    0x14(%ebp),%eax
  801590:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801596:	8b 45 14             	mov    0x14(%ebp),%eax
  801599:	8b 00                	mov    (%eax),%eax
  80159b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a5:	01 d0                	add    %edx,%eax
  8015a7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015ad:	eb 0c                	jmp    8015bb <strsplit+0x31>
			*string++ = 0;
  8015af:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b2:	8d 50 01             	lea    0x1(%eax),%edx
  8015b5:	89 55 08             	mov    %edx,0x8(%ebp)
  8015b8:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015be:	8a 00                	mov    (%eax),%al
  8015c0:	84 c0                	test   %al,%al
  8015c2:	74 18                	je     8015dc <strsplit+0x52>
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	8a 00                	mov    (%eax),%al
  8015c9:	0f be c0             	movsbl %al,%eax
  8015cc:	50                   	push   %eax
  8015cd:	ff 75 0c             	pushl  0xc(%ebp)
  8015d0:	e8 83 fa ff ff       	call   801058 <strchr>
  8015d5:	83 c4 08             	add    $0x8,%esp
  8015d8:	85 c0                	test   %eax,%eax
  8015da:	75 d3                	jne    8015af <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015df:	8a 00                	mov    (%eax),%al
  8015e1:	84 c0                	test   %al,%al
  8015e3:	74 5a                	je     80163f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e8:	8b 00                	mov    (%eax),%eax
  8015ea:	83 f8 0f             	cmp    $0xf,%eax
  8015ed:	75 07                	jne    8015f6 <strsplit+0x6c>
		{
			return 0;
  8015ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8015f4:	eb 66                	jmp    80165c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f9:	8b 00                	mov    (%eax),%eax
  8015fb:	8d 48 01             	lea    0x1(%eax),%ecx
  8015fe:	8b 55 14             	mov    0x14(%ebp),%edx
  801601:	89 0a                	mov    %ecx,(%edx)
  801603:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80160a:	8b 45 10             	mov    0x10(%ebp),%eax
  80160d:	01 c2                	add    %eax,%edx
  80160f:	8b 45 08             	mov    0x8(%ebp),%eax
  801612:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801614:	eb 03                	jmp    801619 <strsplit+0x8f>
			string++;
  801616:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801619:	8b 45 08             	mov    0x8(%ebp),%eax
  80161c:	8a 00                	mov    (%eax),%al
  80161e:	84 c0                	test   %al,%al
  801620:	74 8b                	je     8015ad <strsplit+0x23>
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
  801625:	8a 00                	mov    (%eax),%al
  801627:	0f be c0             	movsbl %al,%eax
  80162a:	50                   	push   %eax
  80162b:	ff 75 0c             	pushl  0xc(%ebp)
  80162e:	e8 25 fa ff ff       	call   801058 <strchr>
  801633:	83 c4 08             	add    $0x8,%esp
  801636:	85 c0                	test   %eax,%eax
  801638:	74 dc                	je     801616 <strsplit+0x8c>
			string++;
	}
  80163a:	e9 6e ff ff ff       	jmp    8015ad <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80163f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801640:	8b 45 14             	mov    0x14(%ebp),%eax
  801643:	8b 00                	mov    (%eax),%eax
  801645:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80164c:	8b 45 10             	mov    0x10(%ebp),%eax
  80164f:	01 d0                	add    %edx,%eax
  801651:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801657:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
  801661:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801664:	8b 45 08             	mov    0x8(%ebp),%eax
  801667:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80166a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801671:	eb 4a                	jmp    8016bd <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801673:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801676:	8b 45 08             	mov    0x8(%ebp),%eax
  801679:	01 c2                	add    %eax,%edx
  80167b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80167e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801681:	01 c8                	add    %ecx,%eax
  801683:	8a 00                	mov    (%eax),%al
  801685:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801687:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80168a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80168d:	01 d0                	add    %edx,%eax
  80168f:	8a 00                	mov    (%eax),%al
  801691:	3c 40                	cmp    $0x40,%al
  801693:	7e 25                	jle    8016ba <str2lower+0x5c>
  801695:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801698:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169b:	01 d0                	add    %edx,%eax
  80169d:	8a 00                	mov    (%eax),%al
  80169f:	3c 5a                	cmp    $0x5a,%al
  8016a1:	7f 17                	jg     8016ba <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016a3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a9:	01 d0                	add    %edx,%eax
  8016ab:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b1:	01 ca                	add    %ecx,%edx
  8016b3:	8a 12                	mov    (%edx),%dl
  8016b5:	83 c2 20             	add    $0x20,%edx
  8016b8:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016ba:	ff 45 fc             	incl   -0x4(%ebp)
  8016bd:	ff 75 0c             	pushl  0xc(%ebp)
  8016c0:	e8 01 f8 ff ff       	call   800ec6 <strlen>
  8016c5:	83 c4 04             	add    $0x4,%esp
  8016c8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016cb:	7f a6                	jg     801673 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016d0:	c9                   	leave  
  8016d1:	c3                   	ret    

008016d2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016d2:	55                   	push   %ebp
  8016d3:	89 e5                	mov    %esp,%ebp
  8016d5:	57                   	push   %edi
  8016d6:	56                   	push   %esi
  8016d7:	53                   	push   %ebx
  8016d8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016e4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016e7:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016ea:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016ed:	cd 30                	int    $0x30
  8016ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016f5:	83 c4 10             	add    $0x10,%esp
  8016f8:	5b                   	pop    %ebx
  8016f9:	5e                   	pop    %esi
  8016fa:	5f                   	pop    %edi
  8016fb:	5d                   	pop    %ebp
  8016fc:	c3                   	ret    

008016fd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
  801700:	83 ec 04             	sub    $0x4,%esp
  801703:	8b 45 10             	mov    0x10(%ebp),%eax
  801706:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801709:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80170c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801710:	8b 45 08             	mov    0x8(%ebp),%eax
  801713:	6a 00                	push   $0x0
  801715:	51                   	push   %ecx
  801716:	52                   	push   %edx
  801717:	ff 75 0c             	pushl  0xc(%ebp)
  80171a:	50                   	push   %eax
  80171b:	6a 00                	push   $0x0
  80171d:	e8 b0 ff ff ff       	call   8016d2 <syscall>
  801722:	83 c4 18             	add    $0x18,%esp
}
  801725:	90                   	nop
  801726:	c9                   	leave  
  801727:	c3                   	ret    

00801728 <sys_cgetc>:

int
sys_cgetc(void)
{
  801728:	55                   	push   %ebp
  801729:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 02                	push   $0x2
  801737:	e8 96 ff ff ff       	call   8016d2 <syscall>
  80173c:	83 c4 18             	add    $0x18,%esp
}
  80173f:	c9                   	leave  
  801740:	c3                   	ret    

00801741 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801741:	55                   	push   %ebp
  801742:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	6a 00                	push   $0x0
  80174c:	6a 00                	push   $0x0
  80174e:	6a 03                	push   $0x3
  801750:	e8 7d ff ff ff       	call   8016d2 <syscall>
  801755:	83 c4 18             	add    $0x18,%esp
}
  801758:	90                   	nop
  801759:	c9                   	leave  
  80175a:	c3                   	ret    

0080175b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80175b:	55                   	push   %ebp
  80175c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	6a 00                	push   $0x0
  801768:	6a 04                	push   $0x4
  80176a:	e8 63 ff ff ff       	call   8016d2 <syscall>
  80176f:	83 c4 18             	add    $0x18,%esp
}
  801772:	90                   	nop
  801773:	c9                   	leave  
  801774:	c3                   	ret    

00801775 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801775:	55                   	push   %ebp
  801776:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801778:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177b:	8b 45 08             	mov    0x8(%ebp),%eax
  80177e:	6a 00                	push   $0x0
  801780:	6a 00                	push   $0x0
  801782:	6a 00                	push   $0x0
  801784:	52                   	push   %edx
  801785:	50                   	push   %eax
  801786:	6a 08                	push   $0x8
  801788:	e8 45 ff ff ff       	call   8016d2 <syscall>
  80178d:	83 c4 18             	add    $0x18,%esp
}
  801790:	c9                   	leave  
  801791:	c3                   	ret    

00801792 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801792:	55                   	push   %ebp
  801793:	89 e5                	mov    %esp,%ebp
  801795:	56                   	push   %esi
  801796:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801797:	8b 75 18             	mov    0x18(%ebp),%esi
  80179a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80179d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a6:	56                   	push   %esi
  8017a7:	53                   	push   %ebx
  8017a8:	51                   	push   %ecx
  8017a9:	52                   	push   %edx
  8017aa:	50                   	push   %eax
  8017ab:	6a 09                	push   $0x9
  8017ad:	e8 20 ff ff ff       	call   8016d2 <syscall>
  8017b2:	83 c4 18             	add    $0x18,%esp
}
  8017b5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017b8:	5b                   	pop    %ebx
  8017b9:	5e                   	pop    %esi
  8017ba:	5d                   	pop    %ebp
  8017bb:	c3                   	ret    

008017bc <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	ff 75 08             	pushl  0x8(%ebp)
  8017ca:	6a 0a                	push   $0xa
  8017cc:	e8 01 ff ff ff       	call   8016d2 <syscall>
  8017d1:	83 c4 18             	add    $0x18,%esp
}
  8017d4:	c9                   	leave  
  8017d5:	c3                   	ret    

008017d6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017d6:	55                   	push   %ebp
  8017d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	ff 75 0c             	pushl  0xc(%ebp)
  8017e2:	ff 75 08             	pushl  0x8(%ebp)
  8017e5:	6a 0b                	push   $0xb
  8017e7:	e8 e6 fe ff ff       	call   8016d2 <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 0c                	push   $0xc
  801800:	e8 cd fe ff ff       	call   8016d2 <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
}
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 0d                	push   $0xd
  801819:	e8 b4 fe ff ff       	call   8016d2 <syscall>
  80181e:	83 c4 18             	add    $0x18,%esp
}
  801821:	c9                   	leave  
  801822:	c3                   	ret    

00801823 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801823:	55                   	push   %ebp
  801824:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 0e                	push   $0xe
  801832:	e8 9b fe ff ff       	call   8016d2 <syscall>
  801837:	83 c4 18             	add    $0x18,%esp
}
  80183a:	c9                   	leave  
  80183b:	c3                   	ret    

0080183c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80183c:	55                   	push   %ebp
  80183d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 0f                	push   $0xf
  80184b:	e8 82 fe ff ff       	call   8016d2 <syscall>
  801850:	83 c4 18             	add    $0x18,%esp
}
  801853:	c9                   	leave  
  801854:	c3                   	ret    

00801855 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801855:	55                   	push   %ebp
  801856:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	ff 75 08             	pushl  0x8(%ebp)
  801863:	6a 10                	push   $0x10
  801865:	e8 68 fe ff ff       	call   8016d2 <syscall>
  80186a:	83 c4 18             	add    $0x18,%esp
}
  80186d:	c9                   	leave  
  80186e:	c3                   	ret    

0080186f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80186f:	55                   	push   %ebp
  801870:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 11                	push   $0x11
  80187e:	e8 4f fe ff ff       	call   8016d2 <syscall>
  801883:	83 c4 18             	add    $0x18,%esp
}
  801886:	90                   	nop
  801887:	c9                   	leave  
  801888:	c3                   	ret    

00801889 <sys_cputc>:

void
sys_cputc(const char c)
{
  801889:	55                   	push   %ebp
  80188a:	89 e5                	mov    %esp,%ebp
  80188c:	83 ec 04             	sub    $0x4,%esp
  80188f:	8b 45 08             	mov    0x8(%ebp),%eax
  801892:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801895:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 00                	push   $0x0
  80189f:	6a 00                	push   $0x0
  8018a1:	50                   	push   %eax
  8018a2:	6a 01                	push   $0x1
  8018a4:	e8 29 fe ff ff       	call   8016d2 <syscall>
  8018a9:	83 c4 18             	add    $0x18,%esp
}
  8018ac:	90                   	nop
  8018ad:	c9                   	leave  
  8018ae:	c3                   	ret    

008018af <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018af:	55                   	push   %ebp
  8018b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018b2:	6a 00                	push   $0x0
  8018b4:	6a 00                	push   $0x0
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 00                	push   $0x0
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 14                	push   $0x14
  8018be:	e8 0f fe ff ff       	call   8016d2 <syscall>
  8018c3:	83 c4 18             	add    $0x18,%esp
}
  8018c6:	90                   	nop
  8018c7:	c9                   	leave  
  8018c8:	c3                   	ret    

008018c9 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018c9:	55                   	push   %ebp
  8018ca:	89 e5                	mov    %esp,%ebp
  8018cc:	83 ec 04             	sub    $0x4,%esp
  8018cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018d5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018d8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018df:	6a 00                	push   $0x0
  8018e1:	51                   	push   %ecx
  8018e2:	52                   	push   %edx
  8018e3:	ff 75 0c             	pushl  0xc(%ebp)
  8018e6:	50                   	push   %eax
  8018e7:	6a 15                	push   $0x15
  8018e9:	e8 e4 fd ff ff       	call   8016d2 <syscall>
  8018ee:	83 c4 18             	add    $0x18,%esp
}
  8018f1:	c9                   	leave  
  8018f2:	c3                   	ret    

008018f3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018f3:	55                   	push   %ebp
  8018f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018f6:	8b 55 10             	mov    0x10(%ebp),%edx
  8018f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	52                   	push   %edx
  801901:	50                   	push   %eax
  801902:	ff 75 08             	pushl  0x8(%ebp)
  801905:	6a 16                	push   $0x16
  801907:	e8 c6 fd ff ff       	call   8016d2 <syscall>
  80190c:	83 c4 18             	add    $0x18,%esp
}
  80190f:	c9                   	leave  
  801910:	c3                   	ret    

00801911 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801911:	55                   	push   %ebp
  801912:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801914:	8b 55 0c             	mov    0xc(%ebp),%edx
  801917:	8b 45 08             	mov    0x8(%ebp),%eax
  80191a:	6a 00                	push   $0x0
  80191c:	6a 00                	push   $0x0
  80191e:	6a 00                	push   $0x0
  801920:	52                   	push   %edx
  801921:	50                   	push   %eax
  801922:	6a 17                	push   $0x17
  801924:	e8 a9 fd ff ff       	call   8016d2 <syscall>
  801929:	83 c4 18             	add    $0x18,%esp
}
  80192c:	c9                   	leave  
  80192d:	c3                   	ret    

0080192e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80192e:	55                   	push   %ebp
  80192f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801931:	8b 55 0c             	mov    0xc(%ebp),%edx
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	6a 00                	push   $0x0
  801939:	6a 00                	push   $0x0
  80193b:	6a 00                	push   $0x0
  80193d:	52                   	push   %edx
  80193e:	50                   	push   %eax
  80193f:	6a 18                	push   $0x18
  801941:	e8 8c fd ff ff       	call   8016d2 <syscall>
  801946:	83 c4 18             	add    $0x18,%esp
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80194e:	8b 45 08             	mov    0x8(%ebp),%eax
  801951:	6a 00                	push   $0x0
  801953:	ff 75 14             	pushl  0x14(%ebp)
  801956:	ff 75 10             	pushl  0x10(%ebp)
  801959:	ff 75 0c             	pushl  0xc(%ebp)
  80195c:	50                   	push   %eax
  80195d:	6a 19                	push   $0x19
  80195f:	e8 6e fd ff ff       	call   8016d2 <syscall>
  801964:	83 c4 18             	add    $0x18,%esp
}
  801967:	c9                   	leave  
  801968:	c3                   	ret    

00801969 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801969:	55                   	push   %ebp
  80196a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80196c:	8b 45 08             	mov    0x8(%ebp),%eax
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	50                   	push   %eax
  801978:	6a 1a                	push   $0x1a
  80197a:	e8 53 fd ff ff       	call   8016d2 <syscall>
  80197f:	83 c4 18             	add    $0x18,%esp
}
  801982:	90                   	nop
  801983:	c9                   	leave  
  801984:	c3                   	ret    

00801985 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801985:	55                   	push   %ebp
  801986:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801988:	8b 45 08             	mov    0x8(%ebp),%eax
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	50                   	push   %eax
  801994:	6a 1b                	push   $0x1b
  801996:	e8 37 fd ff ff       	call   8016d2 <syscall>
  80199b:	83 c4 18             	add    $0x18,%esp
}
  80199e:	c9                   	leave  
  80199f:	c3                   	ret    

008019a0 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019a0:	55                   	push   %ebp
  8019a1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019a3:	6a 00                	push   $0x0
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 05                	push   $0x5
  8019af:	e8 1e fd ff ff       	call   8016d2 <syscall>
  8019b4:	83 c4 18             	add    $0x18,%esp
}
  8019b7:	c9                   	leave  
  8019b8:	c3                   	ret    

008019b9 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019b9:	55                   	push   %ebp
  8019ba:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019bc:	6a 00                	push   $0x0
  8019be:	6a 00                	push   $0x0
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 06                	push   $0x6
  8019c8:	e8 05 fd ff ff       	call   8016d2 <syscall>
  8019cd:	83 c4 18             	add    $0x18,%esp
}
  8019d0:	c9                   	leave  
  8019d1:	c3                   	ret    

008019d2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019d2:	55                   	push   %ebp
  8019d3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019d5:	6a 00                	push   $0x0
  8019d7:	6a 00                	push   $0x0
  8019d9:	6a 00                	push   $0x0
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 07                	push   $0x7
  8019e1:	e8 ec fc ff ff       	call   8016d2 <syscall>
  8019e6:	83 c4 18             	add    $0x18,%esp
}
  8019e9:	c9                   	leave  
  8019ea:	c3                   	ret    

008019eb <sys_exit_env>:


void sys_exit_env(void)
{
  8019eb:	55                   	push   %ebp
  8019ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019ee:	6a 00                	push   $0x0
  8019f0:	6a 00                	push   $0x0
  8019f2:	6a 00                	push   $0x0
  8019f4:	6a 00                	push   $0x0
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 1c                	push   $0x1c
  8019fa:	e8 d3 fc ff ff       	call   8016d2 <syscall>
  8019ff:	83 c4 18             	add    $0x18,%esp
}
  801a02:	90                   	nop
  801a03:	c9                   	leave  
  801a04:	c3                   	ret    

00801a05 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a05:	55                   	push   %ebp
  801a06:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a08:	6a 00                	push   $0x0
  801a0a:	6a 00                	push   $0x0
  801a0c:	ff 75 10             	pushl  0x10(%ebp)
  801a0f:	ff 75 0c             	pushl  0xc(%ebp)
  801a12:	ff 75 08             	pushl  0x8(%ebp)
  801a15:	6a 13                	push   $0x13
  801a17:	e8 b6 fc ff ff       	call   8016d2 <syscall>
  801a1c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a1f:	90                   	nop
}
  801a20:	c9                   	leave  
  801a21:	c3                   	ret    

00801a22 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a22:	55                   	push   %ebp
  801a23:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a25:	6a 00                	push   $0x0
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 1e                	push   $0x1e
  801a31:	e8 9c fc ff ff       	call   8016d2 <syscall>
  801a36:	83 c4 18             	add    $0x18,%esp
}
  801a39:	c9                   	leave  
  801a3a:	c3                   	ret    

00801a3b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a3b:	55                   	push   %ebp
  801a3c:	89 e5                	mov    %esp,%ebp
  801a3e:	83 ec 04             	sub    $0x4,%esp
  801a41:	8b 45 08             	mov    0x8(%ebp),%eax
  801a44:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a47:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a4b:	6a 00                	push   $0x0
  801a4d:	6a 00                	push   $0x0
  801a4f:	6a 00                	push   $0x0
  801a51:	6a 00                	push   $0x0
  801a53:	50                   	push   %eax
  801a54:	6a 1f                	push   $0x1f
  801a56:	e8 77 fc ff ff       	call   8016d2 <syscall>
  801a5b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a5e:	90                   	nop
}
  801a5f:	c9                   	leave  
  801a60:	c3                   	ret    

00801a61 <rsttst>:
void rsttst()
{
  801a61:	55                   	push   %ebp
  801a62:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a64:	6a 00                	push   $0x0
  801a66:	6a 00                	push   $0x0
  801a68:	6a 00                	push   $0x0
  801a6a:	6a 00                	push   $0x0
  801a6c:	6a 00                	push   $0x0
  801a6e:	6a 21                	push   $0x21
  801a70:	e8 5d fc ff ff       	call   8016d2 <syscall>
  801a75:	83 c4 18             	add    $0x18,%esp
	return ;
  801a78:	90                   	nop
}
  801a79:	c9                   	leave  
  801a7a:	c3                   	ret    

00801a7b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a7b:	55                   	push   %ebp
  801a7c:	89 e5                	mov    %esp,%ebp
  801a7e:	83 ec 04             	sub    $0x4,%esp
  801a81:	8b 45 14             	mov    0x14(%ebp),%eax
  801a84:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a87:	8b 55 18             	mov    0x18(%ebp),%edx
  801a8a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a8e:	52                   	push   %edx
  801a8f:	50                   	push   %eax
  801a90:	ff 75 10             	pushl  0x10(%ebp)
  801a93:	ff 75 0c             	pushl  0xc(%ebp)
  801a96:	ff 75 08             	pushl  0x8(%ebp)
  801a99:	6a 20                	push   $0x20
  801a9b:	e8 32 fc ff ff       	call   8016d2 <syscall>
  801aa0:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa3:	90                   	nop
}
  801aa4:	c9                   	leave  
  801aa5:	c3                   	ret    

00801aa6 <chktst>:
void chktst(uint32 n)
{
  801aa6:	55                   	push   %ebp
  801aa7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801aa9:	6a 00                	push   $0x0
  801aab:	6a 00                	push   $0x0
  801aad:	6a 00                	push   $0x0
  801aaf:	6a 00                	push   $0x0
  801ab1:	ff 75 08             	pushl  0x8(%ebp)
  801ab4:	6a 22                	push   $0x22
  801ab6:	e8 17 fc ff ff       	call   8016d2 <syscall>
  801abb:	83 c4 18             	add    $0x18,%esp
	return ;
  801abe:	90                   	nop
}
  801abf:	c9                   	leave  
  801ac0:	c3                   	ret    

00801ac1 <inctst>:

void inctst()
{
  801ac1:	55                   	push   %ebp
  801ac2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ac4:	6a 00                	push   $0x0
  801ac6:	6a 00                	push   $0x0
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	6a 23                	push   $0x23
  801ad0:	e8 fd fb ff ff       	call   8016d2 <syscall>
  801ad5:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad8:	90                   	nop
}
  801ad9:	c9                   	leave  
  801ada:	c3                   	ret    

00801adb <gettst>:
uint32 gettst()
{
  801adb:	55                   	push   %ebp
  801adc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801ade:	6a 00                	push   $0x0
  801ae0:	6a 00                	push   $0x0
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 24                	push   $0x24
  801aea:	e8 e3 fb ff ff       	call   8016d2 <syscall>
  801aef:	83 c4 18             	add    $0x18,%esp
}
  801af2:	c9                   	leave  
  801af3:	c3                   	ret    

00801af4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801af4:	55                   	push   %ebp
  801af5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801af7:	6a 00                	push   $0x0
  801af9:	6a 00                	push   $0x0
  801afb:	6a 00                	push   $0x0
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 25                	push   $0x25
  801b03:	e8 ca fb ff ff       	call   8016d2 <syscall>
  801b08:	83 c4 18             	add    $0x18,%esp
  801b0b:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b10:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b15:	c9                   	leave  
  801b16:	c3                   	ret    

00801b17 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b17:	55                   	push   %ebp
  801b18:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1d:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b22:	6a 00                	push   $0x0
  801b24:	6a 00                	push   $0x0
  801b26:	6a 00                	push   $0x0
  801b28:	6a 00                	push   $0x0
  801b2a:	ff 75 08             	pushl  0x8(%ebp)
  801b2d:	6a 26                	push   $0x26
  801b2f:	e8 9e fb ff ff       	call   8016d2 <syscall>
  801b34:	83 c4 18             	add    $0x18,%esp
	return ;
  801b37:	90                   	nop
}
  801b38:	c9                   	leave  
  801b39:	c3                   	ret    

00801b3a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b3a:	55                   	push   %ebp
  801b3b:	89 e5                	mov    %esp,%ebp
  801b3d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b3e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b41:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b44:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b47:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4a:	6a 00                	push   $0x0
  801b4c:	53                   	push   %ebx
  801b4d:	51                   	push   %ecx
  801b4e:	52                   	push   %edx
  801b4f:	50                   	push   %eax
  801b50:	6a 27                	push   $0x27
  801b52:	e8 7b fb ff ff       	call   8016d2 <syscall>
  801b57:	83 c4 18             	add    $0x18,%esp
}
  801b5a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b5d:	c9                   	leave  
  801b5e:	c3                   	ret    

00801b5f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b5f:	55                   	push   %ebp
  801b60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b62:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b65:	8b 45 08             	mov    0x8(%ebp),%eax
  801b68:	6a 00                	push   $0x0
  801b6a:	6a 00                	push   $0x0
  801b6c:	6a 00                	push   $0x0
  801b6e:	52                   	push   %edx
  801b6f:	50                   	push   %eax
  801b70:	6a 28                	push   $0x28
  801b72:	e8 5b fb ff ff       	call   8016d2 <syscall>
  801b77:	83 c4 18             	add    $0x18,%esp
}
  801b7a:	c9                   	leave  
  801b7b:	c3                   	ret    

00801b7c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b7c:	55                   	push   %ebp
  801b7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b7f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b82:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b85:	8b 45 08             	mov    0x8(%ebp),%eax
  801b88:	6a 00                	push   $0x0
  801b8a:	51                   	push   %ecx
  801b8b:	ff 75 10             	pushl  0x10(%ebp)
  801b8e:	52                   	push   %edx
  801b8f:	50                   	push   %eax
  801b90:	6a 29                	push   $0x29
  801b92:	e8 3b fb ff ff       	call   8016d2 <syscall>
  801b97:	83 c4 18             	add    $0x18,%esp
}
  801b9a:	c9                   	leave  
  801b9b:	c3                   	ret    

00801b9c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b9c:	55                   	push   %ebp
  801b9d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b9f:	6a 00                	push   $0x0
  801ba1:	6a 00                	push   $0x0
  801ba3:	ff 75 10             	pushl  0x10(%ebp)
  801ba6:	ff 75 0c             	pushl  0xc(%ebp)
  801ba9:	ff 75 08             	pushl  0x8(%ebp)
  801bac:	6a 12                	push   $0x12
  801bae:	e8 1f fb ff ff       	call   8016d2 <syscall>
  801bb3:	83 c4 18             	add    $0x18,%esp
	return ;
  801bb6:	90                   	nop
}
  801bb7:	c9                   	leave  
  801bb8:	c3                   	ret    

00801bb9 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bb9:	55                   	push   %ebp
  801bba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bbc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 00                	push   $0x0
  801bc8:	52                   	push   %edx
  801bc9:	50                   	push   %eax
  801bca:	6a 2a                	push   $0x2a
  801bcc:	e8 01 fb ff ff       	call   8016d2 <syscall>
  801bd1:	83 c4 18             	add    $0x18,%esp
	return;
  801bd4:	90                   	nop
}
  801bd5:	c9                   	leave  
  801bd6:	c3                   	ret    

00801bd7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bd7:	55                   	push   %ebp
  801bd8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bda:	6a 00                	push   $0x0
  801bdc:	6a 00                	push   $0x0
  801bde:	6a 00                	push   $0x0
  801be0:	6a 00                	push   $0x0
  801be2:	6a 00                	push   $0x0
  801be4:	6a 2b                	push   $0x2b
  801be6:	e8 e7 fa ff ff       	call   8016d2 <syscall>
  801beb:	83 c4 18             	add    $0x18,%esp
}
  801bee:	c9                   	leave  
  801bef:	c3                   	ret    

00801bf0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bf0:	55                   	push   %ebp
  801bf1:	89 e5                	mov    %esp,%ebp
  801bf3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bf6:	83 ec 04             	sub    $0x4,%esp
  801bf9:	68 48 29 80 00       	push   $0x802948
  801bfe:	68 0a 01 00 00       	push   $0x10a
  801c03:	68 58 29 80 00       	push   $0x802958
  801c08:	e8 12 e9 ff ff       	call   80051f <_panic>

00801c0d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c0d:	55                   	push   %ebp
  801c0e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c10:	6a 00                	push   $0x0
  801c12:	6a 00                	push   $0x0
  801c14:	6a 00                	push   $0x0
  801c16:	ff 75 0c             	pushl  0xc(%ebp)
  801c19:	ff 75 08             	pushl  0x8(%ebp)
  801c1c:	6a 33                	push   $0x33
  801c1e:	e8 af fa ff ff       	call   8016d2 <syscall>
  801c23:	83 c4 18             	add    $0x18,%esp
	return;
  801c26:	90                   	nop
}
  801c27:	c9                   	leave  
  801c28:	c3                   	ret    

00801c29 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c29:	55                   	push   %ebp
  801c2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c2c:	6a 00                	push   $0x0
  801c2e:	6a 00                	push   $0x0
  801c30:	6a 00                	push   $0x0
  801c32:	ff 75 0c             	pushl  0xc(%ebp)
  801c35:	ff 75 08             	pushl  0x8(%ebp)
  801c38:	6a 34                	push   $0x34
  801c3a:	e8 93 fa ff ff       	call   8016d2 <syscall>
  801c3f:	83 c4 18             	add    $0x18,%esp
	return ;
  801c42:	90                   	nop
}
  801c43:	c9                   	leave  
  801c44:	c3                   	ret    

00801c45 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c45:	55                   	push   %ebp
  801c46:	89 e5                	mov    %esp,%ebp
  801c48:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c4b:	8b 55 08             	mov    0x8(%ebp),%edx
  801c4e:	89 d0                	mov    %edx,%eax
  801c50:	c1 e0 02             	shl    $0x2,%eax
  801c53:	01 d0                	add    %edx,%eax
  801c55:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c5c:	01 d0                	add    %edx,%eax
  801c5e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c65:	01 d0                	add    %edx,%eax
  801c67:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c6e:	01 d0                	add    %edx,%eax
  801c70:	c1 e0 04             	shl    $0x4,%eax
  801c73:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c76:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c7d:	0f 31                	rdtsc  
  801c7f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c82:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c85:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c88:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c8b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c8e:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c91:	eb 46                	jmp    801cd9 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c93:	0f 31                	rdtsc  
  801c95:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c98:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c9b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c9e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801ca1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801ca4:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801ca7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801caa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cad:	29 c2                	sub    %eax,%edx
  801caf:	89 d0                	mov    %edx,%eax
  801cb1:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801cb4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cba:	89 d1                	mov    %edx,%ecx
  801cbc:	29 c1                	sub    %eax,%ecx
  801cbe:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801cc1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc4:	39 c2                	cmp    %eax,%edx
  801cc6:	0f 97 c0             	seta   %al
  801cc9:	0f b6 c0             	movzbl %al,%eax
  801ccc:	29 c1                	sub    %eax,%ecx
  801cce:	89 c8                	mov    %ecx,%eax
  801cd0:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cd3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cd6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cd9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cdc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801cdf:	72 b2                	jb     801c93 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801ce1:	90                   	nop
  801ce2:	c9                   	leave  
  801ce3:	c3                   	ret    

00801ce4 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801ce4:	55                   	push   %ebp
  801ce5:	89 e5                	mov    %esp,%ebp
  801ce7:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801cea:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cf1:	eb 03                	jmp    801cf6 <busy_wait+0x12>
  801cf3:	ff 45 fc             	incl   -0x4(%ebp)
  801cf6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cf9:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cfc:	72 f5                	jb     801cf3 <busy_wait+0xf>
	return i;
  801cfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801d01:	c9                   	leave  
  801d02:	c3                   	ret    
  801d03:	90                   	nop

00801d04 <__udivdi3>:
  801d04:	55                   	push   %ebp
  801d05:	57                   	push   %edi
  801d06:	56                   	push   %esi
  801d07:	53                   	push   %ebx
  801d08:	83 ec 1c             	sub    $0x1c,%esp
  801d0b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d0f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d17:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d1b:	89 ca                	mov    %ecx,%edx
  801d1d:	89 f8                	mov    %edi,%eax
  801d1f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d23:	85 f6                	test   %esi,%esi
  801d25:	75 2d                	jne    801d54 <__udivdi3+0x50>
  801d27:	39 cf                	cmp    %ecx,%edi
  801d29:	77 65                	ja     801d90 <__udivdi3+0x8c>
  801d2b:	89 fd                	mov    %edi,%ebp
  801d2d:	85 ff                	test   %edi,%edi
  801d2f:	75 0b                	jne    801d3c <__udivdi3+0x38>
  801d31:	b8 01 00 00 00       	mov    $0x1,%eax
  801d36:	31 d2                	xor    %edx,%edx
  801d38:	f7 f7                	div    %edi
  801d3a:	89 c5                	mov    %eax,%ebp
  801d3c:	31 d2                	xor    %edx,%edx
  801d3e:	89 c8                	mov    %ecx,%eax
  801d40:	f7 f5                	div    %ebp
  801d42:	89 c1                	mov    %eax,%ecx
  801d44:	89 d8                	mov    %ebx,%eax
  801d46:	f7 f5                	div    %ebp
  801d48:	89 cf                	mov    %ecx,%edi
  801d4a:	89 fa                	mov    %edi,%edx
  801d4c:	83 c4 1c             	add    $0x1c,%esp
  801d4f:	5b                   	pop    %ebx
  801d50:	5e                   	pop    %esi
  801d51:	5f                   	pop    %edi
  801d52:	5d                   	pop    %ebp
  801d53:	c3                   	ret    
  801d54:	39 ce                	cmp    %ecx,%esi
  801d56:	77 28                	ja     801d80 <__udivdi3+0x7c>
  801d58:	0f bd fe             	bsr    %esi,%edi
  801d5b:	83 f7 1f             	xor    $0x1f,%edi
  801d5e:	75 40                	jne    801da0 <__udivdi3+0x9c>
  801d60:	39 ce                	cmp    %ecx,%esi
  801d62:	72 0a                	jb     801d6e <__udivdi3+0x6a>
  801d64:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d68:	0f 87 9e 00 00 00    	ja     801e0c <__udivdi3+0x108>
  801d6e:	b8 01 00 00 00       	mov    $0x1,%eax
  801d73:	89 fa                	mov    %edi,%edx
  801d75:	83 c4 1c             	add    $0x1c,%esp
  801d78:	5b                   	pop    %ebx
  801d79:	5e                   	pop    %esi
  801d7a:	5f                   	pop    %edi
  801d7b:	5d                   	pop    %ebp
  801d7c:	c3                   	ret    
  801d7d:	8d 76 00             	lea    0x0(%esi),%esi
  801d80:	31 ff                	xor    %edi,%edi
  801d82:	31 c0                	xor    %eax,%eax
  801d84:	89 fa                	mov    %edi,%edx
  801d86:	83 c4 1c             	add    $0x1c,%esp
  801d89:	5b                   	pop    %ebx
  801d8a:	5e                   	pop    %esi
  801d8b:	5f                   	pop    %edi
  801d8c:	5d                   	pop    %ebp
  801d8d:	c3                   	ret    
  801d8e:	66 90                	xchg   %ax,%ax
  801d90:	89 d8                	mov    %ebx,%eax
  801d92:	f7 f7                	div    %edi
  801d94:	31 ff                	xor    %edi,%edi
  801d96:	89 fa                	mov    %edi,%edx
  801d98:	83 c4 1c             	add    $0x1c,%esp
  801d9b:	5b                   	pop    %ebx
  801d9c:	5e                   	pop    %esi
  801d9d:	5f                   	pop    %edi
  801d9e:	5d                   	pop    %ebp
  801d9f:	c3                   	ret    
  801da0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801da5:	89 eb                	mov    %ebp,%ebx
  801da7:	29 fb                	sub    %edi,%ebx
  801da9:	89 f9                	mov    %edi,%ecx
  801dab:	d3 e6                	shl    %cl,%esi
  801dad:	89 c5                	mov    %eax,%ebp
  801daf:	88 d9                	mov    %bl,%cl
  801db1:	d3 ed                	shr    %cl,%ebp
  801db3:	89 e9                	mov    %ebp,%ecx
  801db5:	09 f1                	or     %esi,%ecx
  801db7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801dbb:	89 f9                	mov    %edi,%ecx
  801dbd:	d3 e0                	shl    %cl,%eax
  801dbf:	89 c5                	mov    %eax,%ebp
  801dc1:	89 d6                	mov    %edx,%esi
  801dc3:	88 d9                	mov    %bl,%cl
  801dc5:	d3 ee                	shr    %cl,%esi
  801dc7:	89 f9                	mov    %edi,%ecx
  801dc9:	d3 e2                	shl    %cl,%edx
  801dcb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dcf:	88 d9                	mov    %bl,%cl
  801dd1:	d3 e8                	shr    %cl,%eax
  801dd3:	09 c2                	or     %eax,%edx
  801dd5:	89 d0                	mov    %edx,%eax
  801dd7:	89 f2                	mov    %esi,%edx
  801dd9:	f7 74 24 0c          	divl   0xc(%esp)
  801ddd:	89 d6                	mov    %edx,%esi
  801ddf:	89 c3                	mov    %eax,%ebx
  801de1:	f7 e5                	mul    %ebp
  801de3:	39 d6                	cmp    %edx,%esi
  801de5:	72 19                	jb     801e00 <__udivdi3+0xfc>
  801de7:	74 0b                	je     801df4 <__udivdi3+0xf0>
  801de9:	89 d8                	mov    %ebx,%eax
  801deb:	31 ff                	xor    %edi,%edi
  801ded:	e9 58 ff ff ff       	jmp    801d4a <__udivdi3+0x46>
  801df2:	66 90                	xchg   %ax,%ax
  801df4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801df8:	89 f9                	mov    %edi,%ecx
  801dfa:	d3 e2                	shl    %cl,%edx
  801dfc:	39 c2                	cmp    %eax,%edx
  801dfe:	73 e9                	jae    801de9 <__udivdi3+0xe5>
  801e00:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e03:	31 ff                	xor    %edi,%edi
  801e05:	e9 40 ff ff ff       	jmp    801d4a <__udivdi3+0x46>
  801e0a:	66 90                	xchg   %ax,%ax
  801e0c:	31 c0                	xor    %eax,%eax
  801e0e:	e9 37 ff ff ff       	jmp    801d4a <__udivdi3+0x46>
  801e13:	90                   	nop

00801e14 <__umoddi3>:
  801e14:	55                   	push   %ebp
  801e15:	57                   	push   %edi
  801e16:	56                   	push   %esi
  801e17:	53                   	push   %ebx
  801e18:	83 ec 1c             	sub    $0x1c,%esp
  801e1b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e1f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e23:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e27:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e2b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e2f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e33:	89 f3                	mov    %esi,%ebx
  801e35:	89 fa                	mov    %edi,%edx
  801e37:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e3b:	89 34 24             	mov    %esi,(%esp)
  801e3e:	85 c0                	test   %eax,%eax
  801e40:	75 1a                	jne    801e5c <__umoddi3+0x48>
  801e42:	39 f7                	cmp    %esi,%edi
  801e44:	0f 86 a2 00 00 00    	jbe    801eec <__umoddi3+0xd8>
  801e4a:	89 c8                	mov    %ecx,%eax
  801e4c:	89 f2                	mov    %esi,%edx
  801e4e:	f7 f7                	div    %edi
  801e50:	89 d0                	mov    %edx,%eax
  801e52:	31 d2                	xor    %edx,%edx
  801e54:	83 c4 1c             	add    $0x1c,%esp
  801e57:	5b                   	pop    %ebx
  801e58:	5e                   	pop    %esi
  801e59:	5f                   	pop    %edi
  801e5a:	5d                   	pop    %ebp
  801e5b:	c3                   	ret    
  801e5c:	39 f0                	cmp    %esi,%eax
  801e5e:	0f 87 ac 00 00 00    	ja     801f10 <__umoddi3+0xfc>
  801e64:	0f bd e8             	bsr    %eax,%ebp
  801e67:	83 f5 1f             	xor    $0x1f,%ebp
  801e6a:	0f 84 ac 00 00 00    	je     801f1c <__umoddi3+0x108>
  801e70:	bf 20 00 00 00       	mov    $0x20,%edi
  801e75:	29 ef                	sub    %ebp,%edi
  801e77:	89 fe                	mov    %edi,%esi
  801e79:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e7d:	89 e9                	mov    %ebp,%ecx
  801e7f:	d3 e0                	shl    %cl,%eax
  801e81:	89 d7                	mov    %edx,%edi
  801e83:	89 f1                	mov    %esi,%ecx
  801e85:	d3 ef                	shr    %cl,%edi
  801e87:	09 c7                	or     %eax,%edi
  801e89:	89 e9                	mov    %ebp,%ecx
  801e8b:	d3 e2                	shl    %cl,%edx
  801e8d:	89 14 24             	mov    %edx,(%esp)
  801e90:	89 d8                	mov    %ebx,%eax
  801e92:	d3 e0                	shl    %cl,%eax
  801e94:	89 c2                	mov    %eax,%edx
  801e96:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e9a:	d3 e0                	shl    %cl,%eax
  801e9c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ea0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ea4:	89 f1                	mov    %esi,%ecx
  801ea6:	d3 e8                	shr    %cl,%eax
  801ea8:	09 d0                	or     %edx,%eax
  801eaa:	d3 eb                	shr    %cl,%ebx
  801eac:	89 da                	mov    %ebx,%edx
  801eae:	f7 f7                	div    %edi
  801eb0:	89 d3                	mov    %edx,%ebx
  801eb2:	f7 24 24             	mull   (%esp)
  801eb5:	89 c6                	mov    %eax,%esi
  801eb7:	89 d1                	mov    %edx,%ecx
  801eb9:	39 d3                	cmp    %edx,%ebx
  801ebb:	0f 82 87 00 00 00    	jb     801f48 <__umoddi3+0x134>
  801ec1:	0f 84 91 00 00 00    	je     801f58 <__umoddi3+0x144>
  801ec7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ecb:	29 f2                	sub    %esi,%edx
  801ecd:	19 cb                	sbb    %ecx,%ebx
  801ecf:	89 d8                	mov    %ebx,%eax
  801ed1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ed5:	d3 e0                	shl    %cl,%eax
  801ed7:	89 e9                	mov    %ebp,%ecx
  801ed9:	d3 ea                	shr    %cl,%edx
  801edb:	09 d0                	or     %edx,%eax
  801edd:	89 e9                	mov    %ebp,%ecx
  801edf:	d3 eb                	shr    %cl,%ebx
  801ee1:	89 da                	mov    %ebx,%edx
  801ee3:	83 c4 1c             	add    $0x1c,%esp
  801ee6:	5b                   	pop    %ebx
  801ee7:	5e                   	pop    %esi
  801ee8:	5f                   	pop    %edi
  801ee9:	5d                   	pop    %ebp
  801eea:	c3                   	ret    
  801eeb:	90                   	nop
  801eec:	89 fd                	mov    %edi,%ebp
  801eee:	85 ff                	test   %edi,%edi
  801ef0:	75 0b                	jne    801efd <__umoddi3+0xe9>
  801ef2:	b8 01 00 00 00       	mov    $0x1,%eax
  801ef7:	31 d2                	xor    %edx,%edx
  801ef9:	f7 f7                	div    %edi
  801efb:	89 c5                	mov    %eax,%ebp
  801efd:	89 f0                	mov    %esi,%eax
  801eff:	31 d2                	xor    %edx,%edx
  801f01:	f7 f5                	div    %ebp
  801f03:	89 c8                	mov    %ecx,%eax
  801f05:	f7 f5                	div    %ebp
  801f07:	89 d0                	mov    %edx,%eax
  801f09:	e9 44 ff ff ff       	jmp    801e52 <__umoddi3+0x3e>
  801f0e:	66 90                	xchg   %ax,%ax
  801f10:	89 c8                	mov    %ecx,%eax
  801f12:	89 f2                	mov    %esi,%edx
  801f14:	83 c4 1c             	add    $0x1c,%esp
  801f17:	5b                   	pop    %ebx
  801f18:	5e                   	pop    %esi
  801f19:	5f                   	pop    %edi
  801f1a:	5d                   	pop    %ebp
  801f1b:	c3                   	ret    
  801f1c:	3b 04 24             	cmp    (%esp),%eax
  801f1f:	72 06                	jb     801f27 <__umoddi3+0x113>
  801f21:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f25:	77 0f                	ja     801f36 <__umoddi3+0x122>
  801f27:	89 f2                	mov    %esi,%edx
  801f29:	29 f9                	sub    %edi,%ecx
  801f2b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f2f:	89 14 24             	mov    %edx,(%esp)
  801f32:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f36:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f3a:	8b 14 24             	mov    (%esp),%edx
  801f3d:	83 c4 1c             	add    $0x1c,%esp
  801f40:	5b                   	pop    %ebx
  801f41:	5e                   	pop    %esi
  801f42:	5f                   	pop    %edi
  801f43:	5d                   	pop    %ebp
  801f44:	c3                   	ret    
  801f45:	8d 76 00             	lea    0x0(%esi),%esi
  801f48:	2b 04 24             	sub    (%esp),%eax
  801f4b:	19 fa                	sbb    %edi,%edx
  801f4d:	89 d1                	mov    %edx,%ecx
  801f4f:	89 c6                	mov    %eax,%esi
  801f51:	e9 71 ff ff ff       	jmp    801ec7 <__umoddi3+0xb3>
  801f56:	66 90                	xchg   %ax,%ax
  801f58:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f5c:	72 ea                	jb     801f48 <__umoddi3+0x134>
  801f5e:	89 d9                	mov    %ebx,%ecx
  801f60:	e9 62 ff ff ff       	jmp    801ec7 <__umoddi3+0xb3>
