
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
  800051:	68 60 1f 80 00       	push   $0x801f60
  800056:	6a 0e                	push   $0xe
  800058:	e8 a1 07 00 00       	call   8007fe <cprintf_colored>
  80005d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 90 1f 80 00       	push   $0x801f90
  800068:	6a 0e                	push   $0xe
  80006a:	e8 8f 07 00 00       	call   8007fe <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"==============================================\n");
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 60 1f 80 00       	push   $0x801f60
  80007a:	6a 0e                	push   $0xe
  80007c:	e8 7d 07 00 00       	call   8007fe <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp

	int envID = sys_getenvid();
  800084:	e8 fb 18 00 00       	call   801984 <sys_getenvid>
  800089:	89 45 dc             	mov    %eax,-0x24(%ebp)
	char slavesCnt[10];
#if __AUTOGRADE__
	int numOfSlaves = 7 ;
  80008c:	c7 45 c8 07 00 00 00 	movl   $0x7,-0x38(%ebp)
	cprintf("Enter the number of Slave Programs: %d\n", numOfSlaves);
  800093:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	50                   	push   %eax
  80009a:	68 ec 1f 80 00       	push   $0x801fec
  80009f:	e8 2d 07 00 00       	call   8007d1 <cprintf>
  8000a4:	83 c4 10             	add    $0x10,%esp
#else
	readline("Enter the number of Slave Programs: ", slavesCnt);
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif
	//Save number of slaved to be checked later
	char cmd1[64] = "__NumOfSlaves@Set";
  8000a7:	8d 45 88             	lea    -0x78(%ebp),%eax
  8000aa:	bb 88 21 80 00       	mov    $0x802188,%ebx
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
  8000d5:	e8 c3 1a 00 00       	call   801b9d <sys_utilities>
  8000da:	83 c4 10             	add    $0x10,%esp

	rsttst();
  8000dd:	e8 63 19 00 00       	call   801a45 <rsttst>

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
  80010f:	68 14 20 80 00       	push   $0x802014
  800114:	e8 16 18 00 00       	call   80192f <sys_create_env>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  80011f:	83 7d d8 ee          	cmpl   $0xffffffee,-0x28(%ebp)
  800123:	75 1d                	jne    800142 <_main+0x10a>
		{
			cprintf_colored(TEXT_TESTERR_CLR,"\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  800125:	83 ec 04             	sub    $0x4,%esp
  800128:	ff 75 e4             	pushl  -0x1c(%ebp)
  80012b:	68 28 20 80 00       	push   $0x802028
  800130:	6a 0c                	push   $0xc
  800132:	e8 c7 06 00 00       	call   8007fe <cprintf_colored>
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
  800148:	e8 00 18 00 00       	call   80194d <sys_run_env>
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
  800168:	bb c8 21 80 00       	mov    $0x8021c8,%ebx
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
  800199:	e8 ff 19 00 00       	call   801b9d <sys_utilities>
  80019e:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  8001a1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (numOfBlockedProcesses != numOfSlaves-1)
  8001a8:	eb 77                	jmp    800221 <_main+0x1e9>
	{
		env_sleep(5000);
  8001aa:	83 ec 0c             	sub    $0xc,%esp
  8001ad:	68 88 13 00 00       	push   $0x1388
  8001b2:	e8 72 1a 00 00       	call   801c29 <env_sleep>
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
  8001ce:	68 80 20 80 00       	push   $0x802080
  8001d3:	6a 37                	push   $0x37
  8001d5:	68 da 20 80 00       	push   $0x8020da
  8001da:	e8 24 03 00 00       	call   800503 <_panic>
		}
		char cmd3[64] = "__GetLockQueueSize__";
  8001df:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001e5:	bb c8 21 80 00       	mov    $0x8021c8,%ebx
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
  800216:	e8 82 19 00 00       	call   801b9d <sys_utilities>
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
  800232:	e8 6e 18 00 00       	call   801aa5 <inctst>

	//Wait until all slave finished
	cnt = 0;
  800237:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (gettst() != numOfSlaves +1/*since master already increment it by 1*/)
  80023e:	eb 3a                	jmp    80027a <_main+0x242>
	{
		env_sleep(15000);
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 98 3a 00 00       	push   $0x3a98
  800248:	e8 dc 19 00 00       	call   801c29 <env_sleep>
  80024d:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  800250:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800253:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  800256:	75 1f                	jne    800277 <_main+0x23f>
		{
			panic("%~test sleeplock failed! not all processes finished. Expected %d, Actual %d", numOfSlaves +1, gettst());
  800258:	e8 62 18 00 00       	call   801abf <gettst>
  80025d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  800260:	42                   	inc    %edx
  800261:	83 ec 0c             	sub    $0xc,%esp
  800264:	50                   	push   %eax
  800265:	52                   	push   %edx
  800266:	68 f8 20 80 00       	push   $0x8020f8
  80026b:	6a 49                	push   $0x49
  80026d:	68 da 20 80 00       	push   $0x8020da
  800272:	e8 8c 02 00 00       	call   800503 <_panic>
		}
		cnt++ ;
  800277:	ff 45 e0             	incl   -0x20(%ebp)
	//signal the slave inside the critical section to leave it
	inctst();

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves +1/*since master already increment it by 1*/)
  80027a:	e8 40 18 00 00       	call   801abf <gettst>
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
  80028a:	68 44 21 80 00       	push   $0x802144
  80028f:	6a 0a                	push   $0xa
  800291:	e8 68 05 00 00       	call   8007fe <cprintf_colored>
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
  8002ae:	e8 ea 16 00 00       	call   80199d <sys_getenvindex>
  8002b3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002b9:	89 d0                	mov    %edx,%eax
  8002bb:	c1 e0 03             	shl    $0x3,%eax
  8002be:	01 d0                	add    %edx,%eax
  8002c0:	c1 e0 07             	shl    $0x7,%eax
  8002c3:	01 d0                	add    %edx,%eax
  8002c5:	c1 e0 02             	shl    $0x2,%eax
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
  800313:	0f 84 b8 01 00 00    	je     8004d1 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800319:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80031f:	bb 44 23 80 00       	mov    $0x802344,%ebx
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
  800357:	e8 41 18 00 00       	call   801b9d <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 c1 13 00 00       	call   801725 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 20 22 80 00       	push   $0x802220
  80036c:	e8 60 04 00 00       	call   8007d1 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 3b 18 00 00       	call   801bbb <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb a8 23 80 00       	mov    $0x8023a8,%ebx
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
  8003b6:	e8 e2 17 00 00       	call   801b9d <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 48 22 80 00       	push   $0x802248
  8003c9:	e8 03 04 00 00       	call   8007d1 <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d8:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003de:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e3:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 6c 22 80 00       	push   $0x80226c
  8003f3:	e8 d9 03 00 00       	call   8007d1 <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 30 80 00       	mov    0x803020,%eax
  800400:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800406:	a1 20 30 80 00       	mov    0x803020,%eax
  80040b:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800411:	a1 20 30 80 00       	mov    0x803020,%eax
  800416:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 94 22 80 00       	push   $0x802294
  800424:	e8 a8 03 00 00       	call   8007d1 <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 30 80 00       	mov    0x803020,%eax
  800431:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 ec 22 80 00       	push   $0x8022ec
  800440:	e8 8c 03 00 00       	call   8007d1 <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 00 23 80 00       	push   $0x802300
  800450:	e8 7c 03 00 00       	call   8007d1 <cprintf>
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
  80047a:	68 17 23 80 00       	push   $0x802317
  80047f:	e8 4d 03 00 00       	call   8007d1 <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800487:	ff 45 e4             	incl   -0x1c(%ebp)
  80048a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80048e:	7e d1                	jle    800461 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 26 23 80 00       	push   $0x802326
  800498:	e8 34 03 00 00       	call   8007d1 <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a5:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 2a 23 80 00       	push   $0x80232a
  8004b4:	e8 18 03 00 00       	call   8007d1 <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004bc:	83 ec 0c             	sub    $0xc,%esp
  8004bf:	68 20 22 80 00       	push   $0x802220
  8004c4:	e8 08 03 00 00       	call   8007d1 <cprintf>
  8004c9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004cc:	e8 6e 12 00 00       	call   80173f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004d1:	e8 1f 00 00 00       	call   8004f5 <exit>
}
  8004d6:	90                   	nop
  8004d7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004da:	5b                   	pop    %ebx
  8004db:	5e                   	pop    %esi
  8004dc:	5f                   	pop    %edi
  8004dd:	5d                   	pop    %ebp
  8004de:	c3                   	ret    

008004df <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004df:	55                   	push   %ebp
  8004e0:	89 e5                	mov    %esp,%ebp
  8004e2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004e5:	83 ec 0c             	sub    $0xc,%esp
  8004e8:	6a 00                	push   $0x0
  8004ea:	e8 7a 14 00 00       	call   801969 <sys_destroy_env>
  8004ef:	83 c4 10             	add    $0x10,%esp
}
  8004f2:	90                   	nop
  8004f3:	c9                   	leave  
  8004f4:	c3                   	ret    

008004f5 <exit>:

void
exit(void)
{
  8004f5:	55                   	push   %ebp
  8004f6:	89 e5                	mov    %esp,%ebp
  8004f8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004fb:	e8 cf 14 00 00       	call   8019cf <sys_exit_env>
}
  800500:	90                   	nop
  800501:	c9                   	leave  
  800502:	c3                   	ret    

00800503 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800503:	55                   	push   %ebp
  800504:	89 e5                	mov    %esp,%ebp
  800506:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800509:	8d 45 10             	lea    0x10(%ebp),%eax
  80050c:	83 c0 04             	add    $0x4,%eax
  80050f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800512:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800517:	85 c0                	test   %eax,%eax
  800519:	74 16                	je     800531 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80051b:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800520:	83 ec 08             	sub    $0x8,%esp
  800523:	50                   	push   %eax
  800524:	68 0c 24 80 00       	push   $0x80240c
  800529:	e8 a3 02 00 00       	call   8007d1 <cprintf>
  80052e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800531:	a1 04 30 80 00       	mov    0x803004,%eax
  800536:	83 ec 0c             	sub    $0xc,%esp
  800539:	ff 75 0c             	pushl  0xc(%ebp)
  80053c:	ff 75 08             	pushl  0x8(%ebp)
  80053f:	50                   	push   %eax
  800540:	68 14 24 80 00       	push   $0x802414
  800545:	6a 74                	push   $0x74
  800547:	e8 b2 02 00 00       	call   8007fe <cprintf_colored>
  80054c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80054f:	8b 45 10             	mov    0x10(%ebp),%eax
  800552:	83 ec 08             	sub    $0x8,%esp
  800555:	ff 75 f4             	pushl  -0xc(%ebp)
  800558:	50                   	push   %eax
  800559:	e8 04 02 00 00       	call   800762 <vcprintf>
  80055e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800561:	83 ec 08             	sub    $0x8,%esp
  800564:	6a 00                	push   $0x0
  800566:	68 3c 24 80 00       	push   $0x80243c
  80056b:	e8 f2 01 00 00       	call   800762 <vcprintf>
  800570:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800573:	e8 7d ff ff ff       	call   8004f5 <exit>

	// should not return here
	while (1) ;
  800578:	eb fe                	jmp    800578 <_panic+0x75>

0080057a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80057a:	55                   	push   %ebp
  80057b:	89 e5                	mov    %esp,%ebp
  80057d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800580:	a1 20 30 80 00       	mov    0x803020,%eax
  800585:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80058b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80058e:	39 c2                	cmp    %eax,%edx
  800590:	74 14                	je     8005a6 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800592:	83 ec 04             	sub    $0x4,%esp
  800595:	68 40 24 80 00       	push   $0x802440
  80059a:	6a 26                	push   $0x26
  80059c:	68 8c 24 80 00       	push   $0x80248c
  8005a1:	e8 5d ff ff ff       	call   800503 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005a6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005ad:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005b4:	e9 c5 00 00 00       	jmp    80067e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005bc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	01 d0                	add    %edx,%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	85 c0                	test   %eax,%eax
  8005cc:	75 08                	jne    8005d6 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005ce:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005d1:	e9 a5 00 00 00       	jmp    80067b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005d6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005dd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005e4:	eb 69                	jmp    80064f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8005eb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005f1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005f4:	89 d0                	mov    %edx,%eax
  8005f6:	01 c0                	add    %eax,%eax
  8005f8:	01 d0                	add    %edx,%eax
  8005fa:	c1 e0 03             	shl    $0x3,%eax
  8005fd:	01 c8                	add    %ecx,%eax
  8005ff:	8a 40 04             	mov    0x4(%eax),%al
  800602:	84 c0                	test   %al,%al
  800604:	75 46                	jne    80064c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800606:	a1 20 30 80 00       	mov    0x803020,%eax
  80060b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800611:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800614:	89 d0                	mov    %edx,%eax
  800616:	01 c0                	add    %eax,%eax
  800618:	01 d0                	add    %edx,%eax
  80061a:	c1 e0 03             	shl    $0x3,%eax
  80061d:	01 c8                	add    %ecx,%eax
  80061f:	8b 00                	mov    (%eax),%eax
  800621:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800624:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800627:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80062c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80062e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800631:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800638:	8b 45 08             	mov    0x8(%ebp),%eax
  80063b:	01 c8                	add    %ecx,%eax
  80063d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80063f:	39 c2                	cmp    %eax,%edx
  800641:	75 09                	jne    80064c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800643:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80064a:	eb 15                	jmp    800661 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80064c:	ff 45 e8             	incl   -0x18(%ebp)
  80064f:	a1 20 30 80 00       	mov    0x803020,%eax
  800654:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80065a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80065d:	39 c2                	cmp    %eax,%edx
  80065f:	77 85                	ja     8005e6 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800661:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800665:	75 14                	jne    80067b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800667:	83 ec 04             	sub    $0x4,%esp
  80066a:	68 98 24 80 00       	push   $0x802498
  80066f:	6a 3a                	push   $0x3a
  800671:	68 8c 24 80 00       	push   $0x80248c
  800676:	e8 88 fe ff ff       	call   800503 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80067b:	ff 45 f0             	incl   -0x10(%ebp)
  80067e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800681:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800684:	0f 8c 2f ff ff ff    	jl     8005b9 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80068a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800691:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800698:	eb 26                	jmp    8006c0 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80069a:	a1 20 30 80 00       	mov    0x803020,%eax
  80069f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006a5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006a8:	89 d0                	mov    %edx,%eax
  8006aa:	01 c0                	add    %eax,%eax
  8006ac:	01 d0                	add    %edx,%eax
  8006ae:	c1 e0 03             	shl    $0x3,%eax
  8006b1:	01 c8                	add    %ecx,%eax
  8006b3:	8a 40 04             	mov    0x4(%eax),%al
  8006b6:	3c 01                	cmp    $0x1,%al
  8006b8:	75 03                	jne    8006bd <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006ba:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006bd:	ff 45 e0             	incl   -0x20(%ebp)
  8006c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8006c5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ce:	39 c2                	cmp    %eax,%edx
  8006d0:	77 c8                	ja     80069a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006d5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006d8:	74 14                	je     8006ee <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006da:	83 ec 04             	sub    $0x4,%esp
  8006dd:	68 ec 24 80 00       	push   $0x8024ec
  8006e2:	6a 44                	push   $0x44
  8006e4:	68 8c 24 80 00       	push   $0x80248c
  8006e9:	e8 15 fe ff ff       	call   800503 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006ee:	90                   	nop
  8006ef:	c9                   	leave  
  8006f0:	c3                   	ret    

