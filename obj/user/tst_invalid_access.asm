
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
  800058:	68 80 1f 80 00       	push   $0x801f80
  80005d:	6a 03                	push   $0x3
  80005f:	e8 d0 05 00 00       	call   800634 <cprintf_colored>
  800064:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan, "%~=================================================================\n");
  800067:	83 ec 08             	sub    $0x8,%esp
  80006a:	68 c8 1f 80 00       	push   $0x801fc8
  80006f:	6a 03                	push   $0x3
  800071:	e8 be 05 00 00       	call   800634 <cprintf_colored>
  800076:	83 c4 10             	add    $0x10,%esp
	rsttst();
  800079:	e8 fd 17 00 00       	call   80187b <rsttst>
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
  8000a2:	68 0d 20 80 00       	push   $0x80200d
  8000a7:	e8 b9 16 00 00       	call   801765 <sys_create_env>
  8000ac:	83 c4 10             	add    $0x10,%esp
  8000af:	89 45 e0             	mov    %eax,-0x20(%ebp)
	sys_run_env(ID1);
  8000b2:	83 ec 0c             	sub    $0xc,%esp
  8000b5:	ff 75 e0             	pushl  -0x20(%ebp)
  8000b8:	e8 c6 16 00 00       	call   801783 <sys_run_env>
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
  8000e4:	68 18 20 80 00       	push   $0x802018
  8000e9:	e8 77 16 00 00       	call   801765 <sys_create_env>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	sys_run_env(ID2);
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8000fa:	e8 84 16 00 00       	call   801783 <sys_run_env>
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
  800126:	68 23 20 80 00       	push   $0x802023
  80012b:	e8 35 16 00 00       	call   801765 <sys_create_env>
  800130:	83 c4 10             	add    $0x10,%esp
  800133:	89 45 d8             	mov    %eax,-0x28(%ebp)
	sys_run_env(ID3);
  800136:	83 ec 0c             	sub    $0xc,%esp
  800139:	ff 75 d8             	pushl  -0x28(%ebp)
  80013c:	e8 42 16 00 00       	call   801783 <sys_run_env>
  800141:	83 c4 10             	add    $0x10,%esp
	env_sleep(10000);
  800144:	83 ec 0c             	sub    $0xc,%esp
  800147:	68 10 27 00 00       	push   $0x2710
  80014c:	e8 0e 19 00 00       	call   801a5f <env_sleep>
  800151:	83 c4 10             	add    $0x10,%esp

	char isKernPanicCmd[100] = "__IsKernPanic__" ;
  800154:	8d 85 70 ff ff ff    	lea    -0x90(%ebp),%eax
  80015a:	bb b3 21 80 00       	mov    $0x8021b3,%ebx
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
  800198:	e8 36 18 00 00       	call   8019d3 <sys_utilities>
  80019d:	83 c4 10             	add    $0x10,%esp
	if (gettst() != 0 || isKernPanic)
  8001a0:	e8 50 17 00 00       	call   8018f5 <gettst>
  8001a5:	85 c0                	test   %eax,%eax
  8001a7:	75 0a                	jne    8001b3 <_main+0x17b>
  8001a9:	8b 85 6c ff ff ff    	mov    -0x94(%ebp),%eax
  8001af:	85 c0                	test   %eax,%eax
  8001b1:	74 14                	je     8001c7 <_main+0x18f>
		cprintf_colored(TEXT_TESTERR_CLR, "\n%~PART I... Failed.\n");
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	68 2e 20 80 00       	push   $0x80202e
  8001bb:	6a 0c                	push   $0xc
  8001bd:	e8 72 04 00 00       	call   800634 <cprintf_colored>
  8001c2:	83 c4 10             	add    $0x10,%esp
  8001c5:	eb 16                	jmp    8001dd <_main+0x1a5>
	else
	{
		cprintf_colored(TEXT_green, "\n%~PART I... completed successfully\n\n");
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	68 44 20 80 00       	push   $0x802044
  8001cf:	6a 02                	push   $0x2
  8001d1:	e8 5e 04 00 00       	call   800634 <cprintf_colored>
  8001d6:	83 c4 10             	add    $0x10,%esp
		eval += 70;
  8001d9:	83 45 e4 46          	addl   $0x46,-0x1c(%ebp)
	}

	cprintf_colored(TEXT_cyan, "%~PART II: PLACEMENT: Test the Invalid Access to a NON-EXIST page in Page File, Stack & Heap: [30%]\n");
  8001dd:	83 ec 08             	sub    $0x8,%esp
  8001e0:	68 6c 20 80 00       	push   $0x80206c
  8001e5:	6a 03                	push   $0x3
  8001e7:	e8 48 04 00 00       	call   800634 <cprintf_colored>
  8001ec:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan, "%~=================================================================================================\n");
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	68 d4 20 80 00       	push   $0x8020d4
  8001f7:	6a 03                	push   $0x3
  8001f9:	e8 36 04 00 00       	call   800634 <cprintf_colored>
  8001fe:	83 c4 10             	add    $0x10,%esp

	rsttst();
  800201:	e8 75 16 00 00       	call   80187b <rsttst>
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
  80022a:	68 39 21 80 00       	push   $0x802139
  80022f:	e8 31 15 00 00       	call   801765 <sys_create_env>
  800234:	83 c4 10             	add    $0x10,%esp
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	sys_run_env(ID4);
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	ff 75 d4             	pushl  -0x2c(%ebp)
  800240:	e8 3e 15 00 00       	call   801783 <sys_run_env>
  800245:	83 c4 10             	add    $0x10,%esp

	env_sleep(10000);
  800248:	83 ec 0c             	sub    $0xc,%esp
  80024b:	68 10 27 00 00       	push   $0x2710
  800250:	e8 0a 18 00 00       	call   801a5f <env_sleep>
  800255:	83 c4 10             	add    $0x10,%esp

	if (gettst() != 1)
  800258:	e8 98 16 00 00       	call   8018f5 <gettst>
  80025d:	83 f8 01             	cmp    $0x1,%eax
  800260:	74 14                	je     800276 <_main+0x23e>
		cprintf_colored(TEXT_TESTERR_CLR, "\n%~PART II... Failed.\n");
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	68 44 21 80 00       	push   $0x802144
  80026a:	6a 0c                	push   $0xc
  80026c:	e8 c3 03 00 00       	call   800634 <cprintf_colored>
  800271:	83 c4 10             	add    $0x10,%esp
  800274:	eb 16                	jmp    80028c <_main+0x254>
	else
	{
		cprintf_colored(TEXT_green, "\n%~PART II... completed successfully\n\n");
  800276:	83 ec 08             	sub    $0x8,%esp
  800279:	68 5c 21 80 00       	push   $0x80215c
  80027e:	6a 02                	push   $0x2
  800280:	e8 af 03 00 00       	call   800634 <cprintf_colored>
  800285:	83 c4 10             	add    $0x10,%esp
		eval += 30;
  800288:	83 45 e4 1e          	addl   $0x1e,-0x1c(%ebp)
	}
	cprintf_colored(TEXT_light_green, "%~\ntest invalid access completed. Eval = %d%\n\n", eval);
  80028c:	83 ec 04             	sub    $0x4,%esp
  80028f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800292:	68 84 21 80 00       	push   $0x802184
  800297:	6a 0a                	push   $0xa
  800299:	e8 96 03 00 00       	call   800634 <cprintf_colored>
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
  8002b6:	e8 18 15 00 00       	call   8017d3 <sys_getenvindex>
  8002bb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002be:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002c1:	89 d0                	mov    %edx,%eax
  8002c3:	c1 e0 03             	shl    $0x3,%eax
  8002c6:	01 d0                	add    %edx,%eax
  8002c8:	c1 e0 05             	shl    $0x5,%eax
  8002cb:	01 d0                	add    %edx,%eax
  8002cd:	c1 e0 04             	shl    $0x4,%eax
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
  80031b:	0f 84 d4 01 00 00    	je     8004f5 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800321:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800327:	bb 93 23 80 00       	mov    $0x802393,%ebx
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
  80035f:	e8 6f 16 00 00       	call   8019d3 <sys_utilities>
  800364:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800367:	e8 ef 11 00 00       	call   80155b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80036c:	83 ec 0c             	sub    $0xc,%esp
  80036f:	68 30 22 80 00       	push   $0x802230
  800374:	e8 8e 02 00 00       	call   800607 <cprintf>
  800379:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80037c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80037f:	85 c0                	test   %eax,%eax
  800381:	74 58                	je     8003db <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800383:	e8 69 16 00 00       	call   8019f1 <sys_get_optimal_num_faults>
  800388:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80038b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800391:	bb f7 23 80 00       	mov    $0x8023f7,%ebx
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
  8003be:	e8 10 16 00 00       	call   8019d3 <sys_utilities>
  8003c3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003c6:	83 ec 08             	sub    $0x8,%esp
  8003c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8003cc:	68 58 22 80 00       	push   $0x802258
  8003d1:	e8 31 02 00 00       	call   800607 <cprintf>
  8003d6:	83 c4 10             	add    $0x10,%esp
  8003d9:	eb 59                	jmp    800434 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003db:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e0:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  8003e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003eb:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  8003f1:	83 ec 04             	sub    $0x4,%esp
  8003f4:	52                   	push   %edx
  8003f5:	50                   	push   %eax
  8003f6:	68 7c 22 80 00       	push   $0x80227c
  8003fb:	e8 07 02 00 00       	call   800607 <cprintf>
  800400:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800403:	a1 20 30 80 00       	mov    0x803020,%eax
  800408:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  80040e:	a1 20 30 80 00       	mov    0x803020,%eax
  800413:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800419:	a1 20 30 80 00       	mov    0x803020,%eax
  80041e:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800424:	51                   	push   %ecx
  800425:	52                   	push   %edx
  800426:	50                   	push   %eax
  800427:	68 a8 22 80 00       	push   $0x8022a8
  80042c:	e8 d6 01 00 00       	call   800607 <cprintf>
  800431:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800434:	a1 20 30 80 00       	mov    0x803020,%eax
  800439:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80043f:	83 ec 08             	sub    $0x8,%esp
  800442:	50                   	push   %eax
  800443:	68 05 23 80 00       	push   $0x802305
  800448:	e8 ba 01 00 00       	call   800607 <cprintf>
  80044d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800450:	83 ec 0c             	sub    $0xc,%esp
  800453:	68 1e 23 80 00       	push   $0x80231e
  800458:	e8 aa 01 00 00       	call   800607 <cprintf>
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
  800482:	68 3a 23 80 00       	push   $0x80233a
  800487:	e8 7b 01 00 00       	call   800607 <cprintf>
  80048c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80048f:	ff 45 e4             	incl   -0x1c(%ebp)
  800492:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800496:	7e d1                	jle    800469 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800498:	83 ec 0c             	sub    $0xc,%esp
  80049b:	68 49 23 80 00       	push   $0x802349
  8004a0:	e8 62 01 00 00       	call   800607 <cprintf>
  8004a5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ad:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8004b3:	83 ec 08             	sub    $0x8,%esp
  8004b6:	50                   	push   %eax
  8004b7:	68 50 23 80 00       	push   $0x802350
  8004bc:	e8 46 01 00 00       	call   800607 <cprintf>
  8004c1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004c4:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c9:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004cf:	83 ec 08             	sub    $0x8,%esp
  8004d2:	50                   	push   %eax
  8004d3:	68 70 23 80 00       	push   $0x802370
  8004d8:	e8 2a 01 00 00       	call   800607 <cprintf>
  8004dd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004e0:	83 ec 0c             	sub    $0xc,%esp
  8004e3:	68 30 22 80 00       	push   $0x802230
  8004e8:	e8 1a 01 00 00       	call   800607 <cprintf>
  8004ed:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004f0:	e8 80 10 00 00       	call   801575 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004f5:	e8 1f 00 00 00       	call   800519 <exit>
}
  8004fa:	90                   	nop
  8004fb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004fe:	5b                   	pop    %ebx
  8004ff:	5e                   	pop    %esi
  800500:	5f                   	pop    %edi
  800501:	5d                   	pop    %ebp
  800502:	c3                   	ret    

00800503 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800503:	55                   	push   %ebp
  800504:	89 e5                	mov    %esp,%ebp
  800506:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800509:	83 ec 0c             	sub    $0xc,%esp
  80050c:	6a 00                	push   $0x0
  80050e:	e8 8c 12 00 00       	call   80179f <sys_destroy_env>
  800513:	83 c4 10             	add    $0x10,%esp
}
  800516:	90                   	nop
  800517:	c9                   	leave  
  800518:	c3                   	ret    

00800519 <exit>:

void
exit(void)
{
  800519:	55                   	push   %ebp
  80051a:	89 e5                	mov    %esp,%ebp
  80051c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80051f:	e8 e1 12 00 00       	call   801805 <sys_exit_env>
}
  800524:	90                   	nop
  800525:	c9                   	leave  
  800526:	c3                   	ret    

00800527 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800527:	55                   	push   %ebp
  800528:	89 e5                	mov    %esp,%ebp
  80052a:	53                   	push   %ebx
  80052b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80052e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800531:	8b 00                	mov    (%eax),%eax
  800533:	8d 48 01             	lea    0x1(%eax),%ecx
  800536:	8b 55 0c             	mov    0xc(%ebp),%edx
  800539:	89 0a                	mov    %ecx,(%edx)
  80053b:	8b 55 08             	mov    0x8(%ebp),%edx
  80053e:	88 d1                	mov    %dl,%cl
  800540:	8b 55 0c             	mov    0xc(%ebp),%edx
  800543:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800547:	8b 45 0c             	mov    0xc(%ebp),%eax
  80054a:	8b 00                	mov    (%eax),%eax
  80054c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800551:	75 30                	jne    800583 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800553:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800559:	a0 40 30 80 00       	mov    0x803040,%al
  80055e:	0f b6 c0             	movzbl %al,%eax
  800561:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800564:	8b 09                	mov    (%ecx),%ecx
  800566:	89 cb                	mov    %ecx,%ebx
  800568:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80056b:	83 c1 08             	add    $0x8,%ecx
  80056e:	52                   	push   %edx
  80056f:	50                   	push   %eax
  800570:	53                   	push   %ebx
  800571:	51                   	push   %ecx
  800572:	e8 a0 0f 00 00       	call   801517 <sys_cputs>
  800577:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80057a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800583:	8b 45 0c             	mov    0xc(%ebp),%eax
  800586:	8b 40 04             	mov    0x4(%eax),%eax
  800589:	8d 50 01             	lea    0x1(%eax),%edx
  80058c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80058f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800592:	90                   	nop
  800593:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800596:	c9                   	leave  
  800597:	c3                   	ret    

