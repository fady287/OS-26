
obj/user/tst_chan_one_master:     file format elf32-i386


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
  800031:	e8 90 02 00 00       	call   8002c6 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#define __AUTOGRADE__ 1
extern volatile bool printStats;

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 3c 01 00 00    	sub    $0x13c,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	cprintf_colored(TEXT_yellow,"==============================================\n");
  80004e:	83 ec 08             	sub    $0x8,%esp
  800051:	68 a0 1f 80 00       	push   $0x801fa0
  800056:	6a 0e                	push   $0xe
  800058:	e8 e1 07 00 00       	call   80083e <cprintf_colored>
  80005d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 d0 1f 80 00       	push   $0x801fd0
  800068:	6a 0e                	push   $0xe
  80006a:	e8 cf 07 00 00       	call   80083e <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"==============================================\n");
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 a0 1f 80 00       	push   $0x801fa0
  80007a:	6a 0e                	push   $0xe
  80007c:	e8 bd 07 00 00       	call   80083e <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp

	int envID = sys_getenvid();
  800084:	e8 3b 19 00 00       	call   8019c4 <sys_getenvid>
  800089:	89 45 dc             	mov    %eax,-0x24(%ebp)
	char slavesCnt[10];
#if __AUTOGRADE__
	int numOfSlaves = 7 ;
  80008c:	c7 45 c8 07 00 00 00 	movl   $0x7,-0x38(%ebp)
	cprintf("Enter the number of Slave Programs: %d\n", numOfSlaves);
  800093:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	50                   	push   %eax
  80009a:	68 2c 20 80 00       	push   $0x80202c
  80009f:	e8 6d 07 00 00       	call   800811 <cprintf>
  8000a4:	83 c4 10             	add    $0x10,%esp
	readline("Enter the number of Slave Programs: ", slavesCnt);
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif

	//Save number of slaved to be checked later
	char cmd1[64] = "__NumOfSlaves@Set";
  8000a7:	8d 45 88             	lea    -0x78(%ebp),%eax
  8000aa:	bb b6 21 80 00       	mov    $0x8021b6,%ebx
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
  8000d5:	e8 03 1b 00 00       	call   801bdd <sys_utilities>
  8000da:	83 c4 10             	add    $0x10,%esp

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  8000dd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8000e4:	eb 68                	jmp    80014e <_main+0x116>
	{
		id = sys_create_env("tstChanOneSlave", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8000e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000eb:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  8000f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8000f6:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  8000fc:	a1 20 30 80 00       	mov    0x803020,%eax
  800101:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800107:	51                   	push   %ecx
  800108:	52                   	push   %edx
  800109:	50                   	push   %eax
  80010a:	68 54 20 80 00       	push   $0x802054
  80010f:	e8 5b 18 00 00       	call   80196f <sys_create_env>
  800114:	83 c4 10             	add    $0x10,%esp
  800117:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  80011a:	83 7d d8 ee          	cmpl   $0xffffffee,-0x28(%ebp)
  80011e:	75 1d                	jne    80013d <_main+0x105>
		{
			cprintf_colored(TEXT_TESTERR_CLR, "\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  800120:	83 ec 04             	sub    $0x4,%esp
  800123:	ff 75 e4             	pushl  -0x1c(%ebp)
  800126:	68 64 20 80 00       	push   $0x802064
  80012b:	6a 0c                	push   $0xc
  80012d:	e8 0c 07 00 00       	call   80083e <cprintf_colored>
  800132:	83 c4 10             	add    $0x10,%esp
			numOfSlaves = i;
  800135:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800138:	89 45 c8             	mov    %eax,-0x38(%ebp)
			break;
  80013b:	eb 19                	jmp    800156 <_main+0x11e>
		}
		sys_run_env(id);
  80013d:	83 ec 0c             	sub    $0xc,%esp
  800140:	ff 75 d8             	pushl  -0x28(%ebp)
  800143:	e8 45 18 00 00       	call   80198d <sys_run_env>
  800148:	83 c4 10             	add    $0x10,%esp
	char cmd1[64] = "__NumOfSlaves@Set";
	sys_utilities(cmd1, (uint32)(&numOfSlaves));

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  80014b:	ff 45 e4             	incl   -0x1c(%ebp)
  80014e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800151:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  800154:	7c 90                	jl     8000e6 <_main+0xae>
		}
		sys_run_env(id);
	}

	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
  800156:	c7 45 84 00 00 00 00 	movl   $0x0,-0x7c(%ebp)
	char cmd2[64] = "__GetChanQueueSize__";
  80015d:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800163:	bb f6 21 80 00       	mov    $0x8021f6,%ebx
  800168:	ba 15 00 00 00       	mov    $0x15,%edx
  80016d:	89 c7                	mov    %eax,%edi
  80016f:	89 de                	mov    %ebx,%esi
  800171:	89 d1                	mov    %edx,%ecx
  800173:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800175:	8d 95 59 ff ff ff    	lea    -0xa7(%ebp),%edx
  80017b:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800180:	b0 00                	mov    $0x0,%al
  800182:	89 d7                	mov    %edx,%edi
  800184:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
  800186:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800189:	83 ec 08             	sub    $0x8,%esp
  80018c:	50                   	push   %eax
  80018d:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800193:	50                   	push   %eax
  800194:	e8 44 1a 00 00       	call   801bdd <sys_utilities>
  800199:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  80019c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (numOfBlockedProcesses != numOfSlaves)
  8001a3:	eb 76                	jmp    80021b <_main+0x1e3>
	{
		env_sleep(5000);
  8001a5:	83 ec 0c             	sub    $0xc,%esp
  8001a8:	68 88 13 00 00       	push   $0x1388
  8001ad:	e8 b7 1a 00 00       	call   801c69 <env_sleep>
  8001b2:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  8001b5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001b8:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  8001bb:	75 1c                	jne    8001d9 <_main+0x1a1>
		{
			panic("%~test channels failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves, numOfBlockedProcesses);
  8001bd:	8b 55 84             	mov    -0x7c(%ebp),%edx
  8001c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001c3:	83 ec 0c             	sub    $0xc,%esp
  8001c6:	52                   	push   %edx
  8001c7:	50                   	push   %eax
  8001c8:	68 bc 20 80 00       	push   $0x8020bc
  8001cd:	6a 36                	push   $0x36
  8001cf:	68 15 21 80 00       	push   $0x802115
  8001d4:	e8 6a 03 00 00       	call   800543 <_panic>
		}
		char cmd3[64] = "__GetChanQueueSize__";
  8001d9:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  8001df:	bb f6 21 80 00       	mov    $0x8021f6,%ebx
  8001e4:	ba 15 00 00 00       	mov    $0x15,%edx
  8001e9:	89 c7                	mov    %eax,%edi
  8001eb:	89 de                	mov    %ebx,%esi
  8001ed:	89 d1                	mov    %edx,%ecx
  8001ef:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001f1:	8d 95 d9 fe ff ff    	lea    -0x127(%ebp),%edx
  8001f7:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  8001fc:	b0 00                	mov    $0x0,%al
  8001fe:	89 d7                	mov    %edx,%edi
  800200:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
  800202:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	50                   	push   %eax
  800209:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  80020f:	50                   	push   %eax
  800210:	e8 c8 19 00 00       	call   801bdd <sys_utilities>
  800215:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  800218:	ff 45 e0             	incl   -0x20(%ebp)
	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
	char cmd2[64] = "__GetChanQueueSize__";
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
	int cnt = 0;
	while (numOfBlockedProcesses != numOfSlaves)
  80021b:	8b 55 84             	mov    -0x7c(%ebp),%edx
  80021e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800221:	39 c2                	cmp    %eax,%edx
  800223:	75 80                	jne    8001a5 <_main+0x16d>
		char cmd3[64] = "__GetChanQueueSize__";
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
		cnt++ ;
	}

	rsttst();
  800225:	e8 5b 18 00 00       	call   801a85 <rsttst>

	//Wakeup one
	char cmd4[64] = "__WakeupOne__";
  80022a:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  800230:	bb 36 22 80 00       	mov    $0x802236,%ebx
  800235:	ba 0e 00 00 00       	mov    $0xe,%edx
  80023a:	89 c7                	mov    %eax,%edi
  80023c:	89 de                	mov    %ebx,%esi
  80023e:	89 d1                	mov    %edx,%ecx
  800240:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800242:	8d 95 12 ff ff ff    	lea    -0xee(%ebp),%edx
  800248:	b9 32 00 00 00       	mov    $0x32,%ecx
  80024d:	b0 00                	mov    $0x0,%al
  80024f:	89 d7                	mov    %edx,%edi
  800251:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd4, 0);
  800253:	83 ec 08             	sub    $0x8,%esp
  800256:	6a 00                	push   $0x0
  800258:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  80025e:	50                   	push   %eax
  80025f:	e8 79 19 00 00       	call   801bdd <sys_utilities>
  800264:	83 c4 10             	add    $0x10,%esp

	//Wait until all slave finished
	cnt = 0;
  800267:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (gettst() != numOfSlaves)
  80026e:	eb 2f                	jmp    80029f <_main+0x267>
	{
		env_sleep(10000);
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 10 27 00 00       	push   $0x2710
  800278:	e8 ec 19 00 00       	call   801c69 <env_sleep>
  80027d:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  800280:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800283:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  800286:	75 14                	jne    80029c <_main+0x264>
		{
			panic("%~test channels failed! not all slaves finished");
  800288:	83 ec 04             	sub    $0x4,%esp
  80028b:	68 30 21 80 00       	push   $0x802130
  800290:	6a 4a                	push   $0x4a
  800292:	68 15 21 80 00       	push   $0x802115
  800297:	e8 a7 02 00 00       	call   800543 <_panic>
		}
		cnt++ ;
  80029c:	ff 45 e0             	incl   -0x20(%ebp)
	char cmd4[64] = "__WakeupOne__";
	sys_utilities(cmd4, 0);

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves)
  80029f:	e8 5b 18 00 00       	call   801aff <gettst>
  8002a4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8002a7:	39 d0                	cmp    %edx,%eax
  8002a9:	75 c5                	jne    800270 <_main+0x238>
			panic("%~test channels failed! not all slaves finished");
		}
		cnt++ ;
	}

	cprintf_colored(TEXT_light_green, "%~\n\nCongratulations!! Test of Channel (sleep & wakeup ONE) completed successfully!!\n\n");
  8002ab:	83 ec 08             	sub    $0x8,%esp
  8002ae:	68 60 21 80 00       	push   $0x802160
  8002b3:	6a 0a                	push   $0xa
  8002b5:	e8 84 05 00 00       	call   80083e <cprintf_colored>
  8002ba:	83 c4 10             	add    $0x10,%esp

	return;
  8002bd:	90                   	nop
}
  8002be:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002c1:	5b                   	pop    %ebx
  8002c2:	5e                   	pop    %esi
  8002c3:	5f                   	pop    %edi
  8002c4:	5d                   	pop    %ebp
  8002c5:	c3                   	ret    

008002c6 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002c6:	55                   	push   %ebp
  8002c7:	89 e5                	mov    %esp,%ebp
  8002c9:	57                   	push   %edi
  8002ca:	56                   	push   %esi
  8002cb:	53                   	push   %ebx
  8002cc:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002d2:	e8 06 17 00 00       	call   8019dd <sys_getenvindex>
  8002d7:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002da:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002dd:	89 d0                	mov    %edx,%eax
  8002df:	c1 e0 03             	shl    $0x3,%eax
  8002e2:	01 d0                	add    %edx,%eax
  8002e4:	c1 e0 07             	shl    $0x7,%eax
  8002e7:	01 d0                	add    %edx,%eax
  8002e9:	c1 e0 02             	shl    $0x2,%eax
  8002ec:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002f1:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002fb:	8a 40 18             	mov    0x18(%eax),%al
  8002fe:	84 c0                	test   %al,%al
  800300:	74 0d                	je     80030f <libmain+0x49>
		binaryname = myEnv->prog_name;
  800302:	a1 20 30 80 00       	mov    0x803020,%eax
  800307:	83 c0 18             	add    $0x18,%eax
  80030a:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80030f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800313:	7e 0a                	jle    80031f <libmain+0x59>
		binaryname = argv[0];
  800315:	8b 45 0c             	mov    0xc(%ebp),%eax
  800318:	8b 00                	mov    (%eax),%eax
  80031a:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80031f:	83 ec 08             	sub    $0x8,%esp
  800322:	ff 75 0c             	pushl  0xc(%ebp)
  800325:	ff 75 08             	pushl  0x8(%ebp)
  800328:	e8 0b fd ff ff       	call   800038 <_main>
  80032d:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800330:	a1 00 30 80 00       	mov    0x803000,%eax
  800335:	85 c0                	test   %eax,%eax
  800337:	0f 84 d4 01 00 00    	je     800511 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80033d:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800343:	bb f3 23 80 00       	mov    $0x8023f3,%ebx
  800348:	ba 0e 00 00 00       	mov    $0xe,%edx
  80034d:	89 c7                	mov    %eax,%edi
  80034f:	89 de                	mov    %ebx,%esi
  800351:	89 d1                	mov    %edx,%ecx
  800353:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800355:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80035b:	b9 56 00 00 00       	mov    $0x56,%ecx
  800360:	b0 00                	mov    $0x0,%al
  800362:	89 d7                	mov    %edx,%edi
  800364:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800366:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80036d:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800370:	83 ec 08             	sub    $0x8,%esp
  800373:	50                   	push   %eax
  800374:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80037a:	50                   	push   %eax
  80037b:	e8 5d 18 00 00       	call   801bdd <sys_utilities>
  800380:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800383:	e8 dd 13 00 00       	call   801765 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800388:	83 ec 0c             	sub    $0xc,%esp
  80038b:	68 90 22 80 00       	push   $0x802290
  800390:	e8 7c 04 00 00       	call   800811 <cprintf>
  800395:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800398:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80039b:	85 c0                	test   %eax,%eax
  80039d:	74 58                	je     8003f7 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80039f:	e8 57 18 00 00       	call   801bfb <sys_get_optimal_num_faults>
  8003a4:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003a7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003ad:	bb 57 24 80 00       	mov    $0x802457,%ebx
  8003b2:	ba 11 00 00 00       	mov    $0x11,%edx
  8003b7:	89 c7                	mov    %eax,%edi
  8003b9:	89 de                	mov    %ebx,%esi
  8003bb:	89 d1                	mov    %edx,%ecx
  8003bd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003bf:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003c2:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003c7:	b0 00                	mov    $0x0,%al
  8003c9:	89 d7                	mov    %edx,%edi
  8003cb:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003cd:	83 ec 08             	sub    $0x8,%esp
  8003d0:	ff 75 dc             	pushl  -0x24(%ebp)
  8003d3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003d9:	50                   	push   %eax
  8003da:	e8 fe 17 00 00       	call   801bdd <sys_utilities>
  8003df:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003e2:	83 ec 08             	sub    $0x8,%esp
  8003e5:	ff 75 dc             	pushl  -0x24(%ebp)
  8003e8:	68 b8 22 80 00       	push   $0x8022b8
  8003ed:	e8 1f 04 00 00       	call   800811 <cprintf>
  8003f2:	83 c4 10             	add    $0x10,%esp
  8003f5:	eb 59                	jmp    800450 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003f7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003fc:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800402:	a1 20 30 80 00       	mov    0x803020,%eax
  800407:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80040d:	83 ec 04             	sub    $0x4,%esp
  800410:	52                   	push   %edx
  800411:	50                   	push   %eax
  800412:	68 dc 22 80 00       	push   $0x8022dc
  800417:	e8 f5 03 00 00       	call   800811 <cprintf>
  80041c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80041f:	a1 20 30 80 00       	mov    0x803020,%eax
  800424:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80042a:	a1 20 30 80 00       	mov    0x803020,%eax
  80042f:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800435:	a1 20 30 80 00       	mov    0x803020,%eax
  80043a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800440:	51                   	push   %ecx
  800441:	52                   	push   %edx
  800442:	50                   	push   %eax
  800443:	68 08 23 80 00       	push   $0x802308
  800448:	e8 c4 03 00 00       	call   800811 <cprintf>
  80044d:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800450:	a1 20 30 80 00       	mov    0x803020,%eax
  800455:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80045b:	83 ec 08             	sub    $0x8,%esp
  80045e:	50                   	push   %eax
  80045f:	68 65 23 80 00       	push   $0x802365
  800464:	e8 a8 03 00 00       	call   800811 <cprintf>
  800469:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80046c:	83 ec 0c             	sub    $0xc,%esp
  80046f:	68 7e 23 80 00       	push   $0x80237e
  800474:	e8 98 03 00 00       	call   800811 <cprintf>
  800479:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80047c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800483:	eb 29                	jmp    8004ae <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800485:	a1 20 30 80 00       	mov    0x803020,%eax
  80048a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80048d:	81 c2 74 04 00 00    	add    $0x474,%edx
  800493:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800497:	83 ec 04             	sub    $0x4,%esp
  80049a:	50                   	push   %eax
  80049b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80049e:	68 9a 23 80 00       	push   $0x80239a
  8004a3:	e8 69 03 00 00       	call   800811 <cprintf>
  8004a8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ab:	ff 45 e4             	incl   -0x1c(%ebp)
  8004ae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004b2:	7e d1                	jle    800485 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004b4:	83 ec 0c             	sub    $0xc,%esp
  8004b7:	68 a9 23 80 00       	push   $0x8023a9
  8004bc:	e8 50 03 00 00       	call   800811 <cprintf>
  8004c1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004c4:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c9:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004cf:	83 ec 08             	sub    $0x8,%esp
  8004d2:	50                   	push   %eax
  8004d3:	68 b0 23 80 00       	push   $0x8023b0
  8004d8:	e8 34 03 00 00       	call   800811 <cprintf>
  8004dd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8004e5:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004eb:	83 ec 08             	sub    $0x8,%esp
  8004ee:	50                   	push   %eax
  8004ef:	68 d0 23 80 00       	push   $0x8023d0
  8004f4:	e8 18 03 00 00       	call   800811 <cprintf>
  8004f9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004fc:	83 ec 0c             	sub    $0xc,%esp
  8004ff:	68 90 22 80 00       	push   $0x802290
  800504:	e8 08 03 00 00       	call   800811 <cprintf>
  800509:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80050c:	e8 6e 12 00 00       	call   80177f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800511:	e8 1f 00 00 00       	call   800535 <exit>
}
  800516:	90                   	nop
  800517:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80051a:	5b                   	pop    %ebx
  80051b:	5e                   	pop    %esi
  80051c:	5f                   	pop    %edi
  80051d:	5d                   	pop    %ebp
  80051e:	c3                   	ret    