008006f1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006f1:	55                   	push   %ebp
  8006f2:	89 e5                	mov    %esp,%ebp
  8006f4:	53                   	push   %ebx
  8006f5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006fb:	8b 00                	mov    (%eax),%eax
  8006fd:	8d 48 01             	lea    0x1(%eax),%ecx
  800700:	8b 55 0c             	mov    0xc(%ebp),%edx
  800703:	89 0a                	mov    %ecx,(%edx)
  800705:	8b 55 08             	mov    0x8(%ebp),%edx
  800708:	88 d1                	mov    %dl,%cl
  80070a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80070d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800711:	8b 45 0c             	mov    0xc(%ebp),%eax
  800714:	8b 00                	mov    (%eax),%eax
  800716:	3d ff 00 00 00       	cmp    $0xff,%eax
  80071b:	75 30                	jne    80074d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80071d:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  800723:	a0 40 30 80 00       	mov    0x803040,%al
  800728:	0f b6 c0             	movzbl %al,%eax
  80072b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80072e:	8b 09                	mov    (%ecx),%ecx
  800730:	89 cb                	mov    %ecx,%ebx
  800732:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800735:	83 c1 08             	add    $0x8,%ecx
  800738:	52                   	push   %edx
  800739:	50                   	push   %eax
  80073a:	53                   	push   %ebx
  80073b:	51                   	push   %ecx
  80073c:	e8 a0 0f 00 00       	call   8016e1 <sys_cputs>
  800741:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800744:	8b 45 0c             	mov    0xc(%ebp),%eax
  800747:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80074d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800750:	8b 40 04             	mov    0x4(%eax),%eax
  800753:	8d 50 01             	lea    0x1(%eax),%edx
  800756:	8b 45 0c             	mov    0xc(%ebp),%eax
  800759:	89 50 04             	mov    %edx,0x4(%eax)
}
  80075c:	90                   	nop
  80075d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800760:	c9                   	leave  
  800761:	c3                   	ret    

00800762 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800762:	55                   	push   %ebp
  800763:	89 e5                	mov    %esp,%ebp
  800765:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80076b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800772:	00 00 00 
	b.cnt = 0;
  800775:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80077c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80077f:	ff 75 0c             	pushl  0xc(%ebp)
  800782:	ff 75 08             	pushl  0x8(%ebp)
  800785:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80078b:	50                   	push   %eax
  80078c:	68 f1 06 80 00       	push   $0x8006f1
  800791:	e8 5a 02 00 00       	call   8009f0 <vprintfmt>
  800796:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800799:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  80079f:	a0 40 30 80 00       	mov    0x803040,%al
  8007a4:	0f b6 c0             	movzbl %al,%eax
  8007a7:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007ad:	52                   	push   %edx
  8007ae:	50                   	push   %eax
  8007af:	51                   	push   %ecx
  8007b0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007b6:	83 c0 08             	add    $0x8,%eax
  8007b9:	50                   	push   %eax
  8007ba:	e8 22 0f 00 00       	call   8016e1 <sys_cputs>
  8007bf:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007c2:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007c9:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007cf:	c9                   	leave  
  8007d0:	c3                   	ret    

008007d1 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007d1:	55                   	push   %ebp
  8007d2:	89 e5                	mov    %esp,%ebp
  8007d4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007d7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007de:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e7:	83 ec 08             	sub    $0x8,%esp
  8007ea:	ff 75 f4             	pushl  -0xc(%ebp)
  8007ed:	50                   	push   %eax
  8007ee:	e8 6f ff ff ff       	call   800762 <vcprintf>
  8007f3:	83 c4 10             	add    $0x10,%esp
  8007f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007fc:	c9                   	leave  
  8007fd:	c3                   	ret    

008007fe <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007fe:	55                   	push   %ebp
  8007ff:	89 e5                	mov    %esp,%ebp
  800801:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800804:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80080b:	8b 45 08             	mov    0x8(%ebp),%eax
  80080e:	c1 e0 08             	shl    $0x8,%eax
  800811:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  800816:	8d 45 0c             	lea    0xc(%ebp),%eax
  800819:	83 c0 04             	add    $0x4,%eax
  80081c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80081f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800822:	83 ec 08             	sub    $0x8,%esp
  800825:	ff 75 f4             	pushl  -0xc(%ebp)
  800828:	50                   	push   %eax
  800829:	e8 34 ff ff ff       	call   800762 <vcprintf>
  80082e:	83 c4 10             	add    $0x10,%esp
  800831:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800834:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  80083b:	07 00 00 

	return cnt;
  80083e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800841:	c9                   	leave  
  800842:	c3                   	ret    

00800843 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800843:	55                   	push   %ebp
  800844:	89 e5                	mov    %esp,%ebp
  800846:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800849:	e8 d7 0e 00 00       	call   801725 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80084e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800851:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800854:	8b 45 08             	mov    0x8(%ebp),%eax
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 f4             	pushl  -0xc(%ebp)
  80085d:	50                   	push   %eax
  80085e:	e8 ff fe ff ff       	call   800762 <vcprintf>
  800863:	83 c4 10             	add    $0x10,%esp
  800866:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800869:	e8 d1 0e 00 00       	call   80173f <sys_unlock_cons>
	return cnt;
  80086e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800871:	c9                   	leave  
  800872:	c3                   	ret    

00800873 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800873:	55                   	push   %ebp
  800874:	89 e5                	mov    %esp,%ebp
  800876:	53                   	push   %ebx
  800877:	83 ec 14             	sub    $0x14,%esp
  80087a:	8b 45 10             	mov    0x10(%ebp),%eax
  80087d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800880:	8b 45 14             	mov    0x14(%ebp),%eax
  800883:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800886:	8b 45 18             	mov    0x18(%ebp),%eax
  800889:	ba 00 00 00 00       	mov    $0x0,%edx
  80088e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800891:	77 55                	ja     8008e8 <printnum+0x75>
  800893:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800896:	72 05                	jb     80089d <printnum+0x2a>
  800898:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80089b:	77 4b                	ja     8008e8 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80089d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008a0:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008a3:	8b 45 18             	mov    0x18(%ebp),%eax
  8008a6:	ba 00 00 00 00       	mov    $0x0,%edx
  8008ab:	52                   	push   %edx
  8008ac:	50                   	push   %eax
  8008ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8008b3:	e8 30 14 00 00       	call   801ce8 <__udivdi3>
  8008b8:	83 c4 10             	add    $0x10,%esp
  8008bb:	83 ec 04             	sub    $0x4,%esp
  8008be:	ff 75 20             	pushl  0x20(%ebp)
  8008c1:	53                   	push   %ebx
  8008c2:	ff 75 18             	pushl  0x18(%ebp)
  8008c5:	52                   	push   %edx
  8008c6:	50                   	push   %eax
  8008c7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ca:	ff 75 08             	pushl  0x8(%ebp)
  8008cd:	e8 a1 ff ff ff       	call   800873 <printnum>
  8008d2:	83 c4 20             	add    $0x20,%esp
  8008d5:	eb 1a                	jmp    8008f1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008d7:	83 ec 08             	sub    $0x8,%esp
  8008da:	ff 75 0c             	pushl  0xc(%ebp)
  8008dd:	ff 75 20             	pushl  0x20(%ebp)
  8008e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e3:	ff d0                	call   *%eax
  8008e5:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008e8:	ff 4d 1c             	decl   0x1c(%ebp)
  8008eb:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008ef:	7f e6                	jg     8008d7 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008f1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008f4:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008ff:	53                   	push   %ebx
  800900:	51                   	push   %ecx
  800901:	52                   	push   %edx
  800902:	50                   	push   %eax
  800903:	e8 f0 14 00 00       	call   801df8 <__umoddi3>
  800908:	83 c4 10             	add    $0x10,%esp
  80090b:	05 54 27 80 00       	add    $0x802754,%eax
  800910:	8a 00                	mov    (%eax),%al
  800912:	0f be c0             	movsbl %al,%eax
  800915:	83 ec 08             	sub    $0x8,%esp
  800918:	ff 75 0c             	pushl  0xc(%ebp)
  80091b:	50                   	push   %eax
  80091c:	8b 45 08             	mov    0x8(%ebp),%eax
  80091f:	ff d0                	call   *%eax
  800921:	83 c4 10             	add    $0x10,%esp
}
  800924:	90                   	nop
  800925:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800928:	c9                   	leave  
  800929:	c3                   	ret    

0080092a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80092a:	55                   	push   %ebp
  80092b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80092d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800931:	7e 1c                	jle    80094f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	8b 00                	mov    (%eax),%eax
  800938:	8d 50 08             	lea    0x8(%eax),%edx
  80093b:	8b 45 08             	mov    0x8(%ebp),%eax
  80093e:	89 10                	mov    %edx,(%eax)
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	8b 00                	mov    (%eax),%eax
  800945:	83 e8 08             	sub    $0x8,%eax
  800948:	8b 50 04             	mov    0x4(%eax),%edx
  80094b:	8b 00                	mov    (%eax),%eax
  80094d:	eb 40                	jmp    80098f <getuint+0x65>
	else if (lflag)
  80094f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800953:	74 1e                	je     800973 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800955:	8b 45 08             	mov    0x8(%ebp),%eax
  800958:	8b 00                	mov    (%eax),%eax
  80095a:	8d 50 04             	lea    0x4(%eax),%edx
  80095d:	8b 45 08             	mov    0x8(%ebp),%eax
  800960:	89 10                	mov    %edx,(%eax)
  800962:	8b 45 08             	mov    0x8(%ebp),%eax
  800965:	8b 00                	mov    (%eax),%eax
  800967:	83 e8 04             	sub    $0x4,%eax
  80096a:	8b 00                	mov    (%eax),%eax
  80096c:	ba 00 00 00 00       	mov    $0x0,%edx
  800971:	eb 1c                	jmp    80098f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800973:	8b 45 08             	mov    0x8(%ebp),%eax
  800976:	8b 00                	mov    (%eax),%eax
  800978:	8d 50 04             	lea    0x4(%eax),%edx
  80097b:	8b 45 08             	mov    0x8(%ebp),%eax
  80097e:	89 10                	mov    %edx,(%eax)
  800980:	8b 45 08             	mov    0x8(%ebp),%eax
  800983:	8b 00                	mov    (%eax),%eax
  800985:	83 e8 04             	sub    $0x4,%eax
  800988:	8b 00                	mov    (%eax),%eax
  80098a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80098f:	5d                   	pop    %ebp
  800990:	c3                   	ret    

00800991 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800991:	55                   	push   %ebp
  800992:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800994:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800998:	7e 1c                	jle    8009b6 <getint+0x25>
		return va_arg(*ap, long long);
  80099a:	8b 45 08             	mov    0x8(%ebp),%eax
  80099d:	8b 00                	mov    (%eax),%eax
  80099f:	8d 50 08             	lea    0x8(%eax),%edx
  8009a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a5:	89 10                	mov    %edx,(%eax)
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	83 e8 08             	sub    $0x8,%eax
  8009af:	8b 50 04             	mov    0x4(%eax),%edx
  8009b2:	8b 00                	mov    (%eax),%eax
  8009b4:	eb 38                	jmp    8009ee <getint+0x5d>
	else if (lflag)
  8009b6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009ba:	74 1a                	je     8009d6 <getint+0x45>
		return va_arg(*ap, long);
  8009bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bf:	8b 00                	mov    (%eax),%eax
  8009c1:	8d 50 04             	lea    0x4(%eax),%edx
  8009c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c7:	89 10                	mov    %edx,(%eax)
  8009c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cc:	8b 00                	mov    (%eax),%eax
  8009ce:	83 e8 04             	sub    $0x4,%eax
  8009d1:	8b 00                	mov    (%eax),%eax
  8009d3:	99                   	cltd   
  8009d4:	eb 18                	jmp    8009ee <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d9:	8b 00                	mov    (%eax),%eax
  8009db:	8d 50 04             	lea    0x4(%eax),%edx
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	89 10                	mov    %edx,(%eax)
  8009e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e6:	8b 00                	mov    (%eax),%eax
  8009e8:	83 e8 04             	sub    $0x4,%eax
  8009eb:	8b 00                	mov    (%eax),%eax
  8009ed:	99                   	cltd   
}
  8009ee:	5d                   	pop    %ebp
  8009ef:	c3                   	ret    

