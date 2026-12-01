
obj/user/tst_chan_all_master:     file format elf32-i386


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
  800031:	e8 4f 02 00 00       	call   800285 <libmain>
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
  80003e:	81 ec fc 00 00 00    	sub    $0xfc,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	cprintf_colored(TEXT_yellow,"==============================================\n");
  80004e:	83 ec 08             	sub    $0x8,%esp
  800051:	68 40 1f 80 00       	push   $0x801f40
  800056:	6a 0e                	push   $0xe
  800058:	e8 84 07 00 00       	call   8007e1 <cprintf_colored>
  80005d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 70 1f 80 00       	push   $0x801f70
  800068:	6a 0e                	push   $0xe
  80006a:	e8 72 07 00 00       	call   8007e1 <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"==============================================\n");
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 40 1f 80 00       	push   $0x801f40
  80007a:	6a 0e                	push   $0xe
  80007c:	e8 60 07 00 00       	call   8007e1 <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp


	int envID = sys_getenvid();
  800084:	e8 de 18 00 00       	call   801967 <sys_getenvid>
  800089:	89 45 d8             	mov    %eax,-0x28(%ebp)
	char slavesCnt[10];
#if __AUTOGRADE__
	int numOfSlaves = 7 ;
  80008c:	c7 45 e4 07 00 00 00 	movl   $0x7,-0x1c(%ebp)
	cprintf("Enter the number of Slave Programs: %d\n", numOfSlaves);
  800093:	83 ec 08             	sub    $0x8,%esp
  800096:	ff 75 e4             	pushl  -0x1c(%ebp)
  800099:	68 cc 1f 80 00       	push   $0x801fcc
  80009e:	e8 11 07 00 00       	call   8007b4 <cprintf>
  8000a3:	83 c4 10             	add    $0x10,%esp
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  8000a6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8000ad:	eb 68                	jmp    800117 <_main+0xdf>
	{
		id = sys_create_env("tstChanAllSlave", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8000af:	a1 20 30 80 00       	mov    0x803020,%eax
  8000b4:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  8000ba:	a1 20 30 80 00       	mov    0x803020,%eax
  8000bf:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  8000c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8000ca:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  8000d0:	51                   	push   %ecx
  8000d1:	52                   	push   %edx
  8000d2:	50                   	push   %eax
  8000d3:	68 f4 1f 80 00       	push   $0x801ff4
  8000d8:	e8 35 18 00 00       	call   801912 <sys_create_env>
  8000dd:	83 c4 10             	add    $0x10,%esp
  8000e0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  8000e3:	83 7d d4 ee          	cmpl   $0xffffffee,-0x2c(%ebp)
  8000e7:	75 1d                	jne    800106 <_main+0xce>
		{
			cprintf_colored(TEXT_TESTERR_CLR, "\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  8000e9:	83 ec 04             	sub    $0x4,%esp
  8000ec:	ff 75 e0             	pushl  -0x20(%ebp)
  8000ef:	68 04 20 80 00       	push   $0x802004
  8000f4:	6a 0c                	push   $0xc
  8000f6:	e8 e6 06 00 00       	call   8007e1 <cprintf_colored>
  8000fb:	83 c4 10             	add    $0x10,%esp
			numOfSlaves = i;
  8000fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800101:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			break;
  800104:	eb 19                	jmp    80011f <_main+0xe7>
		}
		sys_run_env(id);
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	ff 75 d4             	pushl  -0x2c(%ebp)
  80010c:	e8 1f 18 00 00       	call   801930 <sys_run_env>
  800111:	83 c4 10             	add    $0x10,%esp
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  800114:	ff 45 e0             	incl   -0x20(%ebp)
  800117:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80011a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80011d:	7c 90                	jl     8000af <_main+0x77>
		}
		sys_run_env(id);
	}

	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
  80011f:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%ebp)
	char cmd1[64] = "__GetChanQueueSize__";
  800126:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800129:	bb 56 21 80 00       	mov    $0x802156,%ebx
  80012e:	ba 15 00 00 00       	mov    $0x15,%edx
  800133:	89 c7                	mov    %eax,%edi
  800135:	89 de                	mov    %ebx,%esi
  800137:	89 d1                	mov    %edx,%ecx
  800139:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80013b:	8d 55 99             	lea    -0x67(%ebp),%edx
  80013e:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800143:	b0 00                	mov    $0x0,%al
  800145:	89 d7                	mov    %edx,%edi
  800147:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, (uint32)(&numOfBlockedProcesses));
  800149:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  80014c:	83 ec 08             	sub    $0x8,%esp
  80014f:	50                   	push   %eax
  800150:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800153:	50                   	push   %eax
  800154:	e8 27 1a 00 00       	call   801b80 <sys_utilities>
  800159:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  80015c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	while (numOfBlockedProcesses != numOfSlaves)
  800163:	eb 75                	jmp    8001da <_main+0x1a2>
	{
		env_sleep(5000);
  800165:	83 ec 0c             	sub    $0xc,%esp
  800168:	68 88 13 00 00       	push   $0x1388
  80016d:	e8 9a 1a 00 00       	call   801c0c <env_sleep>
  800172:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  800175:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800178:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80017b:	75 1b                	jne    800198 <_main+0x160>
		{
			panic("%~test channels failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves, numOfBlockedProcesses);
  80017d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  800180:	83 ec 0c             	sub    $0xc,%esp
  800183:	50                   	push   %eax
  800184:	ff 75 e4             	pushl  -0x1c(%ebp)
  800187:	68 5c 20 80 00       	push   $0x80205c
  80018c:	6a 33                	push   $0x33
  80018e:	68 b5 20 80 00       	push   $0x8020b5
  800193:	e8 4e 03 00 00       	call   8004e6 <_panic>
		}
		char cmd2[64] = "__GetChanQueueSize__";
  800198:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  80019e:	bb 56 21 80 00       	mov    $0x802156,%ebx
  8001a3:	ba 15 00 00 00       	mov    $0x15,%edx
  8001a8:	89 c7                	mov    %eax,%edi
  8001aa:	89 de                	mov    %ebx,%esi
  8001ac:	89 d1                	mov    %edx,%ecx
  8001ae:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001b0:	8d 95 19 ff ff ff    	lea    -0xe7(%ebp),%edx
  8001b6:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  8001bb:	b0 00                	mov    $0x0,%al
  8001bd:	89 d7                	mov    %edx,%edi
  8001bf:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
  8001c1:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	50                   	push   %eax
  8001c8:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001ce:	50                   	push   %eax
  8001cf:	e8 ac 19 00 00       	call   801b80 <sys_utilities>
  8001d4:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  8001d7:	ff 45 dc             	incl   -0x24(%ebp)
	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
	char cmd1[64] = "__GetChanQueueSize__";
	sys_utilities(cmd1, (uint32)(&numOfBlockedProcesses));
	int cnt = 0;
	while (numOfBlockedProcesses != numOfSlaves)
  8001da:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8001dd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8001e0:	75 83                	jne    800165 <_main+0x12d>
		char cmd2[64] = "__GetChanQueueSize__";
		sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
		cnt++ ;
	}

	rsttst();
  8001e2:	e8 41 18 00 00       	call   801a28 <rsttst>

	//Wakeup all
	char cmd3[64] = "__WakeupAll__";
  8001e7:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  8001ed:	bb 96 21 80 00       	mov    $0x802196,%ebx
  8001f2:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f7:	89 c7                	mov    %eax,%edi
  8001f9:	89 de                	mov    %ebx,%esi
  8001fb:	89 d1                	mov    %edx,%ecx
  8001fd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ff:	8d 95 52 ff ff ff    	lea    -0xae(%ebp),%edx
  800205:	b9 32 00 00 00       	mov    $0x32,%ecx
  80020a:	b0 00                	mov    $0x0,%al
  80020c:	89 d7                	mov    %edx,%edi
  80020e:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd3, 0);
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	6a 00                	push   $0x0
  800215:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  80021b:	50                   	push   %eax
  80021c:	e8 5f 19 00 00       	call   801b80 <sys_utilities>
  800221:	83 c4 10             	add    $0x10,%esp

	//Wait until all slave finished
	cnt = 0;
  800224:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	while (gettst() != numOfSlaves)
  80022b:	eb 2f                	jmp    80025c <_main+0x224>
	{
		env_sleep(5000);
  80022d:	83 ec 0c             	sub    $0xc,%esp
  800230:	68 88 13 00 00       	push   $0x1388
  800235:	e8 d2 19 00 00       	call   801c0c <env_sleep>
  80023a:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  80023d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800240:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800243:	75 14                	jne    800259 <_main+0x221>
		{
			panic("%~test channels failed! not all slaves finished");
  800245:	83 ec 04             	sub    $0x4,%esp
  800248:	68 d0 20 80 00       	push   $0x8020d0
  80024d:	6a 47                	push   $0x47
  80024f:	68 b5 20 80 00       	push   $0x8020b5
  800254:	e8 8d 02 00 00       	call   8004e6 <_panic>
		}
		cnt++ ;
  800259:	ff 45 dc             	incl   -0x24(%ebp)
	char cmd3[64] = "__WakeupAll__";
	sys_utilities(cmd3, 0);

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves)
  80025c:	e8 41 18 00 00       	call   801aa2 <gettst>
  800261:	89 c2                	mov    %eax,%edx
  800263:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800266:	39 c2                	cmp    %eax,%edx
  800268:	75 c3                	jne    80022d <_main+0x1f5>
			panic("%~test channels failed! not all slaves finished");
		}
		cnt++ ;
	}

	cprintf_colored(TEXT_light_green, "%~\n\nCongratulations!! Test of Channel (sleep & wakeup ALL) completed successfully!!\n\n");
  80026a:	83 ec 08             	sub    $0x8,%esp
  80026d:	68 00 21 80 00       	push   $0x802100
  800272:	6a 0a                	push   $0xa
  800274:	e8 68 05 00 00       	call   8007e1 <cprintf_colored>
  800279:	83 c4 10             	add    $0x10,%esp

	return;
  80027c:	90                   	nop
}
  80027d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800280:	5b                   	pop    %ebx
  800281:	5e                   	pop    %esi
  800282:	5f                   	pop    %edi
  800283:	5d                   	pop    %ebp
  800284:	c3                   	ret    

00800285 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800285:	55                   	push   %ebp
  800286:	89 e5                	mov    %esp,%ebp
  800288:	57                   	push   %edi
  800289:	56                   	push   %esi
  80028a:	53                   	push   %ebx
  80028b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800291:	e8 ea 16 00 00       	call   801980 <sys_getenvindex>
  800296:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800299:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80029c:	89 d0                	mov    %edx,%eax
  80029e:	c1 e0 03             	shl    $0x3,%eax
  8002a1:	01 d0                	add    %edx,%eax
  8002a3:	c1 e0 07             	shl    $0x7,%eax
  8002a6:	01 d0                	add    %edx,%eax
  8002a8:	c1 e0 02             	shl    $0x2,%eax
  8002ab:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002b0:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ba:	8a 40 18             	mov    0x18(%eax),%al
  8002bd:	84 c0                	test   %al,%al
  8002bf:	74 0d                	je     8002ce <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c6:	83 c0 18             	add    $0x18,%eax
  8002c9:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002ce:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002d2:	7e 0a                	jle    8002de <libmain+0x59>
		binaryname = argv[0];
  8002d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d7:	8b 00                	mov    (%eax),%eax
  8002d9:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002de:	83 ec 08             	sub    $0x8,%esp
  8002e1:	ff 75 0c             	pushl  0xc(%ebp)
  8002e4:	ff 75 08             	pushl  0x8(%ebp)
  8002e7:	e8 4c fd ff ff       	call   800038 <_main>
  8002ec:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002ef:	a1 00 30 80 00       	mov    0x803000,%eax
  8002f4:	85 c0                	test   %eax,%eax
  8002f6:	0f 84 b8 01 00 00    	je     8004b4 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002fc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800302:	bb 14 23 80 00       	mov    $0x802314,%ebx
  800307:	ba 0e 00 00 00       	mov    $0xe,%edx
  80030c:	89 c7                	mov    %eax,%edi
  80030e:	89 de                	mov    %ebx,%esi
  800310:	89 d1                	mov    %edx,%ecx
  800312:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800314:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80031a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80031f:	b0 00                	mov    $0x0,%al
  800321:	89 d7                	mov    %edx,%edi
  800323:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800325:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80032c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80032f:	83 ec 08             	sub    $0x8,%esp
  800332:	50                   	push   %eax
  800333:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800339:	50                   	push   %eax
  80033a:	e8 41 18 00 00       	call   801b80 <sys_utilities>
  80033f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800342:	e8 c1 13 00 00       	call   801708 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800347:	83 ec 0c             	sub    $0xc,%esp
  80034a:	68 f0 21 80 00       	push   $0x8021f0
  80034f:	e8 60 04 00 00       	call   8007b4 <cprintf>
  800354:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800357:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80035a:	85 c0                	test   %eax,%eax
  80035c:	74 58                	je     8003b6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80035e:	e8 3b 18 00 00       	call   801b9e <sys_get_optimal_num_faults>
  800363:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800366:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80036c:	bb 78 23 80 00       	mov    $0x802378,%ebx
  800371:	ba 11 00 00 00       	mov    $0x11,%edx
  800376:	89 c7                	mov    %eax,%edi
  800378:	89 de                	mov    %ebx,%esi
  80037a:	89 d1                	mov    %edx,%ecx
  80037c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80037e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800381:	b9 53 00 00 00       	mov    $0x53,%ecx
  800386:	b0 00                	mov    $0x0,%al
  800388:	89 d7                	mov    %edx,%edi
  80038a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80038c:	83 ec 08             	sub    $0x8,%esp
  80038f:	ff 75 dc             	pushl  -0x24(%ebp)
  800392:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800398:	50                   	push   %eax
  800399:	e8 e2 17 00 00       	call   801b80 <sys_utilities>
  80039e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003a1:	83 ec 08             	sub    $0x8,%esp
  8003a4:	ff 75 dc             	pushl  -0x24(%ebp)
  8003a7:	68 18 22 80 00       	push   $0x802218
  8003ac:	e8 03 04 00 00       	call   8007b4 <cprintf>
  8003b1:	83 c4 10             	add    $0x10,%esp
  8003b4:	eb 59                	jmp    80040f <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003bb:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003c6:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003cc:	83 ec 04             	sub    $0x4,%esp
  8003cf:	52                   	push   %edx
  8003d0:	50                   	push   %eax
  8003d1:	68 3c 22 80 00       	push   $0x80223c
  8003d6:	e8 d9 03 00 00       	call   8007b4 <cprintf>
  8003db:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003de:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e3:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8003e9:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ee:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8003f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f9:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003ff:	51                   	push   %ecx
  800400:	52                   	push   %edx
  800401:	50                   	push   %eax
  800402:	68 64 22 80 00       	push   $0x802264
  800407:	e8 a8 03 00 00       	call   8007b4 <cprintf>
  80040c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80040f:	a1 20 30 80 00       	mov    0x803020,%eax
  800414:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	50                   	push   %eax
  80041e:	68 bc 22 80 00       	push   $0x8022bc
  800423:	e8 8c 03 00 00       	call   8007b4 <cprintf>
  800428:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80042b:	83 ec 0c             	sub    $0xc,%esp
  80042e:	68 d0 22 80 00       	push   $0x8022d0
  800433:	e8 7c 03 00 00       	call   8007b4 <cprintf>
  800438:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80043b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800442:	eb 29                	jmp    80046d <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800444:	a1 20 30 80 00       	mov    0x803020,%eax
  800449:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80044c:	81 c2 74 04 00 00    	add    $0x474,%edx
  800452:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800456:	83 ec 04             	sub    $0x4,%esp
  800459:	50                   	push   %eax
  80045a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80045d:	68 e7 22 80 00       	push   $0x8022e7
  800462:	e8 4d 03 00 00       	call   8007b4 <cprintf>
  800467:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80046a:	ff 45 e4             	incl   -0x1c(%ebp)
  80046d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800471:	7e d1                	jle    800444 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800473:	83 ec 0c             	sub    $0xc,%esp
  800476:	68 f6 22 80 00       	push   $0x8022f6
  80047b:	e8 34 03 00 00       	call   8007b4 <cprintf>
  800480:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800483:	a1 20 30 80 00       	mov    0x803020,%eax
  800488:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80048e:	83 ec 08             	sub    $0x8,%esp
  800491:	50                   	push   %eax
  800492:	68 fa 22 80 00       	push   $0x8022fa
  800497:	e8 18 03 00 00       	call   8007b4 <cprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80049f:	83 ec 0c             	sub    $0xc,%esp
  8004a2:	68 f0 21 80 00       	push   $0x8021f0
  8004a7:	e8 08 03 00 00       	call   8007b4 <cprintf>
  8004ac:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004af:	e8 6e 12 00 00       	call   801722 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004b4:	e8 1f 00 00 00       	call   8004d8 <exit>
}
  8004b9:	90                   	nop
  8004ba:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004bd:	5b                   	pop    %ebx
  8004be:	5e                   	pop    %esi
  8004bf:	5f                   	pop    %edi
  8004c0:	5d                   	pop    %ebp
  8004c1:	c3                   	ret    

