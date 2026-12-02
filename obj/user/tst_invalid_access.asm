
obj/user/tst_invalid_access:     file format elf32-i386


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
  800031:	e8 74 02 00 00       	call   8002aa <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 8c 00 00 00    	sub    $0x8c,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	int eval = 0;
  80004e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)

	cprintf_colored(TEXT_cyan, "%~PART I: Test the Pointer Validation inside fault_handler(): [70%]\n");
  800055:	83 ec 08             	sub    $0x8,%esp
  800058:	68 60 1f 80 00       	push   $0x801f60
  80005d:	6a 03                	push   $0x3
  80005f:	e8 b4 05 00 00       	call   800618 <cprintf_colored>
  800064:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan, "%~=================================================================\n");
  800067:	83 ec 08             	sub    $0x8,%esp
  80006a:	68 a8 1f 80 00       	push   $0x801fa8
  80006f:	6a 03                	push   $0x3
  800071:	e8 a2 05 00 00       	call   800618 <cprintf_colored>
  800076:	83 c4 10             	add    $0x10,%esp
	rsttst();
  800079:	e8 e1 17 00 00       	call   80185f <rsttst>
	int ID1 = sys_create_env("tia_slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  80007e:	a1 20 30 80 00       	mov    0x803020,%eax
  800083:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  800089:	a1 20 30 80 00       	mov    0x803020,%eax
  80008e:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800094:	a1 20 30 80 00       	mov    0x803020,%eax
  800099:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80009f:	51                   	push   %ecx
  8000a0:	52                   	push   %edx
  8000a1:	50                   	push   %eax
  8000a2:	68 ed 1f 80 00       	push   $0x801fed
  8000a7:	e8 9d 16 00 00       	call   801749 <sys_create_env>
  8000ac:	83 c4 10             	add    $0x10,%esp
  8000af:	89 45 e0             	mov    %eax,-0x20(%ebp)
	sys_run_env(ID1);
  8000b2:	83 ec 0c             	sub    $0xc,%esp
  8000b5:	ff 75 e0             	pushl  -0x20(%ebp)
  8000b8:	e8 aa 16 00 00       	call   801767 <sys_run_env>
  8000bd:	83 c4 10             	add    $0x10,%esp

	int ID2 = sys_create_env("tia_slave2", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  8000c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8000c5:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  8000cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8000d0:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  8000d6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000db:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  8000e1:	51                   	push   %ecx
  8000e2:	52                   	push   %edx
  8000e3:	50                   	push   %eax
  8000e4:	68 f8 1f 80 00       	push   $0x801ff8
  8000e9:	e8 5b 16 00 00       	call   801749 <sys_create_env>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	sys_run_env(ID2);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8000fa:	e8 68 16 00 00       	call   801767 <sys_run_env>
  8000ff:	83 c4 10             	add    $0x10,%esp

	int ID3 = sys_create_env("tia_slave3", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800102:	a1 20 30 80 00       	mov    0x803020,%eax
  800107:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  80010d:	a1 20 30 80 00       	mov    0x803020,%eax
  800112:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800118:	a1 20 30 80 00       	mov    0x803020,%eax
  80011d:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800123:	51                   	push   %ecx
  800124:	52                   	push   %edx
  800125:	50                   	push   %eax
  800126:	68 03 20 80 00       	push   $0x802003
  80012b:	e8 19 16 00 00       	call   801749 <sys_create_env>
  800130:	83 c4 10             	add    $0x10,%esp
  800133:	89 45 d8             	mov    %eax,-0x28(%ebp)
	sys_run_env(ID3);
  800136:	83 ec 0c             	sub    $0xc,%esp
  800139:	ff 75 d8             	pushl  -0x28(%ebp)
  80013c:	e8 26 16 00 00       	call   801767 <sys_run_env>
  800141:	83 c4 10             	add    $0x10,%esp
	env_sleep(10000);
  800144:	83 ec 0c             	sub    $0xc,%esp
  800147:	68 10 27 00 00       	push   $0x2710
  80014c:	e8 f2 18 00 00       	call   801a43 <env_sleep>
  800151:	83 c4 10             	add    $0x10,%esp

	char isKernPanicCmd[100] = "__IsKernPanic__" ;
  800154:	8d 85 70 ff ff ff    	lea    -0x90(%ebp),%eax
  80015a:	bb 93 21 80 00       	mov    $0x802193,%ebx
  80015f:	ba 04 00 00 00       	mov    $0x4,%edx
  800164:	89 c7                	mov    %eax,%edi
  800166:	89 de                	mov    %ebx,%esi
  800168:	89 d1                	mov    %edx,%ecx
  80016a:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  80016c:	8d 55 80             	lea    -0x80(%ebp),%edx
  80016f:	b9 15 00 00 00       	mov    $0x15,%ecx
  800174:	b8 00 00 00 00       	mov    $0x0,%eax
  800179:	89 d7                	mov    %edx,%edi
  80017b:	f3 ab                	rep stos %eax,%es:(%edi)
	int isKernPanic = 0;
  80017d:	c7 85 6c ff ff ff 00 	movl   $0x0,-0x94(%ebp)
  800184:	00 00 00 
	sys_utilities(isKernPanicCmd, (uint32)(&isKernPanic));
  800187:	8d 85 6c ff ff ff    	lea    -0x94(%ebp),%eax
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	50                   	push   %eax
  800191:	8d 85 70 ff ff ff    	lea    -0x90(%ebp),%eax
  800197:	50                   	push   %eax
  800198:	e8 1a 18 00 00       	call   8019b7 <sys_utilities>
  80019d:	83 c4 10             	add    $0x10,%esp
	if (gettst() != 0 || isKernPanic)
  8001a0:	e8 34 17 00 00       	call   8018d9 <gettst>
  8001a5:	85 c0                	test   %eax,%eax
  8001a7:	75 0a                	jne    8001b3 <_main+0x17b>
  8001a9:	8b 85 6c ff ff ff    	mov    -0x94(%ebp),%eax
  8001af:	85 c0                	test   %eax,%eax
  8001b1:	74 14                	je     8001c7 <_main+0x18f>
		cprintf_colored(TEXT_TESTERR_CLR, "\n%~PART I... Failed.\n");
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	68 0e 20 80 00       	push   $0x80200e
  8001bb:	6a 0c                	push   $0xc
  8001bd:	e8 56 04 00 00       	call   800618 <cprintf_colored>
  8001c2:	83 c4 10             	add    $0x10,%esp
  8001c5:	eb 16                	jmp    8001dd <_main+0x1a5>
	else
	{
		cprintf_colored(TEXT_green, "\n%~PART I... completed successfully\n\n");
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	68 24 20 80 00       	push   $0x802024
  8001cf:	6a 02                	push   $0x2
  8001d1:	e8 42 04 00 00       	call   800618 <cprintf_colored>
  8001d6:	83 c4 10             	add    $0x10,%esp
		eval += 70;
  8001d9:	83 45 e4 46          	addl   $0x46,-0x1c(%ebp)
	}

	cprintf_colored(TEXT_cyan, "%~PART II: PLACEMENT: Test the Invalid Access to a NON-EXIST page in Page File, Stack & Heap: [30%]\n");
  8001dd:	83 ec 08             	sub    $0x8,%esp
  8001e0:	68 4c 20 80 00       	push   $0x80204c
  8001e5:	6a 03                	push   $0x3
  8001e7:	e8 2c 04 00 00       	call   800618 <cprintf_colored>
  8001ec:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan, "%~=================================================================================================\n");
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	68 b4 20 80 00       	push   $0x8020b4
  8001f7:	6a 03                	push   $0x3
  8001f9:	e8 1a 04 00 00       	call   800618 <cprintf_colored>
  8001fe:	83 c4 10             	add    $0x10,%esp

	rsttst();
  800201:	e8 59 16 00 00       	call   80185f <rsttst>
	int ID4 = sys_create_env("tia_slave4", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800206:	a1 20 30 80 00       	mov    0x803020,%eax
  80020b:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  800211:	a1 20 30 80 00       	mov    0x803020,%eax
  800216:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  80021c:	a1 20 30 80 00       	mov    0x803020,%eax
  800221:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800227:	51                   	push   %ecx
  800228:	52                   	push   %edx
  800229:	50                   	push   %eax
  80022a:	68 19 21 80 00       	push   $0x802119
  80022f:	e8 15 15 00 00       	call   801749 <sys_create_env>
  800234:	83 c4 10             	add    $0x10,%esp
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	sys_run_env(ID4);
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	ff 75 d4             	pushl  -0x2c(%ebp)
  800240:	e8 22 15 00 00       	call   801767 <sys_run_env>
  800245:	83 c4 10             	add    $0x10,%esp

	env_sleep(10000);
  800248:	83 ec 0c             	sub    $0xc,%esp
  80024b:	68 10 27 00 00       	push   $0x2710
  800250:	e8 ee 17 00 00       	call   801a43 <env_sleep>
  800255:	83 c4 10             	add    $0x10,%esp

	if (gettst() != 1)
  800258:	e8 7c 16 00 00       	call   8018d9 <gettst>
  80025d:	83 f8 01             	cmp    $0x1,%eax
  800260:	74 14                	je     800276 <_main+0x23e>
		cprintf_colored(TEXT_TESTERR_CLR, "\n%~PART II... Failed.\n");
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	68 24 21 80 00       	push   $0x802124
  80026a:	6a 0c                	push   $0xc
  80026c:	e8 a7 03 00 00       	call   800618 <cprintf_colored>
  800271:	83 c4 10             	add    $0x10,%esp
  800274:	eb 16                	jmp    80028c <_main+0x254>
	else
	{
		cprintf_colored(TEXT_green, "\n%~PART II... completed successfully\n\n");
  800276:	83 ec 08             	sub    $0x8,%esp
  800279:	68 3c 21 80 00       	push   $0x80213c
  80027e:	6a 02                	push   $0x2
  800280:	e8 93 03 00 00       	call   800618 <cprintf_colored>
  800285:	83 c4 10             	add    $0x10,%esp
		eval += 30;
  800288:	83 45 e4 1e          	addl   $0x1e,-0x1c(%ebp)
	}
	cprintf_colored(TEXT_light_green, "%~\ntest invalid access completed. Eval = %d%\n\n", eval);
  80028c:	83 ec 04             	sub    $0x4,%esp
  80028f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800292:	68 64 21 80 00       	push   $0x802164
  800297:	6a 0a                	push   $0xa
  800299:	e8 7a 03 00 00       	call   800618 <cprintf_colored>
  80029e:	83 c4 10             	add    $0x10,%esp

}
  8002a1:	90                   	nop
  8002a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a5:	5b                   	pop    %ebx
  8002a6:	5e                   	pop    %esi
  8002a7:	5f                   	pop    %edi
  8002a8:	5d                   	pop    %ebp
  8002a9:	c3                   	ret    

008002aa <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002aa:	55                   	push   %ebp
  8002ab:	89 e5                	mov    %esp,%ebp
  8002ad:	57                   	push   %edi
  8002ae:	56                   	push   %esi
  8002af:	53                   	push   %ebx
  8002b0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002b6:	e8 fc 14 00 00       	call   8017b7 <sys_getenvindex>
  8002bb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002be:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002c1:	89 d0                	mov    %edx,%eax
  8002c3:	c1 e0 03             	shl    $0x3,%eax
  8002c6:	01 d0                	add    %edx,%eax
  8002c8:	c1 e0 07             	shl    $0x7,%eax
  8002cb:	01 d0                	add    %edx,%eax
  8002cd:	c1 e0 02             	shl    $0x2,%eax
  8002d0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002d5:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002da:	a1 20 30 80 00       	mov    0x803020,%eax
  8002df:	8a 40 18             	mov    0x18(%eax),%al
  8002e2:	84 c0                	test   %al,%al
  8002e4:	74 0d                	je     8002f3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002eb:	83 c0 18             	add    $0x18,%eax
  8002ee:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002f7:	7e 0a                	jle    800303 <libmain+0x59>
		binaryname = argv[0];
  8002f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002fc:	8b 00                	mov    (%eax),%eax
  8002fe:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	ff 75 0c             	pushl  0xc(%ebp)
  800309:	ff 75 08             	pushl  0x8(%ebp)
  80030c:	e8 27 fd ff ff       	call   800038 <_main>
  800311:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800314:	a1 00 30 80 00       	mov    0x803000,%eax
  800319:	85 c0                	test   %eax,%eax
  80031b:	0f 84 b8 01 00 00    	je     8004d9 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800321:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800327:	bb 34 23 80 00       	mov    $0x802334,%ebx
  80032c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800331:	89 c7                	mov    %eax,%edi
  800333:	89 de                	mov    %ebx,%esi
  800335:	89 d1                	mov    %edx,%ecx
  800337:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800339:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80033f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800344:	b0 00                	mov    $0x0,%al
  800346:	89 d7                	mov    %edx,%edi
  800348:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80034a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800351:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800354:	83 ec 08             	sub    $0x8,%esp
  800357:	50                   	push   %eax
  800358:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80035e:	50                   	push   %eax
  80035f:	e8 53 16 00 00       	call   8019b7 <sys_utilities>
  800364:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800367:	e8 d3 11 00 00       	call   80153f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80036c:	83 ec 0c             	sub    $0xc,%esp
  80036f:	68 10 22 80 00       	push   $0x802210
  800374:	e8 72 02 00 00       	call   8005eb <cprintf>
  800379:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80037c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80037f:	85 c0                	test   %eax,%eax
  800381:	74 58                	je     8003db <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800383:	e8 4d 16 00 00       	call   8019d5 <sys_get_optimal_num_faults>
  800388:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80038b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800391:	bb 98 23 80 00       	mov    $0x802398,%ebx
  800396:	ba 11 00 00 00       	mov    $0x11,%edx
  80039b:	89 c7                	mov    %eax,%edi
  80039d:	89 de                	mov    %ebx,%esi
  80039f:	89 d1                	mov    %edx,%ecx
  8003a1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003a3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003a6:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003ab:	b0 00                	mov    $0x0,%al
  8003ad:	89 d7                	mov    %edx,%edi
  8003af:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003b1:	83 ec 08             	sub    $0x8,%esp
  8003b4:	ff 75 dc             	pushl  -0x24(%ebp)
  8003b7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003bd:	50                   	push   %eax
  8003be:	e8 f4 15 00 00       	call   8019b7 <sys_utilities>
  8003c3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003c6:	83 ec 08             	sub    $0x8,%esp
  8003c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8003cc:	68 38 22 80 00       	push   $0x802238
  8003d1:	e8 15 02 00 00       	call   8005eb <cprintf>
  8003d6:	83 c4 10             	add    $0x10,%esp
  8003d9:	eb 59                	jmp    800434 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003db:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e0:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003eb:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003f1:	83 ec 04             	sub    $0x4,%esp
  8003f4:	52                   	push   %edx
  8003f5:	50                   	push   %eax
  8003f6:	68 5c 22 80 00       	push   $0x80225c
  8003fb:	e8 eb 01 00 00       	call   8005eb <cprintf>
  800400:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800403:	a1 20 30 80 00       	mov    0x803020,%eax
  800408:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80040e:	a1 20 30 80 00       	mov    0x803020,%eax
  800413:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800419:	a1 20 30 80 00       	mov    0x803020,%eax
  80041e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800424:	51                   	push   %ecx
  800425:	52                   	push   %edx
  800426:	50                   	push   %eax
  800427:	68 84 22 80 00       	push   $0x802284
  80042c:	e8 ba 01 00 00       	call   8005eb <cprintf>
  800431:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800434:	a1 20 30 80 00       	mov    0x803020,%eax
  800439:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80043f:	83 ec 08             	sub    $0x8,%esp
  800442:	50                   	push   %eax
  800443:	68 dc 22 80 00       	push   $0x8022dc
  800448:	e8 9e 01 00 00       	call   8005eb <cprintf>
  80044d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800450:	83 ec 0c             	sub    $0xc,%esp
  800453:	68 f0 22 80 00       	push   $0x8022f0
  800458:	e8 8e 01 00 00       	call   8005eb <cprintf>
  80045d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800460:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800467:	eb 29                	jmp    800492 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800469:	a1 20 30 80 00       	mov    0x803020,%eax
  80046e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800471:	81 c2 74 04 00 00    	add    $0x474,%edx
  800477:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80047b:	83 ec 04             	sub    $0x4,%esp
  80047e:	50                   	push   %eax
  80047f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800482:	68 07 23 80 00       	push   $0x802307
  800487:	e8 5f 01 00 00       	call   8005eb <cprintf>
  80048c:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80048f:	ff 45 e4             	incl   -0x1c(%ebp)
  800492:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800496:	7e d1                	jle    800469 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800498:	83 ec 0c             	sub    $0xc,%esp
  80049b:	68 16 23 80 00       	push   $0x802316
  8004a0:	e8 46 01 00 00       	call   8005eb <cprintf>
  8004a5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ad:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004b3:	83 ec 08             	sub    $0x8,%esp
  8004b6:	50                   	push   %eax
  8004b7:	68 1a 23 80 00       	push   $0x80231a
  8004bc:	e8 2a 01 00 00       	call   8005eb <cprintf>
  8004c1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004c4:	83 ec 0c             	sub    $0xc,%esp
  8004c7:	68 10 22 80 00       	push   $0x802210
  8004cc:	e8 1a 01 00 00       	call   8005eb <cprintf>
  8004d1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004d4:	e8 80 10 00 00       	call   801559 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004d9:	e8 1f 00 00 00       	call   8004fd <exit>
}
  8004de:	90                   	nop
  8004df:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004e2:	5b                   	pop    %ebx
  8004e3:	5e                   	pop    %esi
  8004e4:	5f                   	pop    %edi
  8004e5:	5d                   	pop    %ebp
  8004e6:	c3                   	ret    

008004e7 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004e7:	55                   	push   %ebp
  8004e8:	89 e5                	mov    %esp,%ebp
  8004ea:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004ed:	83 ec 0c             	sub    $0xc,%esp
  8004f0:	6a 00                	push   $0x0
  8004f2:	e8 8c 12 00 00       	call   801783 <sys_destroy_env>
  8004f7:	83 c4 10             	add    $0x10,%esp
}
  8004fa:	90                   	nop
  8004fb:	c9                   	leave  
  8004fc:	c3                   	ret    