00800598 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800598:	55                   	push   %ebp
  800599:	89 e5                	mov    %esp,%ebp
  80059b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005a1:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005a8:	00 00 00 
	b.cnt = 0;
  8005ab:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005b2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005b5:	ff 75 0c             	pushl  0xc(%ebp)
  8005b8:	ff 75 08             	pushl  0x8(%ebp)
  8005bb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005c1:	50                   	push   %eax
  8005c2:	68 27 05 80 00       	push   $0x800527
  8005c7:	e8 5a 02 00 00       	call   800826 <vprintfmt>
  8005cc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005cf:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8005d5:	a0 40 30 80 00       	mov    0x803040,%al
  8005da:	0f b6 c0             	movzbl %al,%eax
  8005dd:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005e3:	52                   	push   %edx
  8005e4:	50                   	push   %eax
  8005e5:	51                   	push   %ecx
  8005e6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005ec:	83 c0 08             	add    $0x8,%eax
  8005ef:	50                   	push   %eax
  8005f0:	e8 22 0f 00 00       	call   801517 <sys_cputs>
  8005f5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005f8:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005ff:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800605:	c9                   	leave  
  800606:	c3                   	ret    

00800607 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800607:	55                   	push   %ebp
  800608:	89 e5                	mov    %esp,%ebp
  80060a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80060d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800614:	8d 45 0c             	lea    0xc(%ebp),%eax
  800617:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80061a:	8b 45 08             	mov    0x8(%ebp),%eax
  80061d:	83 ec 08             	sub    $0x8,%esp
  800620:	ff 75 f4             	pushl  -0xc(%ebp)
  800623:	50                   	push   %eax
  800624:	e8 6f ff ff ff       	call   800598 <vcprintf>
  800629:	83 c4 10             	add    $0x10,%esp
  80062c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80062f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800632:	c9                   	leave  
  800633:	c3                   	ret    

00800634 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800634:	55                   	push   %ebp
  800635:	89 e5                	mov    %esp,%ebp
  800637:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80063a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800641:	8b 45 08             	mov    0x8(%ebp),%eax
  800644:	c1 e0 08             	shl    $0x8,%eax
  800647:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80064c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80064f:	83 c0 04             	add    $0x4,%eax
  800652:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800655:	8b 45 0c             	mov    0xc(%ebp),%eax
  800658:	83 ec 08             	sub    $0x8,%esp
  80065b:	ff 75 f4             	pushl  -0xc(%ebp)
  80065e:	50                   	push   %eax
  80065f:	e8 34 ff ff ff       	call   800598 <vcprintf>
  800664:	83 c4 10             	add    $0x10,%esp
  800667:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80066a:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800671:	07 00 00 

	return cnt;
  800674:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800677:	c9                   	leave  
  800678:	c3                   	ret    

00800679 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800679:	55                   	push   %ebp
  80067a:	89 e5                	mov    %esp,%ebp
  80067c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80067f:	e8 d7 0e 00 00       	call   80155b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800684:	8d 45 0c             	lea    0xc(%ebp),%eax
  800687:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80068a:	8b 45 08             	mov    0x8(%ebp),%eax
  80068d:	83 ec 08             	sub    $0x8,%esp
  800690:	ff 75 f4             	pushl  -0xc(%ebp)
  800693:	50                   	push   %eax
  800694:	e8 ff fe ff ff       	call   800598 <vcprintf>
  800699:	83 c4 10             	add    $0x10,%esp
  80069c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80069f:	e8 d1 0e 00 00       	call   801575 <sys_unlock_cons>
	return cnt;
  8006a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a7:	c9                   	leave  
  8006a8:	c3                   	ret    

008006a9 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a9:	55                   	push   %ebp
  8006aa:	89 e5                	mov    %esp,%ebp
  8006ac:	53                   	push   %ebx
  8006ad:	83 ec 14             	sub    $0x14,%esp
  8006b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8006b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006bc:	8b 45 18             	mov    0x18(%ebp),%eax
  8006bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8006c4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c7:	77 55                	ja     80071e <printnum+0x75>
  8006c9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006cc:	72 05                	jb     8006d3 <printnum+0x2a>
  8006ce:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006d1:	77 4b                	ja     80071e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006d3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006d6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d9:	8b 45 18             	mov    0x18(%ebp),%eax
  8006dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8006e1:	52                   	push   %edx
  8006e2:	50                   	push   %eax
  8006e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e6:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e9:	e8 1e 16 00 00       	call   801d0c <__udivdi3>
  8006ee:	83 c4 10             	add    $0x10,%esp
  8006f1:	83 ec 04             	sub    $0x4,%esp
  8006f4:	ff 75 20             	pushl  0x20(%ebp)
  8006f7:	53                   	push   %ebx
  8006f8:	ff 75 18             	pushl  0x18(%ebp)
  8006fb:	52                   	push   %edx
  8006fc:	50                   	push   %eax
  8006fd:	ff 75 0c             	pushl  0xc(%ebp)
  800700:	ff 75 08             	pushl  0x8(%ebp)
  800703:	e8 a1 ff ff ff       	call   8006a9 <printnum>
  800708:	83 c4 20             	add    $0x20,%esp
  80070b:	eb 1a                	jmp    800727 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80070d:	83 ec 08             	sub    $0x8,%esp
  800710:	ff 75 0c             	pushl  0xc(%ebp)
  800713:	ff 75 20             	pushl  0x20(%ebp)
  800716:	8b 45 08             	mov    0x8(%ebp),%eax
  800719:	ff d0                	call   *%eax
  80071b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80071e:	ff 4d 1c             	decl   0x1c(%ebp)
  800721:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800725:	7f e6                	jg     80070d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800727:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80072a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80072f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800732:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800735:	53                   	push   %ebx
  800736:	51                   	push   %ecx
  800737:	52                   	push   %edx
  800738:	50                   	push   %eax
  800739:	e8 de 16 00 00       	call   801e1c <__umoddi3>
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	05 74 26 80 00       	add    $0x802674,%eax
  800746:	8a 00                	mov    (%eax),%al
  800748:	0f be c0             	movsbl %al,%eax
  80074b:	83 ec 08             	sub    $0x8,%esp
  80074e:	ff 75 0c             	pushl  0xc(%ebp)
  800751:	50                   	push   %eax
  800752:	8b 45 08             	mov    0x8(%ebp),%eax
  800755:	ff d0                	call   *%eax
  800757:	83 c4 10             	add    $0x10,%esp
}
  80075a:	90                   	nop
  80075b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80075e:	c9                   	leave  
  80075f:	c3                   	ret    

00800760 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800760:	55                   	push   %ebp
  800761:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800763:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800767:	7e 1c                	jle    800785 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800769:	8b 45 08             	mov    0x8(%ebp),%eax
  80076c:	8b 00                	mov    (%eax),%eax
  80076e:	8d 50 08             	lea    0x8(%eax),%edx
  800771:	8b 45 08             	mov    0x8(%ebp),%eax
  800774:	89 10                	mov    %edx,(%eax)
  800776:	8b 45 08             	mov    0x8(%ebp),%eax
  800779:	8b 00                	mov    (%eax),%eax
  80077b:	83 e8 08             	sub    $0x8,%eax
  80077e:	8b 50 04             	mov    0x4(%eax),%edx
  800781:	8b 00                	mov    (%eax),%eax
  800783:	eb 40                	jmp    8007c5 <getuint+0x65>
	else if (lflag)
  800785:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800789:	74 1e                	je     8007a9 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80078b:	8b 45 08             	mov    0x8(%ebp),%eax
  80078e:	8b 00                	mov    (%eax),%eax
  800790:	8d 50 04             	lea    0x4(%eax),%edx
  800793:	8b 45 08             	mov    0x8(%ebp),%eax
  800796:	89 10                	mov    %edx,(%eax)
  800798:	8b 45 08             	mov    0x8(%ebp),%eax
  80079b:	8b 00                	mov    (%eax),%eax
  80079d:	83 e8 04             	sub    $0x4,%eax
  8007a0:	8b 00                	mov    (%eax),%eax
  8007a2:	ba 00 00 00 00       	mov    $0x0,%edx
  8007a7:	eb 1c                	jmp    8007c5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	8b 00                	mov    (%eax),%eax
  8007ae:	8d 50 04             	lea    0x4(%eax),%edx
  8007b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b4:	89 10                	mov    %edx,(%eax)
  8007b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b9:	8b 00                	mov    (%eax),%eax
  8007bb:	83 e8 04             	sub    $0x4,%eax
  8007be:	8b 00                	mov    (%eax),%eax
  8007c0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007c5:	5d                   	pop    %ebp
  8007c6:	c3                   	ret    

008007c7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007c7:	55                   	push   %ebp
  8007c8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007ca:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007ce:	7e 1c                	jle    8007ec <getint+0x25>
		return va_arg(*ap, long long);
  8007d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d3:	8b 00                	mov    (%eax),%eax
  8007d5:	8d 50 08             	lea    0x8(%eax),%edx
  8007d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007db:	89 10                	mov    %edx,(%eax)
  8007dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e0:	8b 00                	mov    (%eax),%eax
  8007e2:	83 e8 08             	sub    $0x8,%eax
  8007e5:	8b 50 04             	mov    0x4(%eax),%edx
  8007e8:	8b 00                	mov    (%eax),%eax
  8007ea:	eb 38                	jmp    800824 <getint+0x5d>
	else if (lflag)
  8007ec:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007f0:	74 1a                	je     80080c <getint+0x45>
		return va_arg(*ap, long);
  8007f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f5:	8b 00                	mov    (%eax),%eax
  8007f7:	8d 50 04             	lea    0x4(%eax),%edx
  8007fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fd:	89 10                	mov    %edx,(%eax)
  8007ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800802:	8b 00                	mov    (%eax),%eax
  800804:	83 e8 04             	sub    $0x4,%eax
  800807:	8b 00                	mov    (%eax),%eax
  800809:	99                   	cltd   
  80080a:	eb 18                	jmp    800824 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	8b 00                	mov    (%eax),%eax
  800811:	8d 50 04             	lea    0x4(%eax),%edx
  800814:	8b 45 08             	mov    0x8(%ebp),%eax
  800817:	89 10                	mov    %edx,(%eax)
  800819:	8b 45 08             	mov    0x8(%ebp),%eax
  80081c:	8b 00                	mov    (%eax),%eax
  80081e:	83 e8 04             	sub    $0x4,%eax
  800821:	8b 00                	mov    (%eax),%eax
  800823:	99                   	cltd   
}
  800824:	5d                   	pop    %ebp
  800825:	c3                   	ret    