008004c2 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004c2:	55                   	push   %ebp
  8004c3:	89 e5                	mov    %esp,%ebp
  8004c5:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004c8:	83 ec 0c             	sub    $0xc,%esp
  8004cb:	6a 00                	push   $0x0
  8004cd:	e8 7a 14 00 00       	call   80194c <sys_destroy_env>
  8004d2:	83 c4 10             	add    $0x10,%esp
}
  8004d5:	90                   	nop
  8004d6:	c9                   	leave  
  8004d7:	c3                   	ret    

008004d8 <exit>:

void
exit(void)
{
  8004d8:	55                   	push   %ebp
  8004d9:	89 e5                	mov    %esp,%ebp
  8004db:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004de:	e8 cf 14 00 00       	call   8019b2 <sys_exit_env>
}
  8004e3:	90                   	nop
  8004e4:	c9                   	leave  
  8004e5:	c3                   	ret    

008004e6 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004e6:	55                   	push   %ebp
  8004e7:	89 e5                	mov    %esp,%ebp
  8004e9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004ec:	8d 45 10             	lea    0x10(%ebp),%eax
  8004ef:	83 c0 04             	add    $0x4,%eax
  8004f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004f5:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  8004fa:	85 c0                	test   %eax,%eax
  8004fc:	74 16                	je     800514 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004fe:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800503:	83 ec 08             	sub    $0x8,%esp
  800506:	50                   	push   %eax
  800507:	68 dc 23 80 00       	push   $0x8023dc
  80050c:	e8 a3 02 00 00       	call   8007b4 <cprintf>
  800511:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800514:	a1 04 30 80 00       	mov    0x803004,%eax
  800519:	83 ec 0c             	sub    $0xc,%esp
  80051c:	ff 75 0c             	pushl  0xc(%ebp)
  80051f:	ff 75 08             	pushl  0x8(%ebp)
  800522:	50                   	push   %eax
  800523:	68 e4 23 80 00       	push   $0x8023e4
  800528:	6a 74                	push   $0x74
  80052a:	e8 b2 02 00 00       	call   8007e1 <cprintf_colored>
  80052f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800532:	8b 45 10             	mov    0x10(%ebp),%eax
  800535:	83 ec 08             	sub    $0x8,%esp
  800538:	ff 75 f4             	pushl  -0xc(%ebp)
  80053b:	50                   	push   %eax
  80053c:	e8 04 02 00 00       	call   800745 <vcprintf>
  800541:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800544:	83 ec 08             	sub    $0x8,%esp
  800547:	6a 00                	push   $0x0
  800549:	68 0c 24 80 00       	push   $0x80240c
  80054e:	e8 f2 01 00 00       	call   800745 <vcprintf>
  800553:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800556:	e8 7d ff ff ff       	call   8004d8 <exit>

	// should not return here
	while (1) ;
  80055b:	eb fe                	jmp    80055b <_panic+0x75>

0080055d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80055d:	55                   	push   %ebp
  80055e:	89 e5                	mov    %esp,%ebp
  800560:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800563:	a1 20 30 80 00       	mov    0x803020,%eax
  800568:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80056e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800571:	39 c2                	cmp    %eax,%edx
  800573:	74 14                	je     800589 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800575:	83 ec 04             	sub    $0x4,%esp
  800578:	68 10 24 80 00       	push   $0x802410
  80057d:	6a 26                	push   $0x26
  80057f:	68 5c 24 80 00       	push   $0x80245c
  800584:	e8 5d ff ff ff       	call   8004e6 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800589:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800590:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800597:	e9 c5 00 00 00       	jmp    800661 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80059c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80059f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a9:	01 d0                	add    %edx,%eax
  8005ab:	8b 00                	mov    (%eax),%eax
  8005ad:	85 c0                	test   %eax,%eax
  8005af:	75 08                	jne    8005b9 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005b1:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005b4:	e9 a5 00 00 00       	jmp    80065e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005b9:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005c0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005c7:	eb 69                	jmp    800632 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8005ce:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005d4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005d7:	89 d0                	mov    %edx,%eax
  8005d9:	01 c0                	add    %eax,%eax
  8005db:	01 d0                	add    %edx,%eax
  8005dd:	c1 e0 03             	shl    $0x3,%eax
  8005e0:	01 c8                	add    %ecx,%eax
  8005e2:	8a 40 04             	mov    0x4(%eax),%al
  8005e5:	84 c0                	test   %al,%al
  8005e7:	75 46                	jne    80062f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005e9:	a1 20 30 80 00       	mov    0x803020,%eax
  8005ee:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005f4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005f7:	89 d0                	mov    %edx,%eax
  8005f9:	01 c0                	add    %eax,%eax
  8005fb:	01 d0                	add    %edx,%eax
  8005fd:	c1 e0 03             	shl    $0x3,%eax
  800600:	01 c8                	add    %ecx,%eax
  800602:	8b 00                	mov    (%eax),%eax
  800604:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800607:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80060a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80060f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800611:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800614:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80061b:	8b 45 08             	mov    0x8(%ebp),%eax
  80061e:	01 c8                	add    %ecx,%eax
  800620:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800622:	39 c2                	cmp    %eax,%edx
  800624:	75 09                	jne    80062f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800626:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80062d:	eb 15                	jmp    800644 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80062f:	ff 45 e8             	incl   -0x18(%ebp)
  800632:	a1 20 30 80 00       	mov    0x803020,%eax
  800637:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80063d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800640:	39 c2                	cmp    %eax,%edx
  800642:	77 85                	ja     8005c9 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800644:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800648:	75 14                	jne    80065e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80064a:	83 ec 04             	sub    $0x4,%esp
  80064d:	68 68 24 80 00       	push   $0x802468
  800652:	6a 3a                	push   $0x3a
  800654:	68 5c 24 80 00       	push   $0x80245c
  800659:	e8 88 fe ff ff       	call   8004e6 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80065e:	ff 45 f0             	incl   -0x10(%ebp)
  800661:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800664:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800667:	0f 8c 2f ff ff ff    	jl     80059c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80066d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800674:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80067b:	eb 26                	jmp    8006a3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80067d:	a1 20 30 80 00       	mov    0x803020,%eax
  800682:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800688:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80068b:	89 d0                	mov    %edx,%eax
  80068d:	01 c0                	add    %eax,%eax
  80068f:	01 d0                	add    %edx,%eax
  800691:	c1 e0 03             	shl    $0x3,%eax
  800694:	01 c8                	add    %ecx,%eax
  800696:	8a 40 04             	mov    0x4(%eax),%al
  800699:	3c 01                	cmp    $0x1,%al
  80069b:	75 03                	jne    8006a0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80069d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006a0:	ff 45 e0             	incl   -0x20(%ebp)
  8006a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8006a8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006b1:	39 c2                	cmp    %eax,%edx
  8006b3:	77 c8                	ja     80067d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006b8:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006bb:	74 14                	je     8006d1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006bd:	83 ec 04             	sub    $0x4,%esp
  8006c0:	68 bc 24 80 00       	push   $0x8024bc
  8006c5:	6a 44                	push   $0x44
  8006c7:	68 5c 24 80 00       	push   $0x80245c
  8006cc:	e8 15 fe ff ff       	call   8004e6 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006d1:	90                   	nop
  8006d2:	c9                   	leave  
  8006d3:	c3                   	ret    

008006d4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006d4:	55                   	push   %ebp
  8006d5:	89 e5                	mov    %esp,%ebp
  8006d7:	53                   	push   %ebx
  8006d8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006de:	8b 00                	mov    (%eax),%eax
  8006e0:	8d 48 01             	lea    0x1(%eax),%ecx
  8006e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006e6:	89 0a                	mov    %ecx,(%edx)
  8006e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8006eb:	88 d1                	mov    %dl,%cl
  8006ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006f0:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f7:	8b 00                	mov    (%eax),%eax
  8006f9:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006fe:	75 30                	jne    800730 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800700:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  800706:	a0 40 30 80 00       	mov    0x803040,%al
  80070b:	0f b6 c0             	movzbl %al,%eax
  80070e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800711:	8b 09                	mov    (%ecx),%ecx
  800713:	89 cb                	mov    %ecx,%ebx
  800715:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800718:	83 c1 08             	add    $0x8,%ecx
  80071b:	52                   	push   %edx
  80071c:	50                   	push   %eax
  80071d:	53                   	push   %ebx
  80071e:	51                   	push   %ecx
  80071f:	e8 a0 0f 00 00       	call   8016c4 <sys_cputs>
  800724:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800727:	8b 45 0c             	mov    0xc(%ebp),%eax
  80072a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800730:	8b 45 0c             	mov    0xc(%ebp),%eax
  800733:	8b 40 04             	mov    0x4(%eax),%eax
  800736:	8d 50 01             	lea    0x1(%eax),%edx
  800739:	8b 45 0c             	mov    0xc(%ebp),%eax
  80073c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80073f:	90                   	nop
  800740:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800743:	c9                   	leave  
  800744:	c3                   	ret    

00800745 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800745:	55                   	push   %ebp
  800746:	89 e5                	mov    %esp,%ebp
  800748:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80074e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800755:	00 00 00 
	b.cnt = 0;
  800758:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80075f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800762:	ff 75 0c             	pushl  0xc(%ebp)
  800765:	ff 75 08             	pushl  0x8(%ebp)
  800768:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80076e:	50                   	push   %eax
  80076f:	68 d4 06 80 00       	push   $0x8006d4
  800774:	e8 5a 02 00 00       	call   8009d3 <vprintfmt>
  800779:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80077c:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  800782:	a0 40 30 80 00       	mov    0x803040,%al
  800787:	0f b6 c0             	movzbl %al,%eax
  80078a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800790:	52                   	push   %edx
  800791:	50                   	push   %eax
  800792:	51                   	push   %ecx
  800793:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800799:	83 c0 08             	add    $0x8,%eax
  80079c:	50                   	push   %eax
  80079d:	e8 22 0f 00 00       	call   8016c4 <sys_cputs>
  8007a2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007a5:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007ac:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007b2:	c9                   	leave  
  8007b3:	c3                   	ret    

008007b4 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007b4:	55                   	push   %ebp
  8007b5:	89 e5                	mov    %esp,%ebp
  8007b7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007ba:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007c1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	83 ec 08             	sub    $0x8,%esp
  8007cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8007d0:	50                   	push   %eax
  8007d1:	e8 6f ff ff ff       	call   800745 <vcprintf>
  8007d6:	83 c4 10             	add    $0x10,%esp
  8007d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007df:	c9                   	leave  
  8007e0:	c3                   	ret    

008007e1 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007e1:	55                   	push   %ebp
  8007e2:	89 e5                	mov    %esp,%ebp
  8007e4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007e7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f1:	c1 e0 08             	shl    $0x8,%eax
  8007f4:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  8007f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007fc:	83 c0 04             	add    $0x4,%eax
  8007ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800802:	8b 45 0c             	mov    0xc(%ebp),%eax
  800805:	83 ec 08             	sub    $0x8,%esp
  800808:	ff 75 f4             	pushl  -0xc(%ebp)
  80080b:	50                   	push   %eax
  80080c:	e8 34 ff ff ff       	call   800745 <vcprintf>
  800811:	83 c4 10             	add    $0x10,%esp
  800814:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800817:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  80081e:	07 00 00 

	return cnt;
  800821:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800824:	c9                   	leave  
  800825:	c3                   	ret    

00800826 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800826:	55                   	push   %ebp
  800827:	89 e5                	mov    %esp,%ebp
  800829:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80082c:	e8 d7 0e 00 00       	call   801708 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800831:	8d 45 0c             	lea    0xc(%ebp),%eax
  800834:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	ff 75 f4             	pushl  -0xc(%ebp)
  800840:	50                   	push   %eax
  800841:	e8 ff fe ff ff       	call   800745 <vcprintf>
  800846:	83 c4 10             	add    $0x10,%esp
  800849:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80084c:	e8 d1 0e 00 00       	call   801722 <sys_unlock_cons>
	return cnt;
  800851:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800854:	c9                   	leave  
  800855:	c3                   	ret    

00800856 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800856:	55                   	push   %ebp
  800857:	89 e5                	mov    %esp,%ebp
  800859:	53                   	push   %ebx
  80085a:	83 ec 14             	sub    $0x14,%esp
  80085d:	8b 45 10             	mov    0x10(%ebp),%eax
  800860:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800863:	8b 45 14             	mov    0x14(%ebp),%eax
  800866:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800869:	8b 45 18             	mov    0x18(%ebp),%eax
  80086c:	ba 00 00 00 00       	mov    $0x0,%edx
  800871:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800874:	77 55                	ja     8008cb <printnum+0x75>
  800876:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800879:	72 05                	jb     800880 <printnum+0x2a>
  80087b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80087e:	77 4b                	ja     8008cb <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800880:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800883:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800886:	8b 45 18             	mov    0x18(%ebp),%eax
  800889:	ba 00 00 00 00       	mov    $0x0,%edx
  80088e:	52                   	push   %edx
  80088f:	50                   	push   %eax
  800890:	ff 75 f4             	pushl  -0xc(%ebp)
  800893:	ff 75 f0             	pushl  -0x10(%ebp)
  800896:	e8 31 14 00 00       	call   801ccc <__udivdi3>
  80089b:	83 c4 10             	add    $0x10,%esp
  80089e:	83 ec 04             	sub    $0x4,%esp
  8008a1:	ff 75 20             	pushl  0x20(%ebp)
  8008a4:	53                   	push   %ebx
  8008a5:	ff 75 18             	pushl  0x18(%ebp)
  8008a8:	52                   	push   %edx
  8008a9:	50                   	push   %eax
  8008aa:	ff 75 0c             	pushl  0xc(%ebp)
  8008ad:	ff 75 08             	pushl  0x8(%ebp)
  8008b0:	e8 a1 ff ff ff       	call   800856 <printnum>
  8008b5:	83 c4 20             	add    $0x20,%esp
  8008b8:	eb 1a                	jmp    8008d4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	ff 75 0c             	pushl  0xc(%ebp)
  8008c0:	ff 75 20             	pushl  0x20(%ebp)
  8008c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c6:	ff d0                	call   *%eax
  8008c8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008cb:	ff 4d 1c             	decl   0x1c(%ebp)
  8008ce:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008d2:	7f e6                	jg     8008ba <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008d4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008d7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008e2:	53                   	push   %ebx
  8008e3:	51                   	push   %ecx
  8008e4:	52                   	push   %edx
  8008e5:	50                   	push   %eax
  8008e6:	e8 f1 14 00 00       	call   801ddc <__umoddi3>
  8008eb:	83 c4 10             	add    $0x10,%esp
  8008ee:	05 34 27 80 00       	add    $0x802734,%eax
  8008f3:	8a 00                	mov    (%eax),%al
  8008f5:	0f be c0             	movsbl %al,%eax
  8008f8:	83 ec 08             	sub    $0x8,%esp
  8008fb:	ff 75 0c             	pushl  0xc(%ebp)
  8008fe:	50                   	push   %eax
  8008ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800902:	ff d0                	call   *%eax
  800904:	83 c4 10             	add    $0x10,%esp
}
  800907:	90                   	nop
  800908:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80090b:	c9                   	leave  
  80090c:	c3                   	ret    