008004fd <exit>:

void
exit(void)
{
  8004fd:	55                   	push   %ebp
  8004fe:	89 e5                	mov    %esp,%ebp
  800500:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800503:	e8 e1 12 00 00       	call   8017e9 <sys_exit_env>
}
  800508:	90                   	nop
  800509:	c9                   	leave  
  80050a:	c3                   	ret    

0080050b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80050b:	55                   	push   %ebp
  80050c:	89 e5                	mov    %esp,%ebp
  80050e:	53                   	push   %ebx
  80050f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800512:	8b 45 0c             	mov    0xc(%ebp),%eax
  800515:	8b 00                	mov    (%eax),%eax
  800517:	8d 48 01             	lea    0x1(%eax),%ecx
  80051a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80051d:	89 0a                	mov    %ecx,(%edx)
  80051f:	8b 55 08             	mov    0x8(%ebp),%edx
  800522:	88 d1                	mov    %dl,%cl
  800524:	8b 55 0c             	mov    0xc(%ebp),%edx
  800527:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80052b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80052e:	8b 00                	mov    (%eax),%eax
  800530:	3d ff 00 00 00       	cmp    $0xff,%eax
  800535:	75 30                	jne    800567 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800537:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  80053d:	a0 40 30 80 00       	mov    0x803040,%al
  800542:	0f b6 c0             	movzbl %al,%eax
  800545:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800548:	8b 09                	mov    (%ecx),%ecx
  80054a:	89 cb                	mov    %ecx,%ebx
  80054c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80054f:	83 c1 08             	add    $0x8,%ecx
  800552:	52                   	push   %edx
  800553:	50                   	push   %eax
  800554:	53                   	push   %ebx
  800555:	51                   	push   %ecx
  800556:	e8 a0 0f 00 00       	call   8014fb <sys_cputs>
  80055b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80055e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800561:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800567:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056a:	8b 40 04             	mov    0x4(%eax),%eax
  80056d:	8d 50 01             	lea    0x1(%eax),%edx
  800570:	8b 45 0c             	mov    0xc(%ebp),%eax
  800573:	89 50 04             	mov    %edx,0x4(%eax)
}
  800576:	90                   	nop
  800577:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80057a:	c9                   	leave  
  80057b:	c3                   	ret    

0080057c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80057c:	55                   	push   %ebp
  80057d:	89 e5                	mov    %esp,%ebp
  80057f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800585:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80058c:	00 00 00 
	b.cnt = 0;
  80058f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800596:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800599:	ff 75 0c             	pushl  0xc(%ebp)
  80059c:	ff 75 08             	pushl  0x8(%ebp)
  80059f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005a5:	50                   	push   %eax
  8005a6:	68 0b 05 80 00       	push   $0x80050b
  8005ab:	e8 5a 02 00 00       	call   80080a <vprintfmt>
  8005b0:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005b3:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8005b9:	a0 40 30 80 00       	mov    0x803040,%al
  8005be:	0f b6 c0             	movzbl %al,%eax
  8005c1:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005c7:	52                   	push   %edx
  8005c8:	50                   	push   %eax
  8005c9:	51                   	push   %ecx
  8005ca:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005d0:	83 c0 08             	add    $0x8,%eax
  8005d3:	50                   	push   %eax
  8005d4:	e8 22 0f 00 00       	call   8014fb <sys_cputs>
  8005d9:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005dc:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005e3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005e9:	c9                   	leave  
  8005ea:	c3                   	ret    

008005eb <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005eb:	55                   	push   %ebp
  8005ec:	89 e5                	mov    %esp,%ebp
  8005ee:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005f1:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8005f8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800601:	83 ec 08             	sub    $0x8,%esp
  800604:	ff 75 f4             	pushl  -0xc(%ebp)
  800607:	50                   	push   %eax
  800608:	e8 6f ff ff ff       	call   80057c <vcprintf>
  80060d:	83 c4 10             	add    $0x10,%esp
  800610:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800613:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800616:	c9                   	leave  
  800617:	c3                   	ret    

00800618 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800618:	55                   	push   %ebp
  800619:	89 e5                	mov    %esp,%ebp
  80061b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80061e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800625:	8b 45 08             	mov    0x8(%ebp),%eax
  800628:	c1 e0 08             	shl    $0x8,%eax
  80062b:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  800630:	8d 45 0c             	lea    0xc(%ebp),%eax
  800633:	83 c0 04             	add    $0x4,%eax
  800636:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800639:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063c:	83 ec 08             	sub    $0x8,%esp
  80063f:	ff 75 f4             	pushl  -0xc(%ebp)
  800642:	50                   	push   %eax
  800643:	e8 34 ff ff ff       	call   80057c <vcprintf>
  800648:	83 c4 10             	add    $0x10,%esp
  80064b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80064e:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800655:	07 00 00 

	return cnt;
  800658:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80065b:	c9                   	leave  
  80065c:	c3                   	ret    

0080065d <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80065d:	55                   	push   %ebp
  80065e:	89 e5                	mov    %esp,%ebp
  800660:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800663:	e8 d7 0e 00 00       	call   80153f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800668:	8d 45 0c             	lea    0xc(%ebp),%eax
  80066b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80066e:	8b 45 08             	mov    0x8(%ebp),%eax
  800671:	83 ec 08             	sub    $0x8,%esp
  800674:	ff 75 f4             	pushl  -0xc(%ebp)
  800677:	50                   	push   %eax
  800678:	e8 ff fe ff ff       	call   80057c <vcprintf>
  80067d:	83 c4 10             	add    $0x10,%esp
  800680:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800683:	e8 d1 0e 00 00       	call   801559 <sys_unlock_cons>
	return cnt;
  800688:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80068b:	c9                   	leave  
  80068c:	c3                   	ret    

0080068d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80068d:	55                   	push   %ebp
  80068e:	89 e5                	mov    %esp,%ebp
  800690:	53                   	push   %ebx
  800691:	83 ec 14             	sub    $0x14,%esp
  800694:	8b 45 10             	mov    0x10(%ebp),%eax
  800697:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80069a:	8b 45 14             	mov    0x14(%ebp),%eax
  80069d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006a0:	8b 45 18             	mov    0x18(%ebp),%eax
  8006a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8006a8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006ab:	77 55                	ja     800702 <printnum+0x75>
  8006ad:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006b0:	72 05                	jb     8006b7 <printnum+0x2a>
  8006b2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006b5:	77 4b                	ja     800702 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006b7:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006ba:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006bd:	8b 45 18             	mov    0x18(%ebp),%eax
  8006c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8006c5:	52                   	push   %edx
  8006c6:	50                   	push   %eax
  8006c7:	ff 75 f4             	pushl  -0xc(%ebp)
  8006ca:	ff 75 f0             	pushl  -0x10(%ebp)
  8006cd:	e8 1e 16 00 00       	call   801cf0 <__udivdi3>
  8006d2:	83 c4 10             	add    $0x10,%esp
  8006d5:	83 ec 04             	sub    $0x4,%esp
  8006d8:	ff 75 20             	pushl  0x20(%ebp)
  8006db:	53                   	push   %ebx
  8006dc:	ff 75 18             	pushl  0x18(%ebp)
  8006df:	52                   	push   %edx
  8006e0:	50                   	push   %eax
  8006e1:	ff 75 0c             	pushl  0xc(%ebp)
  8006e4:	ff 75 08             	pushl  0x8(%ebp)
  8006e7:	e8 a1 ff ff ff       	call   80068d <printnum>
  8006ec:	83 c4 20             	add    $0x20,%esp
  8006ef:	eb 1a                	jmp    80070b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006f1:	83 ec 08             	sub    $0x8,%esp
  8006f4:	ff 75 0c             	pushl  0xc(%ebp)
  8006f7:	ff 75 20             	pushl  0x20(%ebp)
  8006fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fd:	ff d0                	call   *%eax
  8006ff:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800702:	ff 4d 1c             	decl   0x1c(%ebp)
  800705:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800709:	7f e6                	jg     8006f1 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80070b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80070e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800713:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800716:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800719:	53                   	push   %ebx
  80071a:	51                   	push   %ecx
  80071b:	52                   	push   %edx
  80071c:	50                   	push   %eax
  80071d:	e8 de 16 00 00       	call   801e00 <__umoddi3>
  800722:	83 c4 10             	add    $0x10,%esp
  800725:	05 14 26 80 00       	add    $0x802614,%eax
  80072a:	8a 00                	mov    (%eax),%al
  80072c:	0f be c0             	movsbl %al,%eax
  80072f:	83 ec 08             	sub    $0x8,%esp
  800732:	ff 75 0c             	pushl  0xc(%ebp)
  800735:	50                   	push   %eax
  800736:	8b 45 08             	mov    0x8(%ebp),%eax
  800739:	ff d0                	call   *%eax
  80073b:	83 c4 10             	add    $0x10,%esp
}
  80073e:	90                   	nop
  80073f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800742:	c9                   	leave  
  800743:	c3                   	ret    

00800744 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800744:	55                   	push   %ebp
  800745:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800747:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80074b:	7e 1c                	jle    800769 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80074d:	8b 45 08             	mov    0x8(%ebp),%eax
  800750:	8b 00                	mov    (%eax),%eax
  800752:	8d 50 08             	lea    0x8(%eax),%edx
  800755:	8b 45 08             	mov    0x8(%ebp),%eax
  800758:	89 10                	mov    %edx,(%eax)
  80075a:	8b 45 08             	mov    0x8(%ebp),%eax
  80075d:	8b 00                	mov    (%eax),%eax
  80075f:	83 e8 08             	sub    $0x8,%eax
  800762:	8b 50 04             	mov    0x4(%eax),%edx
  800765:	8b 00                	mov    (%eax),%eax
  800767:	eb 40                	jmp    8007a9 <getuint+0x65>
	else if (lflag)
  800769:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80076d:	74 1e                	je     80078d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80076f:	8b 45 08             	mov    0x8(%ebp),%eax
  800772:	8b 00                	mov    (%eax),%eax
  800774:	8d 50 04             	lea    0x4(%eax),%edx
  800777:	8b 45 08             	mov    0x8(%ebp),%eax
  80077a:	89 10                	mov    %edx,(%eax)
  80077c:	8b 45 08             	mov    0x8(%ebp),%eax
  80077f:	8b 00                	mov    (%eax),%eax
  800781:	83 e8 04             	sub    $0x4,%eax
  800784:	8b 00                	mov    (%eax),%eax
  800786:	ba 00 00 00 00       	mov    $0x0,%edx
  80078b:	eb 1c                	jmp    8007a9 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80078d:	8b 45 08             	mov    0x8(%ebp),%eax
  800790:	8b 00                	mov    (%eax),%eax
  800792:	8d 50 04             	lea    0x4(%eax),%edx
  800795:	8b 45 08             	mov    0x8(%ebp),%eax
  800798:	89 10                	mov    %edx,(%eax)
  80079a:	8b 45 08             	mov    0x8(%ebp),%eax
  80079d:	8b 00                	mov    (%eax),%eax
  80079f:	83 e8 04             	sub    $0x4,%eax
  8007a2:	8b 00                	mov    (%eax),%eax
  8007a4:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007a9:	5d                   	pop    %ebp
  8007aa:	c3                   	ret    

008007ab <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007ab:	55                   	push   %ebp
  8007ac:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007ae:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007b2:	7e 1c                	jle    8007d0 <getint+0x25>
		return va_arg(*ap, long long);
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	8b 00                	mov    (%eax),%eax
  8007b9:	8d 50 08             	lea    0x8(%eax),%edx
  8007bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bf:	89 10                	mov    %edx,(%eax)
  8007c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c4:	8b 00                	mov    (%eax),%eax
  8007c6:	83 e8 08             	sub    $0x8,%eax
  8007c9:	8b 50 04             	mov    0x4(%eax),%edx
  8007cc:	8b 00                	mov    (%eax),%eax
  8007ce:	eb 38                	jmp    800808 <getint+0x5d>
	else if (lflag)
  8007d0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007d4:	74 1a                	je     8007f0 <getint+0x45>
		return va_arg(*ap, long);
  8007d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d9:	8b 00                	mov    (%eax),%eax
  8007db:	8d 50 04             	lea    0x4(%eax),%edx
  8007de:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e1:	89 10                	mov    %edx,(%eax)
  8007e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e6:	8b 00                	mov    (%eax),%eax
  8007e8:	83 e8 04             	sub    $0x4,%eax
  8007eb:	8b 00                	mov    (%eax),%eax
  8007ed:	99                   	cltd   
  8007ee:	eb 18                	jmp    800808 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f3:	8b 00                	mov    (%eax),%eax
  8007f5:	8d 50 04             	lea    0x4(%eax),%edx
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	89 10                	mov    %edx,(%eax)
  8007fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800800:	8b 00                	mov    (%eax),%eax
  800802:	83 e8 04             	sub    $0x4,%eax
  800805:	8b 00                	mov    (%eax),%eax
  800807:	99                   	cltd   
}
  800808:	5d                   	pop    %ebp
  800809:	c3                   	ret    