0080051f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800525:	83 ec 0c             	sub    $0xc,%esp
  800528:	6a 00                	push   $0x0
  80052a:	e8 7a 14 00 00       	call   8019a9 <sys_destroy_env>
  80052f:	83 c4 10             	add    $0x10,%esp
}
  800532:	90                   	nop
  800533:	c9                   	leave  
  800534:	c3                   	ret    

00800535 <exit>:

void
exit(void)
{
  800535:	55                   	push   %ebp
  800536:	89 e5                	mov    %esp,%ebp
  800538:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80053b:	e8 cf 14 00 00       	call   801a0f <sys_exit_env>
}
  800540:	90                   	nop
  800541:	c9                   	leave  
  800542:	c3                   	ret    

00800543 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800543:	55                   	push   %ebp
  800544:	89 e5                	mov    %esp,%ebp
  800546:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800549:	8d 45 10             	lea    0x10(%ebp),%eax
  80054c:	83 c0 04             	add    $0x4,%eax
  80054f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800552:	a1 28 31 80 00       	mov    0x803128,%eax
  800557:	85 c0                	test   %eax,%eax
  800559:	74 16                	je     800571 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80055b:	a1 28 31 80 00       	mov    0x803128,%eax
  800560:	83 ec 08             	sub    $0x8,%esp
  800563:	50                   	push   %eax
  800564:	68 bc 24 80 00       	push   $0x8024bc
  800569:	e8 a3 02 00 00       	call   800811 <cprintf>
  80056e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800571:	a1 04 30 80 00       	mov    0x803004,%eax
  800576:	83 ec 0c             	sub    $0xc,%esp
  800579:	ff 75 0c             	pushl  0xc(%ebp)
  80057c:	ff 75 08             	pushl  0x8(%ebp)
  80057f:	50                   	push   %eax
  800580:	68 c4 24 80 00       	push   $0x8024c4
  800585:	6a 74                	push   $0x74
  800587:	e8 b2 02 00 00       	call   80083e <cprintf_colored>
  80058c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80058f:	8b 45 10             	mov    0x10(%ebp),%eax
  800592:	83 ec 08             	sub    $0x8,%esp
  800595:	ff 75 f4             	pushl  -0xc(%ebp)
  800598:	50                   	push   %eax
  800599:	e8 04 02 00 00       	call   8007a2 <vcprintf>
  80059e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005a1:	83 ec 08             	sub    $0x8,%esp
  8005a4:	6a 00                	push   $0x0
  8005a6:	68 ec 24 80 00       	push   $0x8024ec
  8005ab:	e8 f2 01 00 00       	call   8007a2 <vcprintf>
  8005b0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005b3:	e8 7d ff ff ff       	call   800535 <exit>

	// should not return here
	while (1) ;
  8005b8:	eb fe                	jmp    8005b8 <_panic+0x75>

008005ba <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005ba:	55                   	push   %ebp
  8005bb:	89 e5                	mov    %esp,%ebp
  8005bd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8005c5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ce:	39 c2                	cmp    %eax,%edx
  8005d0:	74 14                	je     8005e6 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005d2:	83 ec 04             	sub    $0x4,%esp
  8005d5:	68 f0 24 80 00       	push   $0x8024f0
  8005da:	6a 26                	push   $0x26
  8005dc:	68 3c 25 80 00       	push   $0x80253c
  8005e1:	e8 5d ff ff ff       	call   800543 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005e6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005ed:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005f4:	e9 c5 00 00 00       	jmp    8006be <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	01 d0                	add    %edx,%eax
  800608:	8b 00                	mov    (%eax),%eax
  80060a:	85 c0                	test   %eax,%eax
  80060c:	75 08                	jne    800616 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80060e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800611:	e9 a5 00 00 00       	jmp    8006bb <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800616:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80061d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800624:	eb 69                	jmp    80068f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800626:	a1 20 30 80 00       	mov    0x803020,%eax
  80062b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800631:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800634:	89 d0                	mov    %edx,%eax
  800636:	01 c0                	add    %eax,%eax
  800638:	01 d0                	add    %edx,%eax
  80063a:	c1 e0 03             	shl    $0x3,%eax
  80063d:	01 c8                	add    %ecx,%eax
  80063f:	8a 40 04             	mov    0x4(%eax),%al
  800642:	84 c0                	test   %al,%al
  800644:	75 46                	jne    80068c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800646:	a1 20 30 80 00       	mov    0x803020,%eax
  80064b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800651:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800654:	89 d0                	mov    %edx,%eax
  800656:	01 c0                	add    %eax,%eax
  800658:	01 d0                	add    %edx,%eax
  80065a:	c1 e0 03             	shl    $0x3,%eax
  80065d:	01 c8                	add    %ecx,%eax
  80065f:	8b 00                	mov    (%eax),%eax
  800661:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800664:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800667:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80066c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80066e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800671:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800678:	8b 45 08             	mov    0x8(%ebp),%eax
  80067b:	01 c8                	add    %ecx,%eax
  80067d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80067f:	39 c2                	cmp    %eax,%edx
  800681:	75 09                	jne    80068c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800683:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80068a:	eb 15                	jmp    8006a1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068c:	ff 45 e8             	incl   -0x18(%ebp)
  80068f:	a1 20 30 80 00       	mov    0x803020,%eax
  800694:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80069a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80069d:	39 c2                	cmp    %eax,%edx
  80069f:	77 85                	ja     800626 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006a1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006a5:	75 14                	jne    8006bb <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006a7:	83 ec 04             	sub    $0x4,%esp
  8006aa:	68 48 25 80 00       	push   $0x802548
  8006af:	6a 3a                	push   $0x3a
  8006b1:	68 3c 25 80 00       	push   $0x80253c
  8006b6:	e8 88 fe ff ff       	call   800543 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006bb:	ff 45 f0             	incl   -0x10(%ebp)
  8006be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006c4:	0f 8c 2f ff ff ff    	jl     8005f9 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006d8:	eb 26                	jmp    800700 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006da:	a1 20 30 80 00       	mov    0x803020,%eax
  8006df:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006e5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006e8:	89 d0                	mov    %edx,%eax
  8006ea:	01 c0                	add    %eax,%eax
  8006ec:	01 d0                	add    %edx,%eax
  8006ee:	c1 e0 03             	shl    $0x3,%eax
  8006f1:	01 c8                	add    %ecx,%eax
  8006f3:	8a 40 04             	mov    0x4(%eax),%al
  8006f6:	3c 01                	cmp    $0x1,%al
  8006f8:	75 03                	jne    8006fd <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006fa:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006fd:	ff 45 e0             	incl   -0x20(%ebp)
  800700:	a1 20 30 80 00       	mov    0x803020,%eax
  800705:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80070b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80070e:	39 c2                	cmp    %eax,%edx
  800710:	77 c8                	ja     8006da <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800712:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800715:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800718:	74 14                	je     80072e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80071a:	83 ec 04             	sub    $0x4,%esp
  80071d:	68 9c 25 80 00       	push   $0x80259c
  800722:	6a 44                	push   $0x44
  800724:	68 3c 25 80 00       	push   $0x80253c
  800729:	e8 15 fe ff ff       	call   800543 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80072e:	90                   	nop
  80072f:	c9                   	leave  
  800730:	c3                   	ret    

00800731 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
  800734:	53                   	push   %ebx
  800735:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800738:	8b 45 0c             	mov    0xc(%ebp),%eax
  80073b:	8b 00                	mov    (%eax),%eax
  80073d:	8d 48 01             	lea    0x1(%eax),%ecx
  800740:	8b 55 0c             	mov    0xc(%ebp),%edx
  800743:	89 0a                	mov    %ecx,(%edx)
  800745:	8b 55 08             	mov    0x8(%ebp),%edx
  800748:	88 d1                	mov    %dl,%cl
  80074a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80074d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800751:	8b 45 0c             	mov    0xc(%ebp),%eax
  800754:	8b 00                	mov    (%eax),%eax
  800756:	3d ff 00 00 00       	cmp    $0xff,%eax
  80075b:	75 30                	jne    80078d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80075d:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800763:	a0 40 30 80 00       	mov    0x803040,%al
  800768:	0f b6 c0             	movzbl %al,%eax
  80076b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80076e:	8b 09                	mov    (%ecx),%ecx
  800770:	89 cb                	mov    %ecx,%ebx
  800772:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800775:	83 c1 08             	add    $0x8,%ecx
  800778:	52                   	push   %edx
  800779:	50                   	push   %eax
  80077a:	53                   	push   %ebx
  80077b:	51                   	push   %ecx
  80077c:	e8 a0 0f 00 00       	call   801721 <sys_cputs>
  800781:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800784:	8b 45 0c             	mov    0xc(%ebp),%eax
  800787:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80078d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800790:	8b 40 04             	mov    0x4(%eax),%eax
  800793:	8d 50 01             	lea    0x1(%eax),%edx
  800796:	8b 45 0c             	mov    0xc(%ebp),%eax
  800799:	89 50 04             	mov    %edx,0x4(%eax)
}
  80079c:	90                   	nop
  80079d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007a0:	c9                   	leave  
  8007a1:	c3                   	ret    

008007a2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007a2:	55                   	push   %ebp
  8007a3:	89 e5                	mov    %esp,%ebp
  8007a5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007ab:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007b2:	00 00 00 
	b.cnt = 0;
  8007b5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007bc:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007bf:	ff 75 0c             	pushl  0xc(%ebp)
  8007c2:	ff 75 08             	pushl  0x8(%ebp)
  8007c5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007cb:	50                   	push   %eax
  8007cc:	68 31 07 80 00       	push   $0x800731
  8007d1:	e8 5a 02 00 00       	call   800a30 <vprintfmt>
  8007d6:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007d9:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007df:	a0 40 30 80 00       	mov    0x803040,%al
  8007e4:	0f b6 c0             	movzbl %al,%eax
  8007e7:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007ed:	52                   	push   %edx
  8007ee:	50                   	push   %eax
  8007ef:	51                   	push   %ecx
  8007f0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007f6:	83 c0 08             	add    $0x8,%eax
  8007f9:	50                   	push   %eax
  8007fa:	e8 22 0f 00 00       	call   801721 <sys_cputs>
  8007ff:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800802:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800809:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80080f:	c9                   	leave  
  800810:	c3                   	ret    

00800811 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800811:	55                   	push   %ebp
  800812:	89 e5                	mov    %esp,%ebp
  800814:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800817:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80081e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800821:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800824:	8b 45 08             	mov    0x8(%ebp),%eax
  800827:	83 ec 08             	sub    $0x8,%esp
  80082a:	ff 75 f4             	pushl  -0xc(%ebp)
  80082d:	50                   	push   %eax
  80082e:	e8 6f ff ff ff       	call   8007a2 <vcprintf>
  800833:	83 c4 10             	add    $0x10,%esp
  800836:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800839:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80083c:	c9                   	leave  
  80083d:	c3                   	ret    

0080083e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80083e:	55                   	push   %ebp
  80083f:	89 e5                	mov    %esp,%ebp
  800841:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800844:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80084b:	8b 45 08             	mov    0x8(%ebp),%eax
  80084e:	c1 e0 08             	shl    $0x8,%eax
  800851:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800856:	8d 45 0c             	lea    0xc(%ebp),%eax
  800859:	83 c0 04             	add    $0x4,%eax
  80085c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80085f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800862:	83 ec 08             	sub    $0x8,%esp
  800865:	ff 75 f4             	pushl  -0xc(%ebp)
  800868:	50                   	push   %eax
  800869:	e8 34 ff ff ff       	call   8007a2 <vcprintf>
  80086e:	83 c4 10             	add    $0x10,%esp
  800871:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800874:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80087b:	07 00 00 

	return cnt;
  80087e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800881:	c9                   	leave  
  800882:	c3                   	ret    

00800883 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800883:	55                   	push   %ebp
  800884:	89 e5                	mov    %esp,%ebp
  800886:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800889:	e8 d7 0e 00 00       	call   801765 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80088e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800891:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800894:	8b 45 08             	mov    0x8(%ebp),%eax
  800897:	83 ec 08             	sub    $0x8,%esp
  80089a:	ff 75 f4             	pushl  -0xc(%ebp)
  80089d:	50                   	push   %eax
  80089e:	e8 ff fe ff ff       	call   8007a2 <vcprintf>
  8008a3:	83 c4 10             	add    $0x10,%esp
  8008a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008a9:	e8 d1 0e 00 00       	call   80177f <sys_unlock_cons>
	return cnt;
  8008ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008b1:	c9                   	leave  
  8008b2:	c3                   	ret    