0080090d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80090d:	55                   	push   %ebp
  80090e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800910:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800914:	7e 1c                	jle    800932 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	8b 00                	mov    (%eax),%eax
  80091b:	8d 50 08             	lea    0x8(%eax),%edx
  80091e:	8b 45 08             	mov    0x8(%ebp),%eax
  800921:	89 10                	mov    %edx,(%eax)
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	8b 00                	mov    (%eax),%eax
  800928:	83 e8 08             	sub    $0x8,%eax
  80092b:	8b 50 04             	mov    0x4(%eax),%edx
  80092e:	8b 00                	mov    (%eax),%eax
  800930:	eb 40                	jmp    800972 <getuint+0x65>
	else if (lflag)
  800932:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800936:	74 1e                	je     800956 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800938:	8b 45 08             	mov    0x8(%ebp),%eax
  80093b:	8b 00                	mov    (%eax),%eax
  80093d:	8d 50 04             	lea    0x4(%eax),%edx
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	89 10                	mov    %edx,(%eax)
  800945:	8b 45 08             	mov    0x8(%ebp),%eax
  800948:	8b 00                	mov    (%eax),%eax
  80094a:	83 e8 04             	sub    $0x4,%eax
  80094d:	8b 00                	mov    (%eax),%eax
  80094f:	ba 00 00 00 00       	mov    $0x0,%edx
  800954:	eb 1c                	jmp    800972 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800956:	8b 45 08             	mov    0x8(%ebp),%eax
  800959:	8b 00                	mov    (%eax),%eax
  80095b:	8d 50 04             	lea    0x4(%eax),%edx
  80095e:	8b 45 08             	mov    0x8(%ebp),%eax
  800961:	89 10                	mov    %edx,(%eax)
  800963:	8b 45 08             	mov    0x8(%ebp),%eax
  800966:	8b 00                	mov    (%eax),%eax
  800968:	83 e8 04             	sub    $0x4,%eax
  80096b:	8b 00                	mov    (%eax),%eax
  80096d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800972:	5d                   	pop    %ebp
  800973:	c3                   	ret    

00800974 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800974:	55                   	push   %ebp
  800975:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800977:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80097b:	7e 1c                	jle    800999 <getint+0x25>
		return va_arg(*ap, long long);
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	8b 00                	mov    (%eax),%eax
  800982:	8d 50 08             	lea    0x8(%eax),%edx
  800985:	8b 45 08             	mov    0x8(%ebp),%eax
  800988:	89 10                	mov    %edx,(%eax)
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	8b 00                	mov    (%eax),%eax
  80098f:	83 e8 08             	sub    $0x8,%eax
  800992:	8b 50 04             	mov    0x4(%eax),%edx
  800995:	8b 00                	mov    (%eax),%eax
  800997:	eb 38                	jmp    8009d1 <getint+0x5d>
	else if (lflag)
  800999:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80099d:	74 1a                	je     8009b9 <getint+0x45>
		return va_arg(*ap, long);
  80099f:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a2:	8b 00                	mov    (%eax),%eax
  8009a4:	8d 50 04             	lea    0x4(%eax),%edx
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	89 10                	mov    %edx,(%eax)
  8009ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8009af:	8b 00                	mov    (%eax),%eax
  8009b1:	83 e8 04             	sub    $0x4,%eax
  8009b4:	8b 00                	mov    (%eax),%eax
  8009b6:	99                   	cltd   
  8009b7:	eb 18                	jmp    8009d1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bc:	8b 00                	mov    (%eax),%eax
  8009be:	8d 50 04             	lea    0x4(%eax),%edx
  8009c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c4:	89 10                	mov    %edx,(%eax)
  8009c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c9:	8b 00                	mov    (%eax),%eax
  8009cb:	83 e8 04             	sub    $0x4,%eax
  8009ce:	8b 00                	mov    (%eax),%eax
  8009d0:	99                   	cltd   
}
  8009d1:	5d                   	pop    %ebp
  8009d2:	c3                   	ret    

008009d3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009d3:	55                   	push   %ebp
  8009d4:	89 e5                	mov    %esp,%ebp
  8009d6:	56                   	push   %esi
  8009d7:	53                   	push   %ebx
  8009d8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009db:	eb 17                	jmp    8009f4 <vprintfmt+0x21>
			if (ch == '\0')
  8009dd:	85 db                	test   %ebx,%ebx
  8009df:	0f 84 c1 03 00 00    	je     800da6 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009e5:	83 ec 08             	sub    $0x8,%esp
  8009e8:	ff 75 0c             	pushl  0xc(%ebp)
  8009eb:	53                   	push   %ebx
  8009ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ef:	ff d0                	call   *%eax
  8009f1:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8009f7:	8d 50 01             	lea    0x1(%eax),%edx
  8009fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8009fd:	8a 00                	mov    (%eax),%al
  8009ff:	0f b6 d8             	movzbl %al,%ebx
  800a02:	83 fb 25             	cmp    $0x25,%ebx
  800a05:	75 d6                	jne    8009dd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a07:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a0b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a12:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a19:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a20:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a27:	8b 45 10             	mov    0x10(%ebp),%eax
  800a2a:	8d 50 01             	lea    0x1(%eax),%edx
  800a2d:	89 55 10             	mov    %edx,0x10(%ebp)
  800a30:	8a 00                	mov    (%eax),%al
  800a32:	0f b6 d8             	movzbl %al,%ebx
  800a35:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a38:	83 f8 5b             	cmp    $0x5b,%eax
  800a3b:	0f 87 3d 03 00 00    	ja     800d7e <vprintfmt+0x3ab>
  800a41:	8b 04 85 58 27 80 00 	mov    0x802758(,%eax,4),%eax
  800a48:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a4a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a4e:	eb d7                	jmp    800a27 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a50:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a54:	eb d1                	jmp    800a27 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a56:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a5d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a60:	89 d0                	mov    %edx,%eax
  800a62:	c1 e0 02             	shl    $0x2,%eax
  800a65:	01 d0                	add    %edx,%eax
  800a67:	01 c0                	add    %eax,%eax
  800a69:	01 d8                	add    %ebx,%eax
  800a6b:	83 e8 30             	sub    $0x30,%eax
  800a6e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a71:	8b 45 10             	mov    0x10(%ebp),%eax
  800a74:	8a 00                	mov    (%eax),%al
  800a76:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a79:	83 fb 2f             	cmp    $0x2f,%ebx
  800a7c:	7e 3e                	jle    800abc <vprintfmt+0xe9>
  800a7e:	83 fb 39             	cmp    $0x39,%ebx
  800a81:	7f 39                	jg     800abc <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a83:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a86:	eb d5                	jmp    800a5d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a88:	8b 45 14             	mov    0x14(%ebp),%eax
  800a8b:	83 c0 04             	add    $0x4,%eax
  800a8e:	89 45 14             	mov    %eax,0x14(%ebp)
  800a91:	8b 45 14             	mov    0x14(%ebp),%eax
  800a94:	83 e8 04             	sub    $0x4,%eax
  800a97:	8b 00                	mov    (%eax),%eax
  800a99:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a9c:	eb 1f                	jmp    800abd <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a9e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aa2:	79 83                	jns    800a27 <vprintfmt+0x54>
				width = 0;
  800aa4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800aab:	e9 77 ff ff ff       	jmp    800a27 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ab0:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ab7:	e9 6b ff ff ff       	jmp    800a27 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800abc:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800abd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac1:	0f 89 60 ff ff ff    	jns    800a27 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ac7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800acd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ad4:	e9 4e ff ff ff       	jmp    800a27 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ad9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800adc:	e9 46 ff ff ff       	jmp    800a27 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ae1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae4:	83 c0 04             	add    $0x4,%eax
  800ae7:	89 45 14             	mov    %eax,0x14(%ebp)
  800aea:	8b 45 14             	mov    0x14(%ebp),%eax
  800aed:	83 e8 04             	sub    $0x4,%eax
  800af0:	8b 00                	mov    (%eax),%eax
  800af2:	83 ec 08             	sub    $0x8,%esp
  800af5:	ff 75 0c             	pushl  0xc(%ebp)
  800af8:	50                   	push   %eax
  800af9:	8b 45 08             	mov    0x8(%ebp),%eax
  800afc:	ff d0                	call   *%eax
  800afe:	83 c4 10             	add    $0x10,%esp
			break;
  800b01:	e9 9b 02 00 00       	jmp    800da1 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b06:	8b 45 14             	mov    0x14(%ebp),%eax
  800b09:	83 c0 04             	add    $0x4,%eax
  800b0c:	89 45 14             	mov    %eax,0x14(%ebp)
  800b0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b12:	83 e8 04             	sub    $0x4,%eax
  800b15:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b17:	85 db                	test   %ebx,%ebx
  800b19:	79 02                	jns    800b1d <vprintfmt+0x14a>
				err = -err;
  800b1b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b1d:	83 fb 64             	cmp    $0x64,%ebx
  800b20:	7f 0b                	jg     800b2d <vprintfmt+0x15a>
  800b22:	8b 34 9d a0 25 80 00 	mov    0x8025a0(,%ebx,4),%esi
  800b29:	85 f6                	test   %esi,%esi
  800b2b:	75 19                	jne    800b46 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b2d:	53                   	push   %ebx
  800b2e:	68 45 27 80 00       	push   $0x802745
  800b33:	ff 75 0c             	pushl  0xc(%ebp)
  800b36:	ff 75 08             	pushl  0x8(%ebp)
  800b39:	e8 70 02 00 00       	call   800dae <printfmt>
  800b3e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b41:	e9 5b 02 00 00       	jmp    800da1 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b46:	56                   	push   %esi
  800b47:	68 4e 27 80 00       	push   $0x80274e
  800b4c:	ff 75 0c             	pushl  0xc(%ebp)
  800b4f:	ff 75 08             	pushl  0x8(%ebp)
  800b52:	e8 57 02 00 00       	call   800dae <printfmt>
  800b57:	83 c4 10             	add    $0x10,%esp
			break;
  800b5a:	e9 42 02 00 00       	jmp    800da1 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b5f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b62:	83 c0 04             	add    $0x4,%eax
  800b65:	89 45 14             	mov    %eax,0x14(%ebp)
  800b68:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6b:	83 e8 04             	sub    $0x4,%eax
  800b6e:	8b 30                	mov    (%eax),%esi
  800b70:	85 f6                	test   %esi,%esi
  800b72:	75 05                	jne    800b79 <vprintfmt+0x1a6>
				p = "(null)";
  800b74:	be 51 27 80 00       	mov    $0x802751,%esi
			if (width > 0 && padc != '-')
  800b79:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b7d:	7e 6d                	jle    800bec <vprintfmt+0x219>
  800b7f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b83:	74 67                	je     800bec <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b88:	83 ec 08             	sub    $0x8,%esp
  800b8b:	50                   	push   %eax
  800b8c:	56                   	push   %esi
  800b8d:	e8 1e 03 00 00       	call   800eb0 <strnlen>
  800b92:	83 c4 10             	add    $0x10,%esp
  800b95:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b98:	eb 16                	jmp    800bb0 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b9a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b9e:	83 ec 08             	sub    $0x8,%esp
  800ba1:	ff 75 0c             	pushl  0xc(%ebp)
  800ba4:	50                   	push   %eax
  800ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba8:	ff d0                	call   *%eax
  800baa:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bad:	ff 4d e4             	decl   -0x1c(%ebp)
  800bb0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bb4:	7f e4                	jg     800b9a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bb6:	eb 34                	jmp    800bec <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bb8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bbc:	74 1c                	je     800bda <vprintfmt+0x207>
  800bbe:	83 fb 1f             	cmp    $0x1f,%ebx
  800bc1:	7e 05                	jle    800bc8 <vprintfmt+0x1f5>
  800bc3:	83 fb 7e             	cmp    $0x7e,%ebx
  800bc6:	7e 12                	jle    800bda <vprintfmt+0x207>
					putch('?', putdat);
  800bc8:	83 ec 08             	sub    $0x8,%esp
  800bcb:	ff 75 0c             	pushl  0xc(%ebp)
  800bce:	6a 3f                	push   $0x3f
  800bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd3:	ff d0                	call   *%eax
  800bd5:	83 c4 10             	add    $0x10,%esp
  800bd8:	eb 0f                	jmp    800be9 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bda:	83 ec 08             	sub    $0x8,%esp
  800bdd:	ff 75 0c             	pushl  0xc(%ebp)
  800be0:	53                   	push   %ebx
  800be1:	8b 45 08             	mov    0x8(%ebp),%eax
  800be4:	ff d0                	call   *%eax
  800be6:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800be9:	ff 4d e4             	decl   -0x1c(%ebp)
  800bec:	89 f0                	mov    %esi,%eax
  800bee:	8d 70 01             	lea    0x1(%eax),%esi
  800bf1:	8a 00                	mov    (%eax),%al
  800bf3:	0f be d8             	movsbl %al,%ebx
  800bf6:	85 db                	test   %ebx,%ebx
  800bf8:	74 24                	je     800c1e <vprintfmt+0x24b>
  800bfa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bfe:	78 b8                	js     800bb8 <vprintfmt+0x1e5>
  800c00:	ff 4d e0             	decl   -0x20(%ebp)
  800c03:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c07:	79 af                	jns    800bb8 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c09:	eb 13                	jmp    800c1e <vprintfmt+0x24b>
				putch(' ', putdat);
  800c0b:	83 ec 08             	sub    $0x8,%esp
  800c0e:	ff 75 0c             	pushl  0xc(%ebp)
  800c11:	6a 20                	push   $0x20
  800c13:	8b 45 08             	mov    0x8(%ebp),%eax
  800c16:	ff d0                	call   *%eax
  800c18:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c1b:	ff 4d e4             	decl   -0x1c(%ebp)
  800c1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c22:	7f e7                	jg     800c0b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c24:	e9 78 01 00 00       	jmp    800da1 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c29:	83 ec 08             	sub    $0x8,%esp
  800c2c:	ff 75 e8             	pushl  -0x18(%ebp)
  800c2f:	8d 45 14             	lea    0x14(%ebp),%eax
  800c32:	50                   	push   %eax
  800c33:	e8 3c fd ff ff       	call   800974 <getint>
  800c38:	83 c4 10             	add    $0x10,%esp
  800c3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c3e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c47:	85 d2                	test   %edx,%edx
  800c49:	79 23                	jns    800c6e <vprintfmt+0x29b>
				putch('-', putdat);
  800c4b:	83 ec 08             	sub    $0x8,%esp
  800c4e:	ff 75 0c             	pushl  0xc(%ebp)
  800c51:	6a 2d                	push   $0x2d
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	ff d0                	call   *%eax
  800c58:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c61:	f7 d8                	neg    %eax
  800c63:	83 d2 00             	adc    $0x0,%edx
  800c66:	f7 da                	neg    %edx
  800c68:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c6e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c75:	e9 bc 00 00 00       	jmp    800d36 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c7a:	83 ec 08             	sub    $0x8,%esp
  800c7d:	ff 75 e8             	pushl  -0x18(%ebp)
  800c80:	8d 45 14             	lea    0x14(%ebp),%eax
  800c83:	50                   	push   %eax
  800c84:	e8 84 fc ff ff       	call   80090d <getuint>
  800c89:	83 c4 10             	add    $0x10,%esp
  800c8c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c8f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c92:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c99:	e9 98 00 00 00       	jmp    800d36 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c9e:	83 ec 08             	sub    $0x8,%esp
  800ca1:	ff 75 0c             	pushl  0xc(%ebp)
  800ca4:	6a 58                	push   $0x58
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	ff d0                	call   *%eax
  800cab:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cae:	83 ec 08             	sub    $0x8,%esp
  800cb1:	ff 75 0c             	pushl  0xc(%ebp)
  800cb4:	6a 58                	push   $0x58
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	ff d0                	call   *%eax
  800cbb:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cbe:	83 ec 08             	sub    $0x8,%esp
  800cc1:	ff 75 0c             	pushl  0xc(%ebp)
  800cc4:	6a 58                	push   $0x58
  800cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc9:	ff d0                	call   *%eax
  800ccb:	83 c4 10             	add    $0x10,%esp
			break;
  800cce:	e9 ce 00 00 00       	jmp    800da1 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cd3:	83 ec 08             	sub    $0x8,%esp
  800cd6:	ff 75 0c             	pushl  0xc(%ebp)
  800cd9:	6a 30                	push   $0x30
  800cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cde:	ff d0                	call   *%eax
  800ce0:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ce3:	83 ec 08             	sub    $0x8,%esp
  800ce6:	ff 75 0c             	pushl  0xc(%ebp)
  800ce9:	6a 78                	push   $0x78
  800ceb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cee:	ff d0                	call   *%eax
  800cf0:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cf3:	8b 45 14             	mov    0x14(%ebp),%eax
  800cf6:	83 c0 04             	add    $0x4,%eax
  800cf9:	89 45 14             	mov    %eax,0x14(%ebp)
  800cfc:	8b 45 14             	mov    0x14(%ebp),%eax
  800cff:	83 e8 04             	sub    $0x4,%eax
  800d02:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d04:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d07:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d0e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d15:	eb 1f                	jmp    800d36 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d17:	83 ec 08             	sub    $0x8,%esp
  800d1a:	ff 75 e8             	pushl  -0x18(%ebp)
  800d1d:	8d 45 14             	lea    0x14(%ebp),%eax
  800d20:	50                   	push   %eax
  800d21:	e8 e7 fb ff ff       	call   80090d <getuint>
  800d26:	83 c4 10             	add    $0x10,%esp
  800d29:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d2f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d36:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d3d:	83 ec 04             	sub    $0x4,%esp
  800d40:	52                   	push   %edx
  800d41:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d44:	50                   	push   %eax
  800d45:	ff 75 f4             	pushl  -0xc(%ebp)
  800d48:	ff 75 f0             	pushl  -0x10(%ebp)
  800d4b:	ff 75 0c             	pushl  0xc(%ebp)
  800d4e:	ff 75 08             	pushl  0x8(%ebp)
  800d51:	e8 00 fb ff ff       	call   800856 <printnum>
  800d56:	83 c4 20             	add    $0x20,%esp
			break;
  800d59:	eb 46                	jmp    800da1 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d5b:	83 ec 08             	sub    $0x8,%esp
  800d5e:	ff 75 0c             	pushl  0xc(%ebp)
  800d61:	53                   	push   %ebx
  800d62:	8b 45 08             	mov    0x8(%ebp),%eax
  800d65:	ff d0                	call   *%eax
  800d67:	83 c4 10             	add    $0x10,%esp
			break;
  800d6a:	eb 35                	jmp    800da1 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d6c:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d73:	eb 2c                	jmp    800da1 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d75:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d7c:	eb 23                	jmp    800da1 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d7e:	83 ec 08             	sub    $0x8,%esp
  800d81:	ff 75 0c             	pushl  0xc(%ebp)
  800d84:	6a 25                	push   $0x25
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	ff d0                	call   *%eax
  800d8b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d8e:	ff 4d 10             	decl   0x10(%ebp)
  800d91:	eb 03                	jmp    800d96 <vprintfmt+0x3c3>
  800d93:	ff 4d 10             	decl   0x10(%ebp)
  800d96:	8b 45 10             	mov    0x10(%ebp),%eax
  800d99:	48                   	dec    %eax
  800d9a:	8a 00                	mov    (%eax),%al
  800d9c:	3c 25                	cmp    $0x25,%al
  800d9e:	75 f3                	jne    800d93 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800da0:	90                   	nop
		}
	}
  800da1:	e9 35 fc ff ff       	jmp    8009db <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800da6:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800da7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800daa:	5b                   	pop    %ebx
  800dab:	5e                   	pop    %esi
  800dac:	5d                   	pop    %ebp
  800dad:	c3                   	ret    