0080080a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80080a:	55                   	push   %ebp
  80080b:	89 e5                	mov    %esp,%ebp
  80080d:	56                   	push   %esi
  80080e:	53                   	push   %ebx
  80080f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800812:	eb 17                	jmp    80082b <vprintfmt+0x21>
			if (ch == '\0')
  800814:	85 db                	test   %ebx,%ebx
  800816:	0f 84 c1 03 00 00    	je     800bdd <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80081c:	83 ec 08             	sub    $0x8,%esp
  80081f:	ff 75 0c             	pushl  0xc(%ebp)
  800822:	53                   	push   %ebx
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	ff d0                	call   *%eax
  800828:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80082b:	8b 45 10             	mov    0x10(%ebp),%eax
  80082e:	8d 50 01             	lea    0x1(%eax),%edx
  800831:	89 55 10             	mov    %edx,0x10(%ebp)
  800834:	8a 00                	mov    (%eax),%al
  800836:	0f b6 d8             	movzbl %al,%ebx
  800839:	83 fb 25             	cmp    $0x25,%ebx
  80083c:	75 d6                	jne    800814 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80083e:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800842:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800849:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800850:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800857:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80085e:	8b 45 10             	mov    0x10(%ebp),%eax
  800861:	8d 50 01             	lea    0x1(%eax),%edx
  800864:	89 55 10             	mov    %edx,0x10(%ebp)
  800867:	8a 00                	mov    (%eax),%al
  800869:	0f b6 d8             	movzbl %al,%ebx
  80086c:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80086f:	83 f8 5b             	cmp    $0x5b,%eax
  800872:	0f 87 3d 03 00 00    	ja     800bb5 <vprintfmt+0x3ab>
  800878:	8b 04 85 38 26 80 00 	mov    0x802638(,%eax,4),%eax
  80087f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800881:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800885:	eb d7                	jmp    80085e <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800887:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80088b:	eb d1                	jmp    80085e <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80088d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800894:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800897:	89 d0                	mov    %edx,%eax
  800899:	c1 e0 02             	shl    $0x2,%eax
  80089c:	01 d0                	add    %edx,%eax
  80089e:	01 c0                	add    %eax,%eax
  8008a0:	01 d8                	add    %ebx,%eax
  8008a2:	83 e8 30             	sub    $0x30,%eax
  8008a5:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ab:	8a 00                	mov    (%eax),%al
  8008ad:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008b0:	83 fb 2f             	cmp    $0x2f,%ebx
  8008b3:	7e 3e                	jle    8008f3 <vprintfmt+0xe9>
  8008b5:	83 fb 39             	cmp    $0x39,%ebx
  8008b8:	7f 39                	jg     8008f3 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008ba:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008bd:	eb d5                	jmp    800894 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c2:	83 c0 04             	add    $0x4,%eax
  8008c5:	89 45 14             	mov    %eax,0x14(%ebp)
  8008c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8008cb:	83 e8 04             	sub    $0x4,%eax
  8008ce:	8b 00                	mov    (%eax),%eax
  8008d0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008d3:	eb 1f                	jmp    8008f4 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d9:	79 83                	jns    80085e <vprintfmt+0x54>
				width = 0;
  8008db:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008e2:	e9 77 ff ff ff       	jmp    80085e <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008e7:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008ee:	e9 6b ff ff ff       	jmp    80085e <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008f3:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008f8:	0f 89 60 ff ff ff    	jns    80085e <vprintfmt+0x54>
				width = precision, precision = -1;
  8008fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800901:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800904:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80090b:	e9 4e ff ff ff       	jmp    80085e <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800910:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800913:	e9 46 ff ff ff       	jmp    80085e <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800918:	8b 45 14             	mov    0x14(%ebp),%eax
  80091b:	83 c0 04             	add    $0x4,%eax
  80091e:	89 45 14             	mov    %eax,0x14(%ebp)
  800921:	8b 45 14             	mov    0x14(%ebp),%eax
  800924:	83 e8 04             	sub    $0x4,%eax
  800927:	8b 00                	mov    (%eax),%eax
  800929:	83 ec 08             	sub    $0x8,%esp
  80092c:	ff 75 0c             	pushl  0xc(%ebp)
  80092f:	50                   	push   %eax
  800930:	8b 45 08             	mov    0x8(%ebp),%eax
  800933:	ff d0                	call   *%eax
  800935:	83 c4 10             	add    $0x10,%esp
			break;
  800938:	e9 9b 02 00 00       	jmp    800bd8 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80093d:	8b 45 14             	mov    0x14(%ebp),%eax
  800940:	83 c0 04             	add    $0x4,%eax
  800943:	89 45 14             	mov    %eax,0x14(%ebp)
  800946:	8b 45 14             	mov    0x14(%ebp),%eax
  800949:	83 e8 04             	sub    $0x4,%eax
  80094c:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80094e:	85 db                	test   %ebx,%ebx
  800950:	79 02                	jns    800954 <vprintfmt+0x14a>
				err = -err;
  800952:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800954:	83 fb 64             	cmp    $0x64,%ebx
  800957:	7f 0b                	jg     800964 <vprintfmt+0x15a>
  800959:	8b 34 9d 80 24 80 00 	mov    0x802480(,%ebx,4),%esi
  800960:	85 f6                	test   %esi,%esi
  800962:	75 19                	jne    80097d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800964:	53                   	push   %ebx
  800965:	68 25 26 80 00       	push   $0x802625
  80096a:	ff 75 0c             	pushl  0xc(%ebp)
  80096d:	ff 75 08             	pushl  0x8(%ebp)
  800970:	e8 70 02 00 00       	call   800be5 <printfmt>
  800975:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800978:	e9 5b 02 00 00       	jmp    800bd8 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80097d:	56                   	push   %esi
  80097e:	68 2e 26 80 00       	push   $0x80262e
  800983:	ff 75 0c             	pushl  0xc(%ebp)
  800986:	ff 75 08             	pushl  0x8(%ebp)
  800989:	e8 57 02 00 00       	call   800be5 <printfmt>
  80098e:	83 c4 10             	add    $0x10,%esp
			break;
  800991:	e9 42 02 00 00       	jmp    800bd8 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800996:	8b 45 14             	mov    0x14(%ebp),%eax
  800999:	83 c0 04             	add    $0x4,%eax
  80099c:	89 45 14             	mov    %eax,0x14(%ebp)
  80099f:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a2:	83 e8 04             	sub    $0x4,%eax
  8009a5:	8b 30                	mov    (%eax),%esi
  8009a7:	85 f6                	test   %esi,%esi
  8009a9:	75 05                	jne    8009b0 <vprintfmt+0x1a6>
				p = "(null)";
  8009ab:	be 31 26 80 00       	mov    $0x802631,%esi
			if (width > 0 && padc != '-')
  8009b0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009b4:	7e 6d                	jle    800a23 <vprintfmt+0x219>
  8009b6:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009ba:	74 67                	je     800a23 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009bf:	83 ec 08             	sub    $0x8,%esp
  8009c2:	50                   	push   %eax
  8009c3:	56                   	push   %esi
  8009c4:	e8 1e 03 00 00       	call   800ce7 <strnlen>
  8009c9:	83 c4 10             	add    $0x10,%esp
  8009cc:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009cf:	eb 16                	jmp    8009e7 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009d1:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009d5:	83 ec 08             	sub    $0x8,%esp
  8009d8:	ff 75 0c             	pushl  0xc(%ebp)
  8009db:	50                   	push   %eax
  8009dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009df:	ff d0                	call   *%eax
  8009e1:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009e4:	ff 4d e4             	decl   -0x1c(%ebp)
  8009e7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009eb:	7f e4                	jg     8009d1 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009ed:	eb 34                	jmp    800a23 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009ef:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009f3:	74 1c                	je     800a11 <vprintfmt+0x207>
  8009f5:	83 fb 1f             	cmp    $0x1f,%ebx
  8009f8:	7e 05                	jle    8009ff <vprintfmt+0x1f5>
  8009fa:	83 fb 7e             	cmp    $0x7e,%ebx
  8009fd:	7e 12                	jle    800a11 <vprintfmt+0x207>
					putch('?', putdat);
  8009ff:	83 ec 08             	sub    $0x8,%esp
  800a02:	ff 75 0c             	pushl  0xc(%ebp)
  800a05:	6a 3f                	push   $0x3f
  800a07:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0a:	ff d0                	call   *%eax
  800a0c:	83 c4 10             	add    $0x10,%esp
  800a0f:	eb 0f                	jmp    800a20 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a11:	83 ec 08             	sub    $0x8,%esp
  800a14:	ff 75 0c             	pushl  0xc(%ebp)
  800a17:	53                   	push   %ebx
  800a18:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1b:	ff d0                	call   *%eax
  800a1d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a20:	ff 4d e4             	decl   -0x1c(%ebp)
  800a23:	89 f0                	mov    %esi,%eax
  800a25:	8d 70 01             	lea    0x1(%eax),%esi
  800a28:	8a 00                	mov    (%eax),%al
  800a2a:	0f be d8             	movsbl %al,%ebx
  800a2d:	85 db                	test   %ebx,%ebx
  800a2f:	74 24                	je     800a55 <vprintfmt+0x24b>
  800a31:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a35:	78 b8                	js     8009ef <vprintfmt+0x1e5>
  800a37:	ff 4d e0             	decl   -0x20(%ebp)
  800a3a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a3e:	79 af                	jns    8009ef <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a40:	eb 13                	jmp    800a55 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a42:	83 ec 08             	sub    $0x8,%esp
  800a45:	ff 75 0c             	pushl  0xc(%ebp)
  800a48:	6a 20                	push   $0x20
  800a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4d:	ff d0                	call   *%eax
  800a4f:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a52:	ff 4d e4             	decl   -0x1c(%ebp)
  800a55:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a59:	7f e7                	jg     800a42 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a5b:	e9 78 01 00 00       	jmp    800bd8 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a60:	83 ec 08             	sub    $0x8,%esp
  800a63:	ff 75 e8             	pushl  -0x18(%ebp)
  800a66:	8d 45 14             	lea    0x14(%ebp),%eax
  800a69:	50                   	push   %eax
  800a6a:	e8 3c fd ff ff       	call   8007ab <getint>
  800a6f:	83 c4 10             	add    $0x10,%esp
  800a72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a75:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a7e:	85 d2                	test   %edx,%edx
  800a80:	79 23                	jns    800aa5 <vprintfmt+0x29b>
				putch('-', putdat);
  800a82:	83 ec 08             	sub    $0x8,%esp
  800a85:	ff 75 0c             	pushl  0xc(%ebp)
  800a88:	6a 2d                	push   $0x2d
  800a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8d:	ff d0                	call   *%eax
  800a8f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a98:	f7 d8                	neg    %eax
  800a9a:	83 d2 00             	adc    $0x0,%edx
  800a9d:	f7 da                	neg    %edx
  800a9f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aa2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800aa5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800aac:	e9 bc 00 00 00       	jmp    800b6d <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ab1:	83 ec 08             	sub    $0x8,%esp
  800ab4:	ff 75 e8             	pushl  -0x18(%ebp)
  800ab7:	8d 45 14             	lea    0x14(%ebp),%eax
  800aba:	50                   	push   %eax
  800abb:	e8 84 fc ff ff       	call   800744 <getuint>
  800ac0:	83 c4 10             	add    $0x10,%esp
  800ac3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ac6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ac9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ad0:	e9 98 00 00 00       	jmp    800b6d <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ad5:	83 ec 08             	sub    $0x8,%esp
  800ad8:	ff 75 0c             	pushl  0xc(%ebp)
  800adb:	6a 58                	push   $0x58
  800add:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae0:	ff d0                	call   *%eax
  800ae2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ae5:	83 ec 08             	sub    $0x8,%esp
  800ae8:	ff 75 0c             	pushl  0xc(%ebp)
  800aeb:	6a 58                	push   $0x58
  800aed:	8b 45 08             	mov    0x8(%ebp),%eax
  800af0:	ff d0                	call   *%eax
  800af2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800af5:	83 ec 08             	sub    $0x8,%esp
  800af8:	ff 75 0c             	pushl  0xc(%ebp)
  800afb:	6a 58                	push   $0x58
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	ff d0                	call   *%eax
  800b02:	83 c4 10             	add    $0x10,%esp
			break;
  800b05:	e9 ce 00 00 00       	jmp    800bd8 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b0a:	83 ec 08             	sub    $0x8,%esp
  800b0d:	ff 75 0c             	pushl  0xc(%ebp)
  800b10:	6a 30                	push   $0x30
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	ff d0                	call   *%eax
  800b17:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b1a:	83 ec 08             	sub    $0x8,%esp
  800b1d:	ff 75 0c             	pushl  0xc(%ebp)
  800b20:	6a 78                	push   $0x78
  800b22:	8b 45 08             	mov    0x8(%ebp),%eax
  800b25:	ff d0                	call   *%eax
  800b27:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2d:	83 c0 04             	add    $0x4,%eax
  800b30:	89 45 14             	mov    %eax,0x14(%ebp)
  800b33:	8b 45 14             	mov    0x14(%ebp),%eax
  800b36:	83 e8 04             	sub    $0x4,%eax
  800b39:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b3e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b45:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b4c:	eb 1f                	jmp    800b6d <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b4e:	83 ec 08             	sub    $0x8,%esp
  800b51:	ff 75 e8             	pushl  -0x18(%ebp)
  800b54:	8d 45 14             	lea    0x14(%ebp),%eax
  800b57:	50                   	push   %eax
  800b58:	e8 e7 fb ff ff       	call   800744 <getuint>
  800b5d:	83 c4 10             	add    $0x10,%esp
  800b60:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b63:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b66:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b6d:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b74:	83 ec 04             	sub    $0x4,%esp
  800b77:	52                   	push   %edx
  800b78:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b7b:	50                   	push   %eax
  800b7c:	ff 75 f4             	pushl  -0xc(%ebp)
  800b7f:	ff 75 f0             	pushl  -0x10(%ebp)
  800b82:	ff 75 0c             	pushl  0xc(%ebp)
  800b85:	ff 75 08             	pushl  0x8(%ebp)
  800b88:	e8 00 fb ff ff       	call   80068d <printnum>
  800b8d:	83 c4 20             	add    $0x20,%esp
			break;
  800b90:	eb 46                	jmp    800bd8 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b92:	83 ec 08             	sub    $0x8,%esp
  800b95:	ff 75 0c             	pushl  0xc(%ebp)
  800b98:	53                   	push   %ebx
  800b99:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9c:	ff d0                	call   *%eax
  800b9e:	83 c4 10             	add    $0x10,%esp
			break;
  800ba1:	eb 35                	jmp    800bd8 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ba3:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800baa:	eb 2c                	jmp    800bd8 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bac:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bb3:	eb 23                	jmp    800bd8 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bb5:	83 ec 08             	sub    $0x8,%esp
  800bb8:	ff 75 0c             	pushl  0xc(%ebp)
  800bbb:	6a 25                	push   $0x25
  800bbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc0:	ff d0                	call   *%eax
  800bc2:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bc5:	ff 4d 10             	decl   0x10(%ebp)
  800bc8:	eb 03                	jmp    800bcd <vprintfmt+0x3c3>
  800bca:	ff 4d 10             	decl   0x10(%ebp)
  800bcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd0:	48                   	dec    %eax
  800bd1:	8a 00                	mov    (%eax),%al
  800bd3:	3c 25                	cmp    $0x25,%al
  800bd5:	75 f3                	jne    800bca <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bd7:	90                   	nop
		}
	}
  800bd8:	e9 35 fc ff ff       	jmp    800812 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bdd:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bde:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800be1:	5b                   	pop    %ebx
  800be2:	5e                   	pop    %esi
  800be3:	5d                   	pop    %ebp
  800be4:	c3                   	ret    

00800be5 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800be5:	55                   	push   %ebp
  800be6:	89 e5                	mov    %esp,%ebp
  800be8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800beb:	8d 45 10             	lea    0x10(%ebp),%eax
  800bee:	83 c0 04             	add    $0x4,%eax
  800bf1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800bf4:	8b 45 10             	mov    0x10(%ebp),%eax
  800bf7:	ff 75 f4             	pushl  -0xc(%ebp)
  800bfa:	50                   	push   %eax
  800bfb:	ff 75 0c             	pushl  0xc(%ebp)
  800bfe:	ff 75 08             	pushl  0x8(%ebp)
  800c01:	e8 04 fc ff ff       	call   80080a <vprintfmt>
  800c06:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c09:	90                   	nop
  800c0a:	c9                   	leave  
  800c0b:	c3                   	ret    