008008b3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008b3:	55                   	push   %ebp
  8008b4:	89 e5                	mov    %esp,%ebp
  8008b6:	53                   	push   %ebx
  8008b7:	83 ec 14             	sub    $0x14,%esp
  8008ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8008bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008c6:	8b 45 18             	mov    0x18(%ebp),%eax
  8008c9:	ba 00 00 00 00       	mov    $0x0,%edx
  8008ce:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008d1:	77 55                	ja     800928 <printnum+0x75>
  8008d3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008d6:	72 05                	jb     8008dd <printnum+0x2a>
  8008d8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008db:	77 4b                	ja     800928 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008dd:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008e0:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008e3:	8b 45 18             	mov    0x18(%ebp),%eax
  8008e6:	ba 00 00 00 00       	mov    $0x0,%edx
  8008eb:	52                   	push   %edx
  8008ec:	50                   	push   %eax
  8008ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8008f0:	ff 75 f0             	pushl  -0x10(%ebp)
  8008f3:	e8 30 14 00 00       	call   801d28 <__udivdi3>
  8008f8:	83 c4 10             	add    $0x10,%esp
  8008fb:	83 ec 04             	sub    $0x4,%esp
  8008fe:	ff 75 20             	pushl  0x20(%ebp)
  800901:	53                   	push   %ebx
  800902:	ff 75 18             	pushl  0x18(%ebp)
  800905:	52                   	push   %edx
  800906:	50                   	push   %eax
  800907:	ff 75 0c             	pushl  0xc(%ebp)
  80090a:	ff 75 08             	pushl  0x8(%ebp)
  80090d:	e8 a1 ff ff ff       	call   8008b3 <printnum>
  800912:	83 c4 20             	add    $0x20,%esp
  800915:	eb 1a                	jmp    800931 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800917:	83 ec 08             	sub    $0x8,%esp
  80091a:	ff 75 0c             	pushl  0xc(%ebp)
  80091d:	ff 75 20             	pushl  0x20(%ebp)
  800920:	8b 45 08             	mov    0x8(%ebp),%eax
  800923:	ff d0                	call   *%eax
  800925:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800928:	ff 4d 1c             	decl   0x1c(%ebp)
  80092b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80092f:	7f e6                	jg     800917 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800931:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800934:	bb 00 00 00 00       	mov    $0x0,%ebx
  800939:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80093c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80093f:	53                   	push   %ebx
  800940:	51                   	push   %ecx
  800941:	52                   	push   %edx
  800942:	50                   	push   %eax
  800943:	e8 f0 14 00 00       	call   801e38 <__umoddi3>
  800948:	83 c4 10             	add    $0x10,%esp
  80094b:	05 14 28 80 00       	add    $0x802814,%eax
  800950:	8a 00                	mov    (%eax),%al
  800952:	0f be c0             	movsbl %al,%eax
  800955:	83 ec 08             	sub    $0x8,%esp
  800958:	ff 75 0c             	pushl  0xc(%ebp)
  80095b:	50                   	push   %eax
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	ff d0                	call   *%eax
  800961:	83 c4 10             	add    $0x10,%esp
}
  800964:	90                   	nop
  800965:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800968:	c9                   	leave  
  800969:	c3                   	ret    

0080096a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80096a:	55                   	push   %ebp
  80096b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80096d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800971:	7e 1c                	jle    80098f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800973:	8b 45 08             	mov    0x8(%ebp),%eax
  800976:	8b 00                	mov    (%eax),%eax
  800978:	8d 50 08             	lea    0x8(%eax),%edx
  80097b:	8b 45 08             	mov    0x8(%ebp),%eax
  80097e:	89 10                	mov    %edx,(%eax)
  800980:	8b 45 08             	mov    0x8(%ebp),%eax
  800983:	8b 00                	mov    (%eax),%eax
  800985:	83 e8 08             	sub    $0x8,%eax
  800988:	8b 50 04             	mov    0x4(%eax),%edx
  80098b:	8b 00                	mov    (%eax),%eax
  80098d:	eb 40                	jmp    8009cf <getuint+0x65>
	else if (lflag)
  80098f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800993:	74 1e                	je     8009b3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800995:	8b 45 08             	mov    0x8(%ebp),%eax
  800998:	8b 00                	mov    (%eax),%eax
  80099a:	8d 50 04             	lea    0x4(%eax),%edx
  80099d:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a0:	89 10                	mov    %edx,(%eax)
  8009a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a5:	8b 00                	mov    (%eax),%eax
  8009a7:	83 e8 04             	sub    $0x4,%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8009b1:	eb 1c                	jmp    8009cf <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b6:	8b 00                	mov    (%eax),%eax
  8009b8:	8d 50 04             	lea    0x4(%eax),%edx
  8009bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009be:	89 10                	mov    %edx,(%eax)
  8009c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c3:	8b 00                	mov    (%eax),%eax
  8009c5:	83 e8 04             	sub    $0x4,%eax
  8009c8:	8b 00                	mov    (%eax),%eax
  8009ca:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009cf:	5d                   	pop    %ebp
  8009d0:	c3                   	ret    

008009d1 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009d1:	55                   	push   %ebp
  8009d2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009d4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009d8:	7e 1c                	jle    8009f6 <getint+0x25>
		return va_arg(*ap, long long);
  8009da:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dd:	8b 00                	mov    (%eax),%eax
  8009df:	8d 50 08             	lea    0x8(%eax),%edx
  8009e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e5:	89 10                	mov    %edx,(%eax)
  8009e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ea:	8b 00                	mov    (%eax),%eax
  8009ec:	83 e8 08             	sub    $0x8,%eax
  8009ef:	8b 50 04             	mov    0x4(%eax),%edx
  8009f2:	8b 00                	mov    (%eax),%eax
  8009f4:	eb 38                	jmp    800a2e <getint+0x5d>
	else if (lflag)
  8009f6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009fa:	74 1a                	je     800a16 <getint+0x45>
		return va_arg(*ap, long);
  8009fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ff:	8b 00                	mov    (%eax),%eax
  800a01:	8d 50 04             	lea    0x4(%eax),%edx
  800a04:	8b 45 08             	mov    0x8(%ebp),%eax
  800a07:	89 10                	mov    %edx,(%eax)
  800a09:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0c:	8b 00                	mov    (%eax),%eax
  800a0e:	83 e8 04             	sub    $0x4,%eax
  800a11:	8b 00                	mov    (%eax),%eax
  800a13:	99                   	cltd   
  800a14:	eb 18                	jmp    800a2e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a16:	8b 45 08             	mov    0x8(%ebp),%eax
  800a19:	8b 00                	mov    (%eax),%eax
  800a1b:	8d 50 04             	lea    0x4(%eax),%edx
  800a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a21:	89 10                	mov    %edx,(%eax)
  800a23:	8b 45 08             	mov    0x8(%ebp),%eax
  800a26:	8b 00                	mov    (%eax),%eax
  800a28:	83 e8 04             	sub    $0x4,%eax
  800a2b:	8b 00                	mov    (%eax),%eax
  800a2d:	99                   	cltd   
}
  800a2e:	5d                   	pop    %ebp
  800a2f:	c3                   	ret    

00800a30 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a30:	55                   	push   %ebp
  800a31:	89 e5                	mov    %esp,%ebp
  800a33:	56                   	push   %esi
  800a34:	53                   	push   %ebx
  800a35:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a38:	eb 17                	jmp    800a51 <vprintfmt+0x21>
			if (ch == '\0')
  800a3a:	85 db                	test   %ebx,%ebx
  800a3c:	0f 84 c1 03 00 00    	je     800e03 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a42:	83 ec 08             	sub    $0x8,%esp
  800a45:	ff 75 0c             	pushl  0xc(%ebp)
  800a48:	53                   	push   %ebx
  800a49:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4c:	ff d0                	call   *%eax
  800a4e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a51:	8b 45 10             	mov    0x10(%ebp),%eax
  800a54:	8d 50 01             	lea    0x1(%eax),%edx
  800a57:	89 55 10             	mov    %edx,0x10(%ebp)
  800a5a:	8a 00                	mov    (%eax),%al
  800a5c:	0f b6 d8             	movzbl %al,%ebx
  800a5f:	83 fb 25             	cmp    $0x25,%ebx
  800a62:	75 d6                	jne    800a3a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a64:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a68:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a6f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a76:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a7d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a84:	8b 45 10             	mov    0x10(%ebp),%eax
  800a87:	8d 50 01             	lea    0x1(%eax),%edx
  800a8a:	89 55 10             	mov    %edx,0x10(%ebp)
  800a8d:	8a 00                	mov    (%eax),%al
  800a8f:	0f b6 d8             	movzbl %al,%ebx
  800a92:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a95:	83 f8 5b             	cmp    $0x5b,%eax
  800a98:	0f 87 3d 03 00 00    	ja     800ddb <vprintfmt+0x3ab>
  800a9e:	8b 04 85 38 28 80 00 	mov    0x802838(,%eax,4),%eax
  800aa5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800aa7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800aab:	eb d7                	jmp    800a84 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800aad:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ab1:	eb d1                	jmp    800a84 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ab3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800aba:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800abd:	89 d0                	mov    %edx,%eax
  800abf:	c1 e0 02             	shl    $0x2,%eax
  800ac2:	01 d0                	add    %edx,%eax
  800ac4:	01 c0                	add    %eax,%eax
  800ac6:	01 d8                	add    %ebx,%eax
  800ac8:	83 e8 30             	sub    $0x30,%eax
  800acb:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ace:	8b 45 10             	mov    0x10(%ebp),%eax
  800ad1:	8a 00                	mov    (%eax),%al
  800ad3:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ad6:	83 fb 2f             	cmp    $0x2f,%ebx
  800ad9:	7e 3e                	jle    800b19 <vprintfmt+0xe9>
  800adb:	83 fb 39             	cmp    $0x39,%ebx
  800ade:	7f 39                	jg     800b19 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ae0:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ae3:	eb d5                	jmp    800aba <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ae5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae8:	83 c0 04             	add    $0x4,%eax
  800aeb:	89 45 14             	mov    %eax,0x14(%ebp)
  800aee:	8b 45 14             	mov    0x14(%ebp),%eax
  800af1:	83 e8 04             	sub    $0x4,%eax
  800af4:	8b 00                	mov    (%eax),%eax
  800af6:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800af9:	eb 1f                	jmp    800b1a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800afb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aff:	79 83                	jns    800a84 <vprintfmt+0x54>
				width = 0;
  800b01:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b08:	e9 77 ff ff ff       	jmp    800a84 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b0d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b14:	e9 6b ff ff ff       	jmp    800a84 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b19:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b1a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b1e:	0f 89 60 ff ff ff    	jns    800a84 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b27:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b2a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b31:	e9 4e ff ff ff       	jmp    800a84 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b36:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b39:	e9 46 ff ff ff       	jmp    800a84 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 c0 04             	add    $0x4,%eax
  800b44:	89 45 14             	mov    %eax,0x14(%ebp)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 e8 04             	sub    $0x4,%eax
  800b4d:	8b 00                	mov    (%eax),%eax
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	ff 75 0c             	pushl  0xc(%ebp)
  800b55:	50                   	push   %eax
  800b56:	8b 45 08             	mov    0x8(%ebp),%eax
  800b59:	ff d0                	call   *%eax
  800b5b:	83 c4 10             	add    $0x10,%esp
			break;
  800b5e:	e9 9b 02 00 00       	jmp    800dfe <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b63:	8b 45 14             	mov    0x14(%ebp),%eax
  800b66:	83 c0 04             	add    $0x4,%eax
  800b69:	89 45 14             	mov    %eax,0x14(%ebp)
  800b6c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6f:	83 e8 04             	sub    $0x4,%eax
  800b72:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b74:	85 db                	test   %ebx,%ebx
  800b76:	79 02                	jns    800b7a <vprintfmt+0x14a>
				err = -err;
  800b78:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b7a:	83 fb 64             	cmp    $0x64,%ebx
  800b7d:	7f 0b                	jg     800b8a <vprintfmt+0x15a>
  800b7f:	8b 34 9d 80 26 80 00 	mov    0x802680(,%ebx,4),%esi
  800b86:	85 f6                	test   %esi,%esi
  800b88:	75 19                	jne    800ba3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b8a:	53                   	push   %ebx
  800b8b:	68 25 28 80 00       	push   $0x802825
  800b90:	ff 75 0c             	pushl  0xc(%ebp)
  800b93:	ff 75 08             	pushl  0x8(%ebp)
  800b96:	e8 70 02 00 00       	call   800e0b <printfmt>
  800b9b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b9e:	e9 5b 02 00 00       	jmp    800dfe <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ba3:	56                   	push   %esi
  800ba4:	68 2e 28 80 00       	push   $0x80282e
  800ba9:	ff 75 0c             	pushl  0xc(%ebp)
  800bac:	ff 75 08             	pushl  0x8(%ebp)
  800baf:	e8 57 02 00 00       	call   800e0b <printfmt>
  800bb4:	83 c4 10             	add    $0x10,%esp
			break;
  800bb7:	e9 42 02 00 00       	jmp    800dfe <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bbc:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbf:	83 c0 04             	add    $0x4,%eax
  800bc2:	89 45 14             	mov    %eax,0x14(%ebp)
  800bc5:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc8:	83 e8 04             	sub    $0x4,%eax
  800bcb:	8b 30                	mov    (%eax),%esi
  800bcd:	85 f6                	test   %esi,%esi
  800bcf:	75 05                	jne    800bd6 <vprintfmt+0x1a6>
				p = "(null)";
  800bd1:	be 31 28 80 00       	mov    $0x802831,%esi
			if (width > 0 && padc != '-')
  800bd6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bda:	7e 6d                	jle    800c49 <vprintfmt+0x219>
  800bdc:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800be0:	74 67                	je     800c49 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800be2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800be5:	83 ec 08             	sub    $0x8,%esp
  800be8:	50                   	push   %eax
  800be9:	56                   	push   %esi
  800bea:	e8 1e 03 00 00       	call   800f0d <strnlen>
  800bef:	83 c4 10             	add    $0x10,%esp
  800bf2:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bf5:	eb 16                	jmp    800c0d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bf7:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bfb:	83 ec 08             	sub    $0x8,%esp
  800bfe:	ff 75 0c             	pushl  0xc(%ebp)
  800c01:	50                   	push   %eax
  800c02:	8b 45 08             	mov    0x8(%ebp),%eax
  800c05:	ff d0                	call   *%eax
  800c07:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c0a:	ff 4d e4             	decl   -0x1c(%ebp)
  800c0d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c11:	7f e4                	jg     800bf7 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c13:	eb 34                	jmp    800c49 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c15:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c19:	74 1c                	je     800c37 <vprintfmt+0x207>
  800c1b:	83 fb 1f             	cmp    $0x1f,%ebx
  800c1e:	7e 05                	jle    800c25 <vprintfmt+0x1f5>
  800c20:	83 fb 7e             	cmp    $0x7e,%ebx
  800c23:	7e 12                	jle    800c37 <vprintfmt+0x207>
					putch('?', putdat);
  800c25:	83 ec 08             	sub    $0x8,%esp
  800c28:	ff 75 0c             	pushl  0xc(%ebp)
  800c2b:	6a 3f                	push   $0x3f
  800c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c30:	ff d0                	call   *%eax
  800c32:	83 c4 10             	add    $0x10,%esp
  800c35:	eb 0f                	jmp    800c46 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c37:	83 ec 08             	sub    $0x8,%esp
  800c3a:	ff 75 0c             	pushl  0xc(%ebp)
  800c3d:	53                   	push   %ebx
  800c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c41:	ff d0                	call   *%eax
  800c43:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c46:	ff 4d e4             	decl   -0x1c(%ebp)
  800c49:	89 f0                	mov    %esi,%eax
  800c4b:	8d 70 01             	lea    0x1(%eax),%esi
  800c4e:	8a 00                	mov    (%eax),%al
  800c50:	0f be d8             	movsbl %al,%ebx
  800c53:	85 db                	test   %ebx,%ebx
  800c55:	74 24                	je     800c7b <vprintfmt+0x24b>
  800c57:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c5b:	78 b8                	js     800c15 <vprintfmt+0x1e5>
  800c5d:	ff 4d e0             	decl   -0x20(%ebp)
  800c60:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c64:	79 af                	jns    800c15 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c66:	eb 13                	jmp    800c7b <vprintfmt+0x24b>
				putch(' ', putdat);
  800c68:	83 ec 08             	sub    $0x8,%esp
  800c6b:	ff 75 0c             	pushl  0xc(%ebp)
  800c6e:	6a 20                	push   $0x20
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
  800c73:	ff d0                	call   *%eax
  800c75:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c78:	ff 4d e4             	decl   -0x1c(%ebp)
  800c7b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c7f:	7f e7                	jg     800c68 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c81:	e9 78 01 00 00       	jmp    800dfe <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c86:	83 ec 08             	sub    $0x8,%esp
  800c89:	ff 75 e8             	pushl  -0x18(%ebp)
  800c8c:	8d 45 14             	lea    0x14(%ebp),%eax
  800c8f:	50                   	push   %eax
  800c90:	e8 3c fd ff ff       	call   8009d1 <getint>
  800c95:	83 c4 10             	add    $0x10,%esp
  800c98:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c9b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca4:	85 d2                	test   %edx,%edx
  800ca6:	79 23                	jns    800ccb <vprintfmt+0x29b>
				putch('-', putdat);
  800ca8:	83 ec 08             	sub    $0x8,%esp
  800cab:	ff 75 0c             	pushl  0xc(%ebp)
  800cae:	6a 2d                	push   $0x2d
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	ff d0                	call   *%eax
  800cb5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800cb8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cbe:	f7 d8                	neg    %eax
  800cc0:	83 d2 00             	adc    $0x0,%edx
  800cc3:	f7 da                	neg    %edx
  800cc5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ccb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cd2:	e9 bc 00 00 00       	jmp    800d93 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cd7:	83 ec 08             	sub    $0x8,%esp
  800cda:	ff 75 e8             	pushl  -0x18(%ebp)
  800cdd:	8d 45 14             	lea    0x14(%ebp),%eax
  800ce0:	50                   	push   %eax
  800ce1:	e8 84 fc ff ff       	call   80096a <getuint>
  800ce6:	83 c4 10             	add    $0x10,%esp
  800ce9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cec:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cef:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cf6:	e9 98 00 00 00       	jmp    800d93 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cfb:	83 ec 08             	sub    $0x8,%esp
  800cfe:	ff 75 0c             	pushl  0xc(%ebp)
  800d01:	6a 58                	push   $0x58
  800d03:	8b 45 08             	mov    0x8(%ebp),%eax
  800d06:	ff d0                	call   *%eax
  800d08:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d0b:	83 ec 08             	sub    $0x8,%esp
  800d0e:	ff 75 0c             	pushl  0xc(%ebp)
  800d11:	6a 58                	push   $0x58
  800d13:	8b 45 08             	mov    0x8(%ebp),%eax
  800d16:	ff d0                	call   *%eax
  800d18:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d1b:	83 ec 08             	sub    $0x8,%esp
  800d1e:	ff 75 0c             	pushl  0xc(%ebp)
  800d21:	6a 58                	push   $0x58
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	ff d0                	call   *%eax
  800d28:	83 c4 10             	add    $0x10,%esp
			break;
  800d2b:	e9 ce 00 00 00       	jmp    800dfe <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d30:	83 ec 08             	sub    $0x8,%esp
  800d33:	ff 75 0c             	pushl  0xc(%ebp)
  800d36:	6a 30                	push   $0x30
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	ff d0                	call   *%eax
  800d3d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d40:	83 ec 08             	sub    $0x8,%esp
  800d43:	ff 75 0c             	pushl  0xc(%ebp)
  800d46:	6a 78                	push   $0x78
  800d48:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4b:	ff d0                	call   *%eax
  800d4d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d50:	8b 45 14             	mov    0x14(%ebp),%eax
  800d53:	83 c0 04             	add    $0x4,%eax
  800d56:	89 45 14             	mov    %eax,0x14(%ebp)
  800d59:	8b 45 14             	mov    0x14(%ebp),%eax
  800d5c:	83 e8 04             	sub    $0x4,%eax
  800d5f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d64:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d6b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d72:	eb 1f                	jmp    800d93 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d74:	83 ec 08             	sub    $0x8,%esp
  800d77:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7a:	8d 45 14             	lea    0x14(%ebp),%eax
  800d7d:	50                   	push   %eax
  800d7e:	e8 e7 fb ff ff       	call   80096a <getuint>
  800d83:	83 c4 10             	add    $0x10,%esp
  800d86:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d89:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d8c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d93:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d9a:	83 ec 04             	sub    $0x4,%esp
  800d9d:	52                   	push   %edx
  800d9e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800da1:	50                   	push   %eax
  800da2:	ff 75 f4             	pushl  -0xc(%ebp)
  800da5:	ff 75 f0             	pushl  -0x10(%ebp)
  800da8:	ff 75 0c             	pushl  0xc(%ebp)
  800dab:	ff 75 08             	pushl  0x8(%ebp)
  800dae:	e8 00 fb ff ff       	call   8008b3 <printnum>
  800db3:	83 c4 20             	add    $0x20,%esp
			break;
  800db6:	eb 46                	jmp    800dfe <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800db8:	83 ec 08             	sub    $0x8,%esp
  800dbb:	ff 75 0c             	pushl  0xc(%ebp)
  800dbe:	53                   	push   %ebx
  800dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc2:	ff d0                	call   *%eax
  800dc4:	83 c4 10             	add    $0x10,%esp
			break;
  800dc7:	eb 35                	jmp    800dfe <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dc9:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800dd0:	eb 2c                	jmp    800dfe <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dd2:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800dd9:	eb 23                	jmp    800dfe <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ddb:	83 ec 08             	sub    $0x8,%esp
  800dde:	ff 75 0c             	pushl  0xc(%ebp)
  800de1:	6a 25                	push   $0x25
  800de3:	8b 45 08             	mov    0x8(%ebp),%eax
  800de6:	ff d0                	call   *%eax
  800de8:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800deb:	ff 4d 10             	decl   0x10(%ebp)
  800dee:	eb 03                	jmp    800df3 <vprintfmt+0x3c3>
  800df0:	ff 4d 10             	decl   0x10(%ebp)
  800df3:	8b 45 10             	mov    0x10(%ebp),%eax
  800df6:	48                   	dec    %eax
  800df7:	8a 00                	mov    (%eax),%al
  800df9:	3c 25                	cmp    $0x25,%al
  800dfb:	75 f3                	jne    800df0 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dfd:	90                   	nop
		}
	}
  800dfe:	e9 35 fc ff ff       	jmp    800a38 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e03:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e04:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e07:	5b                   	pop    %ebx
  800e08:	5e                   	pop    %esi
  800e09:	5d                   	pop    %ebp
  800e0a:	c3                   	ret    

