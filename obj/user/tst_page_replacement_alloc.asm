
obj/user/tst_page_replacement_alloc:     file format elf32-i386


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
  800031:	e8 47 01 00 00       	call   80017d <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
		} ;

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	83 ec 24             	sub    $0x24,%esp
	printStats = 0;
  80003f:	c7 05 4c 30 80 00 00 	movl   $0x0,0x80304c
  800046:	00 00 00 
	//("STEP 0: checking Initial WS entries ...\n");
	bool found ;

#if USE_KHEAP
	{
		found = sys_check_WS_list(expectedInitialVAs, 11, 0x800000, 1);
  800049:	6a 01                	push   $0x1
  80004b:	68 00 00 80 00       	push   $0x800000
  800050:	6a 0b                	push   $0xb
  800052:	68 20 30 80 00       	push   $0x803020
  800057:	e8 de 19 00 00       	call   801a3a <sys_check_WS_list>
  80005c:	83 c4 10             	add    $0x10,%esp
  80005f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("InitialWSError2: INITIAL PAGE WS entry checking failed! Review size of the WS!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800062:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  800066:	74 14                	je     80007c <_main+0x44>
  800068:	83 ec 04             	sub    $0x4,%esp
  80006b:	68 80 1d 80 00       	push   $0x801d80
  800070:	6a 1e                	push   $0x1e
  800072:	68 08 1e 80 00       	push   $0x801e08
  800077:	e8 61 03 00 00       	call   8003dd <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	int freePages = sys_calculate_free_frames();
  80007c:	e8 2e 16 00 00       	call   8016af <sys_calculate_free_frames>
  800081:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800084:	e8 71 16 00 00       	call   8016fa <sys_pf_calculate_allocated_pages>
  800089:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Writing (Modified)
	__arr__[PAGE_SIZE*10-1] = 'a' ;
  80008c:	c6 05 9f d0 80 00 61 	movb   $0x61,0x80d09f

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1] ;
  800093:	a0 9f e0 80 00       	mov    0x80e09f,%al
  800098:	88 45 e3             	mov    %al,-0x1d(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
  80009b:	a0 9f f0 80 00       	mov    0x80f09f,%al
  8000a0:	88 45 e2             	mov    %al,-0x1e(%ebp)
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000a3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000aa:	eb 4a                	jmp    8000f6 <_main+0xbe>
	{
		__arr__[i] = -1 ;
  8000ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000af:	05 a0 30 80 00       	add    $0x8030a0,%eax
  8000b4:	c6 00 ff             	movb   $0xff,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr2__ ;
		/*==========================================================================*/
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ + garbage5;
  8000b7:	a1 00 30 80 00       	mov    0x803000,%eax
  8000bc:	8a 00                	mov    (%eax),%al
  8000be:	88 c2                	mov    %al,%dl
  8000c0:	8a 45 f7             	mov    -0x9(%ebp),%al
  8000c3:	01 d0                	add    %edx,%eax
  8000c5:	88 45 e1             	mov    %al,-0x1f(%ebp)
		garbage5 = *__ptr2__ + garbage4;
  8000c8:	a1 04 30 80 00       	mov    0x803004,%eax
  8000cd:	8a 00                	mov    (%eax),%al
  8000cf:	88 c2                	mov    %al,%dl
  8000d1:	8a 45 e1             	mov    -0x1f(%ebp),%al
  8000d4:	01 d0                	add    %edx,%eax
  8000d6:	88 45 f7             	mov    %al,-0x9(%ebp)
		__ptr__++ ; __ptr2__++ ;
  8000d9:	a1 00 30 80 00       	mov    0x803000,%eax
  8000de:	40                   	inc    %eax
  8000df:	a3 00 30 80 00       	mov    %eax,0x803000
  8000e4:	a1 04 30 80 00       	mov    0x803004,%eax
  8000e9:	40                   	inc    %eax
  8000ea:	a3 04 30 80 00       	mov    %eax,0x803004
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000ef:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8000f6:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  8000fd:	7e ad                	jle    8000ac <_main+0x74>
		__ptr__++ ; __ptr2__++ ;
	}

	//===================

	cprintf_colored(TEXT_cyan, "%~\nChecking Allocation in Mem & Page File... \n");
  8000ff:	83 ec 08             	sub    $0x8,%esp
  800102:	68 2c 1e 80 00       	push   $0x801e2c
  800107:	6a 03                	push   $0x3
  800109:	e8 ca 05 00 00       	call   8006d8 <cprintf_colored>
  80010e:	83 c4 10             	add    $0x10,%esp
	{
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file");
  800111:	e8 e4 15 00 00       	call   8016fa <sys_pf_calculate_allocated_pages>
  800116:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800119:	74 14                	je     80012f <_main+0xf7>
  80011b:	83 ec 04             	sub    $0x4,%esp
  80011e:	68 5c 1e 80 00       	push   $0x801e5c
  800123:	6a 41                	push   $0x41
  800125:	68 08 1e 80 00       	push   $0x801e08
  80012a:	e8 ae 02 00 00       	call   8003dd <_panic>

		int freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  80012f:	e8 7b 15 00 00       	call   8016af <sys_calculate_free_frames>
  800134:	89 c3                	mov    %eax,%ebx
  800136:	e8 8d 15 00 00       	call   8016c8 <sys_calculate_modified_frames>
  80013b:	01 d8                	add    %ebx,%eax
  80013d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  800140:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800143:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  800146:	74 1d                	je     800165 <_main+0x12d>
			panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated. Expected = %d, Actual = %d", 0, (freePages - freePagesAfter));
  800148:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80014b:	2b 45 dc             	sub    -0x24(%ebp),%eax
  80014e:	83 ec 0c             	sub    $0xc,%esp
  800151:	50                   	push   %eax
  800152:	6a 00                	push   $0x0
  800154:	68 c8 1e 80 00       	push   $0x801ec8
  800159:	6a 45                	push   $0x45
  80015b:	68 08 1e 80 00       	push   $0x801e08
  800160:	e8 78 02 00 00       	call   8003dd <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [ALLOCATION] is completed successfully\n");
  800165:	83 ec 08             	sub    $0x8,%esp
  800168:	68 48 1f 80 00       	push   $0x801f48
  80016d:	6a 0a                	push   $0xa
  80016f:	e8 64 05 00 00       	call   8006d8 <cprintf_colored>
  800174:	83 c4 10             	add    $0x10,%esp
	return;
  800177:	90                   	nop
}
  800178:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80017b:	c9                   	leave  
  80017c:	c3                   	ret    

0080017d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80017d:	55                   	push   %ebp
  80017e:	89 e5                	mov    %esp,%ebp
  800180:	57                   	push   %edi
  800181:	56                   	push   %esi
  800182:	53                   	push   %ebx
  800183:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800189:	e8 e9 16 00 00       	call   801877 <sys_getenvindex>
  80018e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800191:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800194:	89 d0                	mov    %edx,%eax
  800196:	c1 e0 03             	shl    $0x3,%eax
  800199:	01 d0                	add    %edx,%eax
  80019b:	c1 e0 07             	shl    $0x7,%eax
  80019e:	29 d0                	sub    %edx,%eax
  8001a0:	c1 e0 02             	shl    $0x2,%eax
  8001a3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001a8:	a3 60 30 80 00       	mov    %eax,0x803060

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001ad:	a1 60 30 80 00       	mov    0x803060,%eax
  8001b2:	8a 40 10             	mov    0x10(%eax),%al
  8001b5:	84 c0                	test   %al,%al
  8001b7:	74 0d                	je     8001c6 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001b9:	a1 60 30 80 00       	mov    0x803060,%eax
  8001be:	83 c0 10             	add    $0x10,%eax
  8001c1:	a3 50 30 80 00       	mov    %eax,0x803050

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001ca:	7e 0a                	jle    8001d6 <libmain+0x59>
		binaryname = argv[0];
  8001cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001cf:	8b 00                	mov    (%eax),%eax
  8001d1:	a3 50 30 80 00       	mov    %eax,0x803050

	// call user main routine
	_main(argc, argv);
  8001d6:	83 ec 08             	sub    $0x8,%esp
  8001d9:	ff 75 0c             	pushl  0xc(%ebp)
  8001dc:	ff 75 08             	pushl  0x8(%ebp)
  8001df:	e8 54 fe ff ff       	call   800038 <_main>
  8001e4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001e7:	a1 4c 30 80 00       	mov    0x80304c,%eax
  8001ec:	85 c0                	test   %eax,%eax
  8001ee:	0f 84 b7 01 00 00    	je     8003ab <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001f4:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001fa:	bb d8 20 80 00       	mov    $0x8020d8,%ebx
  8001ff:	ba 0e 00 00 00       	mov    $0xe,%edx
  800204:	89 c7                	mov    %eax,%edi
  800206:	89 de                	mov    %ebx,%esi
  800208:	89 d1                	mov    %edx,%ecx
  80020a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80020c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800212:	b9 56 00 00 00       	mov    $0x56,%ecx
  800217:	b0 00                	mov    $0x0,%al
  800219:	89 d7                	mov    %edx,%edi
  80021b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80021d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800224:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800227:	83 ec 08             	sub    $0x8,%esp
  80022a:	50                   	push   %eax
  80022b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800231:	50                   	push   %eax
  800232:	e8 40 18 00 00       	call   801a77 <sys_utilities>
  800237:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80023a:	e8 c0 13 00 00       	call   8015ff <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	68 b4 1f 80 00       	push   $0x801fb4
  800247:	e8 5f 04 00 00       	call   8006ab <cprintf>
  80024c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80024f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800252:	85 c0                	test   %eax,%eax
  800254:	74 58                	je     8002ae <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800256:	e8 3a 18 00 00       	call   801a95 <sys_get_optimal_num_faults>
  80025b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80025e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800264:	bb 3c 21 80 00       	mov    $0x80213c,%ebx
  800269:	ba 11 00 00 00       	mov    $0x11,%edx
  80026e:	89 c7                	mov    %eax,%edi
  800270:	89 de                	mov    %ebx,%esi
  800272:	89 d1                	mov    %edx,%ecx
  800274:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800276:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800279:	b9 53 00 00 00       	mov    $0x53,%ecx
  80027e:	b0 00                	mov    $0x0,%al
  800280:	89 d7                	mov    %edx,%edi
  800282:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800284:	83 ec 08             	sub    $0x8,%esp
  800287:	ff 75 dc             	pushl  -0x24(%ebp)
  80028a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800290:	50                   	push   %eax
  800291:	e8 e1 17 00 00       	call   801a77 <sys_utilities>
  800296:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800299:	83 ec 08             	sub    $0x8,%esp
  80029c:	ff 75 dc             	pushl  -0x24(%ebp)
  80029f:	68 dc 1f 80 00       	push   $0x801fdc
  8002a4:	e8 02 04 00 00       	call   8006ab <cprintf>
  8002a9:	83 c4 10             	add    $0x10,%esp
  8002ac:	eb 59                	jmp    800307 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002ae:	a1 60 30 80 00       	mov    0x803060,%eax
  8002b3:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8002b9:	a1 60 30 80 00       	mov    0x803060,%eax
  8002be:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8002c4:	83 ec 04             	sub    $0x4,%esp
  8002c7:	52                   	push   %edx
  8002c8:	50                   	push   %eax
  8002c9:	68 00 20 80 00       	push   $0x802000
  8002ce:	e8 d8 03 00 00       	call   8006ab <cprintf>
  8002d3:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002d6:	a1 60 30 80 00       	mov    0x803060,%eax
  8002db:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8002e1:	a1 60 30 80 00       	mov    0x803060,%eax
  8002e6:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8002ec:	a1 60 30 80 00       	mov    0x803060,%eax
  8002f1:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002f7:	51                   	push   %ecx
  8002f8:	52                   	push   %edx
  8002f9:	50                   	push   %eax
  8002fa:	68 28 20 80 00       	push   $0x802028
  8002ff:	e8 a7 03 00 00       	call   8006ab <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800307:	a1 60 30 80 00       	mov    0x803060,%eax
  80030c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800312:	83 ec 08             	sub    $0x8,%esp
  800315:	50                   	push   %eax
  800316:	68 80 20 80 00       	push   $0x802080
  80031b:	e8 8b 03 00 00       	call   8006ab <cprintf>
  800320:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800323:	83 ec 0c             	sub    $0xc,%esp
  800326:	68 94 20 80 00       	push   $0x802094
  80032b:	e8 7b 03 00 00       	call   8006ab <cprintf>
  800330:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800333:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80033a:	eb 28                	jmp    800364 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80033c:	a1 60 30 80 00       	mov    0x803060,%eax
  800341:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800344:	81 c2 74 04 00 00    	add    $0x474,%edx
  80034a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80034d:	83 ec 04             	sub    $0x4,%esp
  800350:	50                   	push   %eax
  800351:	ff 75 e4             	pushl  -0x1c(%ebp)
  800354:	68 ab 20 80 00       	push   $0x8020ab
  800359:	e8 4d 03 00 00       	call   8006ab <cprintf>
  80035e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800361:	ff 45 e4             	incl   -0x1c(%ebp)
  800364:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800368:	7e d2                	jle    80033c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80036a:	83 ec 0c             	sub    $0xc,%esp
  80036d:	68 ba 20 80 00       	push   $0x8020ba
  800372:	e8 34 03 00 00       	call   8006ab <cprintf>
  800377:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80037a:	a1 60 30 80 00       	mov    0x803060,%eax
  80037f:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800385:	83 ec 08             	sub    $0x8,%esp
  800388:	50                   	push   %eax
  800389:	68 be 20 80 00       	push   $0x8020be
  80038e:	e8 18 03 00 00       	call   8006ab <cprintf>
  800393:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800396:	83 ec 0c             	sub    $0xc,%esp
  800399:	68 b4 1f 80 00       	push   $0x801fb4
  80039e:	e8 08 03 00 00       	call   8006ab <cprintf>
  8003a3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003a6:	e8 6e 12 00 00       	call   801619 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003ab:	e8 1f 00 00 00       	call   8003cf <exit>
}
  8003b0:	90                   	nop
  8003b1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003b4:	5b                   	pop    %ebx
  8003b5:	5e                   	pop    %esi
  8003b6:	5f                   	pop    %edi
  8003b7:	5d                   	pop    %ebp
  8003b8:	c3                   	ret    

008003b9 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003b9:	55                   	push   %ebp
  8003ba:	89 e5                	mov    %esp,%ebp
  8003bc:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003bf:	83 ec 0c             	sub    $0xc,%esp
  8003c2:	6a 00                	push   $0x0
  8003c4:	e8 7a 14 00 00       	call   801843 <sys_destroy_env>
  8003c9:	83 c4 10             	add    $0x10,%esp
}
  8003cc:	90                   	nop
  8003cd:	c9                   	leave  
  8003ce:	c3                   	ret    

008003cf <exit>:

void
exit(void)
{
  8003cf:	55                   	push   %ebp
  8003d0:	89 e5                	mov    %esp,%ebp
  8003d2:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003d5:	e8 cf 14 00 00       	call   8018a9 <sys_exit_env>
}
  8003da:	90                   	nop
  8003db:	c9                   	leave  
  8003dc:	c3                   	ret    