00800826 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800826:	55                   	push   %ebp
  800827:	89 e5                	mov    %esp,%ebp
  800829:	56                   	push   %esi
  80082a:	53                   	push   %ebx
  80082b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80082e:	eb 17                	jmp    800847 <vprintfmt+0x21>
			if (ch == '\0')
  800830:	85 db                	test   %ebx,%ebx
  800832:	0f 84 c1 03 00 00    	je     800bf9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800838:	83 ec 08             	sub    $0x8,%esp
  80083b:	ff 75 0c             	pushl  0xc(%ebp)
  80083e:	53                   	push   %ebx
  80083f:	8b 45 08             	mov    0x8(%ebp),%eax
  800842:	ff d0                	call   *%eax
  800844:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800847:	8b 45 10             	mov    0x10(%ebp),%eax
  80084a:	8d 50 01             	lea    0x1(%eax),%edx
  80084d:	89 55 10             	mov    %edx,0x10(%ebp)
  800850:	8a 00                	mov    (%eax),%al
  800852:	0f b6 d8             	movzbl %al,%ebx
  800855:	83 fb 25             	cmp    $0x25,%ebx
  800858:	75 d6                	jne    800830 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80085a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80085e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800865:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80086c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800873:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80087a:	8b 45 10             	mov    0x10(%ebp),%eax
  80087d:	8d 50 01             	lea    0x1(%eax),%edx
  800880:	89 55 10             	mov    %edx,0x10(%ebp)
  800883:	8a 00                	mov    (%eax),%al
  800885:	0f b6 d8             	movzbl %al,%ebx
  800888:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80088b:	83 f8 5b             	cmp    $0x5b,%eax
  80088e:	0f 87 3d 03 00 00    	ja     800bd1 <vprintfmt+0x3ab>
  800894:	8b 04 85 98 26 80 00 	mov    0x802698(,%eax,4),%eax
  80089b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80089d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008a1:	eb d7                	jmp    80087a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008a3:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008a7:	eb d1                	jmp    80087a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008b0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008b3:	89 d0                	mov    %edx,%eax
  8008b5:	c1 e0 02             	shl    $0x2,%eax
  8008b8:	01 d0                	add    %edx,%eax
  8008ba:	01 c0                	add    %eax,%eax
  8008bc:	01 d8                	add    %ebx,%eax
  8008be:	83 e8 30             	sub    $0x30,%eax
  8008c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c7:	8a 00                	mov    (%eax),%al
  8008c9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008cc:	83 fb 2f             	cmp    $0x2f,%ebx
  8008cf:	7e 3e                	jle    80090f <vprintfmt+0xe9>
  8008d1:	83 fb 39             	cmp    $0x39,%ebx
  8008d4:	7f 39                	jg     80090f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008d6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d9:	eb d5                	jmp    8008b0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008db:	8b 45 14             	mov    0x14(%ebp),%eax
  8008de:	83 c0 04             	add    $0x4,%eax
  8008e1:	89 45 14             	mov    %eax,0x14(%ebp)
  8008e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e7:	83 e8 04             	sub    $0x4,%eax
  8008ea:	8b 00                	mov    (%eax),%eax
  8008ec:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008ef:	eb 1f                	jmp    800910 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008f5:	79 83                	jns    80087a <vprintfmt+0x54>
				width = 0;
  8008f7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008fe:	e9 77 ff ff ff       	jmp    80087a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800903:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80090a:	e9 6b ff ff ff       	jmp    80087a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80090f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800910:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800914:	0f 89 60 ff ff ff    	jns    80087a <vprintfmt+0x54>
				width = precision, precision = -1;
  80091a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80091d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800920:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800927:	e9 4e ff ff ff       	jmp    80087a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80092c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80092f:	e9 46 ff ff ff       	jmp    80087a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800934:	8b 45 14             	mov    0x14(%ebp),%eax
  800937:	83 c0 04             	add    $0x4,%eax
  80093a:	89 45 14             	mov    %eax,0x14(%ebp)
  80093d:	8b 45 14             	mov    0x14(%ebp),%eax
  800940:	83 e8 04             	sub    $0x4,%eax
  800943:	8b 00                	mov    (%eax),%eax
  800945:	83 ec 08             	sub    $0x8,%esp
  800948:	ff 75 0c             	pushl  0xc(%ebp)
  80094b:	50                   	push   %eax
  80094c:	8b 45 08             	mov    0x8(%ebp),%eax
  80094f:	ff d0                	call   *%eax
  800951:	83 c4 10             	add    $0x10,%esp
			break;
  800954:	e9 9b 02 00 00       	jmp    800bf4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800959:	8b 45 14             	mov    0x14(%ebp),%eax
  80095c:	83 c0 04             	add    $0x4,%eax
  80095f:	89 45 14             	mov    %eax,0x14(%ebp)
  800962:	8b 45 14             	mov    0x14(%ebp),%eax
  800965:	83 e8 04             	sub    $0x4,%eax
  800968:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80096a:	85 db                	test   %ebx,%ebx
  80096c:	79 02                	jns    800970 <vprintfmt+0x14a>
				err = -err;
  80096e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800970:	83 fb 64             	cmp    $0x64,%ebx
  800973:	7f 0b                	jg     800980 <vprintfmt+0x15a>
  800975:	8b 34 9d e0 24 80 00 	mov    0x8024e0(,%ebx,4),%esi
  80097c:	85 f6                	test   %esi,%esi
  80097e:	75 19                	jne    800999 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800980:	53                   	push   %ebx
  800981:	68 85 26 80 00       	push   $0x802685
  800986:	ff 75 0c             	pushl  0xc(%ebp)
  800989:	ff 75 08             	pushl  0x8(%ebp)
  80098c:	e8 70 02 00 00       	call   800c01 <printfmt>
  800991:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800994:	e9 5b 02 00 00       	jmp    800bf4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800999:	56                   	push   %esi
  80099a:	68 8e 26 80 00       	push   $0x80268e
  80099f:	ff 75 0c             	pushl  0xc(%ebp)
  8009a2:	ff 75 08             	pushl  0x8(%ebp)
  8009a5:	e8 57 02 00 00       	call   800c01 <printfmt>
  8009aa:	83 c4 10             	add    $0x10,%esp
			break;
  8009ad:	e9 42 02 00 00       	jmp    800bf4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b5:	83 c0 04             	add    $0x4,%eax
  8009b8:	89 45 14             	mov    %eax,0x14(%ebp)
  8009bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8009be:	83 e8 04             	sub    $0x4,%eax
  8009c1:	8b 30                	mov    (%eax),%esi
  8009c3:	85 f6                	test   %esi,%esi
  8009c5:	75 05                	jne    8009cc <vprintfmt+0x1a6>
				p = "(null)";
  8009c7:	be 91 26 80 00       	mov    $0x802691,%esi
			if (width > 0 && padc != '-')
  8009cc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009d0:	7e 6d                	jle    800a3f <vprintfmt+0x219>
  8009d2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009d6:	74 67                	je     800a3f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009db:	83 ec 08             	sub    $0x8,%esp
  8009de:	50                   	push   %eax
  8009df:	56                   	push   %esi
  8009e0:	e8 1e 03 00 00       	call   800d03 <strnlen>
  8009e5:	83 c4 10             	add    $0x10,%esp
  8009e8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009eb:	eb 16                	jmp    800a03 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009ed:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009f1:	83 ec 08             	sub    $0x8,%esp
  8009f4:	ff 75 0c             	pushl  0xc(%ebp)
  8009f7:	50                   	push   %eax
  8009f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fb:	ff d0                	call   *%eax
  8009fd:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a00:	ff 4d e4             	decl   -0x1c(%ebp)
  800a03:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a07:	7f e4                	jg     8009ed <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a09:	eb 34                	jmp    800a3f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a0b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a0f:	74 1c                	je     800a2d <vprintfmt+0x207>
  800a11:	83 fb 1f             	cmp    $0x1f,%ebx
  800a14:	7e 05                	jle    800a1b <vprintfmt+0x1f5>
  800a16:	83 fb 7e             	cmp    $0x7e,%ebx
  800a19:	7e 12                	jle    800a2d <vprintfmt+0x207>
					putch('?', putdat);
  800a1b:	83 ec 08             	sub    $0x8,%esp
  800a1e:	ff 75 0c             	pushl  0xc(%ebp)
  800a21:	6a 3f                	push   $0x3f
  800a23:	8b 45 08             	mov    0x8(%ebp),%eax
  800a26:	ff d0                	call   *%eax
  800a28:	83 c4 10             	add    $0x10,%esp
  800a2b:	eb 0f                	jmp    800a3c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a2d:	83 ec 08             	sub    $0x8,%esp
  800a30:	ff 75 0c             	pushl  0xc(%ebp)
  800a33:	53                   	push   %ebx
  800a34:	8b 45 08             	mov    0x8(%ebp),%eax
  800a37:	ff d0                	call   *%eax
  800a39:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a3c:	ff 4d e4             	decl   -0x1c(%ebp)
  800a3f:	89 f0                	mov    %esi,%eax
  800a41:	8d 70 01             	lea    0x1(%eax),%esi
  800a44:	8a 00                	mov    (%eax),%al
  800a46:	0f be d8             	movsbl %al,%ebx
  800a49:	85 db                	test   %ebx,%ebx
  800a4b:	74 24                	je     800a71 <vprintfmt+0x24b>
  800a4d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a51:	78 b8                	js     800a0b <vprintfmt+0x1e5>
  800a53:	ff 4d e0             	decl   -0x20(%ebp)
  800a56:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a5a:	79 af                	jns    800a0b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a5c:	eb 13                	jmp    800a71 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	ff 75 0c             	pushl  0xc(%ebp)
  800a64:	6a 20                	push   $0x20
  800a66:	8b 45 08             	mov    0x8(%ebp),%eax
  800a69:	ff d0                	call   *%eax
  800a6b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a6e:	ff 4d e4             	decl   -0x1c(%ebp)
  800a71:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a75:	7f e7                	jg     800a5e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a77:	e9 78 01 00 00       	jmp    800bf4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a7c:	83 ec 08             	sub    $0x8,%esp
  800a7f:	ff 75 e8             	pushl  -0x18(%ebp)
  800a82:	8d 45 14             	lea    0x14(%ebp),%eax
  800a85:	50                   	push   %eax
  800a86:	e8 3c fd ff ff       	call   8007c7 <getint>
  800a8b:	83 c4 10             	add    $0x10,%esp
  800a8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a91:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a9a:	85 d2                	test   %edx,%edx
  800a9c:	79 23                	jns    800ac1 <vprintfmt+0x29b>
				putch('-', putdat);
  800a9e:	83 ec 08             	sub    $0x8,%esp
  800aa1:	ff 75 0c             	pushl  0xc(%ebp)
  800aa4:	6a 2d                	push   $0x2d
  800aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa9:	ff d0                	call   *%eax
  800aab:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ab1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ab4:	f7 d8                	neg    %eax
  800ab6:	83 d2 00             	adc    $0x0,%edx
  800ab9:	f7 da                	neg    %edx
  800abb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800abe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ac1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac8:	e9 bc 00 00 00       	jmp    800b89 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800acd:	83 ec 08             	sub    $0x8,%esp
  800ad0:	ff 75 e8             	pushl  -0x18(%ebp)
  800ad3:	8d 45 14             	lea    0x14(%ebp),%eax
  800ad6:	50                   	push   %eax
  800ad7:	e8 84 fc ff ff       	call   800760 <getuint>
  800adc:	83 c4 10             	add    $0x10,%esp
  800adf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ae2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ae5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800aec:	e9 98 00 00 00       	jmp    800b89 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800af1:	83 ec 08             	sub    $0x8,%esp
  800af4:	ff 75 0c             	pushl  0xc(%ebp)
  800af7:	6a 58                	push   $0x58
  800af9:	8b 45 08             	mov    0x8(%ebp),%eax
  800afc:	ff d0                	call   *%eax
  800afe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b01:	83 ec 08             	sub    $0x8,%esp
  800b04:	ff 75 0c             	pushl  0xc(%ebp)
  800b07:	6a 58                	push   $0x58
  800b09:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0c:	ff d0                	call   *%eax
  800b0e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b11:	83 ec 08             	sub    $0x8,%esp
  800b14:	ff 75 0c             	pushl  0xc(%ebp)
  800b17:	6a 58                	push   $0x58
  800b19:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1c:	ff d0                	call   *%eax
  800b1e:	83 c4 10             	add    $0x10,%esp
			break;
  800b21:	e9 ce 00 00 00       	jmp    800bf4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b26:	83 ec 08             	sub    $0x8,%esp
  800b29:	ff 75 0c             	pushl  0xc(%ebp)
  800b2c:	6a 30                	push   $0x30
  800b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b31:	ff d0                	call   *%eax
  800b33:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 0c             	pushl  0xc(%ebp)
  800b3c:	6a 78                	push   $0x78
  800b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b41:	ff d0                	call   *%eax
  800b43:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b46:	8b 45 14             	mov    0x14(%ebp),%eax
  800b49:	83 c0 04             	add    $0x4,%eax
  800b4c:	89 45 14             	mov    %eax,0x14(%ebp)
  800b4f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b52:	83 e8 04             	sub    $0x4,%eax
  800b55:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b57:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b5a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b61:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b68:	eb 1f                	jmp    800b89 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b6a:	83 ec 08             	sub    $0x8,%esp
  800b6d:	ff 75 e8             	pushl  -0x18(%ebp)
  800b70:	8d 45 14             	lea    0x14(%ebp),%eax
  800b73:	50                   	push   %eax
  800b74:	e8 e7 fb ff ff       	call   800760 <getuint>
  800b79:	83 c4 10             	add    $0x10,%esp
  800b7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b7f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b82:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b89:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b90:	83 ec 04             	sub    $0x4,%esp
  800b93:	52                   	push   %edx
  800b94:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b97:	50                   	push   %eax
  800b98:	ff 75 f4             	pushl  -0xc(%ebp)
  800b9b:	ff 75 f0             	pushl  -0x10(%ebp)
  800b9e:	ff 75 0c             	pushl  0xc(%ebp)
  800ba1:	ff 75 08             	pushl  0x8(%ebp)
  800ba4:	e8 00 fb ff ff       	call   8006a9 <printnum>
  800ba9:	83 c4 20             	add    $0x20,%esp
			break;
  800bac:	eb 46                	jmp    800bf4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bae:	83 ec 08             	sub    $0x8,%esp
  800bb1:	ff 75 0c             	pushl  0xc(%ebp)
  800bb4:	53                   	push   %ebx
  800bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb8:	ff d0                	call   *%eax
  800bba:	83 c4 10             	add    $0x10,%esp
			break;
  800bbd:	eb 35                	jmp    800bf4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bbf:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bc6:	eb 2c                	jmp    800bf4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bc8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bcf:	eb 23                	jmp    800bf4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bd1:	83 ec 08             	sub    $0x8,%esp
  800bd4:	ff 75 0c             	pushl  0xc(%ebp)
  800bd7:	6a 25                	push   $0x25
  800bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdc:	ff d0                	call   *%eax
  800bde:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800be1:	ff 4d 10             	decl   0x10(%ebp)
  800be4:	eb 03                	jmp    800be9 <vprintfmt+0x3c3>
  800be6:	ff 4d 10             	decl   0x10(%ebp)
  800be9:	8b 45 10             	mov    0x10(%ebp),%eax
  800bec:	48                   	dec    %eax
  800bed:	8a 00                	mov    (%eax),%al
  800bef:	3c 25                	cmp    $0x25,%al
  800bf1:	75 f3                	jne    800be6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bf3:	90                   	nop
		}
	}
  800bf4:	e9 35 fc ff ff       	jmp    80082e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bfa:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bfd:	5b                   	pop    %ebx
  800bfe:	5e                   	pop    %esi
  800bff:	5d                   	pop    %ebp
  800c00:	c3                   	ret    

00800c01 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c01:	55                   	push   %ebp
  800c02:	89 e5                	mov    %esp,%ebp
  800c04:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c07:	8d 45 10             	lea    0x10(%ebp),%eax
  800c0a:	83 c0 04             	add    $0x4,%eax
  800c0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c10:	8b 45 10             	mov    0x10(%ebp),%eax
  800c13:	ff 75 f4             	pushl  -0xc(%ebp)
  800c16:	50                   	push   %eax
  800c17:	ff 75 0c             	pushl  0xc(%ebp)
  800c1a:	ff 75 08             	pushl  0x8(%ebp)
  800c1d:	e8 04 fc ff ff       	call   800826 <vprintfmt>
  800c22:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c25:	90                   	nop
  800c26:	c9                   	leave  
  800c27:	c3                   	ret    

00800c28 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c28:	55                   	push   %ebp
  800c29:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2e:	8b 40 08             	mov    0x8(%eax),%eax
  800c31:	8d 50 01             	lea    0x1(%eax),%edx
  800c34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c37:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3d:	8b 10                	mov    (%eax),%edx
  800c3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c42:	8b 40 04             	mov    0x4(%eax),%eax
  800c45:	39 c2                	cmp    %eax,%edx
  800c47:	73 12                	jae    800c5b <sprintputch+0x33>
		*b->buf++ = ch;
  800c49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4c:	8b 00                	mov    (%eax),%eax
  800c4e:	8d 48 01             	lea    0x1(%eax),%ecx
  800c51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c54:	89 0a                	mov    %ecx,(%edx)
  800c56:	8b 55 08             	mov    0x8(%ebp),%edx
  800c59:	88 10                	mov    %dl,(%eax)
}
  800c5b:	90                   	nop
  800c5c:	5d                   	pop    %ebp
  800c5d:	c3                   	ret    

00800c5e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c5e:	55                   	push   %ebp
  800c5f:	89 e5                	mov    %esp,%ebp
  800c61:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
  800c73:	01 d0                	add    %edx,%eax
  800c75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c7f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c83:	74 06                	je     800c8b <vsnprintf+0x2d>
  800c85:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c89:	7f 07                	jg     800c92 <vsnprintf+0x34>
		return -E_INVAL;
  800c8b:	b8 03 00 00 00       	mov    $0x3,%eax
  800c90:	eb 20                	jmp    800cb2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c92:	ff 75 14             	pushl  0x14(%ebp)
  800c95:	ff 75 10             	pushl  0x10(%ebp)
  800c98:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c9b:	50                   	push   %eax
  800c9c:	68 28 0c 80 00       	push   $0x800c28
  800ca1:	e8 80 fb ff ff       	call   800826 <vprintfmt>
  800ca6:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cac:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800caf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800cb2:	c9                   	leave  
  800cb3:	c3                   	ret    

00800cb4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cb4:	55                   	push   %ebp
  800cb5:	89 e5                	mov    %esp,%ebp
  800cb7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cba:	8d 45 10             	lea    0x10(%ebp),%eax
  800cbd:	83 c0 04             	add    $0x4,%eax
  800cc0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cc3:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc6:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc9:	50                   	push   %eax
  800cca:	ff 75 0c             	pushl  0xc(%ebp)
  800ccd:	ff 75 08             	pushl  0x8(%ebp)
  800cd0:	e8 89 ff ff ff       	call   800c5e <vsnprintf>
  800cd5:	83 c4 10             	add    $0x10,%esp
  800cd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cde:	c9                   	leave  
  800cdf:	c3                   	ret    