008009f0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009f0:	55                   	push   %ebp
  8009f1:	89 e5                	mov    %esp,%ebp
  8009f3:	56                   	push   %esi
  8009f4:	53                   	push   %ebx
  8009f5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009f8:	eb 17                	jmp    800a11 <vprintfmt+0x21>
			if (ch == '\0')
  8009fa:	85 db                	test   %ebx,%ebx
  8009fc:	0f 84 c1 03 00 00    	je     800dc3 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a02:	83 ec 08             	sub    $0x8,%esp
  800a05:	ff 75 0c             	pushl  0xc(%ebp)
  800a08:	53                   	push   %ebx
  800a09:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0c:	ff d0                	call   *%eax
  800a0e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a11:	8b 45 10             	mov    0x10(%ebp),%eax
  800a14:	8d 50 01             	lea    0x1(%eax),%edx
  800a17:	89 55 10             	mov    %edx,0x10(%ebp)
  800a1a:	8a 00                	mov    (%eax),%al
  800a1c:	0f b6 d8             	movzbl %al,%ebx
  800a1f:	83 fb 25             	cmp    $0x25,%ebx
  800a22:	75 d6                	jne    8009fa <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a24:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a28:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a2f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a36:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a3d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a44:	8b 45 10             	mov    0x10(%ebp),%eax
  800a47:	8d 50 01             	lea    0x1(%eax),%edx
  800a4a:	89 55 10             	mov    %edx,0x10(%ebp)
  800a4d:	8a 00                	mov    (%eax),%al
  800a4f:	0f b6 d8             	movzbl %al,%ebx
  800a52:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a55:	83 f8 5b             	cmp    $0x5b,%eax
  800a58:	0f 87 3d 03 00 00    	ja     800d9b <vprintfmt+0x3ab>
  800a5e:	8b 04 85 78 27 80 00 	mov    0x802778(,%eax,4),%eax
  800a65:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a67:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a6b:	eb d7                	jmp    800a44 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a6d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a71:	eb d1                	jmp    800a44 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a73:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a7a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a7d:	89 d0                	mov    %edx,%eax
  800a7f:	c1 e0 02             	shl    $0x2,%eax
  800a82:	01 d0                	add    %edx,%eax
  800a84:	01 c0                	add    %eax,%eax
  800a86:	01 d8                	add    %ebx,%eax
  800a88:	83 e8 30             	sub    $0x30,%eax
  800a8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a8e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a91:	8a 00                	mov    (%eax),%al
  800a93:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a96:	83 fb 2f             	cmp    $0x2f,%ebx
  800a99:	7e 3e                	jle    800ad9 <vprintfmt+0xe9>
  800a9b:	83 fb 39             	cmp    $0x39,%ebx
  800a9e:	7f 39                	jg     800ad9 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800aa0:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800aa3:	eb d5                	jmp    800a7a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800aa5:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa8:	83 c0 04             	add    $0x4,%eax
  800aab:	89 45 14             	mov    %eax,0x14(%ebp)
  800aae:	8b 45 14             	mov    0x14(%ebp),%eax
  800ab1:	83 e8 04             	sub    $0x4,%eax
  800ab4:	8b 00                	mov    (%eax),%eax
  800ab6:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ab9:	eb 1f                	jmp    800ada <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800abb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800abf:	79 83                	jns    800a44 <vprintfmt+0x54>
				width = 0;
  800ac1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ac8:	e9 77 ff ff ff       	jmp    800a44 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800acd:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ad4:	e9 6b ff ff ff       	jmp    800a44 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800ad9:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ada:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ade:	0f 89 60 ff ff ff    	jns    800a44 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ae4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ae7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800aea:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800af1:	e9 4e ff ff ff       	jmp    800a44 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800af6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800af9:	e9 46 ff ff ff       	jmp    800a44 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800afe:	8b 45 14             	mov    0x14(%ebp),%eax
  800b01:	83 c0 04             	add    $0x4,%eax
  800b04:	89 45 14             	mov    %eax,0x14(%ebp)
  800b07:	8b 45 14             	mov    0x14(%ebp),%eax
  800b0a:	83 e8 04             	sub    $0x4,%eax
  800b0d:	8b 00                	mov    (%eax),%eax
  800b0f:	83 ec 08             	sub    $0x8,%esp
  800b12:	ff 75 0c             	pushl  0xc(%ebp)
  800b15:	50                   	push   %eax
  800b16:	8b 45 08             	mov    0x8(%ebp),%eax
  800b19:	ff d0                	call   *%eax
  800b1b:	83 c4 10             	add    $0x10,%esp
			break;
  800b1e:	e9 9b 02 00 00       	jmp    800dbe <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b23:	8b 45 14             	mov    0x14(%ebp),%eax
  800b26:	83 c0 04             	add    $0x4,%eax
  800b29:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2f:	83 e8 04             	sub    $0x4,%eax
  800b32:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b34:	85 db                	test   %ebx,%ebx
  800b36:	79 02                	jns    800b3a <vprintfmt+0x14a>
				err = -err;
  800b38:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b3a:	83 fb 64             	cmp    $0x64,%ebx
  800b3d:	7f 0b                	jg     800b4a <vprintfmt+0x15a>
  800b3f:	8b 34 9d c0 25 80 00 	mov    0x8025c0(,%ebx,4),%esi
  800b46:	85 f6                	test   %esi,%esi
  800b48:	75 19                	jne    800b63 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b4a:	53                   	push   %ebx
  800b4b:	68 65 27 80 00       	push   $0x802765
  800b50:	ff 75 0c             	pushl  0xc(%ebp)
  800b53:	ff 75 08             	pushl  0x8(%ebp)
  800b56:	e8 70 02 00 00       	call   800dcb <printfmt>
  800b5b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b5e:	e9 5b 02 00 00       	jmp    800dbe <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b63:	56                   	push   %esi
  800b64:	68 6e 27 80 00       	push   $0x80276e
  800b69:	ff 75 0c             	pushl  0xc(%ebp)
  800b6c:	ff 75 08             	pushl  0x8(%ebp)
  800b6f:	e8 57 02 00 00       	call   800dcb <printfmt>
  800b74:	83 c4 10             	add    $0x10,%esp
			break;
  800b77:	e9 42 02 00 00       	jmp    800dbe <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b7c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b7f:	83 c0 04             	add    $0x4,%eax
  800b82:	89 45 14             	mov    %eax,0x14(%ebp)
  800b85:	8b 45 14             	mov    0x14(%ebp),%eax
  800b88:	83 e8 04             	sub    $0x4,%eax
  800b8b:	8b 30                	mov    (%eax),%esi
  800b8d:	85 f6                	test   %esi,%esi
  800b8f:	75 05                	jne    800b96 <vprintfmt+0x1a6>
				p = "(null)";
  800b91:	be 71 27 80 00       	mov    $0x802771,%esi
			if (width > 0 && padc != '-')
  800b96:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b9a:	7e 6d                	jle    800c09 <vprintfmt+0x219>
  800b9c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ba0:	74 67                	je     800c09 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ba2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ba5:	83 ec 08             	sub    $0x8,%esp
  800ba8:	50                   	push   %eax
  800ba9:	56                   	push   %esi
  800baa:	e8 1e 03 00 00       	call   800ecd <strnlen>
  800baf:	83 c4 10             	add    $0x10,%esp
  800bb2:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bb5:	eb 16                	jmp    800bcd <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bb7:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bbb:	83 ec 08             	sub    $0x8,%esp
  800bbe:	ff 75 0c             	pushl  0xc(%ebp)
  800bc1:	50                   	push   %eax
  800bc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc5:	ff d0                	call   *%eax
  800bc7:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bca:	ff 4d e4             	decl   -0x1c(%ebp)
  800bcd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bd1:	7f e4                	jg     800bb7 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bd3:	eb 34                	jmp    800c09 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bd5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bd9:	74 1c                	je     800bf7 <vprintfmt+0x207>
  800bdb:	83 fb 1f             	cmp    $0x1f,%ebx
  800bde:	7e 05                	jle    800be5 <vprintfmt+0x1f5>
  800be0:	83 fb 7e             	cmp    $0x7e,%ebx
  800be3:	7e 12                	jle    800bf7 <vprintfmt+0x207>
					putch('?', putdat);
  800be5:	83 ec 08             	sub    $0x8,%esp
  800be8:	ff 75 0c             	pushl  0xc(%ebp)
  800beb:	6a 3f                	push   $0x3f
  800bed:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf0:	ff d0                	call   *%eax
  800bf2:	83 c4 10             	add    $0x10,%esp
  800bf5:	eb 0f                	jmp    800c06 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bf7:	83 ec 08             	sub    $0x8,%esp
  800bfa:	ff 75 0c             	pushl  0xc(%ebp)
  800bfd:	53                   	push   %ebx
  800bfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800c01:	ff d0                	call   *%eax
  800c03:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c06:	ff 4d e4             	decl   -0x1c(%ebp)
  800c09:	89 f0                	mov    %esi,%eax
  800c0b:	8d 70 01             	lea    0x1(%eax),%esi
  800c0e:	8a 00                	mov    (%eax),%al
  800c10:	0f be d8             	movsbl %al,%ebx
  800c13:	85 db                	test   %ebx,%ebx
  800c15:	74 24                	je     800c3b <vprintfmt+0x24b>
  800c17:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c1b:	78 b8                	js     800bd5 <vprintfmt+0x1e5>
  800c1d:	ff 4d e0             	decl   -0x20(%ebp)
  800c20:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c24:	79 af                	jns    800bd5 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c26:	eb 13                	jmp    800c3b <vprintfmt+0x24b>
				putch(' ', putdat);
  800c28:	83 ec 08             	sub    $0x8,%esp
  800c2b:	ff 75 0c             	pushl  0xc(%ebp)
  800c2e:	6a 20                	push   $0x20
  800c30:	8b 45 08             	mov    0x8(%ebp),%eax
  800c33:	ff d0                	call   *%eax
  800c35:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c38:	ff 4d e4             	decl   -0x1c(%ebp)
  800c3b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c3f:	7f e7                	jg     800c28 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c41:	e9 78 01 00 00       	jmp    800dbe <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c46:	83 ec 08             	sub    $0x8,%esp
  800c49:	ff 75 e8             	pushl  -0x18(%ebp)
  800c4c:	8d 45 14             	lea    0x14(%ebp),%eax
  800c4f:	50                   	push   %eax
  800c50:	e8 3c fd ff ff       	call   800991 <getint>
  800c55:	83 c4 10             	add    $0x10,%esp
  800c58:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c5b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c61:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c64:	85 d2                	test   %edx,%edx
  800c66:	79 23                	jns    800c8b <vprintfmt+0x29b>
				putch('-', putdat);
  800c68:	83 ec 08             	sub    $0x8,%esp
  800c6b:	ff 75 0c             	pushl  0xc(%ebp)
  800c6e:	6a 2d                	push   $0x2d
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
  800c73:	ff d0                	call   *%eax
  800c75:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7e:	f7 d8                	neg    %eax
  800c80:	83 d2 00             	adc    $0x0,%edx
  800c83:	f7 da                	neg    %edx
  800c85:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c88:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c8b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c92:	e9 bc 00 00 00       	jmp    800d53 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c97:	83 ec 08             	sub    $0x8,%esp
  800c9a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c9d:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca0:	50                   	push   %eax
  800ca1:	e8 84 fc ff ff       	call   80092a <getuint>
  800ca6:	83 c4 10             	add    $0x10,%esp
  800ca9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cac:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800caf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cb6:	e9 98 00 00 00       	jmp    800d53 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 0c             	pushl  0xc(%ebp)
  800cc1:	6a 58                	push   $0x58
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	ff d0                	call   *%eax
  800cc8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ccb:	83 ec 08             	sub    $0x8,%esp
  800cce:	ff 75 0c             	pushl  0xc(%ebp)
  800cd1:	6a 58                	push   $0x58
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	ff d0                	call   *%eax
  800cd8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cdb:	83 ec 08             	sub    $0x8,%esp
  800cde:	ff 75 0c             	pushl  0xc(%ebp)
  800ce1:	6a 58                	push   $0x58
  800ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce6:	ff d0                	call   *%eax
  800ce8:	83 c4 10             	add    $0x10,%esp
			break;
  800ceb:	e9 ce 00 00 00       	jmp    800dbe <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cf0:	83 ec 08             	sub    $0x8,%esp
  800cf3:	ff 75 0c             	pushl  0xc(%ebp)
  800cf6:	6a 30                	push   $0x30
  800cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfb:	ff d0                	call   *%eax
  800cfd:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d00:	83 ec 08             	sub    $0x8,%esp
  800d03:	ff 75 0c             	pushl  0xc(%ebp)
  800d06:	6a 78                	push   $0x78
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	ff d0                	call   *%eax
  800d0d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d10:	8b 45 14             	mov    0x14(%ebp),%eax
  800d13:	83 c0 04             	add    $0x4,%eax
  800d16:	89 45 14             	mov    %eax,0x14(%ebp)
  800d19:	8b 45 14             	mov    0x14(%ebp),%eax
  800d1c:	83 e8 04             	sub    $0x4,%eax
  800d1f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d21:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d24:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d2b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d32:	eb 1f                	jmp    800d53 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d34:	83 ec 08             	sub    $0x8,%esp
  800d37:	ff 75 e8             	pushl  -0x18(%ebp)
  800d3a:	8d 45 14             	lea    0x14(%ebp),%eax
  800d3d:	50                   	push   %eax
  800d3e:	e8 e7 fb ff ff       	call   80092a <getuint>
  800d43:	83 c4 10             	add    $0x10,%esp
  800d46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d49:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d4c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d53:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d57:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d5a:	83 ec 04             	sub    $0x4,%esp
  800d5d:	52                   	push   %edx
  800d5e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d61:	50                   	push   %eax
  800d62:	ff 75 f4             	pushl  -0xc(%ebp)
  800d65:	ff 75 f0             	pushl  -0x10(%ebp)
  800d68:	ff 75 0c             	pushl  0xc(%ebp)
  800d6b:	ff 75 08             	pushl  0x8(%ebp)
  800d6e:	e8 00 fb ff ff       	call   800873 <printnum>
  800d73:	83 c4 20             	add    $0x20,%esp
			break;
  800d76:	eb 46                	jmp    800dbe <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d78:	83 ec 08             	sub    $0x8,%esp
  800d7b:	ff 75 0c             	pushl  0xc(%ebp)
  800d7e:	53                   	push   %ebx
  800d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d82:	ff d0                	call   *%eax
  800d84:	83 c4 10             	add    $0x10,%esp
			break;
  800d87:	eb 35                	jmp    800dbe <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d89:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d90:	eb 2c                	jmp    800dbe <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d92:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d99:	eb 23                	jmp    800dbe <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d9b:	83 ec 08             	sub    $0x8,%esp
  800d9e:	ff 75 0c             	pushl  0xc(%ebp)
  800da1:	6a 25                	push   $0x25
  800da3:	8b 45 08             	mov    0x8(%ebp),%eax
  800da6:	ff d0                	call   *%eax
  800da8:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dab:	ff 4d 10             	decl   0x10(%ebp)
  800dae:	eb 03                	jmp    800db3 <vprintfmt+0x3c3>
  800db0:	ff 4d 10             	decl   0x10(%ebp)
  800db3:	8b 45 10             	mov    0x10(%ebp),%eax
  800db6:	48                   	dec    %eax
  800db7:	8a 00                	mov    (%eax),%al
  800db9:	3c 25                	cmp    $0x25,%al
  800dbb:	75 f3                	jne    800db0 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dbd:	90                   	nop
		}
	}
  800dbe:	e9 35 fc ff ff       	jmp    8009f8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dc3:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dc4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dc7:	5b                   	pop    %ebx
  800dc8:	5e                   	pop    %esi
  800dc9:	5d                   	pop    %ebp
  800dca:	c3                   	ret    

00800dcb <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800dcb:	55                   	push   %ebp
  800dcc:	89 e5                	mov    %esp,%ebp
  800dce:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dd1:	8d 45 10             	lea    0x10(%ebp),%eax
  800dd4:	83 c0 04             	add    $0x4,%eax
  800dd7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dda:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddd:	ff 75 f4             	pushl  -0xc(%ebp)
  800de0:	50                   	push   %eax
  800de1:	ff 75 0c             	pushl  0xc(%ebp)
  800de4:	ff 75 08             	pushl  0x8(%ebp)
  800de7:	e8 04 fc ff ff       	call   8009f0 <vprintfmt>
  800dec:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800def:	90                   	nop
  800df0:	c9                   	leave  
  800df1:	c3                   	ret    