00800e0b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e0b:	55                   	push   %ebp
  800e0c:	89 e5                	mov    %esp,%ebp
  800e0e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e11:	8d 45 10             	lea    0x10(%ebp),%eax
  800e14:	83 c0 04             	add    $0x4,%eax
  800e17:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e1a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1d:	ff 75 f4             	pushl  -0xc(%ebp)
  800e20:	50                   	push   %eax
  800e21:	ff 75 0c             	pushl  0xc(%ebp)
  800e24:	ff 75 08             	pushl  0x8(%ebp)
  800e27:	e8 04 fc ff ff       	call   800a30 <vprintfmt>
  800e2c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e2f:	90                   	nop
  800e30:	c9                   	leave  
  800e31:	c3                   	ret    

00800e32 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e32:	55                   	push   %ebp
  800e33:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e38:	8b 40 08             	mov    0x8(%eax),%eax
  800e3b:	8d 50 01             	lea    0x1(%eax),%edx
  800e3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e41:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e47:	8b 10                	mov    (%eax),%edx
  800e49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4c:	8b 40 04             	mov    0x4(%eax),%eax
  800e4f:	39 c2                	cmp    %eax,%edx
  800e51:	73 12                	jae    800e65 <sprintputch+0x33>
		*b->buf++ = ch;
  800e53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e56:	8b 00                	mov    (%eax),%eax
  800e58:	8d 48 01             	lea    0x1(%eax),%ecx
  800e5b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5e:	89 0a                	mov    %ecx,(%edx)
  800e60:	8b 55 08             	mov    0x8(%ebp),%edx
  800e63:	88 10                	mov    %dl,(%eax)
}
  800e65:	90                   	nop
  800e66:	5d                   	pop    %ebp
  800e67:	c3                   	ret    

00800e68 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e68:	55                   	push   %ebp
  800e69:	89 e5                	mov    %esp,%ebp
  800e6b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e77:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	01 d0                	add    %edx,%eax
  800e7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e82:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e89:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e8d:	74 06                	je     800e95 <vsnprintf+0x2d>
  800e8f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e93:	7f 07                	jg     800e9c <vsnprintf+0x34>
		return -E_INVAL;
  800e95:	b8 03 00 00 00       	mov    $0x3,%eax
  800e9a:	eb 20                	jmp    800ebc <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e9c:	ff 75 14             	pushl  0x14(%ebp)
  800e9f:	ff 75 10             	pushl  0x10(%ebp)
  800ea2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ea5:	50                   	push   %eax
  800ea6:	68 32 0e 80 00       	push   $0x800e32
  800eab:	e8 80 fb ff ff       	call   800a30 <vprintfmt>
  800eb0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800eb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800eb6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800eb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ebc:	c9                   	leave  
  800ebd:	c3                   	ret    

00800ebe <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ebe:	55                   	push   %ebp
  800ebf:	89 e5                	mov    %esp,%ebp
  800ec1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ec4:	8d 45 10             	lea    0x10(%ebp),%eax
  800ec7:	83 c0 04             	add    $0x4,%eax
  800eca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ecd:	8b 45 10             	mov    0x10(%ebp),%eax
  800ed0:	ff 75 f4             	pushl  -0xc(%ebp)
  800ed3:	50                   	push   %eax
  800ed4:	ff 75 0c             	pushl  0xc(%ebp)
  800ed7:	ff 75 08             	pushl  0x8(%ebp)
  800eda:	e8 89 ff ff ff       	call   800e68 <vsnprintf>
  800edf:	83 c4 10             	add    $0x10,%esp
  800ee2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ee5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ee8:	c9                   	leave  
  800ee9:	c3                   	ret    

00800eea <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800eea:	55                   	push   %ebp
  800eeb:	89 e5                	mov    %esp,%ebp
  800eed:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ef0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ef7:	eb 06                	jmp    800eff <strlen+0x15>
		n++;
  800ef9:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800efc:	ff 45 08             	incl   0x8(%ebp)
  800eff:	8b 45 08             	mov    0x8(%ebp),%eax
  800f02:	8a 00                	mov    (%eax),%al
  800f04:	84 c0                	test   %al,%al
  800f06:	75 f1                	jne    800ef9 <strlen+0xf>
		n++;
	return n;
  800f08:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f0b:	c9                   	leave  
  800f0c:	c3                   	ret    

00800f0d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f0d:	55                   	push   %ebp
  800f0e:	89 e5                	mov    %esp,%ebp
  800f10:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f13:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f1a:	eb 09                	jmp    800f25 <strnlen+0x18>
		n++;
  800f1c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f1f:	ff 45 08             	incl   0x8(%ebp)
  800f22:	ff 4d 0c             	decl   0xc(%ebp)
  800f25:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f29:	74 09                	je     800f34 <strnlen+0x27>
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	84 c0                	test   %al,%al
  800f32:	75 e8                	jne    800f1c <strnlen+0xf>
		n++;
	return n;
  800f34:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f37:	c9                   	leave  
  800f38:	c3                   	ret    

00800f39 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f39:	55                   	push   %ebp
  800f3a:	89 e5                	mov    %esp,%ebp
  800f3c:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f45:	90                   	nop
  800f46:	8b 45 08             	mov    0x8(%ebp),%eax
  800f49:	8d 50 01             	lea    0x1(%eax),%edx
  800f4c:	89 55 08             	mov    %edx,0x8(%ebp)
  800f4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f52:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f55:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f58:	8a 12                	mov    (%edx),%dl
  800f5a:	88 10                	mov    %dl,(%eax)
  800f5c:	8a 00                	mov    (%eax),%al
  800f5e:	84 c0                	test   %al,%al
  800f60:	75 e4                	jne    800f46 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f62:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f65:	c9                   	leave  
  800f66:	c3                   	ret    

00800f67 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f67:	55                   	push   %ebp
  800f68:	89 e5                	mov    %esp,%ebp
  800f6a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f73:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f7a:	eb 1f                	jmp    800f9b <strncpy+0x34>
		*dst++ = *src;
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	8d 50 01             	lea    0x1(%eax),%edx
  800f82:	89 55 08             	mov    %edx,0x8(%ebp)
  800f85:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f88:	8a 12                	mov    (%edx),%dl
  800f8a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	84 c0                	test   %al,%al
  800f93:	74 03                	je     800f98 <strncpy+0x31>
			src++;
  800f95:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f98:	ff 45 fc             	incl   -0x4(%ebp)
  800f9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa1:	72 d9                	jb     800f7c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fa3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fa6:	c9                   	leave  
  800fa7:	c3                   	ret    

00800fa8 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fa8:	55                   	push   %ebp
  800fa9:	89 e5                	mov    %esp,%ebp
  800fab:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fb4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb8:	74 30                	je     800fea <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fba:	eb 16                	jmp    800fd2 <strlcpy+0x2a>
			*dst++ = *src++;
  800fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbf:	8d 50 01             	lea    0x1(%eax),%edx
  800fc2:	89 55 08             	mov    %edx,0x8(%ebp)
  800fc5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fc8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fcb:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fce:	8a 12                	mov    (%edx),%dl
  800fd0:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fd2:	ff 4d 10             	decl   0x10(%ebp)
  800fd5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fd9:	74 09                	je     800fe4 <strlcpy+0x3c>
  800fdb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fde:	8a 00                	mov    (%eax),%al
  800fe0:	84 c0                	test   %al,%al
  800fe2:	75 d8                	jne    800fbc <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe7:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fea:	8b 55 08             	mov    0x8(%ebp),%edx
  800fed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff0:	29 c2                	sub    %eax,%edx
  800ff2:	89 d0                	mov    %edx,%eax
}
  800ff4:	c9                   	leave  
  800ff5:	c3                   	ret    

00800ff6 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ff6:	55                   	push   %ebp
  800ff7:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ff9:	eb 06                	jmp    801001 <strcmp+0xb>
		p++, q++;
  800ffb:	ff 45 08             	incl   0x8(%ebp)
  800ffe:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801001:	8b 45 08             	mov    0x8(%ebp),%eax
  801004:	8a 00                	mov    (%eax),%al
  801006:	84 c0                	test   %al,%al
  801008:	74 0e                	je     801018 <strcmp+0x22>
  80100a:	8b 45 08             	mov    0x8(%ebp),%eax
  80100d:	8a 10                	mov    (%eax),%dl
  80100f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801012:	8a 00                	mov    (%eax),%al
  801014:	38 c2                	cmp    %al,%dl
  801016:	74 e3                	je     800ffb <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801018:	8b 45 08             	mov    0x8(%ebp),%eax
  80101b:	8a 00                	mov    (%eax),%al
  80101d:	0f b6 d0             	movzbl %al,%edx
  801020:	8b 45 0c             	mov    0xc(%ebp),%eax
  801023:	8a 00                	mov    (%eax),%al
  801025:	0f b6 c0             	movzbl %al,%eax
  801028:	29 c2                	sub    %eax,%edx
  80102a:	89 d0                	mov    %edx,%eax
}
  80102c:	5d                   	pop    %ebp
  80102d:	c3                   	ret    

0080102e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80102e:	55                   	push   %ebp
  80102f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801031:	eb 09                	jmp    80103c <strncmp+0xe>
		n--, p++, q++;
  801033:	ff 4d 10             	decl   0x10(%ebp)
  801036:	ff 45 08             	incl   0x8(%ebp)
  801039:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80103c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801040:	74 17                	je     801059 <strncmp+0x2b>
  801042:	8b 45 08             	mov    0x8(%ebp),%eax
  801045:	8a 00                	mov    (%eax),%al
  801047:	84 c0                	test   %al,%al
  801049:	74 0e                	je     801059 <strncmp+0x2b>
  80104b:	8b 45 08             	mov    0x8(%ebp),%eax
  80104e:	8a 10                	mov    (%eax),%dl
  801050:	8b 45 0c             	mov    0xc(%ebp),%eax
  801053:	8a 00                	mov    (%eax),%al
  801055:	38 c2                	cmp    %al,%dl
  801057:	74 da                	je     801033 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801059:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105d:	75 07                	jne    801066 <strncmp+0x38>
		return 0;
  80105f:	b8 00 00 00 00       	mov    $0x0,%eax
  801064:	eb 14                	jmp    80107a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801066:	8b 45 08             	mov    0x8(%ebp),%eax
  801069:	8a 00                	mov    (%eax),%al
  80106b:	0f b6 d0             	movzbl %al,%edx
  80106e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801071:	8a 00                	mov    (%eax),%al
  801073:	0f b6 c0             	movzbl %al,%eax
  801076:	29 c2                	sub    %eax,%edx
  801078:	89 d0                	mov    %edx,%eax
}
  80107a:	5d                   	pop    %ebp
  80107b:	c3                   	ret    