008003dd <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003dd:	55                   	push   %ebp
  8003de:	89 e5                	mov    %esp,%ebp
  8003e0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003e3:	8d 45 10             	lea    0x10(%ebp),%eax
  8003e6:	83 c0 04             	add    $0x4,%eax
  8003e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003ec:	a1 88 f1 80 00       	mov    0x80f188,%eax
  8003f1:	85 c0                	test   %eax,%eax
  8003f3:	74 16                	je     80040b <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003f5:	a1 88 f1 80 00       	mov    0x80f188,%eax
  8003fa:	83 ec 08             	sub    $0x8,%esp
  8003fd:	50                   	push   %eax
  8003fe:	68 a0 21 80 00       	push   $0x8021a0
  800403:	e8 a3 02 00 00       	call   8006ab <cprintf>
  800408:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80040b:	a1 50 30 80 00       	mov    0x803050,%eax
  800410:	83 ec 0c             	sub    $0xc,%esp
  800413:	ff 75 0c             	pushl  0xc(%ebp)
  800416:	ff 75 08             	pushl  0x8(%ebp)
  800419:	50                   	push   %eax
  80041a:	68 a8 21 80 00       	push   $0x8021a8
  80041f:	6a 74                	push   $0x74
  800421:	e8 b2 02 00 00       	call   8006d8 <cprintf_colored>
  800426:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800429:	8b 45 10             	mov    0x10(%ebp),%eax
  80042c:	83 ec 08             	sub    $0x8,%esp
  80042f:	ff 75 f4             	pushl  -0xc(%ebp)
  800432:	50                   	push   %eax
  800433:	e8 04 02 00 00       	call   80063c <vcprintf>
  800438:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80043b:	83 ec 08             	sub    $0x8,%esp
  80043e:	6a 00                	push   $0x0
  800440:	68 d0 21 80 00       	push   $0x8021d0
  800445:	e8 f2 01 00 00       	call   80063c <vcprintf>
  80044a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80044d:	e8 7d ff ff ff       	call   8003cf <exit>

	// should not return here
	while (1) ;
  800452:	eb fe                	jmp    800452 <_panic+0x75>

00800454 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800454:	55                   	push   %ebp
  800455:	89 e5                	mov    %esp,%ebp
  800457:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80045a:	a1 60 30 80 00       	mov    0x803060,%eax
  80045f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800465:	8b 45 0c             	mov    0xc(%ebp),%eax
  800468:	39 c2                	cmp    %eax,%edx
  80046a:	74 14                	je     800480 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80046c:	83 ec 04             	sub    $0x4,%esp
  80046f:	68 d4 21 80 00       	push   $0x8021d4
  800474:	6a 26                	push   $0x26
  800476:	68 20 22 80 00       	push   $0x802220
  80047b:	e8 5d ff ff ff       	call   8003dd <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800480:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800487:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80048e:	e9 c5 00 00 00       	jmp    800558 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800493:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800496:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80049d:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a0:	01 d0                	add    %edx,%eax
  8004a2:	8b 00                	mov    (%eax),%eax
  8004a4:	85 c0                	test   %eax,%eax
  8004a6:	75 08                	jne    8004b0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004a8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004ab:	e9 a5 00 00 00       	jmp    800555 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004b0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004b7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004be:	eb 69                	jmp    800529 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004c0:	a1 60 30 80 00       	mov    0x803060,%eax
  8004c5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004cb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004ce:	89 d0                	mov    %edx,%eax
  8004d0:	01 c0                	add    %eax,%eax
  8004d2:	01 d0                	add    %edx,%eax
  8004d4:	c1 e0 03             	shl    $0x3,%eax
  8004d7:	01 c8                	add    %ecx,%eax
  8004d9:	8a 40 04             	mov    0x4(%eax),%al
  8004dc:	84 c0                	test   %al,%al
  8004de:	75 46                	jne    800526 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004e0:	a1 60 30 80 00       	mov    0x803060,%eax
  8004e5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004eb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004ee:	89 d0                	mov    %edx,%eax
  8004f0:	01 c0                	add    %eax,%eax
  8004f2:	01 d0                	add    %edx,%eax
  8004f4:	c1 e0 03             	shl    $0x3,%eax
  8004f7:	01 c8                	add    %ecx,%eax
  8004f9:	8b 00                	mov    (%eax),%eax
  8004fb:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004fe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800501:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800506:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800508:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80050b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800512:	8b 45 08             	mov    0x8(%ebp),%eax
  800515:	01 c8                	add    %ecx,%eax
  800517:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800519:	39 c2                	cmp    %eax,%edx
  80051b:	75 09                	jne    800526 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80051d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800524:	eb 15                	jmp    80053b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800526:	ff 45 e8             	incl   -0x18(%ebp)
  800529:	a1 60 30 80 00       	mov    0x803060,%eax
  80052e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800534:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800537:	39 c2                	cmp    %eax,%edx
  800539:	77 85                	ja     8004c0 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80053b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80053f:	75 14                	jne    800555 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800541:	83 ec 04             	sub    $0x4,%esp
  800544:	68 2c 22 80 00       	push   $0x80222c
  800549:	6a 3a                	push   $0x3a
  80054b:	68 20 22 80 00       	push   $0x802220
  800550:	e8 88 fe ff ff       	call   8003dd <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800555:	ff 45 f0             	incl   -0x10(%ebp)
  800558:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80055b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80055e:	0f 8c 2f ff ff ff    	jl     800493 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800564:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80056b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800572:	eb 26                	jmp    80059a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800574:	a1 60 30 80 00       	mov    0x803060,%eax
  800579:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80057f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800582:	89 d0                	mov    %edx,%eax
  800584:	01 c0                	add    %eax,%eax
  800586:	01 d0                	add    %edx,%eax
  800588:	c1 e0 03             	shl    $0x3,%eax
  80058b:	01 c8                	add    %ecx,%eax
  80058d:	8a 40 04             	mov    0x4(%eax),%al
  800590:	3c 01                	cmp    $0x1,%al
  800592:	75 03                	jne    800597 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800594:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800597:	ff 45 e0             	incl   -0x20(%ebp)
  80059a:	a1 60 30 80 00       	mov    0x803060,%eax
  80059f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005a8:	39 c2                	cmp    %eax,%edx
  8005aa:	77 c8                	ja     800574 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005af:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005b2:	74 14                	je     8005c8 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005b4:	83 ec 04             	sub    $0x4,%esp
  8005b7:	68 80 22 80 00       	push   $0x802280
  8005bc:	6a 44                	push   $0x44
  8005be:	68 20 22 80 00       	push   $0x802220
  8005c3:	e8 15 fe ff ff       	call   8003dd <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005c8:	90                   	nop
  8005c9:	c9                   	leave  
  8005ca:	c3                   	ret    

008005cb <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005cb:	55                   	push   %ebp
  8005cc:	89 e5                	mov    %esp,%ebp
  8005ce:	53                   	push   %ebx
  8005cf:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d5:	8b 00                	mov    (%eax),%eax
  8005d7:	8d 48 01             	lea    0x1(%eax),%ecx
  8005da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005dd:	89 0a                	mov    %ecx,(%edx)
  8005df:	8b 55 08             	mov    0x8(%ebp),%edx
  8005e2:	88 d1                	mov    %dl,%cl
  8005e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005e7:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ee:	8b 00                	mov    (%eax),%eax
  8005f0:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005f5:	75 30                	jne    800627 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005f7:	8b 15 8c f1 80 00    	mov    0x80f18c,%edx
  8005fd:	a0 80 30 80 00       	mov    0x803080,%al
  800602:	0f b6 c0             	movzbl %al,%eax
  800605:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800608:	8b 09                	mov    (%ecx),%ecx
  80060a:	89 cb                	mov    %ecx,%ebx
  80060c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80060f:	83 c1 08             	add    $0x8,%ecx
  800612:	52                   	push   %edx
  800613:	50                   	push   %eax
  800614:	53                   	push   %ebx
  800615:	51                   	push   %ecx
  800616:	e8 a0 0f 00 00       	call   8015bb <sys_cputs>
  80061b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80061e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800621:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800627:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062a:	8b 40 04             	mov    0x4(%eax),%eax
  80062d:	8d 50 01             	lea    0x1(%eax),%edx
  800630:	8b 45 0c             	mov    0xc(%ebp),%eax
  800633:	89 50 04             	mov    %edx,0x4(%eax)
}
  800636:	90                   	nop
  800637:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80063a:	c9                   	leave  
  80063b:	c3                   	ret    

0080063c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80063c:	55                   	push   %ebp
  80063d:	89 e5                	mov    %esp,%ebp
  80063f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800645:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80064c:	00 00 00 
	b.cnt = 0;
  80064f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800656:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800659:	ff 75 0c             	pushl  0xc(%ebp)
  80065c:	ff 75 08             	pushl  0x8(%ebp)
  80065f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800665:	50                   	push   %eax
  800666:	68 cb 05 80 00       	push   $0x8005cb
  80066b:	e8 5a 02 00 00       	call   8008ca <vprintfmt>
  800670:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800673:	8b 15 8c f1 80 00    	mov    0x80f18c,%edx
  800679:	a0 80 30 80 00       	mov    0x803080,%al
  80067e:	0f b6 c0             	movzbl %al,%eax
  800681:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800687:	52                   	push   %edx
  800688:	50                   	push   %eax
  800689:	51                   	push   %ecx
  80068a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800690:	83 c0 08             	add    $0x8,%eax
  800693:	50                   	push   %eax
  800694:	e8 22 0f 00 00       	call   8015bb <sys_cputs>
  800699:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80069c:	c6 05 80 30 80 00 00 	movb   $0x0,0x803080
	return b.cnt;
  8006a3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006a9:	c9                   	leave  
  8006aa:	c3                   	ret    

008006ab <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006ab:	55                   	push   %ebp
  8006ac:	89 e5                	mov    %esp,%ebp
  8006ae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006b1:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
	va_start(ap, fmt);
  8006b8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006be:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c1:	83 ec 08             	sub    $0x8,%esp
  8006c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c7:	50                   	push   %eax
  8006c8:	e8 6f ff ff ff       	call   80063c <vcprintf>
  8006cd:	83 c4 10             	add    $0x10,%esp
  8006d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006d6:	c9                   	leave  
  8006d7:	c3                   	ret    

008006d8 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006d8:	55                   	push   %ebp
  8006d9:	89 e5                	mov    %esp,%ebp
  8006db:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006de:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e8:	c1 e0 08             	shl    $0x8,%eax
  8006eb:	a3 8c f1 80 00       	mov    %eax,0x80f18c
	va_start(ap, fmt);
  8006f0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006f3:	83 c0 04             	add    $0x4,%eax
  8006f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006fc:	83 ec 08             	sub    $0x8,%esp
  8006ff:	ff 75 f4             	pushl  -0xc(%ebp)
  800702:	50                   	push   %eax
  800703:	e8 34 ff ff ff       	call   80063c <vcprintf>
  800708:	83 c4 10             	add    $0x10,%esp
  80070b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80070e:	c7 05 8c f1 80 00 00 	movl   $0x700,0x80f18c
  800715:	07 00 00 

	return cnt;
  800718:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80071b:	c9                   	leave  
  80071c:	c3                   	ret    

0080071d <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80071d:	55                   	push   %ebp
  80071e:	89 e5                	mov    %esp,%ebp
  800720:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800723:	e8 d7 0e 00 00       	call   8015ff <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800728:	8d 45 0c             	lea    0xc(%ebp),%eax
  80072b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80072e:	8b 45 08             	mov    0x8(%ebp),%eax
  800731:	83 ec 08             	sub    $0x8,%esp
  800734:	ff 75 f4             	pushl  -0xc(%ebp)
  800737:	50                   	push   %eax
  800738:	e8 ff fe ff ff       	call   80063c <vcprintf>
  80073d:	83 c4 10             	add    $0x10,%esp
  800740:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800743:	e8 d1 0e 00 00       	call   801619 <sys_unlock_cons>
	return cnt;
  800748:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80074b:	c9                   	leave  
  80074c:	c3                   	ret    

0080074d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80074d:	55                   	push   %ebp
  80074e:	89 e5                	mov    %esp,%ebp
  800750:	53                   	push   %ebx
  800751:	83 ec 14             	sub    $0x14,%esp
  800754:	8b 45 10             	mov    0x10(%ebp),%eax
  800757:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80075a:	8b 45 14             	mov    0x14(%ebp),%eax
  80075d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800760:	8b 45 18             	mov    0x18(%ebp),%eax
  800763:	ba 00 00 00 00       	mov    $0x0,%edx
  800768:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80076b:	77 55                	ja     8007c2 <printnum+0x75>
  80076d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800770:	72 05                	jb     800777 <printnum+0x2a>
  800772:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800775:	77 4b                	ja     8007c2 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800777:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80077a:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80077d:	8b 45 18             	mov    0x18(%ebp),%eax
  800780:	ba 00 00 00 00       	mov    $0x0,%edx
  800785:	52                   	push   %edx
  800786:	50                   	push   %eax
  800787:	ff 75 f4             	pushl  -0xc(%ebp)
  80078a:	ff 75 f0             	pushl  -0x10(%ebp)
  80078d:	e8 72 13 00 00       	call   801b04 <__udivdi3>
  800792:	83 c4 10             	add    $0x10,%esp
  800795:	83 ec 04             	sub    $0x4,%esp
  800798:	ff 75 20             	pushl  0x20(%ebp)
  80079b:	53                   	push   %ebx
  80079c:	ff 75 18             	pushl  0x18(%ebp)
  80079f:	52                   	push   %edx
  8007a0:	50                   	push   %eax
  8007a1:	ff 75 0c             	pushl  0xc(%ebp)
  8007a4:	ff 75 08             	pushl  0x8(%ebp)
  8007a7:	e8 a1 ff ff ff       	call   80074d <printnum>
  8007ac:	83 c4 20             	add    $0x20,%esp
  8007af:	eb 1a                	jmp    8007cb <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007b1:	83 ec 08             	sub    $0x8,%esp
  8007b4:	ff 75 0c             	pushl  0xc(%ebp)
  8007b7:	ff 75 20             	pushl  0x20(%ebp)
  8007ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bd:	ff d0                	call   *%eax
  8007bf:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007c2:	ff 4d 1c             	decl   0x1c(%ebp)
  8007c5:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007c9:	7f e6                	jg     8007b1 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007cb:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007ce:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007d6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007d9:	53                   	push   %ebx
  8007da:	51                   	push   %ecx
  8007db:	52                   	push   %edx
  8007dc:	50                   	push   %eax
  8007dd:	e8 32 14 00 00       	call   801c14 <__umoddi3>
  8007e2:	83 c4 10             	add    $0x10,%esp
  8007e5:	05 f4 24 80 00       	add    $0x8024f4,%eax
  8007ea:	8a 00                	mov    (%eax),%al
  8007ec:	0f be c0             	movsbl %al,%eax
  8007ef:	83 ec 08             	sub    $0x8,%esp
  8007f2:	ff 75 0c             	pushl  0xc(%ebp)
  8007f5:	50                   	push   %eax
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	ff d0                	call   *%eax
  8007fb:	83 c4 10             	add    $0x10,%esp
}
  8007fe:	90                   	nop
  8007ff:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800802:	c9                   	leave  
  800803:	c3                   	ret    