00800dae <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800dae:	55                   	push   %ebp
  800daf:	89 e5                	mov    %esp,%ebp
  800db1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800db4:	8d 45 10             	lea    0x10(%ebp),%eax
  800db7:	83 c0 04             	add    $0x4,%eax
  800dba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dbd:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc0:	ff 75 f4             	pushl  -0xc(%ebp)
  800dc3:	50                   	push   %eax
  800dc4:	ff 75 0c             	pushl  0xc(%ebp)
  800dc7:	ff 75 08             	pushl  0x8(%ebp)
  800dca:	e8 04 fc ff ff       	call   8009d3 <vprintfmt>
  800dcf:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800dd2:	90                   	nop
  800dd3:	c9                   	leave  
  800dd4:	c3                   	ret    

00800dd5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800dd5:	55                   	push   %ebp
  800dd6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800dd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddb:	8b 40 08             	mov    0x8(%eax),%eax
  800dde:	8d 50 01             	lea    0x1(%eax),%edx
  800de1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de4:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800de7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dea:	8b 10                	mov    (%eax),%edx
  800dec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800def:	8b 40 04             	mov    0x4(%eax),%eax
  800df2:	39 c2                	cmp    %eax,%edx
  800df4:	73 12                	jae    800e08 <sprintputch+0x33>
		*b->buf++ = ch;
  800df6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df9:	8b 00                	mov    (%eax),%eax
  800dfb:	8d 48 01             	lea    0x1(%eax),%ecx
  800dfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e01:	89 0a                	mov    %ecx,(%edx)
  800e03:	8b 55 08             	mov    0x8(%ebp),%edx
  800e06:	88 10                	mov    %dl,(%eax)
}
  800e08:	90                   	nop
  800e09:	5d                   	pop    %ebp
  800e0a:	c3                   	ret    

00800e0b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e0b:	55                   	push   %ebp
  800e0c:	89 e5                	mov    %esp,%ebp
  800e0e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e20:	01 d0                	add    %edx,%eax
  800e22:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e25:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e2c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e30:	74 06                	je     800e38 <vsnprintf+0x2d>
  800e32:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e36:	7f 07                	jg     800e3f <vsnprintf+0x34>
		return -E_INVAL;
  800e38:	b8 03 00 00 00       	mov    $0x3,%eax
  800e3d:	eb 20                	jmp    800e5f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e3f:	ff 75 14             	pushl  0x14(%ebp)
  800e42:	ff 75 10             	pushl  0x10(%ebp)
  800e45:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e48:	50                   	push   %eax
  800e49:	68 d5 0d 80 00       	push   $0x800dd5
  800e4e:	e8 80 fb ff ff       	call   8009d3 <vprintfmt>
  800e53:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e59:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e5f:	c9                   	leave  
  800e60:	c3                   	ret    

00800e61 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e61:	55                   	push   %ebp
  800e62:	89 e5                	mov    %esp,%ebp
  800e64:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e67:	8d 45 10             	lea    0x10(%ebp),%eax
  800e6a:	83 c0 04             	add    $0x4,%eax
  800e6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e70:	8b 45 10             	mov    0x10(%ebp),%eax
  800e73:	ff 75 f4             	pushl  -0xc(%ebp)
  800e76:	50                   	push   %eax
  800e77:	ff 75 0c             	pushl  0xc(%ebp)
  800e7a:	ff 75 08             	pushl  0x8(%ebp)
  800e7d:	e8 89 ff ff ff       	call   800e0b <vsnprintf>
  800e82:	83 c4 10             	add    $0x10,%esp
  800e85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e88:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e8b:	c9                   	leave  
  800e8c:	c3                   	ret    

00800e8d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e8d:	55                   	push   %ebp
  800e8e:	89 e5                	mov    %esp,%ebp
  800e90:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e93:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e9a:	eb 06                	jmp    800ea2 <strlen+0x15>
		n++;
  800e9c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e9f:	ff 45 08             	incl   0x8(%ebp)
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	8a 00                	mov    (%eax),%al
  800ea7:	84 c0                	test   %al,%al
  800ea9:	75 f1                	jne    800e9c <strlen+0xf>
		n++;
	return n;
  800eab:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eae:	c9                   	leave  
  800eaf:	c3                   	ret    

00800eb0 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800eb0:	55                   	push   %ebp
  800eb1:	89 e5                	mov    %esp,%ebp
  800eb3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eb6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ebd:	eb 09                	jmp    800ec8 <strnlen+0x18>
		n++;
  800ebf:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ec2:	ff 45 08             	incl   0x8(%ebp)
  800ec5:	ff 4d 0c             	decl   0xc(%ebp)
  800ec8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ecc:	74 09                	je     800ed7 <strnlen+0x27>
  800ece:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	84 c0                	test   %al,%al
  800ed5:	75 e8                	jne    800ebf <strnlen+0xf>
		n++;
	return n;
  800ed7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eda:	c9                   	leave  
  800edb:	c3                   	ret    

00800edc <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800edc:	55                   	push   %ebp
  800edd:	89 e5                	mov    %esp,%ebp
  800edf:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ee8:	90                   	nop
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8d 50 01             	lea    0x1(%eax),%edx
  800eef:	89 55 08             	mov    %edx,0x8(%ebp)
  800ef2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ef5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ef8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800efb:	8a 12                	mov    (%edx),%dl
  800efd:	88 10                	mov    %dl,(%eax)
  800eff:	8a 00                	mov    (%eax),%al
  800f01:	84 c0                	test   %al,%al
  800f03:	75 e4                	jne    800ee9 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f05:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f08:	c9                   	leave  
  800f09:	c3                   	ret    

00800f0a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f0a:	55                   	push   %ebp
  800f0b:	89 e5                	mov    %esp,%ebp
  800f0d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f10:	8b 45 08             	mov    0x8(%ebp),%eax
  800f13:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f16:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f1d:	eb 1f                	jmp    800f3e <strncpy+0x34>
		*dst++ = *src;
  800f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f22:	8d 50 01             	lea    0x1(%eax),%edx
  800f25:	89 55 08             	mov    %edx,0x8(%ebp)
  800f28:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f2b:	8a 12                	mov    (%edx),%dl
  800f2d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	84 c0                	test   %al,%al
  800f36:	74 03                	je     800f3b <strncpy+0x31>
			src++;
  800f38:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f3b:	ff 45 fc             	incl   -0x4(%ebp)
  800f3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f41:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f44:	72 d9                	jb     800f1f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f46:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f49:	c9                   	leave  
  800f4a:	c3                   	ret    

00800f4b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f4b:	55                   	push   %ebp
  800f4c:	89 e5                	mov    %esp,%ebp
  800f4e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5b:	74 30                	je     800f8d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f5d:	eb 16                	jmp    800f75 <strlcpy+0x2a>
			*dst++ = *src++;
  800f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f62:	8d 50 01             	lea    0x1(%eax),%edx
  800f65:	89 55 08             	mov    %edx,0x8(%ebp)
  800f68:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f6b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f6e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f71:	8a 12                	mov    (%edx),%dl
  800f73:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f75:	ff 4d 10             	decl   0x10(%ebp)
  800f78:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f7c:	74 09                	je     800f87 <strlcpy+0x3c>
  800f7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f81:	8a 00                	mov    (%eax),%al
  800f83:	84 c0                	test   %al,%al
  800f85:	75 d8                	jne    800f5f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f87:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f8d:	8b 55 08             	mov    0x8(%ebp),%edx
  800f90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f93:	29 c2                	sub    %eax,%edx
  800f95:	89 d0                	mov    %edx,%eax
}
  800f97:	c9                   	leave  
  800f98:	c3                   	ret    

00800f99 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f99:	55                   	push   %ebp
  800f9a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f9c:	eb 06                	jmp    800fa4 <strcmp+0xb>
		p++, q++;
  800f9e:	ff 45 08             	incl   0x8(%ebp)
  800fa1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	8a 00                	mov    (%eax),%al
  800fa9:	84 c0                	test   %al,%al
  800fab:	74 0e                	je     800fbb <strcmp+0x22>
  800fad:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb0:	8a 10                	mov    (%eax),%dl
  800fb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb5:	8a 00                	mov    (%eax),%al
  800fb7:	38 c2                	cmp    %al,%dl
  800fb9:	74 e3                	je     800f9e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbe:	8a 00                	mov    (%eax),%al
  800fc0:	0f b6 d0             	movzbl %al,%edx
  800fc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	0f b6 c0             	movzbl %al,%eax
  800fcb:	29 c2                	sub    %eax,%edx
  800fcd:	89 d0                	mov    %edx,%eax
}
  800fcf:	5d                   	pop    %ebp
  800fd0:	c3                   	ret    

00800fd1 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fd1:	55                   	push   %ebp
  800fd2:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fd4:	eb 09                	jmp    800fdf <strncmp+0xe>
		n--, p++, q++;
  800fd6:	ff 4d 10             	decl   0x10(%ebp)
  800fd9:	ff 45 08             	incl   0x8(%ebp)
  800fdc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fdf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe3:	74 17                	je     800ffc <strncmp+0x2b>
  800fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe8:	8a 00                	mov    (%eax),%al
  800fea:	84 c0                	test   %al,%al
  800fec:	74 0e                	je     800ffc <strncmp+0x2b>
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff1:	8a 10                	mov    (%eax),%dl
  800ff3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff6:	8a 00                	mov    (%eax),%al
  800ff8:	38 c2                	cmp    %al,%dl
  800ffa:	74 da                	je     800fd6 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ffc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801000:	75 07                	jne    801009 <strncmp+0x38>
		return 0;
  801002:	b8 00 00 00 00       	mov    $0x0,%eax
  801007:	eb 14                	jmp    80101d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	8a 00                	mov    (%eax),%al
  80100e:	0f b6 d0             	movzbl %al,%edx
  801011:	8b 45 0c             	mov    0xc(%ebp),%eax
  801014:	8a 00                	mov    (%eax),%al
  801016:	0f b6 c0             	movzbl %al,%eax
  801019:	29 c2                	sub    %eax,%edx
  80101b:	89 d0                	mov    %edx,%eax
}
  80101d:	5d                   	pop    %ebp
  80101e:	c3                   	ret    

0080101f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80101f:	55                   	push   %ebp
  801020:	89 e5                	mov    %esp,%ebp
  801022:	83 ec 04             	sub    $0x4,%esp
  801025:	8b 45 0c             	mov    0xc(%ebp),%eax
  801028:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80102b:	eb 12                	jmp    80103f <strchr+0x20>
		if (*s == c)
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8a 00                	mov    (%eax),%al
  801032:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801035:	75 05                	jne    80103c <strchr+0x1d>
			return (char *) s;
  801037:	8b 45 08             	mov    0x8(%ebp),%eax
  80103a:	eb 11                	jmp    80104d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80103c:	ff 45 08             	incl   0x8(%ebp)
  80103f:	8b 45 08             	mov    0x8(%ebp),%eax
  801042:	8a 00                	mov    (%eax),%al
  801044:	84 c0                	test   %al,%al
  801046:	75 e5                	jne    80102d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801048:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80104d:	c9                   	leave  
  80104e:	c3                   	ret    