00800df2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800df2:	55                   	push   %ebp
  800df3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800df5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df8:	8b 40 08             	mov    0x8(%eax),%eax
  800dfb:	8d 50 01             	lea    0x1(%eax),%edx
  800dfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e01:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	8b 10                	mov    (%eax),%edx
  800e09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0c:	8b 40 04             	mov    0x4(%eax),%eax
  800e0f:	39 c2                	cmp    %eax,%edx
  800e11:	73 12                	jae    800e25 <sprintputch+0x33>
		*b->buf++ = ch;
  800e13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e16:	8b 00                	mov    (%eax),%eax
  800e18:	8d 48 01             	lea    0x1(%eax),%ecx
  800e1b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1e:	89 0a                	mov    %ecx,(%edx)
  800e20:	8b 55 08             	mov    0x8(%ebp),%edx
  800e23:	88 10                	mov    %dl,(%eax)
}
  800e25:	90                   	nop
  800e26:	5d                   	pop    %ebp
  800e27:	c3                   	ret    

00800e28 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e28:	55                   	push   %ebp
  800e29:	89 e5                	mov    %esp,%ebp
  800e2b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e31:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3d:	01 d0                	add    %edx,%eax
  800e3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e42:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e49:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e4d:	74 06                	je     800e55 <vsnprintf+0x2d>
  800e4f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e53:	7f 07                	jg     800e5c <vsnprintf+0x34>
		return -E_INVAL;
  800e55:	b8 03 00 00 00       	mov    $0x3,%eax
  800e5a:	eb 20                	jmp    800e7c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e5c:	ff 75 14             	pushl  0x14(%ebp)
  800e5f:	ff 75 10             	pushl  0x10(%ebp)
  800e62:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e65:	50                   	push   %eax
  800e66:	68 f2 0d 80 00       	push   $0x800df2
  800e6b:	e8 80 fb ff ff       	call   8009f0 <vprintfmt>
  800e70:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e76:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e79:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e7c:	c9                   	leave  
  800e7d:	c3                   	ret    

00800e7e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e7e:	55                   	push   %ebp
  800e7f:	89 e5                	mov    %esp,%ebp
  800e81:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e84:	8d 45 10             	lea    0x10(%ebp),%eax
  800e87:	83 c0 04             	add    $0x4,%eax
  800e8a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e8d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e90:	ff 75 f4             	pushl  -0xc(%ebp)
  800e93:	50                   	push   %eax
  800e94:	ff 75 0c             	pushl  0xc(%ebp)
  800e97:	ff 75 08             	pushl  0x8(%ebp)
  800e9a:	e8 89 ff ff ff       	call   800e28 <vsnprintf>
  800e9f:	83 c4 10             	add    $0x10,%esp
  800ea2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ea5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ea8:	c9                   	leave  
  800ea9:	c3                   	ret    

00800eaa <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800eaa:	55                   	push   %ebp
  800eab:	89 e5                	mov    %esp,%ebp
  800ead:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800eb0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eb7:	eb 06                	jmp    800ebf <strlen+0x15>
		n++;
  800eb9:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ebc:	ff 45 08             	incl   0x8(%ebp)
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	8a 00                	mov    (%eax),%al
  800ec4:	84 c0                	test   %al,%al
  800ec6:	75 f1                	jne    800eb9 <strlen+0xf>
		n++;
	return n;
  800ec8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ecb:	c9                   	leave  
  800ecc:	c3                   	ret    

00800ecd <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ecd:	55                   	push   %ebp
  800ece:	89 e5                	mov    %esp,%ebp
  800ed0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ed3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eda:	eb 09                	jmp    800ee5 <strnlen+0x18>
		n++;
  800edc:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800edf:	ff 45 08             	incl   0x8(%ebp)
  800ee2:	ff 4d 0c             	decl   0xc(%ebp)
  800ee5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ee9:	74 09                	je     800ef4 <strnlen+0x27>
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	8a 00                	mov    (%eax),%al
  800ef0:	84 c0                	test   %al,%al
  800ef2:	75 e8                	jne    800edc <strnlen+0xf>
		n++;
	return n;
  800ef4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ef7:	c9                   	leave  
  800ef8:	c3                   	ret    

00800ef9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ef9:	55                   	push   %ebp
  800efa:	89 e5                	mov    %esp,%ebp
  800efc:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800eff:	8b 45 08             	mov    0x8(%ebp),%eax
  800f02:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f05:	90                   	nop
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	8d 50 01             	lea    0x1(%eax),%edx
  800f0c:	89 55 08             	mov    %edx,0x8(%ebp)
  800f0f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f12:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f15:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f18:	8a 12                	mov    (%edx),%dl
  800f1a:	88 10                	mov    %dl,(%eax)
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	84 c0                	test   %al,%al
  800f20:	75 e4                	jne    800f06 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f22:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f25:	c9                   	leave  
  800f26:	c3                   	ret    

00800f27 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f27:	55                   	push   %ebp
  800f28:	89 e5                	mov    %esp,%ebp
  800f2a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f30:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f33:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f3a:	eb 1f                	jmp    800f5b <strncpy+0x34>
		*dst++ = *src;
  800f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3f:	8d 50 01             	lea    0x1(%eax),%edx
  800f42:	89 55 08             	mov    %edx,0x8(%ebp)
  800f45:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f48:	8a 12                	mov    (%edx),%dl
  800f4a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4f:	8a 00                	mov    (%eax),%al
  800f51:	84 c0                	test   %al,%al
  800f53:	74 03                	je     800f58 <strncpy+0x31>
			src++;
  800f55:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f58:	ff 45 fc             	incl   -0x4(%ebp)
  800f5b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f5e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f61:	72 d9                	jb     800f3c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f63:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f66:	c9                   	leave  
  800f67:	c3                   	ret    

00800f68 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f68:	55                   	push   %ebp
  800f69:	89 e5                	mov    %esp,%ebp
  800f6b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f74:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f78:	74 30                	je     800faa <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f7a:	eb 16                	jmp    800f92 <strlcpy+0x2a>
			*dst++ = *src++;
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	8d 50 01             	lea    0x1(%eax),%edx
  800f82:	89 55 08             	mov    %edx,0x8(%ebp)
  800f85:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f88:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f8b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f8e:	8a 12                	mov    (%edx),%dl
  800f90:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f92:	ff 4d 10             	decl   0x10(%ebp)
  800f95:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f99:	74 09                	je     800fa4 <strlcpy+0x3c>
  800f9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9e:	8a 00                	mov    (%eax),%al
  800fa0:	84 c0                	test   %al,%al
  800fa2:	75 d8                	jne    800f7c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800faa:	8b 55 08             	mov    0x8(%ebp),%edx
  800fad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb0:	29 c2                	sub    %eax,%edx
  800fb2:	89 d0                	mov    %edx,%eax
}
  800fb4:	c9                   	leave  
  800fb5:	c3                   	ret    

00800fb6 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fb6:	55                   	push   %ebp
  800fb7:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fb9:	eb 06                	jmp    800fc1 <strcmp+0xb>
		p++, q++;
  800fbb:	ff 45 08             	incl   0x8(%ebp)
  800fbe:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc4:	8a 00                	mov    (%eax),%al
  800fc6:	84 c0                	test   %al,%al
  800fc8:	74 0e                	je     800fd8 <strcmp+0x22>
  800fca:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcd:	8a 10                	mov    (%eax),%dl
  800fcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd2:	8a 00                	mov    (%eax),%al
  800fd4:	38 c2                	cmp    %al,%dl
  800fd6:	74 e3                	je     800fbb <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdb:	8a 00                	mov    (%eax),%al
  800fdd:	0f b6 d0             	movzbl %al,%edx
  800fe0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe3:	8a 00                	mov    (%eax),%al
  800fe5:	0f b6 c0             	movzbl %al,%eax
  800fe8:	29 c2                	sub    %eax,%edx
  800fea:	89 d0                	mov    %edx,%eax
}
  800fec:	5d                   	pop    %ebp
  800fed:	c3                   	ret    

00800fee <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fee:	55                   	push   %ebp
  800fef:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ff1:	eb 09                	jmp    800ffc <strncmp+0xe>
		n--, p++, q++;
  800ff3:	ff 4d 10             	decl   0x10(%ebp)
  800ff6:	ff 45 08             	incl   0x8(%ebp)
  800ff9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ffc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801000:	74 17                	je     801019 <strncmp+0x2b>
  801002:	8b 45 08             	mov    0x8(%ebp),%eax
  801005:	8a 00                	mov    (%eax),%al
  801007:	84 c0                	test   %al,%al
  801009:	74 0e                	je     801019 <strncmp+0x2b>
  80100b:	8b 45 08             	mov    0x8(%ebp),%eax
  80100e:	8a 10                	mov    (%eax),%dl
  801010:	8b 45 0c             	mov    0xc(%ebp),%eax
  801013:	8a 00                	mov    (%eax),%al
  801015:	38 c2                	cmp    %al,%dl
  801017:	74 da                	je     800ff3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801019:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101d:	75 07                	jne    801026 <strncmp+0x38>
		return 0;
  80101f:	b8 00 00 00 00       	mov    $0x0,%eax
  801024:	eb 14                	jmp    80103a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801026:	8b 45 08             	mov    0x8(%ebp),%eax
  801029:	8a 00                	mov    (%eax),%al
  80102b:	0f b6 d0             	movzbl %al,%edx
  80102e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801031:	8a 00                	mov    (%eax),%al
  801033:	0f b6 c0             	movzbl %al,%eax
  801036:	29 c2                	sub    %eax,%edx
  801038:	89 d0                	mov    %edx,%eax
}
  80103a:	5d                   	pop    %ebp
  80103b:	c3                   	ret    

0080103c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80103c:	55                   	push   %ebp
  80103d:	89 e5                	mov    %esp,%ebp
  80103f:	83 ec 04             	sub    $0x4,%esp
  801042:	8b 45 0c             	mov    0xc(%ebp),%eax
  801045:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801048:	eb 12                	jmp    80105c <strchr+0x20>
		if (*s == c)
  80104a:	8b 45 08             	mov    0x8(%ebp),%eax
  80104d:	8a 00                	mov    (%eax),%al
  80104f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801052:	75 05                	jne    801059 <strchr+0x1d>
			return (char *) s;
  801054:	8b 45 08             	mov    0x8(%ebp),%eax
  801057:	eb 11                	jmp    80106a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801059:	ff 45 08             	incl   0x8(%ebp)
  80105c:	8b 45 08             	mov    0x8(%ebp),%eax
  80105f:	8a 00                	mov    (%eax),%al
  801061:	84 c0                	test   %al,%al
  801063:	75 e5                	jne    80104a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801065:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80106a:	c9                   	leave  
  80106b:	c3                   	ret    

0080106c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80106c:	55                   	push   %ebp
  80106d:	89 e5                	mov    %esp,%ebp
  80106f:	83 ec 04             	sub    $0x4,%esp
  801072:	8b 45 0c             	mov    0xc(%ebp),%eax
  801075:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801078:	eb 0d                	jmp    801087 <strfind+0x1b>
		if (*s == c)
  80107a:	8b 45 08             	mov    0x8(%ebp),%eax
  80107d:	8a 00                	mov    (%eax),%al
  80107f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801082:	74 0e                	je     801092 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801084:	ff 45 08             	incl   0x8(%ebp)
  801087:	8b 45 08             	mov    0x8(%ebp),%eax
  80108a:	8a 00                	mov    (%eax),%al
  80108c:	84 c0                	test   %al,%al
  80108e:	75 ea                	jne    80107a <strfind+0xe>
  801090:	eb 01                	jmp    801093 <strfind+0x27>
		if (*s == c)
			break;
  801092:	90                   	nop
	return (char *) s;
  801093:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801096:	c9                   	leave  
  801097:	c3                   	ret    

00801098 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801098:	55                   	push   %ebp
  801099:	89 e5                	mov    %esp,%ebp
  80109b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80109e:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010a4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010a8:	76 63                	jbe    80110d <memset+0x75>
		uint64 data_block = c;
  8010aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ad:	99                   	cltd   
  8010ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b1:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ba:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010be:	c1 e0 08             	shl    $0x8,%eax
  8010c1:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010c4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010cd:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010d1:	c1 e0 10             	shl    $0x10,%eax
  8010d4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010d7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e0:	89 c2                	mov    %eax,%edx
  8010e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8010e7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010ea:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010ed:	eb 18                	jmp    801107 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010ef:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f2:	8d 41 08             	lea    0x8(%ecx),%eax
  8010f5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fe:	89 01                	mov    %eax,(%ecx)
  801100:	89 51 04             	mov    %edx,0x4(%ecx)
  801103:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801107:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80110b:	77 e2                	ja     8010ef <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80110d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801111:	74 23                	je     801136 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801113:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801116:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801119:	eb 0e                	jmp    801129 <memset+0x91>
			*p8++ = (uint8)c;
  80111b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111e:	8d 50 01             	lea    0x1(%eax),%edx
  801121:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801124:	8b 55 0c             	mov    0xc(%ebp),%edx
  801127:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801129:	8b 45 10             	mov    0x10(%ebp),%eax
  80112c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112f:	89 55 10             	mov    %edx,0x10(%ebp)
  801132:	85 c0                	test   %eax,%eax
  801134:	75 e5                	jne    80111b <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801136:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801139:	c9                   	leave  
  80113a:	c3                   	ret    