00800c0c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c0c:	55                   	push   %ebp
  800c0d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	8b 40 08             	mov    0x8(%eax),%eax
  800c15:	8d 50 01             	lea    0x1(%eax),%edx
  800c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c21:	8b 10                	mov    (%eax),%edx
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	8b 40 04             	mov    0x4(%eax),%eax
  800c29:	39 c2                	cmp    %eax,%edx
  800c2b:	73 12                	jae    800c3f <sprintputch+0x33>
		*b->buf++ = ch;
  800c2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c30:	8b 00                	mov    (%eax),%eax
  800c32:	8d 48 01             	lea    0x1(%eax),%ecx
  800c35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c38:	89 0a                	mov    %ecx,(%edx)
  800c3a:	8b 55 08             	mov    0x8(%ebp),%edx
  800c3d:	88 10                	mov    %dl,(%eax)
}
  800c3f:	90                   	nop
  800c40:	5d                   	pop    %ebp
  800c41:	c3                   	ret    

00800c42 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c42:	55                   	push   %ebp
  800c43:	89 e5                	mov    %esp,%ebp
  800c45:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c48:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c51:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c54:	8b 45 08             	mov    0x8(%ebp),%eax
  800c57:	01 d0                	add    %edx,%eax
  800c59:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c5c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c63:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c67:	74 06                	je     800c6f <vsnprintf+0x2d>
  800c69:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c6d:	7f 07                	jg     800c76 <vsnprintf+0x34>
		return -E_INVAL;
  800c6f:	b8 03 00 00 00       	mov    $0x3,%eax
  800c74:	eb 20                	jmp    800c96 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c76:	ff 75 14             	pushl  0x14(%ebp)
  800c79:	ff 75 10             	pushl  0x10(%ebp)
  800c7c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c7f:	50                   	push   %eax
  800c80:	68 0c 0c 80 00       	push   $0x800c0c
  800c85:	e8 80 fb ff ff       	call   80080a <vprintfmt>
  800c8a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c90:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c93:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c96:	c9                   	leave  
  800c97:	c3                   	ret    

00800c98 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c98:	55                   	push   %ebp
  800c99:	89 e5                	mov    %esp,%ebp
  800c9b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c9e:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca1:	83 c0 04             	add    $0x4,%eax
  800ca4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ca7:	8b 45 10             	mov    0x10(%ebp),%eax
  800caa:	ff 75 f4             	pushl  -0xc(%ebp)
  800cad:	50                   	push   %eax
  800cae:	ff 75 0c             	pushl  0xc(%ebp)
  800cb1:	ff 75 08             	pushl  0x8(%ebp)
  800cb4:	e8 89 ff ff ff       	call   800c42 <vsnprintf>
  800cb9:	83 c4 10             	add    $0x10,%esp
  800cbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cc2:	c9                   	leave  
  800cc3:	c3                   	ret    

00800cc4 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cc4:	55                   	push   %ebp
  800cc5:	89 e5                	mov    %esp,%ebp
  800cc7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cd1:	eb 06                	jmp    800cd9 <strlen+0x15>
		n++;
  800cd3:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cd6:	ff 45 08             	incl   0x8(%ebp)
  800cd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdc:	8a 00                	mov    (%eax),%al
  800cde:	84 c0                	test   %al,%al
  800ce0:	75 f1                	jne    800cd3 <strlen+0xf>
		n++;
	return n;
  800ce2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ce5:	c9                   	leave  
  800ce6:	c3                   	ret    

00800ce7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ce7:	55                   	push   %ebp
  800ce8:	89 e5                	mov    %esp,%ebp
  800cea:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ced:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cf4:	eb 09                	jmp    800cff <strnlen+0x18>
		n++;
  800cf6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cf9:	ff 45 08             	incl   0x8(%ebp)
  800cfc:	ff 4d 0c             	decl   0xc(%ebp)
  800cff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d03:	74 09                	je     800d0e <strnlen+0x27>
  800d05:	8b 45 08             	mov    0x8(%ebp),%eax
  800d08:	8a 00                	mov    (%eax),%al
  800d0a:	84 c0                	test   %al,%al
  800d0c:	75 e8                	jne    800cf6 <strnlen+0xf>
		n++;
	return n;
  800d0e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d11:	c9                   	leave  
  800d12:	c3                   	ret    

00800d13 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d13:	55                   	push   %ebp
  800d14:	89 e5                	mov    %esp,%ebp
  800d16:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d1f:	90                   	nop
  800d20:	8b 45 08             	mov    0x8(%ebp),%eax
  800d23:	8d 50 01             	lea    0x1(%eax),%edx
  800d26:	89 55 08             	mov    %edx,0x8(%ebp)
  800d29:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d2c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d2f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d32:	8a 12                	mov    (%edx),%dl
  800d34:	88 10                	mov    %dl,(%eax)
  800d36:	8a 00                	mov    (%eax),%al
  800d38:	84 c0                	test   %al,%al
  800d3a:	75 e4                	jne    800d20 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d3f:	c9                   	leave  
  800d40:	c3                   	ret    

00800d41 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d41:	55                   	push   %ebp
  800d42:	89 e5                	mov    %esp,%ebp
  800d44:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d47:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d4d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d54:	eb 1f                	jmp    800d75 <strncpy+0x34>
		*dst++ = *src;
  800d56:	8b 45 08             	mov    0x8(%ebp),%eax
  800d59:	8d 50 01             	lea    0x1(%eax),%edx
  800d5c:	89 55 08             	mov    %edx,0x8(%ebp)
  800d5f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d62:	8a 12                	mov    (%edx),%dl
  800d64:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d69:	8a 00                	mov    (%eax),%al
  800d6b:	84 c0                	test   %al,%al
  800d6d:	74 03                	je     800d72 <strncpy+0x31>
			src++;
  800d6f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d72:	ff 45 fc             	incl   -0x4(%ebp)
  800d75:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d78:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d7b:	72 d9                	jb     800d56 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d80:	c9                   	leave  
  800d81:	c3                   	ret    

00800d82 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d82:	55                   	push   %ebp
  800d83:	89 e5                	mov    %esp,%ebp
  800d85:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d88:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d8e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d92:	74 30                	je     800dc4 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d94:	eb 16                	jmp    800dac <strlcpy+0x2a>
			*dst++ = *src++;
  800d96:	8b 45 08             	mov    0x8(%ebp),%eax
  800d99:	8d 50 01             	lea    0x1(%eax),%edx
  800d9c:	89 55 08             	mov    %edx,0x8(%ebp)
  800d9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800da2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800da5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800da8:	8a 12                	mov    (%edx),%dl
  800daa:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dac:	ff 4d 10             	decl   0x10(%ebp)
  800daf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db3:	74 09                	je     800dbe <strlcpy+0x3c>
  800db5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db8:	8a 00                	mov    (%eax),%al
  800dba:	84 c0                	test   %al,%al
  800dbc:	75 d8                	jne    800d96 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dc4:	8b 55 08             	mov    0x8(%ebp),%edx
  800dc7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dca:	29 c2                	sub    %eax,%edx
  800dcc:	89 d0                	mov    %edx,%eax
}
  800dce:	c9                   	leave  
  800dcf:	c3                   	ret    

00800dd0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dd0:	55                   	push   %ebp
  800dd1:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dd3:	eb 06                	jmp    800ddb <strcmp+0xb>
		p++, q++;
  800dd5:	ff 45 08             	incl   0x8(%ebp)
  800dd8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	8a 00                	mov    (%eax),%al
  800de0:	84 c0                	test   %al,%al
  800de2:	74 0e                	je     800df2 <strcmp+0x22>
  800de4:	8b 45 08             	mov    0x8(%ebp),%eax
  800de7:	8a 10                	mov    (%eax),%dl
  800de9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dec:	8a 00                	mov    (%eax),%al
  800dee:	38 c2                	cmp    %al,%dl
  800df0:	74 e3                	je     800dd5 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800df2:	8b 45 08             	mov    0x8(%ebp),%eax
  800df5:	8a 00                	mov    (%eax),%al
  800df7:	0f b6 d0             	movzbl %al,%edx
  800dfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfd:	8a 00                	mov    (%eax),%al
  800dff:	0f b6 c0             	movzbl %al,%eax
  800e02:	29 c2                	sub    %eax,%edx
  800e04:	89 d0                	mov    %edx,%eax
}
  800e06:	5d                   	pop    %ebp
  800e07:	c3                   	ret    

00800e08 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e08:	55                   	push   %ebp
  800e09:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e0b:	eb 09                	jmp    800e16 <strncmp+0xe>
		n--, p++, q++;
  800e0d:	ff 4d 10             	decl   0x10(%ebp)
  800e10:	ff 45 08             	incl   0x8(%ebp)
  800e13:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e16:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e1a:	74 17                	je     800e33 <strncmp+0x2b>
  800e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1f:	8a 00                	mov    (%eax),%al
  800e21:	84 c0                	test   %al,%al
  800e23:	74 0e                	je     800e33 <strncmp+0x2b>
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	8a 10                	mov    (%eax),%dl
  800e2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2d:	8a 00                	mov    (%eax),%al
  800e2f:	38 c2                	cmp    %al,%dl
  800e31:	74 da                	je     800e0d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e33:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e37:	75 07                	jne    800e40 <strncmp+0x38>
		return 0;
  800e39:	b8 00 00 00 00       	mov    $0x0,%eax
  800e3e:	eb 14                	jmp    800e54 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e40:	8b 45 08             	mov    0x8(%ebp),%eax
  800e43:	8a 00                	mov    (%eax),%al
  800e45:	0f b6 d0             	movzbl %al,%edx
  800e48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4b:	8a 00                	mov    (%eax),%al
  800e4d:	0f b6 c0             	movzbl %al,%eax
  800e50:	29 c2                	sub    %eax,%edx
  800e52:	89 d0                	mov    %edx,%eax
}
  800e54:	5d                   	pop    %ebp
  800e55:	c3                   	ret    

00800e56 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e56:	55                   	push   %ebp
  800e57:	89 e5                	mov    %esp,%ebp
  800e59:	83 ec 04             	sub    $0x4,%esp
  800e5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e62:	eb 12                	jmp    800e76 <strchr+0x20>
		if (*s == c)
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e6c:	75 05                	jne    800e73 <strchr+0x1d>
			return (char *) s;
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	eb 11                	jmp    800e84 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e73:	ff 45 08             	incl   0x8(%ebp)
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	8a 00                	mov    (%eax),%al
  800e7b:	84 c0                	test   %al,%al
  800e7d:	75 e5                	jne    800e64 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e7f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e84:	c9                   	leave  
  800e85:	c3                   	ret    

00800e86 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e86:	55                   	push   %ebp
  800e87:	89 e5                	mov    %esp,%ebp
  800e89:	83 ec 04             	sub    $0x4,%esp
  800e8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e92:	eb 0d                	jmp    800ea1 <strfind+0x1b>
		if (*s == c)
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	8a 00                	mov    (%eax),%al
  800e99:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e9c:	74 0e                	je     800eac <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e9e:	ff 45 08             	incl   0x8(%ebp)
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	84 c0                	test   %al,%al
  800ea8:	75 ea                	jne    800e94 <strfind+0xe>
  800eaa:	eb 01                	jmp    800ead <strfind+0x27>
		if (*s == c)
			break;
  800eac:	90                   	nop
	return (char *) s;
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eb0:	c9                   	leave  
  800eb1:	c3                   	ret    

00800eb2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800eb2:	55                   	push   %ebp
  800eb3:	89 e5                	mov    %esp,%ebp
  800eb5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ebe:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ec2:	76 63                	jbe    800f27 <memset+0x75>
		uint64 data_block = c;
  800ec4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec7:	99                   	cltd   
  800ec8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ecb:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ece:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ed1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ed4:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ed8:	c1 e0 08             	shl    $0x8,%eax
  800edb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ede:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ee1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800eeb:	c1 e0 10             	shl    $0x10,%eax
  800eee:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ef4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efa:	89 c2                	mov    %eax,%edx
  800efc:	b8 00 00 00 00       	mov    $0x0,%eax
  800f01:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f04:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f07:	eb 18                	jmp    800f21 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f09:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f0c:	8d 41 08             	lea    0x8(%ecx),%eax
  800f0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f15:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f18:	89 01                	mov    %eax,(%ecx)
  800f1a:	89 51 04             	mov    %edx,0x4(%ecx)
  800f1d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f21:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f25:	77 e2                	ja     800f09 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f27:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2b:	74 23                	je     800f50 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f30:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f33:	eb 0e                	jmp    800f43 <memset+0x91>
			*p8++ = (uint8)c;
  800f35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f38:	8d 50 01             	lea    0x1(%eax),%edx
  800f3b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f3e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f41:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f43:	8b 45 10             	mov    0x10(%ebp),%eax
  800f46:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f49:	89 55 10             	mov    %edx,0x10(%ebp)
  800f4c:	85 c0                	test   %eax,%eax
  800f4e:	75 e5                	jne    800f35 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f53:	c9                   	leave  
  800f54:	c3                   	ret    