0080104f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80104f:	55                   	push   %ebp
  801050:	89 e5                	mov    %esp,%ebp
  801052:	83 ec 04             	sub    $0x4,%esp
  801055:	8b 45 0c             	mov    0xc(%ebp),%eax
  801058:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80105b:	eb 0d                	jmp    80106a <strfind+0x1b>
		if (*s == c)
  80105d:	8b 45 08             	mov    0x8(%ebp),%eax
  801060:	8a 00                	mov    (%eax),%al
  801062:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801065:	74 0e                	je     801075 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801067:	ff 45 08             	incl   0x8(%ebp)
  80106a:	8b 45 08             	mov    0x8(%ebp),%eax
  80106d:	8a 00                	mov    (%eax),%al
  80106f:	84 c0                	test   %al,%al
  801071:	75 ea                	jne    80105d <strfind+0xe>
  801073:	eb 01                	jmp    801076 <strfind+0x27>
		if (*s == c)
			break;
  801075:	90                   	nop
	return (char *) s;
  801076:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801079:	c9                   	leave  
  80107a:	c3                   	ret    

0080107b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80107b:	55                   	push   %ebp
  80107c:	89 e5                	mov    %esp,%ebp
  80107e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801081:	8b 45 08             	mov    0x8(%ebp),%eax
  801084:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801087:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80108b:	76 63                	jbe    8010f0 <memset+0x75>
		uint64 data_block = c;
  80108d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801090:	99                   	cltd   
  801091:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801094:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801097:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80109a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80109d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010a1:	c1 e0 08             	shl    $0x8,%eax
  8010a4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010a7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b0:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010b4:	c1 e0 10             	shl    $0x10,%eax
  8010b7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010ba:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c3:	89 c2                	mov    %eax,%edx
  8010c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8010ca:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010cd:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010d0:	eb 18                	jmp    8010ea <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010d2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010d5:	8d 41 08             	lea    0x8(%ecx),%eax
  8010d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e1:	89 01                	mov    %eax,(%ecx)
  8010e3:	89 51 04             	mov    %edx,0x4(%ecx)
  8010e6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010ea:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010ee:	77 e2                	ja     8010d2 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010f0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010f4:	74 23                	je     801119 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010fc:	eb 0e                	jmp    80110c <memset+0x91>
			*p8++ = (uint8)c;
  8010fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801101:	8d 50 01             	lea    0x1(%eax),%edx
  801104:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801107:	8b 55 0c             	mov    0xc(%ebp),%edx
  80110a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80110c:	8b 45 10             	mov    0x10(%ebp),%eax
  80110f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801112:	89 55 10             	mov    %edx,0x10(%ebp)
  801115:	85 c0                	test   %eax,%eax
  801117:	75 e5                	jne    8010fe <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801119:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80111c:	c9                   	leave  
  80111d:	c3                   	ret    

0080111e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80111e:	55                   	push   %ebp
  80111f:	89 e5                	mov    %esp,%ebp
  801121:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801124:	8b 45 0c             	mov    0xc(%ebp),%eax
  801127:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80112a:	8b 45 08             	mov    0x8(%ebp),%eax
  80112d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801130:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801134:	76 24                	jbe    80115a <memcpy+0x3c>
		while(n >= 8){
  801136:	eb 1c                	jmp    801154 <memcpy+0x36>
			*d64 = *s64;
  801138:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113b:	8b 50 04             	mov    0x4(%eax),%edx
  80113e:	8b 00                	mov    (%eax),%eax
  801140:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801143:	89 01                	mov    %eax,(%ecx)
  801145:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801148:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80114c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801150:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801154:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801158:	77 de                	ja     801138 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80115a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80115e:	74 31                	je     801191 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801160:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801163:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801166:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801169:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80116c:	eb 16                	jmp    801184 <memcpy+0x66>
			*d8++ = *s8++;
  80116e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801171:	8d 50 01             	lea    0x1(%eax),%edx
  801174:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801177:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80117a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80117d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801180:	8a 12                	mov    (%edx),%dl
  801182:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801184:	8b 45 10             	mov    0x10(%ebp),%eax
  801187:	8d 50 ff             	lea    -0x1(%eax),%edx
  80118a:	89 55 10             	mov    %edx,0x10(%ebp)
  80118d:	85 c0                	test   %eax,%eax
  80118f:	75 dd                	jne    80116e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801194:	c9                   	leave  
  801195:	c3                   	ret    

00801196 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801196:	55                   	push   %ebp
  801197:	89 e5                	mov    %esp,%ebp
  801199:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80119c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80119f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ab:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011ae:	73 50                	jae    801200 <memmove+0x6a>
  8011b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b6:	01 d0                	add    %edx,%eax
  8011b8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011bb:	76 43                	jbe    801200 <memmove+0x6a>
		s += n;
  8011bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c0:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c6:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011c9:	eb 10                	jmp    8011db <memmove+0x45>
			*--d = *--s;
  8011cb:	ff 4d f8             	decl   -0x8(%ebp)
  8011ce:	ff 4d fc             	decl   -0x4(%ebp)
  8011d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011d4:	8a 10                	mov    (%eax),%dl
  8011d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011d9:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011db:	8b 45 10             	mov    0x10(%ebp),%eax
  8011de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e4:	85 c0                	test   %eax,%eax
  8011e6:	75 e3                	jne    8011cb <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011e8:	eb 23                	jmp    80120d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ed:	8d 50 01             	lea    0x1(%eax),%edx
  8011f0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011f3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011f6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011f9:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011fc:	8a 12                	mov    (%edx),%dl
  8011fe:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801200:	8b 45 10             	mov    0x10(%ebp),%eax
  801203:	8d 50 ff             	lea    -0x1(%eax),%edx
  801206:	89 55 10             	mov    %edx,0x10(%ebp)
  801209:	85 c0                	test   %eax,%eax
  80120b:	75 dd                	jne    8011ea <memmove+0x54>
			*d++ = *s++;

	return dst;
  80120d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801210:	c9                   	leave  
  801211:	c3                   	ret    

00801212 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801212:	55                   	push   %ebp
  801213:	89 e5                	mov    %esp,%ebp
  801215:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801218:	8b 45 08             	mov    0x8(%ebp),%eax
  80121b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80121e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801221:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801224:	eb 2a                	jmp    801250 <memcmp+0x3e>
		if (*s1 != *s2)
  801226:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801229:	8a 10                	mov    (%eax),%dl
  80122b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122e:	8a 00                	mov    (%eax),%al
  801230:	38 c2                	cmp    %al,%dl
  801232:	74 16                	je     80124a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801234:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	0f b6 d0             	movzbl %al,%edx
  80123c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	0f b6 c0             	movzbl %al,%eax
  801244:	29 c2                	sub    %eax,%edx
  801246:	89 d0                	mov    %edx,%eax
  801248:	eb 18                	jmp    801262 <memcmp+0x50>
		s1++, s2++;
  80124a:	ff 45 fc             	incl   -0x4(%ebp)
  80124d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801250:	8b 45 10             	mov    0x10(%ebp),%eax
  801253:	8d 50 ff             	lea    -0x1(%eax),%edx
  801256:	89 55 10             	mov    %edx,0x10(%ebp)
  801259:	85 c0                	test   %eax,%eax
  80125b:	75 c9                	jne    801226 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80125d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801262:	c9                   	leave  
  801263:	c3                   	ret    

00801264 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801264:	55                   	push   %ebp
  801265:	89 e5                	mov    %esp,%ebp
  801267:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80126a:	8b 55 08             	mov    0x8(%ebp),%edx
  80126d:	8b 45 10             	mov    0x10(%ebp),%eax
  801270:	01 d0                	add    %edx,%eax
  801272:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801275:	eb 15                	jmp    80128c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801277:	8b 45 08             	mov    0x8(%ebp),%eax
  80127a:	8a 00                	mov    (%eax),%al
  80127c:	0f b6 d0             	movzbl %al,%edx
  80127f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801282:	0f b6 c0             	movzbl %al,%eax
  801285:	39 c2                	cmp    %eax,%edx
  801287:	74 0d                	je     801296 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801289:	ff 45 08             	incl   0x8(%ebp)
  80128c:	8b 45 08             	mov    0x8(%ebp),%eax
  80128f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801292:	72 e3                	jb     801277 <memfind+0x13>
  801294:	eb 01                	jmp    801297 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801296:	90                   	nop
	return (void *) s;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80129a:	c9                   	leave  
  80129b:	c3                   	ret    

0080129c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80129c:	55                   	push   %ebp
  80129d:	89 e5                	mov    %esp,%ebp
  80129f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012a9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012b0:	eb 03                	jmp    8012b5 <strtol+0x19>
		s++;
  8012b2:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b8:	8a 00                	mov    (%eax),%al
  8012ba:	3c 20                	cmp    $0x20,%al
  8012bc:	74 f4                	je     8012b2 <strtol+0x16>
  8012be:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c1:	8a 00                	mov    (%eax),%al
  8012c3:	3c 09                	cmp    $0x9,%al
  8012c5:	74 eb                	je     8012b2 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ca:	8a 00                	mov    (%eax),%al
  8012cc:	3c 2b                	cmp    $0x2b,%al
  8012ce:	75 05                	jne    8012d5 <strtol+0x39>
		s++;
  8012d0:	ff 45 08             	incl   0x8(%ebp)
  8012d3:	eb 13                	jmp    8012e8 <strtol+0x4c>
	else if (*s == '-')
  8012d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d8:	8a 00                	mov    (%eax),%al
  8012da:	3c 2d                	cmp    $0x2d,%al
  8012dc:	75 0a                	jne    8012e8 <strtol+0x4c>
		s++, neg = 1;
  8012de:	ff 45 08             	incl   0x8(%ebp)
  8012e1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012e8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012ec:	74 06                	je     8012f4 <strtol+0x58>
  8012ee:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012f2:	75 20                	jne    801314 <strtol+0x78>
  8012f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f7:	8a 00                	mov    (%eax),%al
  8012f9:	3c 30                	cmp    $0x30,%al
  8012fb:	75 17                	jne    801314 <strtol+0x78>
  8012fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801300:	40                   	inc    %eax
  801301:	8a 00                	mov    (%eax),%al
  801303:	3c 78                	cmp    $0x78,%al
  801305:	75 0d                	jne    801314 <strtol+0x78>
		s += 2, base = 16;
  801307:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80130b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801312:	eb 28                	jmp    80133c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801314:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801318:	75 15                	jne    80132f <strtol+0x93>
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	3c 30                	cmp    $0x30,%al
  801321:	75 0c                	jne    80132f <strtol+0x93>
		s++, base = 8;
  801323:	ff 45 08             	incl   0x8(%ebp)
  801326:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80132d:	eb 0d                	jmp    80133c <strtol+0xa0>
	else if (base == 0)
  80132f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801333:	75 07                	jne    80133c <strtol+0xa0>
		base = 10;
  801335:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80133c:	8b 45 08             	mov    0x8(%ebp),%eax
  80133f:	8a 00                	mov    (%eax),%al
  801341:	3c 2f                	cmp    $0x2f,%al
  801343:	7e 19                	jle    80135e <strtol+0xc2>
  801345:	8b 45 08             	mov    0x8(%ebp),%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	3c 39                	cmp    $0x39,%al
  80134c:	7f 10                	jg     80135e <strtol+0xc2>
			dig = *s - '0';
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	8a 00                	mov    (%eax),%al
  801353:	0f be c0             	movsbl %al,%eax
  801356:	83 e8 30             	sub    $0x30,%eax
  801359:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80135c:	eb 42                	jmp    8013a0 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80135e:	8b 45 08             	mov    0x8(%ebp),%eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	3c 60                	cmp    $0x60,%al
  801365:	7e 19                	jle    801380 <strtol+0xe4>
  801367:	8b 45 08             	mov    0x8(%ebp),%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	3c 7a                	cmp    $0x7a,%al
  80136e:	7f 10                	jg     801380 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801370:	8b 45 08             	mov    0x8(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	0f be c0             	movsbl %al,%eax
  801378:	83 e8 57             	sub    $0x57,%eax
  80137b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80137e:	eb 20                	jmp    8013a0 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801380:	8b 45 08             	mov    0x8(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	3c 40                	cmp    $0x40,%al
  801387:	7e 39                	jle    8013c2 <strtol+0x126>
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	8a 00                	mov    (%eax),%al
  80138e:	3c 5a                	cmp    $0x5a,%al
  801390:	7f 30                	jg     8013c2 <strtol+0x126>
			dig = *s - 'A' + 10;
  801392:	8b 45 08             	mov    0x8(%ebp),%eax
  801395:	8a 00                	mov    (%eax),%al
  801397:	0f be c0             	movsbl %al,%eax
  80139a:	83 e8 37             	sub    $0x37,%eax
  80139d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013a6:	7d 19                	jge    8013c1 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013a8:	ff 45 08             	incl   0x8(%ebp)
  8013ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ae:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013b2:	89 c2                	mov    %eax,%edx
  8013b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013b7:	01 d0                	add    %edx,%eax
  8013b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013bc:	e9 7b ff ff ff       	jmp    80133c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013c1:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013c2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013c6:	74 08                	je     8013d0 <strtol+0x134>
		*endptr = (char *) s;
  8013c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ce:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013d0:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013d4:	74 07                	je     8013dd <strtol+0x141>
  8013d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013d9:	f7 d8                	neg    %eax
  8013db:	eb 03                	jmp    8013e0 <strtol+0x144>
  8013dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013e0:	c9                   	leave  
  8013e1:	c3                   	ret    

008013e2 <ltostr>:

void
ltostr(long value, char *str)
{
  8013e2:	55                   	push   %ebp
  8013e3:	89 e5                	mov    %esp,%ebp
  8013e5:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013ef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013fa:	79 13                	jns    80140f <ltostr+0x2d>
	{
		neg = 1;
  8013fc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801403:	8b 45 0c             	mov    0xc(%ebp),%eax
  801406:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801409:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80140c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80140f:	8b 45 08             	mov    0x8(%ebp),%eax
  801412:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801417:	99                   	cltd   
  801418:	f7 f9                	idiv   %ecx
  80141a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80141d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801420:	8d 50 01             	lea    0x1(%eax),%edx
  801423:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801426:	89 c2                	mov    %eax,%edx
  801428:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142b:	01 d0                	add    %edx,%eax
  80142d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801430:	83 c2 30             	add    $0x30,%edx
  801433:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801435:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801438:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80143d:	f7 e9                	imul   %ecx
  80143f:	c1 fa 02             	sar    $0x2,%edx
  801442:	89 c8                	mov    %ecx,%eax
  801444:	c1 f8 1f             	sar    $0x1f,%eax
  801447:	29 c2                	sub    %eax,%edx
  801449:	89 d0                	mov    %edx,%eax
  80144b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80144e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801452:	75 bb                	jne    80140f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801454:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80145b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80145e:	48                   	dec    %eax
  80145f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801462:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801466:	74 3d                	je     8014a5 <ltostr+0xc3>
		start = 1 ;
  801468:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80146f:	eb 34                	jmp    8014a5 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801471:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801474:	8b 45 0c             	mov    0xc(%ebp),%eax
  801477:	01 d0                	add    %edx,%eax
  801479:	8a 00                	mov    (%eax),%al
  80147b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80147e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801481:	8b 45 0c             	mov    0xc(%ebp),%eax
  801484:	01 c2                	add    %eax,%edx
  801486:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801489:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148c:	01 c8                	add    %ecx,%eax
  80148e:	8a 00                	mov    (%eax),%al
  801490:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801492:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801495:	8b 45 0c             	mov    0xc(%ebp),%eax
  801498:	01 c2                	add    %eax,%edx
  80149a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80149d:	88 02                	mov    %al,(%edx)
		start++ ;
  80149f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014a2:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014a8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014ab:	7c c4                	jl     801471 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014ad:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b3:	01 d0                	add    %edx,%eax
  8014b5:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014b8:	90                   	nop
  8014b9:	c9                   	leave  
  8014ba:	c3                   	ret    

008014bb <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014bb:	55                   	push   %ebp
  8014bc:	89 e5                	mov    %esp,%ebp
  8014be:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014c1:	ff 75 08             	pushl  0x8(%ebp)
  8014c4:	e8 c4 f9 ff ff       	call   800e8d <strlen>
  8014c9:	83 c4 04             	add    $0x4,%esp
  8014cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014cf:	ff 75 0c             	pushl  0xc(%ebp)
  8014d2:	e8 b6 f9 ff ff       	call   800e8d <strlen>
  8014d7:	83 c4 04             	add    $0x4,%esp
  8014da:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014eb:	eb 17                	jmp    801504 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014ed:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f3:	01 c2                	add    %eax,%edx
  8014f5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fb:	01 c8                	add    %ecx,%eax
  8014fd:	8a 00                	mov    (%eax),%al
  8014ff:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801501:	ff 45 fc             	incl   -0x4(%ebp)
  801504:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801507:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80150a:	7c e1                	jl     8014ed <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80150c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801513:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80151a:	eb 1f                	jmp    80153b <strcconcat+0x80>
		final[s++] = str2[i] ;
  80151c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80151f:	8d 50 01             	lea    0x1(%eax),%edx
  801522:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801525:	89 c2                	mov    %eax,%edx
  801527:	8b 45 10             	mov    0x10(%ebp),%eax
  80152a:	01 c2                	add    %eax,%edx
  80152c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80152f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801532:	01 c8                	add    %ecx,%eax
  801534:	8a 00                	mov    (%eax),%al
  801536:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801538:	ff 45 f8             	incl   -0x8(%ebp)
  80153b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80153e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801541:	7c d9                	jl     80151c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801543:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801546:	8b 45 10             	mov    0x10(%ebp),%eax
  801549:	01 d0                	add    %edx,%eax
  80154b:	c6 00 00             	movb   $0x0,(%eax)
}
  80154e:	90                   	nop
  80154f:	c9                   	leave  
  801550:	c3                   	ret    

00801551 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801551:	55                   	push   %ebp
  801552:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801554:	8b 45 14             	mov    0x14(%ebp),%eax
  801557:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80155d:	8b 45 14             	mov    0x14(%ebp),%eax
  801560:	8b 00                	mov    (%eax),%eax
  801562:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801569:	8b 45 10             	mov    0x10(%ebp),%eax
  80156c:	01 d0                	add    %edx,%eax
  80156e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801574:	eb 0c                	jmp    801582 <strsplit+0x31>
			*string++ = 0;
  801576:	8b 45 08             	mov    0x8(%ebp),%eax
  801579:	8d 50 01             	lea    0x1(%eax),%edx
  80157c:	89 55 08             	mov    %edx,0x8(%ebp)
  80157f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801582:	8b 45 08             	mov    0x8(%ebp),%eax
  801585:	8a 00                	mov    (%eax),%al
  801587:	84 c0                	test   %al,%al
  801589:	74 18                	je     8015a3 <strsplit+0x52>
  80158b:	8b 45 08             	mov    0x8(%ebp),%eax
  80158e:	8a 00                	mov    (%eax),%al
  801590:	0f be c0             	movsbl %al,%eax
  801593:	50                   	push   %eax
  801594:	ff 75 0c             	pushl  0xc(%ebp)
  801597:	e8 83 fa ff ff       	call   80101f <strchr>
  80159c:	83 c4 08             	add    $0x8,%esp
  80159f:	85 c0                	test   %eax,%eax
  8015a1:	75 d3                	jne    801576 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	84 c0                	test   %al,%al
  8015aa:	74 5a                	je     801606 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8015af:	8b 00                	mov    (%eax),%eax
  8015b1:	83 f8 0f             	cmp    $0xf,%eax
  8015b4:	75 07                	jne    8015bd <strsplit+0x6c>
		{
			return 0;
  8015b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8015bb:	eb 66                	jmp    801623 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8015c0:	8b 00                	mov    (%eax),%eax
  8015c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8015c5:	8b 55 14             	mov    0x14(%ebp),%edx
  8015c8:	89 0a                	mov    %ecx,(%edx)
  8015ca:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d4:	01 c2                	add    %eax,%edx
  8015d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d9:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015db:	eb 03                	jmp    8015e0 <strsplit+0x8f>
			string++;
  8015dd:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e3:	8a 00                	mov    (%eax),%al
  8015e5:	84 c0                	test   %al,%al
  8015e7:	74 8b                	je     801574 <strsplit+0x23>
  8015e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ec:	8a 00                	mov    (%eax),%al
  8015ee:	0f be c0             	movsbl %al,%eax
  8015f1:	50                   	push   %eax
  8015f2:	ff 75 0c             	pushl  0xc(%ebp)
  8015f5:	e8 25 fa ff ff       	call   80101f <strchr>
  8015fa:	83 c4 08             	add    $0x8,%esp
  8015fd:	85 c0                	test   %eax,%eax
  8015ff:	74 dc                	je     8015dd <strsplit+0x8c>
			string++;
	}
  801601:	e9 6e ff ff ff       	jmp    801574 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801606:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801607:	8b 45 14             	mov    0x14(%ebp),%eax
  80160a:	8b 00                	mov    (%eax),%eax
  80160c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801613:	8b 45 10             	mov    0x10(%ebp),%eax
  801616:	01 d0                	add    %edx,%eax
  801618:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80161e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801623:	c9                   	leave  
  801624:	c3                   	ret    

00801625 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801625:	55                   	push   %ebp
  801626:	89 e5                	mov    %esp,%ebp
  801628:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80162b:	8b 45 08             	mov    0x8(%ebp),%eax
  80162e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801631:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801638:	eb 4a                	jmp    801684 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80163a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
  801640:	01 c2                	add    %eax,%edx
  801642:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801645:	8b 45 0c             	mov    0xc(%ebp),%eax
  801648:	01 c8                	add    %ecx,%eax
  80164a:	8a 00                	mov    (%eax),%al
  80164c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80164e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801651:	8b 45 0c             	mov    0xc(%ebp),%eax
  801654:	01 d0                	add    %edx,%eax
  801656:	8a 00                	mov    (%eax),%al
  801658:	3c 40                	cmp    $0x40,%al
  80165a:	7e 25                	jle    801681 <str2lower+0x5c>
  80165c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801662:	01 d0                	add    %edx,%eax
  801664:	8a 00                	mov    (%eax),%al
  801666:	3c 5a                	cmp    $0x5a,%al
  801668:	7f 17                	jg     801681 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80166a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80166d:	8b 45 08             	mov    0x8(%ebp),%eax
  801670:	01 d0                	add    %edx,%eax
  801672:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801675:	8b 55 08             	mov    0x8(%ebp),%edx
  801678:	01 ca                	add    %ecx,%edx
  80167a:	8a 12                	mov    (%edx),%dl
  80167c:	83 c2 20             	add    $0x20,%edx
  80167f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801681:	ff 45 fc             	incl   -0x4(%ebp)
  801684:	ff 75 0c             	pushl  0xc(%ebp)
  801687:	e8 01 f8 ff ff       	call   800e8d <strlen>
  80168c:	83 c4 04             	add    $0x4,%esp
  80168f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801692:	7f a6                	jg     80163a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801694:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801697:	c9                   	leave  
  801698:	c3                   	ret    

00801699 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801699:	55                   	push   %ebp
  80169a:	89 e5                	mov    %esp,%ebp
  80169c:	57                   	push   %edi
  80169d:	56                   	push   %esi
  80169e:	53                   	push   %ebx
  80169f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016ab:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016ae:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016b1:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016b4:	cd 30                	int    $0x30
  8016b6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016bc:	83 c4 10             	add    $0x10,%esp
  8016bf:	5b                   	pop    %ebx
  8016c0:	5e                   	pop    %esi
  8016c1:	5f                   	pop    %edi
  8016c2:	5d                   	pop    %ebp
  8016c3:	c3                   	ret    

008016c4 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016c4:	55                   	push   %ebp
  8016c5:	89 e5                	mov    %esp,%ebp
  8016c7:	83 ec 04             	sub    $0x4,%esp
  8016ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8016cd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016d0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016d3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016da:	6a 00                	push   $0x0
  8016dc:	51                   	push   %ecx
  8016dd:	52                   	push   %edx
  8016de:	ff 75 0c             	pushl  0xc(%ebp)
  8016e1:	50                   	push   %eax
  8016e2:	6a 00                	push   $0x0
  8016e4:	e8 b0 ff ff ff       	call   801699 <syscall>
  8016e9:	83 c4 18             	add    $0x18,%esp
}
  8016ec:	90                   	nop
  8016ed:	c9                   	leave  
  8016ee:	c3                   	ret    

008016ef <sys_cgetc>:

int
sys_cgetc(void)
{
  8016ef:	55                   	push   %ebp
  8016f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016f2:	6a 00                	push   $0x0
  8016f4:	6a 00                	push   $0x0
  8016f6:	6a 00                	push   $0x0
  8016f8:	6a 00                	push   $0x0
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 02                	push   $0x2
  8016fe:	e8 96 ff ff ff       	call   801699 <syscall>
  801703:	83 c4 18             	add    $0x18,%esp
}
  801706:	c9                   	leave  
  801707:	c3                   	ret    

00801708 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801708:	55                   	push   %ebp
  801709:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80170b:	6a 00                	push   $0x0
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 03                	push   $0x3
  801717:	e8 7d ff ff ff       	call   801699 <syscall>
  80171c:	83 c4 18             	add    $0x18,%esp
}
  80171f:	90                   	nop
  801720:	c9                   	leave  
  801721:	c3                   	ret    

00801722 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801722:	55                   	push   %ebp
  801723:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	6a 00                	push   $0x0
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	6a 04                	push   $0x4
  801731:	e8 63 ff ff ff       	call   801699 <syscall>
  801736:	83 c4 18             	add    $0x18,%esp
}
  801739:	90                   	nop
  80173a:	c9                   	leave  
  80173b:	c3                   	ret    

0080173c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80173c:	55                   	push   %ebp
  80173d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80173f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801742:	8b 45 08             	mov    0x8(%ebp),%eax
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	6a 00                	push   $0x0
  80174b:	52                   	push   %edx
  80174c:	50                   	push   %eax
  80174d:	6a 08                	push   $0x8
  80174f:	e8 45 ff ff ff       	call   801699 <syscall>
  801754:	83 c4 18             	add    $0x18,%esp
}
  801757:	c9                   	leave  
  801758:	c3                   	ret    