0080113b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80113b:	55                   	push   %ebp
  80113c:	89 e5                	mov    %esp,%ebp
  80113e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801141:	8b 45 0c             	mov    0xc(%ebp),%eax
  801144:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801147:	8b 45 08             	mov    0x8(%ebp),%eax
  80114a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80114d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801151:	76 24                	jbe    801177 <memcpy+0x3c>
		while(n >= 8){
  801153:	eb 1c                	jmp    801171 <memcpy+0x36>
			*d64 = *s64;
  801155:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801158:	8b 50 04             	mov    0x4(%eax),%edx
  80115b:	8b 00                	mov    (%eax),%eax
  80115d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801160:	89 01                	mov    %eax,(%ecx)
  801162:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801165:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801169:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80116d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801171:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801175:	77 de                	ja     801155 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801177:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117b:	74 31                	je     8011ae <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80117d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801180:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801183:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801186:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801189:	eb 16                	jmp    8011a1 <memcpy+0x66>
			*d8++ = *s8++;
  80118b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80118e:	8d 50 01             	lea    0x1(%eax),%edx
  801191:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801194:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801197:	8d 4a 01             	lea    0x1(%edx),%ecx
  80119a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80119d:	8a 12                	mov    (%edx),%dl
  80119f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a7:	89 55 10             	mov    %edx,0x10(%ebp)
  8011aa:	85 c0                	test   %eax,%eax
  8011ac:	75 dd                	jne    80118b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011b1:	c9                   	leave  
  8011b2:	c3                   	ret    

008011b3 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011b3:	55                   	push   %ebp
  8011b4:	89 e5                	mov    %esp,%ebp
  8011b6:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011cb:	73 50                	jae    80121d <memmove+0x6a>
  8011cd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d3:	01 d0                	add    %edx,%eax
  8011d5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011d8:	76 43                	jbe    80121d <memmove+0x6a>
		s += n;
  8011da:	8b 45 10             	mov    0x10(%ebp),%eax
  8011dd:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e3:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011e6:	eb 10                	jmp    8011f8 <memmove+0x45>
			*--d = *--s;
  8011e8:	ff 4d f8             	decl   -0x8(%ebp)
  8011eb:	ff 4d fc             	decl   -0x4(%ebp)
  8011ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011f1:	8a 10                	mov    (%eax),%dl
  8011f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011fe:	89 55 10             	mov    %edx,0x10(%ebp)
  801201:	85 c0                	test   %eax,%eax
  801203:	75 e3                	jne    8011e8 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801205:	eb 23                	jmp    80122a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801207:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80120a:	8d 50 01             	lea    0x1(%eax),%edx
  80120d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801210:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801213:	8d 4a 01             	lea    0x1(%edx),%ecx
  801216:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801219:	8a 12                	mov    (%edx),%dl
  80121b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80121d:	8b 45 10             	mov    0x10(%ebp),%eax
  801220:	8d 50 ff             	lea    -0x1(%eax),%edx
  801223:	89 55 10             	mov    %edx,0x10(%ebp)
  801226:	85 c0                	test   %eax,%eax
  801228:	75 dd                	jne    801207 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80122a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80122d:	c9                   	leave  
  80122e:	c3                   	ret    

0080122f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80122f:	55                   	push   %ebp
  801230:	89 e5                	mov    %esp,%ebp
  801232:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801235:	8b 45 08             	mov    0x8(%ebp),%eax
  801238:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80123b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801241:	eb 2a                	jmp    80126d <memcmp+0x3e>
		if (*s1 != *s2)
  801243:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801246:	8a 10                	mov    (%eax),%dl
  801248:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124b:	8a 00                	mov    (%eax),%al
  80124d:	38 c2                	cmp    %al,%dl
  80124f:	74 16                	je     801267 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801251:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801254:	8a 00                	mov    (%eax),%al
  801256:	0f b6 d0             	movzbl %al,%edx
  801259:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	0f b6 c0             	movzbl %al,%eax
  801261:	29 c2                	sub    %eax,%edx
  801263:	89 d0                	mov    %edx,%eax
  801265:	eb 18                	jmp    80127f <memcmp+0x50>
		s1++, s2++;
  801267:	ff 45 fc             	incl   -0x4(%ebp)
  80126a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80126d:	8b 45 10             	mov    0x10(%ebp),%eax
  801270:	8d 50 ff             	lea    -0x1(%eax),%edx
  801273:	89 55 10             	mov    %edx,0x10(%ebp)
  801276:	85 c0                	test   %eax,%eax
  801278:	75 c9                	jne    801243 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80127a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80127f:	c9                   	leave  
  801280:	c3                   	ret    

00801281 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801281:	55                   	push   %ebp
  801282:	89 e5                	mov    %esp,%ebp
  801284:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801287:	8b 55 08             	mov    0x8(%ebp),%edx
  80128a:	8b 45 10             	mov    0x10(%ebp),%eax
  80128d:	01 d0                	add    %edx,%eax
  80128f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801292:	eb 15                	jmp    8012a9 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801294:	8b 45 08             	mov    0x8(%ebp),%eax
  801297:	8a 00                	mov    (%eax),%al
  801299:	0f b6 d0             	movzbl %al,%edx
  80129c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129f:	0f b6 c0             	movzbl %al,%eax
  8012a2:	39 c2                	cmp    %eax,%edx
  8012a4:	74 0d                	je     8012b3 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012a6:	ff 45 08             	incl   0x8(%ebp)
  8012a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ac:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012af:	72 e3                	jb     801294 <memfind+0x13>
  8012b1:	eb 01                	jmp    8012b4 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012b3:	90                   	nop
	return (void *) s;
  8012b4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012b7:	c9                   	leave  
  8012b8:	c3                   	ret    

008012b9 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012b9:	55                   	push   %ebp
  8012ba:	89 e5                	mov    %esp,%ebp
  8012bc:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012bf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012c6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012cd:	eb 03                	jmp    8012d2 <strtol+0x19>
		s++;
  8012cf:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	3c 20                	cmp    $0x20,%al
  8012d9:	74 f4                	je     8012cf <strtol+0x16>
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
  8012de:	8a 00                	mov    (%eax),%al
  8012e0:	3c 09                	cmp    $0x9,%al
  8012e2:	74 eb                	je     8012cf <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	8a 00                	mov    (%eax),%al
  8012e9:	3c 2b                	cmp    $0x2b,%al
  8012eb:	75 05                	jne    8012f2 <strtol+0x39>
		s++;
  8012ed:	ff 45 08             	incl   0x8(%ebp)
  8012f0:	eb 13                	jmp    801305 <strtol+0x4c>
	else if (*s == '-')
  8012f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f5:	8a 00                	mov    (%eax),%al
  8012f7:	3c 2d                	cmp    $0x2d,%al
  8012f9:	75 0a                	jne    801305 <strtol+0x4c>
		s++, neg = 1;
  8012fb:	ff 45 08             	incl   0x8(%ebp)
  8012fe:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801305:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801309:	74 06                	je     801311 <strtol+0x58>
  80130b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80130f:	75 20                	jne    801331 <strtol+0x78>
  801311:	8b 45 08             	mov    0x8(%ebp),%eax
  801314:	8a 00                	mov    (%eax),%al
  801316:	3c 30                	cmp    $0x30,%al
  801318:	75 17                	jne    801331 <strtol+0x78>
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	40                   	inc    %eax
  80131e:	8a 00                	mov    (%eax),%al
  801320:	3c 78                	cmp    $0x78,%al
  801322:	75 0d                	jne    801331 <strtol+0x78>
		s += 2, base = 16;
  801324:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801328:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80132f:	eb 28                	jmp    801359 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801331:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801335:	75 15                	jne    80134c <strtol+0x93>
  801337:	8b 45 08             	mov    0x8(%ebp),%eax
  80133a:	8a 00                	mov    (%eax),%al
  80133c:	3c 30                	cmp    $0x30,%al
  80133e:	75 0c                	jne    80134c <strtol+0x93>
		s++, base = 8;
  801340:	ff 45 08             	incl   0x8(%ebp)
  801343:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80134a:	eb 0d                	jmp    801359 <strtol+0xa0>
	else if (base == 0)
  80134c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801350:	75 07                	jne    801359 <strtol+0xa0>
		base = 10;
  801352:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801359:	8b 45 08             	mov    0x8(%ebp),%eax
  80135c:	8a 00                	mov    (%eax),%al
  80135e:	3c 2f                	cmp    $0x2f,%al
  801360:	7e 19                	jle    80137b <strtol+0xc2>
  801362:	8b 45 08             	mov    0x8(%ebp),%eax
  801365:	8a 00                	mov    (%eax),%al
  801367:	3c 39                	cmp    $0x39,%al
  801369:	7f 10                	jg     80137b <strtol+0xc2>
			dig = *s - '0';
  80136b:	8b 45 08             	mov    0x8(%ebp),%eax
  80136e:	8a 00                	mov    (%eax),%al
  801370:	0f be c0             	movsbl %al,%eax
  801373:	83 e8 30             	sub    $0x30,%eax
  801376:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801379:	eb 42                	jmp    8013bd <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80137b:	8b 45 08             	mov    0x8(%ebp),%eax
  80137e:	8a 00                	mov    (%eax),%al
  801380:	3c 60                	cmp    $0x60,%al
  801382:	7e 19                	jle    80139d <strtol+0xe4>
  801384:	8b 45 08             	mov    0x8(%ebp),%eax
  801387:	8a 00                	mov    (%eax),%al
  801389:	3c 7a                	cmp    $0x7a,%al
  80138b:	7f 10                	jg     80139d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80138d:	8b 45 08             	mov    0x8(%ebp),%eax
  801390:	8a 00                	mov    (%eax),%al
  801392:	0f be c0             	movsbl %al,%eax
  801395:	83 e8 57             	sub    $0x57,%eax
  801398:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80139b:	eb 20                	jmp    8013bd <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80139d:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a0:	8a 00                	mov    (%eax),%al
  8013a2:	3c 40                	cmp    $0x40,%al
  8013a4:	7e 39                	jle    8013df <strtol+0x126>
  8013a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a9:	8a 00                	mov    (%eax),%al
  8013ab:	3c 5a                	cmp    $0x5a,%al
  8013ad:	7f 30                	jg     8013df <strtol+0x126>
			dig = *s - 'A' + 10;
  8013af:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b2:	8a 00                	mov    (%eax),%al
  8013b4:	0f be c0             	movsbl %al,%eax
  8013b7:	83 e8 37             	sub    $0x37,%eax
  8013ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013c3:	7d 19                	jge    8013de <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013c5:	ff 45 08             	incl   0x8(%ebp)
  8013c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013cb:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013cf:	89 c2                	mov    %eax,%edx
  8013d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013d4:	01 d0                	add    %edx,%eax
  8013d6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013d9:	e9 7b ff ff ff       	jmp    801359 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013de:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013df:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013e3:	74 08                	je     8013ed <strtol+0x134>
		*endptr = (char *) s;
  8013e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8013eb:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013ed:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013f1:	74 07                	je     8013fa <strtol+0x141>
  8013f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013f6:	f7 d8                	neg    %eax
  8013f8:	eb 03                	jmp    8013fd <strtol+0x144>
  8013fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013fd:	c9                   	leave  
  8013fe:	c3                   	ret    

008013ff <ltostr>:

void
ltostr(long value, char *str)
{
  8013ff:	55                   	push   %ebp
  801400:	89 e5                	mov    %esp,%ebp
  801402:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801405:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80140c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801413:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801417:	79 13                	jns    80142c <ltostr+0x2d>
	{
		neg = 1;
  801419:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801420:	8b 45 0c             	mov    0xc(%ebp),%eax
  801423:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801426:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801429:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80142c:	8b 45 08             	mov    0x8(%ebp),%eax
  80142f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801434:	99                   	cltd   
  801435:	f7 f9                	idiv   %ecx
  801437:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80143a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143d:	8d 50 01             	lea    0x1(%eax),%edx
  801440:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801443:	89 c2                	mov    %eax,%edx
  801445:	8b 45 0c             	mov    0xc(%ebp),%eax
  801448:	01 d0                	add    %edx,%eax
  80144a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80144d:	83 c2 30             	add    $0x30,%edx
  801450:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801452:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801455:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80145a:	f7 e9                	imul   %ecx
  80145c:	c1 fa 02             	sar    $0x2,%edx
  80145f:	89 c8                	mov    %ecx,%eax
  801461:	c1 f8 1f             	sar    $0x1f,%eax
  801464:	29 c2                	sub    %eax,%edx
  801466:	89 d0                	mov    %edx,%eax
  801468:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80146b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146f:	75 bb                	jne    80142c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801471:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801478:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147b:	48                   	dec    %eax
  80147c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80147f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801483:	74 3d                	je     8014c2 <ltostr+0xc3>
		start = 1 ;
  801485:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80148c:	eb 34                	jmp    8014c2 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80148e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801491:	8b 45 0c             	mov    0xc(%ebp),%eax
  801494:	01 d0                	add    %edx,%eax
  801496:	8a 00                	mov    (%eax),%al
  801498:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80149b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80149e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a1:	01 c2                	add    %eax,%edx
  8014a3:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a9:	01 c8                	add    %ecx,%eax
  8014ab:	8a 00                	mov    (%eax),%al
  8014ad:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014af:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b5:	01 c2                	add    %eax,%edx
  8014b7:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014ba:	88 02                	mov    %al,(%edx)
		start++ ;
  8014bc:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014bf:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014c5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014c8:	7c c4                	jl     80148e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014ca:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	01 d0                	add    %edx,%eax
  8014d2:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014d5:	90                   	nop
  8014d6:	c9                   	leave  
  8014d7:	c3                   	ret    

008014d8 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014d8:	55                   	push   %ebp
  8014d9:	89 e5                	mov    %esp,%ebp
  8014db:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014de:	ff 75 08             	pushl  0x8(%ebp)
  8014e1:	e8 c4 f9 ff ff       	call   800eaa <strlen>
  8014e6:	83 c4 04             	add    $0x4,%esp
  8014e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014ec:	ff 75 0c             	pushl  0xc(%ebp)
  8014ef:	e8 b6 f9 ff ff       	call   800eaa <strlen>
  8014f4:	83 c4 04             	add    $0x4,%esp
  8014f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014fa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801501:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801508:	eb 17                	jmp    801521 <strcconcat+0x49>
		final[s] = str1[s] ;
  80150a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150d:	8b 45 10             	mov    0x10(%ebp),%eax
  801510:	01 c2                	add    %eax,%edx
  801512:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801515:	8b 45 08             	mov    0x8(%ebp),%eax
  801518:	01 c8                	add    %ecx,%eax
  80151a:	8a 00                	mov    (%eax),%al
  80151c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80151e:	ff 45 fc             	incl   -0x4(%ebp)
  801521:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801524:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801527:	7c e1                	jl     80150a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801529:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801530:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801537:	eb 1f                	jmp    801558 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801539:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153c:	8d 50 01             	lea    0x1(%eax),%edx
  80153f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801542:	89 c2                	mov    %eax,%edx
  801544:	8b 45 10             	mov    0x10(%ebp),%eax
  801547:	01 c2                	add    %eax,%edx
  801549:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80154c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154f:	01 c8                	add    %ecx,%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801555:	ff 45 f8             	incl   -0x8(%ebp)
  801558:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80155b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80155e:	7c d9                	jl     801539 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801560:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801563:	8b 45 10             	mov    0x10(%ebp),%eax
  801566:	01 d0                	add    %edx,%eax
  801568:	c6 00 00             	movb   $0x0,(%eax)
}
  80156b:	90                   	nop
  80156c:	c9                   	leave  
  80156d:	c3                   	ret    

0080156e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80156e:	55                   	push   %ebp
  80156f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801571:	8b 45 14             	mov    0x14(%ebp),%eax
  801574:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80157a:	8b 45 14             	mov    0x14(%ebp),%eax
  80157d:	8b 00                	mov    (%eax),%eax
  80157f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801586:	8b 45 10             	mov    0x10(%ebp),%eax
  801589:	01 d0                	add    %edx,%eax
  80158b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801591:	eb 0c                	jmp    80159f <strsplit+0x31>
			*string++ = 0;
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	8d 50 01             	lea    0x1(%eax),%edx
  801599:	89 55 08             	mov    %edx,0x8(%ebp)
  80159c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80159f:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a2:	8a 00                	mov    (%eax),%al
  8015a4:	84 c0                	test   %al,%al
  8015a6:	74 18                	je     8015c0 <strsplit+0x52>
  8015a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ab:	8a 00                	mov    (%eax),%al
  8015ad:	0f be c0             	movsbl %al,%eax
  8015b0:	50                   	push   %eax
  8015b1:	ff 75 0c             	pushl  0xc(%ebp)
  8015b4:	e8 83 fa ff ff       	call   80103c <strchr>
  8015b9:	83 c4 08             	add    $0x8,%esp
  8015bc:	85 c0                	test   %eax,%eax
  8015be:	75 d3                	jne    801593 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c3:	8a 00                	mov    (%eax),%al
  8015c5:	84 c0                	test   %al,%al
  8015c7:	74 5a                	je     801623 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8015cc:	8b 00                	mov    (%eax),%eax
  8015ce:	83 f8 0f             	cmp    $0xf,%eax
  8015d1:	75 07                	jne    8015da <strsplit+0x6c>
		{
			return 0;
  8015d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8015d8:	eb 66                	jmp    801640 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015da:	8b 45 14             	mov    0x14(%ebp),%eax
  8015dd:	8b 00                	mov    (%eax),%eax
  8015df:	8d 48 01             	lea    0x1(%eax),%ecx
  8015e2:	8b 55 14             	mov    0x14(%ebp),%edx
  8015e5:	89 0a                	mov    %ecx,(%edx)
  8015e7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f1:	01 c2                	add    %eax,%edx
  8015f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015f8:	eb 03                	jmp    8015fd <strsplit+0x8f>
			string++;
  8015fa:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801600:	8a 00                	mov    (%eax),%al
  801602:	84 c0                	test   %al,%al
  801604:	74 8b                	je     801591 <strsplit+0x23>
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	8a 00                	mov    (%eax),%al
  80160b:	0f be c0             	movsbl %al,%eax
  80160e:	50                   	push   %eax
  80160f:	ff 75 0c             	pushl  0xc(%ebp)
  801612:	e8 25 fa ff ff       	call   80103c <strchr>
  801617:	83 c4 08             	add    $0x8,%esp
  80161a:	85 c0                	test   %eax,%eax
  80161c:	74 dc                	je     8015fa <strsplit+0x8c>
			string++;
	}
  80161e:	e9 6e ff ff ff       	jmp    801591 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801623:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801624:	8b 45 14             	mov    0x14(%ebp),%eax
  801627:	8b 00                	mov    (%eax),%eax
  801629:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801630:	8b 45 10             	mov    0x10(%ebp),%eax
  801633:	01 d0                	add    %edx,%eax
  801635:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80163b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
  801645:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80164e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801655:	eb 4a                	jmp    8016a1 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801657:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165a:	8b 45 08             	mov    0x8(%ebp),%eax
  80165d:	01 c2                	add    %eax,%edx
  80165f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801662:	8b 45 0c             	mov    0xc(%ebp),%eax
  801665:	01 c8                	add    %ecx,%eax
  801667:	8a 00                	mov    (%eax),%al
  801669:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80166b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80166e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801671:	01 d0                	add    %edx,%eax
  801673:	8a 00                	mov    (%eax),%al
  801675:	3c 40                	cmp    $0x40,%al
  801677:	7e 25                	jle    80169e <str2lower+0x5c>
  801679:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80167c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80167f:	01 d0                	add    %edx,%eax
  801681:	8a 00                	mov    (%eax),%al
  801683:	3c 5a                	cmp    $0x5a,%al
  801685:	7f 17                	jg     80169e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801687:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	01 d0                	add    %edx,%eax
  80168f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801692:	8b 55 08             	mov    0x8(%ebp),%edx
  801695:	01 ca                	add    %ecx,%edx
  801697:	8a 12                	mov    (%edx),%dl
  801699:	83 c2 20             	add    $0x20,%edx
  80169c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80169e:	ff 45 fc             	incl   -0x4(%ebp)
  8016a1:	ff 75 0c             	pushl  0xc(%ebp)
  8016a4:	e8 01 f8 ff ff       	call   800eaa <strlen>
  8016a9:	83 c4 04             	add    $0x4,%esp
  8016ac:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016af:	7f a6                	jg     801657 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016b4:	c9                   	leave  
  8016b5:	c3                   	ret    

008016b6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016b6:	55                   	push   %ebp
  8016b7:	89 e5                	mov    %esp,%ebp
  8016b9:	57                   	push   %edi
  8016ba:	56                   	push   %esi
  8016bb:	53                   	push   %ebx
  8016bc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016c8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016cb:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016ce:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016d1:	cd 30                	int    $0x30
  8016d3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016d9:	83 c4 10             	add    $0x10,%esp
  8016dc:	5b                   	pop    %ebx
  8016dd:	5e                   	pop    %esi
  8016de:	5f                   	pop    %edi
  8016df:	5d                   	pop    %ebp
  8016e0:	c3                   	ret    

008016e1 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016e1:	55                   	push   %ebp
  8016e2:	89 e5                	mov    %esp,%ebp
  8016e4:	83 ec 04             	sub    $0x4,%esp
  8016e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016ed:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016f0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f7:	6a 00                	push   $0x0
  8016f9:	51                   	push   %ecx
  8016fa:	52                   	push   %edx
  8016fb:	ff 75 0c             	pushl  0xc(%ebp)
  8016fe:	50                   	push   %eax
  8016ff:	6a 00                	push   $0x0
  801701:	e8 b0 ff ff ff       	call   8016b6 <syscall>
  801706:	83 c4 18             	add    $0x18,%esp
}
  801709:	90                   	nop
  80170a:	c9                   	leave  
  80170b:	c3                   	ret    

0080170c <sys_cgetc>:

int
sys_cgetc(void)
{
  80170c:	55                   	push   %ebp
  80170d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 02                	push   $0x2
  80171b:	e8 96 ff ff ff       	call   8016b6 <syscall>
  801720:	83 c4 18             	add    $0x18,%esp
}
  801723:	c9                   	leave  
  801724:	c3                   	ret    

00801725 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801725:	55                   	push   %ebp
  801726:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801728:	6a 00                	push   $0x0
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 03                	push   $0x3
  801734:	e8 7d ff ff ff       	call   8016b6 <syscall>
  801739:	83 c4 18             	add    $0x18,%esp
}
  80173c:	90                   	nop
  80173d:	c9                   	leave  
  80173e:	c3                   	ret    