00800f55 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f55:	55                   	push   %ebp
  800f56:	89 e5                	mov    %esp,%ebp
  800f58:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f67:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f6b:	76 24                	jbe    800f91 <memcpy+0x3c>
		while(n >= 8){
  800f6d:	eb 1c                	jmp    800f8b <memcpy+0x36>
			*d64 = *s64;
  800f6f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f72:	8b 50 04             	mov    0x4(%eax),%edx
  800f75:	8b 00                	mov    (%eax),%eax
  800f77:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f7a:	89 01                	mov    %eax,(%ecx)
  800f7c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f7f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f83:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f87:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f8b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8f:	77 de                	ja     800f6f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f91:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f95:	74 31                	je     800fc8 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f97:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fa3:	eb 16                	jmp    800fbb <memcpy+0x66>
			*d8++ = *s8++;
  800fa5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa8:	8d 50 01             	lea    0x1(%eax),%edx
  800fab:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fb4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fb7:	8a 12                	mov    (%edx),%dl
  800fb9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800fbe:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fc1:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc4:	85 c0                	test   %eax,%eax
  800fc6:	75 dd                	jne    800fa5 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fcb:	c9                   	leave  
  800fcc:	c3                   	ret    

00800fcd <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fcd:	55                   	push   %ebp
  800fce:	89 e5                	mov    %esp,%ebp
  800fd0:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fdf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fe5:	73 50                	jae    801037 <memmove+0x6a>
  800fe7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fea:	8b 45 10             	mov    0x10(%ebp),%eax
  800fed:	01 d0                	add    %edx,%eax
  800fef:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff2:	76 43                	jbe    801037 <memmove+0x6a>
		s += n;
  800ff4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ffa:	8b 45 10             	mov    0x10(%ebp),%eax
  800ffd:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801000:	eb 10                	jmp    801012 <memmove+0x45>
			*--d = *--s;
  801002:	ff 4d f8             	decl   -0x8(%ebp)
  801005:	ff 4d fc             	decl   -0x4(%ebp)
  801008:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80100b:	8a 10                	mov    (%eax),%dl
  80100d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801010:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801012:	8b 45 10             	mov    0x10(%ebp),%eax
  801015:	8d 50 ff             	lea    -0x1(%eax),%edx
  801018:	89 55 10             	mov    %edx,0x10(%ebp)
  80101b:	85 c0                	test   %eax,%eax
  80101d:	75 e3                	jne    801002 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80101f:	eb 23                	jmp    801044 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801021:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801024:	8d 50 01             	lea    0x1(%eax),%edx
  801027:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80102a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80102d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801030:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801033:	8a 12                	mov    (%edx),%dl
  801035:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801037:	8b 45 10             	mov    0x10(%ebp),%eax
  80103a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80103d:	89 55 10             	mov    %edx,0x10(%ebp)
  801040:	85 c0                	test   %eax,%eax
  801042:	75 dd                	jne    801021 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801044:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801047:	c9                   	leave  
  801048:	c3                   	ret    

00801049 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801049:	55                   	push   %ebp
  80104a:	89 e5                	mov    %esp,%ebp
  80104c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80104f:	8b 45 08             	mov    0x8(%ebp),%eax
  801052:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801055:	8b 45 0c             	mov    0xc(%ebp),%eax
  801058:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80105b:	eb 2a                	jmp    801087 <memcmp+0x3e>
		if (*s1 != *s2)
  80105d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801060:	8a 10                	mov    (%eax),%dl
  801062:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801065:	8a 00                	mov    (%eax),%al
  801067:	38 c2                	cmp    %al,%dl
  801069:	74 16                	je     801081 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80106b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80106e:	8a 00                	mov    (%eax),%al
  801070:	0f b6 d0             	movzbl %al,%edx
  801073:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801076:	8a 00                	mov    (%eax),%al
  801078:	0f b6 c0             	movzbl %al,%eax
  80107b:	29 c2                	sub    %eax,%edx
  80107d:	89 d0                	mov    %edx,%eax
  80107f:	eb 18                	jmp    801099 <memcmp+0x50>
		s1++, s2++;
  801081:	ff 45 fc             	incl   -0x4(%ebp)
  801084:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801087:	8b 45 10             	mov    0x10(%ebp),%eax
  80108a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108d:	89 55 10             	mov    %edx,0x10(%ebp)
  801090:	85 c0                	test   %eax,%eax
  801092:	75 c9                	jne    80105d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801094:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801099:	c9                   	leave  
  80109a:	c3                   	ret    

0080109b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80109b:	55                   	push   %ebp
  80109c:	89 e5                	mov    %esp,%ebp
  80109e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010a1:	8b 55 08             	mov    0x8(%ebp),%edx
  8010a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a7:	01 d0                	add    %edx,%eax
  8010a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010ac:	eb 15                	jmp    8010c3 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b1:	8a 00                	mov    (%eax),%al
  8010b3:	0f b6 d0             	movzbl %al,%edx
  8010b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b9:	0f b6 c0             	movzbl %al,%eax
  8010bc:	39 c2                	cmp    %eax,%edx
  8010be:	74 0d                	je     8010cd <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010c0:	ff 45 08             	incl   0x8(%ebp)
  8010c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010c9:	72 e3                	jb     8010ae <memfind+0x13>
  8010cb:	eb 01                	jmp    8010ce <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010cd:	90                   	nop
	return (void *) s;
  8010ce:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d1:	c9                   	leave  
  8010d2:	c3                   	ret    

008010d3 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010d3:	55                   	push   %ebp
  8010d4:	89 e5                	mov    %esp,%ebp
  8010d6:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010e7:	eb 03                	jmp    8010ec <strtol+0x19>
		s++;
  8010e9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ef:	8a 00                	mov    (%eax),%al
  8010f1:	3c 20                	cmp    $0x20,%al
  8010f3:	74 f4                	je     8010e9 <strtol+0x16>
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	8a 00                	mov    (%eax),%al
  8010fa:	3c 09                	cmp    $0x9,%al
  8010fc:	74 eb                	je     8010e9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801101:	8a 00                	mov    (%eax),%al
  801103:	3c 2b                	cmp    $0x2b,%al
  801105:	75 05                	jne    80110c <strtol+0x39>
		s++;
  801107:	ff 45 08             	incl   0x8(%ebp)
  80110a:	eb 13                	jmp    80111f <strtol+0x4c>
	else if (*s == '-')
  80110c:	8b 45 08             	mov    0x8(%ebp),%eax
  80110f:	8a 00                	mov    (%eax),%al
  801111:	3c 2d                	cmp    $0x2d,%al
  801113:	75 0a                	jne    80111f <strtol+0x4c>
		s++, neg = 1;
  801115:	ff 45 08             	incl   0x8(%ebp)
  801118:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80111f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801123:	74 06                	je     80112b <strtol+0x58>
  801125:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801129:	75 20                	jne    80114b <strtol+0x78>
  80112b:	8b 45 08             	mov    0x8(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	3c 30                	cmp    $0x30,%al
  801132:	75 17                	jne    80114b <strtol+0x78>
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
  801137:	40                   	inc    %eax
  801138:	8a 00                	mov    (%eax),%al
  80113a:	3c 78                	cmp    $0x78,%al
  80113c:	75 0d                	jne    80114b <strtol+0x78>
		s += 2, base = 16;
  80113e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801142:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801149:	eb 28                	jmp    801173 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80114b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80114f:	75 15                	jne    801166 <strtol+0x93>
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
  801154:	8a 00                	mov    (%eax),%al
  801156:	3c 30                	cmp    $0x30,%al
  801158:	75 0c                	jne    801166 <strtol+0x93>
		s++, base = 8;
  80115a:	ff 45 08             	incl   0x8(%ebp)
  80115d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801164:	eb 0d                	jmp    801173 <strtol+0xa0>
	else if (base == 0)
  801166:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80116a:	75 07                	jne    801173 <strtol+0xa0>
		base = 10;
  80116c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801173:	8b 45 08             	mov    0x8(%ebp),%eax
  801176:	8a 00                	mov    (%eax),%al
  801178:	3c 2f                	cmp    $0x2f,%al
  80117a:	7e 19                	jle    801195 <strtol+0xc2>
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	8a 00                	mov    (%eax),%al
  801181:	3c 39                	cmp    $0x39,%al
  801183:	7f 10                	jg     801195 <strtol+0xc2>
			dig = *s - '0';
  801185:	8b 45 08             	mov    0x8(%ebp),%eax
  801188:	8a 00                	mov    (%eax),%al
  80118a:	0f be c0             	movsbl %al,%eax
  80118d:	83 e8 30             	sub    $0x30,%eax
  801190:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801193:	eb 42                	jmp    8011d7 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801195:	8b 45 08             	mov    0x8(%ebp),%eax
  801198:	8a 00                	mov    (%eax),%al
  80119a:	3c 60                	cmp    $0x60,%al
  80119c:	7e 19                	jle    8011b7 <strtol+0xe4>
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	3c 7a                	cmp    $0x7a,%al
  8011a5:	7f 10                	jg     8011b7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011aa:	8a 00                	mov    (%eax),%al
  8011ac:	0f be c0             	movsbl %al,%eax
  8011af:	83 e8 57             	sub    $0x57,%eax
  8011b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011b5:	eb 20                	jmp    8011d7 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	8a 00                	mov    (%eax),%al
  8011bc:	3c 40                	cmp    $0x40,%al
  8011be:	7e 39                	jle    8011f9 <strtol+0x126>
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	8a 00                	mov    (%eax),%al
  8011c5:	3c 5a                	cmp    $0x5a,%al
  8011c7:	7f 30                	jg     8011f9 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cc:	8a 00                	mov    (%eax),%al
  8011ce:	0f be c0             	movsbl %al,%eax
  8011d1:	83 e8 37             	sub    $0x37,%eax
  8011d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011da:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011dd:	7d 19                	jge    8011f8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011df:	ff 45 08             	incl   0x8(%ebp)
  8011e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011e5:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011e9:	89 c2                	mov    %eax,%edx
  8011eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011ee:	01 d0                	add    %edx,%eax
  8011f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011f3:	e9 7b ff ff ff       	jmp    801173 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011f8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011f9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011fd:	74 08                	je     801207 <strtol+0x134>
		*endptr = (char *) s;
  8011ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801202:	8b 55 08             	mov    0x8(%ebp),%edx
  801205:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801207:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80120b:	74 07                	je     801214 <strtol+0x141>
  80120d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801210:	f7 d8                	neg    %eax
  801212:	eb 03                	jmp    801217 <strtol+0x144>
  801214:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801217:	c9                   	leave  
  801218:	c3                   	ret    

00801219 <ltostr>:

void
ltostr(long value, char *str)
{
  801219:	55                   	push   %ebp
  80121a:	89 e5                	mov    %esp,%ebp
  80121c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80121f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801226:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80122d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801231:	79 13                	jns    801246 <ltostr+0x2d>
	{
		neg = 1;
  801233:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80123a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801240:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801243:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80124e:	99                   	cltd   
  80124f:	f7 f9                	idiv   %ecx
  801251:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801254:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801257:	8d 50 01             	lea    0x1(%eax),%edx
  80125a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80125d:	89 c2                	mov    %eax,%edx
  80125f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801262:	01 d0                	add    %edx,%eax
  801264:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801267:	83 c2 30             	add    $0x30,%edx
  80126a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80126c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80126f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801274:	f7 e9                	imul   %ecx
  801276:	c1 fa 02             	sar    $0x2,%edx
  801279:	89 c8                	mov    %ecx,%eax
  80127b:	c1 f8 1f             	sar    $0x1f,%eax
  80127e:	29 c2                	sub    %eax,%edx
  801280:	89 d0                	mov    %edx,%eax
  801282:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801285:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801289:	75 bb                	jne    801246 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80128b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801292:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801295:	48                   	dec    %eax
  801296:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801299:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80129d:	74 3d                	je     8012dc <ltostr+0xc3>
		start = 1 ;
  80129f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012a6:	eb 34                	jmp    8012dc <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ae:	01 d0                	add    %edx,%eax
  8012b0:	8a 00                	mov    (%eax),%al
  8012b2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bb:	01 c2                	add    %eax,%edx
  8012bd:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c3:	01 c8                	add    %ecx,%eax
  8012c5:	8a 00                	mov    (%eax),%al
  8012c7:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012c9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	01 c2                	add    %eax,%edx
  8012d1:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012d4:	88 02                	mov    %al,(%edx)
		start++ ;
  8012d6:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012d9:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012df:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012e2:	7c c4                	jl     8012a8 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012e4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ea:	01 d0                	add    %edx,%eax
  8012ec:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012ef:	90                   	nop
  8012f0:	c9                   	leave  
  8012f1:	c3                   	ret    

008012f2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012f2:	55                   	push   %ebp
  8012f3:	89 e5                	mov    %esp,%ebp
  8012f5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012f8:	ff 75 08             	pushl  0x8(%ebp)
  8012fb:	e8 c4 f9 ff ff       	call   800cc4 <strlen>
  801300:	83 c4 04             	add    $0x4,%esp
  801303:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801306:	ff 75 0c             	pushl  0xc(%ebp)
  801309:	e8 b6 f9 ff ff       	call   800cc4 <strlen>
  80130e:	83 c4 04             	add    $0x4,%esp
  801311:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801314:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80131b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801322:	eb 17                	jmp    80133b <strcconcat+0x49>
		final[s] = str1[s] ;
  801324:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801327:	8b 45 10             	mov    0x10(%ebp),%eax
  80132a:	01 c2                	add    %eax,%edx
  80132c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80132f:	8b 45 08             	mov    0x8(%ebp),%eax
  801332:	01 c8                	add    %ecx,%eax
  801334:	8a 00                	mov    (%eax),%al
  801336:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801338:	ff 45 fc             	incl   -0x4(%ebp)
  80133b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80133e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801341:	7c e1                	jl     801324 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801343:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80134a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801351:	eb 1f                	jmp    801372 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801353:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801356:	8d 50 01             	lea    0x1(%eax),%edx
  801359:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80135c:	89 c2                	mov    %eax,%edx
  80135e:	8b 45 10             	mov    0x10(%ebp),%eax
  801361:	01 c2                	add    %eax,%edx
  801363:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801366:	8b 45 0c             	mov    0xc(%ebp),%eax
  801369:	01 c8                	add    %ecx,%eax
  80136b:	8a 00                	mov    (%eax),%al
  80136d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80136f:	ff 45 f8             	incl   -0x8(%ebp)
  801372:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801375:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801378:	7c d9                	jl     801353 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80137a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80137d:	8b 45 10             	mov    0x10(%ebp),%eax
  801380:	01 d0                	add    %edx,%eax
  801382:	c6 00 00             	movb   $0x0,(%eax)
}
  801385:	90                   	nop
  801386:	c9                   	leave  
  801387:	c3                   	ret    

00801388 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801388:	55                   	push   %ebp
  801389:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80138b:	8b 45 14             	mov    0x14(%ebp),%eax
  80138e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801394:	8b 45 14             	mov    0x14(%ebp),%eax
  801397:	8b 00                	mov    (%eax),%eax
  801399:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013a3:	01 d0                	add    %edx,%eax
  8013a5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013ab:	eb 0c                	jmp    8013b9 <strsplit+0x31>
			*string++ = 0;
  8013ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b0:	8d 50 01             	lea    0x1(%eax),%edx
  8013b3:	89 55 08             	mov    %edx,0x8(%ebp)
  8013b6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bc:	8a 00                	mov    (%eax),%al
  8013be:	84 c0                	test   %al,%al
  8013c0:	74 18                	je     8013da <strsplit+0x52>
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	8a 00                	mov    (%eax),%al
  8013c7:	0f be c0             	movsbl %al,%eax
  8013ca:	50                   	push   %eax
  8013cb:	ff 75 0c             	pushl  0xc(%ebp)
  8013ce:	e8 83 fa ff ff       	call   800e56 <strchr>
  8013d3:	83 c4 08             	add    $0x8,%esp
  8013d6:	85 c0                	test   %eax,%eax
  8013d8:	75 d3                	jne    8013ad <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	8a 00                	mov    (%eax),%al
  8013df:	84 c0                	test   %al,%al
  8013e1:	74 5a                	je     80143d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e6:	8b 00                	mov    (%eax),%eax
  8013e8:	83 f8 0f             	cmp    $0xf,%eax
  8013eb:	75 07                	jne    8013f4 <strsplit+0x6c>
		{
			return 0;
  8013ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8013f2:	eb 66                	jmp    80145a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f7:	8b 00                	mov    (%eax),%eax
  8013f9:	8d 48 01             	lea    0x1(%eax),%ecx
  8013fc:	8b 55 14             	mov    0x14(%ebp),%edx
  8013ff:	89 0a                	mov    %ecx,(%edx)
  801401:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801408:	8b 45 10             	mov    0x10(%ebp),%eax
  80140b:	01 c2                	add    %eax,%edx
  80140d:	8b 45 08             	mov    0x8(%ebp),%eax
  801410:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801412:	eb 03                	jmp    801417 <strsplit+0x8f>
			string++;
  801414:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801417:	8b 45 08             	mov    0x8(%ebp),%eax
  80141a:	8a 00                	mov    (%eax),%al
  80141c:	84 c0                	test   %al,%al
  80141e:	74 8b                	je     8013ab <strsplit+0x23>
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	8a 00                	mov    (%eax),%al
  801425:	0f be c0             	movsbl %al,%eax
  801428:	50                   	push   %eax
  801429:	ff 75 0c             	pushl  0xc(%ebp)
  80142c:	e8 25 fa ff ff       	call   800e56 <strchr>
  801431:	83 c4 08             	add    $0x8,%esp
  801434:	85 c0                	test   %eax,%eax
  801436:	74 dc                	je     801414 <strsplit+0x8c>
			string++;
	}
  801438:	e9 6e ff ff ff       	jmp    8013ab <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80143d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80143e:	8b 45 14             	mov    0x14(%ebp),%eax
  801441:	8b 00                	mov    (%eax),%eax
  801443:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80144a:	8b 45 10             	mov    0x10(%ebp),%eax
  80144d:	01 d0                	add    %edx,%eax
  80144f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801455:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80145a:	c9                   	leave  
  80145b:	c3                   	ret    

0080145c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80145c:	55                   	push   %ebp
  80145d:	89 e5                	mov    %esp,%ebp
  80145f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801468:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80146f:	eb 4a                	jmp    8014bb <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801471:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801474:	8b 45 08             	mov    0x8(%ebp),%eax
  801477:	01 c2                	add    %eax,%edx
  801479:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80147c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147f:	01 c8                	add    %ecx,%eax
  801481:	8a 00                	mov    (%eax),%al
  801483:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801485:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801488:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148b:	01 d0                	add    %edx,%eax
  80148d:	8a 00                	mov    (%eax),%al
  80148f:	3c 40                	cmp    $0x40,%al
  801491:	7e 25                	jle    8014b8 <str2lower+0x5c>
  801493:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801496:	8b 45 0c             	mov    0xc(%ebp),%eax
  801499:	01 d0                	add    %edx,%eax
  80149b:	8a 00                	mov    (%eax),%al
  80149d:	3c 5a                	cmp    $0x5a,%al
  80149f:	7f 17                	jg     8014b8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a7:	01 d0                	add    %edx,%eax
  8014a9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8014af:	01 ca                	add    %ecx,%edx
  8014b1:	8a 12                	mov    (%edx),%dl
  8014b3:	83 c2 20             	add    $0x20,%edx
  8014b6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014b8:	ff 45 fc             	incl   -0x4(%ebp)
  8014bb:	ff 75 0c             	pushl  0xc(%ebp)
  8014be:	e8 01 f8 ff ff       	call   800cc4 <strlen>
  8014c3:	83 c4 04             	add    $0x4,%esp
  8014c6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014c9:	7f a6                	jg     801471 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014ce:	c9                   	leave  
  8014cf:	c3                   	ret    

008014d0 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014d0:	55                   	push   %ebp
  8014d1:	89 e5                	mov    %esp,%ebp
  8014d3:	57                   	push   %edi
  8014d4:	56                   	push   %esi
  8014d5:	53                   	push   %ebx
  8014d6:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014df:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014e2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8014e5:	8b 7d 18             	mov    0x18(%ebp),%edi
  8014e8:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8014eb:	cd 30                	int    $0x30
  8014ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014f3:	83 c4 10             	add    $0x10,%esp
  8014f6:	5b                   	pop    %ebx
  8014f7:	5e                   	pop    %esi
  8014f8:	5f                   	pop    %edi
  8014f9:	5d                   	pop    %ebp
  8014fa:	c3                   	ret    

008014fb <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014fb:	55                   	push   %ebp
  8014fc:	89 e5                	mov    %esp,%ebp
  8014fe:	83 ec 04             	sub    $0x4,%esp
  801501:	8b 45 10             	mov    0x10(%ebp),%eax
  801504:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801507:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80150a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
  801511:	6a 00                	push   $0x0
  801513:	51                   	push   %ecx
  801514:	52                   	push   %edx
  801515:	ff 75 0c             	pushl  0xc(%ebp)
  801518:	50                   	push   %eax
  801519:	6a 00                	push   $0x0
  80151b:	e8 b0 ff ff ff       	call   8014d0 <syscall>
  801520:	83 c4 18             	add    $0x18,%esp
}
  801523:	90                   	nop
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <sys_cgetc>:

int
sys_cgetc(void)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801529:	6a 00                	push   $0x0
  80152b:	6a 00                	push   $0x0
  80152d:	6a 00                	push   $0x0
  80152f:	6a 00                	push   $0x0
  801531:	6a 00                	push   $0x0
  801533:	6a 02                	push   $0x2
  801535:	e8 96 ff ff ff       	call   8014d0 <syscall>
  80153a:	83 c4 18             	add    $0x18,%esp
}
  80153d:	c9                   	leave  
  80153e:	c3                   	ret    

0080153f <sys_lock_cons>:

void sys_lock_cons(void)
{
  80153f:	55                   	push   %ebp
  801540:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801542:	6a 00                	push   $0x0
  801544:	6a 00                	push   $0x0
  801546:	6a 00                	push   $0x0
  801548:	6a 00                	push   $0x0
  80154a:	6a 00                	push   $0x0
  80154c:	6a 03                	push   $0x3
  80154e:	e8 7d ff ff ff       	call   8014d0 <syscall>
  801553:	83 c4 18             	add    $0x18,%esp
}
  801556:	90                   	nop
  801557:	c9                   	leave  
  801558:	c3                   	ret    

00801559 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801559:	55                   	push   %ebp
  80155a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80155c:	6a 00                	push   $0x0
  80155e:	6a 00                	push   $0x0
  801560:	6a 00                	push   $0x0
  801562:	6a 00                	push   $0x0
  801564:	6a 00                	push   $0x0
  801566:	6a 04                	push   $0x4
  801568:	e8 63 ff ff ff       	call   8014d0 <syscall>
  80156d:	83 c4 18             	add    $0x18,%esp
}
  801570:	90                   	nop
  801571:	c9                   	leave  
  801572:	c3                   	ret    