0080107c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80107c:	55                   	push   %ebp
  80107d:	89 e5                	mov    %esp,%ebp
  80107f:	83 ec 04             	sub    $0x4,%esp
  801082:	8b 45 0c             	mov    0xc(%ebp),%eax
  801085:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801088:	eb 12                	jmp    80109c <strchr+0x20>
		if (*s == c)
  80108a:	8b 45 08             	mov    0x8(%ebp),%eax
  80108d:	8a 00                	mov    (%eax),%al
  80108f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801092:	75 05                	jne    801099 <strchr+0x1d>
			return (char *) s;
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	eb 11                	jmp    8010aa <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801099:	ff 45 08             	incl   0x8(%ebp)
  80109c:	8b 45 08             	mov    0x8(%ebp),%eax
  80109f:	8a 00                	mov    (%eax),%al
  8010a1:	84 c0                	test   %al,%al
  8010a3:	75 e5                	jne    80108a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010a5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010aa:	c9                   	leave  
  8010ab:	c3                   	ret    

008010ac <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010ac:	55                   	push   %ebp
  8010ad:	89 e5                	mov    %esp,%ebp
  8010af:	83 ec 04             	sub    $0x4,%esp
  8010b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010b8:	eb 0d                	jmp    8010c7 <strfind+0x1b>
		if (*s == c)
  8010ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bd:	8a 00                	mov    (%eax),%al
  8010bf:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010c2:	74 0e                	je     8010d2 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010c4:	ff 45 08             	incl   0x8(%ebp)
  8010c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ca:	8a 00                	mov    (%eax),%al
  8010cc:	84 c0                	test   %al,%al
  8010ce:	75 ea                	jne    8010ba <strfind+0xe>
  8010d0:	eb 01                	jmp    8010d3 <strfind+0x27>
		if (*s == c)
			break;
  8010d2:	90                   	nop
	return (char *) s;
  8010d3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d6:	c9                   	leave  
  8010d7:	c3                   	ret    

008010d8 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010d8:	55                   	push   %ebp
  8010d9:	89 e5                	mov    %esp,%ebp
  8010db:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010de:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010e4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010e8:	76 63                	jbe    80114d <memset+0x75>
		uint64 data_block = c;
  8010ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ed:	99                   	cltd   
  8010ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010f1:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fa:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010fe:	c1 e0 08             	shl    $0x8,%eax
  801101:	09 45 f0             	or     %eax,-0x10(%ebp)
  801104:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801107:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801111:	c1 e0 10             	shl    $0x10,%eax
  801114:	09 45 f0             	or     %eax,-0x10(%ebp)
  801117:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80111a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801120:	89 c2                	mov    %eax,%edx
  801122:	b8 00 00 00 00       	mov    $0x0,%eax
  801127:	09 45 f0             	or     %eax,-0x10(%ebp)
  80112a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80112d:	eb 18                	jmp    801147 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80112f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801132:	8d 41 08             	lea    0x8(%ecx),%eax
  801135:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80113b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80113e:	89 01                	mov    %eax,(%ecx)
  801140:	89 51 04             	mov    %edx,0x4(%ecx)
  801143:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801147:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80114b:	77 e2                	ja     80112f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80114d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801151:	74 23                	je     801176 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801153:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801156:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801159:	eb 0e                	jmp    801169 <memset+0x91>
			*p8++ = (uint8)c;
  80115b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80115e:	8d 50 01             	lea    0x1(%eax),%edx
  801161:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801164:	8b 55 0c             	mov    0xc(%ebp),%edx
  801167:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801169:	8b 45 10             	mov    0x10(%ebp),%eax
  80116c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80116f:	89 55 10             	mov    %edx,0x10(%ebp)
  801172:	85 c0                	test   %eax,%eax
  801174:	75 e5                	jne    80115b <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801179:	c9                   	leave  
  80117a:	c3                   	ret    

0080117b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80117b:	55                   	push   %ebp
  80117c:	89 e5                	mov    %esp,%ebp
  80117e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801181:	8b 45 0c             	mov    0xc(%ebp),%eax
  801184:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80118d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801191:	76 24                	jbe    8011b7 <memcpy+0x3c>
		while(n >= 8){
  801193:	eb 1c                	jmp    8011b1 <memcpy+0x36>
			*d64 = *s64;
  801195:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801198:	8b 50 04             	mov    0x4(%eax),%edx
  80119b:	8b 00                	mov    (%eax),%eax
  80119d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011a0:	89 01                	mov    %eax,(%ecx)
  8011a2:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011a5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011a9:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011ad:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011b1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011b5:	77 de                	ja     801195 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011bb:	74 31                	je     8011ee <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011c9:	eb 16                	jmp    8011e1 <memcpy+0x66>
			*d8++ = *s8++;
  8011cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011ce:	8d 50 01             	lea    0x1(%eax),%edx
  8011d1:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011d7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011da:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011dd:	8a 12                	mov    (%edx),%dl
  8011df:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e7:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ea:	85 c0                	test   %eax,%eax
  8011ec:	75 dd                	jne    8011cb <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011f1:	c9                   	leave  
  8011f2:	c3                   	ret    

008011f3 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011f3:	55                   	push   %ebp
  8011f4:	89 e5                	mov    %esp,%ebp
  8011f6:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011fc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801202:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801205:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801208:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80120b:	73 50                	jae    80125d <memmove+0x6a>
  80120d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801210:	8b 45 10             	mov    0x10(%ebp),%eax
  801213:	01 d0                	add    %edx,%eax
  801215:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801218:	76 43                	jbe    80125d <memmove+0x6a>
		s += n;
  80121a:	8b 45 10             	mov    0x10(%ebp),%eax
  80121d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801220:	8b 45 10             	mov    0x10(%ebp),%eax
  801223:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801226:	eb 10                	jmp    801238 <memmove+0x45>
			*--d = *--s;
  801228:	ff 4d f8             	decl   -0x8(%ebp)
  80122b:	ff 4d fc             	decl   -0x4(%ebp)
  80122e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801231:	8a 10                	mov    (%eax),%dl
  801233:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801236:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801238:	8b 45 10             	mov    0x10(%ebp),%eax
  80123b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123e:	89 55 10             	mov    %edx,0x10(%ebp)
  801241:	85 c0                	test   %eax,%eax
  801243:	75 e3                	jne    801228 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801245:	eb 23                	jmp    80126a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801247:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124a:	8d 50 01             	lea    0x1(%eax),%edx
  80124d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801250:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801253:	8d 4a 01             	lea    0x1(%edx),%ecx
  801256:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801259:	8a 12                	mov    (%edx),%dl
  80125b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80125d:	8b 45 10             	mov    0x10(%ebp),%eax
  801260:	8d 50 ff             	lea    -0x1(%eax),%edx
  801263:	89 55 10             	mov    %edx,0x10(%ebp)
  801266:	85 c0                	test   %eax,%eax
  801268:	75 dd                	jne    801247 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80126a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80126d:	c9                   	leave  
  80126e:	c3                   	ret    

0080126f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80126f:	55                   	push   %ebp
  801270:	89 e5                	mov    %esp,%ebp
  801272:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
  801278:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80127b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801281:	eb 2a                	jmp    8012ad <memcmp+0x3e>
		if (*s1 != *s2)
  801283:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801286:	8a 10                	mov    (%eax),%dl
  801288:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128b:	8a 00                	mov    (%eax),%al
  80128d:	38 c2                	cmp    %al,%dl
  80128f:	74 16                	je     8012a7 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801291:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801294:	8a 00                	mov    (%eax),%al
  801296:	0f b6 d0             	movzbl %al,%edx
  801299:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129c:	8a 00                	mov    (%eax),%al
  80129e:	0f b6 c0             	movzbl %al,%eax
  8012a1:	29 c2                	sub    %eax,%edx
  8012a3:	89 d0                	mov    %edx,%eax
  8012a5:	eb 18                	jmp    8012bf <memcmp+0x50>
		s1++, s2++;
  8012a7:	ff 45 fc             	incl   -0x4(%ebp)
  8012aa:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012b3:	89 55 10             	mov    %edx,0x10(%ebp)
  8012b6:	85 c0                	test   %eax,%eax
  8012b8:	75 c9                	jne    801283 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012ba:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012bf:	c9                   	leave  
  8012c0:	c3                   	ret    

008012c1 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012c1:	55                   	push   %ebp
  8012c2:	89 e5                	mov    %esp,%ebp
  8012c4:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cd:	01 d0                	add    %edx,%eax
  8012cf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012d2:	eb 15                	jmp    8012e9 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d7:	8a 00                	mov    (%eax),%al
  8012d9:	0f b6 d0             	movzbl %al,%edx
  8012dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012df:	0f b6 c0             	movzbl %al,%eax
  8012e2:	39 c2                	cmp    %eax,%edx
  8012e4:	74 0d                	je     8012f3 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012e6:	ff 45 08             	incl   0x8(%ebp)
  8012e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ec:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ef:	72 e3                	jb     8012d4 <memfind+0x13>
  8012f1:	eb 01                	jmp    8012f4 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012f3:	90                   	nop
	return (void *) s;
  8012f4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012f7:	c9                   	leave  
  8012f8:	c3                   	ret    

008012f9 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012f9:	55                   	push   %ebp
  8012fa:	89 e5                	mov    %esp,%ebp
  8012fc:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012ff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801306:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80130d:	eb 03                	jmp    801312 <strtol+0x19>
		s++;
  80130f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801312:	8b 45 08             	mov    0x8(%ebp),%eax
  801315:	8a 00                	mov    (%eax),%al
  801317:	3c 20                	cmp    $0x20,%al
  801319:	74 f4                	je     80130f <strtol+0x16>
  80131b:	8b 45 08             	mov    0x8(%ebp),%eax
  80131e:	8a 00                	mov    (%eax),%al
  801320:	3c 09                	cmp    $0x9,%al
  801322:	74 eb                	je     80130f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801324:	8b 45 08             	mov    0x8(%ebp),%eax
  801327:	8a 00                	mov    (%eax),%al
  801329:	3c 2b                	cmp    $0x2b,%al
  80132b:	75 05                	jne    801332 <strtol+0x39>
		s++;
  80132d:	ff 45 08             	incl   0x8(%ebp)
  801330:	eb 13                	jmp    801345 <strtol+0x4c>
	else if (*s == '-')
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	8a 00                	mov    (%eax),%al
  801337:	3c 2d                	cmp    $0x2d,%al
  801339:	75 0a                	jne    801345 <strtol+0x4c>
		s++, neg = 1;
  80133b:	ff 45 08             	incl   0x8(%ebp)
  80133e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801345:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801349:	74 06                	je     801351 <strtol+0x58>
  80134b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80134f:	75 20                	jne    801371 <strtol+0x78>
  801351:	8b 45 08             	mov    0x8(%ebp),%eax
  801354:	8a 00                	mov    (%eax),%al
  801356:	3c 30                	cmp    $0x30,%al
  801358:	75 17                	jne    801371 <strtol+0x78>
  80135a:	8b 45 08             	mov    0x8(%ebp),%eax
  80135d:	40                   	inc    %eax
  80135e:	8a 00                	mov    (%eax),%al
  801360:	3c 78                	cmp    $0x78,%al
  801362:	75 0d                	jne    801371 <strtol+0x78>
		s += 2, base = 16;
  801364:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801368:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80136f:	eb 28                	jmp    801399 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801371:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801375:	75 15                	jne    80138c <strtol+0x93>
  801377:	8b 45 08             	mov    0x8(%ebp),%eax
  80137a:	8a 00                	mov    (%eax),%al
  80137c:	3c 30                	cmp    $0x30,%al
  80137e:	75 0c                	jne    80138c <strtol+0x93>
		s++, base = 8;
  801380:	ff 45 08             	incl   0x8(%ebp)
  801383:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80138a:	eb 0d                	jmp    801399 <strtol+0xa0>
	else if (base == 0)
  80138c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801390:	75 07                	jne    801399 <strtol+0xa0>
		base = 10;
  801392:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	8a 00                	mov    (%eax),%al
  80139e:	3c 2f                	cmp    $0x2f,%al
  8013a0:	7e 19                	jle    8013bb <strtol+0xc2>
  8013a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a5:	8a 00                	mov    (%eax),%al
  8013a7:	3c 39                	cmp    $0x39,%al
  8013a9:	7f 10                	jg     8013bb <strtol+0xc2>
			dig = *s - '0';
  8013ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ae:	8a 00                	mov    (%eax),%al
  8013b0:	0f be c0             	movsbl %al,%eax
  8013b3:	83 e8 30             	sub    $0x30,%eax
  8013b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013b9:	eb 42                	jmp    8013fd <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013be:	8a 00                	mov    (%eax),%al
  8013c0:	3c 60                	cmp    $0x60,%al
  8013c2:	7e 19                	jle    8013dd <strtol+0xe4>
  8013c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c7:	8a 00                	mov    (%eax),%al
  8013c9:	3c 7a                	cmp    $0x7a,%al
  8013cb:	7f 10                	jg     8013dd <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	0f be c0             	movsbl %al,%eax
  8013d5:	83 e8 57             	sub    $0x57,%eax
  8013d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013db:	eb 20                	jmp    8013fd <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e0:	8a 00                	mov    (%eax),%al
  8013e2:	3c 40                	cmp    $0x40,%al
  8013e4:	7e 39                	jle    80141f <strtol+0x126>
  8013e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e9:	8a 00                	mov    (%eax),%al
  8013eb:	3c 5a                	cmp    $0x5a,%al
  8013ed:	7f 30                	jg     80141f <strtol+0x126>
			dig = *s - 'A' + 10;
  8013ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f2:	8a 00                	mov    (%eax),%al
  8013f4:	0f be c0             	movsbl %al,%eax
  8013f7:	83 e8 37             	sub    $0x37,%eax
  8013fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801400:	3b 45 10             	cmp    0x10(%ebp),%eax
  801403:	7d 19                	jge    80141e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801405:	ff 45 08             	incl   0x8(%ebp)
  801408:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80140b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80140f:	89 c2                	mov    %eax,%edx
  801411:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801414:	01 d0                	add    %edx,%eax
  801416:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801419:	e9 7b ff ff ff       	jmp    801399 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80141e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80141f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801423:	74 08                	je     80142d <strtol+0x134>
		*endptr = (char *) s;
  801425:	8b 45 0c             	mov    0xc(%ebp),%eax
  801428:	8b 55 08             	mov    0x8(%ebp),%edx
  80142b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80142d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801431:	74 07                	je     80143a <strtol+0x141>
  801433:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801436:	f7 d8                	neg    %eax
  801438:	eb 03                	jmp    80143d <strtol+0x144>
  80143a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80143d:	c9                   	leave  
  80143e:	c3                   	ret    

0080143f <ltostr>:

void
ltostr(long value, char *str)
{
  80143f:	55                   	push   %ebp
  801440:	89 e5                	mov    %esp,%ebp
  801442:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801445:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80144c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801453:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801457:	79 13                	jns    80146c <ltostr+0x2d>
	{
		neg = 1;
  801459:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801460:	8b 45 0c             	mov    0xc(%ebp),%eax
  801463:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801466:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801469:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801474:	99                   	cltd   
  801475:	f7 f9                	idiv   %ecx
  801477:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80147a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147d:	8d 50 01             	lea    0x1(%eax),%edx
  801480:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801483:	89 c2                	mov    %eax,%edx
  801485:	8b 45 0c             	mov    0xc(%ebp),%eax
  801488:	01 d0                	add    %edx,%eax
  80148a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80148d:	83 c2 30             	add    $0x30,%edx
  801490:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801492:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801495:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80149a:	f7 e9                	imul   %ecx
  80149c:	c1 fa 02             	sar    $0x2,%edx
  80149f:	89 c8                	mov    %ecx,%eax
  8014a1:	c1 f8 1f             	sar    $0x1f,%eax
  8014a4:	29 c2                	sub    %eax,%edx
  8014a6:	89 d0                	mov    %edx,%eax
  8014a8:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014ab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014af:	75 bb                	jne    80146c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014b8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014bb:	48                   	dec    %eax
  8014bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014bf:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014c3:	74 3d                	je     801502 <ltostr+0xc3>
		start = 1 ;
  8014c5:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014cc:	eb 34                	jmp    801502 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014ce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d4:	01 d0                	add    %edx,%eax
  8014d6:	8a 00                	mov    (%eax),%al
  8014d8:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e1:	01 c2                	add    %eax,%edx
  8014e3:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e9:	01 c8                	add    %ecx,%eax
  8014eb:	8a 00                	mov    (%eax),%al
  8014ed:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014ef:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f5:	01 c2                	add    %eax,%edx
  8014f7:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014fa:	88 02                	mov    %al,(%edx)
		start++ ;
  8014fc:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014ff:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801502:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801505:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801508:	7c c4                	jl     8014ce <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80150a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	01 d0                	add    %edx,%eax
  801512:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801515:	90                   	nop
  801516:	c9                   	leave  
  801517:	c3                   	ret    

00801518 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801518:	55                   	push   %ebp
  801519:	89 e5                	mov    %esp,%ebp
  80151b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80151e:	ff 75 08             	pushl  0x8(%ebp)
  801521:	e8 c4 f9 ff ff       	call   800eea <strlen>
  801526:	83 c4 04             	add    $0x4,%esp
  801529:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80152c:	ff 75 0c             	pushl  0xc(%ebp)
  80152f:	e8 b6 f9 ff ff       	call   800eea <strlen>
  801534:	83 c4 04             	add    $0x4,%esp
  801537:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80153a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801541:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801548:	eb 17                	jmp    801561 <strcconcat+0x49>
		final[s] = str1[s] ;
  80154a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80154d:	8b 45 10             	mov    0x10(%ebp),%eax
  801550:	01 c2                	add    %eax,%edx
  801552:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801555:	8b 45 08             	mov    0x8(%ebp),%eax
  801558:	01 c8                	add    %ecx,%eax
  80155a:	8a 00                	mov    (%eax),%al
  80155c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80155e:	ff 45 fc             	incl   -0x4(%ebp)
  801561:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801564:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801567:	7c e1                	jl     80154a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801569:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801570:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801577:	eb 1f                	jmp    801598 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801579:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80157c:	8d 50 01             	lea    0x1(%eax),%edx
  80157f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801582:	89 c2                	mov    %eax,%edx
  801584:	8b 45 10             	mov    0x10(%ebp),%eax
  801587:	01 c2                	add    %eax,%edx
  801589:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80158c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158f:	01 c8                	add    %ecx,%eax
  801591:	8a 00                	mov    (%eax),%al
  801593:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801595:	ff 45 f8             	incl   -0x8(%ebp)
  801598:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80159b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80159e:	7c d9                	jl     801579 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015a0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a6:	01 d0                	add    %edx,%eax
  8015a8:	c6 00 00             	movb   $0x0,(%eax)
}
  8015ab:	90                   	nop
  8015ac:	c9                   	leave  
  8015ad:	c3                   	ret    

008015ae <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015ae:	55                   	push   %ebp
  8015af:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8015bd:	8b 00                	mov    (%eax),%eax
  8015bf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c9:	01 d0                	add    %edx,%eax
  8015cb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015d1:	eb 0c                	jmp    8015df <strsplit+0x31>
			*string++ = 0;
  8015d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d6:	8d 50 01             	lea    0x1(%eax),%edx
  8015d9:	89 55 08             	mov    %edx,0x8(%ebp)
  8015dc:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015df:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e2:	8a 00                	mov    (%eax),%al
  8015e4:	84 c0                	test   %al,%al
  8015e6:	74 18                	je     801600 <strsplit+0x52>
  8015e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015eb:	8a 00                	mov    (%eax),%al
  8015ed:	0f be c0             	movsbl %al,%eax
  8015f0:	50                   	push   %eax
  8015f1:	ff 75 0c             	pushl  0xc(%ebp)
  8015f4:	e8 83 fa ff ff       	call   80107c <strchr>
  8015f9:	83 c4 08             	add    $0x8,%esp
  8015fc:	85 c0                	test   %eax,%eax
  8015fe:	75 d3                	jne    8015d3 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801600:	8b 45 08             	mov    0x8(%ebp),%eax
  801603:	8a 00                	mov    (%eax),%al
  801605:	84 c0                	test   %al,%al
  801607:	74 5a                	je     801663 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801609:	8b 45 14             	mov    0x14(%ebp),%eax
  80160c:	8b 00                	mov    (%eax),%eax
  80160e:	83 f8 0f             	cmp    $0xf,%eax
  801611:	75 07                	jne    80161a <strsplit+0x6c>
		{
			return 0;
  801613:	b8 00 00 00 00       	mov    $0x0,%eax
  801618:	eb 66                	jmp    801680 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80161a:	8b 45 14             	mov    0x14(%ebp),%eax
  80161d:	8b 00                	mov    (%eax),%eax
  80161f:	8d 48 01             	lea    0x1(%eax),%ecx
  801622:	8b 55 14             	mov    0x14(%ebp),%edx
  801625:	89 0a                	mov    %ecx,(%edx)
  801627:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80162e:	8b 45 10             	mov    0x10(%ebp),%eax
  801631:	01 c2                	add    %eax,%edx
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801638:	eb 03                	jmp    80163d <strsplit+0x8f>
			string++;
  80163a:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
  801640:	8a 00                	mov    (%eax),%al
  801642:	84 c0                	test   %al,%al
  801644:	74 8b                	je     8015d1 <strsplit+0x23>
  801646:	8b 45 08             	mov    0x8(%ebp),%eax
  801649:	8a 00                	mov    (%eax),%al
  80164b:	0f be c0             	movsbl %al,%eax
  80164e:	50                   	push   %eax
  80164f:	ff 75 0c             	pushl  0xc(%ebp)
  801652:	e8 25 fa ff ff       	call   80107c <strchr>
  801657:	83 c4 08             	add    $0x8,%esp
  80165a:	85 c0                	test   %eax,%eax
  80165c:	74 dc                	je     80163a <strsplit+0x8c>
			string++;
	}
  80165e:	e9 6e ff ff ff       	jmp    8015d1 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801663:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801664:	8b 45 14             	mov    0x14(%ebp),%eax
  801667:	8b 00                	mov    (%eax),%eax
  801669:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801670:	8b 45 10             	mov    0x10(%ebp),%eax
  801673:	01 d0                	add    %edx,%eax
  801675:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80167b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801680:	c9                   	leave  
  801681:	c3                   	ret    

00801682 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801682:	55                   	push   %ebp
  801683:	89 e5                	mov    %esp,%ebp
  801685:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801688:	8b 45 08             	mov    0x8(%ebp),%eax
  80168b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80168e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801695:	eb 4a                	jmp    8016e1 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801697:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80169a:	8b 45 08             	mov    0x8(%ebp),%eax
  80169d:	01 c2                	add    %eax,%edx
  80169f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a5:	01 c8                	add    %ecx,%eax
  8016a7:	8a 00                	mov    (%eax),%al
  8016a9:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016ab:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b1:	01 d0                	add    %edx,%eax
  8016b3:	8a 00                	mov    (%eax),%al
  8016b5:	3c 40                	cmp    $0x40,%al
  8016b7:	7e 25                	jle    8016de <str2lower+0x5c>
  8016b9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016bf:	01 d0                	add    %edx,%eax
  8016c1:	8a 00                	mov    (%eax),%al
  8016c3:	3c 5a                	cmp    $0x5a,%al
  8016c5:	7f 17                	jg     8016de <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016c7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cd:	01 d0                	add    %edx,%eax
  8016cf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d5:	01 ca                	add    %ecx,%edx
  8016d7:	8a 12                	mov    (%edx),%dl
  8016d9:	83 c2 20             	add    $0x20,%edx
  8016dc:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016de:	ff 45 fc             	incl   -0x4(%ebp)
  8016e1:	ff 75 0c             	pushl  0xc(%ebp)
  8016e4:	e8 01 f8 ff ff       	call   800eea <strlen>
  8016e9:	83 c4 04             	add    $0x4,%esp
  8016ec:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016ef:	7f a6                	jg     801697 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016f4:	c9                   	leave  
  8016f5:	c3                   	ret    

008016f6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016f6:	55                   	push   %ebp
  8016f7:	89 e5                	mov    %esp,%ebp
  8016f9:	57                   	push   %edi
  8016fa:	56                   	push   %esi
  8016fb:	53                   	push   %ebx
  8016fc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801702:	8b 55 0c             	mov    0xc(%ebp),%edx
  801705:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801708:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80170b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80170e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801711:	cd 30                	int    $0x30
  801713:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801716:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801719:	83 c4 10             	add    $0x10,%esp
  80171c:	5b                   	pop    %ebx
  80171d:	5e                   	pop    %esi
  80171e:	5f                   	pop    %edi
  80171f:	5d                   	pop    %ebp
  801720:	c3                   	ret    

00801721 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801721:	55                   	push   %ebp
  801722:	89 e5                	mov    %esp,%ebp
  801724:	83 ec 04             	sub    $0x4,%esp
  801727:	8b 45 10             	mov    0x10(%ebp),%eax
  80172a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80172d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801730:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801734:	8b 45 08             	mov    0x8(%ebp),%eax
  801737:	6a 00                	push   $0x0
  801739:	51                   	push   %ecx
  80173a:	52                   	push   %edx
  80173b:	ff 75 0c             	pushl  0xc(%ebp)
  80173e:	50                   	push   %eax
  80173f:	6a 00                	push   $0x0
  801741:	e8 b0 ff ff ff       	call   8016f6 <syscall>
  801746:	83 c4 18             	add    $0x18,%esp
}
  801749:	90                   	nop
  80174a:	c9                   	leave  
  80174b:	c3                   	ret    

0080174c <sys_cgetc>:

int
sys_cgetc(void)
{
  80174c:	55                   	push   %ebp
  80174d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	6a 00                	push   $0x0
  801759:	6a 02                	push   $0x2
  80175b:	e8 96 ff ff ff       	call   8016f6 <syscall>
  801760:	83 c4 18             	add    $0x18,%esp
}
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 03                	push   $0x3
  801774:	e8 7d ff ff ff       	call   8016f6 <syscall>
  801779:	83 c4 18             	add    $0x18,%esp
}
  80177c:	90                   	nop
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 04                	push   $0x4
  80178e:	e8 63 ff ff ff       	call   8016f6 <syscall>
  801793:	83 c4 18             	add    $0x18,%esp
}
  801796:	90                   	nop
  801797:	c9                   	leave  
  801798:	c3                   	ret    