0080173f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80173f:	55                   	push   %ebp
  801740:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	6a 00                	push   $0x0
  80174c:	6a 04                	push   $0x4
  80174e:	e8 63 ff ff ff       	call   8016b6 <syscall>
  801753:	83 c4 18             	add    $0x18,%esp
}
  801756:	90                   	nop
  801757:	c9                   	leave  
  801758:	c3                   	ret    

00801759 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801759:	55                   	push   %ebp
  80175a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80175c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80175f:	8b 45 08             	mov    0x8(%ebp),%eax
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	6a 00                	push   $0x0
  801768:	52                   	push   %edx
  801769:	50                   	push   %eax
  80176a:	6a 08                	push   $0x8
  80176c:	e8 45 ff ff ff       	call   8016b6 <syscall>
  801771:	83 c4 18             	add    $0x18,%esp
}
  801774:	c9                   	leave  
  801775:	c3                   	ret    

00801776 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801776:	55                   	push   %ebp
  801777:	89 e5                	mov    %esp,%ebp
  801779:	56                   	push   %esi
  80177a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80177b:	8b 75 18             	mov    0x18(%ebp),%esi
  80177e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801781:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801784:	8b 55 0c             	mov    0xc(%ebp),%edx
  801787:	8b 45 08             	mov    0x8(%ebp),%eax
  80178a:	56                   	push   %esi
  80178b:	53                   	push   %ebx
  80178c:	51                   	push   %ecx
  80178d:	52                   	push   %edx
  80178e:	50                   	push   %eax
  80178f:	6a 09                	push   $0x9
  801791:	e8 20 ff ff ff       	call   8016b6 <syscall>
  801796:	83 c4 18             	add    $0x18,%esp
}
  801799:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80179c:	5b                   	pop    %ebx
  80179d:	5e                   	pop    %esi
  80179e:	5d                   	pop    %ebp
  80179f:	c3                   	ret    

008017a0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017a0:	55                   	push   %ebp
  8017a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	ff 75 08             	pushl  0x8(%ebp)
  8017ae:	6a 0a                	push   $0xa
  8017b0:	e8 01 ff ff ff       	call   8016b6 <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	ff 75 0c             	pushl  0xc(%ebp)
  8017c6:	ff 75 08             	pushl  0x8(%ebp)
  8017c9:	6a 0b                	push   $0xb
  8017cb:	e8 e6 fe ff ff       	call   8016b6 <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
}
  8017d3:	c9                   	leave  
  8017d4:	c3                   	ret    

008017d5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 0c                	push   $0xc
  8017e4:	e8 cd fe ff ff       	call   8016b6 <syscall>
  8017e9:	83 c4 18             	add    $0x18,%esp
}
  8017ec:	c9                   	leave  
  8017ed:	c3                   	ret    

008017ee <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017ee:	55                   	push   %ebp
  8017ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 0d                	push   $0xd
  8017fd:	e8 b4 fe ff ff       	call   8016b6 <syscall>
  801802:	83 c4 18             	add    $0x18,%esp
}
  801805:	c9                   	leave  
  801806:	c3                   	ret    

00801807 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801807:	55                   	push   %ebp
  801808:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 0e                	push   $0xe
  801816:	e8 9b fe ff ff       	call   8016b6 <syscall>
  80181b:	83 c4 18             	add    $0x18,%esp
}
  80181e:	c9                   	leave  
  80181f:	c3                   	ret    

00801820 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801820:	55                   	push   %ebp
  801821:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 0f                	push   $0xf
  80182f:	e8 82 fe ff ff       	call   8016b6 <syscall>
  801834:	83 c4 18             	add    $0x18,%esp
}
  801837:	c9                   	leave  
  801838:	c3                   	ret    

00801839 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801839:	55                   	push   %ebp
  80183a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	ff 75 08             	pushl  0x8(%ebp)
  801847:	6a 10                	push   $0x10
  801849:	e8 68 fe ff ff       	call   8016b6 <syscall>
  80184e:	83 c4 18             	add    $0x18,%esp
}
  801851:	c9                   	leave  
  801852:	c3                   	ret    

00801853 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801853:	55                   	push   %ebp
  801854:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 11                	push   $0x11
  801862:	e8 4f fe ff ff       	call   8016b6 <syscall>
  801867:	83 c4 18             	add    $0x18,%esp
}
  80186a:	90                   	nop
  80186b:	c9                   	leave  
  80186c:	c3                   	ret    

0080186d <sys_cputc>:

void
sys_cputc(const char c)
{
  80186d:	55                   	push   %ebp
  80186e:	89 e5                	mov    %esp,%ebp
  801870:	83 ec 04             	sub    $0x4,%esp
  801873:	8b 45 08             	mov    0x8(%ebp),%eax
  801876:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801879:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	50                   	push   %eax
  801886:	6a 01                	push   $0x1
  801888:	e8 29 fe ff ff       	call   8016b6 <syscall>
  80188d:	83 c4 18             	add    $0x18,%esp
}
  801890:	90                   	nop
  801891:	c9                   	leave  
  801892:	c3                   	ret    

00801893 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801893:	55                   	push   %ebp
  801894:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 14                	push   $0x14
  8018a2:	e8 0f fe ff ff       	call   8016b6 <syscall>
  8018a7:	83 c4 18             	add    $0x18,%esp
}
  8018aa:	90                   	nop
  8018ab:	c9                   	leave  
  8018ac:	c3                   	ret    

008018ad <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018ad:	55                   	push   %ebp
  8018ae:	89 e5                	mov    %esp,%ebp
  8018b0:	83 ec 04             	sub    $0x4,%esp
  8018b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018b9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018bc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c3:	6a 00                	push   $0x0
  8018c5:	51                   	push   %ecx
  8018c6:	52                   	push   %edx
  8018c7:	ff 75 0c             	pushl  0xc(%ebp)
  8018ca:	50                   	push   %eax
  8018cb:	6a 15                	push   $0x15
  8018cd:	e8 e4 fd ff ff       	call   8016b6 <syscall>
  8018d2:	83 c4 18             	add    $0x18,%esp
}
  8018d5:	c9                   	leave  
  8018d6:	c3                   	ret    

008018d7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018d7:	55                   	push   %ebp
  8018d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018da:	8b 55 10             	mov    0x10(%ebp),%edx
  8018dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	52                   	push   %edx
  8018e5:	50                   	push   %eax
  8018e6:	ff 75 08             	pushl  0x8(%ebp)
  8018e9:	6a 16                	push   $0x16
  8018eb:	e8 c6 fd ff ff       	call   8016b6 <syscall>
  8018f0:	83 c4 18             	add    $0x18,%esp
}
  8018f3:	c9                   	leave  
  8018f4:	c3                   	ret    

008018f5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	52                   	push   %edx
  801905:	50                   	push   %eax
  801906:	6a 17                	push   $0x17
  801908:	e8 a9 fd ff ff       	call   8016b6 <syscall>
  80190d:	83 c4 18             	add    $0x18,%esp
}
  801910:	c9                   	leave  
  801911:	c3                   	ret    

00801912 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801912:	55                   	push   %ebp
  801913:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801915:	8b 55 0c             	mov    0xc(%ebp),%edx
  801918:	8b 45 08             	mov    0x8(%ebp),%eax
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	6a 00                	push   $0x0
  801921:	52                   	push   %edx
  801922:	50                   	push   %eax
  801923:	6a 18                	push   $0x18
  801925:	e8 8c fd ff ff       	call   8016b6 <syscall>
  80192a:	83 c4 18             	add    $0x18,%esp
}
  80192d:	c9                   	leave  
  80192e:	c3                   	ret    

0080192f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80192f:	55                   	push   %ebp
  801930:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801932:	8b 45 08             	mov    0x8(%ebp),%eax
  801935:	6a 00                	push   $0x0
  801937:	ff 75 14             	pushl  0x14(%ebp)
  80193a:	ff 75 10             	pushl  0x10(%ebp)
  80193d:	ff 75 0c             	pushl  0xc(%ebp)
  801940:	50                   	push   %eax
  801941:	6a 19                	push   $0x19
  801943:	e8 6e fd ff ff       	call   8016b6 <syscall>
  801948:	83 c4 18             	add    $0x18,%esp
}
  80194b:	c9                   	leave  
  80194c:	c3                   	ret    

0080194d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80194d:	55                   	push   %ebp
  80194e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	50                   	push   %eax
  80195c:	6a 1a                	push   $0x1a
  80195e:	e8 53 fd ff ff       	call   8016b6 <syscall>
  801963:	83 c4 18             	add    $0x18,%esp
}
  801966:	90                   	nop
  801967:	c9                   	leave  
  801968:	c3                   	ret    