00801573 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801573:	55                   	push   %ebp
  801574:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801576:	8b 55 0c             	mov    0xc(%ebp),%edx
  801579:	8b 45 08             	mov    0x8(%ebp),%eax
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	52                   	push   %edx
  801583:	50                   	push   %eax
  801584:	6a 08                	push   $0x8
  801586:	e8 45 ff ff ff       	call   8014d0 <syscall>
  80158b:	83 c4 18             	add    $0x18,%esp
}
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
  801593:	56                   	push   %esi
  801594:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801595:	8b 75 18             	mov    0x18(%ebp),%esi
  801598:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80159b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80159e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a4:	56                   	push   %esi
  8015a5:	53                   	push   %ebx
  8015a6:	51                   	push   %ecx
  8015a7:	52                   	push   %edx
  8015a8:	50                   	push   %eax
  8015a9:	6a 09                	push   $0x9
  8015ab:	e8 20 ff ff ff       	call   8014d0 <syscall>
  8015b0:	83 c4 18             	add    $0x18,%esp
}
  8015b3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015b6:	5b                   	pop    %ebx
  8015b7:	5e                   	pop    %esi
  8015b8:	5d                   	pop    %ebp
  8015b9:	c3                   	ret    

008015ba <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015ba:	55                   	push   %ebp
  8015bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015bd:	6a 00                	push   $0x0
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	ff 75 08             	pushl  0x8(%ebp)
  8015c8:	6a 0a                	push   $0xa
  8015ca:	e8 01 ff ff ff       	call   8014d0 <syscall>
  8015cf:	83 c4 18             	add    $0x18,%esp
}
  8015d2:	c9                   	leave  
  8015d3:	c3                   	ret    

008015d4 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015d4:	55                   	push   %ebp
  8015d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	ff 75 0c             	pushl  0xc(%ebp)
  8015e0:	ff 75 08             	pushl  0x8(%ebp)
  8015e3:	6a 0b                	push   $0xb
  8015e5:	e8 e6 fe ff ff       	call   8014d0 <syscall>
  8015ea:	83 c4 18             	add    $0x18,%esp
}
  8015ed:	c9                   	leave  
  8015ee:	c3                   	ret    

008015ef <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015ef:	55                   	push   %ebp
  8015f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 0c                	push   $0xc
  8015fe:	e8 cd fe ff ff       	call   8014d0 <syscall>
  801603:	83 c4 18             	add    $0x18,%esp
}
  801606:	c9                   	leave  
  801607:	c3                   	ret    

00801608 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801608:	55                   	push   %ebp
  801609:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 0d                	push   $0xd
  801617:	e8 b4 fe ff ff       	call   8014d0 <syscall>
  80161c:	83 c4 18             	add    $0x18,%esp
}
  80161f:	c9                   	leave  
  801620:	c3                   	ret    

00801621 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801621:	55                   	push   %ebp
  801622:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801624:	6a 00                	push   $0x0
  801626:	6a 00                	push   $0x0
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 0e                	push   $0xe
  801630:	e8 9b fe ff ff       	call   8014d0 <syscall>
  801635:	83 c4 18             	add    $0x18,%esp
}
  801638:	c9                   	leave  
  801639:	c3                   	ret    

0080163a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80163a:	55                   	push   %ebp
  80163b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80163d:	6a 00                	push   $0x0
  80163f:	6a 00                	push   $0x0
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 0f                	push   $0xf
  801649:	e8 82 fe ff ff       	call   8014d0 <syscall>
  80164e:	83 c4 18             	add    $0x18,%esp
}
  801651:	c9                   	leave  
  801652:	c3                   	ret    

00801653 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801653:	55                   	push   %ebp
  801654:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801656:	6a 00                	push   $0x0
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	ff 75 08             	pushl  0x8(%ebp)
  801661:	6a 10                	push   $0x10
  801663:	e8 68 fe ff ff       	call   8014d0 <syscall>
  801668:	83 c4 18             	add    $0x18,%esp
}
  80166b:	c9                   	leave  
  80166c:	c3                   	ret    

0080166d <sys_scarce_memory>:

void sys_scarce_memory()
{
  80166d:	55                   	push   %ebp
  80166e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 11                	push   $0x11
  80167c:	e8 4f fe ff ff       	call   8014d0 <syscall>
  801681:	83 c4 18             	add    $0x18,%esp
}
  801684:	90                   	nop
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <sys_cputc>:

void
sys_cputc(const char c)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
  80168a:	83 ec 04             	sub    $0x4,%esp
  80168d:	8b 45 08             	mov    0x8(%ebp),%eax
  801690:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801693:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801697:	6a 00                	push   $0x0
  801699:	6a 00                	push   $0x0
  80169b:	6a 00                	push   $0x0
  80169d:	6a 00                	push   $0x0
  80169f:	50                   	push   %eax
  8016a0:	6a 01                	push   $0x1
  8016a2:	e8 29 fe ff ff       	call   8014d0 <syscall>
  8016a7:	83 c4 18             	add    $0x18,%esp
}
  8016aa:	90                   	nop
  8016ab:	c9                   	leave  
  8016ac:	c3                   	ret    

008016ad <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016ad:	55                   	push   %ebp
  8016ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 00                	push   $0x0
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 14                	push   $0x14
  8016bc:	e8 0f fe ff ff       	call   8014d0 <syscall>
  8016c1:	83 c4 18             	add    $0x18,%esp
}
  8016c4:	90                   	nop
  8016c5:	c9                   	leave  
  8016c6:	c3                   	ret    

008016c7 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016c7:	55                   	push   %ebp
  8016c8:	89 e5                	mov    %esp,%ebp
  8016ca:	83 ec 04             	sub    $0x4,%esp
  8016cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016d3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016d6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016da:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dd:	6a 00                	push   $0x0
  8016df:	51                   	push   %ecx
  8016e0:	52                   	push   %edx
  8016e1:	ff 75 0c             	pushl  0xc(%ebp)
  8016e4:	50                   	push   %eax
  8016e5:	6a 15                	push   $0x15
  8016e7:	e8 e4 fd ff ff       	call   8014d0 <syscall>
  8016ec:	83 c4 18             	add    $0x18,%esp
}
  8016ef:	c9                   	leave  
  8016f0:	c3                   	ret    

008016f1 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016f1:	55                   	push   %ebp
  8016f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016f4:	8b 55 10             	mov    0x10(%ebp),%edx
  8016f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 00                	push   $0x0
  8016fe:	52                   	push   %edx
  8016ff:	50                   	push   %eax
  801700:	ff 75 08             	pushl  0x8(%ebp)
  801703:	6a 16                	push   $0x16
  801705:	e8 c6 fd ff ff       	call   8014d0 <syscall>
  80170a:	83 c4 18             	add    $0x18,%esp
}
  80170d:	c9                   	leave  
  80170e:	c3                   	ret    

0080170f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80170f:	55                   	push   %ebp
  801710:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801712:	8b 55 0c             	mov    0xc(%ebp),%edx
  801715:	8b 45 08             	mov    0x8(%ebp),%eax
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	52                   	push   %edx
  80171f:	50                   	push   %eax
  801720:	6a 17                	push   $0x17
  801722:	e8 a9 fd ff ff       	call   8014d0 <syscall>
  801727:	83 c4 18             	add    $0x18,%esp
}
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80172f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801732:	8b 45 08             	mov    0x8(%ebp),%eax
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	52                   	push   %edx
  80173c:	50                   	push   %eax
  80173d:	6a 18                	push   $0x18
  80173f:	e8 8c fd ff ff       	call   8014d0 <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	c9                   	leave  
  801748:	c3                   	ret    

00801749 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801749:	55                   	push   %ebp
  80174a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80174c:	8b 45 08             	mov    0x8(%ebp),%eax
  80174f:	6a 00                	push   $0x0
  801751:	ff 75 14             	pushl  0x14(%ebp)
  801754:	ff 75 10             	pushl  0x10(%ebp)
  801757:	ff 75 0c             	pushl  0xc(%ebp)
  80175a:	50                   	push   %eax
  80175b:	6a 19                	push   $0x19
  80175d:	e8 6e fd ff ff       	call   8014d0 <syscall>
  801762:	83 c4 18             	add    $0x18,%esp
}
  801765:	c9                   	leave  
  801766:	c3                   	ret    

00801767 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801767:	55                   	push   %ebp
  801768:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	50                   	push   %eax
  801776:	6a 1a                	push   $0x1a
  801778:	e8 53 fd ff ff       	call   8014d0 <syscall>
  80177d:	83 c4 18             	add    $0x18,%esp
}
  801780:	90                   	nop
  801781:	c9                   	leave  
  801782:	c3                   	ret    

00801783 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801783:	55                   	push   %ebp
  801784:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	50                   	push   %eax
  801792:	6a 1b                	push   $0x1b
  801794:	e8 37 fd ff ff       	call   8014d0 <syscall>
  801799:	83 c4 18             	add    $0x18,%esp
}
  80179c:	c9                   	leave  
  80179d:	c3                   	ret    

0080179e <sys_getenvid>:

int32 sys_getenvid(void)
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 05                	push   $0x5
  8017ad:	e8 1e fd ff ff       	call   8014d0 <syscall>
  8017b2:	83 c4 18             	add    $0x18,%esp
}
  8017b5:	c9                   	leave  
  8017b6:	c3                   	ret    

008017b7 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017b7:	55                   	push   %ebp
  8017b8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 06                	push   $0x6
  8017c6:	e8 05 fd ff ff       	call   8014d0 <syscall>
  8017cb:	83 c4 18             	add    $0x18,%esp
}
  8017ce:	c9                   	leave  
  8017cf:	c3                   	ret    

008017d0 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017d0:	55                   	push   %ebp
  8017d1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 07                	push   $0x7
  8017df:	e8 ec fc ff ff       	call   8014d0 <syscall>
  8017e4:	83 c4 18             	add    $0x18,%esp
}
  8017e7:	c9                   	leave  
  8017e8:	c3                   	ret    

008017e9 <sys_exit_env>:


void sys_exit_env(void)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 1c                	push   $0x1c
  8017f8:	e8 d3 fc ff ff       	call   8014d0 <syscall>
  8017fd:	83 c4 18             	add    $0x18,%esp
}
  801800:	90                   	nop
  801801:	c9                   	leave  
  801802:	c3                   	ret    

00801803 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801803:	55                   	push   %ebp
  801804:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801806:	6a 00                	push   $0x0
  801808:	6a 00                	push   $0x0
  80180a:	ff 75 10             	pushl  0x10(%ebp)
  80180d:	ff 75 0c             	pushl  0xc(%ebp)
  801810:	ff 75 08             	pushl  0x8(%ebp)
  801813:	6a 13                	push   $0x13
  801815:	e8 b6 fc ff ff       	call   8014d0 <syscall>
  80181a:	83 c4 18             	add    $0x18,%esp
	return ;
  80181d:	90                   	nop
}
  80181e:	c9                   	leave  
  80181f:	c3                   	ret    