00801799 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801799:	55                   	push   %ebp
  80179a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80179c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	52                   	push   %edx
  8017a9:	50                   	push   %eax
  8017aa:	6a 08                	push   $0x8
  8017ac:	e8 45 ff ff ff       	call   8016f6 <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
  8017b9:	56                   	push   %esi
  8017ba:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017bb:	8b 75 18             	mov    0x18(%ebp),%esi
  8017be:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017c1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ca:	56                   	push   %esi
  8017cb:	53                   	push   %ebx
  8017cc:	51                   	push   %ecx
  8017cd:	52                   	push   %edx
  8017ce:	50                   	push   %eax
  8017cf:	6a 09                	push   $0x9
  8017d1:	e8 20 ff ff ff       	call   8016f6 <syscall>
  8017d6:	83 c4 18             	add    $0x18,%esp
}
  8017d9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017dc:	5b                   	pop    %ebx
  8017dd:	5e                   	pop    %esi
  8017de:	5d                   	pop    %ebp
  8017df:	c3                   	ret    

008017e0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017e0:	55                   	push   %ebp
  8017e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 00                	push   $0x0
  8017eb:	ff 75 08             	pushl  0x8(%ebp)
  8017ee:	6a 0a                	push   $0xa
  8017f0:	e8 01 ff ff ff       	call   8016f6 <syscall>
  8017f5:	83 c4 18             	add    $0x18,%esp
}
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	ff 75 0c             	pushl  0xc(%ebp)
  801806:	ff 75 08             	pushl  0x8(%ebp)
  801809:	6a 0b                	push   $0xb
  80180b:	e8 e6 fe ff ff       	call   8016f6 <syscall>
  801810:	83 c4 18             	add    $0x18,%esp
}
  801813:	c9                   	leave  
  801814:	c3                   	ret    

00801815 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801815:	55                   	push   %ebp
  801816:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 0c                	push   $0xc
  801824:	e8 cd fe ff ff       	call   8016f6 <syscall>
  801829:	83 c4 18             	add    $0x18,%esp
}
  80182c:	c9                   	leave  
  80182d:	c3                   	ret    

0080182e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80182e:	55                   	push   %ebp
  80182f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 0d                	push   $0xd
  80183d:	e8 b4 fe ff ff       	call   8016f6 <syscall>
  801842:	83 c4 18             	add    $0x18,%esp
}
  801845:	c9                   	leave  
  801846:	c3                   	ret    

00801847 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801847:	55                   	push   %ebp
  801848:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 0e                	push   $0xe
  801856:	e8 9b fe ff ff       	call   8016f6 <syscall>
  80185b:	83 c4 18             	add    $0x18,%esp
}
  80185e:	c9                   	leave  
  80185f:	c3                   	ret    

00801860 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801860:	55                   	push   %ebp
  801861:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 0f                	push   $0xf
  80186f:	e8 82 fe ff ff       	call   8016f6 <syscall>
  801874:	83 c4 18             	add    $0x18,%esp
}
  801877:	c9                   	leave  
  801878:	c3                   	ret    

00801879 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801879:	55                   	push   %ebp
  80187a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	ff 75 08             	pushl  0x8(%ebp)
  801887:	6a 10                	push   $0x10
  801889:	e8 68 fe ff ff       	call   8016f6 <syscall>
  80188e:	83 c4 18             	add    $0x18,%esp
}
  801891:	c9                   	leave  
  801892:	c3                   	ret    

00801893 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801893:	55                   	push   %ebp
  801894:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 11                	push   $0x11
  8018a2:	e8 4f fe ff ff       	call   8016f6 <syscall>
  8018a7:	83 c4 18             	add    $0x18,%esp
}
  8018aa:	90                   	nop
  8018ab:	c9                   	leave  
  8018ac:	c3                   	ret    

008018ad <sys_cputc>:

void
sys_cputc(const char c)
{
  8018ad:	55                   	push   %ebp
  8018ae:	89 e5                	mov    %esp,%ebp
  8018b0:	83 ec 04             	sub    $0x4,%esp
  8018b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018b9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	50                   	push   %eax
  8018c6:	6a 01                	push   $0x1
  8018c8:	e8 29 fe ff ff       	call   8016f6 <syscall>
  8018cd:	83 c4 18             	add    $0x18,%esp
}
  8018d0:	90                   	nop
  8018d1:	c9                   	leave  
  8018d2:	c3                   	ret    

008018d3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018d3:	55                   	push   %ebp
  8018d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 14                	push   $0x14
  8018e2:	e8 0f fe ff ff       	call   8016f6 <syscall>
  8018e7:	83 c4 18             	add    $0x18,%esp
}
  8018ea:	90                   	nop
  8018eb:	c9                   	leave  
  8018ec:	c3                   	ret    

008018ed <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018ed:	55                   	push   %ebp
  8018ee:	89 e5                	mov    %esp,%ebp
  8018f0:	83 ec 04             	sub    $0x4,%esp
  8018f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018f6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018f9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018fc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801900:	8b 45 08             	mov    0x8(%ebp),%eax
  801903:	6a 00                	push   $0x0
  801905:	51                   	push   %ecx
  801906:	52                   	push   %edx
  801907:	ff 75 0c             	pushl  0xc(%ebp)
  80190a:	50                   	push   %eax
  80190b:	6a 15                	push   $0x15
  80190d:	e8 e4 fd ff ff       	call   8016f6 <syscall>
  801912:	83 c4 18             	add    $0x18,%esp
}
  801915:	c9                   	leave  
  801916:	c3                   	ret    

00801917 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801917:	55                   	push   %ebp
  801918:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80191a:	8b 55 10             	mov    0x10(%ebp),%edx
  80191d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	52                   	push   %edx
  801925:	50                   	push   %eax
  801926:	ff 75 08             	pushl  0x8(%ebp)
  801929:	6a 16                	push   $0x16
  80192b:	e8 c6 fd ff ff       	call   8016f6 <syscall>
  801930:	83 c4 18             	add    $0x18,%esp
}
  801933:	c9                   	leave  
  801934:	c3                   	ret    