00800ce0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ce0:	55                   	push   %ebp
  800ce1:	89 e5                	mov    %esp,%ebp
  800ce3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ce6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ced:	eb 06                	jmp    800cf5 <strlen+0x15>
		n++;
  800cef:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cf2:	ff 45 08             	incl   0x8(%ebp)
  800cf5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf8:	8a 00                	mov    (%eax),%al
  800cfa:	84 c0                	test   %al,%al
  800cfc:	75 f1                	jne    800cef <strlen+0xf>
		n++;
	return n;
  800cfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d01:	c9                   	leave  
  800d02:	c3                   	ret    

00800d03 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d03:	55                   	push   %ebp
  800d04:	89 e5                	mov    %esp,%ebp
  800d06:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d09:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d10:	eb 09                	jmp    800d1b <strnlen+0x18>
		n++;
  800d12:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d15:	ff 45 08             	incl   0x8(%ebp)
  800d18:	ff 4d 0c             	decl   0xc(%ebp)
  800d1b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1f:	74 09                	je     800d2a <strnlen+0x27>
  800d21:	8b 45 08             	mov    0x8(%ebp),%eax
  800d24:	8a 00                	mov    (%eax),%al
  800d26:	84 c0                	test   %al,%al
  800d28:	75 e8                	jne    800d12 <strnlen+0xf>
		n++;
	return n;
  800d2a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d2d:	c9                   	leave  
  800d2e:	c3                   	ret    

00800d2f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d2f:	55                   	push   %ebp
  800d30:	89 e5                	mov    %esp,%ebp
  800d32:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d35:	8b 45 08             	mov    0x8(%ebp),%eax
  800d38:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d3b:	90                   	nop
  800d3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3f:	8d 50 01             	lea    0x1(%eax),%edx
  800d42:	89 55 08             	mov    %edx,0x8(%ebp)
  800d45:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d48:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d4b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d4e:	8a 12                	mov    (%edx),%dl
  800d50:	88 10                	mov    %dl,(%eax)
  800d52:	8a 00                	mov    (%eax),%al
  800d54:	84 c0                	test   %al,%al
  800d56:	75 e4                	jne    800d3c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d58:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d5b:	c9                   	leave  
  800d5c:	c3                   	ret    

00800d5d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d5d:	55                   	push   %ebp
  800d5e:	89 e5                	mov    %esp,%ebp
  800d60:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d63:	8b 45 08             	mov    0x8(%ebp),%eax
  800d66:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d70:	eb 1f                	jmp    800d91 <strncpy+0x34>
		*dst++ = *src;
  800d72:	8b 45 08             	mov    0x8(%ebp),%eax
  800d75:	8d 50 01             	lea    0x1(%eax),%edx
  800d78:	89 55 08             	mov    %edx,0x8(%ebp)
  800d7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7e:	8a 12                	mov    (%edx),%dl
  800d80:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d85:	8a 00                	mov    (%eax),%al
  800d87:	84 c0                	test   %al,%al
  800d89:	74 03                	je     800d8e <strncpy+0x31>
			src++;
  800d8b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d8e:	ff 45 fc             	incl   -0x4(%ebp)
  800d91:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d94:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d97:	72 d9                	jb     800d72 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d99:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d9c:	c9                   	leave  
  800d9d:	c3                   	ret    

00800d9e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d9e:	55                   	push   %ebp
  800d9f:	89 e5                	mov    %esp,%ebp
  800da1:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800da4:	8b 45 08             	mov    0x8(%ebp),%eax
  800da7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800daa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dae:	74 30                	je     800de0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800db0:	eb 16                	jmp    800dc8 <strlcpy+0x2a>
			*dst++ = *src++;
  800db2:	8b 45 08             	mov    0x8(%ebp),%eax
  800db5:	8d 50 01             	lea    0x1(%eax),%edx
  800db8:	89 55 08             	mov    %edx,0x8(%ebp)
  800dbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dbe:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dc1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dc4:	8a 12                	mov    (%edx),%dl
  800dc6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dc8:	ff 4d 10             	decl   0x10(%ebp)
  800dcb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dcf:	74 09                	je     800dda <strlcpy+0x3c>
  800dd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd4:	8a 00                	mov    (%eax),%al
  800dd6:	84 c0                	test   %al,%al
  800dd8:	75 d8                	jne    800db2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dda:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddd:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800de0:	8b 55 08             	mov    0x8(%ebp),%edx
  800de3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de6:	29 c2                	sub    %eax,%edx
  800de8:	89 d0                	mov    %edx,%eax
}
  800dea:	c9                   	leave  
  800deb:	c3                   	ret    

00800dec <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dec:	55                   	push   %ebp
  800ded:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800def:	eb 06                	jmp    800df7 <strcmp+0xb>
		p++, q++;
  800df1:	ff 45 08             	incl   0x8(%ebp)
  800df4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800df7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfa:	8a 00                	mov    (%eax),%al
  800dfc:	84 c0                	test   %al,%al
  800dfe:	74 0e                	je     800e0e <strcmp+0x22>
  800e00:	8b 45 08             	mov    0x8(%ebp),%eax
  800e03:	8a 10                	mov    (%eax),%dl
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	8a 00                	mov    (%eax),%al
  800e0a:	38 c2                	cmp    %al,%dl
  800e0c:	74 e3                	je     800df1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e11:	8a 00                	mov    (%eax),%al
  800e13:	0f b6 d0             	movzbl %al,%edx
  800e16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e19:	8a 00                	mov    (%eax),%al
  800e1b:	0f b6 c0             	movzbl %al,%eax
  800e1e:	29 c2                	sub    %eax,%edx
  800e20:	89 d0                	mov    %edx,%eax
}
  800e22:	5d                   	pop    %ebp
  800e23:	c3                   	ret    

00800e24 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e24:	55                   	push   %ebp
  800e25:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e27:	eb 09                	jmp    800e32 <strncmp+0xe>
		n--, p++, q++;
  800e29:	ff 4d 10             	decl   0x10(%ebp)
  800e2c:	ff 45 08             	incl   0x8(%ebp)
  800e2f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e32:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e36:	74 17                	je     800e4f <strncmp+0x2b>
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	8a 00                	mov    (%eax),%al
  800e3d:	84 c0                	test   %al,%al
  800e3f:	74 0e                	je     800e4f <strncmp+0x2b>
  800e41:	8b 45 08             	mov    0x8(%ebp),%eax
  800e44:	8a 10                	mov    (%eax),%dl
  800e46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e49:	8a 00                	mov    (%eax),%al
  800e4b:	38 c2                	cmp    %al,%dl
  800e4d:	74 da                	je     800e29 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e4f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e53:	75 07                	jne    800e5c <strncmp+0x38>
		return 0;
  800e55:	b8 00 00 00 00       	mov    $0x0,%eax
  800e5a:	eb 14                	jmp    800e70 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	0f b6 d0             	movzbl %al,%edx
  800e64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	0f b6 c0             	movzbl %al,%eax
  800e6c:	29 c2                	sub    %eax,%edx
  800e6e:	89 d0                	mov    %edx,%eax
}
  800e70:	5d                   	pop    %ebp
  800e71:	c3                   	ret    

00800e72 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
  800e75:	83 ec 04             	sub    $0x4,%esp
  800e78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e7e:	eb 12                	jmp    800e92 <strchr+0x20>
		if (*s == c)
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e88:	75 05                	jne    800e8f <strchr+0x1d>
			return (char *) s;
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	eb 11                	jmp    800ea0 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e8f:	ff 45 08             	incl   0x8(%ebp)
  800e92:	8b 45 08             	mov    0x8(%ebp),%eax
  800e95:	8a 00                	mov    (%eax),%al
  800e97:	84 c0                	test   %al,%al
  800e99:	75 e5                	jne    800e80 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e9b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ea0:	c9                   	leave  
  800ea1:	c3                   	ret    

00800ea2 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ea2:	55                   	push   %ebp
  800ea3:	89 e5                	mov    %esp,%ebp
  800ea5:	83 ec 04             	sub    $0x4,%esp
  800ea8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eab:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eae:	eb 0d                	jmp    800ebd <strfind+0x1b>
		if (*s == c)
  800eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb3:	8a 00                	mov    (%eax),%al
  800eb5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb8:	74 0e                	je     800ec8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eba:	ff 45 08             	incl   0x8(%ebp)
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	8a 00                	mov    (%eax),%al
  800ec2:	84 c0                	test   %al,%al
  800ec4:	75 ea                	jne    800eb0 <strfind+0xe>
  800ec6:	eb 01                	jmp    800ec9 <strfind+0x27>
		if (*s == c)
			break;
  800ec8:	90                   	nop
	return (char *) s;
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ecc:	c9                   	leave  
  800ecd:	c3                   	ret    

00800ece <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ece:	55                   	push   %ebp
  800ecf:	89 e5                	mov    %esp,%ebp
  800ed1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800eda:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ede:	76 63                	jbe    800f43 <memset+0x75>
		uint64 data_block = c;
  800ee0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee3:	99                   	cltd   
  800ee4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ee7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800eea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ef0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ef4:	c1 e0 08             	shl    $0x8,%eax
  800ef7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800efa:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800efd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f03:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f07:	c1 e0 10             	shl    $0x10,%eax
  800f0a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f0d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f13:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f16:	89 c2                	mov    %eax,%edx
  800f18:	b8 00 00 00 00       	mov    $0x0,%eax
  800f1d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f20:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f23:	eb 18                	jmp    800f3d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f25:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f28:	8d 41 08             	lea    0x8(%ecx),%eax
  800f2b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f31:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f34:	89 01                	mov    %eax,(%ecx)
  800f36:	89 51 04             	mov    %edx,0x4(%ecx)
  800f39:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f3d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f41:	77 e2                	ja     800f25 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f43:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f47:	74 23                	je     800f6c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f4c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f4f:	eb 0e                	jmp    800f5f <memset+0x91>
			*p8++ = (uint8)c;
  800f51:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f54:	8d 50 01             	lea    0x1(%eax),%edx
  800f57:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f5d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f5f:	8b 45 10             	mov    0x10(%ebp),%eax
  800f62:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f65:	89 55 10             	mov    %edx,0x10(%ebp)
  800f68:	85 c0                	test   %eax,%eax
  800f6a:	75 e5                	jne    800f51 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f6f:	c9                   	leave  
  800f70:	c3                   	ret    