00801820 <sys_rcr2>:
uint32 sys_rcr2()
{
  801820:	55                   	push   %ebp
  801821:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 1e                	push   $0x1e
  80182f:	e8 9c fc ff ff       	call   8014d0 <syscall>
  801834:	83 c4 18             	add    $0x18,%esp
}
  801837:	c9                   	leave  
  801838:	c3                   	ret    

00801839 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801839:	55                   	push   %ebp
  80183a:	89 e5                	mov    %esp,%ebp
  80183c:	83 ec 04             	sub    $0x4,%esp
  80183f:	8b 45 08             	mov    0x8(%ebp),%eax
  801842:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801845:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	50                   	push   %eax
  801852:	6a 1f                	push   $0x1f
  801854:	e8 77 fc ff ff       	call   8014d0 <syscall>
  801859:	83 c4 18             	add    $0x18,%esp
	return ;
  80185c:	90                   	nop
}
  80185d:	c9                   	leave  
  80185e:	c3                   	ret    

0080185f <rsttst>:
void rsttst()
{
  80185f:	55                   	push   %ebp
  801860:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	6a 21                	push   $0x21
  80186e:	e8 5d fc ff ff       	call   8014d0 <syscall>
  801873:	83 c4 18             	add    $0x18,%esp
	return ;
  801876:	90                   	nop
}
  801877:	c9                   	leave  
  801878:	c3                   	ret    

00801879 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801879:	55                   	push   %ebp
  80187a:	89 e5                	mov    %esp,%ebp
  80187c:	83 ec 04             	sub    $0x4,%esp
  80187f:	8b 45 14             	mov    0x14(%ebp),%eax
  801882:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801885:	8b 55 18             	mov    0x18(%ebp),%edx
  801888:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80188c:	52                   	push   %edx
  80188d:	50                   	push   %eax
  80188e:	ff 75 10             	pushl  0x10(%ebp)
  801891:	ff 75 0c             	pushl  0xc(%ebp)
  801894:	ff 75 08             	pushl  0x8(%ebp)
  801897:	6a 20                	push   $0x20
  801899:	e8 32 fc ff ff       	call   8014d0 <syscall>
  80189e:	83 c4 18             	add    $0x18,%esp
	return ;
  8018a1:	90                   	nop
}
  8018a2:	c9                   	leave  
  8018a3:	c3                   	ret    

008018a4 <chktst>:
void chktst(uint32 n)
{
  8018a4:	55                   	push   %ebp
  8018a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	ff 75 08             	pushl  0x8(%ebp)
  8018b2:	6a 22                	push   $0x22
  8018b4:	e8 17 fc ff ff       	call   8014d0 <syscall>
  8018b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bc:	90                   	nop
}
  8018bd:	c9                   	leave  
  8018be:	c3                   	ret    

008018bf <inctst>:

void inctst()
{
  8018bf:	55                   	push   %ebp
  8018c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018c2:	6a 00                	push   $0x0
  8018c4:	6a 00                	push   $0x0
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 23                	push   $0x23
  8018ce:	e8 fd fb ff ff       	call   8014d0 <syscall>
  8018d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d6:	90                   	nop
}
  8018d7:	c9                   	leave  
  8018d8:	c3                   	ret    

008018d9 <gettst>:
uint32 gettst()
{
  8018d9:	55                   	push   %ebp
  8018da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018dc:	6a 00                	push   $0x0
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 24                	push   $0x24
  8018e8:	e8 e3 fb ff ff       	call   8014d0 <syscall>
  8018ed:	83 c4 18             	add    $0x18,%esp
}
  8018f0:	c9                   	leave  
  8018f1:	c3                   	ret    

008018f2 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018f2:	55                   	push   %ebp
  8018f3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018f5:	6a 00                	push   $0x0
  8018f7:	6a 00                	push   $0x0
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 25                	push   $0x25
  801901:	e8 ca fb ff ff       	call   8014d0 <syscall>
  801906:	83 c4 18             	add    $0x18,%esp
  801909:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  80190e:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801913:	c9                   	leave  
  801914:	c3                   	ret    

00801915 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801915:	55                   	push   %ebp
  801916:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801918:	8b 45 08             	mov    0x8(%ebp),%eax
  80191b:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	ff 75 08             	pushl  0x8(%ebp)
  80192b:	6a 26                	push   $0x26
  80192d:	e8 9e fb ff ff       	call   8014d0 <syscall>
  801932:	83 c4 18             	add    $0x18,%esp
	return ;
  801935:	90                   	nop
}
  801936:	c9                   	leave  
  801937:	c3                   	ret    

00801938 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801938:	55                   	push   %ebp
  801939:	89 e5                	mov    %esp,%ebp
  80193b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80193c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80193f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801942:	8b 55 0c             	mov    0xc(%ebp),%edx
  801945:	8b 45 08             	mov    0x8(%ebp),%eax
  801948:	6a 00                	push   $0x0
  80194a:	53                   	push   %ebx
  80194b:	51                   	push   %ecx
  80194c:	52                   	push   %edx
  80194d:	50                   	push   %eax
  80194e:	6a 27                	push   $0x27
  801950:	e8 7b fb ff ff       	call   8014d0 <syscall>
  801955:	83 c4 18             	add    $0x18,%esp
}
  801958:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80195b:	c9                   	leave  
  80195c:	c3                   	ret    

0080195d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80195d:	55                   	push   %ebp
  80195e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801960:	8b 55 0c             	mov    0xc(%ebp),%edx
  801963:	8b 45 08             	mov    0x8(%ebp),%eax
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	52                   	push   %edx
  80196d:	50                   	push   %eax
  80196e:	6a 28                	push   $0x28
  801970:	e8 5b fb ff ff       	call   8014d0 <syscall>
  801975:	83 c4 18             	add    $0x18,%esp
}
  801978:	c9                   	leave  
  801979:	c3                   	ret    

0080197a <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80197a:	55                   	push   %ebp
  80197b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80197d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801980:	8b 55 0c             	mov    0xc(%ebp),%edx
  801983:	8b 45 08             	mov    0x8(%ebp),%eax
  801986:	6a 00                	push   $0x0
  801988:	51                   	push   %ecx
  801989:	ff 75 10             	pushl  0x10(%ebp)
  80198c:	52                   	push   %edx
  80198d:	50                   	push   %eax
  80198e:	6a 29                	push   $0x29
  801990:	e8 3b fb ff ff       	call   8014d0 <syscall>
  801995:	83 c4 18             	add    $0x18,%esp
}
  801998:	c9                   	leave  
  801999:	c3                   	ret    

0080199a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80199a:	55                   	push   %ebp
  80199b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	ff 75 10             	pushl  0x10(%ebp)
  8019a4:	ff 75 0c             	pushl  0xc(%ebp)
  8019a7:	ff 75 08             	pushl  0x8(%ebp)
  8019aa:	6a 12                	push   $0x12
  8019ac:	e8 1f fb ff ff       	call   8014d0 <syscall>
  8019b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b4:	90                   	nop
}
  8019b5:	c9                   	leave  
  8019b6:	c3                   	ret    

008019b7 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019b7:	55                   	push   %ebp
  8019b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	52                   	push   %edx
  8019c7:	50                   	push   %eax
  8019c8:	6a 2a                	push   $0x2a
  8019ca:	e8 01 fb ff ff       	call   8014d0 <syscall>
  8019cf:	83 c4 18             	add    $0x18,%esp
	return;
  8019d2:	90                   	nop
}
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 2b                	push   $0x2b
  8019e4:	e8 e7 fa ff ff       	call   8014d0 <syscall>
  8019e9:	83 c4 18             	add    $0x18,%esp
}
  8019ec:	c9                   	leave  
  8019ed:	c3                   	ret    

008019ee <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019ee:	55                   	push   %ebp
  8019ef:	89 e5                	mov    %esp,%ebp
  8019f1:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019f4:	83 ec 04             	sub    $0x4,%esp
  8019f7:	68 a8 27 80 00       	push   $0x8027a8
  8019fc:	68 0a 01 00 00       	push   $0x10a
  801a01:	68 b8 27 80 00       	push   $0x8027b8
  801a06:	e8 f6 00 00 00       	call   801b01 <_panic>

00801a0b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	ff 75 0c             	pushl  0xc(%ebp)
  801a17:	ff 75 08             	pushl  0x8(%ebp)
  801a1a:	6a 33                	push   $0x33
  801a1c:	e8 af fa ff ff       	call   8014d0 <syscall>
  801a21:	83 c4 18             	add    $0x18,%esp
	return;
  801a24:	90                   	nop
}
  801a25:	c9                   	leave  
  801a26:	c3                   	ret    

00801a27 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a27:	55                   	push   %ebp
  801a28:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	ff 75 0c             	pushl  0xc(%ebp)
  801a33:	ff 75 08             	pushl  0x8(%ebp)
  801a36:	6a 34                	push   $0x34
  801a38:	e8 93 fa ff ff       	call   8014d0 <syscall>
  801a3d:	83 c4 18             	add    $0x18,%esp
	return ;
  801a40:	90                   	nop
}
  801a41:	c9                   	leave  
  801a42:	c3                   	ret    

00801a43 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801a43:	55                   	push   %ebp
  801a44:	89 e5                	mov    %esp,%ebp
  801a46:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801a49:	8b 55 08             	mov    0x8(%ebp),%edx
  801a4c:	89 d0                	mov    %edx,%eax
  801a4e:	c1 e0 02             	shl    $0x2,%eax
  801a51:	01 d0                	add    %edx,%eax
  801a53:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a5a:	01 d0                	add    %edx,%eax
  801a5c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a63:	01 d0                	add    %edx,%eax
  801a65:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a6c:	01 d0                	add    %edx,%eax
  801a6e:	c1 e0 04             	shl    $0x4,%eax
  801a71:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801a74:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801a7b:	0f 31                	rdtsc  
  801a7d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801a80:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801a83:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a86:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a89:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801a8c:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801a8f:	eb 46                	jmp    801ad7 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801a91:	0f 31                	rdtsc  
  801a93:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801a96:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801a99:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a9c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801a9f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801aa2:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801aa5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801aa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801aab:	29 c2                	sub    %eax,%edx
  801aad:	89 d0                	mov    %edx,%eax
  801aaf:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801ab2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ab5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ab8:	89 d1                	mov    %edx,%ecx
  801aba:	29 c1                	sub    %eax,%ecx
  801abc:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801abf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac2:	39 c2                	cmp    %eax,%edx
  801ac4:	0f 97 c0             	seta   %al
  801ac7:	0f b6 c0             	movzbl %al,%eax
  801aca:	29 c1                	sub    %eax,%ecx
  801acc:	89 c8                	mov    %ecx,%eax
  801ace:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801ad1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ad4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801ad7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ada:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801add:	72 b2                	jb     801a91 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801adf:	90                   	nop
  801ae0:	c9                   	leave  
  801ae1:	c3                   	ret    

00801ae2 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801ae2:	55                   	push   %ebp
  801ae3:	89 e5                	mov    %esp,%ebp
  801ae5:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801ae8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801aef:	eb 03                	jmp    801af4 <busy_wait+0x12>
  801af1:	ff 45 fc             	incl   -0x4(%ebp)
  801af4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801af7:	3b 45 08             	cmp    0x8(%ebp),%eax
  801afa:	72 f5                	jb     801af1 <busy_wait+0xf>
	return i;
  801afc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801aff:	c9                   	leave  
  801b00:	c3                   	ret    

00801b01 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b01:	55                   	push   %ebp
  801b02:	89 e5                	mov    %esp,%ebp
  801b04:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b07:	8d 45 10             	lea    0x10(%ebp),%eax
  801b0a:	83 c0 04             	add    $0x4,%eax
  801b0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b10:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801b15:	85 c0                	test   %eax,%eax
  801b17:	74 16                	je     801b2f <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b19:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801b1e:	83 ec 08             	sub    $0x8,%esp
  801b21:	50                   	push   %eax
  801b22:	68 c8 27 80 00       	push   $0x8027c8
  801b27:	e8 bf ea ff ff       	call   8005eb <cprintf>
  801b2c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b2f:	a1 04 30 80 00       	mov    0x803004,%eax
  801b34:	83 ec 0c             	sub    $0xc,%esp
  801b37:	ff 75 0c             	pushl  0xc(%ebp)
  801b3a:	ff 75 08             	pushl  0x8(%ebp)
  801b3d:	50                   	push   %eax
  801b3e:	68 d0 27 80 00       	push   $0x8027d0
  801b43:	6a 74                	push   $0x74
  801b45:	e8 ce ea ff ff       	call   800618 <cprintf_colored>
  801b4a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b4d:	8b 45 10             	mov    0x10(%ebp),%eax
  801b50:	83 ec 08             	sub    $0x8,%esp
  801b53:	ff 75 f4             	pushl  -0xc(%ebp)
  801b56:	50                   	push   %eax
  801b57:	e8 20 ea ff ff       	call   80057c <vcprintf>
  801b5c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b5f:	83 ec 08             	sub    $0x8,%esp
  801b62:	6a 00                	push   $0x0
  801b64:	68 f8 27 80 00       	push   $0x8027f8
  801b69:	e8 0e ea ff ff       	call   80057c <vcprintf>
  801b6e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b71:	e8 87 e9 ff ff       	call   8004fd <exit>

	// should not return here
	while (1) ;
  801b76:	eb fe                	jmp    801b76 <_panic+0x75>

00801b78 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b78:	55                   	push   %ebp
  801b79:	89 e5                	mov    %esp,%ebp
  801b7b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b7e:	a1 20 30 80 00       	mov    0x803020,%eax
  801b83:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801b89:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8c:	39 c2                	cmp    %eax,%edx
  801b8e:	74 14                	je     801ba4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b90:	83 ec 04             	sub    $0x4,%esp
  801b93:	68 fc 27 80 00       	push   $0x8027fc
  801b98:	6a 26                	push   $0x26
  801b9a:	68 48 28 80 00       	push   $0x802848
  801b9f:	e8 5d ff ff ff       	call   801b01 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ba4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801bab:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801bb2:	e9 c5 00 00 00       	jmp    801c7c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801bb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc4:	01 d0                	add    %edx,%eax
  801bc6:	8b 00                	mov    (%eax),%eax
  801bc8:	85 c0                	test   %eax,%eax
  801bca:	75 08                	jne    801bd4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bcc:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bcf:	e9 a5 00 00 00       	jmp    801c79 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bd4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bdb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801be2:	eb 69                	jmp    801c4d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801be4:	a1 20 30 80 00       	mov    0x803020,%eax
  801be9:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bef:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf2:	89 d0                	mov    %edx,%eax
  801bf4:	01 c0                	add    %eax,%eax
  801bf6:	01 d0                	add    %edx,%eax
  801bf8:	c1 e0 03             	shl    $0x3,%eax
  801bfb:	01 c8                	add    %ecx,%eax
  801bfd:	8a 40 04             	mov    0x4(%eax),%al
  801c00:	84 c0                	test   %al,%al
  801c02:	75 46                	jne    801c4a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c04:	a1 20 30 80 00       	mov    0x803020,%eax
  801c09:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c0f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c12:	89 d0                	mov    %edx,%eax
  801c14:	01 c0                	add    %eax,%eax
  801c16:	01 d0                	add    %edx,%eax
  801c18:	c1 e0 03             	shl    $0x3,%eax
  801c1b:	01 c8                	add    %ecx,%eax
  801c1d:	8b 00                	mov    (%eax),%eax
  801c1f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c22:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c25:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c2a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c2f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c36:	8b 45 08             	mov    0x8(%ebp),%eax
  801c39:	01 c8                	add    %ecx,%eax
  801c3b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c3d:	39 c2                	cmp    %eax,%edx
  801c3f:	75 09                	jne    801c4a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c41:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c48:	eb 15                	jmp    801c5f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c4a:	ff 45 e8             	incl   -0x18(%ebp)
  801c4d:	a1 20 30 80 00       	mov    0x803020,%eax
  801c52:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c5b:	39 c2                	cmp    %eax,%edx
  801c5d:	77 85                	ja     801be4 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c5f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c63:	75 14                	jne    801c79 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c65:	83 ec 04             	sub    $0x4,%esp
  801c68:	68 54 28 80 00       	push   $0x802854
  801c6d:	6a 3a                	push   $0x3a
  801c6f:	68 48 28 80 00       	push   $0x802848
  801c74:	e8 88 fe ff ff       	call   801b01 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c79:	ff 45 f0             	incl   -0x10(%ebp)
  801c7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c7f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c82:	0f 8c 2f ff ff ff    	jl     801bb7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c88:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c8f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c96:	eb 26                	jmp    801cbe <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c98:	a1 20 30 80 00       	mov    0x803020,%eax
  801c9d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ca3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ca6:	89 d0                	mov    %edx,%eax
  801ca8:	01 c0                	add    %eax,%eax
  801caa:	01 d0                	add    %edx,%eax
  801cac:	c1 e0 03             	shl    $0x3,%eax
  801caf:	01 c8                	add    %ecx,%eax
  801cb1:	8a 40 04             	mov    0x4(%eax),%al
  801cb4:	3c 01                	cmp    $0x1,%al
  801cb6:	75 03                	jne    801cbb <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801cb8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cbb:	ff 45 e0             	incl   -0x20(%ebp)
  801cbe:	a1 20 30 80 00       	mov    0x803020,%eax
  801cc3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cc9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ccc:	39 c2                	cmp    %eax,%edx
  801cce:	77 c8                	ja     801c98 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cd6:	74 14                	je     801cec <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cd8:	83 ec 04             	sub    $0x4,%esp
  801cdb:	68 a8 28 80 00       	push   $0x8028a8
  801ce0:	6a 44                	push   $0x44
  801ce2:	68 48 28 80 00       	push   $0x802848
  801ce7:	e8 15 fe ff ff       	call   801b01 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cec:	90                   	nop
  801ced:	c9                   	leave  
  801cee:	c3                   	ret    
  801cef:	90                   	nop