00801759 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801759:	55                   	push   %ebp
  80175a:	89 e5                	mov    %esp,%ebp
  80175c:	56                   	push   %esi
  80175d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80175e:	8b 75 18             	mov    0x18(%ebp),%esi
  801761:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801764:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801767:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	56                   	push   %esi
  80176e:	53                   	push   %ebx
  80176f:	51                   	push   %ecx
  801770:	52                   	push   %edx
  801771:	50                   	push   %eax
  801772:	6a 09                	push   $0x9
  801774:	e8 20 ff ff ff       	call   801699 <syscall>
  801779:	83 c4 18             	add    $0x18,%esp
}
  80177c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80177f:	5b                   	pop    %ebx
  801780:	5e                   	pop    %esi
  801781:	5d                   	pop    %ebp
  801782:	c3                   	ret    

00801783 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801783:	55                   	push   %ebp
  801784:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	ff 75 08             	pushl  0x8(%ebp)
  801791:	6a 0a                	push   $0xa
  801793:	e8 01 ff ff ff       	call   801699 <syscall>
  801798:	83 c4 18             	add    $0x18,%esp
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	ff 75 0c             	pushl  0xc(%ebp)
  8017a9:	ff 75 08             	pushl  0x8(%ebp)
  8017ac:	6a 0b                	push   $0xb
  8017ae:	e8 e6 fe ff ff       	call   801699 <syscall>
  8017b3:	83 c4 18             	add    $0x18,%esp
}
  8017b6:	c9                   	leave  
  8017b7:	c3                   	ret    

008017b8 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017b8:	55                   	push   %ebp
  8017b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 0c                	push   $0xc
  8017c7:	e8 cd fe ff ff       	call   801699 <syscall>
  8017cc:	83 c4 18             	add    $0x18,%esp
}
  8017cf:	c9                   	leave  
  8017d0:	c3                   	ret    

008017d1 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017d1:	55                   	push   %ebp
  8017d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 0d                	push   $0xd
  8017e0:	e8 b4 fe ff ff       	call   801699 <syscall>
  8017e5:	83 c4 18             	add    $0x18,%esp
}
  8017e8:	c9                   	leave  
  8017e9:	c3                   	ret    

008017ea <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 0e                	push   $0xe
  8017f9:	e8 9b fe ff ff       	call   801699 <syscall>
  8017fe:	83 c4 18             	add    $0x18,%esp
}
  801801:	c9                   	leave  
  801802:	c3                   	ret    

00801803 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801803:	55                   	push   %ebp
  801804:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801806:	6a 00                	push   $0x0
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 0f                	push   $0xf
  801812:	e8 82 fe ff ff       	call   801699 <syscall>
  801817:	83 c4 18             	add    $0x18,%esp
}
  80181a:	c9                   	leave  
  80181b:	c3                   	ret    

0080181c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80181c:	55                   	push   %ebp
  80181d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80181f:	6a 00                	push   $0x0
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	ff 75 08             	pushl  0x8(%ebp)
  80182a:	6a 10                	push   $0x10
  80182c:	e8 68 fe ff ff       	call   801699 <syscall>
  801831:	83 c4 18             	add    $0x18,%esp
}
  801834:	c9                   	leave  
  801835:	c3                   	ret    

00801836 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801836:	55                   	push   %ebp
  801837:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 11                	push   $0x11
  801845:	e8 4f fe ff ff       	call   801699 <syscall>
  80184a:	83 c4 18             	add    $0x18,%esp
}
  80184d:	90                   	nop
  80184e:	c9                   	leave  
  80184f:	c3                   	ret    

00801850 <sys_cputc>:

void
sys_cputc(const char c)
{
  801850:	55                   	push   %ebp
  801851:	89 e5                	mov    %esp,%ebp
  801853:	83 ec 04             	sub    $0x4,%esp
  801856:	8b 45 08             	mov    0x8(%ebp),%eax
  801859:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80185c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	50                   	push   %eax
  801869:	6a 01                	push   $0x1
  80186b:	e8 29 fe ff ff       	call   801699 <syscall>
  801870:	83 c4 18             	add    $0x18,%esp
}
  801873:	90                   	nop
  801874:	c9                   	leave  
  801875:	c3                   	ret    

00801876 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801876:	55                   	push   %ebp
  801877:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 14                	push   $0x14
  801885:	e8 0f fe ff ff       	call   801699 <syscall>
  80188a:	83 c4 18             	add    $0x18,%esp
}
  80188d:	90                   	nop
  80188e:	c9                   	leave  
  80188f:	c3                   	ret    

00801890 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801890:	55                   	push   %ebp
  801891:	89 e5                	mov    %esp,%ebp
  801893:	83 ec 04             	sub    $0x4,%esp
  801896:	8b 45 10             	mov    0x10(%ebp),%eax
  801899:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80189c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80189f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a6:	6a 00                	push   $0x0
  8018a8:	51                   	push   %ecx
  8018a9:	52                   	push   %edx
  8018aa:	ff 75 0c             	pushl  0xc(%ebp)
  8018ad:	50                   	push   %eax
  8018ae:	6a 15                	push   $0x15
  8018b0:	e8 e4 fd ff ff       	call   801699 <syscall>
  8018b5:	83 c4 18             	add    $0x18,%esp
}
  8018b8:	c9                   	leave  
  8018b9:	c3                   	ret    

008018ba <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018ba:	55                   	push   %ebp
  8018bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018bd:	8b 55 10             	mov    0x10(%ebp),%edx
  8018c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018c3:	6a 00                	push   $0x0
  8018c5:	6a 00                	push   $0x0
  8018c7:	52                   	push   %edx
  8018c8:	50                   	push   %eax
  8018c9:	ff 75 08             	pushl  0x8(%ebp)
  8018cc:	6a 16                	push   $0x16
  8018ce:	e8 c6 fd ff ff       	call   801699 <syscall>
  8018d3:	83 c4 18             	add    $0x18,%esp
}
  8018d6:	c9                   	leave  
  8018d7:	c3                   	ret    