00800804 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800804:	55                   	push   %ebp
  800805:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800807:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80080b:	7e 1c                	jle    800829 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	8b 00                	mov    (%eax),%eax
  800812:	8d 50 08             	lea    0x8(%eax),%edx
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	89 10                	mov    %edx,(%eax)
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	8b 00                	mov    (%eax),%eax
  80081f:	83 e8 08             	sub    $0x8,%eax
  800822:	8b 50 04             	mov    0x4(%eax),%edx
  800825:	8b 00                	mov    (%eax),%eax
  800827:	eb 40                	jmp    800869 <getuint+0x65>
	else if (lflag)
  800829:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80082d:	74 1e                	je     80084d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80082f:	8b 45 08             	mov    0x8(%ebp),%eax
  800832:	8b 00                	mov    (%eax),%eax
  800834:	8d 50 04             	lea    0x4(%eax),%edx
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	89 10                	mov    %edx,(%eax)
  80083c:	8b 45 08             	mov    0x8(%ebp),%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	83 e8 04             	sub    $0x4,%eax
  800844:	8b 00                	mov    (%eax),%eax
  800846:	ba 00 00 00 00       	mov    $0x0,%edx
  80084b:	eb 1c                	jmp    800869 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80084d:	8b 45 08             	mov    0x8(%ebp),%eax
  800850:	8b 00                	mov    (%eax),%eax
  800852:	8d 50 04             	lea    0x4(%eax),%edx
  800855:	8b 45 08             	mov    0x8(%ebp),%eax
  800858:	89 10                	mov    %edx,(%eax)
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	83 e8 04             	sub    $0x4,%eax
  800862:	8b 00                	mov    (%eax),%eax
  800864:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800869:	5d                   	pop    %ebp
  80086a:	c3                   	ret    

0080086b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80086b:	55                   	push   %ebp
  80086c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80086e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800872:	7e 1c                	jle    800890 <getint+0x25>
		return va_arg(*ap, long long);
  800874:	8b 45 08             	mov    0x8(%ebp),%eax
  800877:	8b 00                	mov    (%eax),%eax
  800879:	8d 50 08             	lea    0x8(%eax),%edx
  80087c:	8b 45 08             	mov    0x8(%ebp),%eax
  80087f:	89 10                	mov    %edx,(%eax)
  800881:	8b 45 08             	mov    0x8(%ebp),%eax
  800884:	8b 00                	mov    (%eax),%eax
  800886:	83 e8 08             	sub    $0x8,%eax
  800889:	8b 50 04             	mov    0x4(%eax),%edx
  80088c:	8b 00                	mov    (%eax),%eax
  80088e:	eb 38                	jmp    8008c8 <getint+0x5d>
	else if (lflag)
  800890:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800894:	74 1a                	je     8008b0 <getint+0x45>
		return va_arg(*ap, long);
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	8b 00                	mov    (%eax),%eax
  80089b:	8d 50 04             	lea    0x4(%eax),%edx
  80089e:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a1:	89 10                	mov    %edx,(%eax)
  8008a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a6:	8b 00                	mov    (%eax),%eax
  8008a8:	83 e8 04             	sub    $0x4,%eax
  8008ab:	8b 00                	mov    (%eax),%eax
  8008ad:	99                   	cltd   
  8008ae:	eb 18                	jmp    8008c8 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	8b 00                	mov    (%eax),%eax
  8008b5:	8d 50 04             	lea    0x4(%eax),%edx
  8008b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bb:	89 10                	mov    %edx,(%eax)
  8008bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c0:	8b 00                	mov    (%eax),%eax
  8008c2:	83 e8 04             	sub    $0x4,%eax
  8008c5:	8b 00                	mov    (%eax),%eax
  8008c7:	99                   	cltd   
}
  8008c8:	5d                   	pop    %ebp
  8008c9:	c3                   	ret    

008008ca <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008ca:	55                   	push   %ebp
  8008cb:	89 e5                	mov    %esp,%ebp
  8008cd:	56                   	push   %esi
  8008ce:	53                   	push   %ebx
  8008cf:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008d2:	eb 17                	jmp    8008eb <vprintfmt+0x21>
			if (ch == '\0')
  8008d4:	85 db                	test   %ebx,%ebx
  8008d6:	0f 84 c1 03 00 00    	je     800c9d <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008dc:	83 ec 08             	sub    $0x8,%esp
  8008df:	ff 75 0c             	pushl  0xc(%ebp)
  8008e2:	53                   	push   %ebx
  8008e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e6:	ff d0                	call   *%eax
  8008e8:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ee:	8d 50 01             	lea    0x1(%eax),%edx
  8008f1:	89 55 10             	mov    %edx,0x10(%ebp)
  8008f4:	8a 00                	mov    (%eax),%al
  8008f6:	0f b6 d8             	movzbl %al,%ebx
  8008f9:	83 fb 25             	cmp    $0x25,%ebx
  8008fc:	75 d6                	jne    8008d4 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008fe:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800902:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800909:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800910:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800917:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80091e:	8b 45 10             	mov    0x10(%ebp),%eax
  800921:	8d 50 01             	lea    0x1(%eax),%edx
  800924:	89 55 10             	mov    %edx,0x10(%ebp)
  800927:	8a 00                	mov    (%eax),%al
  800929:	0f b6 d8             	movzbl %al,%ebx
  80092c:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80092f:	83 f8 5b             	cmp    $0x5b,%eax
  800932:	0f 87 3d 03 00 00    	ja     800c75 <vprintfmt+0x3ab>
  800938:	8b 04 85 18 25 80 00 	mov    0x802518(,%eax,4),%eax
  80093f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800941:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800945:	eb d7                	jmp    80091e <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800947:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80094b:	eb d1                	jmp    80091e <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80094d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800954:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800957:	89 d0                	mov    %edx,%eax
  800959:	c1 e0 02             	shl    $0x2,%eax
  80095c:	01 d0                	add    %edx,%eax
  80095e:	01 c0                	add    %eax,%eax
  800960:	01 d8                	add    %ebx,%eax
  800962:	83 e8 30             	sub    $0x30,%eax
  800965:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800968:	8b 45 10             	mov    0x10(%ebp),%eax
  80096b:	8a 00                	mov    (%eax),%al
  80096d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800970:	83 fb 2f             	cmp    $0x2f,%ebx
  800973:	7e 3e                	jle    8009b3 <vprintfmt+0xe9>
  800975:	83 fb 39             	cmp    $0x39,%ebx
  800978:	7f 39                	jg     8009b3 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80097a:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80097d:	eb d5                	jmp    800954 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80097f:	8b 45 14             	mov    0x14(%ebp),%eax
  800982:	83 c0 04             	add    $0x4,%eax
  800985:	89 45 14             	mov    %eax,0x14(%ebp)
  800988:	8b 45 14             	mov    0x14(%ebp),%eax
  80098b:	83 e8 04             	sub    $0x4,%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800993:	eb 1f                	jmp    8009b4 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800995:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800999:	79 83                	jns    80091e <vprintfmt+0x54>
				width = 0;
  80099b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009a2:	e9 77 ff ff ff       	jmp    80091e <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009a7:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009ae:	e9 6b ff ff ff       	jmp    80091e <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009b3:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009b4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009b8:	0f 89 60 ff ff ff    	jns    80091e <vprintfmt+0x54>
				width = precision, precision = -1;
  8009be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009c1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009c4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009cb:	e9 4e ff ff ff       	jmp    80091e <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009d0:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009d3:	e9 46 ff ff ff       	jmp    80091e <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009db:	83 c0 04             	add    $0x4,%eax
  8009de:	89 45 14             	mov    %eax,0x14(%ebp)
  8009e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e4:	83 e8 04             	sub    $0x4,%eax
  8009e7:	8b 00                	mov    (%eax),%eax
  8009e9:	83 ec 08             	sub    $0x8,%esp
  8009ec:	ff 75 0c             	pushl  0xc(%ebp)
  8009ef:	50                   	push   %eax
  8009f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f3:	ff d0                	call   *%eax
  8009f5:	83 c4 10             	add    $0x10,%esp
			break;
  8009f8:	e9 9b 02 00 00       	jmp    800c98 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009fd:	8b 45 14             	mov    0x14(%ebp),%eax
  800a00:	83 c0 04             	add    $0x4,%eax
  800a03:	89 45 14             	mov    %eax,0x14(%ebp)
  800a06:	8b 45 14             	mov    0x14(%ebp),%eax
  800a09:	83 e8 04             	sub    $0x4,%eax
  800a0c:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a0e:	85 db                	test   %ebx,%ebx
  800a10:	79 02                	jns    800a14 <vprintfmt+0x14a>
				err = -err;
  800a12:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a14:	83 fb 64             	cmp    $0x64,%ebx
  800a17:	7f 0b                	jg     800a24 <vprintfmt+0x15a>
  800a19:	8b 34 9d 60 23 80 00 	mov    0x802360(,%ebx,4),%esi
  800a20:	85 f6                	test   %esi,%esi
  800a22:	75 19                	jne    800a3d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a24:	53                   	push   %ebx
  800a25:	68 05 25 80 00       	push   $0x802505
  800a2a:	ff 75 0c             	pushl  0xc(%ebp)
  800a2d:	ff 75 08             	pushl  0x8(%ebp)
  800a30:	e8 70 02 00 00       	call   800ca5 <printfmt>
  800a35:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a38:	e9 5b 02 00 00       	jmp    800c98 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a3d:	56                   	push   %esi
  800a3e:	68 0e 25 80 00       	push   $0x80250e
  800a43:	ff 75 0c             	pushl  0xc(%ebp)
  800a46:	ff 75 08             	pushl  0x8(%ebp)
  800a49:	e8 57 02 00 00       	call   800ca5 <printfmt>
  800a4e:	83 c4 10             	add    $0x10,%esp
			break;
  800a51:	e9 42 02 00 00       	jmp    800c98 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a56:	8b 45 14             	mov    0x14(%ebp),%eax
  800a59:	83 c0 04             	add    $0x4,%eax
  800a5c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a5f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a62:	83 e8 04             	sub    $0x4,%eax
  800a65:	8b 30                	mov    (%eax),%esi
  800a67:	85 f6                	test   %esi,%esi
  800a69:	75 05                	jne    800a70 <vprintfmt+0x1a6>
				p = "(null)";
  800a6b:	be 11 25 80 00       	mov    $0x802511,%esi
			if (width > 0 && padc != '-')
  800a70:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a74:	7e 6d                	jle    800ae3 <vprintfmt+0x219>
  800a76:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a7a:	74 67                	je     800ae3 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a7c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a7f:	83 ec 08             	sub    $0x8,%esp
  800a82:	50                   	push   %eax
  800a83:	56                   	push   %esi
  800a84:	e8 1e 03 00 00       	call   800da7 <strnlen>
  800a89:	83 c4 10             	add    $0x10,%esp
  800a8c:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a8f:	eb 16                	jmp    800aa7 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a91:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a95:	83 ec 08             	sub    $0x8,%esp
  800a98:	ff 75 0c             	pushl  0xc(%ebp)
  800a9b:	50                   	push   %eax
  800a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9f:	ff d0                	call   *%eax
  800aa1:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800aa4:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aab:	7f e4                	jg     800a91 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aad:	eb 34                	jmp    800ae3 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800aaf:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ab3:	74 1c                	je     800ad1 <vprintfmt+0x207>
  800ab5:	83 fb 1f             	cmp    $0x1f,%ebx
  800ab8:	7e 05                	jle    800abf <vprintfmt+0x1f5>
  800aba:	83 fb 7e             	cmp    $0x7e,%ebx
  800abd:	7e 12                	jle    800ad1 <vprintfmt+0x207>
					putch('?', putdat);
  800abf:	83 ec 08             	sub    $0x8,%esp
  800ac2:	ff 75 0c             	pushl  0xc(%ebp)
  800ac5:	6a 3f                	push   $0x3f
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	ff d0                	call   *%eax
  800acc:	83 c4 10             	add    $0x10,%esp
  800acf:	eb 0f                	jmp    800ae0 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ad1:	83 ec 08             	sub    $0x8,%esp
  800ad4:	ff 75 0c             	pushl  0xc(%ebp)
  800ad7:	53                   	push   %ebx
  800ad8:	8b 45 08             	mov    0x8(%ebp),%eax
  800adb:	ff d0                	call   *%eax
  800add:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ae0:	ff 4d e4             	decl   -0x1c(%ebp)
  800ae3:	89 f0                	mov    %esi,%eax
  800ae5:	8d 70 01             	lea    0x1(%eax),%esi
  800ae8:	8a 00                	mov    (%eax),%al
  800aea:	0f be d8             	movsbl %al,%ebx
  800aed:	85 db                	test   %ebx,%ebx
  800aef:	74 24                	je     800b15 <vprintfmt+0x24b>
  800af1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800af5:	78 b8                	js     800aaf <vprintfmt+0x1e5>
  800af7:	ff 4d e0             	decl   -0x20(%ebp)
  800afa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800afe:	79 af                	jns    800aaf <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b00:	eb 13                	jmp    800b15 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b02:	83 ec 08             	sub    $0x8,%esp
  800b05:	ff 75 0c             	pushl  0xc(%ebp)
  800b08:	6a 20                	push   $0x20
  800b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0d:	ff d0                	call   *%eax
  800b0f:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b12:	ff 4d e4             	decl   -0x1c(%ebp)
  800b15:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b19:	7f e7                	jg     800b02 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b1b:	e9 78 01 00 00       	jmp    800c98 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b20:	83 ec 08             	sub    $0x8,%esp
  800b23:	ff 75 e8             	pushl  -0x18(%ebp)
  800b26:	8d 45 14             	lea    0x14(%ebp),%eax
  800b29:	50                   	push   %eax
  800b2a:	e8 3c fd ff ff       	call   80086b <getint>
  800b2f:	83 c4 10             	add    $0x10,%esp
  800b32:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b35:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b3e:	85 d2                	test   %edx,%edx
  800b40:	79 23                	jns    800b65 <vprintfmt+0x29b>
				putch('-', putdat);
  800b42:	83 ec 08             	sub    $0x8,%esp
  800b45:	ff 75 0c             	pushl  0xc(%ebp)
  800b48:	6a 2d                	push   $0x2d
  800b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4d:	ff d0                	call   *%eax
  800b4f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b58:	f7 d8                	neg    %eax
  800b5a:	83 d2 00             	adc    $0x0,%edx
  800b5d:	f7 da                	neg    %edx
  800b5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b62:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b65:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b6c:	e9 bc 00 00 00       	jmp    800c2d <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b71:	83 ec 08             	sub    $0x8,%esp
  800b74:	ff 75 e8             	pushl  -0x18(%ebp)
  800b77:	8d 45 14             	lea    0x14(%ebp),%eax
  800b7a:	50                   	push   %eax
  800b7b:	e8 84 fc ff ff       	call   800804 <getuint>
  800b80:	83 c4 10             	add    $0x10,%esp
  800b83:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b86:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b89:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b90:	e9 98 00 00 00       	jmp    800c2d <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b95:	83 ec 08             	sub    $0x8,%esp
  800b98:	ff 75 0c             	pushl  0xc(%ebp)
  800b9b:	6a 58                	push   $0x58
  800b9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba0:	ff d0                	call   *%eax
  800ba2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ba5:	83 ec 08             	sub    $0x8,%esp
  800ba8:	ff 75 0c             	pushl  0xc(%ebp)
  800bab:	6a 58                	push   $0x58
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb0:	ff d0                	call   *%eax
  800bb2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bb5:	83 ec 08             	sub    $0x8,%esp
  800bb8:	ff 75 0c             	pushl  0xc(%ebp)
  800bbb:	6a 58                	push   $0x58
  800bbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc0:	ff d0                	call   *%eax
  800bc2:	83 c4 10             	add    $0x10,%esp
			break;
  800bc5:	e9 ce 00 00 00       	jmp    800c98 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bca:	83 ec 08             	sub    $0x8,%esp
  800bcd:	ff 75 0c             	pushl  0xc(%ebp)
  800bd0:	6a 30                	push   $0x30
  800bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd5:	ff d0                	call   *%eax
  800bd7:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bda:	83 ec 08             	sub    $0x8,%esp
  800bdd:	ff 75 0c             	pushl  0xc(%ebp)
  800be0:	6a 78                	push   $0x78
  800be2:	8b 45 08             	mov    0x8(%ebp),%eax
  800be5:	ff d0                	call   *%eax
  800be7:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bea:	8b 45 14             	mov    0x14(%ebp),%eax
  800bed:	83 c0 04             	add    $0x4,%eax
  800bf0:	89 45 14             	mov    %eax,0x14(%ebp)
  800bf3:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf6:	83 e8 04             	sub    $0x4,%eax
  800bf9:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bfb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bfe:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c05:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c0c:	eb 1f                	jmp    800c2d <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c0e:	83 ec 08             	sub    $0x8,%esp
  800c11:	ff 75 e8             	pushl  -0x18(%ebp)
  800c14:	8d 45 14             	lea    0x14(%ebp),%eax
  800c17:	50                   	push   %eax
  800c18:	e8 e7 fb ff ff       	call   800804 <getuint>
  800c1d:	83 c4 10             	add    $0x10,%esp
  800c20:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c23:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c26:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c2d:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c34:	83 ec 04             	sub    $0x4,%esp
  800c37:	52                   	push   %edx
  800c38:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c3b:	50                   	push   %eax
  800c3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3f:	ff 75 f0             	pushl  -0x10(%ebp)
  800c42:	ff 75 0c             	pushl  0xc(%ebp)
  800c45:	ff 75 08             	pushl  0x8(%ebp)
  800c48:	e8 00 fb ff ff       	call   80074d <printnum>
  800c4d:	83 c4 20             	add    $0x20,%esp
			break;
  800c50:	eb 46                	jmp    800c98 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c52:	83 ec 08             	sub    $0x8,%esp
  800c55:	ff 75 0c             	pushl  0xc(%ebp)
  800c58:	53                   	push   %ebx
  800c59:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5c:	ff d0                	call   *%eax
  800c5e:	83 c4 10             	add    $0x10,%esp
			break;
  800c61:	eb 35                	jmp    800c98 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c63:	c6 05 80 30 80 00 00 	movb   $0x0,0x803080
			break;
  800c6a:	eb 2c                	jmp    800c98 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c6c:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
			break;
  800c73:	eb 23                	jmp    800c98 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c75:	83 ec 08             	sub    $0x8,%esp
  800c78:	ff 75 0c             	pushl  0xc(%ebp)
  800c7b:	6a 25                	push   $0x25
  800c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c80:	ff d0                	call   *%eax
  800c82:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c85:	ff 4d 10             	decl   0x10(%ebp)
  800c88:	eb 03                	jmp    800c8d <vprintfmt+0x3c3>
  800c8a:	ff 4d 10             	decl   0x10(%ebp)
  800c8d:	8b 45 10             	mov    0x10(%ebp),%eax
  800c90:	48                   	dec    %eax
  800c91:	8a 00                	mov    (%eax),%al
  800c93:	3c 25                	cmp    $0x25,%al
  800c95:	75 f3                	jne    800c8a <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c97:	90                   	nop
		}
	}
  800c98:	e9 35 fc ff ff       	jmp    8008d2 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c9d:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c9e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800ca1:	5b                   	pop    %ebx
  800ca2:	5e                   	pop    %esi
  800ca3:	5d                   	pop    %ebp
  800ca4:	c3                   	ret    