00801969 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801969:	55                   	push   %ebp
  80196a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80196c:	8b 45 08             	mov    0x8(%ebp),%eax
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	50                   	push   %eax
  801978:	6a 1b                	push   $0x1b
  80197a:	e8 37 fd ff ff       	call   8016b6 <syscall>
  80197f:	83 c4 18             	add    $0x18,%esp
}
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 05                	push   $0x5
  801993:	e8 1e fd ff ff       	call   8016b6 <syscall>
  801998:	83 c4 18             	add    $0x18,%esp
}
  80199b:	c9                   	leave  
  80199c:	c3                   	ret    

0080199d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80199d:	55                   	push   %ebp
  80199e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 06                	push   $0x6
  8019ac:	e8 05 fd ff ff       	call   8016b6 <syscall>
  8019b1:	83 c4 18             	add    $0x18,%esp
}
  8019b4:	c9                   	leave  
  8019b5:	c3                   	ret    

008019b6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019b6:	55                   	push   %ebp
  8019b7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 07                	push   $0x7
  8019c5:	e8 ec fc ff ff       	call   8016b6 <syscall>
  8019ca:	83 c4 18             	add    $0x18,%esp
}
  8019cd:	c9                   	leave  
  8019ce:	c3                   	ret    

008019cf <sys_exit_env>:


void sys_exit_env(void)
{
  8019cf:	55                   	push   %ebp
  8019d0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019d2:	6a 00                	push   $0x0
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 1c                	push   $0x1c
  8019de:	e8 d3 fc ff ff       	call   8016b6 <syscall>
  8019e3:	83 c4 18             	add    $0x18,%esp
}
  8019e6:	90                   	nop
  8019e7:	c9                   	leave  
  8019e8:	c3                   	ret    

008019e9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019e9:	55                   	push   %ebp
  8019ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019ec:	6a 00                	push   $0x0
  8019ee:	6a 00                	push   $0x0
  8019f0:	ff 75 10             	pushl  0x10(%ebp)
  8019f3:	ff 75 0c             	pushl  0xc(%ebp)
  8019f6:	ff 75 08             	pushl  0x8(%ebp)
  8019f9:	6a 13                	push   $0x13
  8019fb:	e8 b6 fc ff ff       	call   8016b6 <syscall>
  801a00:	83 c4 18             	add    $0x18,%esp
	return ;
  801a03:	90                   	nop
}
  801a04:	c9                   	leave  
  801a05:	c3                   	ret    

00801a06 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a06:	55                   	push   %ebp
  801a07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a09:	6a 00                	push   $0x0
  801a0b:	6a 00                	push   $0x0
  801a0d:	6a 00                	push   $0x0
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 1e                	push   $0x1e
  801a15:	e8 9c fc ff ff       	call   8016b6 <syscall>
  801a1a:	83 c4 18             	add    $0x18,%esp
}
  801a1d:	c9                   	leave  
  801a1e:	c3                   	ret    

00801a1f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a1f:	55                   	push   %ebp
  801a20:	89 e5                	mov    %esp,%ebp
  801a22:	83 ec 04             	sub    $0x4,%esp
  801a25:	8b 45 08             	mov    0x8(%ebp),%eax
  801a28:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a2b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 00                	push   $0x0
  801a35:	6a 00                	push   $0x0
  801a37:	50                   	push   %eax
  801a38:	6a 1f                	push   $0x1f
  801a3a:	e8 77 fc ff ff       	call   8016b6 <syscall>
  801a3f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a42:	90                   	nop
}
  801a43:	c9                   	leave  
  801a44:	c3                   	ret    

00801a45 <rsttst>:
void rsttst()
{
  801a45:	55                   	push   %ebp
  801a46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 00                	push   $0x0
  801a50:	6a 00                	push   $0x0
  801a52:	6a 21                	push   $0x21
  801a54:	e8 5d fc ff ff       	call   8016b6 <syscall>
  801a59:	83 c4 18             	add    $0x18,%esp
	return ;
  801a5c:	90                   	nop
}
  801a5d:	c9                   	leave  
  801a5e:	c3                   	ret    

00801a5f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a5f:	55                   	push   %ebp
  801a60:	89 e5                	mov    %esp,%ebp
  801a62:	83 ec 04             	sub    $0x4,%esp
  801a65:	8b 45 14             	mov    0x14(%ebp),%eax
  801a68:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a6b:	8b 55 18             	mov    0x18(%ebp),%edx
  801a6e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a72:	52                   	push   %edx
  801a73:	50                   	push   %eax
  801a74:	ff 75 10             	pushl  0x10(%ebp)
  801a77:	ff 75 0c             	pushl  0xc(%ebp)
  801a7a:	ff 75 08             	pushl  0x8(%ebp)
  801a7d:	6a 20                	push   $0x20
  801a7f:	e8 32 fc ff ff       	call   8016b6 <syscall>
  801a84:	83 c4 18             	add    $0x18,%esp
	return ;
  801a87:	90                   	nop
}
  801a88:	c9                   	leave  
  801a89:	c3                   	ret    

00801a8a <chktst>:
void chktst(uint32 n)
{
  801a8a:	55                   	push   %ebp
  801a8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	6a 00                	push   $0x0
  801a95:	ff 75 08             	pushl  0x8(%ebp)
  801a98:	6a 22                	push   $0x22
  801a9a:	e8 17 fc ff ff       	call   8016b6 <syscall>
  801a9f:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa2:	90                   	nop
}
  801aa3:	c9                   	leave  
  801aa4:	c3                   	ret    

00801aa5 <inctst>:

void inctst()
{
  801aa5:	55                   	push   %ebp
  801aa6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801aa8:	6a 00                	push   $0x0
  801aaa:	6a 00                	push   $0x0
  801aac:	6a 00                	push   $0x0
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 00                	push   $0x0
  801ab2:	6a 23                	push   $0x23
  801ab4:	e8 fd fb ff ff       	call   8016b6 <syscall>
  801ab9:	83 c4 18             	add    $0x18,%esp
	return ;
  801abc:	90                   	nop
}
  801abd:	c9                   	leave  
  801abe:	c3                   	ret    

00801abf <gettst>:
uint32 gettst()
{
  801abf:	55                   	push   %ebp
  801ac0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801ac2:	6a 00                	push   $0x0
  801ac4:	6a 00                	push   $0x0
  801ac6:	6a 00                	push   $0x0
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 24                	push   $0x24
  801ace:	e8 e3 fb ff ff       	call   8016b6 <syscall>
  801ad3:	83 c4 18             	add    $0x18,%esp
}
  801ad6:	c9                   	leave  
  801ad7:	c3                   	ret    

00801ad8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ad8:	55                   	push   %ebp
  801ad9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801adb:	6a 00                	push   $0x0
  801add:	6a 00                	push   $0x0
  801adf:	6a 00                	push   $0x0
  801ae1:	6a 00                	push   $0x0
  801ae3:	6a 00                	push   $0x0
  801ae5:	6a 25                	push   $0x25
  801ae7:	e8 ca fb ff ff       	call   8016b6 <syscall>
  801aec:	83 c4 18             	add    $0x18,%esp
  801aef:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801af4:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801af9:	c9                   	leave  
  801afa:	c3                   	ret    

00801afb <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801afb:	55                   	push   %ebp
  801afc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801afe:	8b 45 08             	mov    0x8(%ebp),%eax
  801b01:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b06:	6a 00                	push   $0x0
  801b08:	6a 00                	push   $0x0
  801b0a:	6a 00                	push   $0x0
  801b0c:	6a 00                	push   $0x0
  801b0e:	ff 75 08             	pushl  0x8(%ebp)
  801b11:	6a 26                	push   $0x26
  801b13:	e8 9e fb ff ff       	call   8016b6 <syscall>
  801b18:	83 c4 18             	add    $0x18,%esp
	return ;
  801b1b:	90                   	nop
}
  801b1c:	c9                   	leave  
  801b1d:	c3                   	ret    

00801b1e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b1e:	55                   	push   %ebp
  801b1f:	89 e5                	mov    %esp,%ebp
  801b21:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b22:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b25:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b28:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2e:	6a 00                	push   $0x0
  801b30:	53                   	push   %ebx
  801b31:	51                   	push   %ecx
  801b32:	52                   	push   %edx
  801b33:	50                   	push   %eax
  801b34:	6a 27                	push   $0x27
  801b36:	e8 7b fb ff ff       	call   8016b6 <syscall>
  801b3b:	83 c4 18             	add    $0x18,%esp
}
  801b3e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b41:	c9                   	leave  
  801b42:	c3                   	ret    

00801b43 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b43:	55                   	push   %ebp
  801b44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b46:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b49:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	6a 00                	push   $0x0
  801b52:	52                   	push   %edx
  801b53:	50                   	push   %eax
  801b54:	6a 28                	push   $0x28
  801b56:	e8 5b fb ff ff       	call   8016b6 <syscall>
  801b5b:	83 c4 18             	add    $0x18,%esp
}
  801b5e:	c9                   	leave  
  801b5f:	c3                   	ret    

00801b60 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b60:	55                   	push   %ebp
  801b61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b63:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b66:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b69:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6c:	6a 00                	push   $0x0
  801b6e:	51                   	push   %ecx
  801b6f:	ff 75 10             	pushl  0x10(%ebp)
  801b72:	52                   	push   %edx
  801b73:	50                   	push   %eax
  801b74:	6a 29                	push   $0x29
  801b76:	e8 3b fb ff ff       	call   8016b6 <syscall>
  801b7b:	83 c4 18             	add    $0x18,%esp
}
  801b7e:	c9                   	leave  
  801b7f:	c3                   	ret    

00801b80 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b80:	55                   	push   %ebp
  801b81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b83:	6a 00                	push   $0x0
  801b85:	6a 00                	push   $0x0
  801b87:	ff 75 10             	pushl  0x10(%ebp)
  801b8a:	ff 75 0c             	pushl  0xc(%ebp)
  801b8d:	ff 75 08             	pushl  0x8(%ebp)
  801b90:	6a 12                	push   $0x12
  801b92:	e8 1f fb ff ff       	call   8016b6 <syscall>
  801b97:	83 c4 18             	add    $0x18,%esp
	return ;
  801b9a:	90                   	nop
}
  801b9b:	c9                   	leave  
  801b9c:	c3                   	ret    

00801b9d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b9d:	55                   	push   %ebp
  801b9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801ba0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba6:	6a 00                	push   $0x0
  801ba8:	6a 00                	push   $0x0
  801baa:	6a 00                	push   $0x0
  801bac:	52                   	push   %edx
  801bad:	50                   	push   %eax
  801bae:	6a 2a                	push   $0x2a
  801bb0:	e8 01 fb ff ff       	call   8016b6 <syscall>
  801bb5:	83 c4 18             	add    $0x18,%esp
	return;
  801bb8:	90                   	nop
}
  801bb9:	c9                   	leave  
  801bba:	c3                   	ret    

00801bbb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bbb:	55                   	push   %ebp
  801bbc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bbe:	6a 00                	push   $0x0
  801bc0:	6a 00                	push   $0x0
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 00                	push   $0x0
  801bc8:	6a 2b                	push   $0x2b
  801bca:	e8 e7 fa ff ff       	call   8016b6 <syscall>
  801bcf:	83 c4 18             	add    $0x18,%esp
}
  801bd2:	c9                   	leave  
  801bd3:	c3                   	ret    

00801bd4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bd4:	55                   	push   %ebp
  801bd5:	89 e5                	mov    %esp,%ebp
  801bd7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bda:	83 ec 04             	sub    $0x4,%esp
  801bdd:	68 e8 28 80 00       	push   $0x8028e8
  801be2:	68 0a 01 00 00       	push   $0x10a
  801be7:	68 f8 28 80 00       	push   $0x8028f8
  801bec:	e8 12 e9 ff ff       	call   800503 <_panic>

00801bf1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bf1:	55                   	push   %ebp
  801bf2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bf4:	6a 00                	push   $0x0
  801bf6:	6a 00                	push   $0x0
  801bf8:	6a 00                	push   $0x0
  801bfa:	ff 75 0c             	pushl  0xc(%ebp)
  801bfd:	ff 75 08             	pushl  0x8(%ebp)
  801c00:	6a 33                	push   $0x33
  801c02:	e8 af fa ff ff       	call   8016b6 <syscall>
  801c07:	83 c4 18             	add    $0x18,%esp
	return;
  801c0a:	90                   	nop
}
  801c0b:	c9                   	leave  
  801c0c:	c3                   	ret    

00801c0d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c0d:	55                   	push   %ebp
  801c0e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c10:	6a 00                	push   $0x0
  801c12:	6a 00                	push   $0x0
  801c14:	6a 00                	push   $0x0
  801c16:	ff 75 0c             	pushl  0xc(%ebp)
  801c19:	ff 75 08             	pushl  0x8(%ebp)
  801c1c:	6a 34                	push   $0x34
  801c1e:	e8 93 fa ff ff       	call   8016b6 <syscall>
  801c23:	83 c4 18             	add    $0x18,%esp
	return ;
  801c26:	90                   	nop
}
  801c27:	c9                   	leave  
  801c28:	c3                   	ret    

00801c29 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c29:	55                   	push   %ebp
  801c2a:	89 e5                	mov    %esp,%ebp
  801c2c:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c2f:	8b 55 08             	mov    0x8(%ebp),%edx
  801c32:	89 d0                	mov    %edx,%eax
  801c34:	c1 e0 02             	shl    $0x2,%eax
  801c37:	01 d0                	add    %edx,%eax
  801c39:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c40:	01 d0                	add    %edx,%eax
  801c42:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c49:	01 d0                	add    %edx,%eax
  801c4b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c52:	01 d0                	add    %edx,%eax
  801c54:	c1 e0 04             	shl    $0x4,%eax
  801c57:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c5a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c61:	0f 31                	rdtsc  
  801c63:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c66:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c69:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c6c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c72:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c75:	eb 46                	jmp    801cbd <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c77:	0f 31                	rdtsc  
  801c79:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c7c:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c7f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c82:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c85:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c88:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c8b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c91:	29 c2                	sub    %eax,%edx
  801c93:	89 d0                	mov    %edx,%eax
  801c95:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c98:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9e:	89 d1                	mov    %edx,%ecx
  801ca0:	29 c1                	sub    %eax,%ecx
  801ca2:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ca5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ca8:	39 c2                	cmp    %eax,%edx
  801caa:	0f 97 c0             	seta   %al
  801cad:	0f b6 c0             	movzbl %al,%eax
  801cb0:	29 c1                	sub    %eax,%ecx
  801cb2:	89 c8                	mov    %ecx,%eax
  801cb4:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cb7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cba:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cc0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801cc3:	72 b2                	jb     801c77 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801cc5:	90                   	nop
  801cc6:	c9                   	leave  
  801cc7:	c3                   	ret    