00800f71 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f71:	55                   	push   %ebp
  800f72:	89 e5                	mov    %esp,%ebp
  800f74:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f80:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f83:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f87:	76 24                	jbe    800fad <memcpy+0x3c>
		while(n >= 8){
  800f89:	eb 1c                	jmp    800fa7 <memcpy+0x36>
			*d64 = *s64;
  800f8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f8e:	8b 50 04             	mov    0x4(%eax),%edx
  800f91:	8b 00                	mov    (%eax),%eax
  800f93:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f96:	89 01                	mov    %eax,(%ecx)
  800f98:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f9b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f9f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fa3:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fa7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fab:	77 de                	ja     800f8b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb1:	74 31                	je     800fe4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fbf:	eb 16                	jmp    800fd7 <memcpy+0x66>
			*d8++ = *s8++;
  800fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc4:	8d 50 01             	lea    0x1(%eax),%edx
  800fc7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fcd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fd0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fd3:	8a 12                	mov    (%edx),%dl
  800fd5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fd7:	8b 45 10             	mov    0x10(%ebp),%eax
  800fda:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fdd:	89 55 10             	mov    %edx,0x10(%ebp)
  800fe0:	85 c0                	test   %eax,%eax
  800fe2:	75 dd                	jne    800fc1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fe4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe7:	c9                   	leave  
  800fe8:	c3                   	ret    

00800fe9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe9:	55                   	push   %ebp
  800fea:	89 e5                	mov    %esp,%ebp
  800fec:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800ff5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ffb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffe:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801001:	73 50                	jae    801053 <memmove+0x6a>
  801003:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801006:	8b 45 10             	mov    0x10(%ebp),%eax
  801009:	01 d0                	add    %edx,%eax
  80100b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80100e:	76 43                	jbe    801053 <memmove+0x6a>
		s += n;
  801010:	8b 45 10             	mov    0x10(%ebp),%eax
  801013:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801016:	8b 45 10             	mov    0x10(%ebp),%eax
  801019:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80101c:	eb 10                	jmp    80102e <memmove+0x45>
			*--d = *--s;
  80101e:	ff 4d f8             	decl   -0x8(%ebp)
  801021:	ff 4d fc             	decl   -0x4(%ebp)
  801024:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801027:	8a 10                	mov    (%eax),%dl
  801029:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80102e:	8b 45 10             	mov    0x10(%ebp),%eax
  801031:	8d 50 ff             	lea    -0x1(%eax),%edx
  801034:	89 55 10             	mov    %edx,0x10(%ebp)
  801037:	85 c0                	test   %eax,%eax
  801039:	75 e3                	jne    80101e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80103b:	eb 23                	jmp    801060 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80103d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801040:	8d 50 01             	lea    0x1(%eax),%edx
  801043:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801046:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801049:	8d 4a 01             	lea    0x1(%edx),%ecx
  80104c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80104f:	8a 12                	mov    (%edx),%dl
  801051:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801053:	8b 45 10             	mov    0x10(%ebp),%eax
  801056:	8d 50 ff             	lea    -0x1(%eax),%edx
  801059:	89 55 10             	mov    %edx,0x10(%ebp)
  80105c:	85 c0                	test   %eax,%eax
  80105e:	75 dd                	jne    80103d <memmove+0x54>
			*d++ = *s++;

	return dst;
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801063:	c9                   	leave  
  801064:	c3                   	ret    

00801065 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801065:	55                   	push   %ebp
  801066:	89 e5                	mov    %esp,%ebp
  801068:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80106b:	8b 45 08             	mov    0x8(%ebp),%eax
  80106e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801071:	8b 45 0c             	mov    0xc(%ebp),%eax
  801074:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801077:	eb 2a                	jmp    8010a3 <memcmp+0x3e>
		if (*s1 != *s2)
  801079:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107c:	8a 10                	mov    (%eax),%dl
  80107e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801081:	8a 00                	mov    (%eax),%al
  801083:	38 c2                	cmp    %al,%dl
  801085:	74 16                	je     80109d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801087:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80108a:	8a 00                	mov    (%eax),%al
  80108c:	0f b6 d0             	movzbl %al,%edx
  80108f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801092:	8a 00                	mov    (%eax),%al
  801094:	0f b6 c0             	movzbl %al,%eax
  801097:	29 c2                	sub    %eax,%edx
  801099:	89 d0                	mov    %edx,%eax
  80109b:	eb 18                	jmp    8010b5 <memcmp+0x50>
		s1++, s2++;
  80109d:	ff 45 fc             	incl   -0x4(%ebp)
  8010a0:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a9:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ac:	85 c0                	test   %eax,%eax
  8010ae:	75 c9                	jne    801079 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010b0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010b5:	c9                   	leave  
  8010b6:	c3                   	ret    

008010b7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010b7:	55                   	push   %ebp
  8010b8:	89 e5                	mov    %esp,%ebp
  8010ba:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8010c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c3:	01 d0                	add    %edx,%eax
  8010c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010c8:	eb 15                	jmp    8010df <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cd:	8a 00                	mov    (%eax),%al
  8010cf:	0f b6 d0             	movzbl %al,%edx
  8010d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d5:	0f b6 c0             	movzbl %al,%eax
  8010d8:	39 c2                	cmp    %eax,%edx
  8010da:	74 0d                	je     8010e9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010dc:	ff 45 08             	incl   0x8(%ebp)
  8010df:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010e5:	72 e3                	jb     8010ca <memfind+0x13>
  8010e7:	eb 01                	jmp    8010ea <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e9:	90                   	nop
	return (void *) s;
  8010ea:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ed:	c9                   	leave  
  8010ee:	c3                   	ret    

008010ef <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010ef:	55                   	push   %ebp
  8010f0:	89 e5                	mov    %esp,%ebp
  8010f2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010f5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010fc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801103:	eb 03                	jmp    801108 <strtol+0x19>
		s++;
  801105:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	3c 20                	cmp    $0x20,%al
  80110f:	74 f4                	je     801105 <strtol+0x16>
  801111:	8b 45 08             	mov    0x8(%ebp),%eax
  801114:	8a 00                	mov    (%eax),%al
  801116:	3c 09                	cmp    $0x9,%al
  801118:	74 eb                	je     801105 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80111a:	8b 45 08             	mov    0x8(%ebp),%eax
  80111d:	8a 00                	mov    (%eax),%al
  80111f:	3c 2b                	cmp    $0x2b,%al
  801121:	75 05                	jne    801128 <strtol+0x39>
		s++;
  801123:	ff 45 08             	incl   0x8(%ebp)
  801126:	eb 13                	jmp    80113b <strtol+0x4c>
	else if (*s == '-')
  801128:	8b 45 08             	mov    0x8(%ebp),%eax
  80112b:	8a 00                	mov    (%eax),%al
  80112d:	3c 2d                	cmp    $0x2d,%al
  80112f:	75 0a                	jne    80113b <strtol+0x4c>
		s++, neg = 1;
  801131:	ff 45 08             	incl   0x8(%ebp)
  801134:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80113b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80113f:	74 06                	je     801147 <strtol+0x58>
  801141:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801145:	75 20                	jne    801167 <strtol+0x78>
  801147:	8b 45 08             	mov    0x8(%ebp),%eax
  80114a:	8a 00                	mov    (%eax),%al
  80114c:	3c 30                	cmp    $0x30,%al
  80114e:	75 17                	jne    801167 <strtol+0x78>
  801150:	8b 45 08             	mov    0x8(%ebp),%eax
  801153:	40                   	inc    %eax
  801154:	8a 00                	mov    (%eax),%al
  801156:	3c 78                	cmp    $0x78,%al
  801158:	75 0d                	jne    801167 <strtol+0x78>
		s += 2, base = 16;
  80115a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80115e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801165:	eb 28                	jmp    80118f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801167:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80116b:	75 15                	jne    801182 <strtol+0x93>
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
  801170:	8a 00                	mov    (%eax),%al
  801172:	3c 30                	cmp    $0x30,%al
  801174:	75 0c                	jne    801182 <strtol+0x93>
		s++, base = 8;
  801176:	ff 45 08             	incl   0x8(%ebp)
  801179:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801180:	eb 0d                	jmp    80118f <strtol+0xa0>
	else if (base == 0)
  801182:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801186:	75 07                	jne    80118f <strtol+0xa0>
		base = 10;
  801188:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80118f:	8b 45 08             	mov    0x8(%ebp),%eax
  801192:	8a 00                	mov    (%eax),%al
  801194:	3c 2f                	cmp    $0x2f,%al
  801196:	7e 19                	jle    8011b1 <strtol+0xc2>
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	8a 00                	mov    (%eax),%al
  80119d:	3c 39                	cmp    $0x39,%al
  80119f:	7f 10                	jg     8011b1 <strtol+0xc2>
			dig = *s - '0';
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	8a 00                	mov    (%eax),%al
  8011a6:	0f be c0             	movsbl %al,%eax
  8011a9:	83 e8 30             	sub    $0x30,%eax
  8011ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011af:	eb 42                	jmp    8011f3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	8a 00                	mov    (%eax),%al
  8011b6:	3c 60                	cmp    $0x60,%al
  8011b8:	7e 19                	jle    8011d3 <strtol+0xe4>
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	3c 7a                	cmp    $0x7a,%al
  8011c1:	7f 10                	jg     8011d3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c6:	8a 00                	mov    (%eax),%al
  8011c8:	0f be c0             	movsbl %al,%eax
  8011cb:	83 e8 57             	sub    $0x57,%eax
  8011ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011d1:	eb 20                	jmp    8011f3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d6:	8a 00                	mov    (%eax),%al
  8011d8:	3c 40                	cmp    $0x40,%al
  8011da:	7e 39                	jle    801215 <strtol+0x126>
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	3c 5a                	cmp    $0x5a,%al
  8011e3:	7f 30                	jg     801215 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	8a 00                	mov    (%eax),%al
  8011ea:	0f be c0             	movsbl %al,%eax
  8011ed:	83 e8 37             	sub    $0x37,%eax
  8011f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f9:	7d 19                	jge    801214 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011fb:	ff 45 08             	incl   0x8(%ebp)
  8011fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801201:	0f af 45 10          	imul   0x10(%ebp),%eax
  801205:	89 c2                	mov    %eax,%edx
  801207:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80120a:	01 d0                	add    %edx,%eax
  80120c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80120f:	e9 7b ff ff ff       	jmp    80118f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801214:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801215:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801219:	74 08                	je     801223 <strtol+0x134>
		*endptr = (char *) s;
  80121b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80121e:	8b 55 08             	mov    0x8(%ebp),%edx
  801221:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801223:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801227:	74 07                	je     801230 <strtol+0x141>
  801229:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122c:	f7 d8                	neg    %eax
  80122e:	eb 03                	jmp    801233 <strtol+0x144>
  801230:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801233:	c9                   	leave  
  801234:	c3                   	ret    

00801235 <ltostr>:

void
ltostr(long value, char *str)
{
  801235:	55                   	push   %ebp
  801236:	89 e5                	mov    %esp,%ebp
  801238:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80123b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801242:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801249:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80124d:	79 13                	jns    801262 <ltostr+0x2d>
	{
		neg = 1;
  80124f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801256:	8b 45 0c             	mov    0xc(%ebp),%eax
  801259:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80125c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80125f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80126a:	99                   	cltd   
  80126b:	f7 f9                	idiv   %ecx
  80126d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801270:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801273:	8d 50 01             	lea    0x1(%eax),%edx
  801276:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801279:	89 c2                	mov    %eax,%edx
  80127b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127e:	01 d0                	add    %edx,%eax
  801280:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801283:	83 c2 30             	add    $0x30,%edx
  801286:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801288:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80128b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801290:	f7 e9                	imul   %ecx
  801292:	c1 fa 02             	sar    $0x2,%edx
  801295:	89 c8                	mov    %ecx,%eax
  801297:	c1 f8 1f             	sar    $0x1f,%eax
  80129a:	29 c2                	sub    %eax,%edx
  80129c:	89 d0                	mov    %edx,%eax
  80129e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012a5:	75 bb                	jne    801262 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b1:	48                   	dec    %eax
  8012b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012b5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b9:	74 3d                	je     8012f8 <ltostr+0xc3>
		start = 1 ;
  8012bb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012c2:	eb 34                	jmp    8012f8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ca:	01 d0                	add    %edx,%eax
  8012cc:	8a 00                	mov    (%eax),%al
  8012ce:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d7:	01 c2                	add    %eax,%edx
  8012d9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012df:	01 c8                	add    %ecx,%eax
  8012e1:	8a 00                	mov    (%eax),%al
  8012e3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012e5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012eb:	01 c2                	add    %eax,%edx
  8012ed:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012f0:	88 02                	mov    %al,(%edx)
		start++ ;
  8012f2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012f5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012fb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012fe:	7c c4                	jl     8012c4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801300:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801303:	8b 45 0c             	mov    0xc(%ebp),%eax
  801306:	01 d0                	add    %edx,%eax
  801308:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80130b:	90                   	nop
  80130c:	c9                   	leave  
  80130d:	c3                   	ret    

0080130e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80130e:	55                   	push   %ebp
  80130f:	89 e5                	mov    %esp,%ebp
  801311:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801314:	ff 75 08             	pushl  0x8(%ebp)
  801317:	e8 c4 f9 ff ff       	call   800ce0 <strlen>
  80131c:	83 c4 04             	add    $0x4,%esp
  80131f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801322:	ff 75 0c             	pushl  0xc(%ebp)
  801325:	e8 b6 f9 ff ff       	call   800ce0 <strlen>
  80132a:	83 c4 04             	add    $0x4,%esp
  80132d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801330:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801337:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80133e:	eb 17                	jmp    801357 <strcconcat+0x49>
		final[s] = str1[s] ;
  801340:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801343:	8b 45 10             	mov    0x10(%ebp),%eax
  801346:	01 c2                	add    %eax,%edx
  801348:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80134b:	8b 45 08             	mov    0x8(%ebp),%eax
  80134e:	01 c8                	add    %ecx,%eax
  801350:	8a 00                	mov    (%eax),%al
  801352:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801354:	ff 45 fc             	incl   -0x4(%ebp)
  801357:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80135a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80135d:	7c e1                	jl     801340 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80135f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801366:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80136d:	eb 1f                	jmp    80138e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80136f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801372:	8d 50 01             	lea    0x1(%eax),%edx
  801375:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801378:	89 c2                	mov    %eax,%edx
  80137a:	8b 45 10             	mov    0x10(%ebp),%eax
  80137d:	01 c2                	add    %eax,%edx
  80137f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801382:	8b 45 0c             	mov    0xc(%ebp),%eax
  801385:	01 c8                	add    %ecx,%eax
  801387:	8a 00                	mov    (%eax),%al
  801389:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80138b:	ff 45 f8             	incl   -0x8(%ebp)
  80138e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801391:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801394:	7c d9                	jl     80136f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801396:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801399:	8b 45 10             	mov    0x10(%ebp),%eax
  80139c:	01 d0                	add    %edx,%eax
  80139e:	c6 00 00             	movb   $0x0,(%eax)
}
  8013a1:	90                   	nop
  8013a2:	c9                   	leave  
  8013a3:	c3                   	ret    

008013a4 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013a4:	55                   	push   %ebp
  8013a5:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013b3:	8b 00                	mov    (%eax),%eax
  8013b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8013bf:	01 d0                	add    %edx,%eax
  8013c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013c7:	eb 0c                	jmp    8013d5 <strsplit+0x31>
			*string++ = 0;
  8013c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cc:	8d 50 01             	lea    0x1(%eax),%edx
  8013cf:	89 55 08             	mov    %edx,0x8(%ebp)
  8013d2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d8:	8a 00                	mov    (%eax),%al
  8013da:	84 c0                	test   %al,%al
  8013dc:	74 18                	je     8013f6 <strsplit+0x52>
  8013de:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e1:	8a 00                	mov    (%eax),%al
  8013e3:	0f be c0             	movsbl %al,%eax
  8013e6:	50                   	push   %eax
  8013e7:	ff 75 0c             	pushl  0xc(%ebp)
  8013ea:	e8 83 fa ff ff       	call   800e72 <strchr>
  8013ef:	83 c4 08             	add    $0x8,%esp
  8013f2:	85 c0                	test   %eax,%eax
  8013f4:	75 d3                	jne    8013c9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f9:	8a 00                	mov    (%eax),%al
  8013fb:	84 c0                	test   %al,%al
  8013fd:	74 5a                	je     801459 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801402:	8b 00                	mov    (%eax),%eax
  801404:	83 f8 0f             	cmp    $0xf,%eax
  801407:	75 07                	jne    801410 <strsplit+0x6c>
		{
			return 0;
  801409:	b8 00 00 00 00       	mov    $0x0,%eax
  80140e:	eb 66                	jmp    801476 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801410:	8b 45 14             	mov    0x14(%ebp),%eax
  801413:	8b 00                	mov    (%eax),%eax
  801415:	8d 48 01             	lea    0x1(%eax),%ecx
  801418:	8b 55 14             	mov    0x14(%ebp),%edx
  80141b:	89 0a                	mov    %ecx,(%edx)
  80141d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801424:	8b 45 10             	mov    0x10(%ebp),%eax
  801427:	01 c2                	add    %eax,%edx
  801429:	8b 45 08             	mov    0x8(%ebp),%eax
  80142c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142e:	eb 03                	jmp    801433 <strsplit+0x8f>
			string++;
  801430:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801433:	8b 45 08             	mov    0x8(%ebp),%eax
  801436:	8a 00                	mov    (%eax),%al
  801438:	84 c0                	test   %al,%al
  80143a:	74 8b                	je     8013c7 <strsplit+0x23>
  80143c:	8b 45 08             	mov    0x8(%ebp),%eax
  80143f:	8a 00                	mov    (%eax),%al
  801441:	0f be c0             	movsbl %al,%eax
  801444:	50                   	push   %eax
  801445:	ff 75 0c             	pushl  0xc(%ebp)
  801448:	e8 25 fa ff ff       	call   800e72 <strchr>
  80144d:	83 c4 08             	add    $0x8,%esp
  801450:	85 c0                	test   %eax,%eax
  801452:	74 dc                	je     801430 <strsplit+0x8c>
			string++;
	}
  801454:	e9 6e ff ff ff       	jmp    8013c7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801459:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80145a:	8b 45 14             	mov    0x14(%ebp),%eax
  80145d:	8b 00                	mov    (%eax),%eax
  80145f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801466:	8b 45 10             	mov    0x10(%ebp),%eax
  801469:	01 d0                	add    %edx,%eax
  80146b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801471:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
  80147b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801484:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80148b:	eb 4a                	jmp    8014d7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80148d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801490:	8b 45 08             	mov    0x8(%ebp),%eax
  801493:	01 c2                	add    %eax,%edx
  801495:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	01 c8                	add    %ecx,%eax
  80149d:	8a 00                	mov    (%eax),%al
  80149f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a7:	01 d0                	add    %edx,%eax
  8014a9:	8a 00                	mov    (%eax),%al
  8014ab:	3c 40                	cmp    $0x40,%al
  8014ad:	7e 25                	jle    8014d4 <str2lower+0x5c>
  8014af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b5:	01 d0                	add    %edx,%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	3c 5a                	cmp    $0x5a,%al
  8014bb:	7f 17                	jg     8014d4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	01 d0                	add    %edx,%eax
  8014c5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8014cb:	01 ca                	add    %ecx,%edx
  8014cd:	8a 12                	mov    (%edx),%dl
  8014cf:	83 c2 20             	add    $0x20,%edx
  8014d2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014d4:	ff 45 fc             	incl   -0x4(%ebp)
  8014d7:	ff 75 0c             	pushl  0xc(%ebp)
  8014da:	e8 01 f8 ff ff       	call   800ce0 <strlen>
  8014df:	83 c4 04             	add    $0x4,%esp
  8014e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014e5:	7f a6                	jg     80148d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014ea:	c9                   	leave  
  8014eb:	c3                   	ret    

008014ec <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014ec:	55                   	push   %ebp
  8014ed:	89 e5                	mov    %esp,%ebp
  8014ef:	57                   	push   %edi
  8014f0:	56                   	push   %esi
  8014f1:	53                   	push   %ebx
  8014f2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014fb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014fe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801501:	8b 7d 18             	mov    0x18(%ebp),%edi
  801504:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801507:	cd 30                	int    $0x30
  801509:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80150c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80150f:	83 c4 10             	add    $0x10,%esp
  801512:	5b                   	pop    %ebx
  801513:	5e                   	pop    %esi
  801514:	5f                   	pop    %edi
  801515:	5d                   	pop    %ebp
  801516:	c3                   	ret    

00801517 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801517:	55                   	push   %ebp
  801518:	89 e5                	mov    %esp,%ebp
  80151a:	83 ec 04             	sub    $0x4,%esp
  80151d:	8b 45 10             	mov    0x10(%ebp),%eax
  801520:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801523:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801526:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	6a 00                	push   $0x0
  80152f:	51                   	push   %ecx
  801530:	52                   	push   %edx
  801531:	ff 75 0c             	pushl  0xc(%ebp)
  801534:	50                   	push   %eax
  801535:	6a 00                	push   $0x0
  801537:	e8 b0 ff ff ff       	call   8014ec <syscall>
  80153c:	83 c4 18             	add    $0x18,%esp
}
  80153f:	90                   	nop
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <sys_cgetc>:

int
sys_cgetc(void)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801545:	6a 00                	push   $0x0
  801547:	6a 00                	push   $0x0
  801549:	6a 00                	push   $0x0
  80154b:	6a 00                	push   $0x0
  80154d:	6a 00                	push   $0x0
  80154f:	6a 02                	push   $0x2
  801551:	e8 96 ff ff ff       	call   8014ec <syscall>
  801556:	83 c4 18             	add    $0x18,%esp
}
  801559:	c9                   	leave  
  80155a:	c3                   	ret    