00801935 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801935:	55                   	push   %ebp
  801936:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801938:	8b 55 0c             	mov    0xc(%ebp),%edx
  80193b:	8b 45 08             	mov    0x8(%ebp),%eax
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	52                   	push   %edx
  801945:	50                   	push   %eax
  801946:	6a 17                	push   $0x17
  801948:	e8 a9 fd ff ff       	call   8016f6 <syscall>
  80194d:	83 c4 18             	add    $0x18,%esp
}
  801950:	c9                   	leave  
  801951:	c3                   	ret    

00801952 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801952:	55                   	push   %ebp
  801953:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801955:	8b 55 0c             	mov    0xc(%ebp),%edx
  801958:	8b 45 08             	mov    0x8(%ebp),%eax
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	52                   	push   %edx
  801962:	50                   	push   %eax
  801963:	6a 18                	push   $0x18
  801965:	e8 8c fd ff ff       	call   8016f6 <syscall>
  80196a:	83 c4 18             	add    $0x18,%esp
}
  80196d:	c9                   	leave  
  80196e:	c3                   	ret    

0080196f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80196f:	55                   	push   %ebp
  801970:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801972:	8b 45 08             	mov    0x8(%ebp),%eax
  801975:	6a 00                	push   $0x0
  801977:	ff 75 14             	pushl  0x14(%ebp)
  80197a:	ff 75 10             	pushl  0x10(%ebp)
  80197d:	ff 75 0c             	pushl  0xc(%ebp)
  801980:	50                   	push   %eax
  801981:	6a 19                	push   $0x19
  801983:	e8 6e fd ff ff       	call   8016f6 <syscall>
  801988:	83 c4 18             	add    $0x18,%esp
}
  80198b:	c9                   	leave  
  80198c:	c3                   	ret    

0080198d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80198d:	55                   	push   %ebp
  80198e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801990:	8b 45 08             	mov    0x8(%ebp),%eax
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	50                   	push   %eax
  80199c:	6a 1a                	push   $0x1a
  80199e:	e8 53 fd ff ff       	call   8016f6 <syscall>
  8019a3:	83 c4 18             	add    $0x18,%esp
}
  8019a6:	90                   	nop
  8019a7:	c9                   	leave  
  8019a8:	c3                   	ret    

008019a9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019a9:	55                   	push   %ebp
  8019aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	50                   	push   %eax
  8019b8:	6a 1b                	push   $0x1b
  8019ba:	e8 37 fd ff ff       	call   8016f6 <syscall>
  8019bf:	83 c4 18             	add    $0x18,%esp
}
  8019c2:	c9                   	leave  
  8019c3:	c3                   	ret    

008019c4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019c4:	55                   	push   %ebp
  8019c5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019c7:	6a 00                	push   $0x0
  8019c9:	6a 00                	push   $0x0
  8019cb:	6a 00                	push   $0x0
  8019cd:	6a 00                	push   $0x0
  8019cf:	6a 00                	push   $0x0
  8019d1:	6a 05                	push   $0x5
  8019d3:	e8 1e fd ff ff       	call   8016f6 <syscall>
  8019d8:	83 c4 18             	add    $0x18,%esp
}
  8019db:	c9                   	leave  
  8019dc:	c3                   	ret    

008019dd <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019dd:	55                   	push   %ebp
  8019de:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	6a 00                	push   $0x0
  8019e8:	6a 00                	push   $0x0
  8019ea:	6a 06                	push   $0x6
  8019ec:	e8 05 fd ff ff       	call   8016f6 <syscall>
  8019f1:	83 c4 18             	add    $0x18,%esp
}
  8019f4:	c9                   	leave  
  8019f5:	c3                   	ret    

008019f6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019f6:	55                   	push   %ebp
  8019f7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 00                	push   $0x0
  801a01:	6a 00                	push   $0x0
  801a03:	6a 07                	push   $0x7
  801a05:	e8 ec fc ff ff       	call   8016f6 <syscall>
  801a0a:	83 c4 18             	add    $0x18,%esp
}
  801a0d:	c9                   	leave  
  801a0e:	c3                   	ret    

00801a0f <sys_exit_env>:


void sys_exit_env(void)
{
  801a0f:	55                   	push   %ebp
  801a10:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 1c                	push   $0x1c
  801a1e:	e8 d3 fc ff ff       	call   8016f6 <syscall>
  801a23:	83 c4 18             	add    $0x18,%esp
}
  801a26:	90                   	nop
  801a27:	c9                   	leave  
  801a28:	c3                   	ret    

00801a29 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a29:	55                   	push   %ebp
  801a2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	ff 75 10             	pushl  0x10(%ebp)
  801a33:	ff 75 0c             	pushl  0xc(%ebp)
  801a36:	ff 75 08             	pushl  0x8(%ebp)
  801a39:	6a 13                	push   $0x13
  801a3b:	e8 b6 fc ff ff       	call   8016f6 <syscall>
  801a40:	83 c4 18             	add    $0x18,%esp
	return ;
  801a43:	90                   	nop
}
  801a44:	c9                   	leave  
  801a45:	c3                   	ret    

00801a46 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a46:	55                   	push   %ebp
  801a47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a49:	6a 00                	push   $0x0
  801a4b:	6a 00                	push   $0x0
  801a4d:	6a 00                	push   $0x0
  801a4f:	6a 00                	push   $0x0
  801a51:	6a 00                	push   $0x0
  801a53:	6a 1e                	push   $0x1e
  801a55:	e8 9c fc ff ff       	call   8016f6 <syscall>
  801a5a:	83 c4 18             	add    $0x18,%esp
}
  801a5d:	c9                   	leave  
  801a5e:	c3                   	ret    

00801a5f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a5f:	55                   	push   %ebp
  801a60:	89 e5                	mov    %esp,%ebp
  801a62:	83 ec 04             	sub    $0x4,%esp
  801a65:	8b 45 08             	mov    0x8(%ebp),%eax
  801a68:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a6b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a6f:	6a 00                	push   $0x0
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	6a 00                	push   $0x0
  801a77:	50                   	push   %eax
  801a78:	6a 1f                	push   $0x1f
  801a7a:	e8 77 fc ff ff       	call   8016f6 <syscall>
  801a7f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a82:	90                   	nop
}
  801a83:	c9                   	leave  
  801a84:	c3                   	ret    

00801a85 <rsttst>:
void rsttst()
{
  801a85:	55                   	push   %ebp
  801a86:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a88:	6a 00                	push   $0x0
  801a8a:	6a 00                	push   $0x0
  801a8c:	6a 00                	push   $0x0
  801a8e:	6a 00                	push   $0x0
  801a90:	6a 00                	push   $0x0
  801a92:	6a 21                	push   $0x21
  801a94:	e8 5d fc ff ff       	call   8016f6 <syscall>
  801a99:	83 c4 18             	add    $0x18,%esp
	return ;
  801a9c:	90                   	nop
}
  801a9d:	c9                   	leave  
  801a9e:	c3                   	ret    

00801a9f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a9f:	55                   	push   %ebp
  801aa0:	89 e5                	mov    %esp,%ebp
  801aa2:	83 ec 04             	sub    $0x4,%esp
  801aa5:	8b 45 14             	mov    0x14(%ebp),%eax
  801aa8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801aab:	8b 55 18             	mov    0x18(%ebp),%edx
  801aae:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ab2:	52                   	push   %edx
  801ab3:	50                   	push   %eax
  801ab4:	ff 75 10             	pushl  0x10(%ebp)
  801ab7:	ff 75 0c             	pushl  0xc(%ebp)
  801aba:	ff 75 08             	pushl  0x8(%ebp)
  801abd:	6a 20                	push   $0x20
  801abf:	e8 32 fc ff ff       	call   8016f6 <syscall>
  801ac4:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac7:	90                   	nop
}
  801ac8:	c9                   	leave  
  801ac9:	c3                   	ret    

00801aca <chktst>:
void chktst(uint32 n)
{
  801aca:	55                   	push   %ebp
  801acb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	ff 75 08             	pushl  0x8(%ebp)
  801ad8:	6a 22                	push   $0x22
  801ada:	e8 17 fc ff ff       	call   8016f6 <syscall>
  801adf:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae2:	90                   	nop
}
  801ae3:	c9                   	leave  
  801ae4:	c3                   	ret    

00801ae5 <inctst>:

void inctst()
{
  801ae5:	55                   	push   %ebp
  801ae6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	6a 00                	push   $0x0
  801af2:	6a 23                	push   $0x23
  801af4:	e8 fd fb ff ff       	call   8016f6 <syscall>
  801af9:	83 c4 18             	add    $0x18,%esp
	return ;
  801afc:	90                   	nop
}
  801afd:	c9                   	leave  
  801afe:	c3                   	ret    

00801aff <gettst>:
uint32 gettst()
{
  801aff:	55                   	push   %ebp
  801b00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b02:	6a 00                	push   $0x0
  801b04:	6a 00                	push   $0x0
  801b06:	6a 00                	push   $0x0
  801b08:	6a 00                	push   $0x0
  801b0a:	6a 00                	push   $0x0
  801b0c:	6a 24                	push   $0x24
  801b0e:	e8 e3 fb ff ff       	call   8016f6 <syscall>
  801b13:	83 c4 18             	add    $0x18,%esp
}
  801b16:	c9                   	leave  
  801b17:	c3                   	ret    

00801b18 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b18:	55                   	push   %ebp
  801b19:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b1b:	6a 00                	push   $0x0
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 00                	push   $0x0
  801b21:	6a 00                	push   $0x0
  801b23:	6a 00                	push   $0x0
  801b25:	6a 25                	push   $0x25
  801b27:	e8 ca fb ff ff       	call   8016f6 <syscall>
  801b2c:	83 c4 18             	add    $0x18,%esp
  801b2f:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b34:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b39:	c9                   	leave  
  801b3a:	c3                   	ret    

00801b3b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b3b:	55                   	push   %ebp
  801b3c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b46:	6a 00                	push   $0x0
  801b48:	6a 00                	push   $0x0
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	ff 75 08             	pushl  0x8(%ebp)
  801b51:	6a 26                	push   $0x26
  801b53:	e8 9e fb ff ff       	call   8016f6 <syscall>
  801b58:	83 c4 18             	add    $0x18,%esp
	return ;
  801b5b:	90                   	nop
}
  801b5c:	c9                   	leave  
  801b5d:	c3                   	ret    

00801b5e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b5e:	55                   	push   %ebp
  801b5f:	89 e5                	mov    %esp,%ebp
  801b61:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b62:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b65:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b68:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6e:	6a 00                	push   $0x0
  801b70:	53                   	push   %ebx
  801b71:	51                   	push   %ecx
  801b72:	52                   	push   %edx
  801b73:	50                   	push   %eax
  801b74:	6a 27                	push   $0x27
  801b76:	e8 7b fb ff ff       	call   8016f6 <syscall>
  801b7b:	83 c4 18             	add    $0x18,%esp
}
  801b7e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b81:	c9                   	leave  
  801b82:	c3                   	ret    

00801b83 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b83:	55                   	push   %ebp
  801b84:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b86:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b89:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8c:	6a 00                	push   $0x0
  801b8e:	6a 00                	push   $0x0
  801b90:	6a 00                	push   $0x0
  801b92:	52                   	push   %edx
  801b93:	50                   	push   %eax
  801b94:	6a 28                	push   $0x28
  801b96:	e8 5b fb ff ff       	call   8016f6 <syscall>
  801b9b:	83 c4 18             	add    $0x18,%esp
}
  801b9e:	c9                   	leave  
  801b9f:	c3                   	ret    

00801ba0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ba0:	55                   	push   %ebp
  801ba1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ba3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ba6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ba9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bac:	6a 00                	push   $0x0
  801bae:	51                   	push   %ecx
  801baf:	ff 75 10             	pushl  0x10(%ebp)
  801bb2:	52                   	push   %edx
  801bb3:	50                   	push   %eax
  801bb4:	6a 29                	push   $0x29
  801bb6:	e8 3b fb ff ff       	call   8016f6 <syscall>
  801bbb:	83 c4 18             	add    $0x18,%esp
}
  801bbe:	c9                   	leave  
  801bbf:	c3                   	ret    

00801bc0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bc0:	55                   	push   %ebp
  801bc1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bc3:	6a 00                	push   $0x0
  801bc5:	6a 00                	push   $0x0
  801bc7:	ff 75 10             	pushl  0x10(%ebp)
  801bca:	ff 75 0c             	pushl  0xc(%ebp)
  801bcd:	ff 75 08             	pushl  0x8(%ebp)
  801bd0:	6a 12                	push   $0x12
  801bd2:	e8 1f fb ff ff       	call   8016f6 <syscall>
  801bd7:	83 c4 18             	add    $0x18,%esp
	return ;
  801bda:	90                   	nop
}
  801bdb:	c9                   	leave  
  801bdc:	c3                   	ret    

00801bdd <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bdd:	55                   	push   %ebp
  801bde:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801be0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801be3:	8b 45 08             	mov    0x8(%ebp),%eax
  801be6:	6a 00                	push   $0x0
  801be8:	6a 00                	push   $0x0
  801bea:	6a 00                	push   $0x0
  801bec:	52                   	push   %edx
  801bed:	50                   	push   %eax
  801bee:	6a 2a                	push   $0x2a
  801bf0:	e8 01 fb ff ff       	call   8016f6 <syscall>
  801bf5:	83 c4 18             	add    $0x18,%esp
	return;
  801bf8:	90                   	nop
}
  801bf9:	c9                   	leave  
  801bfa:	c3                   	ret    

00801bfb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bfb:	55                   	push   %ebp
  801bfc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bfe:	6a 00                	push   $0x0
  801c00:	6a 00                	push   $0x0
  801c02:	6a 00                	push   $0x0
  801c04:	6a 00                	push   $0x0
  801c06:	6a 00                	push   $0x0
  801c08:	6a 2b                	push   $0x2b
  801c0a:	e8 e7 fa ff ff       	call   8016f6 <syscall>
  801c0f:	83 c4 18             	add    $0x18,%esp
}
  801c12:	c9                   	leave  
  801c13:	c3                   	ret    

00801c14 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c14:	55                   	push   %ebp
  801c15:	89 e5                	mov    %esp,%ebp
  801c17:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c1a:	83 ec 04             	sub    $0x4,%esp
  801c1d:	68 a8 29 80 00       	push   $0x8029a8
  801c22:	68 0a 01 00 00       	push   $0x10a
  801c27:	68 b8 29 80 00       	push   $0x8029b8
  801c2c:	e8 12 e9 ff ff       	call   800543 <_panic>

00801c31 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c31:	55                   	push   %ebp
  801c32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c34:	6a 00                	push   $0x0
  801c36:	6a 00                	push   $0x0
  801c38:	6a 00                	push   $0x0
  801c3a:	ff 75 0c             	pushl  0xc(%ebp)
  801c3d:	ff 75 08             	pushl  0x8(%ebp)
  801c40:	6a 33                	push   $0x33
  801c42:	e8 af fa ff ff       	call   8016f6 <syscall>
  801c47:	83 c4 18             	add    $0x18,%esp
	return;
  801c4a:	90                   	nop
}
  801c4b:	c9                   	leave  
  801c4c:	c3                   	ret    

00801c4d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c4d:	55                   	push   %ebp
  801c4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c50:	6a 00                	push   $0x0
  801c52:	6a 00                	push   $0x0
  801c54:	6a 00                	push   $0x0
  801c56:	ff 75 0c             	pushl  0xc(%ebp)
  801c59:	ff 75 08             	pushl  0x8(%ebp)
  801c5c:	6a 34                	push   $0x34
  801c5e:	e8 93 fa ff ff       	call   8016f6 <syscall>
  801c63:	83 c4 18             	add    $0x18,%esp
	return ;
  801c66:	90                   	nop
}
  801c67:	c9                   	leave  
  801c68:	c3                   	ret    