00800ca5 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800ca5:	55                   	push   %ebp
  800ca6:	89 e5                	mov    %esp,%ebp
  800ca8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cab:	8d 45 10             	lea    0x10(%ebp),%eax
  800cae:	83 c0 04             	add    $0x4,%eax
  800cb1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cb4:	8b 45 10             	mov    0x10(%ebp),%eax
  800cb7:	ff 75 f4             	pushl  -0xc(%ebp)
  800cba:	50                   	push   %eax
  800cbb:	ff 75 0c             	pushl  0xc(%ebp)
  800cbe:	ff 75 08             	pushl  0x8(%ebp)
  800cc1:	e8 04 fc ff ff       	call   8008ca <vprintfmt>
  800cc6:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cc9:	90                   	nop
  800cca:	c9                   	leave  
  800ccb:	c3                   	ret    

00800ccc <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ccc:	55                   	push   %ebp
  800ccd:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ccf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd2:	8b 40 08             	mov    0x8(%eax),%eax
  800cd5:	8d 50 01             	lea    0x1(%eax),%edx
  800cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdb:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cde:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce1:	8b 10                	mov    (%eax),%edx
  800ce3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce6:	8b 40 04             	mov    0x4(%eax),%eax
  800ce9:	39 c2                	cmp    %eax,%edx
  800ceb:	73 12                	jae    800cff <sprintputch+0x33>
		*b->buf++ = ch;
  800ced:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf0:	8b 00                	mov    (%eax),%eax
  800cf2:	8d 48 01             	lea    0x1(%eax),%ecx
  800cf5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cf8:	89 0a                	mov    %ecx,(%edx)
  800cfa:	8b 55 08             	mov    0x8(%ebp),%edx
  800cfd:	88 10                	mov    %dl,(%eax)
}
  800cff:	90                   	nop
  800d00:	5d                   	pop    %ebp
  800d01:	c3                   	ret    

00800d02 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d02:	55                   	push   %ebp
  800d03:	89 e5                	mov    %esp,%ebp
  800d05:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d11:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d14:	8b 45 08             	mov    0x8(%ebp),%eax
  800d17:	01 d0                	add    %edx,%eax
  800d19:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d1c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d23:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d27:	74 06                	je     800d2f <vsnprintf+0x2d>
  800d29:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d2d:	7f 07                	jg     800d36 <vsnprintf+0x34>
		return -E_INVAL;
  800d2f:	b8 03 00 00 00       	mov    $0x3,%eax
  800d34:	eb 20                	jmp    800d56 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d36:	ff 75 14             	pushl  0x14(%ebp)
  800d39:	ff 75 10             	pushl  0x10(%ebp)
  800d3c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d3f:	50                   	push   %eax
  800d40:	68 cc 0c 80 00       	push   $0x800ccc
  800d45:	e8 80 fb ff ff       	call   8008ca <vprintfmt>
  800d4a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d4d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d50:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d53:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d56:	c9                   	leave  
  800d57:	c3                   	ret    

00800d58 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d58:	55                   	push   %ebp
  800d59:	89 e5                	mov    %esp,%ebp
  800d5b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d5e:	8d 45 10             	lea    0x10(%ebp),%eax
  800d61:	83 c0 04             	add    $0x4,%eax
  800d64:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d67:	8b 45 10             	mov    0x10(%ebp),%eax
  800d6a:	ff 75 f4             	pushl  -0xc(%ebp)
  800d6d:	50                   	push   %eax
  800d6e:	ff 75 0c             	pushl  0xc(%ebp)
  800d71:	ff 75 08             	pushl  0x8(%ebp)
  800d74:	e8 89 ff ff ff       	call   800d02 <vsnprintf>
  800d79:	83 c4 10             	add    $0x10,%esp
  800d7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d82:	c9                   	leave  
  800d83:	c3                   	ret    

00800d84 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d84:	55                   	push   %ebp
  800d85:	89 e5                	mov    %esp,%ebp
  800d87:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d8a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d91:	eb 06                	jmp    800d99 <strlen+0x15>
		n++;
  800d93:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d96:	ff 45 08             	incl   0x8(%ebp)
  800d99:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9c:	8a 00                	mov    (%eax),%al
  800d9e:	84 c0                	test   %al,%al
  800da0:	75 f1                	jne    800d93 <strlen+0xf>
		n++;
	return n;
  800da2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da5:	c9                   	leave  
  800da6:	c3                   	ret    

00800da7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800da7:	55                   	push   %ebp
  800da8:	89 e5                	mov    %esp,%ebp
  800daa:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800db4:	eb 09                	jmp    800dbf <strnlen+0x18>
		n++;
  800db6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800db9:	ff 45 08             	incl   0x8(%ebp)
  800dbc:	ff 4d 0c             	decl   0xc(%ebp)
  800dbf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dc3:	74 09                	je     800dce <strnlen+0x27>
  800dc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc8:	8a 00                	mov    (%eax),%al
  800dca:	84 c0                	test   %al,%al
  800dcc:	75 e8                	jne    800db6 <strnlen+0xf>
		n++;
	return n;
  800dce:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd1:	c9                   	leave  
  800dd2:	c3                   	ret    

00800dd3 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800dd3:	55                   	push   %ebp
  800dd4:	89 e5                	mov    %esp,%ebp
  800dd6:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ddf:	90                   	nop
  800de0:	8b 45 08             	mov    0x8(%ebp),%eax
  800de3:	8d 50 01             	lea    0x1(%eax),%edx
  800de6:	89 55 08             	mov    %edx,0x8(%ebp)
  800de9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dec:	8d 4a 01             	lea    0x1(%edx),%ecx
  800def:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800df2:	8a 12                	mov    (%edx),%dl
  800df4:	88 10                	mov    %dl,(%eax)
  800df6:	8a 00                	mov    (%eax),%al
  800df8:	84 c0                	test   %al,%al
  800dfa:	75 e4                	jne    800de0 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dfc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dff:	c9                   	leave  
  800e00:	c3                   	ret    

00800e01 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e01:	55                   	push   %ebp
  800e02:	89 e5                	mov    %esp,%ebp
  800e04:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e0d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e14:	eb 1f                	jmp    800e35 <strncpy+0x34>
		*dst++ = *src;
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	8d 50 01             	lea    0x1(%eax),%edx
  800e1c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e1f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e22:	8a 12                	mov    (%edx),%dl
  800e24:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e29:	8a 00                	mov    (%eax),%al
  800e2b:	84 c0                	test   %al,%al
  800e2d:	74 03                	je     800e32 <strncpy+0x31>
			src++;
  800e2f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e32:	ff 45 fc             	incl   -0x4(%ebp)
  800e35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e38:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e3b:	72 d9                	jb     800e16 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e3d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e40:	c9                   	leave  
  800e41:	c3                   	ret    

00800e42 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e42:	55                   	push   %ebp
  800e43:	89 e5                	mov    %esp,%ebp
  800e45:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e4e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e52:	74 30                	je     800e84 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e54:	eb 16                	jmp    800e6c <strlcpy+0x2a>
			*dst++ = *src++;
  800e56:	8b 45 08             	mov    0x8(%ebp),%eax
  800e59:	8d 50 01             	lea    0x1(%eax),%edx
  800e5c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e5f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e62:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e65:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e68:	8a 12                	mov    (%edx),%dl
  800e6a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e6c:	ff 4d 10             	decl   0x10(%ebp)
  800e6f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e73:	74 09                	je     800e7e <strlcpy+0x3c>
  800e75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e78:	8a 00                	mov    (%eax),%al
  800e7a:	84 c0                	test   %al,%al
  800e7c:	75 d8                	jne    800e56 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e81:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e84:	8b 55 08             	mov    0x8(%ebp),%edx
  800e87:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8a:	29 c2                	sub    %eax,%edx
  800e8c:	89 d0                	mov    %edx,%eax
}
  800e8e:	c9                   	leave  
  800e8f:	c3                   	ret    

00800e90 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e90:	55                   	push   %ebp
  800e91:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e93:	eb 06                	jmp    800e9b <strcmp+0xb>
		p++, q++;
  800e95:	ff 45 08             	incl   0x8(%ebp)
  800e98:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9e:	8a 00                	mov    (%eax),%al
  800ea0:	84 c0                	test   %al,%al
  800ea2:	74 0e                	je     800eb2 <strcmp+0x22>
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8a 10                	mov    (%eax),%dl
  800ea9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eac:	8a 00                	mov    (%eax),%al
  800eae:	38 c2                	cmp    %al,%dl
  800eb0:	74 e3                	je     800e95 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	0f b6 d0             	movzbl %al,%edx
  800eba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ebd:	8a 00                	mov    (%eax),%al
  800ebf:	0f b6 c0             	movzbl %al,%eax
  800ec2:	29 c2                	sub    %eax,%edx
  800ec4:	89 d0                	mov    %edx,%eax
}
  800ec6:	5d                   	pop    %ebp
  800ec7:	c3                   	ret    

00800ec8 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ec8:	55                   	push   %ebp
  800ec9:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ecb:	eb 09                	jmp    800ed6 <strncmp+0xe>
		n--, p++, q++;
  800ecd:	ff 4d 10             	decl   0x10(%ebp)
  800ed0:	ff 45 08             	incl   0x8(%ebp)
  800ed3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ed6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eda:	74 17                	je     800ef3 <strncmp+0x2b>
  800edc:	8b 45 08             	mov    0x8(%ebp),%eax
  800edf:	8a 00                	mov    (%eax),%al
  800ee1:	84 c0                	test   %al,%al
  800ee3:	74 0e                	je     800ef3 <strncmp+0x2b>
  800ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee8:	8a 10                	mov    (%eax),%dl
  800eea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	38 c2                	cmp    %al,%dl
  800ef1:	74 da                	je     800ecd <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ef3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef7:	75 07                	jne    800f00 <strncmp+0x38>
		return 0;
  800ef9:	b8 00 00 00 00       	mov    $0x0,%eax
  800efe:	eb 14                	jmp    800f14 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f00:	8b 45 08             	mov    0x8(%ebp),%eax
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	0f b6 d0             	movzbl %al,%edx
  800f08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0b:	8a 00                	mov    (%eax),%al
  800f0d:	0f b6 c0             	movzbl %al,%eax
  800f10:	29 c2                	sub    %eax,%edx
  800f12:	89 d0                	mov    %edx,%eax
}
  800f14:	5d                   	pop    %ebp
  800f15:	c3                   	ret    