0080155b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80155b:	55                   	push   %ebp
  80155c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80155e:	6a 00                	push   $0x0
  801560:	6a 00                	push   $0x0
  801562:	6a 00                	push   $0x0
  801564:	6a 00                	push   $0x0
  801566:	6a 00                	push   $0x0
  801568:	6a 03                	push   $0x3
  80156a:	e8 7d ff ff ff       	call   8014ec <syscall>
  80156f:	83 c4 18             	add    $0x18,%esp
}
  801572:	90                   	nop
  801573:	c9                   	leave  
  801574:	c3                   	ret    

00801575 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801575:	55                   	push   %ebp
  801576:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801578:	6a 00                	push   $0x0
  80157a:	6a 00                	push   $0x0
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 04                	push   $0x4
  801584:	e8 63 ff ff ff       	call   8014ec <syscall>
  801589:	83 c4 18             	add    $0x18,%esp
}
  80158c:	90                   	nop
  80158d:	c9                   	leave  
  80158e:	c3                   	ret    

0080158f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80158f:	55                   	push   %ebp
  801590:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801592:	8b 55 0c             	mov    0xc(%ebp),%edx
  801595:	8b 45 08             	mov    0x8(%ebp),%eax
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	52                   	push   %edx
  80159f:	50                   	push   %eax
  8015a0:	6a 08                	push   $0x8
  8015a2:	e8 45 ff ff ff       	call   8014ec <syscall>
  8015a7:	83 c4 18             	add    $0x18,%esp
}
  8015aa:	c9                   	leave  
  8015ab:	c3                   	ret    

008015ac <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015ac:	55                   	push   %ebp
  8015ad:	89 e5                	mov    %esp,%ebp
  8015af:	56                   	push   %esi
  8015b0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015b1:	8b 75 18             	mov    0x18(%ebp),%esi
  8015b4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015b7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c0:	56                   	push   %esi
  8015c1:	53                   	push   %ebx
  8015c2:	51                   	push   %ecx
  8015c3:	52                   	push   %edx
  8015c4:	50                   	push   %eax
  8015c5:	6a 09                	push   $0x9
  8015c7:	e8 20 ff ff ff       	call   8014ec <syscall>
  8015cc:	83 c4 18             	add    $0x18,%esp
}
  8015cf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015d2:	5b                   	pop    %ebx
  8015d3:	5e                   	pop    %esi
  8015d4:	5d                   	pop    %ebp
  8015d5:	c3                   	ret    

008015d6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015d6:	55                   	push   %ebp
  8015d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 00                	push   $0x0
  8015e1:	ff 75 08             	pushl  0x8(%ebp)
  8015e4:	6a 0a                	push   $0xa
  8015e6:	e8 01 ff ff ff       	call   8014ec <syscall>
  8015eb:	83 c4 18             	add    $0x18,%esp
}
  8015ee:	c9                   	leave  
  8015ef:	c3                   	ret    

008015f0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015f0:	55                   	push   %ebp
  8015f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	ff 75 0c             	pushl  0xc(%ebp)
  8015fc:	ff 75 08             	pushl  0x8(%ebp)
  8015ff:	6a 0b                	push   $0xb
  801601:	e8 e6 fe ff ff       	call   8014ec <syscall>
  801606:	83 c4 18             	add    $0x18,%esp
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 0c                	push   $0xc
  80161a:	e8 cd fe ff ff       	call   8014ec <syscall>
  80161f:	83 c4 18             	add    $0x18,%esp
}
  801622:	c9                   	leave  
  801623:	c3                   	ret    

00801624 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801624:	55                   	push   %ebp
  801625:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 0d                	push   $0xd
  801633:	e8 b4 fe ff ff       	call   8014ec <syscall>
  801638:	83 c4 18             	add    $0x18,%esp
}
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 0e                	push   $0xe
  80164c:	e8 9b fe ff ff       	call   8014ec <syscall>
  801651:	83 c4 18             	add    $0x18,%esp
}
  801654:	c9                   	leave  
  801655:	c3                   	ret    

00801656 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801656:	55                   	push   %ebp
  801657:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801659:	6a 00                	push   $0x0
  80165b:	6a 00                	push   $0x0
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 0f                	push   $0xf
  801665:	e8 82 fe ff ff       	call   8014ec <syscall>
  80166a:	83 c4 18             	add    $0x18,%esp
}
  80166d:	c9                   	leave  
  80166e:	c3                   	ret    

0080166f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80166f:	55                   	push   %ebp
  801670:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	ff 75 08             	pushl  0x8(%ebp)
  80167d:	6a 10                	push   $0x10
  80167f:	e8 68 fe ff ff       	call   8014ec <syscall>
  801684:	83 c4 18             	add    $0x18,%esp
}
  801687:	c9                   	leave  
  801688:	c3                   	ret    

00801689 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801689:	55                   	push   %ebp
  80168a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 11                	push   $0x11
  801698:	e8 4f fe ff ff       	call   8014ec <syscall>
  80169d:	83 c4 18             	add    $0x18,%esp
}
  8016a0:	90                   	nop
  8016a1:	c9                   	leave  
  8016a2:	c3                   	ret    

008016a3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016a3:	55                   	push   %ebp
  8016a4:	89 e5                	mov    %esp,%ebp
  8016a6:	83 ec 04             	sub    $0x4,%esp
  8016a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016af:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	50                   	push   %eax
  8016bc:	6a 01                	push   $0x1
  8016be:	e8 29 fe ff ff       	call   8014ec <syscall>
  8016c3:	83 c4 18             	add    $0x18,%esp
}
  8016c6:	90                   	nop
  8016c7:	c9                   	leave  
  8016c8:	c3                   	ret    

008016c9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016c9:	55                   	push   %ebp
  8016ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016cc:	6a 00                	push   $0x0
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	6a 14                	push   $0x14
  8016d8:	e8 0f fe ff ff       	call   8014ec <syscall>
  8016dd:	83 c4 18             	add    $0x18,%esp
}
  8016e0:	90                   	nop
  8016e1:	c9                   	leave  
  8016e2:	c3                   	ret    

008016e3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016e3:	55                   	push   %ebp
  8016e4:	89 e5                	mov    %esp,%ebp
  8016e6:	83 ec 04             	sub    $0x4,%esp
  8016e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016ef:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016f2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f9:	6a 00                	push   $0x0
  8016fb:	51                   	push   %ecx
  8016fc:	52                   	push   %edx
  8016fd:	ff 75 0c             	pushl  0xc(%ebp)
  801700:	50                   	push   %eax
  801701:	6a 15                	push   $0x15
  801703:	e8 e4 fd ff ff       	call   8014ec <syscall>
  801708:	83 c4 18             	add    $0x18,%esp
}
  80170b:	c9                   	leave  
  80170c:	c3                   	ret    

0080170d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80170d:	55                   	push   %ebp
  80170e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801710:	8b 55 10             	mov    0x10(%ebp),%edx
  801713:	8b 45 0c             	mov    0xc(%ebp),%eax
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	52                   	push   %edx
  80171b:	50                   	push   %eax
  80171c:	ff 75 08             	pushl  0x8(%ebp)
  80171f:	6a 16                	push   $0x16
  801721:	e8 c6 fd ff ff       	call   8014ec <syscall>
  801726:	83 c4 18             	add    $0x18,%esp
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80172e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801731:	8b 45 08             	mov    0x8(%ebp),%eax
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	52                   	push   %edx
  80173b:	50                   	push   %eax
  80173c:	6a 17                	push   $0x17
  80173e:	e8 a9 fd ff ff       	call   8014ec <syscall>
  801743:	83 c4 18             	add    $0x18,%esp
}
  801746:	c9                   	leave  
  801747:	c3                   	ret    

00801748 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801748:	55                   	push   %ebp
  801749:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80174b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174e:	8b 45 08             	mov    0x8(%ebp),%eax
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	52                   	push   %edx
  801758:	50                   	push   %eax
  801759:	6a 18                	push   $0x18
  80175b:	e8 8c fd ff ff       	call   8014ec <syscall>
  801760:	83 c4 18             	add    $0x18,%esp
}
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801768:	8b 45 08             	mov    0x8(%ebp),%eax
  80176b:	6a 00                	push   $0x0
  80176d:	ff 75 14             	pushl  0x14(%ebp)
  801770:	ff 75 10             	pushl  0x10(%ebp)
  801773:	ff 75 0c             	pushl  0xc(%ebp)
  801776:	50                   	push   %eax
  801777:	6a 19                	push   $0x19
  801779:	e8 6e fd ff ff       	call   8014ec <syscall>
  80177e:	83 c4 18             	add    $0x18,%esp
}
  801781:	c9                   	leave  
  801782:	c3                   	ret    

00801783 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801783:	55                   	push   %ebp
  801784:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	50                   	push   %eax
  801792:	6a 1a                	push   $0x1a
  801794:	e8 53 fd ff ff       	call   8014ec <syscall>
  801799:	83 c4 18             	add    $0x18,%esp
}
  80179c:	90                   	nop
  80179d:	c9                   	leave  
  80179e:	c3                   	ret    

0080179f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80179f:	55                   	push   %ebp
  8017a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	50                   	push   %eax
  8017ae:	6a 1b                	push   $0x1b
  8017b0:	e8 37 fd ff ff       	call   8014ec <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 05                	push   $0x5
  8017c9:	e8 1e fd ff ff       	call   8014ec <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 06                	push   $0x6
  8017e2:	e8 05 fd ff ff       	call   8014ec <syscall>
  8017e7:	83 c4 18             	add    $0x18,%esp
}
  8017ea:	c9                   	leave  
  8017eb:	c3                   	ret    

008017ec <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017ec:	55                   	push   %ebp
  8017ed:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 07                	push   $0x7
  8017fb:	e8 ec fc ff ff       	call   8014ec <syscall>
  801800:	83 c4 18             	add    $0x18,%esp
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <sys_exit_env>:


void sys_exit_env(void)
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 1c                	push   $0x1c
  801814:	e8 d3 fc ff ff       	call   8014ec <syscall>
  801819:	83 c4 18             	add    $0x18,%esp
}
  80181c:	90                   	nop
  80181d:	c9                   	leave  
  80181e:	c3                   	ret    

0080181f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80181f:	55                   	push   %ebp
  801820:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	ff 75 10             	pushl  0x10(%ebp)
  801829:	ff 75 0c             	pushl  0xc(%ebp)
  80182c:	ff 75 08             	pushl  0x8(%ebp)
  80182f:	6a 13                	push   $0x13
  801831:	e8 b6 fc ff ff       	call   8014ec <syscall>
  801836:	83 c4 18             	add    $0x18,%esp
	return ;
  801839:	90                   	nop
}
  80183a:	c9                   	leave  
  80183b:	c3                   	ret    

0080183c <sys_rcr2>:
uint32 sys_rcr2()
{
  80183c:	55                   	push   %ebp
  80183d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 1e                	push   $0x1e
  80184b:	e8 9c fc ff ff       	call   8014ec <syscall>
  801850:	83 c4 18             	add    $0x18,%esp
}
  801853:	c9                   	leave  
  801854:	c3                   	ret    

00801855 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801855:	55                   	push   %ebp
  801856:	89 e5                	mov    %esp,%ebp
  801858:	83 ec 04             	sub    $0x4,%esp
  80185b:	8b 45 08             	mov    0x8(%ebp),%eax
  80185e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801861:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	50                   	push   %eax
  80186e:	6a 1f                	push   $0x1f
  801870:	e8 77 fc ff ff       	call   8014ec <syscall>
  801875:	83 c4 18             	add    $0x18,%esp
	return ;
  801878:	90                   	nop
}
  801879:	c9                   	leave  
  80187a:	c3                   	ret    

0080187b <rsttst>:
void rsttst()
{
  80187b:	55                   	push   %ebp
  80187c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	6a 21                	push   $0x21
  80188a:	e8 5d fc ff ff       	call   8014ec <syscall>
  80188f:	83 c4 18             	add    $0x18,%esp
	return ;
  801892:	90                   	nop
}
  801893:	c9                   	leave  
  801894:	c3                   	ret    

00801895 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801895:	55                   	push   %ebp
  801896:	89 e5                	mov    %esp,%ebp
  801898:	83 ec 04             	sub    $0x4,%esp
  80189b:	8b 45 14             	mov    0x14(%ebp),%eax
  80189e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018a1:	8b 55 18             	mov    0x18(%ebp),%edx
  8018a4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018a8:	52                   	push   %edx
  8018a9:	50                   	push   %eax
  8018aa:	ff 75 10             	pushl  0x10(%ebp)
  8018ad:	ff 75 0c             	pushl  0xc(%ebp)
  8018b0:	ff 75 08             	pushl  0x8(%ebp)
  8018b3:	6a 20                	push   $0x20
  8018b5:	e8 32 fc ff ff       	call   8014ec <syscall>
  8018ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bd:	90                   	nop
}
  8018be:	c9                   	leave  
  8018bf:	c3                   	ret    