00801c69 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c69:	55                   	push   %ebp
  801c6a:	89 e5                	mov    %esp,%ebp
  801c6c:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c6f:	8b 55 08             	mov    0x8(%ebp),%edx
  801c72:	89 d0                	mov    %edx,%eax
  801c74:	c1 e0 02             	shl    $0x2,%eax
  801c77:	01 d0                	add    %edx,%eax
  801c79:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c80:	01 d0                	add    %edx,%eax
  801c82:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c89:	01 d0                	add    %edx,%eax
  801c8b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c92:	01 d0                	add    %edx,%eax
  801c94:	c1 e0 04             	shl    $0x4,%eax
  801c97:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c9a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ca1:	0f 31                	rdtsc  
  801ca3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ca6:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801ca9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cac:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801caf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801cb2:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cb5:	eb 46                	jmp    801cfd <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801cb7:	0f 31                	rdtsc  
  801cb9:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801cbc:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801cbf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cc2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801cc5:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801cc8:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801ccb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cd1:	29 c2                	sub    %eax,%edx
  801cd3:	89 d0                	mov    %edx,%eax
  801cd5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801cd8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cde:	89 d1                	mov    %edx,%ecx
  801ce0:	29 c1                	sub    %eax,%ecx
  801ce2:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ce5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ce8:	39 c2                	cmp    %eax,%edx
  801cea:	0f 97 c0             	seta   %al
  801ced:	0f b6 c0             	movzbl %al,%eax
  801cf0:	29 c1                	sub    %eax,%ecx
  801cf2:	89 c8                	mov    %ecx,%eax
  801cf4:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cf7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cfa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d00:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801d03:	72 b2                	jb     801cb7 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801d05:	90                   	nop
  801d06:	c9                   	leave  
  801d07:	c3                   	ret    

00801d08 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801d08:	55                   	push   %ebp
  801d09:	89 e5                	mov    %esp,%ebp
  801d0b:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801d0e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801d15:	eb 03                	jmp    801d1a <busy_wait+0x12>
  801d17:	ff 45 fc             	incl   -0x4(%ebp)
  801d1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d1d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d20:	72 f5                	jb     801d17 <busy_wait+0xf>
	return i;
  801d22:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801d25:	c9                   	leave  
  801d26:	c3                   	ret    
  801d27:	90                   	nop

00801d28 <__udivdi3>:
  801d28:	55                   	push   %ebp
  801d29:	57                   	push   %edi
  801d2a:	56                   	push   %esi
  801d2b:	53                   	push   %ebx
  801d2c:	83 ec 1c             	sub    $0x1c,%esp
  801d2f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d33:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d37:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d3b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d3f:	89 ca                	mov    %ecx,%edx
  801d41:	89 f8                	mov    %edi,%eax
  801d43:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d47:	85 f6                	test   %esi,%esi
  801d49:	75 2d                	jne    801d78 <__udivdi3+0x50>
  801d4b:	39 cf                	cmp    %ecx,%edi
  801d4d:	77 65                	ja     801db4 <__udivdi3+0x8c>
  801d4f:	89 fd                	mov    %edi,%ebp
  801d51:	85 ff                	test   %edi,%edi
  801d53:	75 0b                	jne    801d60 <__udivdi3+0x38>
  801d55:	b8 01 00 00 00       	mov    $0x1,%eax
  801d5a:	31 d2                	xor    %edx,%edx
  801d5c:	f7 f7                	div    %edi
  801d5e:	89 c5                	mov    %eax,%ebp
  801d60:	31 d2                	xor    %edx,%edx
  801d62:	89 c8                	mov    %ecx,%eax
  801d64:	f7 f5                	div    %ebp
  801d66:	89 c1                	mov    %eax,%ecx
  801d68:	89 d8                	mov    %ebx,%eax
  801d6a:	f7 f5                	div    %ebp
  801d6c:	89 cf                	mov    %ecx,%edi
  801d6e:	89 fa                	mov    %edi,%edx
  801d70:	83 c4 1c             	add    $0x1c,%esp
  801d73:	5b                   	pop    %ebx
  801d74:	5e                   	pop    %esi
  801d75:	5f                   	pop    %edi
  801d76:	5d                   	pop    %ebp
  801d77:	c3                   	ret    
  801d78:	39 ce                	cmp    %ecx,%esi
  801d7a:	77 28                	ja     801da4 <__udivdi3+0x7c>
  801d7c:	0f bd fe             	bsr    %esi,%edi
  801d7f:	83 f7 1f             	xor    $0x1f,%edi
  801d82:	75 40                	jne    801dc4 <__udivdi3+0x9c>
  801d84:	39 ce                	cmp    %ecx,%esi
  801d86:	72 0a                	jb     801d92 <__udivdi3+0x6a>
  801d88:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d8c:	0f 87 9e 00 00 00    	ja     801e30 <__udivdi3+0x108>
  801d92:	b8 01 00 00 00       	mov    $0x1,%eax
  801d97:	89 fa                	mov    %edi,%edx
  801d99:	83 c4 1c             	add    $0x1c,%esp
  801d9c:	5b                   	pop    %ebx
  801d9d:	5e                   	pop    %esi
  801d9e:	5f                   	pop    %edi
  801d9f:	5d                   	pop    %ebp
  801da0:	c3                   	ret    
  801da1:	8d 76 00             	lea    0x0(%esi),%esi
  801da4:	31 ff                	xor    %edi,%edi
  801da6:	31 c0                	xor    %eax,%eax
  801da8:	89 fa                	mov    %edi,%edx
  801daa:	83 c4 1c             	add    $0x1c,%esp
  801dad:	5b                   	pop    %ebx
  801dae:	5e                   	pop    %esi
  801daf:	5f                   	pop    %edi
  801db0:	5d                   	pop    %ebp
  801db1:	c3                   	ret    
  801db2:	66 90                	xchg   %ax,%ax
  801db4:	89 d8                	mov    %ebx,%eax
  801db6:	f7 f7                	div    %edi
  801db8:	31 ff                	xor    %edi,%edi
  801dba:	89 fa                	mov    %edi,%edx
  801dbc:	83 c4 1c             	add    $0x1c,%esp
  801dbf:	5b                   	pop    %ebx
  801dc0:	5e                   	pop    %esi
  801dc1:	5f                   	pop    %edi
  801dc2:	5d                   	pop    %ebp
  801dc3:	c3                   	ret    
  801dc4:	bd 20 00 00 00       	mov    $0x20,%ebp
  801dc9:	89 eb                	mov    %ebp,%ebx
  801dcb:	29 fb                	sub    %edi,%ebx
  801dcd:	89 f9                	mov    %edi,%ecx
  801dcf:	d3 e6                	shl    %cl,%esi
  801dd1:	89 c5                	mov    %eax,%ebp
  801dd3:	88 d9                	mov    %bl,%cl
  801dd5:	d3 ed                	shr    %cl,%ebp
  801dd7:	89 e9                	mov    %ebp,%ecx
  801dd9:	09 f1                	or     %esi,%ecx
  801ddb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ddf:	89 f9                	mov    %edi,%ecx
  801de1:	d3 e0                	shl    %cl,%eax
  801de3:	89 c5                	mov    %eax,%ebp
  801de5:	89 d6                	mov    %edx,%esi
  801de7:	88 d9                	mov    %bl,%cl
  801de9:	d3 ee                	shr    %cl,%esi
  801deb:	89 f9                	mov    %edi,%ecx
  801ded:	d3 e2                	shl    %cl,%edx
  801def:	8b 44 24 08          	mov    0x8(%esp),%eax
  801df3:	88 d9                	mov    %bl,%cl
  801df5:	d3 e8                	shr    %cl,%eax
  801df7:	09 c2                	or     %eax,%edx
  801df9:	89 d0                	mov    %edx,%eax
  801dfb:	89 f2                	mov    %esi,%edx
  801dfd:	f7 74 24 0c          	divl   0xc(%esp)
  801e01:	89 d6                	mov    %edx,%esi
  801e03:	89 c3                	mov    %eax,%ebx
  801e05:	f7 e5                	mul    %ebp
  801e07:	39 d6                	cmp    %edx,%esi
  801e09:	72 19                	jb     801e24 <__udivdi3+0xfc>
  801e0b:	74 0b                	je     801e18 <__udivdi3+0xf0>
  801e0d:	89 d8                	mov    %ebx,%eax
  801e0f:	31 ff                	xor    %edi,%edi
  801e11:	e9 58 ff ff ff       	jmp    801d6e <__udivdi3+0x46>
  801e16:	66 90                	xchg   %ax,%ax
  801e18:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e1c:	89 f9                	mov    %edi,%ecx
  801e1e:	d3 e2                	shl    %cl,%edx
  801e20:	39 c2                	cmp    %eax,%edx
  801e22:	73 e9                	jae    801e0d <__udivdi3+0xe5>
  801e24:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e27:	31 ff                	xor    %edi,%edi
  801e29:	e9 40 ff ff ff       	jmp    801d6e <__udivdi3+0x46>
  801e2e:	66 90                	xchg   %ax,%ax
  801e30:	31 c0                	xor    %eax,%eax
  801e32:	e9 37 ff ff ff       	jmp    801d6e <__udivdi3+0x46>
  801e37:	90                   	nop

00801e38 <__umoddi3>:
  801e38:	55                   	push   %ebp
  801e39:	57                   	push   %edi
  801e3a:	56                   	push   %esi
  801e3b:	53                   	push   %ebx
  801e3c:	83 ec 1c             	sub    $0x1c,%esp
  801e3f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e43:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e47:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e4b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e4f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e53:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e57:	89 f3                	mov    %esi,%ebx
  801e59:	89 fa                	mov    %edi,%edx
  801e5b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e5f:	89 34 24             	mov    %esi,(%esp)
  801e62:	85 c0                	test   %eax,%eax
  801e64:	75 1a                	jne    801e80 <__umoddi3+0x48>
  801e66:	39 f7                	cmp    %esi,%edi
  801e68:	0f 86 a2 00 00 00    	jbe    801f10 <__umoddi3+0xd8>
  801e6e:	89 c8                	mov    %ecx,%eax
  801e70:	89 f2                	mov    %esi,%edx
  801e72:	f7 f7                	div    %edi
  801e74:	89 d0                	mov    %edx,%eax
  801e76:	31 d2                	xor    %edx,%edx
  801e78:	83 c4 1c             	add    $0x1c,%esp
  801e7b:	5b                   	pop    %ebx
  801e7c:	5e                   	pop    %esi
  801e7d:	5f                   	pop    %edi
  801e7e:	5d                   	pop    %ebp
  801e7f:	c3                   	ret    
  801e80:	39 f0                	cmp    %esi,%eax
  801e82:	0f 87 ac 00 00 00    	ja     801f34 <__umoddi3+0xfc>
  801e88:	0f bd e8             	bsr    %eax,%ebp
  801e8b:	83 f5 1f             	xor    $0x1f,%ebp
  801e8e:	0f 84 ac 00 00 00    	je     801f40 <__umoddi3+0x108>
  801e94:	bf 20 00 00 00       	mov    $0x20,%edi
  801e99:	29 ef                	sub    %ebp,%edi
  801e9b:	89 fe                	mov    %edi,%esi
  801e9d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ea1:	89 e9                	mov    %ebp,%ecx
  801ea3:	d3 e0                	shl    %cl,%eax
  801ea5:	89 d7                	mov    %edx,%edi
  801ea7:	89 f1                	mov    %esi,%ecx
  801ea9:	d3 ef                	shr    %cl,%edi
  801eab:	09 c7                	or     %eax,%edi
  801ead:	89 e9                	mov    %ebp,%ecx
  801eaf:	d3 e2                	shl    %cl,%edx
  801eb1:	89 14 24             	mov    %edx,(%esp)
  801eb4:	89 d8                	mov    %ebx,%eax
  801eb6:	d3 e0                	shl    %cl,%eax
  801eb8:	89 c2                	mov    %eax,%edx
  801eba:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ebe:	d3 e0                	shl    %cl,%eax
  801ec0:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ec4:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ec8:	89 f1                	mov    %esi,%ecx
  801eca:	d3 e8                	shr    %cl,%eax
  801ecc:	09 d0                	or     %edx,%eax
  801ece:	d3 eb                	shr    %cl,%ebx
  801ed0:	89 da                	mov    %ebx,%edx
  801ed2:	f7 f7                	div    %edi
  801ed4:	89 d3                	mov    %edx,%ebx
  801ed6:	f7 24 24             	mull   (%esp)
  801ed9:	89 c6                	mov    %eax,%esi
  801edb:	89 d1                	mov    %edx,%ecx
  801edd:	39 d3                	cmp    %edx,%ebx
  801edf:	0f 82 87 00 00 00    	jb     801f6c <__umoddi3+0x134>
  801ee5:	0f 84 91 00 00 00    	je     801f7c <__umoddi3+0x144>
  801eeb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801eef:	29 f2                	sub    %esi,%edx
  801ef1:	19 cb                	sbb    %ecx,%ebx
  801ef3:	89 d8                	mov    %ebx,%eax
  801ef5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ef9:	d3 e0                	shl    %cl,%eax
  801efb:	89 e9                	mov    %ebp,%ecx
  801efd:	d3 ea                	shr    %cl,%edx
  801eff:	09 d0                	or     %edx,%eax
  801f01:	89 e9                	mov    %ebp,%ecx
  801f03:	d3 eb                	shr    %cl,%ebx
  801f05:	89 da                	mov    %ebx,%edx
  801f07:	83 c4 1c             	add    $0x1c,%esp
  801f0a:	5b                   	pop    %ebx
  801f0b:	5e                   	pop    %esi
  801f0c:	5f                   	pop    %edi
  801f0d:	5d                   	pop    %ebp
  801f0e:	c3                   	ret    
  801f0f:	90                   	nop
  801f10:	89 fd                	mov    %edi,%ebp
  801f12:	85 ff                	test   %edi,%edi
  801f14:	75 0b                	jne    801f21 <__umoddi3+0xe9>
  801f16:	b8 01 00 00 00       	mov    $0x1,%eax
  801f1b:	31 d2                	xor    %edx,%edx
  801f1d:	f7 f7                	div    %edi
  801f1f:	89 c5                	mov    %eax,%ebp
  801f21:	89 f0                	mov    %esi,%eax
  801f23:	31 d2                	xor    %edx,%edx
  801f25:	f7 f5                	div    %ebp
  801f27:	89 c8                	mov    %ecx,%eax
  801f29:	f7 f5                	div    %ebp
  801f2b:	89 d0                	mov    %edx,%eax
  801f2d:	e9 44 ff ff ff       	jmp    801e76 <__umoddi3+0x3e>
  801f32:	66 90                	xchg   %ax,%ax
  801f34:	89 c8                	mov    %ecx,%eax
  801f36:	89 f2                	mov    %esi,%edx
  801f38:	83 c4 1c             	add    $0x1c,%esp
  801f3b:	5b                   	pop    %ebx
  801f3c:	5e                   	pop    %esi
  801f3d:	5f                   	pop    %edi
  801f3e:	5d                   	pop    %ebp
  801f3f:	c3                   	ret    
  801f40:	3b 04 24             	cmp    (%esp),%eax
  801f43:	72 06                	jb     801f4b <__umoddi3+0x113>
  801f45:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f49:	77 0f                	ja     801f5a <__umoddi3+0x122>
  801f4b:	89 f2                	mov    %esi,%edx
  801f4d:	29 f9                	sub    %edi,%ecx
  801f4f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f53:	89 14 24             	mov    %edx,(%esp)
  801f56:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f5a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f5e:	8b 14 24             	mov    (%esp),%edx
  801f61:	83 c4 1c             	add    $0x1c,%esp
  801f64:	5b                   	pop    %ebx
  801f65:	5e                   	pop    %esi
  801f66:	5f                   	pop    %edi
  801f67:	5d                   	pop    %ebp
  801f68:	c3                   	ret    
  801f69:	8d 76 00             	lea    0x0(%esi),%esi
  801f6c:	2b 04 24             	sub    (%esp),%eax
  801f6f:	19 fa                	sbb    %edi,%edx
  801f71:	89 d1                	mov    %edx,%ecx
  801f73:	89 c6                	mov    %eax,%esi
  801f75:	e9 71 ff ff ff       	jmp    801eeb <__umoddi3+0xb3>
  801f7a:	66 90                	xchg   %ax,%ax
  801f7c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f80:	72 ea                	jb     801f6c <__umoddi3+0x134>
  801f82:	89 d9                	mov    %ebx,%ecx
  801f84:	e9 62 ff ff ff       	jmp    801eeb <__umoddi3+0xb3>