008018d8 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018d8:	55                   	push   %ebp
  8018d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018de:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	52                   	push   %edx
  8018e8:	50                   	push   %eax
  8018e9:	6a 17                	push   $0x17
  8018eb:	e8 a9 fd ff ff       	call   801699 <syscall>
  8018f0:	83 c4 18             	add    $0x18,%esp
}
  8018f3:	c9                   	leave  
  8018f4:	c3                   	ret    

008018f5 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	52                   	push   %edx
  801905:	50                   	push   %eax
  801906:	6a 18                	push   $0x18
  801908:	e8 8c fd ff ff       	call   801699 <syscall>
  80190d:	83 c4 18             	add    $0x18,%esp
}
  801910:	c9                   	leave  
  801911:	c3                   	ret    

00801912 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801912:	55                   	push   %ebp
  801913:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	6a 00                	push   $0x0
  80191a:	ff 75 14             	pushl  0x14(%ebp)
  80191d:	ff 75 10             	pushl  0x10(%ebp)
  801920:	ff 75 0c             	pushl  0xc(%ebp)
  801923:	50                   	push   %eax
  801924:	6a 19                	push   $0x19
  801926:	e8 6e fd ff ff       	call   801699 <syscall>
  80192b:	83 c4 18             	add    $0x18,%esp
}
  80192e:	c9                   	leave  
  80192f:	c3                   	ret    

00801930 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801930:	55                   	push   %ebp
  801931:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801933:	8b 45 08             	mov    0x8(%ebp),%eax
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	50                   	push   %eax
  80193f:	6a 1a                	push   $0x1a
  801941:	e8 53 fd ff ff       	call   801699 <syscall>
  801946:	83 c4 18             	add    $0x18,%esp
}
  801949:	90                   	nop
  80194a:	c9                   	leave  
  80194b:	c3                   	ret    

0080194c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80194c:	55                   	push   %ebp
  80194d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80194f:	8b 45 08             	mov    0x8(%ebp),%eax
  801952:	6a 00                	push   $0x0
  801954:	6a 00                	push   $0x0
  801956:	6a 00                	push   $0x0
  801958:	6a 00                	push   $0x0
  80195a:	50                   	push   %eax
  80195b:	6a 1b                	push   $0x1b
  80195d:	e8 37 fd ff ff       	call   801699 <syscall>
  801962:	83 c4 18             	add    $0x18,%esp
}
  801965:	c9                   	leave  
  801966:	c3                   	ret    

00801967 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801967:	55                   	push   %ebp
  801968:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80196a:	6a 00                	push   $0x0
  80196c:	6a 00                	push   $0x0
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 05                	push   $0x5
  801976:	e8 1e fd ff ff       	call   801699 <syscall>
  80197b:	83 c4 18             	add    $0x18,%esp
}
  80197e:	c9                   	leave  
  80197f:	c3                   	ret    

00801980 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801980:	55                   	push   %ebp
  801981:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 06                	push   $0x6
  80198f:	e8 05 fd ff ff       	call   801699 <syscall>
  801994:	83 c4 18             	add    $0x18,%esp
}
  801997:	c9                   	leave  
  801998:	c3                   	ret    

00801999 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801999:	55                   	push   %ebp
  80199a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 07                	push   $0x7
  8019a8:	e8 ec fc ff ff       	call   801699 <syscall>
  8019ad:	83 c4 18             	add    $0x18,%esp
}
  8019b0:	c9                   	leave  
  8019b1:	c3                   	ret    

008019b2 <sys_exit_env>:


void sys_exit_env(void)
{
  8019b2:	55                   	push   %ebp
  8019b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 1c                	push   $0x1c
  8019c1:	e8 d3 fc ff ff       	call   801699 <syscall>
  8019c6:	83 c4 18             	add    $0x18,%esp
}
  8019c9:	90                   	nop
  8019ca:	c9                   	leave  
  8019cb:	c3                   	ret    

008019cc <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019cc:	55                   	push   %ebp
  8019cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019cf:	6a 00                	push   $0x0
  8019d1:	6a 00                	push   $0x0
  8019d3:	ff 75 10             	pushl  0x10(%ebp)
  8019d6:	ff 75 0c             	pushl  0xc(%ebp)
  8019d9:	ff 75 08             	pushl  0x8(%ebp)
  8019dc:	6a 13                	push   $0x13
  8019de:	e8 b6 fc ff ff       	call   801699 <syscall>
  8019e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8019e6:	90                   	nop
}
  8019e7:	c9                   	leave  
  8019e8:	c3                   	ret    

008019e9 <sys_rcr2>:
uint32 sys_rcr2()
{
  8019e9:	55                   	push   %ebp
  8019ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019ec:	6a 00                	push   $0x0
  8019ee:	6a 00                	push   $0x0
  8019f0:	6a 00                	push   $0x0
  8019f2:	6a 00                	push   $0x0
  8019f4:	6a 00                	push   $0x0
  8019f6:	6a 1e                	push   $0x1e
  8019f8:	e8 9c fc ff ff       	call   801699 <syscall>
  8019fd:	83 c4 18             	add    $0x18,%esp
}
  801a00:	c9                   	leave  
  801a01:	c3                   	ret    

00801a02 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a02:	55                   	push   %ebp
  801a03:	89 e5                	mov    %esp,%ebp
  801a05:	83 ec 04             	sub    $0x4,%esp
  801a08:	8b 45 08             	mov    0x8(%ebp),%eax
  801a0b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a0e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	50                   	push   %eax
  801a1b:	6a 1f                	push   $0x1f
  801a1d:	e8 77 fc ff ff       	call   801699 <syscall>
  801a22:	83 c4 18             	add    $0x18,%esp
	return ;
  801a25:	90                   	nop
}
  801a26:	c9                   	leave  
  801a27:	c3                   	ret    

00801a28 <rsttst>:
void rsttst()
{
  801a28:	55                   	push   %ebp
  801a29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 00                	push   $0x0
  801a35:	6a 21                	push   $0x21
  801a37:	e8 5d fc ff ff       	call   801699 <syscall>
  801a3c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a3f:	90                   	nop
}
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
  801a45:	83 ec 04             	sub    $0x4,%esp
  801a48:	8b 45 14             	mov    0x14(%ebp),%eax
  801a4b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a4e:	8b 55 18             	mov    0x18(%ebp),%edx
  801a51:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a55:	52                   	push   %edx
  801a56:	50                   	push   %eax
  801a57:	ff 75 10             	pushl  0x10(%ebp)
  801a5a:	ff 75 0c             	pushl  0xc(%ebp)
  801a5d:	ff 75 08             	pushl  0x8(%ebp)
  801a60:	6a 20                	push   $0x20
  801a62:	e8 32 fc ff ff       	call   801699 <syscall>
  801a67:	83 c4 18             	add    $0x18,%esp
	return ;
  801a6a:	90                   	nop
}
  801a6b:	c9                   	leave  
  801a6c:	c3                   	ret    

00801a6d <chktst>:
void chktst(uint32 n)
{
  801a6d:	55                   	push   %ebp
  801a6e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 00                	push   $0x0
  801a76:	6a 00                	push   $0x0
  801a78:	ff 75 08             	pushl  0x8(%ebp)
  801a7b:	6a 22                	push   $0x22
  801a7d:	e8 17 fc ff ff       	call   801699 <syscall>
  801a82:	83 c4 18             	add    $0x18,%esp
	return ;
  801a85:	90                   	nop
}
  801a86:	c9                   	leave  
  801a87:	c3                   	ret    

00801a88 <inctst>:

void inctst()
{
  801a88:	55                   	push   %ebp
  801a89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	6a 00                	push   $0x0
  801a95:	6a 23                	push   $0x23
  801a97:	e8 fd fb ff ff       	call   801699 <syscall>
  801a9c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a9f:	90                   	nop
}
  801aa0:	c9                   	leave  
  801aa1:	c3                   	ret    

00801aa2 <gettst>:
uint32 gettst()
{
  801aa2:	55                   	push   %ebp
  801aa3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801aa5:	6a 00                	push   $0x0
  801aa7:	6a 00                	push   $0x0
  801aa9:	6a 00                	push   $0x0
  801aab:	6a 00                	push   $0x0
  801aad:	6a 00                	push   $0x0
  801aaf:	6a 24                	push   $0x24
  801ab1:	e8 e3 fb ff ff       	call   801699 <syscall>
  801ab6:	83 c4 18             	add    $0x18,%esp
}
  801ab9:	c9                   	leave  
  801aba:	c3                   	ret    

00801abb <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801abb:	55                   	push   %ebp
  801abc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801abe:	6a 00                	push   $0x0
  801ac0:	6a 00                	push   $0x0
  801ac2:	6a 00                	push   $0x0
  801ac4:	6a 00                	push   $0x0
  801ac6:	6a 00                	push   $0x0
  801ac8:	6a 25                	push   $0x25
  801aca:	e8 ca fb ff ff       	call   801699 <syscall>
  801acf:	83 c4 18             	add    $0x18,%esp
  801ad2:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801ad7:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801adc:	c9                   	leave  
  801add:	c3                   	ret    

00801ade <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801ade:	55                   	push   %ebp
  801adf:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae4:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801ae9:	6a 00                	push   $0x0
  801aeb:	6a 00                	push   $0x0
  801aed:	6a 00                	push   $0x0
  801aef:	6a 00                	push   $0x0
  801af1:	ff 75 08             	pushl  0x8(%ebp)
  801af4:	6a 26                	push   $0x26
  801af6:	e8 9e fb ff ff       	call   801699 <syscall>
  801afb:	83 c4 18             	add    $0x18,%esp
	return ;
  801afe:	90                   	nop
}
  801aff:	c9                   	leave  
  801b00:	c3                   	ret    

00801b01 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b01:	55                   	push   %ebp
  801b02:	89 e5                	mov    %esp,%ebp
  801b04:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b05:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b08:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b11:	6a 00                	push   $0x0
  801b13:	53                   	push   %ebx
  801b14:	51                   	push   %ecx
  801b15:	52                   	push   %edx
  801b16:	50                   	push   %eax
  801b17:	6a 27                	push   $0x27
  801b19:	e8 7b fb ff ff       	call   801699 <syscall>
  801b1e:	83 c4 18             	add    $0x18,%esp
}
  801b21:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b24:	c9                   	leave  
  801b25:	c3                   	ret    

00801b26 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b26:	55                   	push   %ebp
  801b27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b29:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2f:	6a 00                	push   $0x0
  801b31:	6a 00                	push   $0x0
  801b33:	6a 00                	push   $0x0
  801b35:	52                   	push   %edx
  801b36:	50                   	push   %eax
  801b37:	6a 28                	push   $0x28
  801b39:	e8 5b fb ff ff       	call   801699 <syscall>
  801b3e:	83 c4 18             	add    $0x18,%esp
}
  801b41:	c9                   	leave  
  801b42:	c3                   	ret    

00801b43 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b43:	55                   	push   %ebp
  801b44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b46:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b49:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4f:	6a 00                	push   $0x0
  801b51:	51                   	push   %ecx
  801b52:	ff 75 10             	pushl  0x10(%ebp)
  801b55:	52                   	push   %edx
  801b56:	50                   	push   %eax
  801b57:	6a 29                	push   $0x29
  801b59:	e8 3b fb ff ff       	call   801699 <syscall>
  801b5e:	83 c4 18             	add    $0x18,%esp
}
  801b61:	c9                   	leave  
  801b62:	c3                   	ret    

00801b63 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b63:	55                   	push   %ebp
  801b64:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b66:	6a 00                	push   $0x0
  801b68:	6a 00                	push   $0x0
  801b6a:	ff 75 10             	pushl  0x10(%ebp)
  801b6d:	ff 75 0c             	pushl  0xc(%ebp)
  801b70:	ff 75 08             	pushl  0x8(%ebp)
  801b73:	6a 12                	push   $0x12
  801b75:	e8 1f fb ff ff       	call   801699 <syscall>
  801b7a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b7d:	90                   	nop
}
  801b7e:	c9                   	leave  
  801b7f:	c3                   	ret    

00801b80 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b80:	55                   	push   %ebp
  801b81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b83:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b86:	8b 45 08             	mov    0x8(%ebp),%eax
  801b89:	6a 00                	push   $0x0
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	52                   	push   %edx
  801b90:	50                   	push   %eax
  801b91:	6a 2a                	push   $0x2a
  801b93:	e8 01 fb ff ff       	call   801699 <syscall>
  801b98:	83 c4 18             	add    $0x18,%esp
	return;
  801b9b:	90                   	nop
}
  801b9c:	c9                   	leave  
  801b9d:	c3                   	ret    

00801b9e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b9e:	55                   	push   %ebp
  801b9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801ba1:	6a 00                	push   $0x0
  801ba3:	6a 00                	push   $0x0
  801ba5:	6a 00                	push   $0x0
  801ba7:	6a 00                	push   $0x0
  801ba9:	6a 00                	push   $0x0
  801bab:	6a 2b                	push   $0x2b
  801bad:	e8 e7 fa ff ff       	call   801699 <syscall>
  801bb2:	83 c4 18             	add    $0x18,%esp
}
  801bb5:	c9                   	leave  
  801bb6:	c3                   	ret    

00801bb7 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bb7:	55                   	push   %ebp
  801bb8:	89 e5                	mov    %esp,%ebp
  801bba:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bbd:	83 ec 04             	sub    $0x4,%esp
  801bc0:	68 c8 28 80 00       	push   $0x8028c8
  801bc5:	68 0a 01 00 00       	push   $0x10a
  801bca:	68 d8 28 80 00       	push   $0x8028d8
  801bcf:	e8 12 e9 ff ff       	call   8004e6 <_panic>

00801bd4 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bd4:	55                   	push   %ebp
  801bd5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bd7:	6a 00                	push   $0x0
  801bd9:	6a 00                	push   $0x0
  801bdb:	6a 00                	push   $0x0
  801bdd:	ff 75 0c             	pushl  0xc(%ebp)
  801be0:	ff 75 08             	pushl  0x8(%ebp)
  801be3:	6a 33                	push   $0x33
  801be5:	e8 af fa ff ff       	call   801699 <syscall>
  801bea:	83 c4 18             	add    $0x18,%esp
	return;
  801bed:	90                   	nop
}
  801bee:	c9                   	leave  
  801bef:	c3                   	ret    

00801bf0 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bf0:	55                   	push   %ebp
  801bf1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801bf3:	6a 00                	push   $0x0
  801bf5:	6a 00                	push   $0x0
  801bf7:	6a 00                	push   $0x0
  801bf9:	ff 75 0c             	pushl  0xc(%ebp)
  801bfc:	ff 75 08             	pushl  0x8(%ebp)
  801bff:	6a 34                	push   $0x34
  801c01:	e8 93 fa ff ff       	call   801699 <syscall>
  801c06:	83 c4 18             	add    $0x18,%esp
	return ;
  801c09:	90                   	nop
}
  801c0a:	c9                   	leave  
  801c0b:	c3                   	ret    