008018c0 <chktst>:
void chktst(uint32 n)
{
  8018c0:	55                   	push   %ebp
  8018c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018c3:	6a 00                	push   $0x0
  8018c5:	6a 00                	push   $0x0
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	ff 75 08             	pushl  0x8(%ebp)
  8018ce:	6a 22                	push   $0x22
  8018d0:	e8 17 fc ff ff       	call   8014ec <syscall>
  8018d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d8:	90                   	nop
}
  8018d9:	c9                   	leave  
  8018da:	c3                   	ret    

008018db <inctst>:

void inctst()
{
  8018db:	55                   	push   %ebp
  8018dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 23                	push   $0x23
  8018ea:	e8 fd fb ff ff       	call   8014ec <syscall>
  8018ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f2:	90                   	nop
}
  8018f3:	c9                   	leave  
  8018f4:	c3                   	ret    

008018f5 <gettst>:
uint32 gettst()
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018f8:	6a 00                	push   $0x0
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 24                	push   $0x24
  801904:	e8 e3 fb ff ff       	call   8014ec <syscall>
  801909:	83 c4 18             	add    $0x18,%esp
}
  80190c:	c9                   	leave  
  80190d:	c3                   	ret    

0080190e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80190e:	55                   	push   %ebp
  80190f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801911:	6a 00                	push   $0x0
  801913:	6a 00                	push   $0x0
  801915:	6a 00                	push   $0x0
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 25                	push   $0x25
  80191d:	e8 ca fb ff ff       	call   8014ec <syscall>
  801922:	83 c4 18             	add    $0x18,%esp
  801925:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80192a:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80192f:	c9                   	leave  
  801930:	c3                   	ret    

00801931 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801931:	55                   	push   %ebp
  801932:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80193c:	6a 00                	push   $0x0
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	ff 75 08             	pushl  0x8(%ebp)
  801947:	6a 26                	push   $0x26
  801949:	e8 9e fb ff ff       	call   8014ec <syscall>
  80194e:	83 c4 18             	add    $0x18,%esp
	return ;
  801951:	90                   	nop
}
  801952:	c9                   	leave  
  801953:	c3                   	ret    

00801954 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801954:	55                   	push   %ebp
  801955:	89 e5                	mov    %esp,%ebp
  801957:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801958:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80195b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80195e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801961:	8b 45 08             	mov    0x8(%ebp),%eax
  801964:	6a 00                	push   $0x0
  801966:	53                   	push   %ebx
  801967:	51                   	push   %ecx
  801968:	52                   	push   %edx
  801969:	50                   	push   %eax
  80196a:	6a 27                	push   $0x27
  80196c:	e8 7b fb ff ff       	call   8014ec <syscall>
  801971:	83 c4 18             	add    $0x18,%esp
}
  801974:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801977:	c9                   	leave  
  801978:	c3                   	ret    

00801979 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801979:	55                   	push   %ebp
  80197a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80197c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197f:	8b 45 08             	mov    0x8(%ebp),%eax
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	52                   	push   %edx
  801989:	50                   	push   %eax
  80198a:	6a 28                	push   $0x28
  80198c:	e8 5b fb ff ff       	call   8014ec <syscall>
  801991:	83 c4 18             	add    $0x18,%esp
}
  801994:	c9                   	leave  
  801995:	c3                   	ret    

00801996 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801996:	55                   	push   %ebp
  801997:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801999:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80199c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80199f:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a2:	6a 00                	push   $0x0
  8019a4:	51                   	push   %ecx
  8019a5:	ff 75 10             	pushl  0x10(%ebp)
  8019a8:	52                   	push   %edx
  8019a9:	50                   	push   %eax
  8019aa:	6a 29                	push   $0x29
  8019ac:	e8 3b fb ff ff       	call   8014ec <syscall>
  8019b1:	83 c4 18             	add    $0x18,%esp
}
  8019b4:	c9                   	leave  
  8019b5:	c3                   	ret    

008019b6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019b6:	55                   	push   %ebp
  8019b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	ff 75 10             	pushl  0x10(%ebp)
  8019c0:	ff 75 0c             	pushl  0xc(%ebp)
  8019c3:	ff 75 08             	pushl  0x8(%ebp)
  8019c6:	6a 12                	push   $0x12
  8019c8:	e8 1f fb ff ff       	call   8014ec <syscall>
  8019cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d0:	90                   	nop
}
  8019d1:	c9                   	leave  
  8019d2:	c3                   	ret    

008019d3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019d3:	55                   	push   %ebp
  8019d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	52                   	push   %edx
  8019e3:	50                   	push   %eax
  8019e4:	6a 2a                	push   $0x2a
  8019e6:	e8 01 fb ff ff       	call   8014ec <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
	return;
  8019ee:	90                   	nop
}
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019f4:	6a 00                	push   $0x0
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 2b                	push   $0x2b
  801a00:	e8 e7 fa ff ff       	call   8014ec <syscall>
  801a05:	83 c4 18             	add    $0x18,%esp
}
  801a08:	c9                   	leave  
  801a09:	c3                   	ret    

00801a0a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a0a:	55                   	push   %ebp
  801a0b:	89 e5                	mov    %esp,%ebp
  801a0d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a10:	83 ec 04             	sub    $0x4,%esp
  801a13:	68 08 28 80 00       	push   $0x802808
  801a18:	68 0a 01 00 00       	push   $0x10a
  801a1d:	68 18 28 80 00       	push   $0x802818
  801a22:	e8 f6 00 00 00       	call   801b1d <_panic>

00801a27 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a27:	55                   	push   %ebp
  801a28:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	ff 75 0c             	pushl  0xc(%ebp)
  801a33:	ff 75 08             	pushl  0x8(%ebp)
  801a36:	6a 33                	push   $0x33
  801a38:	e8 af fa ff ff       	call   8014ec <syscall>
  801a3d:	83 c4 18             	add    $0x18,%esp
	return;
  801a40:	90                   	nop
}
  801a41:	c9                   	leave  
  801a42:	c3                   	ret    

00801a43 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a43:	55                   	push   %ebp
  801a44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	ff 75 0c             	pushl  0xc(%ebp)
  801a4f:	ff 75 08             	pushl  0x8(%ebp)
  801a52:	6a 34                	push   $0x34
  801a54:	e8 93 fa ff ff       	call   8014ec <syscall>
  801a59:	83 c4 18             	add    $0x18,%esp
	return ;
  801a5c:	90                   	nop
}
  801a5d:	c9                   	leave  
  801a5e:	c3                   	ret    

00801a5f <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801a5f:	55                   	push   %ebp
  801a60:	89 e5                	mov    %esp,%ebp
  801a62:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801a65:	8b 55 08             	mov    0x8(%ebp),%edx
  801a68:	89 d0                	mov    %edx,%eax
  801a6a:	c1 e0 02             	shl    $0x2,%eax
  801a6d:	01 d0                	add    %edx,%eax
  801a6f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a76:	01 d0                	add    %edx,%eax
  801a78:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a7f:	01 d0                	add    %edx,%eax
  801a81:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a88:	01 d0                	add    %edx,%eax
  801a8a:	c1 e0 04             	shl    $0x4,%eax
  801a8d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801a90:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801a97:	0f 31                	rdtsc  
  801a99:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801a9c:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801a9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801aa5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801aa8:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801aab:	eb 46                	jmp    801af3 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801aad:	0f 31                	rdtsc  
  801aaf:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801ab2:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801ab5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ab8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801abb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801abe:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801ac1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ac4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ac7:	29 c2                	sub    %eax,%edx
  801ac9:	89 d0                	mov    %edx,%eax
  801acb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801ace:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ad1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ad4:	89 d1                	mov    %edx,%ecx
  801ad6:	29 c1                	sub    %eax,%ecx
  801ad8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801adb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ade:	39 c2                	cmp    %eax,%edx
  801ae0:	0f 97 c0             	seta   %al
  801ae3:	0f b6 c0             	movzbl %al,%eax
  801ae6:	29 c1                	sub    %eax,%ecx
  801ae8:	89 c8                	mov    %ecx,%eax
  801aea:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801aed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801af0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801af3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801af6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801af9:	72 b2                	jb     801aad <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801afb:	90                   	nop
  801afc:	c9                   	leave  
  801afd:	c3                   	ret    

00801afe <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801afe:	55                   	push   %ebp
  801aff:	89 e5                	mov    %esp,%ebp
  801b01:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801b04:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801b0b:	eb 03                	jmp    801b10 <busy_wait+0x12>
  801b0d:	ff 45 fc             	incl   -0x4(%ebp)
  801b10:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b13:	3b 45 08             	cmp    0x8(%ebp),%eax
  801b16:	72 f5                	jb     801b0d <busy_wait+0xf>
	return i;
  801b18:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801b1b:	c9                   	leave  
  801b1c:	c3                   	ret    

00801b1d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b1d:	55                   	push   %ebp
  801b1e:	89 e5                	mov    %esp,%ebp
  801b20:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b23:	8d 45 10             	lea    0x10(%ebp),%eax
  801b26:	83 c0 04             	add    $0x4,%eax
  801b29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b2c:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b31:	85 c0                	test   %eax,%eax
  801b33:	74 16                	je     801b4b <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b35:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b3a:	83 ec 08             	sub    $0x8,%esp
  801b3d:	50                   	push   %eax
  801b3e:	68 28 28 80 00       	push   $0x802828
  801b43:	e8 bf ea ff ff       	call   800607 <cprintf>
  801b48:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b4b:	a1 04 30 80 00       	mov    0x803004,%eax
  801b50:	83 ec 0c             	sub    $0xc,%esp
  801b53:	ff 75 0c             	pushl  0xc(%ebp)
  801b56:	ff 75 08             	pushl  0x8(%ebp)
  801b59:	50                   	push   %eax
  801b5a:	68 30 28 80 00       	push   $0x802830
  801b5f:	6a 74                	push   $0x74
  801b61:	e8 ce ea ff ff       	call   800634 <cprintf_colored>
  801b66:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b69:	8b 45 10             	mov    0x10(%ebp),%eax
  801b6c:	83 ec 08             	sub    $0x8,%esp
  801b6f:	ff 75 f4             	pushl  -0xc(%ebp)
  801b72:	50                   	push   %eax
  801b73:	e8 20 ea ff ff       	call   800598 <vcprintf>
  801b78:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b7b:	83 ec 08             	sub    $0x8,%esp
  801b7e:	6a 00                	push   $0x0
  801b80:	68 58 28 80 00       	push   $0x802858
  801b85:	e8 0e ea ff ff       	call   800598 <vcprintf>
  801b8a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b8d:	e8 87 e9 ff ff       	call   800519 <exit>

	// should not return here
	while (1) ;
  801b92:	eb fe                	jmp    801b92 <_panic+0x75>

00801b94 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b94:	55                   	push   %ebp
  801b95:	89 e5                	mov    %esp,%ebp
  801b97:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b9a:	a1 20 30 80 00       	mov    0x803020,%eax
  801b9f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801ba5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ba8:	39 c2                	cmp    %eax,%edx
  801baa:	74 14                	je     801bc0 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801bac:	83 ec 04             	sub    $0x4,%esp
  801baf:	68 5c 28 80 00       	push   $0x80285c
  801bb4:	6a 26                	push   $0x26
  801bb6:	68 a8 28 80 00       	push   $0x8028a8
  801bbb:	e8 5d ff ff ff       	call   801b1d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801bc0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801bc7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801bce:	e9 c5 00 00 00       	jmp    801c98 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801bd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bd6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  801be0:	01 d0                	add    %edx,%eax
  801be2:	8b 00                	mov    (%eax),%eax
  801be4:	85 c0                	test   %eax,%eax
  801be6:	75 08                	jne    801bf0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801be8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801beb:	e9 a5 00 00 00       	jmp    801c95 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bf0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bf7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bfe:	eb 69                	jmp    801c69 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801c00:	a1 20 30 80 00       	mov    0x803020,%eax
  801c05:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c0b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c0e:	89 d0                	mov    %edx,%eax
  801c10:	01 c0                	add    %eax,%eax
  801c12:	01 d0                	add    %edx,%eax
  801c14:	c1 e0 03             	shl    $0x3,%eax
  801c17:	01 c8                	add    %ecx,%eax
  801c19:	8a 40 04             	mov    0x4(%eax),%al
  801c1c:	84 c0                	test   %al,%al
  801c1e:	75 46                	jne    801c66 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c20:	a1 20 30 80 00       	mov    0x803020,%eax
  801c25:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c2b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c2e:	89 d0                	mov    %edx,%eax
  801c30:	01 c0                	add    %eax,%eax
  801c32:	01 d0                	add    %edx,%eax
  801c34:	c1 e0 03             	shl    $0x3,%eax
  801c37:	01 c8                	add    %ecx,%eax
  801c39:	8b 00                	mov    (%eax),%eax
  801c3b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c3e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c41:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c46:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c4b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c52:	8b 45 08             	mov    0x8(%ebp),%eax
  801c55:	01 c8                	add    %ecx,%eax
  801c57:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c59:	39 c2                	cmp    %eax,%edx
  801c5b:	75 09                	jne    801c66 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c5d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c64:	eb 15                	jmp    801c7b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c66:	ff 45 e8             	incl   -0x18(%ebp)
  801c69:	a1 20 30 80 00       	mov    0x803020,%eax
  801c6e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c77:	39 c2                	cmp    %eax,%edx
  801c79:	77 85                	ja     801c00 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c7b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c7f:	75 14                	jne    801c95 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c81:	83 ec 04             	sub    $0x4,%esp
  801c84:	68 b4 28 80 00       	push   $0x8028b4
  801c89:	6a 3a                	push   $0x3a
  801c8b:	68 a8 28 80 00       	push   $0x8028a8
  801c90:	e8 88 fe ff ff       	call   801b1d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c95:	ff 45 f0             	incl   -0x10(%ebp)
  801c98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c9b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c9e:	0f 8c 2f ff ff ff    	jl     801bd3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801ca4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cab:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801cb2:	eb 26                	jmp    801cda <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801cb4:	a1 20 30 80 00       	mov    0x803020,%eax
  801cb9:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801cbf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cc2:	89 d0                	mov    %edx,%eax
  801cc4:	01 c0                	add    %eax,%eax
  801cc6:	01 d0                	add    %edx,%eax
  801cc8:	c1 e0 03             	shl    $0x3,%eax
  801ccb:	01 c8                	add    %ecx,%eax
  801ccd:	8a 40 04             	mov    0x4(%eax),%al
  801cd0:	3c 01                	cmp    $0x1,%al
  801cd2:	75 03                	jne    801cd7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801cd4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cd7:	ff 45 e0             	incl   -0x20(%ebp)
  801cda:	a1 20 30 80 00       	mov    0x803020,%eax
  801cdf:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801ce5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ce8:	39 c2                	cmp    %eax,%edx
  801cea:	77 c8                	ja     801cb4 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cf2:	74 14                	je     801d08 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cf4:	83 ec 04             	sub    $0x4,%esp
  801cf7:	68 08 29 80 00       	push   $0x802908
  801cfc:	6a 44                	push   $0x44
  801cfe:	68 a8 28 80 00       	push   $0x8028a8
  801d03:	e8 15 fe ff ff       	call   801b1d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801d08:	90                   	nop
  801d09:	c9                   	leave  
  801d0a:	c3                   	ret    
  801d0b:	90                   	nop