00800f16 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f16:	55                   	push   %ebp
  800f17:	89 e5                	mov    %esp,%ebp
  800f19:	83 ec 04             	sub    $0x4,%esp
  800f1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f22:	eb 12                	jmp    800f36 <strchr+0x20>
		if (*s == c)
  800f24:	8b 45 08             	mov    0x8(%ebp),%eax
  800f27:	8a 00                	mov    (%eax),%al
  800f29:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f2c:	75 05                	jne    800f33 <strchr+0x1d>
			return (char *) s;
  800f2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f31:	eb 11                	jmp    800f44 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f33:	ff 45 08             	incl   0x8(%ebp)
  800f36:	8b 45 08             	mov    0x8(%ebp),%eax
  800f39:	8a 00                	mov    (%eax),%al
  800f3b:	84 c0                	test   %al,%al
  800f3d:	75 e5                	jne    800f24 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f3f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f44:	c9                   	leave  
  800f45:	c3                   	ret    

00800f46 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f46:	55                   	push   %ebp
  800f47:	89 e5                	mov    %esp,%ebp
  800f49:	83 ec 04             	sub    $0x4,%esp
  800f4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f52:	eb 0d                	jmp    800f61 <strfind+0x1b>
		if (*s == c)
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f5c:	74 0e                	je     800f6c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f5e:	ff 45 08             	incl   0x8(%ebp)
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8a 00                	mov    (%eax),%al
  800f66:	84 c0                	test   %al,%al
  800f68:	75 ea                	jne    800f54 <strfind+0xe>
  800f6a:	eb 01                	jmp    800f6d <strfind+0x27>
		if (*s == c)
			break;
  800f6c:	90                   	nop
	return (char *) s;
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f70:	c9                   	leave  
  800f71:	c3                   	ret    

00800f72 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f72:	55                   	push   %ebp
  800f73:	89 e5                	mov    %esp,%ebp
  800f75:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f7e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f82:	76 63                	jbe    800fe7 <memset+0x75>
		uint64 data_block = c;
  800f84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f87:	99                   	cltd   
  800f88:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f8b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f91:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f94:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f98:	c1 e0 08             	shl    $0x8,%eax
  800f9b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f9e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fa1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fab:	c1 e0 10             	shl    $0x10,%eax
  800fae:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fb1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fb4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fba:	89 c2                	mov    %eax,%edx
  800fbc:	b8 00 00 00 00       	mov    $0x0,%eax
  800fc1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fc4:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fc7:	eb 18                	jmp    800fe1 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fc9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fcc:	8d 41 08             	lea    0x8(%ecx),%eax
  800fcf:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd8:	89 01                	mov    %eax,(%ecx)
  800fda:	89 51 04             	mov    %edx,0x4(%ecx)
  800fdd:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fe1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe5:	77 e2                	ja     800fc9 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fe7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800feb:	74 23                	je     801010 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ff3:	eb 0e                	jmp    801003 <memset+0x91>
			*p8++ = (uint8)c;
  800ff5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff8:	8d 50 01             	lea    0x1(%eax),%edx
  800ffb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ffe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801001:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801003:	8b 45 10             	mov    0x10(%ebp),%eax
  801006:	8d 50 ff             	lea    -0x1(%eax),%edx
  801009:	89 55 10             	mov    %edx,0x10(%ebp)
  80100c:	85 c0                	test   %eax,%eax
  80100e:	75 e5                	jne    800ff5 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801010:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801013:	c9                   	leave  
  801014:	c3                   	ret    

00801015 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801015:	55                   	push   %ebp
  801016:	89 e5                	mov    %esp,%ebp
  801018:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80101b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801021:	8b 45 08             	mov    0x8(%ebp),%eax
  801024:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801027:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80102b:	76 24                	jbe    801051 <memcpy+0x3c>
		while(n >= 8){
  80102d:	eb 1c                	jmp    80104b <memcpy+0x36>
			*d64 = *s64;
  80102f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801032:	8b 50 04             	mov    0x4(%eax),%edx
  801035:	8b 00                	mov    (%eax),%eax
  801037:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80103a:	89 01                	mov    %eax,(%ecx)
  80103c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80103f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801043:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801047:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80104b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80104f:	77 de                	ja     80102f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801051:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801055:	74 31                	je     801088 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801057:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80105d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801060:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801063:	eb 16                	jmp    80107b <memcpy+0x66>
			*d8++ = *s8++;
  801065:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801068:	8d 50 01             	lea    0x1(%eax),%edx
  80106b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80106e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801071:	8d 4a 01             	lea    0x1(%edx),%ecx
  801074:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801077:	8a 12                	mov    (%edx),%dl
  801079:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80107b:	8b 45 10             	mov    0x10(%ebp),%eax
  80107e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801081:	89 55 10             	mov    %edx,0x10(%ebp)
  801084:	85 c0                	test   %eax,%eax
  801086:	75 dd                	jne    801065 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801088:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80108b:	c9                   	leave  
  80108c:	c3                   	ret    

0080108d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80108d:	55                   	push   %ebp
  80108e:	89 e5                	mov    %esp,%ebp
  801090:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801093:	8b 45 0c             	mov    0xc(%ebp),%eax
  801096:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801099:	8b 45 08             	mov    0x8(%ebp),%eax
  80109c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80109f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010a5:	73 50                	jae    8010f7 <memmove+0x6a>
  8010a7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ad:	01 d0                	add    %edx,%eax
  8010af:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010b2:	76 43                	jbe    8010f7 <memmove+0x6a>
		s += n;
  8010b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bd:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010c0:	eb 10                	jmp    8010d2 <memmove+0x45>
			*--d = *--s;
  8010c2:	ff 4d f8             	decl   -0x8(%ebp)
  8010c5:	ff 4d fc             	decl   -0x4(%ebp)
  8010c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010cb:	8a 10                	mov    (%eax),%dl
  8010cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d0:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8010db:	85 c0                	test   %eax,%eax
  8010dd:	75 e3                	jne    8010c2 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010df:	eb 23                	jmp    801104 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e4:	8d 50 01             	lea    0x1(%eax),%edx
  8010e7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010ea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ed:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010f0:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010f3:	8a 12                	mov    (%edx),%dl
  8010f5:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010fd:	89 55 10             	mov    %edx,0x10(%ebp)
  801100:	85 c0                	test   %eax,%eax
  801102:	75 dd                	jne    8010e1 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801104:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801107:	c9                   	leave  
  801108:	c3                   	ret    

00801109 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801109:	55                   	push   %ebp
  80110a:	89 e5                	mov    %esp,%ebp
  80110c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80110f:	8b 45 08             	mov    0x8(%ebp),%eax
  801112:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801115:	8b 45 0c             	mov    0xc(%ebp),%eax
  801118:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80111b:	eb 2a                	jmp    801147 <memcmp+0x3e>
		if (*s1 != *s2)
  80111d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801120:	8a 10                	mov    (%eax),%dl
  801122:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801125:	8a 00                	mov    (%eax),%al
  801127:	38 c2                	cmp    %al,%dl
  801129:	74 16                	je     801141 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80112b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	0f b6 d0             	movzbl %al,%edx
  801133:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801136:	8a 00                	mov    (%eax),%al
  801138:	0f b6 c0             	movzbl %al,%eax
  80113b:	29 c2                	sub    %eax,%edx
  80113d:	89 d0                	mov    %edx,%eax
  80113f:	eb 18                	jmp    801159 <memcmp+0x50>
		s1++, s2++;
  801141:	ff 45 fc             	incl   -0x4(%ebp)
  801144:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801147:	8b 45 10             	mov    0x10(%ebp),%eax
  80114a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114d:	89 55 10             	mov    %edx,0x10(%ebp)
  801150:	85 c0                	test   %eax,%eax
  801152:	75 c9                	jne    80111d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801154:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801159:	c9                   	leave  
  80115a:	c3                   	ret    

0080115b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80115b:	55                   	push   %ebp
  80115c:	89 e5                	mov    %esp,%ebp
  80115e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801161:	8b 55 08             	mov    0x8(%ebp),%edx
  801164:	8b 45 10             	mov    0x10(%ebp),%eax
  801167:	01 d0                	add    %edx,%eax
  801169:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80116c:	eb 15                	jmp    801183 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	8a 00                	mov    (%eax),%al
  801173:	0f b6 d0             	movzbl %al,%edx
  801176:	8b 45 0c             	mov    0xc(%ebp),%eax
  801179:	0f b6 c0             	movzbl %al,%eax
  80117c:	39 c2                	cmp    %eax,%edx
  80117e:	74 0d                	je     80118d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801180:	ff 45 08             	incl   0x8(%ebp)
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801189:	72 e3                	jb     80116e <memfind+0x13>
  80118b:	eb 01                	jmp    80118e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80118d:	90                   	nop
	return (void *) s;
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801191:	c9                   	leave  
  801192:	c3                   	ret    

00801193 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801193:	55                   	push   %ebp
  801194:	89 e5                	mov    %esp,%ebp
  801196:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801199:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011a0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011a7:	eb 03                	jmp    8011ac <strtol+0x19>
		s++;
  8011a9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	8a 00                	mov    (%eax),%al
  8011b1:	3c 20                	cmp    $0x20,%al
  8011b3:	74 f4                	je     8011a9 <strtol+0x16>
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	8a 00                	mov    (%eax),%al
  8011ba:	3c 09                	cmp    $0x9,%al
  8011bc:	74 eb                	je     8011a9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3c 2b                	cmp    $0x2b,%al
  8011c5:	75 05                	jne    8011cc <strtol+0x39>
		s++;
  8011c7:	ff 45 08             	incl   0x8(%ebp)
  8011ca:	eb 13                	jmp    8011df <strtol+0x4c>
	else if (*s == '-')
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	8a 00                	mov    (%eax),%al
  8011d1:	3c 2d                	cmp    $0x2d,%al
  8011d3:	75 0a                	jne    8011df <strtol+0x4c>
		s++, neg = 1;
  8011d5:	ff 45 08             	incl   0x8(%ebp)
  8011d8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011df:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011e3:	74 06                	je     8011eb <strtol+0x58>
  8011e5:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011e9:	75 20                	jne    80120b <strtol+0x78>
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ee:	8a 00                	mov    (%eax),%al
  8011f0:	3c 30                	cmp    $0x30,%al
  8011f2:	75 17                	jne    80120b <strtol+0x78>
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	40                   	inc    %eax
  8011f8:	8a 00                	mov    (%eax),%al
  8011fa:	3c 78                	cmp    $0x78,%al
  8011fc:	75 0d                	jne    80120b <strtol+0x78>
		s += 2, base = 16;
  8011fe:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801202:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801209:	eb 28                	jmp    801233 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80120b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80120f:	75 15                	jne    801226 <strtol+0x93>
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	3c 30                	cmp    $0x30,%al
  801218:	75 0c                	jne    801226 <strtol+0x93>
		s++, base = 8;
  80121a:	ff 45 08             	incl   0x8(%ebp)
  80121d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801224:	eb 0d                	jmp    801233 <strtol+0xa0>
	else if (base == 0)
  801226:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80122a:	75 07                	jne    801233 <strtol+0xa0>
		base = 10;
  80122c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	8a 00                	mov    (%eax),%al
  801238:	3c 2f                	cmp    $0x2f,%al
  80123a:	7e 19                	jle    801255 <strtol+0xc2>
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	3c 39                	cmp    $0x39,%al
  801243:	7f 10                	jg     801255 <strtol+0xc2>
			dig = *s - '0';
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	0f be c0             	movsbl %al,%eax
  80124d:	83 e8 30             	sub    $0x30,%eax
  801250:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801253:	eb 42                	jmp    801297 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801255:	8b 45 08             	mov    0x8(%ebp),%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	3c 60                	cmp    $0x60,%al
  80125c:	7e 19                	jle    801277 <strtol+0xe4>
  80125e:	8b 45 08             	mov    0x8(%ebp),%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	3c 7a                	cmp    $0x7a,%al
  801265:	7f 10                	jg     801277 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801267:	8b 45 08             	mov    0x8(%ebp),%eax
  80126a:	8a 00                	mov    (%eax),%al
  80126c:	0f be c0             	movsbl %al,%eax
  80126f:	83 e8 57             	sub    $0x57,%eax
  801272:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801275:	eb 20                	jmp    801297 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801277:	8b 45 08             	mov    0x8(%ebp),%eax
  80127a:	8a 00                	mov    (%eax),%al
  80127c:	3c 40                	cmp    $0x40,%al
  80127e:	7e 39                	jle    8012b9 <strtol+0x126>
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8a 00                	mov    (%eax),%al
  801285:	3c 5a                	cmp    $0x5a,%al
  801287:	7f 30                	jg     8012b9 <strtol+0x126>
			dig = *s - 'A' + 10;
  801289:	8b 45 08             	mov    0x8(%ebp),%eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	0f be c0             	movsbl %al,%eax
  801291:	83 e8 37             	sub    $0x37,%eax
  801294:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801297:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80129a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80129d:	7d 19                	jge    8012b8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80129f:	ff 45 08             	incl   0x8(%ebp)
  8012a2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a5:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012a9:	89 c2                	mov    %eax,%edx
  8012ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ae:	01 d0                	add    %edx,%eax
  8012b0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012b3:	e9 7b ff ff ff       	jmp    801233 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012b8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012b9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012bd:	74 08                	je     8012c7 <strtol+0x134>
		*endptr = (char *) s;
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	8b 55 08             	mov    0x8(%ebp),%edx
  8012c5:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012c7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012cb:	74 07                	je     8012d4 <strtol+0x141>
  8012cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d0:	f7 d8                	neg    %eax
  8012d2:	eb 03                	jmp    8012d7 <strtol+0x144>
  8012d4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012d7:	c9                   	leave  
  8012d8:	c3                   	ret    

008012d9 <ltostr>:

void
ltostr(long value, char *str)
{
  8012d9:	55                   	push   %ebp
  8012da:	89 e5                	mov    %esp,%ebp
  8012dc:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012e6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012ed:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f1:	79 13                	jns    801306 <ltostr+0x2d>
	{
		neg = 1;
  8012f3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fd:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801300:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801303:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801306:	8b 45 08             	mov    0x8(%ebp),%eax
  801309:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80130e:	99                   	cltd   
  80130f:	f7 f9                	idiv   %ecx
  801311:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801314:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801317:	8d 50 01             	lea    0x1(%eax),%edx
  80131a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80131d:	89 c2                	mov    %eax,%edx
  80131f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801322:	01 d0                	add    %edx,%eax
  801324:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801327:	83 c2 30             	add    $0x30,%edx
  80132a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80132c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80132f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801334:	f7 e9                	imul   %ecx
  801336:	c1 fa 02             	sar    $0x2,%edx
  801339:	89 c8                	mov    %ecx,%eax
  80133b:	c1 f8 1f             	sar    $0x1f,%eax
  80133e:	29 c2                	sub    %eax,%edx
  801340:	89 d0                	mov    %edx,%eax
  801342:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801345:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801349:	75 bb                	jne    801306 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80134b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801352:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801355:	48                   	dec    %eax
  801356:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801359:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80135d:	74 3d                	je     80139c <ltostr+0xc3>
		start = 1 ;
  80135f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801366:	eb 34                	jmp    80139c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801368:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80136b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136e:	01 d0                	add    %edx,%eax
  801370:	8a 00                	mov    (%eax),%al
  801372:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801375:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801378:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137b:	01 c2                	add    %eax,%edx
  80137d:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801380:	8b 45 0c             	mov    0xc(%ebp),%eax
  801383:	01 c8                	add    %ecx,%eax
  801385:	8a 00                	mov    (%eax),%al
  801387:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801389:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80138c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138f:	01 c2                	add    %eax,%edx
  801391:	8a 45 eb             	mov    -0x15(%ebp),%al
  801394:	88 02                	mov    %al,(%edx)
		start++ ;
  801396:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801399:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80139c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80139f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013a2:	7c c4                	jl     801368 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013a4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013aa:	01 d0                	add    %edx,%eax
  8013ac:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013af:	90                   	nop
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
  8013b5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013b8:	ff 75 08             	pushl  0x8(%ebp)
  8013bb:	e8 c4 f9 ff ff       	call   800d84 <strlen>
  8013c0:	83 c4 04             	add    $0x4,%esp
  8013c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013c6:	ff 75 0c             	pushl  0xc(%ebp)
  8013c9:	e8 b6 f9 ff ff       	call   800d84 <strlen>
  8013ce:	83 c4 04             	add    $0x4,%esp
  8013d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013d4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013db:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013e2:	eb 17                	jmp    8013fb <strcconcat+0x49>
		final[s] = str1[s] ;
  8013e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ea:	01 c2                	add    %eax,%edx
  8013ec:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f2:	01 c8                	add    %ecx,%eax
  8013f4:	8a 00                	mov    (%eax),%al
  8013f6:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013f8:	ff 45 fc             	incl   -0x4(%ebp)
  8013fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013fe:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801401:	7c e1                	jl     8013e4 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801403:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80140a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801411:	eb 1f                	jmp    801432 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801413:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801416:	8d 50 01             	lea    0x1(%eax),%edx
  801419:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80141c:	89 c2                	mov    %eax,%edx
  80141e:	8b 45 10             	mov    0x10(%ebp),%eax
  801421:	01 c2                	add    %eax,%edx
  801423:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801426:	8b 45 0c             	mov    0xc(%ebp),%eax
  801429:	01 c8                	add    %ecx,%eax
  80142b:	8a 00                	mov    (%eax),%al
  80142d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80142f:	ff 45 f8             	incl   -0x8(%ebp)
  801432:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801435:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801438:	7c d9                	jl     801413 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80143a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80143d:	8b 45 10             	mov    0x10(%ebp),%eax
  801440:	01 d0                	add    %edx,%eax
  801442:	c6 00 00             	movb   $0x0,(%eax)
}
  801445:	90                   	nop
  801446:	c9                   	leave  
  801447:	c3                   	ret    

00801448 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801448:	55                   	push   %ebp
  801449:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80144b:	8b 45 14             	mov    0x14(%ebp),%eax
  80144e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801454:	8b 45 14             	mov    0x14(%ebp),%eax
  801457:	8b 00                	mov    (%eax),%eax
  801459:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801460:	8b 45 10             	mov    0x10(%ebp),%eax
  801463:	01 d0                	add    %edx,%eax
  801465:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80146b:	eb 0c                	jmp    801479 <strsplit+0x31>
			*string++ = 0;
  80146d:	8b 45 08             	mov    0x8(%ebp),%eax
  801470:	8d 50 01             	lea    0x1(%eax),%edx
  801473:	89 55 08             	mov    %edx,0x8(%ebp)
  801476:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801479:	8b 45 08             	mov    0x8(%ebp),%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	84 c0                	test   %al,%al
  801480:	74 18                	je     80149a <strsplit+0x52>
  801482:	8b 45 08             	mov    0x8(%ebp),%eax
  801485:	8a 00                	mov    (%eax),%al
  801487:	0f be c0             	movsbl %al,%eax
  80148a:	50                   	push   %eax
  80148b:	ff 75 0c             	pushl  0xc(%ebp)
  80148e:	e8 83 fa ff ff       	call   800f16 <strchr>
  801493:	83 c4 08             	add    $0x8,%esp
  801496:	85 c0                	test   %eax,%eax
  801498:	75 d3                	jne    80146d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	8a 00                	mov    (%eax),%al
  80149f:	84 c0                	test   %al,%al
  8014a1:	74 5a                	je     8014fd <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a6:	8b 00                	mov    (%eax),%eax
  8014a8:	83 f8 0f             	cmp    $0xf,%eax
  8014ab:	75 07                	jne    8014b4 <strsplit+0x6c>
		{
			return 0;
  8014ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8014b2:	eb 66                	jmp    80151a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b7:	8b 00                	mov    (%eax),%eax
  8014b9:	8d 48 01             	lea    0x1(%eax),%ecx
  8014bc:	8b 55 14             	mov    0x14(%ebp),%edx
  8014bf:	89 0a                	mov    %ecx,(%edx)
  8014c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014cb:	01 c2                	add    %eax,%edx
  8014cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d0:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014d2:	eb 03                	jmp    8014d7 <strsplit+0x8f>
			string++;
  8014d4:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	8a 00                	mov    (%eax),%al
  8014dc:	84 c0                	test   %al,%al
  8014de:	74 8b                	je     80146b <strsplit+0x23>
  8014e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e3:	8a 00                	mov    (%eax),%al
  8014e5:	0f be c0             	movsbl %al,%eax
  8014e8:	50                   	push   %eax
  8014e9:	ff 75 0c             	pushl  0xc(%ebp)
  8014ec:	e8 25 fa ff ff       	call   800f16 <strchr>
  8014f1:	83 c4 08             	add    $0x8,%esp
  8014f4:	85 c0                	test   %eax,%eax
  8014f6:	74 dc                	je     8014d4 <strsplit+0x8c>
			string++;
	}
  8014f8:	e9 6e ff ff ff       	jmp    80146b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014fd:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014fe:	8b 45 14             	mov    0x14(%ebp),%eax
  801501:	8b 00                	mov    (%eax),%eax
  801503:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80150a:	8b 45 10             	mov    0x10(%ebp),%eax
  80150d:	01 d0                	add    %edx,%eax
  80150f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801515:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80151a:	c9                   	leave  
  80151b:	c3                   	ret    

0080151c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80151c:	55                   	push   %ebp
  80151d:	89 e5                	mov    %esp,%ebp
  80151f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801522:	8b 45 08             	mov    0x8(%ebp),%eax
  801525:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801528:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80152f:	eb 4a                	jmp    80157b <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801531:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801534:	8b 45 08             	mov    0x8(%ebp),%eax
  801537:	01 c2                	add    %eax,%edx
  801539:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80153c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153f:	01 c8                	add    %ecx,%eax
  801541:	8a 00                	mov    (%eax),%al
  801543:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801545:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154b:	01 d0                	add    %edx,%eax
  80154d:	8a 00                	mov    (%eax),%al
  80154f:	3c 40                	cmp    $0x40,%al
  801551:	7e 25                	jle    801578 <str2lower+0x5c>
  801553:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801556:	8b 45 0c             	mov    0xc(%ebp),%eax
  801559:	01 d0                	add    %edx,%eax
  80155b:	8a 00                	mov    (%eax),%al
  80155d:	3c 5a                	cmp    $0x5a,%al
  80155f:	7f 17                	jg     801578 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801561:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	01 d0                	add    %edx,%eax
  801569:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80156c:	8b 55 08             	mov    0x8(%ebp),%edx
  80156f:	01 ca                	add    %ecx,%edx
  801571:	8a 12                	mov    (%edx),%dl
  801573:	83 c2 20             	add    $0x20,%edx
  801576:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801578:	ff 45 fc             	incl   -0x4(%ebp)
  80157b:	ff 75 0c             	pushl  0xc(%ebp)
  80157e:	e8 01 f8 ff ff       	call   800d84 <strlen>
  801583:	83 c4 04             	add    $0x4,%esp
  801586:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801589:	7f a6                	jg     801531 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80158b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
  801593:	57                   	push   %edi
  801594:	56                   	push   %esi
  801595:	53                   	push   %ebx
  801596:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801599:	8b 45 08             	mov    0x8(%ebp),%eax
  80159c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80159f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015a2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015a5:	8b 7d 18             	mov    0x18(%ebp),%edi
  8015a8:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8015ab:	cd 30                	int    $0x30
  8015ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8015b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8015b3:	83 c4 10             	add    $0x10,%esp
  8015b6:	5b                   	pop    %ebx
  8015b7:	5e                   	pop    %esi
  8015b8:	5f                   	pop    %edi
  8015b9:	5d                   	pop    %ebp
  8015ba:	c3                   	ret    

008015bb <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8015bb:	55                   	push   %ebp
  8015bc:	89 e5                	mov    %esp,%ebp
  8015be:	83 ec 04             	sub    $0x4,%esp
  8015c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8015c7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015ca:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d1:	6a 00                	push   $0x0
  8015d3:	51                   	push   %ecx
  8015d4:	52                   	push   %edx
  8015d5:	ff 75 0c             	pushl  0xc(%ebp)
  8015d8:	50                   	push   %eax
  8015d9:	6a 00                	push   $0x0
  8015db:	e8 b0 ff ff ff       	call   801590 <syscall>
  8015e0:	83 c4 18             	add    $0x18,%esp
}
  8015e3:	90                   	nop
  8015e4:	c9                   	leave  
  8015e5:	c3                   	ret    

008015e6 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015e6:	55                   	push   %ebp
  8015e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 02                	push   $0x2
  8015f5:	e8 96 ff ff ff       	call   801590 <syscall>
  8015fa:	83 c4 18             	add    $0x18,%esp
}
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801602:	6a 00                	push   $0x0
  801604:	6a 00                	push   $0x0
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	6a 03                	push   $0x3
  80160e:	e8 7d ff ff ff       	call   801590 <syscall>
  801613:	83 c4 18             	add    $0x18,%esp
}
  801616:	90                   	nop
  801617:	c9                   	leave  
  801618:	c3                   	ret    