00801cc8 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801cc8:	55                   	push   %ebp
  801cc9:	89 e5                	mov    %esp,%ebp
  801ccb:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801cce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cd5:	eb 03                	jmp    801cda <busy_wait+0x12>
  801cd7:	ff 45 fc             	incl   -0x4(%ebp)
  801cda:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cdd:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ce0:	72 f5                	jb     801cd7 <busy_wait+0xf>
	return i;
  801ce2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801ce5:	c9                   	leave  
  801ce6:	c3                   	ret    
  801ce7:	90                   	nop

00801ce8 <__udivdi3>:
  801ce8:	55                   	push   %ebp
  801ce9:	57                   	push   %edi
  801cea:	56                   	push   %esi
  801ceb:	53                   	push   %ebx
  801cec:	83 ec 1c             	sub    $0x1c,%esp
  801cef:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801cf3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801cf7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cfb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801cff:	89 ca                	mov    %ecx,%edx
  801d01:	89 f8                	mov    %edi,%eax
  801d03:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d07:	85 f6                	test   %esi,%esi
  801d09:	75 2d                	jne    801d38 <__udivdi3+0x50>
  801d0b:	39 cf                	cmp    %ecx,%edi
  801d0d:	77 65                	ja     801d74 <__udivdi3+0x8c>
  801d0f:	89 fd                	mov    %edi,%ebp
  801d11:	85 ff                	test   %edi,%edi
  801d13:	75 0b                	jne    801d20 <__udivdi3+0x38>
  801d15:	b8 01 00 00 00       	mov    $0x1,%eax
  801d1a:	31 d2                	xor    %edx,%edx
  801d1c:	f7 f7                	div    %edi
  801d1e:	89 c5                	mov    %eax,%ebp
  801d20:	31 d2                	xor    %edx,%edx
  801d22:	89 c8                	mov    %ecx,%eax
  801d24:	f7 f5                	div    %ebp
  801d26:	89 c1                	mov    %eax,%ecx
  801d28:	89 d8                	mov    %ebx,%eax
  801d2a:	f7 f5                	div    %ebp
  801d2c:	89 cf                	mov    %ecx,%edi
  801d2e:	89 fa                	mov    %edi,%edx
  801d30:	83 c4 1c             	add    $0x1c,%esp
  801d33:	5b                   	pop    %ebx
  801d34:	5e                   	pop    %esi
  801d35:	5f                   	pop    %edi
  801d36:	5d                   	pop    %ebp
  801d37:	c3                   	ret    
  801d38:	39 ce                	cmp    %ecx,%esi
  801d3a:	77 28                	ja     801d64 <__udivdi3+0x7c>
  801d3c:	0f bd fe             	bsr    %esi,%edi
  801d3f:	83 f7 1f             	xor    $0x1f,%edi
  801d42:	75 40                	jne    801d84 <__udivdi3+0x9c>
  801d44:	39 ce                	cmp    %ecx,%esi
  801d46:	72 0a                	jb     801d52 <__udivdi3+0x6a>
  801d48:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d4c:	0f 87 9e 00 00 00    	ja     801df0 <__udivdi3+0x108>
  801d52:	b8 01 00 00 00       	mov    $0x1,%eax
  801d57:	89 fa                	mov    %edi,%edx
  801d59:	83 c4 1c             	add    $0x1c,%esp
  801d5c:	5b                   	pop    %ebx
  801d5d:	5e                   	pop    %esi
  801d5e:	5f                   	pop    %edi
  801d5f:	5d                   	pop    %ebp
  801d60:	c3                   	ret    
  801d61:	8d 76 00             	lea    0x0(%esi),%esi
  801d64:	31 ff                	xor    %edi,%edi
  801d66:	31 c0                	xor    %eax,%eax
  801d68:	89 fa                	mov    %edi,%edx
  801d6a:	83 c4 1c             	add    $0x1c,%esp
  801d6d:	5b                   	pop    %ebx
  801d6e:	5e                   	pop    %esi
  801d6f:	5f                   	pop    %edi
  801d70:	5d                   	pop    %ebp
  801d71:	c3                   	ret    
  801d72:	66 90                	xchg   %ax,%ax
  801d74:	89 d8                	mov    %ebx,%eax
  801d76:	f7 f7                	div    %edi
  801d78:	31 ff                	xor    %edi,%edi
  801d7a:	89 fa                	mov    %edi,%edx
  801d7c:	83 c4 1c             	add    $0x1c,%esp
  801d7f:	5b                   	pop    %ebx
  801d80:	5e                   	pop    %esi
  801d81:	5f                   	pop    %edi
  801d82:	5d                   	pop    %ebp
  801d83:	c3                   	ret    
  801d84:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d89:	89 eb                	mov    %ebp,%ebx
  801d8b:	29 fb                	sub    %edi,%ebx
  801d8d:	89 f9                	mov    %edi,%ecx
  801d8f:	d3 e6                	shl    %cl,%esi
  801d91:	89 c5                	mov    %eax,%ebp
  801d93:	88 d9                	mov    %bl,%cl
  801d95:	d3 ed                	shr    %cl,%ebp
  801d97:	89 e9                	mov    %ebp,%ecx
  801d99:	09 f1                	or     %esi,%ecx
  801d9b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d9f:	89 f9                	mov    %edi,%ecx
  801da1:	d3 e0                	shl    %cl,%eax
  801da3:	89 c5                	mov    %eax,%ebp
  801da5:	89 d6                	mov    %edx,%esi
  801da7:	88 d9                	mov    %bl,%cl
  801da9:	d3 ee                	shr    %cl,%esi
  801dab:	89 f9                	mov    %edi,%ecx
  801dad:	d3 e2                	shl    %cl,%edx
  801daf:	8b 44 24 08          	mov    0x8(%esp),%eax
  801db3:	88 d9                	mov    %bl,%cl
  801db5:	d3 e8                	shr    %cl,%eax
  801db7:	09 c2                	or     %eax,%edx
  801db9:	89 d0                	mov    %edx,%eax
  801dbb:	89 f2                	mov    %esi,%edx
  801dbd:	f7 74 24 0c          	divl   0xc(%esp)
  801dc1:	89 d6                	mov    %edx,%esi
  801dc3:	89 c3                	mov    %eax,%ebx
  801dc5:	f7 e5                	mul    %ebp
  801dc7:	39 d6                	cmp    %edx,%esi
  801dc9:	72 19                	jb     801de4 <__udivdi3+0xfc>
  801dcb:	74 0b                	je     801dd8 <__udivdi3+0xf0>
  801dcd:	89 d8                	mov    %ebx,%eax
  801dcf:	31 ff                	xor    %edi,%edi
  801dd1:	e9 58 ff ff ff       	jmp    801d2e <__udivdi3+0x46>
  801dd6:	66 90                	xchg   %ax,%ax
  801dd8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ddc:	89 f9                	mov    %edi,%ecx
  801dde:	d3 e2                	shl    %cl,%edx
  801de0:	39 c2                	cmp    %eax,%edx
  801de2:	73 e9                	jae    801dcd <__udivdi3+0xe5>
  801de4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801de7:	31 ff                	xor    %edi,%edi
  801de9:	e9 40 ff ff ff       	jmp    801d2e <__udivdi3+0x46>
  801dee:	66 90                	xchg   %ax,%ax
  801df0:	31 c0                	xor    %eax,%eax
  801df2:	e9 37 ff ff ff       	jmp    801d2e <__udivdi3+0x46>
  801df7:	90                   	nop

00801df8 <__umoddi3>:
  801df8:	55                   	push   %ebp
  801df9:	57                   	push   %edi
  801dfa:	56                   	push   %esi
  801dfb:	53                   	push   %ebx
  801dfc:	83 ec 1c             	sub    $0x1c,%esp
  801dff:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e03:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e07:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e0b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e0f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e13:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e17:	89 f3                	mov    %esi,%ebx
  801e19:	89 fa                	mov    %edi,%edx
  801e1b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e1f:	89 34 24             	mov    %esi,(%esp)
  801e22:	85 c0                	test   %eax,%eax
  801e24:	75 1a                	jne    801e40 <__umoddi3+0x48>
  801e26:	39 f7                	cmp    %esi,%edi
  801e28:	0f 86 a2 00 00 00    	jbe    801ed0 <__umoddi3+0xd8>
  801e2e:	89 c8                	mov    %ecx,%eax
  801e30:	89 f2                	mov    %esi,%edx
  801e32:	f7 f7                	div    %edi
  801e34:	89 d0                	mov    %edx,%eax
  801e36:	31 d2                	xor    %edx,%edx
  801e38:	83 c4 1c             	add    $0x1c,%esp
  801e3b:	5b                   	pop    %ebx
  801e3c:	5e                   	pop    %esi
  801e3d:	5f                   	pop    %edi
  801e3e:	5d                   	pop    %ebp
  801e3f:	c3                   	ret    
  801e40:	39 f0                	cmp    %esi,%eax
  801e42:	0f 87 ac 00 00 00    	ja     801ef4 <__umoddi3+0xfc>
  801e48:	0f bd e8             	bsr    %eax,%ebp
  801e4b:	83 f5 1f             	xor    $0x1f,%ebp
  801e4e:	0f 84 ac 00 00 00    	je     801f00 <__umoddi3+0x108>
  801e54:	bf 20 00 00 00       	mov    $0x20,%edi
  801e59:	29 ef                	sub    %ebp,%edi
  801e5b:	89 fe                	mov    %edi,%esi
  801e5d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e61:	89 e9                	mov    %ebp,%ecx
  801e63:	d3 e0                	shl    %cl,%eax
  801e65:	89 d7                	mov    %edx,%edi
  801e67:	89 f1                	mov    %esi,%ecx
  801e69:	d3 ef                	shr    %cl,%edi
  801e6b:	09 c7                	or     %eax,%edi
  801e6d:	89 e9                	mov    %ebp,%ecx
  801e6f:	d3 e2                	shl    %cl,%edx
  801e71:	89 14 24             	mov    %edx,(%esp)
  801e74:	89 d8                	mov    %ebx,%eax
  801e76:	d3 e0                	shl    %cl,%eax
  801e78:	89 c2                	mov    %eax,%edx
  801e7a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e7e:	d3 e0                	shl    %cl,%eax
  801e80:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e84:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e88:	89 f1                	mov    %esi,%ecx
  801e8a:	d3 e8                	shr    %cl,%eax
  801e8c:	09 d0                	or     %edx,%eax
  801e8e:	d3 eb                	shr    %cl,%ebx
  801e90:	89 da                	mov    %ebx,%edx
  801e92:	f7 f7                	div    %edi
  801e94:	89 d3                	mov    %edx,%ebx
  801e96:	f7 24 24             	mull   (%esp)
  801e99:	89 c6                	mov    %eax,%esi
  801e9b:	89 d1                	mov    %edx,%ecx
  801e9d:	39 d3                	cmp    %edx,%ebx
  801e9f:	0f 82 87 00 00 00    	jb     801f2c <__umoddi3+0x134>
  801ea5:	0f 84 91 00 00 00    	je     801f3c <__umoddi3+0x144>
  801eab:	8b 54 24 04          	mov    0x4(%esp),%edx
  801eaf:	29 f2                	sub    %esi,%edx
  801eb1:	19 cb                	sbb    %ecx,%ebx
  801eb3:	89 d8                	mov    %ebx,%eax
  801eb5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801eb9:	d3 e0                	shl    %cl,%eax
  801ebb:	89 e9                	mov    %ebp,%ecx
  801ebd:	d3 ea                	shr    %cl,%edx
  801ebf:	09 d0                	or     %edx,%eax
  801ec1:	89 e9                	mov    %ebp,%ecx
  801ec3:	d3 eb                	shr    %cl,%ebx
  801ec5:	89 da                	mov    %ebx,%edx
  801ec7:	83 c4 1c             	add    $0x1c,%esp
  801eca:	5b                   	pop    %ebx
  801ecb:	5e                   	pop    %esi
  801ecc:	5f                   	pop    %edi
  801ecd:	5d                   	pop    %ebp
  801ece:	c3                   	ret    
  801ecf:	90                   	nop
  801ed0:	89 fd                	mov    %edi,%ebp
  801ed2:	85 ff                	test   %edi,%edi
  801ed4:	75 0b                	jne    801ee1 <__umoddi3+0xe9>
  801ed6:	b8 01 00 00 00       	mov    $0x1,%eax
  801edb:	31 d2                	xor    %edx,%edx
  801edd:	f7 f7                	div    %edi
  801edf:	89 c5                	mov    %eax,%ebp
  801ee1:	89 f0                	mov    %esi,%eax
  801ee3:	31 d2                	xor    %edx,%edx
  801ee5:	f7 f5                	div    %ebp
  801ee7:	89 c8                	mov    %ecx,%eax
  801ee9:	f7 f5                	div    %ebp
  801eeb:	89 d0                	mov    %edx,%eax
  801eed:	e9 44 ff ff ff       	jmp    801e36 <__umoddi3+0x3e>
  801ef2:	66 90                	xchg   %ax,%ax
  801ef4:	89 c8                	mov    %ecx,%eax
  801ef6:	89 f2                	mov    %esi,%edx
  801ef8:	83 c4 1c             	add    $0x1c,%esp
  801efb:	5b                   	pop    %ebx
  801efc:	5e                   	pop    %esi
  801efd:	5f                   	pop    %edi
  801efe:	5d                   	pop    %ebp
  801eff:	c3                   	ret    
  801f00:	3b 04 24             	cmp    (%esp),%eax
  801f03:	72 06                	jb     801f0b <__umoddi3+0x113>
  801f05:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f09:	77 0f                	ja     801f1a <__umoddi3+0x122>
  801f0b:	89 f2                	mov    %esi,%edx
  801f0d:	29 f9                	sub    %edi,%ecx
  801f0f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f13:	89 14 24             	mov    %edx,(%esp)
  801f16:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f1a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f1e:	8b 14 24             	mov    (%esp),%edx
  801f21:	83 c4 1c             	add    $0x1c,%esp
  801f24:	5b                   	pop    %ebx
  801f25:	5e                   	pop    %esi
  801f26:	5f                   	pop    %edi
  801f27:	5d                   	pop    %ebp
  801f28:	c3                   	ret    
  801f29:	8d 76 00             	lea    0x0(%esi),%esi
  801f2c:	2b 04 24             	sub    (%esp),%eax
  801f2f:	19 fa                	sbb    %edi,%edx
  801f31:	89 d1                	mov    %edx,%ecx
  801f33:	89 c6                	mov    %eax,%esi
  801f35:	e9 71 ff ff ff       	jmp    801eab <__umoddi3+0xb3>
  801f3a:	66 90                	xchg   %ax,%ax
  801f3c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f40:	72 ea                	jb     801f2c <__umoddi3+0x134>
  801f42:	89 d9                	mov    %ebx,%ecx
  801f44:	e9 62 ff ff ff       	jmp    801eab <__umoddi3+0xb3>