00801d0c <__udivdi3>:
  801d0c:	55                   	push   %ebp
  801d0d:	57                   	push   %edi
  801d0e:	56                   	push   %esi
  801d0f:	53                   	push   %ebx
  801d10:	83 ec 1c             	sub    $0x1c,%esp
  801d13:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d17:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d1b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d1f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d23:	89 ca                	mov    %ecx,%edx
  801d25:	89 f8                	mov    %edi,%eax
  801d27:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d2b:	85 f6                	test   %esi,%esi
  801d2d:	75 2d                	jne    801d5c <__udivdi3+0x50>
  801d2f:	39 cf                	cmp    %ecx,%edi
  801d31:	77 65                	ja     801d98 <__udivdi3+0x8c>
  801d33:	89 fd                	mov    %edi,%ebp
  801d35:	85 ff                	test   %edi,%edi
  801d37:	75 0b                	jne    801d44 <__udivdi3+0x38>
  801d39:	b8 01 00 00 00       	mov    $0x1,%eax
  801d3e:	31 d2                	xor    %edx,%edx
  801d40:	f7 f7                	div    %edi
  801d42:	89 c5                	mov    %eax,%ebp
  801d44:	31 d2                	xor    %edx,%edx
  801d46:	89 c8                	mov    %ecx,%eax
  801d48:	f7 f5                	div    %ebp
  801d4a:	89 c1                	mov    %eax,%ecx
  801d4c:	89 d8                	mov    %ebx,%eax
  801d4e:	f7 f5                	div    %ebp
  801d50:	89 cf                	mov    %ecx,%edi
  801d52:	89 fa                	mov    %edi,%edx
  801d54:	83 c4 1c             	add    $0x1c,%esp
  801d57:	5b                   	pop    %ebx
  801d58:	5e                   	pop    %esi
  801d59:	5f                   	pop    %edi
  801d5a:	5d                   	pop    %ebp
  801d5b:	c3                   	ret    
  801d5c:	39 ce                	cmp    %ecx,%esi
  801d5e:	77 28                	ja     801d88 <__udivdi3+0x7c>
  801d60:	0f bd fe             	bsr    %esi,%edi
  801d63:	83 f7 1f             	xor    $0x1f,%edi
  801d66:	75 40                	jne    801da8 <__udivdi3+0x9c>
  801d68:	39 ce                	cmp    %ecx,%esi
  801d6a:	72 0a                	jb     801d76 <__udivdi3+0x6a>
  801d6c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d70:	0f 87 9e 00 00 00    	ja     801e14 <__udivdi3+0x108>
  801d76:	b8 01 00 00 00       	mov    $0x1,%eax
  801d7b:	89 fa                	mov    %edi,%edx
  801d7d:	83 c4 1c             	add    $0x1c,%esp
  801d80:	5b                   	pop    %ebx
  801d81:	5e                   	pop    %esi
  801d82:	5f                   	pop    %edi
  801d83:	5d                   	pop    %ebp
  801d84:	c3                   	ret    
  801d85:	8d 76 00             	lea    0x0(%esi),%esi
  801d88:	31 ff                	xor    %edi,%edi
  801d8a:	31 c0                	xor    %eax,%eax
  801d8c:	89 fa                	mov    %edi,%edx
  801d8e:	83 c4 1c             	add    $0x1c,%esp
  801d91:	5b                   	pop    %ebx
  801d92:	5e                   	pop    %esi
  801d93:	5f                   	pop    %edi
  801d94:	5d                   	pop    %ebp
  801d95:	c3                   	ret    
  801d96:	66 90                	xchg   %ax,%ax
  801d98:	89 d8                	mov    %ebx,%eax
  801d9a:	f7 f7                	div    %edi
  801d9c:	31 ff                	xor    %edi,%edi
  801d9e:	89 fa                	mov    %edi,%edx
  801da0:	83 c4 1c             	add    $0x1c,%esp
  801da3:	5b                   	pop    %ebx
  801da4:	5e                   	pop    %esi
  801da5:	5f                   	pop    %edi
  801da6:	5d                   	pop    %ebp
  801da7:	c3                   	ret    
  801da8:	bd 20 00 00 00       	mov    $0x20,%ebp
  801dad:	89 eb                	mov    %ebp,%ebx
  801daf:	29 fb                	sub    %edi,%ebx
  801db1:	89 f9                	mov    %edi,%ecx
  801db3:	d3 e6                	shl    %cl,%esi
  801db5:	89 c5                	mov    %eax,%ebp
  801db7:	88 d9                	mov    %bl,%cl
  801db9:	d3 ed                	shr    %cl,%ebp
  801dbb:	89 e9                	mov    %ebp,%ecx
  801dbd:	09 f1                	or     %esi,%ecx
  801dbf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801dc3:	89 f9                	mov    %edi,%ecx
  801dc5:	d3 e0                	shl    %cl,%eax
  801dc7:	89 c5                	mov    %eax,%ebp
  801dc9:	89 d6                	mov    %edx,%esi
  801dcb:	88 d9                	mov    %bl,%cl
  801dcd:	d3 ee                	shr    %cl,%esi
  801dcf:	89 f9                	mov    %edi,%ecx
  801dd1:	d3 e2                	shl    %cl,%edx
  801dd3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dd7:	88 d9                	mov    %bl,%cl
  801dd9:	d3 e8                	shr    %cl,%eax
  801ddb:	09 c2                	or     %eax,%edx
  801ddd:	89 d0                	mov    %edx,%eax
  801ddf:	89 f2                	mov    %esi,%edx
  801de1:	f7 74 24 0c          	divl   0xc(%esp)
  801de5:	89 d6                	mov    %edx,%esi
  801de7:	89 c3                	mov    %eax,%ebx
  801de9:	f7 e5                	mul    %ebp
  801deb:	39 d6                	cmp    %edx,%esi
  801ded:	72 19                	jb     801e08 <__udivdi3+0xfc>
  801def:	74 0b                	je     801dfc <__udivdi3+0xf0>
  801df1:	89 d8                	mov    %ebx,%eax
  801df3:	31 ff                	xor    %edi,%edi
  801df5:	e9 58 ff ff ff       	jmp    801d52 <__udivdi3+0x46>
  801dfa:	66 90                	xchg   %ax,%ax
  801dfc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e00:	89 f9                	mov    %edi,%ecx
  801e02:	d3 e2                	shl    %cl,%edx
  801e04:	39 c2                	cmp    %eax,%edx
  801e06:	73 e9                	jae    801df1 <__udivdi3+0xe5>
  801e08:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e0b:	31 ff                	xor    %edi,%edi
  801e0d:	e9 40 ff ff ff       	jmp    801d52 <__udivdi3+0x46>
  801e12:	66 90                	xchg   %ax,%ax
  801e14:	31 c0                	xor    %eax,%eax
  801e16:	e9 37 ff ff ff       	jmp    801d52 <__udivdi3+0x46>
  801e1b:	90                   	nop

00801e1c <__umoddi3>:
  801e1c:	55                   	push   %ebp
  801e1d:	57                   	push   %edi
  801e1e:	56                   	push   %esi
  801e1f:	53                   	push   %ebx
  801e20:	83 ec 1c             	sub    $0x1c,%esp
  801e23:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e27:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e2b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e2f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e33:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e37:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e3b:	89 f3                	mov    %esi,%ebx
  801e3d:	89 fa                	mov    %edi,%edx
  801e3f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e43:	89 34 24             	mov    %esi,(%esp)
  801e46:	85 c0                	test   %eax,%eax
  801e48:	75 1a                	jne    801e64 <__umoddi3+0x48>
  801e4a:	39 f7                	cmp    %esi,%edi
  801e4c:	0f 86 a2 00 00 00    	jbe    801ef4 <__umoddi3+0xd8>
  801e52:	89 c8                	mov    %ecx,%eax
  801e54:	89 f2                	mov    %esi,%edx
  801e56:	f7 f7                	div    %edi
  801e58:	89 d0                	mov    %edx,%eax
  801e5a:	31 d2                	xor    %edx,%edx
  801e5c:	83 c4 1c             	add    $0x1c,%esp
  801e5f:	5b                   	pop    %ebx
  801e60:	5e                   	pop    %esi
  801e61:	5f                   	pop    %edi
  801e62:	5d                   	pop    %ebp
  801e63:	c3                   	ret    
  801e64:	39 f0                	cmp    %esi,%eax
  801e66:	0f 87 ac 00 00 00    	ja     801f18 <__umoddi3+0xfc>
  801e6c:	0f bd e8             	bsr    %eax,%ebp
  801e6f:	83 f5 1f             	xor    $0x1f,%ebp
  801e72:	0f 84 ac 00 00 00    	je     801f24 <__umoddi3+0x108>
  801e78:	bf 20 00 00 00       	mov    $0x20,%edi
  801e7d:	29 ef                	sub    %ebp,%edi
  801e7f:	89 fe                	mov    %edi,%esi
  801e81:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e85:	89 e9                	mov    %ebp,%ecx
  801e87:	d3 e0                	shl    %cl,%eax
  801e89:	89 d7                	mov    %edx,%edi
  801e8b:	89 f1                	mov    %esi,%ecx
  801e8d:	d3 ef                	shr    %cl,%edi
  801e8f:	09 c7                	or     %eax,%edi
  801e91:	89 e9                	mov    %ebp,%ecx
  801e93:	d3 e2                	shl    %cl,%edx
  801e95:	89 14 24             	mov    %edx,(%esp)
  801e98:	89 d8                	mov    %ebx,%eax
  801e9a:	d3 e0                	shl    %cl,%eax
  801e9c:	89 c2                	mov    %eax,%edx
  801e9e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ea2:	d3 e0                	shl    %cl,%eax
  801ea4:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ea8:	8b 44 24 08          	mov    0x8(%esp),%eax
  801eac:	89 f1                	mov    %esi,%ecx
  801eae:	d3 e8                	shr    %cl,%eax
  801eb0:	09 d0                	or     %edx,%eax
  801eb2:	d3 eb                	shr    %cl,%ebx
  801eb4:	89 da                	mov    %ebx,%edx
  801eb6:	f7 f7                	div    %edi
  801eb8:	89 d3                	mov    %edx,%ebx
  801eba:	f7 24 24             	mull   (%esp)
  801ebd:	89 c6                	mov    %eax,%esi
  801ebf:	89 d1                	mov    %edx,%ecx
  801ec1:	39 d3                	cmp    %edx,%ebx
  801ec3:	0f 82 87 00 00 00    	jb     801f50 <__umoddi3+0x134>
  801ec9:	0f 84 91 00 00 00    	je     801f60 <__umoddi3+0x144>
  801ecf:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ed3:	29 f2                	sub    %esi,%edx
  801ed5:	19 cb                	sbb    %ecx,%ebx
  801ed7:	89 d8                	mov    %ebx,%eax
  801ed9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801edd:	d3 e0                	shl    %cl,%eax
  801edf:	89 e9                	mov    %ebp,%ecx
  801ee1:	d3 ea                	shr    %cl,%edx
  801ee3:	09 d0                	or     %edx,%eax
  801ee5:	89 e9                	mov    %ebp,%ecx
  801ee7:	d3 eb                	shr    %cl,%ebx
  801ee9:	89 da                	mov    %ebx,%edx
  801eeb:	83 c4 1c             	add    $0x1c,%esp
  801eee:	5b                   	pop    %ebx
  801eef:	5e                   	pop    %esi
  801ef0:	5f                   	pop    %edi
  801ef1:	5d                   	pop    %ebp
  801ef2:	c3                   	ret    
  801ef3:	90                   	nop
  801ef4:	89 fd                	mov    %edi,%ebp
  801ef6:	85 ff                	test   %edi,%edi
  801ef8:	75 0b                	jne    801f05 <__umoddi3+0xe9>
  801efa:	b8 01 00 00 00       	mov    $0x1,%eax
  801eff:	31 d2                	xor    %edx,%edx
  801f01:	f7 f7                	div    %edi
  801f03:	89 c5                	mov    %eax,%ebp
  801f05:	89 f0                	mov    %esi,%eax
  801f07:	31 d2                	xor    %edx,%edx
  801f09:	f7 f5                	div    %ebp
  801f0b:	89 c8                	mov    %ecx,%eax
  801f0d:	f7 f5                	div    %ebp
  801f0f:	89 d0                	mov    %edx,%eax
  801f11:	e9 44 ff ff ff       	jmp    801e5a <__umoddi3+0x3e>
  801f16:	66 90                	xchg   %ax,%ax
  801f18:	89 c8                	mov    %ecx,%eax
  801f1a:	89 f2                	mov    %esi,%edx
  801f1c:	83 c4 1c             	add    $0x1c,%esp
  801f1f:	5b                   	pop    %ebx
  801f20:	5e                   	pop    %esi
  801f21:	5f                   	pop    %edi
  801f22:	5d                   	pop    %ebp
  801f23:	c3                   	ret    
  801f24:	3b 04 24             	cmp    (%esp),%eax
  801f27:	72 06                	jb     801f2f <__umoddi3+0x113>
  801f29:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f2d:	77 0f                	ja     801f3e <__umoddi3+0x122>
  801f2f:	89 f2                	mov    %esi,%edx
  801f31:	29 f9                	sub    %edi,%ecx
  801f33:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f37:	89 14 24             	mov    %edx,(%esp)
  801f3a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f3e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f42:	8b 14 24             	mov    (%esp),%edx
  801f45:	83 c4 1c             	add    $0x1c,%esp
  801f48:	5b                   	pop    %ebx
  801f49:	5e                   	pop    %esi
  801f4a:	5f                   	pop    %edi
  801f4b:	5d                   	pop    %ebp
  801f4c:	c3                   	ret    
  801f4d:	8d 76 00             	lea    0x0(%esi),%esi
  801f50:	2b 04 24             	sub    (%esp),%eax
  801f53:	19 fa                	sbb    %edi,%edx
  801f55:	89 d1                	mov    %edx,%ecx
  801f57:	89 c6                	mov    %eax,%esi
  801f59:	e9 71 ff ff ff       	jmp    801ecf <__umoddi3+0xb3>
  801f5e:	66 90                	xchg   %ax,%ax
  801f60:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f64:	72 ea                	jb     801f50 <__umoddi3+0x134>
  801f66:	89 d9                	mov    %ebx,%ecx
  801f68:	e9 62 ff ff ff       	jmp    801ecf <__umoddi3+0xb3>