00801619 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801619:	55                   	push   %ebp
  80161a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80161c:	6a 00                	push   $0x0
  80161e:	6a 00                	push   $0x0
  801620:	6a 00                	push   $0x0
  801622:	6a 00                	push   $0x0
  801624:	6a 00                	push   $0x0
  801626:	6a 04                	push   $0x4
  801628:	e8 63 ff ff ff       	call   801590 <syscall>
  80162d:	83 c4 18             	add    $0x18,%esp
}
  801630:	90                   	nop
  801631:	c9                   	leave  
  801632:	c3                   	ret    

00801633 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801633:	55                   	push   %ebp
  801634:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801636:	8b 55 0c             	mov    0xc(%ebp),%edx
  801639:	8b 45 08             	mov    0x8(%ebp),%eax
  80163c:	6a 00                	push   $0x0
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	52                   	push   %edx
  801643:	50                   	push   %eax
  801644:	6a 08                	push   $0x8
  801646:	e8 45 ff ff ff       	call   801590 <syscall>
  80164b:	83 c4 18             	add    $0x18,%esp
}
  80164e:	c9                   	leave  
  80164f:	c3                   	ret    

00801650 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801650:	55                   	push   %ebp
  801651:	89 e5                	mov    %esp,%ebp
  801653:	56                   	push   %esi
  801654:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801655:	8b 75 18             	mov    0x18(%ebp),%esi
  801658:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80165b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80165e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801661:	8b 45 08             	mov    0x8(%ebp),%eax
  801664:	56                   	push   %esi
  801665:	53                   	push   %ebx
  801666:	51                   	push   %ecx
  801667:	52                   	push   %edx
  801668:	50                   	push   %eax
  801669:	6a 09                	push   $0x9
  80166b:	e8 20 ff ff ff       	call   801590 <syscall>
  801670:	83 c4 18             	add    $0x18,%esp
}
  801673:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801676:	5b                   	pop    %ebx
  801677:	5e                   	pop    %esi
  801678:	5d                   	pop    %ebp
  801679:	c3                   	ret    

0080167a <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80167a:	55                   	push   %ebp
  80167b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	ff 75 08             	pushl  0x8(%ebp)
  801688:	6a 0a                	push   $0xa
  80168a:	e8 01 ff ff ff       	call   801590 <syscall>
  80168f:	83 c4 18             	add    $0x18,%esp
}
  801692:	c9                   	leave  
  801693:	c3                   	ret    

00801694 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801694:	55                   	push   %ebp
  801695:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801697:	6a 00                	push   $0x0
  801699:	6a 00                	push   $0x0
  80169b:	6a 00                	push   $0x0
  80169d:	ff 75 0c             	pushl  0xc(%ebp)
  8016a0:	ff 75 08             	pushl  0x8(%ebp)
  8016a3:	6a 0b                	push   $0xb
  8016a5:	e8 e6 fe ff ff       	call   801590 <syscall>
  8016aa:	83 c4 18             	add    $0x18,%esp
}
  8016ad:	c9                   	leave  
  8016ae:	c3                   	ret    

008016af <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8016af:	55                   	push   %ebp
  8016b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 00                	push   $0x0
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 0c                	push   $0xc
  8016be:	e8 cd fe ff ff       	call   801590 <syscall>
  8016c3:	83 c4 18             	add    $0x18,%esp
}
  8016c6:	c9                   	leave  
  8016c7:	c3                   	ret    

008016c8 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016c8:	55                   	push   %ebp
  8016c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 0d                	push   $0xd
  8016d7:	e8 b4 fe ff ff       	call   801590 <syscall>
  8016dc:	83 c4 18             	add    $0x18,%esp
}
  8016df:	c9                   	leave  
  8016e0:	c3                   	ret    

008016e1 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016e1:	55                   	push   %ebp
  8016e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 0e                	push   $0xe
  8016f0:	e8 9b fe ff ff       	call   801590 <syscall>
  8016f5:	83 c4 18             	add    $0x18,%esp
}
  8016f8:	c9                   	leave  
  8016f9:	c3                   	ret    

008016fa <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 00                	push   $0x0
  801707:	6a 0f                	push   $0xf
  801709:	e8 82 fe ff ff       	call   801590 <syscall>
  80170e:	83 c4 18             	add    $0x18,%esp
}
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	ff 75 08             	pushl  0x8(%ebp)
  801721:	6a 10                	push   $0x10
  801723:	e8 68 fe ff ff       	call   801590 <syscall>
  801728:	83 c4 18             	add    $0x18,%esp
}
  80172b:	c9                   	leave  
  80172c:	c3                   	ret    

0080172d <sys_scarce_memory>:

void sys_scarce_memory()
{
  80172d:	55                   	push   %ebp
  80172e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	6a 11                	push   $0x11
  80173c:	e8 4f fe ff ff       	call   801590 <syscall>
  801741:	83 c4 18             	add    $0x18,%esp
}
  801744:	90                   	nop
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <sys_cputc>:

void
sys_cputc(const char c)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
  80174a:	83 ec 04             	sub    $0x4,%esp
  80174d:	8b 45 08             	mov    0x8(%ebp),%eax
  801750:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801753:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	6a 00                	push   $0x0
  80175f:	50                   	push   %eax
  801760:	6a 01                	push   $0x1
  801762:	e8 29 fe ff ff       	call   801590 <syscall>
  801767:	83 c4 18             	add    $0x18,%esp
}
  80176a:	90                   	nop
  80176b:	c9                   	leave  
  80176c:	c3                   	ret    

0080176d <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80176d:	55                   	push   %ebp
  80176e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 14                	push   $0x14
  80177c:	e8 0f fe ff ff       	call   801590 <syscall>
  801781:	83 c4 18             	add    $0x18,%esp
}
  801784:	90                   	nop
  801785:	c9                   	leave  
  801786:	c3                   	ret    

00801787 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801787:	55                   	push   %ebp
  801788:	89 e5                	mov    %esp,%ebp
  80178a:	83 ec 04             	sub    $0x4,%esp
  80178d:	8b 45 10             	mov    0x10(%ebp),%eax
  801790:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801793:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801796:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80179a:	8b 45 08             	mov    0x8(%ebp),%eax
  80179d:	6a 00                	push   $0x0
  80179f:	51                   	push   %ecx
  8017a0:	52                   	push   %edx
  8017a1:	ff 75 0c             	pushl  0xc(%ebp)
  8017a4:	50                   	push   %eax
  8017a5:	6a 15                	push   $0x15
  8017a7:	e8 e4 fd ff ff       	call   801590 <syscall>
  8017ac:	83 c4 18             	add    $0x18,%esp
}
  8017af:	c9                   	leave  
  8017b0:	c3                   	ret    

008017b1 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8017b1:	55                   	push   %ebp
  8017b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8017b4:	8b 55 10             	mov    0x10(%ebp),%edx
  8017b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	52                   	push   %edx
  8017bf:	50                   	push   %eax
  8017c0:	ff 75 08             	pushl  0x8(%ebp)
  8017c3:	6a 16                	push   $0x16
  8017c5:	e8 c6 fd ff ff       	call   801590 <syscall>
  8017ca:	83 c4 18             	add    $0x18,%esp
}
  8017cd:	c9                   	leave  
  8017ce:	c3                   	ret    

008017cf <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017cf:	55                   	push   %ebp
  8017d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	52                   	push   %edx
  8017df:	50                   	push   %eax
  8017e0:	6a 17                	push   $0x17
  8017e2:	e8 a9 fd ff ff       	call   801590 <syscall>
  8017e7:	83 c4 18             	add    $0x18,%esp
}
  8017ea:	c9                   	leave  
  8017eb:	c3                   	ret    

008017ec <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017ec:	55                   	push   %ebp
  8017ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	52                   	push   %edx
  8017fc:	50                   	push   %eax
  8017fd:	6a 18                	push   $0x18
  8017ff:	e8 8c fd ff ff       	call   801590 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	c9                   	leave  
  801808:	c3                   	ret    

00801809 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	6a 00                	push   $0x0
  801811:	ff 75 14             	pushl  0x14(%ebp)
  801814:	ff 75 10             	pushl  0x10(%ebp)
  801817:	ff 75 0c             	pushl  0xc(%ebp)
  80181a:	50                   	push   %eax
  80181b:	6a 19                	push   $0x19
  80181d:	e8 6e fd ff ff       	call   801590 <syscall>
  801822:	83 c4 18             	add    $0x18,%esp
}
  801825:	c9                   	leave  
  801826:	c3                   	ret    

00801827 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801827:	55                   	push   %ebp
  801828:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80182a:	8b 45 08             	mov    0x8(%ebp),%eax
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	50                   	push   %eax
  801836:	6a 1a                	push   $0x1a
  801838:	e8 53 fd ff ff       	call   801590 <syscall>
  80183d:	83 c4 18             	add    $0x18,%esp
}
  801840:	90                   	nop
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801846:	8b 45 08             	mov    0x8(%ebp),%eax
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	50                   	push   %eax
  801852:	6a 1b                	push   $0x1b
  801854:	e8 37 fd ff ff       	call   801590 <syscall>
  801859:	83 c4 18             	add    $0x18,%esp
}
  80185c:	c9                   	leave  
  80185d:	c3                   	ret    

0080185e <sys_getenvid>:

int32 sys_getenvid(void)
{
  80185e:	55                   	push   %ebp
  80185f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 05                	push   $0x5
  80186d:	e8 1e fd ff ff       	call   801590 <syscall>
  801872:	83 c4 18             	add    $0x18,%esp
}
  801875:	c9                   	leave  
  801876:	c3                   	ret    

00801877 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801877:	55                   	push   %ebp
  801878:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 06                	push   $0x6
  801886:	e8 05 fd ff ff       	call   801590 <syscall>
  80188b:	83 c4 18             	add    $0x18,%esp
}
  80188e:	c9                   	leave  
  80188f:	c3                   	ret    

00801890 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801890:	55                   	push   %ebp
  801891:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 07                	push   $0x7
  80189f:	e8 ec fc ff ff       	call   801590 <syscall>
  8018a4:	83 c4 18             	add    $0x18,%esp
}
  8018a7:	c9                   	leave  
  8018a8:	c3                   	ret    

008018a9 <sys_exit_env>:


void sys_exit_env(void)
{
  8018a9:	55                   	push   %ebp
  8018aa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 00                	push   $0x0
  8018b2:	6a 00                	push   $0x0
  8018b4:	6a 00                	push   $0x0
  8018b6:	6a 1c                	push   $0x1c
  8018b8:	e8 d3 fc ff ff       	call   801590 <syscall>
  8018bd:	83 c4 18             	add    $0x18,%esp
}
  8018c0:	90                   	nop
  8018c1:	c9                   	leave  
  8018c2:	c3                   	ret    

008018c3 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018c3:	55                   	push   %ebp
  8018c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	ff 75 10             	pushl  0x10(%ebp)
  8018cd:	ff 75 0c             	pushl  0xc(%ebp)
  8018d0:	ff 75 08             	pushl  0x8(%ebp)
  8018d3:	6a 13                	push   $0x13
  8018d5:	e8 b6 fc ff ff       	call   801590 <syscall>
  8018da:	83 c4 18             	add    $0x18,%esp
	return ;
  8018dd:	90                   	nop
}
  8018de:	c9                   	leave  
  8018df:	c3                   	ret    

008018e0 <sys_rcr2>:
uint32 sys_rcr2()
{
  8018e0:	55                   	push   %ebp
  8018e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 1e                	push   $0x1e
  8018ef:	e8 9c fc ff ff       	call   801590 <syscall>
  8018f4:	83 c4 18             	add    $0x18,%esp
}
  8018f7:	c9                   	leave  
  8018f8:	c3                   	ret    

008018f9 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018f9:	55                   	push   %ebp
  8018fa:	89 e5                	mov    %esp,%ebp
  8018fc:	83 ec 04             	sub    $0x4,%esp
  8018ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801902:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801905:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	50                   	push   %eax
  801912:	6a 1f                	push   $0x1f
  801914:	e8 77 fc ff ff       	call   801590 <syscall>
  801919:	83 c4 18             	add    $0x18,%esp
	return ;
  80191c:	90                   	nop
}
  80191d:	c9                   	leave  
  80191e:	c3                   	ret    

0080191f <rsttst>:
void rsttst()
{
  80191f:	55                   	push   %ebp
  801920:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	6a 00                	push   $0x0
  80192a:	6a 00                	push   $0x0
  80192c:	6a 21                	push   $0x21
  80192e:	e8 5d fc ff ff       	call   801590 <syscall>
  801933:	83 c4 18             	add    $0x18,%esp
	return ;
  801936:	90                   	nop
}
  801937:	c9                   	leave  
  801938:	c3                   	ret    

00801939 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801939:	55                   	push   %ebp
  80193a:	89 e5                	mov    %esp,%ebp
  80193c:	83 ec 04             	sub    $0x4,%esp
  80193f:	8b 45 14             	mov    0x14(%ebp),%eax
  801942:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801945:	8b 55 18             	mov    0x18(%ebp),%edx
  801948:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80194c:	52                   	push   %edx
  80194d:	50                   	push   %eax
  80194e:	ff 75 10             	pushl  0x10(%ebp)
  801951:	ff 75 0c             	pushl  0xc(%ebp)
  801954:	ff 75 08             	pushl  0x8(%ebp)
  801957:	6a 20                	push   $0x20
  801959:	e8 32 fc ff ff       	call   801590 <syscall>
  80195e:	83 c4 18             	add    $0x18,%esp
	return ;
  801961:	90                   	nop
}
  801962:	c9                   	leave  
  801963:	c3                   	ret    

00801964 <chktst>:
void chktst(uint32 n)
{
  801964:	55                   	push   %ebp
  801965:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	ff 75 08             	pushl  0x8(%ebp)
  801972:	6a 22                	push   $0x22
  801974:	e8 17 fc ff ff       	call   801590 <syscall>
  801979:	83 c4 18             	add    $0x18,%esp
	return ;
  80197c:	90                   	nop
}
  80197d:	c9                   	leave  
  80197e:	c3                   	ret    

0080197f <inctst>:

void inctst()
{
  80197f:	55                   	push   %ebp
  801980:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	6a 00                	push   $0x0
  80198a:	6a 00                	push   $0x0
  80198c:	6a 23                	push   $0x23
  80198e:	e8 fd fb ff ff       	call   801590 <syscall>
  801993:	83 c4 18             	add    $0x18,%esp
	return ;
  801996:	90                   	nop
}
  801997:	c9                   	leave  
  801998:	c3                   	ret    

00801999 <gettst>:
uint32 gettst()
{
  801999:	55                   	push   %ebp
  80199a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 24                	push   $0x24
  8019a8:	e8 e3 fb ff ff       	call   801590 <syscall>
  8019ad:	83 c4 18             	add    $0x18,%esp
}
  8019b0:	c9                   	leave  
  8019b1:	c3                   	ret    

008019b2 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8019b2:	55                   	push   %ebp
  8019b3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 25                	push   $0x25
  8019c1:	e8 ca fb ff ff       	call   801590 <syscall>
  8019c6:	83 c4 18             	add    $0x18,%esp
  8019c9:	a3 a4 f0 80 00       	mov    %eax,0x80f0a4
	return uheapPlaceStrategy ;
  8019ce:	a1 a4 f0 80 00       	mov    0x80f0a4,%eax
}
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	a3 a4 f0 80 00       	mov    %eax,0x80f0a4
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	6a 00                	push   $0x0
  8019e8:	ff 75 08             	pushl  0x8(%ebp)
  8019eb:	6a 26                	push   $0x26
  8019ed:	e8 9e fb ff ff       	call   801590 <syscall>
  8019f2:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f5:	90                   	nop
}
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

008019f8 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019f8:	55                   	push   %ebp
  8019f9:	89 e5                	mov    %esp,%ebp
  8019fb:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019fc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019ff:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a02:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a05:	8b 45 08             	mov    0x8(%ebp),%eax
  801a08:	6a 00                	push   $0x0
  801a0a:	53                   	push   %ebx
  801a0b:	51                   	push   %ecx
  801a0c:	52                   	push   %edx
  801a0d:	50                   	push   %eax
  801a0e:	6a 27                	push   $0x27
  801a10:	e8 7b fb ff ff       	call   801590 <syscall>
  801a15:	83 c4 18             	add    $0x18,%esp
}
  801a18:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a1b:	c9                   	leave  
  801a1c:	c3                   	ret    

00801a1d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a1d:	55                   	push   %ebp
  801a1e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a20:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a23:	8b 45 08             	mov    0x8(%ebp),%eax
  801a26:	6a 00                	push   $0x0
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	52                   	push   %edx
  801a2d:	50                   	push   %eax
  801a2e:	6a 28                	push   $0x28
  801a30:	e8 5b fb ff ff       	call   801590 <syscall>
  801a35:	83 c4 18             	add    $0x18,%esp
}
  801a38:	c9                   	leave  
  801a39:	c3                   	ret    

00801a3a <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a3a:	55                   	push   %ebp
  801a3b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a3d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a40:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a43:	8b 45 08             	mov    0x8(%ebp),%eax
  801a46:	6a 00                	push   $0x0
  801a48:	51                   	push   %ecx
  801a49:	ff 75 10             	pushl  0x10(%ebp)
  801a4c:	52                   	push   %edx
  801a4d:	50                   	push   %eax
  801a4e:	6a 29                	push   $0x29
  801a50:	e8 3b fb ff ff       	call   801590 <syscall>
  801a55:	83 c4 18             	add    $0x18,%esp
}
  801a58:	c9                   	leave  
  801a59:	c3                   	ret    

00801a5a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a5a:	55                   	push   %ebp
  801a5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 00                	push   $0x0
  801a61:	ff 75 10             	pushl  0x10(%ebp)
  801a64:	ff 75 0c             	pushl  0xc(%ebp)
  801a67:	ff 75 08             	pushl  0x8(%ebp)
  801a6a:	6a 12                	push   $0x12
  801a6c:	e8 1f fb ff ff       	call   801590 <syscall>
  801a71:	83 c4 18             	add    $0x18,%esp
	return ;
  801a74:	90                   	nop
}
  801a75:	c9                   	leave  
  801a76:	c3                   	ret    

00801a77 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a77:	55                   	push   %ebp
  801a78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a80:	6a 00                	push   $0x0
  801a82:	6a 00                	push   $0x0
  801a84:	6a 00                	push   $0x0
  801a86:	52                   	push   %edx
  801a87:	50                   	push   %eax
  801a88:	6a 2a                	push   $0x2a
  801a8a:	e8 01 fb ff ff       	call   801590 <syscall>
  801a8f:	83 c4 18             	add    $0x18,%esp
	return;
  801a92:	90                   	nop
}
  801a93:	c9                   	leave  
  801a94:	c3                   	ret    

00801a95 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a95:	55                   	push   %ebp
  801a96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	6a 00                	push   $0x0
  801aa2:	6a 2b                	push   $0x2b
  801aa4:	e8 e7 fa ff ff       	call   801590 <syscall>
  801aa9:	83 c4 18             	add    $0x18,%esp
}
  801aac:	c9                   	leave  
  801aad:	c3                   	ret    

00801aae <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801aae:	55                   	push   %ebp
  801aaf:	89 e5                	mov    %esp,%ebp
  801ab1:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801ab4:	83 ec 04             	sub    $0x4,%esp
  801ab7:	68 88 26 80 00       	push   $0x802688
  801abc:	68 0a 01 00 00       	push   $0x10a
  801ac1:	68 98 26 80 00       	push   $0x802698
  801ac6:	e8 12 e9 ff ff       	call   8003dd <_panic>