00801cf0 <__udivdi3>:
  801cf0:	55                   	push   %ebp
  801cf1:	57                   	push   %edi
  801cf2:	56                   	push   %esi
  801cf3:	53                   	push   %ebx
  801cf4:	83 ec 1c             	sub    $0x1c,%esp
  801cf7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801cfb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801cff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d03:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d07:	89 ca                	mov    %ecx,%edx
  801d09:	89 f8                	mov    %edi,%eax
  801d0b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d0f:	85 f6                	test   %esi,%esi
  801d11:	75 2d                	jne    801d40 <__udivdi3+0x50>
  801d13:	39 cf                	cmp    %ecx,%edi
  801d15:	77 65                	ja     801d7c <__udivdi3+0x8c>
  801d17:	89 fd                	mov    %edi,%ebp
  801d19:	85 ff                	test   %edi,%edi
  801d1b:	75 0b                	jne    801d28 <__udivdi3+0x38>
  801d1d:	b8 01 00 00 00       	mov    $0x1,%eax
  801d22:	31 d2                	xor    %edx,%edx
  801d24:	f7 f7                	div    %edi
  801d26:	89 c5                	mov    %eax,%ebp
  801d28:	31 d2                	xor    %edx,%edx
  801d2a:	89 c8                	mov    %ecx,%eax
  801d2c:	f7 f5                	div    %ebp
  801d2e:	89 c1                	mov    %eax,%ecx
  801d30:	89 d8                	mov    %ebx,%eax
  801d32:	f7 f5                	div    %ebp
  801d34:	89 cf                	mov    %ecx,%edi
  801d36:	89 fa                	mov    %edi,%edx
  801d38:	83 c4 1c             	add    $0x1c,%esp
  801d3b:	5b                   	pop    %ebx
  801d3c:	5e                   	pop    %esi
  801d3d:	5f                   	pop    %edi
  801d3e:	5d                   	pop    %ebp
  801d3f:	c3                   	ret    
  801d40:	39 ce                	cmp    %ecx,%esi
  801d42:	77 28                	ja     801d6c <__udivdi3+0x7c>
  801d44:	0f bd fe             	bsr    %esi,%edi
  801d47:	83 f7 1f             	xor    $0x1f,%edi
  801d4a:	75 40                	jne    801d8c <__udivdi3+0x9c>
  801d4c:	39 ce                	cmp    %ecx,%esi
  801d4e:	72 0a                	jb     801d5a <__udivdi3+0x6a>
  801d50:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d54:	0f 87 9e 00 00 00    	ja     801df8 <__udivdi3+0x108>
  801d5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801d5f:	89 fa                	mov    %edi,%edx
  801d61:	83 c4 1c             	add    $0x1c,%esp
  801d64:	5b                   	pop    %ebx
  801d65:	5e                   	pop    %esi
  801d66:	5f                   	pop    %edi
  801d67:	5d                   	pop    %ebp
  801d68:	c3                   	ret    
  801d69:	8d 76 00             	lea    0x0(%esi),%esi
  801d6c:	31 ff                	xor    %edi,%edi
  801d6e:	31 c0                	xor    %eax,%eax
  801d70:	89 fa                	mov    %edi,%edx
  801d72:	83 c4 1c             	add    $0x1c,%esp
  801d75:	5b                   	pop    %ebx
  801d76:	5e                   	pop    %esi
  801d77:	5f                   	pop    %edi
  801d78:	5d                   	pop    %ebp
  801d79:	c3                   	ret    
  801d7a:	66 90                	xchg   %ax,%ax
  801d7c:	89 d8                	mov    %ebx,%eax
  801d7e:	f7 f7                	div    %edi
  801d80:	31 ff                	xor    %edi,%edi
  801d82:	89 fa                	mov    %edi,%edx
  801d84:	83 c4 1c             	add    $0x1c,%esp
  801d87:	5b                   	pop    %ebx
  801d88:	5e                   	pop    %esi
  801d89:	5f                   	pop    %edi
  801d8a:	5d                   	pop    %ebp
  801d8b:	c3                   	ret    
  801d8c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d91:	89 eb                	mov    %ebp,%ebx
  801d93:	29 fb                	sub    %edi,%ebx
  801d95:	89 f9                	mov    %edi,%ecx
  801d97:	d3 e6                	shl    %cl,%esi
  801d99:	89 c5                	mov    %eax,%ebp
  801d9b:	88 d9                	mov    %bl,%cl
  801d9d:	d3 ed                	shr    %cl,%ebp
  801d9f:	89 e9                	mov    %ebp,%ecx
  801da1:	09 f1                	or     %esi,%ecx
  801da3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801da7:	89 f9                	mov    %edi,%ecx
  801da9:	d3 e0                	shl    %cl,%eax
  801dab:	89 c5                	mov    %eax,%ebp
  801dad:	89 d6                	mov    %edx,%esi
  801daf:	88 d9                	mov    %bl,%cl
  801db1:	d3 ee                	shr    %cl,%esi
  801db3:	89 f9                	mov    %edi,%ecx
  801db5:	d3 e2                	shl    %cl,%edx
  801db7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dbb:	88 d9                	mov    %bl,%cl
  801dbd:	d3 e8                	shr    %cl,%eax
  801dbf:	09 c2                	or     %eax,%edx
  801dc1:	89 d0                	mov    %edx,%eax
  801dc3:	89 f2                	mov    %esi,%edx
  801dc5:	f7 74 24 0c          	divl   0xc(%esp)
  801dc9:	89 d6                	mov    %edx,%esi
  801dcb:	89 c3                	mov    %eax,%ebx
  801dcd:	f7 e5                	mul    %ebp
  801dcf:	39 d6                	cmp    %edx,%esi
  801dd1:	72 19                	jb     801dec <__udivdi3+0xfc>
  801dd3:	74 0b                	je     801de0 <__udivdi3+0xf0>
  801dd5:	89 d8                	mov    %ebx,%eax
  801dd7:	31 ff                	xor    %edi,%edi
  801dd9:	e9 58 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801dde:	66 90                	xchg   %ax,%ax
  801de0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801de4:	89 f9                	mov    %edi,%ecx
  801de6:	d3 e2                	shl    %cl,%edx
  801de8:	39 c2                	cmp    %eax,%edx
  801dea:	73 e9                	jae    801dd5 <__udivdi3+0xe5>
  801dec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801def:	31 ff                	xor    %edi,%edi
  801df1:	e9 40 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801df6:	66 90                	xchg   %ax,%ax
  801df8:	31 c0                	xor    %eax,%eax
  801dfa:	e9 37 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801dff:	90                   	nop

00801e00 <__umoddi3>:
  801e00:	55                   	push   %ebp
  801e01:	57                   	push   %edi
  801e02:	56                   	push   %esi
  801e03:	53                   	push   %ebx
  801e04:	83 ec 1c             	sub    $0x1c,%esp
  801e07:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e0b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e13:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e1b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e1f:	89 f3                	mov    %esi,%ebx
  801e21:	89 fa                	mov    %edi,%edx
  801e23:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e27:	89 34 24             	mov    %esi,(%esp)
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	75 1a                	jne    801e48 <__umoddi3+0x48>
  801e2e:	39 f7                	cmp    %esi,%edi
  801e30:	0f 86 a2 00 00 00    	jbe    801ed8 <__umoddi3+0xd8>
  801e36:	89 c8                	mov    %ecx,%eax
  801e38:	89 f2                	mov    %esi,%edx
  801e3a:	f7 f7                	div    %edi
  801e3c:	89 d0                	mov    %edx,%eax
  801e3e:	31 d2                	xor    %edx,%edx
  801e40:	83 c4 1c             	add    $0x1c,%esp
  801e43:	5b                   	pop    %ebx
  801e44:	5e                   	pop    %esi
  801e45:	5f                   	pop    %edi
  801e46:	5d                   	pop    %ebp
  801e47:	c3                   	ret    
  801e48:	39 f0                	cmp    %esi,%eax
  801e4a:	0f 87 ac 00 00 00    	ja     801efc <__umoddi3+0xfc>
  801e50:	0f bd e8             	bsr    %eax,%ebp
  801e53:	83 f5 1f             	xor    $0x1f,%ebp
  801e56:	0f 84 ac 00 00 00    	je     801f08 <__umoddi3+0x108>
  801e5c:	bf 20 00 00 00       	mov    $0x20,%edi
  801e61:	29 ef                	sub    %ebp,%edi
  801e63:	89 fe                	mov    %edi,%esi
  801e65:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e69:	89 e9                	mov    %ebp,%ecx
  801e6b:	d3 e0                	shl    %cl,%eax
  801e6d:	89 d7                	mov    %edx,%edi
  801e6f:	89 f1                	mov    %esi,%ecx
  801e71:	d3 ef                	shr    %cl,%edi
  801e73:	09 c7                	or     %eax,%edi
  801e75:	89 e9                	mov    %ebp,%ecx
  801e77:	d3 e2                	shl    %cl,%edx
  801e79:	89 14 24             	mov    %edx,(%esp)
  801e7c:	89 d8                	mov    %ebx,%eax
  801e7e:	d3 e0                	shl    %cl,%eax
  801e80:	89 c2                	mov    %eax,%edx
  801e82:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e86:	d3 e0                	shl    %cl,%eax
  801e88:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e8c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e90:	89 f1                	mov    %esi,%ecx
  801e92:	d3 e8                	shr    %cl,%eax
  801e94:	09 d0                	or     %edx,%eax
  801e96:	d3 eb                	shr    %cl,%ebx
  801e98:	89 da                	mov    %ebx,%edx
  801e9a:	f7 f7                	div    %edi
  801e9c:	89 d3                	mov    %edx,%ebx
  801e9e:	f7 24 24             	mull   (%esp)
  801ea1:	89 c6                	mov    %eax,%esi
  801ea3:	89 d1                	mov    %edx,%ecx
  801ea5:	39 d3                	cmp    %edx,%ebx
  801ea7:	0f 82 87 00 00 00    	jb     801f34 <__umoddi3+0x134>
  801ead:	0f 84 91 00 00 00    	je     801f44 <__umoddi3+0x144>
  801eb3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801eb7:	29 f2                	sub    %esi,%edx
  801eb9:	19 cb                	sbb    %ecx,%ebx
  801ebb:	89 d8                	mov    %ebx,%eax
  801ebd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ec1:	d3 e0                	shl    %cl,%eax
  801ec3:	89 e9                	mov    %ebp,%ecx
  801ec5:	d3 ea                	shr    %cl,%edx
  801ec7:	09 d0                	or     %edx,%eax
  801ec9:	89 e9                	mov    %ebp,%ecx
  801ecb:	d3 eb                	shr    %cl,%ebx
  801ecd:	89 da                	mov    %ebx,%edx
  801ecf:	83 c4 1c             	add    $0x1c,%esp
  801ed2:	5b                   	pop    %ebx
  801ed3:	5e                   	pop    %esi
  801ed4:	5f                   	pop    %edi
  801ed5:	5d                   	pop    %ebp
  801ed6:	c3                   	ret    
  801ed7:	90                   	nop
  801ed8:	89 fd                	mov    %edi,%ebp
  801eda:	85 ff                	test   %edi,%edi
  801edc:	75 0b                	jne    801ee9 <__umoddi3+0xe9>
  801ede:	b8 01 00 00 00       	mov    $0x1,%eax
  801ee3:	31 d2                	xor    %edx,%edx
  801ee5:	f7 f7                	div    %edi
  801ee7:	89 c5                	mov    %eax,%ebp
  801ee9:	89 f0                	mov    %esi,%eax
  801eeb:	31 d2                	xor    %edx,%edx
  801eed:	f7 f5                	div    %ebp
  801eef:	89 c8                	mov    %ecx,%eax
  801ef1:	f7 f5                	div    %ebp
  801ef3:	89 d0                	mov    %edx,%eax
  801ef5:	e9 44 ff ff ff       	jmp    801e3e <__umoddi3+0x3e>
  801efa:	66 90                	xchg   %ax,%ax
  801efc:	89 c8                	mov    %ecx,%eax
  801efe:	89 f2                	mov    %esi,%edx
  801f00:	83 c4 1c             	add    $0x1c,%esp
  801f03:	5b                   	pop    %ebx
  801f04:	5e                   	pop    %esi
  801f05:	5f                   	pop    %edi
  801f06:	5d                   	pop    %ebp
  801f07:	c3                   	ret    
  801f08:	3b 04 24             	cmp    (%esp),%eax
  801f0b:	72 06                	jb     801f13 <__umoddi3+0x113>
  801f0d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f11:	77 0f                	ja     801f22 <__umoddi3+0x122>
  801f13:	89 f2                	mov    %esi,%edx
  801f15:	29 f9                	sub    %edi,%ecx
  801f17:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f1b:	89 14 24             	mov    %edx,(%esp)
  801f1e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f22:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f26:	8b 14 24             	mov    (%esp),%edx
  801f29:	83 c4 1c             	add    $0x1c,%esp
  801f2c:	5b                   	pop    %ebx
  801f2d:	5e                   	pop    %esi
  801f2e:	5f                   	pop    %edi
  801f2f:	5d                   	pop    %ebp
  801f30:	c3                   	ret    
  801f31:	8d 76 00             	lea    0x0(%esi),%esi
  801f34:	2b 04 24             	sub    (%esp),%eax
  801f37:	19 fa                	sbb    %edi,%edx
  801f39:	89 d1                	mov    %edx,%ecx
  801f3b:	89 c6                	mov    %eax,%esi
  801f3d:	e9 71 ff ff ff       	jmp    801eb3 <__umoddi3+0xb3>
  801f42:	66 90                	xchg   %ax,%ax
  801f44:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f48:	72 ea                	jb     801f34 <__umoddi3+0x134>
  801f4a:	89 d9                	mov    %ebx,%ecx
  801f4c:	e9 62 ff ff ff       	jmp    801eb3 <__umoddi3+0xb3>