00801c0c <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c0c:	55                   	push   %ebp
  801c0d:	89 e5                	mov    %esp,%ebp
  801c0f:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c12:	8b 55 08             	mov    0x8(%ebp),%edx
  801c15:	89 d0                	mov    %edx,%eax
  801c17:	c1 e0 02             	shl    $0x2,%eax
  801c1a:	01 d0                	add    %edx,%eax
  801c1c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c23:	01 d0                	add    %edx,%eax
  801c25:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c2c:	01 d0                	add    %edx,%eax
  801c2e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c35:	01 d0                	add    %edx,%eax
  801c37:	c1 e0 04             	shl    $0x4,%eax
  801c3a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c3d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c44:	0f 31                	rdtsc  
  801c46:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c49:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c4c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c4f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c52:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c55:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c58:	eb 46                	jmp    801ca0 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c5a:	0f 31                	rdtsc  
  801c5c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c5f:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c62:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c65:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c68:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c6b:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c6e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c74:	29 c2                	sub    %eax,%edx
  801c76:	89 d0                	mov    %edx,%eax
  801c78:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c7b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c81:	89 d1                	mov    %edx,%ecx
  801c83:	29 c1                	sub    %eax,%ecx
  801c85:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c88:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c8b:	39 c2                	cmp    %eax,%edx
  801c8d:	0f 97 c0             	seta   %al
  801c90:	0f b6 c0             	movzbl %al,%eax
  801c93:	29 c1                	sub    %eax,%ecx
  801c95:	89 c8                	mov    %ecx,%eax
  801c97:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c9a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801ca0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ca3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801ca6:	72 b2                	jb     801c5a <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801ca8:	90                   	nop
  801ca9:	c9                   	leave  
  801caa:	c3                   	ret    

00801cab <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801cab:	55                   	push   %ebp
  801cac:	89 e5                	mov    %esp,%ebp
  801cae:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801cb1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cb8:	eb 03                	jmp    801cbd <busy_wait+0x12>
  801cba:	ff 45 fc             	incl   -0x4(%ebp)
  801cbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cc0:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cc3:	72 f5                	jb     801cba <busy_wait+0xf>
	return i;
  801cc5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801cc8:	c9                   	leave  
  801cc9:	c3                   	ret    
  801cca:	66 90                	xchg   %ax,%ax

00801ccc <__udivdi3>:
  801ccc:	55                   	push   %ebp
  801ccd:	57                   	push   %edi
  801cce:	56                   	push   %esi
  801ccf:	53                   	push   %ebx
  801cd0:	83 ec 1c             	sub    $0x1c,%esp
  801cd3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801cd7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801cdb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cdf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801ce3:	89 ca                	mov    %ecx,%edx
  801ce5:	89 f8                	mov    %edi,%eax
  801ce7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801ceb:	85 f6                	test   %esi,%esi
  801ced:	75 2d                	jne    801d1c <__udivdi3+0x50>
  801cef:	39 cf                	cmp    %ecx,%edi
  801cf1:	77 65                	ja     801d58 <__udivdi3+0x8c>
  801cf3:	89 fd                	mov    %edi,%ebp
  801cf5:	85 ff                	test   %edi,%edi
  801cf7:	75 0b                	jne    801d04 <__udivdi3+0x38>
  801cf9:	b8 01 00 00 00       	mov    $0x1,%eax
  801cfe:	31 d2                	xor    %edx,%edx
  801d00:	f7 f7                	div    %edi
  801d02:	89 c5                	mov    %eax,%ebp
  801d04:	31 d2                	xor    %edx,%edx
  801d06:	89 c8                	mov    %ecx,%eax
  801d08:	f7 f5                	div    %ebp
  801d0a:	89 c1                	mov    %eax,%ecx
  801d0c:	89 d8                	mov    %ebx,%eax
  801d0e:	f7 f5                	div    %ebp
  801d10:	89 cf                	mov    %ecx,%edi
  801d12:	89 fa                	mov    %edi,%edx
  801d14:	83 c4 1c             	add    $0x1c,%esp
  801d17:	5b                   	pop    %ebx
  801d18:	5e                   	pop    %esi
  801d19:	5f                   	pop    %edi
  801d1a:	5d                   	pop    %ebp
  801d1b:	c3                   	ret    
  801d1c:	39 ce                	cmp    %ecx,%esi
  801d1e:	77 28                	ja     801d48 <__udivdi3+0x7c>
  801d20:	0f bd fe             	bsr    %esi,%edi
  801d23:	83 f7 1f             	xor    $0x1f,%edi
  801d26:	75 40                	jne    801d68 <__udivdi3+0x9c>
  801d28:	39 ce                	cmp    %ecx,%esi
  801d2a:	72 0a                	jb     801d36 <__udivdi3+0x6a>
  801d2c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d30:	0f 87 9e 00 00 00    	ja     801dd4 <__udivdi3+0x108>
  801d36:	b8 01 00 00 00       	mov    $0x1,%eax
  801d3b:	89 fa                	mov    %edi,%edx
  801d3d:	83 c4 1c             	add    $0x1c,%esp
  801d40:	5b                   	pop    %ebx
  801d41:	5e                   	pop    %esi
  801d42:	5f                   	pop    %edi
  801d43:	5d                   	pop    %ebp
  801d44:	c3                   	ret    
  801d45:	8d 76 00             	lea    0x0(%esi),%esi
  801d48:	31 ff                	xor    %edi,%edi
  801d4a:	31 c0                	xor    %eax,%eax
  801d4c:	89 fa                	mov    %edi,%edx
  801d4e:	83 c4 1c             	add    $0x1c,%esp
  801d51:	5b                   	pop    %ebx
  801d52:	5e                   	pop    %esi
  801d53:	5f                   	pop    %edi
  801d54:	5d                   	pop    %ebp
  801d55:	c3                   	ret    
  801d56:	66 90                	xchg   %ax,%ax
  801d58:	89 d8                	mov    %ebx,%eax
  801d5a:	f7 f7                	div    %edi
  801d5c:	31 ff                	xor    %edi,%edi
  801d5e:	89 fa                	mov    %edi,%edx
  801d60:	83 c4 1c             	add    $0x1c,%esp
  801d63:	5b                   	pop    %ebx
  801d64:	5e                   	pop    %esi
  801d65:	5f                   	pop    %edi
  801d66:	5d                   	pop    %ebp
  801d67:	c3                   	ret    
  801d68:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d6d:	89 eb                	mov    %ebp,%ebx
  801d6f:	29 fb                	sub    %edi,%ebx
  801d71:	89 f9                	mov    %edi,%ecx
  801d73:	d3 e6                	shl    %cl,%esi
  801d75:	89 c5                	mov    %eax,%ebp
  801d77:	88 d9                	mov    %bl,%cl
  801d79:	d3 ed                	shr    %cl,%ebp
  801d7b:	89 e9                	mov    %ebp,%ecx
  801d7d:	09 f1                	or     %esi,%ecx
  801d7f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d83:	89 f9                	mov    %edi,%ecx
  801d85:	d3 e0                	shl    %cl,%eax
  801d87:	89 c5                	mov    %eax,%ebp
  801d89:	89 d6                	mov    %edx,%esi
  801d8b:	88 d9                	mov    %bl,%cl
  801d8d:	d3 ee                	shr    %cl,%esi
  801d8f:	89 f9                	mov    %edi,%ecx
  801d91:	d3 e2                	shl    %cl,%edx
  801d93:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d97:	88 d9                	mov    %bl,%cl
  801d99:	d3 e8                	shr    %cl,%eax
  801d9b:	09 c2                	or     %eax,%edx
  801d9d:	89 d0                	mov    %edx,%eax
  801d9f:	89 f2                	mov    %esi,%edx
  801da1:	f7 74 24 0c          	divl   0xc(%esp)
  801da5:	89 d6                	mov    %edx,%esi
  801da7:	89 c3                	mov    %eax,%ebx
  801da9:	f7 e5                	mul    %ebp
  801dab:	39 d6                	cmp    %edx,%esi
  801dad:	72 19                	jb     801dc8 <__udivdi3+0xfc>
  801daf:	74 0b                	je     801dbc <__udivdi3+0xf0>
  801db1:	89 d8                	mov    %ebx,%eax
  801db3:	31 ff                	xor    %edi,%edi
  801db5:	e9 58 ff ff ff       	jmp    801d12 <__udivdi3+0x46>
  801dba:	66 90                	xchg   %ax,%ax
  801dbc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801dc0:	89 f9                	mov    %edi,%ecx
  801dc2:	d3 e2                	shl    %cl,%edx
  801dc4:	39 c2                	cmp    %eax,%edx
  801dc6:	73 e9                	jae    801db1 <__udivdi3+0xe5>
  801dc8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801dcb:	31 ff                	xor    %edi,%edi
  801dcd:	e9 40 ff ff ff       	jmp    801d12 <__udivdi3+0x46>
  801dd2:	66 90                	xchg   %ax,%ax
  801dd4:	31 c0                	xor    %eax,%eax
  801dd6:	e9 37 ff ff ff       	jmp    801d12 <__udivdi3+0x46>
  801ddb:	90                   	nop

00801ddc <__umoddi3>:
  801ddc:	55                   	push   %ebp
  801ddd:	57                   	push   %edi
  801dde:	56                   	push   %esi
  801ddf:	53                   	push   %ebx
  801de0:	83 ec 1c             	sub    $0x1c,%esp
  801de3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801de7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801deb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801def:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801df3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801df7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801dfb:	89 f3                	mov    %esi,%ebx
  801dfd:	89 fa                	mov    %edi,%edx
  801dff:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e03:	89 34 24             	mov    %esi,(%esp)
  801e06:	85 c0                	test   %eax,%eax
  801e08:	75 1a                	jne    801e24 <__umoddi3+0x48>
  801e0a:	39 f7                	cmp    %esi,%edi
  801e0c:	0f 86 a2 00 00 00    	jbe    801eb4 <__umoddi3+0xd8>
  801e12:	89 c8                	mov    %ecx,%eax
  801e14:	89 f2                	mov    %esi,%edx
  801e16:	f7 f7                	div    %edi
  801e18:	89 d0                	mov    %edx,%eax
  801e1a:	31 d2                	xor    %edx,%edx
  801e1c:	83 c4 1c             	add    $0x1c,%esp
  801e1f:	5b                   	pop    %ebx
  801e20:	5e                   	pop    %esi
  801e21:	5f                   	pop    %edi
  801e22:	5d                   	pop    %ebp
  801e23:	c3                   	ret    
  801e24:	39 f0                	cmp    %esi,%eax
  801e26:	0f 87 ac 00 00 00    	ja     801ed8 <__umoddi3+0xfc>
  801e2c:	0f bd e8             	bsr    %eax,%ebp
  801e2f:	83 f5 1f             	xor    $0x1f,%ebp
  801e32:	0f 84 ac 00 00 00    	je     801ee4 <__umoddi3+0x108>
  801e38:	bf 20 00 00 00       	mov    $0x20,%edi
  801e3d:	29 ef                	sub    %ebp,%edi
  801e3f:	89 fe                	mov    %edi,%esi
  801e41:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e45:	89 e9                	mov    %ebp,%ecx
  801e47:	d3 e0                	shl    %cl,%eax
  801e49:	89 d7                	mov    %edx,%edi
  801e4b:	89 f1                	mov    %esi,%ecx
  801e4d:	d3 ef                	shr    %cl,%edi
  801e4f:	09 c7                	or     %eax,%edi
  801e51:	89 e9                	mov    %ebp,%ecx
  801e53:	d3 e2                	shl    %cl,%edx
  801e55:	89 14 24             	mov    %edx,(%esp)
  801e58:	89 d8                	mov    %ebx,%eax
  801e5a:	d3 e0                	shl    %cl,%eax
  801e5c:	89 c2                	mov    %eax,%edx
  801e5e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e62:	d3 e0                	shl    %cl,%eax
  801e64:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e68:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e6c:	89 f1                	mov    %esi,%ecx
  801e6e:	d3 e8                	shr    %cl,%eax
  801e70:	09 d0                	or     %edx,%eax
  801e72:	d3 eb                	shr    %cl,%ebx
  801e74:	89 da                	mov    %ebx,%edx
  801e76:	f7 f7                	div    %edi
  801e78:	89 d3                	mov    %edx,%ebx
  801e7a:	f7 24 24             	mull   (%esp)
  801e7d:	89 c6                	mov    %eax,%esi
  801e7f:	89 d1                	mov    %edx,%ecx
  801e81:	39 d3                	cmp    %edx,%ebx
  801e83:	0f 82 87 00 00 00    	jb     801f10 <__umoddi3+0x134>
  801e89:	0f 84 91 00 00 00    	je     801f20 <__umoddi3+0x144>
  801e8f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e93:	29 f2                	sub    %esi,%edx
  801e95:	19 cb                	sbb    %ecx,%ebx
  801e97:	89 d8                	mov    %ebx,%eax
  801e99:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e9d:	d3 e0                	shl    %cl,%eax
  801e9f:	89 e9                	mov    %ebp,%ecx
  801ea1:	d3 ea                	shr    %cl,%edx
  801ea3:	09 d0                	or     %edx,%eax
  801ea5:	89 e9                	mov    %ebp,%ecx
  801ea7:	d3 eb                	shr    %cl,%ebx
  801ea9:	89 da                	mov    %ebx,%edx
  801eab:	83 c4 1c             	add    $0x1c,%esp
  801eae:	5b                   	pop    %ebx
  801eaf:	5e                   	pop    %esi
  801eb0:	5f                   	pop    %edi
  801eb1:	5d                   	pop    %ebp
  801eb2:	c3                   	ret    
  801eb3:	90                   	nop
  801eb4:	89 fd                	mov    %edi,%ebp
  801eb6:	85 ff                	test   %edi,%edi
  801eb8:	75 0b                	jne    801ec5 <__umoddi3+0xe9>
  801eba:	b8 01 00 00 00       	mov    $0x1,%eax
  801ebf:	31 d2                	xor    %edx,%edx
  801ec1:	f7 f7                	div    %edi
  801ec3:	89 c5                	mov    %eax,%ebp
  801ec5:	89 f0                	mov    %esi,%eax
  801ec7:	31 d2                	xor    %edx,%edx
  801ec9:	f7 f5                	div    %ebp
  801ecb:	89 c8                	mov    %ecx,%eax
  801ecd:	f7 f5                	div    %ebp
  801ecf:	89 d0                	mov    %edx,%eax
  801ed1:	e9 44 ff ff ff       	jmp    801e1a <__umoddi3+0x3e>
  801ed6:	66 90                	xchg   %ax,%ax
  801ed8:	89 c8                	mov    %ecx,%eax
  801eda:	89 f2                	mov    %esi,%edx
  801edc:	83 c4 1c             	add    $0x1c,%esp
  801edf:	5b                   	pop    %ebx
  801ee0:	5e                   	pop    %esi
  801ee1:	5f                   	pop    %edi
  801ee2:	5d                   	pop    %ebp
  801ee3:	c3                   	ret    
  801ee4:	3b 04 24             	cmp    (%esp),%eax
  801ee7:	72 06                	jb     801eef <__umoddi3+0x113>
  801ee9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801eed:	77 0f                	ja     801efe <__umoddi3+0x122>
  801eef:	89 f2                	mov    %esi,%edx
  801ef1:	29 f9                	sub    %edi,%ecx
  801ef3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ef7:	89 14 24             	mov    %edx,(%esp)
  801efa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801efe:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f02:	8b 14 24             	mov    (%esp),%edx
  801f05:	83 c4 1c             	add    $0x1c,%esp
  801f08:	5b                   	pop    %ebx
  801f09:	5e                   	pop    %esi
  801f0a:	5f                   	pop    %edi
  801f0b:	5d                   	pop    %ebp
  801f0c:	c3                   	ret    
  801f0d:	8d 76 00             	lea    0x0(%esi),%esi
  801f10:	2b 04 24             	sub    (%esp),%eax
  801f13:	19 fa                	sbb    %edi,%edx
  801f15:	89 d1                	mov    %edx,%ecx
  801f17:	89 c6                	mov    %eax,%esi
  801f19:	e9 71 ff ff ff       	jmp    801e8f <__umoddi3+0xb3>
  801f1e:	66 90                	xchg   %ax,%ax
  801f20:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f24:	72 ea                	jb     801f10 <__umoddi3+0x134>
  801f26:	89 d9                	mov    %ebx,%ecx
  801f28:	e9 62 ff ff ff       	jmp    801e8f <__umoddi3+0xb3>