00801acb <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801acb:	55                   	push   %ebp
  801acc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 00                	push   $0x0
  801ad4:	ff 75 0c             	pushl  0xc(%ebp)
  801ad7:	ff 75 08             	pushl  0x8(%ebp)
  801ada:	6a 33                	push   $0x33
  801adc:	e8 af fa ff ff       	call   801590 <syscall>
  801ae1:	83 c4 18             	add    $0x18,%esp
	return;
  801ae4:	90                   	nop
}
  801ae5:	c9                   	leave  
  801ae6:	c3                   	ret    

00801ae7 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	ff 75 0c             	pushl  0xc(%ebp)
  801af3:	ff 75 08             	pushl  0x8(%ebp)
  801af6:	6a 34                	push   $0x34
  801af8:	e8 93 fa ff ff       	call   801590 <syscall>
  801afd:	83 c4 18             	add    $0x18,%esp
	return ;
  801b00:	90                   	nop
}
  801b01:	c9                   	leave  
  801b02:	c3                   	ret    
  801b03:	90                   	nop

00801b04 <__udivdi3>:
  801b04:	55                   	push   %ebp
  801b05:	57                   	push   %edi
  801b06:	56                   	push   %esi
  801b07:	53                   	push   %ebx
  801b08:	83 ec 1c             	sub    $0x1c,%esp
  801b0b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801b0f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801b13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b17:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801b1b:	89 ca                	mov    %ecx,%edx
  801b1d:	89 f8                	mov    %edi,%eax
  801b1f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801b23:	85 f6                	test   %esi,%esi
  801b25:	75 2d                	jne    801b54 <__udivdi3+0x50>
  801b27:	39 cf                	cmp    %ecx,%edi
  801b29:	77 65                	ja     801b90 <__udivdi3+0x8c>
  801b2b:	89 fd                	mov    %edi,%ebp
  801b2d:	85 ff                	test   %edi,%edi
  801b2f:	75 0b                	jne    801b3c <__udivdi3+0x38>
  801b31:	b8 01 00 00 00       	mov    $0x1,%eax
  801b36:	31 d2                	xor    %edx,%edx
  801b38:	f7 f7                	div    %edi
  801b3a:	89 c5                	mov    %eax,%ebp
  801b3c:	31 d2                	xor    %edx,%edx
  801b3e:	89 c8                	mov    %ecx,%eax
  801b40:	f7 f5                	div    %ebp
  801b42:	89 c1                	mov    %eax,%ecx
  801b44:	89 d8                	mov    %ebx,%eax
  801b46:	f7 f5                	div    %ebp
  801b48:	89 cf                	mov    %ecx,%edi
  801b4a:	89 fa                	mov    %edi,%edx
  801b4c:	83 c4 1c             	add    $0x1c,%esp
  801b4f:	5b                   	pop    %ebx
  801b50:	5e                   	pop    %esi
  801b51:	5f                   	pop    %edi
  801b52:	5d                   	pop    %ebp
  801b53:	c3                   	ret    
  801b54:	39 ce                	cmp    %ecx,%esi
  801b56:	77 28                	ja     801b80 <__udivdi3+0x7c>
  801b58:	0f bd fe             	bsr    %esi,%edi
  801b5b:	83 f7 1f             	xor    $0x1f,%edi
  801b5e:	75 40                	jne    801ba0 <__udivdi3+0x9c>
  801b60:	39 ce                	cmp    %ecx,%esi
  801b62:	72 0a                	jb     801b6e <__udivdi3+0x6a>
  801b64:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b68:	0f 87 9e 00 00 00    	ja     801c0c <__udivdi3+0x108>
  801b6e:	b8 01 00 00 00       	mov    $0x1,%eax
  801b73:	89 fa                	mov    %edi,%edx
  801b75:	83 c4 1c             	add    $0x1c,%esp
  801b78:	5b                   	pop    %ebx
  801b79:	5e                   	pop    %esi
  801b7a:	5f                   	pop    %edi
  801b7b:	5d                   	pop    %ebp
  801b7c:	c3                   	ret    
  801b7d:	8d 76 00             	lea    0x0(%esi),%esi
  801b80:	31 ff                	xor    %edi,%edi
  801b82:	31 c0                	xor    %eax,%eax
  801b84:	89 fa                	mov    %edi,%edx
  801b86:	83 c4 1c             	add    $0x1c,%esp
  801b89:	5b                   	pop    %ebx
  801b8a:	5e                   	pop    %esi
  801b8b:	5f                   	pop    %edi
  801b8c:	5d                   	pop    %ebp
  801b8d:	c3                   	ret    
  801b8e:	66 90                	xchg   %ax,%ax
  801b90:	89 d8                	mov    %ebx,%eax
  801b92:	f7 f7                	div    %edi
  801b94:	31 ff                	xor    %edi,%edi
  801b96:	89 fa                	mov    %edi,%edx
  801b98:	83 c4 1c             	add    $0x1c,%esp
  801b9b:	5b                   	pop    %ebx
  801b9c:	5e                   	pop    %esi
  801b9d:	5f                   	pop    %edi
  801b9e:	5d                   	pop    %ebp
  801b9f:	c3                   	ret    
  801ba0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ba5:	89 eb                	mov    %ebp,%ebx
  801ba7:	29 fb                	sub    %edi,%ebx
  801ba9:	89 f9                	mov    %edi,%ecx
  801bab:	d3 e6                	shl    %cl,%esi
  801bad:	89 c5                	mov    %eax,%ebp
  801baf:	88 d9                	mov    %bl,%cl
  801bb1:	d3 ed                	shr    %cl,%ebp
  801bb3:	89 e9                	mov    %ebp,%ecx
  801bb5:	09 f1                	or     %esi,%ecx
  801bb7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801bbb:	89 f9                	mov    %edi,%ecx
  801bbd:	d3 e0                	shl    %cl,%eax
  801bbf:	89 c5                	mov    %eax,%ebp
  801bc1:	89 d6                	mov    %edx,%esi
  801bc3:	88 d9                	mov    %bl,%cl
  801bc5:	d3 ee                	shr    %cl,%esi
  801bc7:	89 f9                	mov    %edi,%ecx
  801bc9:	d3 e2                	shl    %cl,%edx
  801bcb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bcf:	88 d9                	mov    %bl,%cl
  801bd1:	d3 e8                	shr    %cl,%eax
  801bd3:	09 c2                	or     %eax,%edx
  801bd5:	89 d0                	mov    %edx,%eax
  801bd7:	89 f2                	mov    %esi,%edx
  801bd9:	f7 74 24 0c          	divl   0xc(%esp)
  801bdd:	89 d6                	mov    %edx,%esi
  801bdf:	89 c3                	mov    %eax,%ebx
  801be1:	f7 e5                	mul    %ebp
  801be3:	39 d6                	cmp    %edx,%esi
  801be5:	72 19                	jb     801c00 <__udivdi3+0xfc>
  801be7:	74 0b                	je     801bf4 <__udivdi3+0xf0>
  801be9:	89 d8                	mov    %ebx,%eax
  801beb:	31 ff                	xor    %edi,%edi
  801bed:	e9 58 ff ff ff       	jmp    801b4a <__udivdi3+0x46>
  801bf2:	66 90                	xchg   %ax,%ax
  801bf4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bf8:	89 f9                	mov    %edi,%ecx
  801bfa:	d3 e2                	shl    %cl,%edx
  801bfc:	39 c2                	cmp    %eax,%edx
  801bfe:	73 e9                	jae    801be9 <__udivdi3+0xe5>
  801c00:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801c03:	31 ff                	xor    %edi,%edi
  801c05:	e9 40 ff ff ff       	jmp    801b4a <__udivdi3+0x46>
  801c0a:	66 90                	xchg   %ax,%ax
  801c0c:	31 c0                	xor    %eax,%eax
  801c0e:	e9 37 ff ff ff       	jmp    801b4a <__udivdi3+0x46>
  801c13:	90                   	nop

00801c14 <__umoddi3>:
  801c14:	55                   	push   %ebp
  801c15:	57                   	push   %edi
  801c16:	56                   	push   %esi
  801c17:	53                   	push   %ebx
  801c18:	83 ec 1c             	sub    $0x1c,%esp
  801c1b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801c1f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801c23:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c27:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801c2b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c2f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c33:	89 f3                	mov    %esi,%ebx
  801c35:	89 fa                	mov    %edi,%edx
  801c37:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c3b:	89 34 24             	mov    %esi,(%esp)
  801c3e:	85 c0                	test   %eax,%eax
  801c40:	75 1a                	jne    801c5c <__umoddi3+0x48>
  801c42:	39 f7                	cmp    %esi,%edi
  801c44:	0f 86 a2 00 00 00    	jbe    801cec <__umoddi3+0xd8>
  801c4a:	89 c8                	mov    %ecx,%eax
  801c4c:	89 f2                	mov    %esi,%edx
  801c4e:	f7 f7                	div    %edi
  801c50:	89 d0                	mov    %edx,%eax
  801c52:	31 d2                	xor    %edx,%edx
  801c54:	83 c4 1c             	add    $0x1c,%esp
  801c57:	5b                   	pop    %ebx
  801c58:	5e                   	pop    %esi
  801c59:	5f                   	pop    %edi
  801c5a:	5d                   	pop    %ebp
  801c5b:	c3                   	ret    
  801c5c:	39 f0                	cmp    %esi,%eax
  801c5e:	0f 87 ac 00 00 00    	ja     801d10 <__umoddi3+0xfc>
  801c64:	0f bd e8             	bsr    %eax,%ebp
  801c67:	83 f5 1f             	xor    $0x1f,%ebp
  801c6a:	0f 84 ac 00 00 00    	je     801d1c <__umoddi3+0x108>
  801c70:	bf 20 00 00 00       	mov    $0x20,%edi
  801c75:	29 ef                	sub    %ebp,%edi
  801c77:	89 fe                	mov    %edi,%esi
  801c79:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c7d:	89 e9                	mov    %ebp,%ecx
  801c7f:	d3 e0                	shl    %cl,%eax
  801c81:	89 d7                	mov    %edx,%edi
  801c83:	89 f1                	mov    %esi,%ecx
  801c85:	d3 ef                	shr    %cl,%edi
  801c87:	09 c7                	or     %eax,%edi
  801c89:	89 e9                	mov    %ebp,%ecx
  801c8b:	d3 e2                	shl    %cl,%edx
  801c8d:	89 14 24             	mov    %edx,(%esp)
  801c90:	89 d8                	mov    %ebx,%eax
  801c92:	d3 e0                	shl    %cl,%eax
  801c94:	89 c2                	mov    %eax,%edx
  801c96:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c9a:	d3 e0                	shl    %cl,%eax
  801c9c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ca0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ca4:	89 f1                	mov    %esi,%ecx
  801ca6:	d3 e8                	shr    %cl,%eax
  801ca8:	09 d0                	or     %edx,%eax
  801caa:	d3 eb                	shr    %cl,%ebx
  801cac:	89 da                	mov    %ebx,%edx
  801cae:	f7 f7                	div    %edi
  801cb0:	89 d3                	mov    %edx,%ebx
  801cb2:	f7 24 24             	mull   (%esp)
  801cb5:	89 c6                	mov    %eax,%esi
  801cb7:	89 d1                	mov    %edx,%ecx
  801cb9:	39 d3                	cmp    %edx,%ebx
  801cbb:	0f 82 87 00 00 00    	jb     801d48 <__umoddi3+0x134>
  801cc1:	0f 84 91 00 00 00    	je     801d58 <__umoddi3+0x144>
  801cc7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ccb:	29 f2                	sub    %esi,%edx
  801ccd:	19 cb                	sbb    %ecx,%ebx
  801ccf:	89 d8                	mov    %ebx,%eax
  801cd1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801cd5:	d3 e0                	shl    %cl,%eax
  801cd7:	89 e9                	mov    %ebp,%ecx
  801cd9:	d3 ea                	shr    %cl,%edx
  801cdb:	09 d0                	or     %edx,%eax
  801cdd:	89 e9                	mov    %ebp,%ecx
  801cdf:	d3 eb                	shr    %cl,%ebx
  801ce1:	89 da                	mov    %ebx,%edx
  801ce3:	83 c4 1c             	add    $0x1c,%esp
  801ce6:	5b                   	pop    %ebx
  801ce7:	5e                   	pop    %esi
  801ce8:	5f                   	pop    %edi
  801ce9:	5d                   	pop    %ebp
  801cea:	c3                   	ret    
  801ceb:	90                   	nop
  801cec:	89 fd                	mov    %edi,%ebp
  801cee:	85 ff                	test   %edi,%edi
  801cf0:	75 0b                	jne    801cfd <__umoddi3+0xe9>
  801cf2:	b8 01 00 00 00       	mov    $0x1,%eax
  801cf7:	31 d2                	xor    %edx,%edx
  801cf9:	f7 f7                	div    %edi
  801cfb:	89 c5                	mov    %eax,%ebp
  801cfd:	89 f0                	mov    %esi,%eax
  801cff:	31 d2                	xor    %edx,%edx
  801d01:	f7 f5                	div    %ebp
  801d03:	89 c8                	mov    %ecx,%eax
  801d05:	f7 f5                	div    %ebp
  801d07:	89 d0                	mov    %edx,%eax
  801d09:	e9 44 ff ff ff       	jmp    801c52 <__umoddi3+0x3e>
  801d0e:	66 90                	xchg   %ax,%ax
  801d10:	89 c8                	mov    %ecx,%eax
  801d12:	89 f2                	mov    %esi,%edx
  801d14:	83 c4 1c             	add    $0x1c,%esp
  801d17:	5b                   	pop    %ebx
  801d18:	5e                   	pop    %esi
  801d19:	5f                   	pop    %edi
  801d1a:	5d                   	pop    %ebp
  801d1b:	c3                   	ret    
  801d1c:	3b 04 24             	cmp    (%esp),%eax
  801d1f:	72 06                	jb     801d27 <__umoddi3+0x113>
  801d21:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801d25:	77 0f                	ja     801d36 <__umoddi3+0x122>
  801d27:	89 f2                	mov    %esi,%edx
  801d29:	29 f9                	sub    %edi,%ecx
  801d2b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d2f:	89 14 24             	mov    %edx,(%esp)
  801d32:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d36:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d3a:	8b 14 24             	mov    (%esp),%edx
  801d3d:	83 c4 1c             	add    $0x1c,%esp
  801d40:	5b                   	pop    %ebx
  801d41:	5e                   	pop    %esi
  801d42:	5f                   	pop    %edi
  801d43:	5d                   	pop    %ebp
  801d44:	c3                   	ret    
  801d45:	8d 76 00             	lea    0x0(%esi),%esi
  801d48:	2b 04 24             	sub    (%esp),%eax
  801d4b:	19 fa                	sbb    %edi,%edx
  801d4d:	89 d1                	mov    %edx,%ecx
  801d4f:	89 c6                	mov    %eax,%esi
  801d51:	e9 71 ff ff ff       	jmp    801cc7 <__umoddi3+0xb3>
  801d56:	66 90                	xchg   %ax,%ax
  801d58:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d5c:	72 ea                	jb     801d48 <__umoddi3+0x134>
  801d5e:	89 d9                	mov    %ebx,%ecx
  801d60:	e9 62 ff ff ff       	jmp    801cc7 <__umoddi3+0xb3>
