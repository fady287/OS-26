
obj/user/tst_page_replacement_FIFO_1:     file format elf32-i386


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
  800031:	e8 25 01 00 00       	call   80015b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
} ;

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 28             	sub    $0x28,%esp
	printStats = 0;
  80003e:	c7 05 8c 30 80 00 00 	movl   $0x0,0x80308c
  800045:	00 00 00 
	//("STEP 0: checking Initial WS entries ...\n");
	bool found ;

#if USE_KHEAP
	{
		found = sys_check_WS_list(expectedInitialVAs, 11, 0x800000, 1);
  800048:	6a 01                	push   $0x1
  80004a:	68 00 00 80 00       	push   $0x800000
  80004f:	6a 0b                	push   $0xb
  800051:	68 20 30 80 00       	push   $0x803020
  800056:	e8 da 19 00 00       	call   801a35 <sys_check_WS_list>
  80005b:	83 c4 10             	add    $0x10,%esp
  80005e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("INITIAL PAGE WS entry checking failed! Review size of the WS!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800061:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  800065:	74 14                	je     80007b <_main+0x43>
  800067:	83 ec 04             	sub    $0x4,%esp
  80006a:	68 80 1d 80 00       	push   $0x801d80
  80006f:	6a 22                	push   $0x22
  800071:	68 f4 1d 80 00       	push   $0x801df4
  800076:	e8 5d 03 00 00       	call   8003d8 <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	int freePages = sys_calculate_free_frames();
  80007b:	e8 2a 16 00 00       	call   8016aa <sys_calculate_free_frames>
  800080:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800083:	e8 6d 16 00 00       	call   8016f5 <sys_pf_calculate_allocated_pages>
  800088:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1];
  80008b:	a0 df e0 80 00       	mov    0x80e0df,%al
  800090:	88 45 e3             	mov    %al,-0x1d(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1];
  800093:	a0 df f0 80 00       	mov    0x80f0df,%al
  800098:	88 45 e2             	mov    %al,-0x1e(%ebp)
	char garbage4,garbage5;
	//Writing (Modified)
	int i;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  80009b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000a2:	eb 26                	jmp    8000ca <_main+0x92>
	{
		__arr__[i] = 'A' ;
  8000a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000a7:	05 e0 30 80 00       	add    $0x8030e0,%eax
  8000ac:	c6 00 41             	movb   $0x41,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr__2 ;
		//__ptr__++ ; __ptr__2++ ;
		/*==========================================================================*/
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ ;
  8000af:	a1 00 30 80 00       	mov    0x803000,%eax
  8000b4:	8a 00                	mov    (%eax),%al
  8000b6:	88 45 f7             	mov    %al,-0x9(%ebp)
		garbage5 = *__ptr__2 ;
  8000b9:	a1 04 30 80 00       	mov    0x803004,%eax
  8000be:	8a 00                	mov    (%eax),%al
  8000c0:	88 45 f6             	mov    %al,-0xa(%ebp)
	char garbage1 = __arr__[PAGE_SIZE*11-1];
	char garbage2 = __arr__[PAGE_SIZE*12-1];
	char garbage4,garbage5;
	//Writing (Modified)
	int i;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000c3:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8000ca:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  8000d1:	7e d1                	jle    8000a4 <_main+0x6c>
	}

	//===================
	//cprintf("Checking PAGE FIFO algorithm... \n");
	{
		found = sys_check_WS_list(expectedFinalVAs, 11, 0x807000, 1);
  8000d3:	6a 01                	push   $0x1
  8000d5:	68 00 70 80 00       	push   $0x807000
  8000da:	6a 0b                	push   $0xb
  8000dc:	68 60 30 80 00       	push   $0x803060
  8000e1:	e8 4f 19 00 00       	call   801a35 <sys_check_WS_list>
  8000e6:	83 c4 10             	add    $0x10,%esp
  8000e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("Page FIFO algo failed.. trace it by printing WS before and after page fault");
  8000ec:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  8000f0:	74 14                	je     800106 <_main+0xce>
  8000f2:	83 ec 04             	sub    $0x4,%esp
  8000f5:	68 18 1e 80 00       	push   $0x801e18
  8000fa:	6a 41                	push   $0x41
  8000fc:	68 f4 1d 80 00       	push   $0x801df4
  800101:	e8 d2 02 00 00       	call   8003d8 <_panic>
	}
	{
		if (garbage4 != *__ptr__) panic("test failed!");
  800106:	a1 00 30 80 00       	mov    0x803000,%eax
  80010b:	8a 00                	mov    (%eax),%al
  80010d:	3a 45 f7             	cmp    -0x9(%ebp),%al
  800110:	74 14                	je     800126 <_main+0xee>
  800112:	83 ec 04             	sub    $0x4,%esp
  800115:	68 64 1e 80 00       	push   $0x801e64
  80011a:	6a 44                	push   $0x44
  80011c:	68 f4 1d 80 00       	push   $0x801df4
  800121:	e8 b2 02 00 00       	call   8003d8 <_panic>
		if (garbage5 != *__ptr__2) panic("test failed!");
  800126:	a1 04 30 80 00       	mov    0x803004,%eax
  80012b:	8a 00                	mov    (%eax),%al
  80012d:	3a 45 f6             	cmp    -0xa(%ebp),%al
  800130:	74 14                	je     800146 <_main+0x10e>
  800132:	83 ec 04             	sub    $0x4,%esp
  800135:	68 64 1e 80 00       	push   $0x801e64
  80013a:	6a 45                	push   $0x45
  80013c:	68 f4 1d 80 00       	push   $0x801df4
  800141:	e8 92 02 00 00       	call   8003d8 <_panic>
	}
	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [FIFO 1] is completed successfully\n");
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	68 74 1e 80 00       	push   $0x801e74
  80014e:	6a 0a                	push   $0xa
  800150:	e8 7e 05 00 00       	call   8006d3 <cprintf_colored>
  800155:	83 c4 10             	add    $0x10,%esp

	return;
  800158:	90                   	nop
}
  800159:	c9                   	leave  
  80015a:	c3                   	ret    

0080015b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80015b:	55                   	push   %ebp
  80015c:	89 e5                	mov    %esp,%ebp
  80015e:	57                   	push   %edi
  80015f:	56                   	push   %esi
  800160:	53                   	push   %ebx
  800161:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800167:	e8 06 17 00 00       	call   801872 <sys_getenvindex>
  80016c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80016f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800172:	89 d0                	mov    %edx,%eax
  800174:	c1 e0 03             	shl    $0x3,%eax
  800177:	01 d0                	add    %edx,%eax
  800179:	c1 e0 05             	shl    $0x5,%eax
  80017c:	01 d0                	add    %edx,%eax
  80017e:	c1 e0 04             	shl    $0x4,%eax
  800181:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800186:	a3 a0 30 80 00       	mov    %eax,0x8030a0

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80018b:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800190:	8a 40 18             	mov    0x18(%eax),%al
  800193:	84 c0                	test   %al,%al
  800195:	74 0d                	je     8001a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800197:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80019c:	83 c0 18             	add    $0x18,%eax
  80019f:	a3 90 30 80 00       	mov    %eax,0x803090

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001a8:	7e 0a                	jle    8001b4 <libmain+0x59>
		binaryname = argv[0];
  8001aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001ad:	8b 00                	mov    (%eax),%eax
  8001af:	a3 90 30 80 00       	mov    %eax,0x803090

	// call user main routine
	_main(argc, argv);
  8001b4:	83 ec 08             	sub    $0x8,%esp
  8001b7:	ff 75 0c             	pushl  0xc(%ebp)
  8001ba:	ff 75 08             	pushl  0x8(%ebp)
  8001bd:	e8 76 fe ff ff       	call   800038 <_main>
  8001c2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001c5:	a1 8c 30 80 00       	mov    0x80308c,%eax
  8001ca:	85 c0                	test   %eax,%eax
  8001cc:	0f 84 d4 01 00 00    	je     8003a6 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001d8:	bb 3f 20 80 00       	mov    $0x80203f,%ebx
  8001dd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001e2:	89 c7                	mov    %eax,%edi
  8001e4:	89 de                	mov    %ebx,%esi
  8001e6:	89 d1                	mov    %edx,%ecx
  8001e8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ea:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001f0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001f5:	b0 00                	mov    $0x0,%al
  8001f7:	89 d7                	mov    %edx,%edi
  8001f9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001fb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800202:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	50                   	push   %eax
  800209:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80020f:	50                   	push   %eax
  800210:	e8 5d 18 00 00       	call   801a72 <sys_utilities>
  800215:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800218:	e8 dd 13 00 00       	call   8015fa <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80021d:	83 ec 0c             	sub    $0xc,%esp
  800220:	68 dc 1e 80 00       	push   $0x801edc
  800225:	e8 7c 04 00 00       	call   8006a6 <cprintf>
  80022a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80022d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800230:	85 c0                	test   %eax,%eax
  800232:	74 58                	je     80028c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800234:	e8 57 18 00 00       	call   801a90 <sys_get_optimal_num_faults>
  800239:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80023c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800242:	bb a3 20 80 00       	mov    $0x8020a3,%ebx
  800247:	ba 11 00 00 00       	mov    $0x11,%edx
  80024c:	89 c7                	mov    %eax,%edi
  80024e:	89 de                	mov    %ebx,%esi
  800250:	89 d1                	mov    %edx,%ecx
  800252:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800254:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800257:	b9 53 00 00 00       	mov    $0x53,%ecx
  80025c:	b0 00                	mov    $0x0,%al
  80025e:	89 d7                	mov    %edx,%edi
  800260:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	ff 75 dc             	pushl  -0x24(%ebp)
  800268:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80026e:	50                   	push   %eax
  80026f:	e8 fe 17 00 00       	call   801a72 <sys_utilities>
  800274:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	ff 75 dc             	pushl  -0x24(%ebp)
  80027d:	68 04 1f 80 00       	push   $0x801f04
  800282:	e8 1f 04 00 00       	call   8006a6 <cprintf>
  800287:	83 c4 10             	add    $0x10,%esp
  80028a:	eb 59                	jmp    8002e5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80028c:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800291:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800297:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80029c:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  8002a2:	83 ec 04             	sub    $0x4,%esp
  8002a5:	52                   	push   %edx
  8002a6:	50                   	push   %eax
  8002a7:	68 28 1f 80 00       	push   $0x801f28
  8002ac:	e8 f5 03 00 00       	call   8006a6 <cprintf>
  8002b1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002b4:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002b9:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  8002bf:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002c4:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8002ca:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002cf:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  8002d5:	51                   	push   %ecx
  8002d6:	52                   	push   %edx
  8002d7:	50                   	push   %eax
  8002d8:	68 54 1f 80 00       	push   $0x801f54
  8002dd:	e8 c4 03 00 00       	call   8006a6 <cprintf>
  8002e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002e5:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002ea:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002f0:	83 ec 08             	sub    $0x8,%esp
  8002f3:	50                   	push   %eax
  8002f4:	68 b1 1f 80 00       	push   $0x801fb1
  8002f9:	e8 a8 03 00 00       	call   8006a6 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800301:	83 ec 0c             	sub    $0xc,%esp
  800304:	68 ca 1f 80 00       	push   $0x801fca
  800309:	e8 98 03 00 00       	call   8006a6 <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800311:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800318:	eb 29                	jmp    800343 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80031a:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80031f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800322:	81 c2 74 04 00 00    	add    $0x474,%edx
  800328:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80032c:	83 ec 04             	sub    $0x4,%esp
  80032f:	50                   	push   %eax
  800330:	ff 75 e4             	pushl  -0x1c(%ebp)
  800333:	68 e6 1f 80 00       	push   $0x801fe6
  800338:	e8 69 03 00 00       	call   8006a6 <cprintf>
  80033d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800340:	ff 45 e4             	incl   -0x1c(%ebp)
  800343:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800347:	7e d1                	jle    80031a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800349:	83 ec 0c             	sub    $0xc,%esp
  80034c:	68 f5 1f 80 00       	push   $0x801ff5
  800351:	e8 50 03 00 00       	call   8006a6 <cprintf>
  800356:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800359:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80035e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800364:	83 ec 08             	sub    $0x8,%esp
  800367:	50                   	push   %eax
  800368:	68 fc 1f 80 00       	push   $0x801ffc
  80036d:	e8 34 03 00 00       	call   8006a6 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800375:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80037a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800380:	83 ec 08             	sub    $0x8,%esp
  800383:	50                   	push   %eax
  800384:	68 1c 20 80 00       	push   $0x80201c
  800389:	e8 18 03 00 00       	call   8006a6 <cprintf>
  80038e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800391:	83 ec 0c             	sub    $0xc,%esp
  800394:	68 dc 1e 80 00       	push   $0x801edc
  800399:	e8 08 03 00 00       	call   8006a6 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003a1:	e8 6e 12 00 00       	call   801614 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003a6:	e8 1f 00 00 00       	call   8003ca <exit>
}
  8003ab:	90                   	nop
  8003ac:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003af:	5b                   	pop    %ebx
  8003b0:	5e                   	pop    %esi
  8003b1:	5f                   	pop    %edi
  8003b2:	5d                   	pop    %ebp
  8003b3:	c3                   	ret    

008003b4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003b4:	55                   	push   %ebp
  8003b5:	89 e5                	mov    %esp,%ebp
  8003b7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003ba:	83 ec 0c             	sub    $0xc,%esp
  8003bd:	6a 00                	push   $0x0
  8003bf:	e8 7a 14 00 00       	call   80183e <sys_destroy_env>
  8003c4:	83 c4 10             	add    $0x10,%esp
}
  8003c7:	90                   	nop
  8003c8:	c9                   	leave  
  8003c9:	c3                   	ret    

008003ca <exit>:

void
exit(void)
{
  8003ca:	55                   	push   %ebp
  8003cb:	89 e5                	mov    %esp,%ebp
  8003cd:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003d0:	e8 cf 14 00 00       	call   8018a4 <sys_exit_env>
}
  8003d5:	90                   	nop
  8003d6:	c9                   	leave  
  8003d7:	c3                   	ret    

008003d8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003d8:	55                   	push   %ebp
  8003d9:	89 e5                	mov    %esp,%ebp
  8003db:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003de:	8d 45 10             	lea    0x10(%ebp),%eax
  8003e1:	83 c0 04             	add    $0x4,%eax
  8003e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003e7:	a1 c8 f1 80 00       	mov    0x80f1c8,%eax
  8003ec:	85 c0                	test   %eax,%eax
  8003ee:	74 16                	je     800406 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003f0:	a1 c8 f1 80 00       	mov    0x80f1c8,%eax
  8003f5:	83 ec 08             	sub    $0x8,%esp
  8003f8:	50                   	push   %eax
  8003f9:	68 08 21 80 00       	push   $0x802108
  8003fe:	e8 a3 02 00 00       	call   8006a6 <cprintf>
  800403:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800406:	a1 90 30 80 00       	mov    0x803090,%eax
  80040b:	83 ec 0c             	sub    $0xc,%esp
  80040e:	ff 75 0c             	pushl  0xc(%ebp)
  800411:	ff 75 08             	pushl  0x8(%ebp)
  800414:	50                   	push   %eax
  800415:	68 10 21 80 00       	push   $0x802110
  80041a:	6a 74                	push   $0x74
  80041c:	e8 b2 02 00 00       	call   8006d3 <cprintf_colored>
  800421:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800424:	8b 45 10             	mov    0x10(%ebp),%eax
  800427:	83 ec 08             	sub    $0x8,%esp
  80042a:	ff 75 f4             	pushl  -0xc(%ebp)
  80042d:	50                   	push   %eax
  80042e:	e8 04 02 00 00       	call   800637 <vcprintf>
  800433:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800436:	83 ec 08             	sub    $0x8,%esp
  800439:	6a 00                	push   $0x0
  80043b:	68 38 21 80 00       	push   $0x802138
  800440:	e8 f2 01 00 00       	call   800637 <vcprintf>
  800445:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800448:	e8 7d ff ff ff       	call   8003ca <exit>

	// should not return here
	while (1) ;
  80044d:	eb fe                	jmp    80044d <_panic+0x75>

0080044f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80044f:	55                   	push   %ebp
  800450:	89 e5                	mov    %esp,%ebp
  800452:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800455:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80045a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800460:	8b 45 0c             	mov    0xc(%ebp),%eax
  800463:	39 c2                	cmp    %eax,%edx
  800465:	74 14                	je     80047b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800467:	83 ec 04             	sub    $0x4,%esp
  80046a:	68 3c 21 80 00       	push   $0x80213c
  80046f:	6a 26                	push   $0x26
  800471:	68 88 21 80 00       	push   $0x802188
  800476:	e8 5d ff ff ff       	call   8003d8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80047b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800482:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800489:	e9 c5 00 00 00       	jmp    800553 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80048e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800491:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800498:	8b 45 08             	mov    0x8(%ebp),%eax
  80049b:	01 d0                	add    %edx,%eax
  80049d:	8b 00                	mov    (%eax),%eax
  80049f:	85 c0                	test   %eax,%eax
  8004a1:	75 08                	jne    8004ab <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004a3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004a6:	e9 a5 00 00 00       	jmp    800550 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004ab:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004b2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004b9:	eb 69                	jmp    800524 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004bb:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004c0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004c6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004c9:	89 d0                	mov    %edx,%eax
  8004cb:	01 c0                	add    %eax,%eax
  8004cd:	01 d0                	add    %edx,%eax
  8004cf:	c1 e0 03             	shl    $0x3,%eax
  8004d2:	01 c8                	add    %ecx,%eax
  8004d4:	8a 40 04             	mov    0x4(%eax),%al
  8004d7:	84 c0                	test   %al,%al
  8004d9:	75 46                	jne    800521 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004db:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004e0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004e6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004e9:	89 d0                	mov    %edx,%eax
  8004eb:	01 c0                	add    %eax,%eax
  8004ed:	01 d0                	add    %edx,%eax
  8004ef:	c1 e0 03             	shl    $0x3,%eax
  8004f2:	01 c8                	add    %ecx,%eax
  8004f4:	8b 00                	mov    (%eax),%eax
  8004f6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004fc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800501:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800503:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800506:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80050d:	8b 45 08             	mov    0x8(%ebp),%eax
  800510:	01 c8                	add    %ecx,%eax
  800512:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800514:	39 c2                	cmp    %eax,%edx
  800516:	75 09                	jne    800521 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800518:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80051f:	eb 15                	jmp    800536 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800521:	ff 45 e8             	incl   -0x18(%ebp)
  800524:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800529:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80052f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800532:	39 c2                	cmp    %eax,%edx
  800534:	77 85                	ja     8004bb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800536:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80053a:	75 14                	jne    800550 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80053c:	83 ec 04             	sub    $0x4,%esp
  80053f:	68 94 21 80 00       	push   $0x802194
  800544:	6a 3a                	push   $0x3a
  800546:	68 88 21 80 00       	push   $0x802188
  80054b:	e8 88 fe ff ff       	call   8003d8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800550:	ff 45 f0             	incl   -0x10(%ebp)
  800553:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800556:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800559:	0f 8c 2f ff ff ff    	jl     80048e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80055f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800566:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80056d:	eb 26                	jmp    800595 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80056f:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800574:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80057a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80057d:	89 d0                	mov    %edx,%eax
  80057f:	01 c0                	add    %eax,%eax
  800581:	01 d0                	add    %edx,%eax
  800583:	c1 e0 03             	shl    $0x3,%eax
  800586:	01 c8                	add    %ecx,%eax
  800588:	8a 40 04             	mov    0x4(%eax),%al
  80058b:	3c 01                	cmp    $0x1,%al
  80058d:	75 03                	jne    800592 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80058f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800592:	ff 45 e0             	incl   -0x20(%ebp)
  800595:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80059a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005a3:	39 c2                	cmp    %eax,%edx
  8005a5:	77 c8                	ja     80056f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005aa:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005ad:	74 14                	je     8005c3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005af:	83 ec 04             	sub    $0x4,%esp
  8005b2:	68 e8 21 80 00       	push   $0x8021e8
  8005b7:	6a 44                	push   $0x44
  8005b9:	68 88 21 80 00       	push   $0x802188
  8005be:	e8 15 fe ff ff       	call   8003d8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005c3:	90                   	nop
  8005c4:	c9                   	leave  
  8005c5:	c3                   	ret    

008005c6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005c6:	55                   	push   %ebp
  8005c7:	89 e5                	mov    %esp,%ebp
  8005c9:	53                   	push   %ebx
  8005ca:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d0:	8b 00                	mov    (%eax),%eax
  8005d2:	8d 48 01             	lea    0x1(%eax),%ecx
  8005d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005d8:	89 0a                	mov    %ecx,(%edx)
  8005da:	8b 55 08             	mov    0x8(%ebp),%edx
  8005dd:	88 d1                	mov    %dl,%cl
  8005df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005e2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e9:	8b 00                	mov    (%eax),%eax
  8005eb:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005f0:	75 30                	jne    800622 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005f2:	8b 15 cc f1 80 00    	mov    0x80f1cc,%edx
  8005f8:	a0 c0 30 80 00       	mov    0x8030c0,%al
  8005fd:	0f b6 c0             	movzbl %al,%eax
  800600:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800603:	8b 09                	mov    (%ecx),%ecx
  800605:	89 cb                	mov    %ecx,%ebx
  800607:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80060a:	83 c1 08             	add    $0x8,%ecx
  80060d:	52                   	push   %edx
  80060e:	50                   	push   %eax
  80060f:	53                   	push   %ebx
  800610:	51                   	push   %ecx
  800611:	e8 a0 0f 00 00       	call   8015b6 <sys_cputs>
  800616:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800619:	8b 45 0c             	mov    0xc(%ebp),%eax
  80061c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800622:	8b 45 0c             	mov    0xc(%ebp),%eax
  800625:	8b 40 04             	mov    0x4(%eax),%eax
  800628:	8d 50 01             	lea    0x1(%eax),%edx
  80062b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800631:	90                   	nop
  800632:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800635:	c9                   	leave  
  800636:	c3                   	ret    

00800637 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800637:	55                   	push   %ebp
  800638:	89 e5                	mov    %esp,%ebp
  80063a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800640:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800647:	00 00 00 
	b.cnt = 0;
  80064a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800651:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800654:	ff 75 0c             	pushl  0xc(%ebp)
  800657:	ff 75 08             	pushl  0x8(%ebp)
  80065a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800660:	50                   	push   %eax
  800661:	68 c6 05 80 00       	push   $0x8005c6
  800666:	e8 5a 02 00 00       	call   8008c5 <vprintfmt>
  80066b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80066e:	8b 15 cc f1 80 00    	mov    0x80f1cc,%edx
  800674:	a0 c0 30 80 00       	mov    0x8030c0,%al
  800679:	0f b6 c0             	movzbl %al,%eax
  80067c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800682:	52                   	push   %edx
  800683:	50                   	push   %eax
  800684:	51                   	push   %ecx
  800685:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80068b:	83 c0 08             	add    $0x8,%eax
  80068e:	50                   	push   %eax
  80068f:	e8 22 0f 00 00       	call   8015b6 <sys_cputs>
  800694:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800697:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
	return b.cnt;
  80069e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006a4:	c9                   	leave  
  8006a5:	c3                   	ret    

008006a6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006a6:	55                   	push   %ebp
  8006a7:	89 e5                	mov    %esp,%ebp
  8006a9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006ac:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	va_start(ap, fmt);
  8006b3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bc:	83 ec 08             	sub    $0x8,%esp
  8006bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c2:	50                   	push   %eax
  8006c3:	e8 6f ff ff ff       	call   800637 <vcprintf>
  8006c8:	83 c4 10             	add    $0x10,%esp
  8006cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006d1:	c9                   	leave  
  8006d2:	c3                   	ret    

008006d3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006d3:	55                   	push   %ebp
  8006d4:	89 e5                	mov    %esp,%ebp
  8006d6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006d9:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e3:	c1 e0 08             	shl    $0x8,%eax
  8006e6:	a3 cc f1 80 00       	mov    %eax,0x80f1cc
	va_start(ap, fmt);
  8006eb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006ee:	83 c0 04             	add    $0x4,%eax
  8006f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f7:	83 ec 08             	sub    $0x8,%esp
  8006fa:	ff 75 f4             	pushl  -0xc(%ebp)
  8006fd:	50                   	push   %eax
  8006fe:	e8 34 ff ff ff       	call   800637 <vcprintf>
  800703:	83 c4 10             	add    $0x10,%esp
  800706:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800709:	c7 05 cc f1 80 00 00 	movl   $0x700,0x80f1cc
  800710:	07 00 00 

	return cnt;
  800713:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800716:	c9                   	leave  
  800717:	c3                   	ret    

00800718 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800718:	55                   	push   %ebp
  800719:	89 e5                	mov    %esp,%ebp
  80071b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80071e:	e8 d7 0e 00 00       	call   8015fa <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800723:	8d 45 0c             	lea    0xc(%ebp),%eax
  800726:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800729:	8b 45 08             	mov    0x8(%ebp),%eax
  80072c:	83 ec 08             	sub    $0x8,%esp
  80072f:	ff 75 f4             	pushl  -0xc(%ebp)
  800732:	50                   	push   %eax
  800733:	e8 ff fe ff ff       	call   800637 <vcprintf>
  800738:	83 c4 10             	add    $0x10,%esp
  80073b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80073e:	e8 d1 0e 00 00       	call   801614 <sys_unlock_cons>
	return cnt;
  800743:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800746:	c9                   	leave  
  800747:	c3                   	ret    

00800748 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800748:	55                   	push   %ebp
  800749:	89 e5                	mov    %esp,%ebp
  80074b:	53                   	push   %ebx
  80074c:	83 ec 14             	sub    $0x14,%esp
  80074f:	8b 45 10             	mov    0x10(%ebp),%eax
  800752:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800755:	8b 45 14             	mov    0x14(%ebp),%eax
  800758:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80075b:	8b 45 18             	mov    0x18(%ebp),%eax
  80075e:	ba 00 00 00 00       	mov    $0x0,%edx
  800763:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800766:	77 55                	ja     8007bd <printnum+0x75>
  800768:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80076b:	72 05                	jb     800772 <printnum+0x2a>
  80076d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800770:	77 4b                	ja     8007bd <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800772:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800775:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800778:	8b 45 18             	mov    0x18(%ebp),%eax
  80077b:	ba 00 00 00 00       	mov    $0x0,%edx
  800780:	52                   	push   %edx
  800781:	50                   	push   %eax
  800782:	ff 75 f4             	pushl  -0xc(%ebp)
  800785:	ff 75 f0             	pushl  -0x10(%ebp)
  800788:	e8 73 13 00 00       	call   801b00 <__udivdi3>
  80078d:	83 c4 10             	add    $0x10,%esp
  800790:	83 ec 04             	sub    $0x4,%esp
  800793:	ff 75 20             	pushl  0x20(%ebp)
  800796:	53                   	push   %ebx
  800797:	ff 75 18             	pushl  0x18(%ebp)
  80079a:	52                   	push   %edx
  80079b:	50                   	push   %eax
  80079c:	ff 75 0c             	pushl  0xc(%ebp)
  80079f:	ff 75 08             	pushl  0x8(%ebp)
  8007a2:	e8 a1 ff ff ff       	call   800748 <printnum>
  8007a7:	83 c4 20             	add    $0x20,%esp
  8007aa:	eb 1a                	jmp    8007c6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007ac:	83 ec 08             	sub    $0x8,%esp
  8007af:	ff 75 0c             	pushl  0xc(%ebp)
  8007b2:	ff 75 20             	pushl  0x20(%ebp)
  8007b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b8:	ff d0                	call   *%eax
  8007ba:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007bd:	ff 4d 1c             	decl   0x1c(%ebp)
  8007c0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007c4:	7f e6                	jg     8007ac <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007c6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007c9:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007d4:	53                   	push   %ebx
  8007d5:	51                   	push   %ecx
  8007d6:	52                   	push   %edx
  8007d7:	50                   	push   %eax
  8007d8:	e8 33 14 00 00       	call   801c10 <__umoddi3>
  8007dd:	83 c4 10             	add    $0x10,%esp
  8007e0:	05 54 24 80 00       	add    $0x802454,%eax
  8007e5:	8a 00                	mov    (%eax),%al
  8007e7:	0f be c0             	movsbl %al,%eax
  8007ea:	83 ec 08             	sub    $0x8,%esp
  8007ed:	ff 75 0c             	pushl  0xc(%ebp)
  8007f0:	50                   	push   %eax
  8007f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f4:	ff d0                	call   *%eax
  8007f6:	83 c4 10             	add    $0x10,%esp
}
  8007f9:	90                   	nop
  8007fa:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007fd:	c9                   	leave  
  8007fe:	c3                   	ret    

008007ff <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007ff:	55                   	push   %ebp
  800800:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800802:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800806:	7e 1c                	jle    800824 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800808:	8b 45 08             	mov    0x8(%ebp),%eax
  80080b:	8b 00                	mov    (%eax),%eax
  80080d:	8d 50 08             	lea    0x8(%eax),%edx
  800810:	8b 45 08             	mov    0x8(%ebp),%eax
  800813:	89 10                	mov    %edx,(%eax)
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	8b 00                	mov    (%eax),%eax
  80081a:	83 e8 08             	sub    $0x8,%eax
  80081d:	8b 50 04             	mov    0x4(%eax),%edx
  800820:	8b 00                	mov    (%eax),%eax
  800822:	eb 40                	jmp    800864 <getuint+0x65>
	else if (lflag)
  800824:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800828:	74 1e                	je     800848 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80082a:	8b 45 08             	mov    0x8(%ebp),%eax
  80082d:	8b 00                	mov    (%eax),%eax
  80082f:	8d 50 04             	lea    0x4(%eax),%edx
  800832:	8b 45 08             	mov    0x8(%ebp),%eax
  800835:	89 10                	mov    %edx,(%eax)
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	8b 00                	mov    (%eax),%eax
  80083c:	83 e8 04             	sub    $0x4,%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	ba 00 00 00 00       	mov    $0x0,%edx
  800846:	eb 1c                	jmp    800864 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800848:	8b 45 08             	mov    0x8(%ebp),%eax
  80084b:	8b 00                	mov    (%eax),%eax
  80084d:	8d 50 04             	lea    0x4(%eax),%edx
  800850:	8b 45 08             	mov    0x8(%ebp),%eax
  800853:	89 10                	mov    %edx,(%eax)
  800855:	8b 45 08             	mov    0x8(%ebp),%eax
  800858:	8b 00                	mov    (%eax),%eax
  80085a:	83 e8 04             	sub    $0x4,%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800864:	5d                   	pop    %ebp
  800865:	c3                   	ret    

00800866 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800866:	55                   	push   %ebp
  800867:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800869:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80086d:	7e 1c                	jle    80088b <getint+0x25>
		return va_arg(*ap, long long);
  80086f:	8b 45 08             	mov    0x8(%ebp),%eax
  800872:	8b 00                	mov    (%eax),%eax
  800874:	8d 50 08             	lea    0x8(%eax),%edx
  800877:	8b 45 08             	mov    0x8(%ebp),%eax
  80087a:	89 10                	mov    %edx,(%eax)
  80087c:	8b 45 08             	mov    0x8(%ebp),%eax
  80087f:	8b 00                	mov    (%eax),%eax
  800881:	83 e8 08             	sub    $0x8,%eax
  800884:	8b 50 04             	mov    0x4(%eax),%edx
  800887:	8b 00                	mov    (%eax),%eax
  800889:	eb 38                	jmp    8008c3 <getint+0x5d>
	else if (lflag)
  80088b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80088f:	74 1a                	je     8008ab <getint+0x45>
		return va_arg(*ap, long);
  800891:	8b 45 08             	mov    0x8(%ebp),%eax
  800894:	8b 00                	mov    (%eax),%eax
  800896:	8d 50 04             	lea    0x4(%eax),%edx
  800899:	8b 45 08             	mov    0x8(%ebp),%eax
  80089c:	89 10                	mov    %edx,(%eax)
  80089e:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a1:	8b 00                	mov    (%eax),%eax
  8008a3:	83 e8 04             	sub    $0x4,%eax
  8008a6:	8b 00                	mov    (%eax),%eax
  8008a8:	99                   	cltd   
  8008a9:	eb 18                	jmp    8008c3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ae:	8b 00                	mov    (%eax),%eax
  8008b0:	8d 50 04             	lea    0x4(%eax),%edx
  8008b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b6:	89 10                	mov    %edx,(%eax)
  8008b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bb:	8b 00                	mov    (%eax),%eax
  8008bd:	83 e8 04             	sub    $0x4,%eax
  8008c0:	8b 00                	mov    (%eax),%eax
  8008c2:	99                   	cltd   
}
  8008c3:	5d                   	pop    %ebp
  8008c4:	c3                   	ret    

008008c5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008c5:	55                   	push   %ebp
  8008c6:	89 e5                	mov    %esp,%ebp
  8008c8:	56                   	push   %esi
  8008c9:	53                   	push   %ebx
  8008ca:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008cd:	eb 17                	jmp    8008e6 <vprintfmt+0x21>
			if (ch == '\0')
  8008cf:	85 db                	test   %ebx,%ebx
  8008d1:	0f 84 c1 03 00 00    	je     800c98 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008d7:	83 ec 08             	sub    $0x8,%esp
  8008da:	ff 75 0c             	pushl  0xc(%ebp)
  8008dd:	53                   	push   %ebx
  8008de:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e1:	ff d0                	call   *%eax
  8008e3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e9:	8d 50 01             	lea    0x1(%eax),%edx
  8008ec:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ef:	8a 00                	mov    (%eax),%al
  8008f1:	0f b6 d8             	movzbl %al,%ebx
  8008f4:	83 fb 25             	cmp    $0x25,%ebx
  8008f7:	75 d6                	jne    8008cf <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008f9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008fd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800904:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80090b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800912:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800919:	8b 45 10             	mov    0x10(%ebp),%eax
  80091c:	8d 50 01             	lea    0x1(%eax),%edx
  80091f:	89 55 10             	mov    %edx,0x10(%ebp)
  800922:	8a 00                	mov    (%eax),%al
  800924:	0f b6 d8             	movzbl %al,%ebx
  800927:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80092a:	83 f8 5b             	cmp    $0x5b,%eax
  80092d:	0f 87 3d 03 00 00    	ja     800c70 <vprintfmt+0x3ab>
  800933:	8b 04 85 78 24 80 00 	mov    0x802478(,%eax,4),%eax
  80093a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80093c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800940:	eb d7                	jmp    800919 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800942:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800946:	eb d1                	jmp    800919 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800948:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80094f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800952:	89 d0                	mov    %edx,%eax
  800954:	c1 e0 02             	shl    $0x2,%eax
  800957:	01 d0                	add    %edx,%eax
  800959:	01 c0                	add    %eax,%eax
  80095b:	01 d8                	add    %ebx,%eax
  80095d:	83 e8 30             	sub    $0x30,%eax
  800960:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800963:	8b 45 10             	mov    0x10(%ebp),%eax
  800966:	8a 00                	mov    (%eax),%al
  800968:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80096b:	83 fb 2f             	cmp    $0x2f,%ebx
  80096e:	7e 3e                	jle    8009ae <vprintfmt+0xe9>
  800970:	83 fb 39             	cmp    $0x39,%ebx
  800973:	7f 39                	jg     8009ae <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800975:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800978:	eb d5                	jmp    80094f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80097a:	8b 45 14             	mov    0x14(%ebp),%eax
  80097d:	83 c0 04             	add    $0x4,%eax
  800980:	89 45 14             	mov    %eax,0x14(%ebp)
  800983:	8b 45 14             	mov    0x14(%ebp),%eax
  800986:	83 e8 04             	sub    $0x4,%eax
  800989:	8b 00                	mov    (%eax),%eax
  80098b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80098e:	eb 1f                	jmp    8009af <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800990:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800994:	79 83                	jns    800919 <vprintfmt+0x54>
				width = 0;
  800996:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80099d:	e9 77 ff ff ff       	jmp    800919 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009a2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009a9:	e9 6b ff ff ff       	jmp    800919 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009ae:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009af:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009b3:	0f 89 60 ff ff ff    	jns    800919 <vprintfmt+0x54>
				width = precision, precision = -1;
  8009b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009bc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009bf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009c6:	e9 4e ff ff ff       	jmp    800919 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009cb:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009ce:	e9 46 ff ff ff       	jmp    800919 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d6:	83 c0 04             	add    $0x4,%eax
  8009d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009df:	83 e8 04             	sub    $0x4,%eax
  8009e2:	8b 00                	mov    (%eax),%eax
  8009e4:	83 ec 08             	sub    $0x8,%esp
  8009e7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ea:	50                   	push   %eax
  8009eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ee:	ff d0                	call   *%eax
  8009f0:	83 c4 10             	add    $0x10,%esp
			break;
  8009f3:	e9 9b 02 00 00       	jmp    800c93 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009fb:	83 c0 04             	add    $0x4,%eax
  8009fe:	89 45 14             	mov    %eax,0x14(%ebp)
  800a01:	8b 45 14             	mov    0x14(%ebp),%eax
  800a04:	83 e8 04             	sub    $0x4,%eax
  800a07:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a09:	85 db                	test   %ebx,%ebx
  800a0b:	79 02                	jns    800a0f <vprintfmt+0x14a>
				err = -err;
  800a0d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a0f:	83 fb 64             	cmp    $0x64,%ebx
  800a12:	7f 0b                	jg     800a1f <vprintfmt+0x15a>
  800a14:	8b 34 9d c0 22 80 00 	mov    0x8022c0(,%ebx,4),%esi
  800a1b:	85 f6                	test   %esi,%esi
  800a1d:	75 19                	jne    800a38 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a1f:	53                   	push   %ebx
  800a20:	68 65 24 80 00       	push   $0x802465
  800a25:	ff 75 0c             	pushl  0xc(%ebp)
  800a28:	ff 75 08             	pushl  0x8(%ebp)
  800a2b:	e8 70 02 00 00       	call   800ca0 <printfmt>
  800a30:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a33:	e9 5b 02 00 00       	jmp    800c93 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a38:	56                   	push   %esi
  800a39:	68 6e 24 80 00       	push   $0x80246e
  800a3e:	ff 75 0c             	pushl  0xc(%ebp)
  800a41:	ff 75 08             	pushl  0x8(%ebp)
  800a44:	e8 57 02 00 00       	call   800ca0 <printfmt>
  800a49:	83 c4 10             	add    $0x10,%esp
			break;
  800a4c:	e9 42 02 00 00       	jmp    800c93 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a51:	8b 45 14             	mov    0x14(%ebp),%eax
  800a54:	83 c0 04             	add    $0x4,%eax
  800a57:	89 45 14             	mov    %eax,0x14(%ebp)
  800a5a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a5d:	83 e8 04             	sub    $0x4,%eax
  800a60:	8b 30                	mov    (%eax),%esi
  800a62:	85 f6                	test   %esi,%esi
  800a64:	75 05                	jne    800a6b <vprintfmt+0x1a6>
				p = "(null)";
  800a66:	be 71 24 80 00       	mov    $0x802471,%esi
			if (width > 0 && padc != '-')
  800a6b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6f:	7e 6d                	jle    800ade <vprintfmt+0x219>
  800a71:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a75:	74 67                	je     800ade <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a77:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a7a:	83 ec 08             	sub    $0x8,%esp
  800a7d:	50                   	push   %eax
  800a7e:	56                   	push   %esi
  800a7f:	e8 1e 03 00 00       	call   800da2 <strnlen>
  800a84:	83 c4 10             	add    $0x10,%esp
  800a87:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a8a:	eb 16                	jmp    800aa2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a8c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a90:	83 ec 08             	sub    $0x8,%esp
  800a93:	ff 75 0c             	pushl  0xc(%ebp)
  800a96:	50                   	push   %eax
  800a97:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9a:	ff d0                	call   *%eax
  800a9c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a9f:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aa6:	7f e4                	jg     800a8c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aa8:	eb 34                	jmp    800ade <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800aaa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800aae:	74 1c                	je     800acc <vprintfmt+0x207>
  800ab0:	83 fb 1f             	cmp    $0x1f,%ebx
  800ab3:	7e 05                	jle    800aba <vprintfmt+0x1f5>
  800ab5:	83 fb 7e             	cmp    $0x7e,%ebx
  800ab8:	7e 12                	jle    800acc <vprintfmt+0x207>
					putch('?', putdat);
  800aba:	83 ec 08             	sub    $0x8,%esp
  800abd:	ff 75 0c             	pushl  0xc(%ebp)
  800ac0:	6a 3f                	push   $0x3f
  800ac2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac5:	ff d0                	call   *%eax
  800ac7:	83 c4 10             	add    $0x10,%esp
  800aca:	eb 0f                	jmp    800adb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800acc:	83 ec 08             	sub    $0x8,%esp
  800acf:	ff 75 0c             	pushl  0xc(%ebp)
  800ad2:	53                   	push   %ebx
  800ad3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad6:	ff d0                	call   *%eax
  800ad8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800adb:	ff 4d e4             	decl   -0x1c(%ebp)
  800ade:	89 f0                	mov    %esi,%eax
  800ae0:	8d 70 01             	lea    0x1(%eax),%esi
  800ae3:	8a 00                	mov    (%eax),%al
  800ae5:	0f be d8             	movsbl %al,%ebx
  800ae8:	85 db                	test   %ebx,%ebx
  800aea:	74 24                	je     800b10 <vprintfmt+0x24b>
  800aec:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800af0:	78 b8                	js     800aaa <vprintfmt+0x1e5>
  800af2:	ff 4d e0             	decl   -0x20(%ebp)
  800af5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800af9:	79 af                	jns    800aaa <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800afb:	eb 13                	jmp    800b10 <vprintfmt+0x24b>
				putch(' ', putdat);
  800afd:	83 ec 08             	sub    $0x8,%esp
  800b00:	ff 75 0c             	pushl  0xc(%ebp)
  800b03:	6a 20                	push   $0x20
  800b05:	8b 45 08             	mov    0x8(%ebp),%eax
  800b08:	ff d0                	call   *%eax
  800b0a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b0d:	ff 4d e4             	decl   -0x1c(%ebp)
  800b10:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b14:	7f e7                	jg     800afd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b16:	e9 78 01 00 00       	jmp    800c93 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b1b:	83 ec 08             	sub    $0x8,%esp
  800b1e:	ff 75 e8             	pushl  -0x18(%ebp)
  800b21:	8d 45 14             	lea    0x14(%ebp),%eax
  800b24:	50                   	push   %eax
  800b25:	e8 3c fd ff ff       	call   800866 <getint>
  800b2a:	83 c4 10             	add    $0x10,%esp
  800b2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b30:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b36:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b39:	85 d2                	test   %edx,%edx
  800b3b:	79 23                	jns    800b60 <vprintfmt+0x29b>
				putch('-', putdat);
  800b3d:	83 ec 08             	sub    $0x8,%esp
  800b40:	ff 75 0c             	pushl  0xc(%ebp)
  800b43:	6a 2d                	push   $0x2d
  800b45:	8b 45 08             	mov    0x8(%ebp),%eax
  800b48:	ff d0                	call   *%eax
  800b4a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b50:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b53:	f7 d8                	neg    %eax
  800b55:	83 d2 00             	adc    $0x0,%edx
  800b58:	f7 da                	neg    %edx
  800b5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b5d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b60:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b67:	e9 bc 00 00 00       	jmp    800c28 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b6c:	83 ec 08             	sub    $0x8,%esp
  800b6f:	ff 75 e8             	pushl  -0x18(%ebp)
  800b72:	8d 45 14             	lea    0x14(%ebp),%eax
  800b75:	50                   	push   %eax
  800b76:	e8 84 fc ff ff       	call   8007ff <getuint>
  800b7b:	83 c4 10             	add    $0x10,%esp
  800b7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b81:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b84:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b8b:	e9 98 00 00 00       	jmp    800c28 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b90:	83 ec 08             	sub    $0x8,%esp
  800b93:	ff 75 0c             	pushl  0xc(%ebp)
  800b96:	6a 58                	push   $0x58
  800b98:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9b:	ff d0                	call   *%eax
  800b9d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	ff 75 0c             	pushl  0xc(%ebp)
  800ba6:	6a 58                	push   $0x58
  800ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bab:	ff d0                	call   *%eax
  800bad:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bb0:	83 ec 08             	sub    $0x8,%esp
  800bb3:	ff 75 0c             	pushl  0xc(%ebp)
  800bb6:	6a 58                	push   $0x58
  800bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbb:	ff d0                	call   *%eax
  800bbd:	83 c4 10             	add    $0x10,%esp
			break;
  800bc0:	e9 ce 00 00 00       	jmp    800c93 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bc5:	83 ec 08             	sub    $0x8,%esp
  800bc8:	ff 75 0c             	pushl  0xc(%ebp)
  800bcb:	6a 30                	push   $0x30
  800bcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd0:	ff d0                	call   *%eax
  800bd2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bd5:	83 ec 08             	sub    $0x8,%esp
  800bd8:	ff 75 0c             	pushl  0xc(%ebp)
  800bdb:	6a 78                	push   $0x78
  800bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800be0:	ff d0                	call   *%eax
  800be2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800be5:	8b 45 14             	mov    0x14(%ebp),%eax
  800be8:	83 c0 04             	add    $0x4,%eax
  800beb:	89 45 14             	mov    %eax,0x14(%ebp)
  800bee:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf1:	83 e8 04             	sub    $0x4,%eax
  800bf4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bf6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c00:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c07:	eb 1f                	jmp    800c28 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c09:	83 ec 08             	sub    $0x8,%esp
  800c0c:	ff 75 e8             	pushl  -0x18(%ebp)
  800c0f:	8d 45 14             	lea    0x14(%ebp),%eax
  800c12:	50                   	push   %eax
  800c13:	e8 e7 fb ff ff       	call   8007ff <getuint>
  800c18:	83 c4 10             	add    $0x10,%esp
  800c1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c1e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c21:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c28:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c2f:	83 ec 04             	sub    $0x4,%esp
  800c32:	52                   	push   %edx
  800c33:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c36:	50                   	push   %eax
  800c37:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3a:	ff 75 f0             	pushl  -0x10(%ebp)
  800c3d:	ff 75 0c             	pushl  0xc(%ebp)
  800c40:	ff 75 08             	pushl  0x8(%ebp)
  800c43:	e8 00 fb ff ff       	call   800748 <printnum>
  800c48:	83 c4 20             	add    $0x20,%esp
			break;
  800c4b:	eb 46                	jmp    800c93 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c4d:	83 ec 08             	sub    $0x8,%esp
  800c50:	ff 75 0c             	pushl  0xc(%ebp)
  800c53:	53                   	push   %ebx
  800c54:	8b 45 08             	mov    0x8(%ebp),%eax
  800c57:	ff d0                	call   *%eax
  800c59:	83 c4 10             	add    $0x10,%esp
			break;
  800c5c:	eb 35                	jmp    800c93 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c5e:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
			break;
  800c65:	eb 2c                	jmp    800c93 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c67:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
			break;
  800c6e:	eb 23                	jmp    800c93 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c70:	83 ec 08             	sub    $0x8,%esp
  800c73:	ff 75 0c             	pushl  0xc(%ebp)
  800c76:	6a 25                	push   $0x25
  800c78:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7b:	ff d0                	call   *%eax
  800c7d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c80:	ff 4d 10             	decl   0x10(%ebp)
  800c83:	eb 03                	jmp    800c88 <vprintfmt+0x3c3>
  800c85:	ff 4d 10             	decl   0x10(%ebp)
  800c88:	8b 45 10             	mov    0x10(%ebp),%eax
  800c8b:	48                   	dec    %eax
  800c8c:	8a 00                	mov    (%eax),%al
  800c8e:	3c 25                	cmp    $0x25,%al
  800c90:	75 f3                	jne    800c85 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c92:	90                   	nop
		}
	}
  800c93:	e9 35 fc ff ff       	jmp    8008cd <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c98:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c99:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c9c:	5b                   	pop    %ebx
  800c9d:	5e                   	pop    %esi
  800c9e:	5d                   	pop    %ebp
  800c9f:	c3                   	ret    

00800ca0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800ca0:	55                   	push   %ebp
  800ca1:	89 e5                	mov    %esp,%ebp
  800ca3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ca6:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca9:	83 c0 04             	add    $0x4,%eax
  800cac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800caf:	8b 45 10             	mov    0x10(%ebp),%eax
  800cb2:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb5:	50                   	push   %eax
  800cb6:	ff 75 0c             	pushl  0xc(%ebp)
  800cb9:	ff 75 08             	pushl  0x8(%ebp)
  800cbc:	e8 04 fc ff ff       	call   8008c5 <vprintfmt>
  800cc1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cc4:	90                   	nop
  800cc5:	c9                   	leave  
  800cc6:	c3                   	ret    

00800cc7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cc7:	55                   	push   %ebp
  800cc8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccd:	8b 40 08             	mov    0x8(%eax),%eax
  800cd0:	8d 50 01             	lea    0x1(%eax),%edx
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdc:	8b 10                	mov    (%eax),%edx
  800cde:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce1:	8b 40 04             	mov    0x4(%eax),%eax
  800ce4:	39 c2                	cmp    %eax,%edx
  800ce6:	73 12                	jae    800cfa <sprintputch+0x33>
		*b->buf++ = ch;
  800ce8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ceb:	8b 00                	mov    (%eax),%eax
  800ced:	8d 48 01             	lea    0x1(%eax),%ecx
  800cf0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cf3:	89 0a                	mov    %ecx,(%edx)
  800cf5:	8b 55 08             	mov    0x8(%ebp),%edx
  800cf8:	88 10                	mov    %dl,(%eax)
}
  800cfa:	90                   	nop
  800cfb:	5d                   	pop    %ebp
  800cfc:	c3                   	ret    

00800cfd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cfd:	55                   	push   %ebp
  800cfe:	89 e5                	mov    %esp,%ebp
  800d00:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d03:	8b 45 08             	mov    0x8(%ebp),%eax
  800d06:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	01 d0                	add    %edx,%eax
  800d14:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d17:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d1e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d22:	74 06                	je     800d2a <vsnprintf+0x2d>
  800d24:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d28:	7f 07                	jg     800d31 <vsnprintf+0x34>
		return -E_INVAL;
  800d2a:	b8 03 00 00 00       	mov    $0x3,%eax
  800d2f:	eb 20                	jmp    800d51 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d31:	ff 75 14             	pushl  0x14(%ebp)
  800d34:	ff 75 10             	pushl  0x10(%ebp)
  800d37:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d3a:	50                   	push   %eax
  800d3b:	68 c7 0c 80 00       	push   $0x800cc7
  800d40:	e8 80 fb ff ff       	call   8008c5 <vprintfmt>
  800d45:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d4b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d4e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d51:	c9                   	leave  
  800d52:	c3                   	ret    

00800d53 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d53:	55                   	push   %ebp
  800d54:	89 e5                	mov    %esp,%ebp
  800d56:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d59:	8d 45 10             	lea    0x10(%ebp),%eax
  800d5c:	83 c0 04             	add    $0x4,%eax
  800d5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d62:	8b 45 10             	mov    0x10(%ebp),%eax
  800d65:	ff 75 f4             	pushl  -0xc(%ebp)
  800d68:	50                   	push   %eax
  800d69:	ff 75 0c             	pushl  0xc(%ebp)
  800d6c:	ff 75 08             	pushl  0x8(%ebp)
  800d6f:	e8 89 ff ff ff       	call   800cfd <vsnprintf>
  800d74:	83 c4 10             	add    $0x10,%esp
  800d77:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d7d:	c9                   	leave  
  800d7e:	c3                   	ret    

00800d7f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d7f:	55                   	push   %ebp
  800d80:	89 e5                	mov    %esp,%ebp
  800d82:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d85:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d8c:	eb 06                	jmp    800d94 <strlen+0x15>
		n++;
  800d8e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d91:	ff 45 08             	incl   0x8(%ebp)
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	8a 00                	mov    (%eax),%al
  800d99:	84 c0                	test   %al,%al
  800d9b:	75 f1                	jne    800d8e <strlen+0xf>
		n++;
	return n;
  800d9d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da0:	c9                   	leave  
  800da1:	c3                   	ret    

00800da2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800da2:	55                   	push   %ebp
  800da3:	89 e5                	mov    %esp,%ebp
  800da5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800da8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800daf:	eb 09                	jmp    800dba <strnlen+0x18>
		n++;
  800db1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800db4:	ff 45 08             	incl   0x8(%ebp)
  800db7:	ff 4d 0c             	decl   0xc(%ebp)
  800dba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dbe:	74 09                	je     800dc9 <strnlen+0x27>
  800dc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc3:	8a 00                	mov    (%eax),%al
  800dc5:	84 c0                	test   %al,%al
  800dc7:	75 e8                	jne    800db1 <strnlen+0xf>
		n++;
	return n;
  800dc9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dcc:	c9                   	leave  
  800dcd:	c3                   	ret    

00800dce <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800dce:	55                   	push   %ebp
  800dcf:	89 e5                	mov    %esp,%ebp
  800dd1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dda:	90                   	nop
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	8d 50 01             	lea    0x1(%eax),%edx
  800de1:	89 55 08             	mov    %edx,0x8(%ebp)
  800de4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dea:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ded:	8a 12                	mov    (%edx),%dl
  800def:	88 10                	mov    %dl,(%eax)
  800df1:	8a 00                	mov    (%eax),%al
  800df3:	84 c0                	test   %al,%al
  800df5:	75 e4                	jne    800ddb <strcpy+0xd>
		/* do nothing */;
	return ret;
  800df7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dfa:	c9                   	leave  
  800dfb:	c3                   	ret    

00800dfc <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dfc:	55                   	push   %ebp
  800dfd:	89 e5                	mov    %esp,%ebp
  800dff:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e02:	8b 45 08             	mov    0x8(%ebp),%eax
  800e05:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e08:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e0f:	eb 1f                	jmp    800e30 <strncpy+0x34>
		*dst++ = *src;
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	8d 50 01             	lea    0x1(%eax),%edx
  800e17:	89 55 08             	mov    %edx,0x8(%ebp)
  800e1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1d:	8a 12                	mov    (%edx),%dl
  800e1f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e24:	8a 00                	mov    (%eax),%al
  800e26:	84 c0                	test   %al,%al
  800e28:	74 03                	je     800e2d <strncpy+0x31>
			src++;
  800e2a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e2d:	ff 45 fc             	incl   -0x4(%ebp)
  800e30:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e33:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e36:	72 d9                	jb     800e11 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e38:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e3b:	c9                   	leave  
  800e3c:	c3                   	ret    

00800e3d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e3d:	55                   	push   %ebp
  800e3e:	89 e5                	mov    %esp,%ebp
  800e40:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
  800e46:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e49:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4d:	74 30                	je     800e7f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e4f:	eb 16                	jmp    800e67 <strlcpy+0x2a>
			*dst++ = *src++;
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	8d 50 01             	lea    0x1(%eax),%edx
  800e57:	89 55 08             	mov    %edx,0x8(%ebp)
  800e5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e60:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e63:	8a 12                	mov    (%edx),%dl
  800e65:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e67:	ff 4d 10             	decl   0x10(%ebp)
  800e6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6e:	74 09                	je     800e79 <strlcpy+0x3c>
  800e70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e73:	8a 00                	mov    (%eax),%al
  800e75:	84 c0                	test   %al,%al
  800e77:	75 d8                	jne    800e51 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e7f:	8b 55 08             	mov    0x8(%ebp),%edx
  800e82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e85:	29 c2                	sub    %eax,%edx
  800e87:	89 d0                	mov    %edx,%eax
}
  800e89:	c9                   	leave  
  800e8a:	c3                   	ret    

00800e8b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e8b:	55                   	push   %ebp
  800e8c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e8e:	eb 06                	jmp    800e96 <strcmp+0xb>
		p++, q++;
  800e90:	ff 45 08             	incl   0x8(%ebp)
  800e93:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e96:	8b 45 08             	mov    0x8(%ebp),%eax
  800e99:	8a 00                	mov    (%eax),%al
  800e9b:	84 c0                	test   %al,%al
  800e9d:	74 0e                	je     800ead <strcmp+0x22>
  800e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea2:	8a 10                	mov    (%eax),%dl
  800ea4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	38 c2                	cmp    %al,%dl
  800eab:	74 e3                	je     800e90 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8a 00                	mov    (%eax),%al
  800eb2:	0f b6 d0             	movzbl %al,%edx
  800eb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb8:	8a 00                	mov    (%eax),%al
  800eba:	0f b6 c0             	movzbl %al,%eax
  800ebd:	29 c2                	sub    %eax,%edx
  800ebf:	89 d0                	mov    %edx,%eax
}
  800ec1:	5d                   	pop    %ebp
  800ec2:	c3                   	ret    

00800ec3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ec3:	55                   	push   %ebp
  800ec4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ec6:	eb 09                	jmp    800ed1 <strncmp+0xe>
		n--, p++, q++;
  800ec8:	ff 4d 10             	decl   0x10(%ebp)
  800ecb:	ff 45 08             	incl   0x8(%ebp)
  800ece:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ed1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ed5:	74 17                	je     800eee <strncmp+0x2b>
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	8a 00                	mov    (%eax),%al
  800edc:	84 c0                	test   %al,%al
  800ede:	74 0e                	je     800eee <strncmp+0x2b>
  800ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee3:	8a 10                	mov    (%eax),%dl
  800ee5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee8:	8a 00                	mov    (%eax),%al
  800eea:	38 c2                	cmp    %al,%dl
  800eec:	74 da                	je     800ec8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef2:	75 07                	jne    800efb <strncmp+0x38>
		return 0;
  800ef4:	b8 00 00 00 00       	mov    $0x0,%eax
  800ef9:	eb 14                	jmp    800f0f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	0f b6 d0             	movzbl %al,%edx
  800f03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f06:	8a 00                	mov    (%eax),%al
  800f08:	0f b6 c0             	movzbl %al,%eax
  800f0b:	29 c2                	sub    %eax,%edx
  800f0d:	89 d0                	mov    %edx,%eax
}
  800f0f:	5d                   	pop    %ebp
  800f10:	c3                   	ret    

00800f11 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f11:	55                   	push   %ebp
  800f12:	89 e5                	mov    %esp,%ebp
  800f14:	83 ec 04             	sub    $0x4,%esp
  800f17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f1d:	eb 12                	jmp    800f31 <strchr+0x20>
		if (*s == c)
  800f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f22:	8a 00                	mov    (%eax),%al
  800f24:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f27:	75 05                	jne    800f2e <strchr+0x1d>
			return (char *) s;
  800f29:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2c:	eb 11                	jmp    800f3f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f2e:	ff 45 08             	incl   0x8(%ebp)
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8a 00                	mov    (%eax),%al
  800f36:	84 c0                	test   %al,%al
  800f38:	75 e5                	jne    800f1f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f3a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f3f:	c9                   	leave  
  800f40:	c3                   	ret    

00800f41 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f41:	55                   	push   %ebp
  800f42:	89 e5                	mov    %esp,%ebp
  800f44:	83 ec 04             	sub    $0x4,%esp
  800f47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f4d:	eb 0d                	jmp    800f5c <strfind+0x1b>
		if (*s == c)
  800f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f52:	8a 00                	mov    (%eax),%al
  800f54:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f57:	74 0e                	je     800f67 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f59:	ff 45 08             	incl   0x8(%ebp)
  800f5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5f:	8a 00                	mov    (%eax),%al
  800f61:	84 c0                	test   %al,%al
  800f63:	75 ea                	jne    800f4f <strfind+0xe>
  800f65:	eb 01                	jmp    800f68 <strfind+0x27>
		if (*s == c)
			break;
  800f67:	90                   	nop
	return (char *) s;
  800f68:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f6b:	c9                   	leave  
  800f6c:	c3                   	ret    

00800f6d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f6d:	55                   	push   %ebp
  800f6e:	89 e5                	mov    %esp,%ebp
  800f70:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f79:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7d:	76 63                	jbe    800fe2 <memset+0x75>
		uint64 data_block = c;
  800f7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f82:	99                   	cltd   
  800f83:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f86:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f8c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f8f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f93:	c1 e0 08             	shl    $0x8,%eax
  800f96:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f99:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fa6:	c1 e0 10             	shl    $0x10,%eax
  800fa9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fac:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800faf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb5:	89 c2                	mov    %eax,%edx
  800fb7:	b8 00 00 00 00       	mov    $0x0,%eax
  800fbc:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fbf:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fc2:	eb 18                	jmp    800fdc <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fc4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fc7:	8d 41 08             	lea    0x8(%ecx),%eax
  800fca:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd3:	89 01                	mov    %eax,(%ecx)
  800fd5:	89 51 04             	mov    %edx,0x4(%ecx)
  800fd8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fdc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe0:	77 e2                	ja     800fc4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fe2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe6:	74 23                	je     80100b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fe8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800feb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fee:	eb 0e                	jmp    800ffe <memset+0x91>
			*p8++ = (uint8)c;
  800ff0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff3:	8d 50 01             	lea    0x1(%eax),%edx
  800ff6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ff9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ffc:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ffe:	8b 45 10             	mov    0x10(%ebp),%eax
  801001:	8d 50 ff             	lea    -0x1(%eax),%edx
  801004:	89 55 10             	mov    %edx,0x10(%ebp)
  801007:	85 c0                	test   %eax,%eax
  801009:	75 e5                	jne    800ff0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80100b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80100e:	c9                   	leave  
  80100f:	c3                   	ret    

00801010 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801010:	55                   	push   %ebp
  801011:	89 e5                	mov    %esp,%ebp
  801013:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801016:	8b 45 0c             	mov    0xc(%ebp),%eax
  801019:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80101c:	8b 45 08             	mov    0x8(%ebp),%eax
  80101f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801022:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801026:	76 24                	jbe    80104c <memcpy+0x3c>
		while(n >= 8){
  801028:	eb 1c                	jmp    801046 <memcpy+0x36>
			*d64 = *s64;
  80102a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80102d:	8b 50 04             	mov    0x4(%eax),%edx
  801030:	8b 00                	mov    (%eax),%eax
  801032:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801035:	89 01                	mov    %eax,(%ecx)
  801037:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80103a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80103e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801042:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801046:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80104a:	77 de                	ja     80102a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80104c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801050:	74 31                	je     801083 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801052:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801055:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801058:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80105e:	eb 16                	jmp    801076 <memcpy+0x66>
			*d8++ = *s8++;
  801060:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801063:	8d 50 01             	lea    0x1(%eax),%edx
  801066:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801069:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80106c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80106f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801072:	8a 12                	mov    (%edx),%dl
  801074:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801076:	8b 45 10             	mov    0x10(%ebp),%eax
  801079:	8d 50 ff             	lea    -0x1(%eax),%edx
  80107c:	89 55 10             	mov    %edx,0x10(%ebp)
  80107f:	85 c0                	test   %eax,%eax
  801081:	75 dd                	jne    801060 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801083:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801086:	c9                   	leave  
  801087:	c3                   	ret    

00801088 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801088:	55                   	push   %ebp
  801089:	89 e5                	mov    %esp,%ebp
  80108b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80108e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801091:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80109a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80109d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010a0:	73 50                	jae    8010f2 <memmove+0x6a>
  8010a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a8:	01 d0                	add    %edx,%eax
  8010aa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010ad:	76 43                	jbe    8010f2 <memmove+0x6a>
		s += n;
  8010af:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010bb:	eb 10                	jmp    8010cd <memmove+0x45>
			*--d = *--s;
  8010bd:	ff 4d f8             	decl   -0x8(%ebp)
  8010c0:	ff 4d fc             	decl   -0x4(%ebp)
  8010c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c6:	8a 10                	mov    (%eax),%dl
  8010c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010cb:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d6:	85 c0                	test   %eax,%eax
  8010d8:	75 e3                	jne    8010bd <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010da:	eb 23                	jmp    8010ff <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010df:	8d 50 01             	lea    0x1(%eax),%edx
  8010e2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010e5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010e8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010eb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010ee:	8a 12                	mov    (%edx),%dl
  8010f0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8010fb:	85 c0                	test   %eax,%eax
  8010fd:	75 dd                	jne    8010dc <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010ff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801102:	c9                   	leave  
  801103:	c3                   	ret    

00801104 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801104:	55                   	push   %ebp
  801105:	89 e5                	mov    %esp,%ebp
  801107:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80110a:	8b 45 08             	mov    0x8(%ebp),%eax
  80110d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801110:	8b 45 0c             	mov    0xc(%ebp),%eax
  801113:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801116:	eb 2a                	jmp    801142 <memcmp+0x3e>
		if (*s1 != *s2)
  801118:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111b:	8a 10                	mov    (%eax),%dl
  80111d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801120:	8a 00                	mov    (%eax),%al
  801122:	38 c2                	cmp    %al,%dl
  801124:	74 16                	je     80113c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801126:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801129:	8a 00                	mov    (%eax),%al
  80112b:	0f b6 d0             	movzbl %al,%edx
  80112e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801131:	8a 00                	mov    (%eax),%al
  801133:	0f b6 c0             	movzbl %al,%eax
  801136:	29 c2                	sub    %eax,%edx
  801138:	89 d0                	mov    %edx,%eax
  80113a:	eb 18                	jmp    801154 <memcmp+0x50>
		s1++, s2++;
  80113c:	ff 45 fc             	incl   -0x4(%ebp)
  80113f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801142:	8b 45 10             	mov    0x10(%ebp),%eax
  801145:	8d 50 ff             	lea    -0x1(%eax),%edx
  801148:	89 55 10             	mov    %edx,0x10(%ebp)
  80114b:	85 c0                	test   %eax,%eax
  80114d:	75 c9                	jne    801118 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80114f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801154:	c9                   	leave  
  801155:	c3                   	ret    

00801156 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801156:	55                   	push   %ebp
  801157:	89 e5                	mov    %esp,%ebp
  801159:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80115c:	8b 55 08             	mov    0x8(%ebp),%edx
  80115f:	8b 45 10             	mov    0x10(%ebp),%eax
  801162:	01 d0                	add    %edx,%eax
  801164:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801167:	eb 15                	jmp    80117e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801169:	8b 45 08             	mov    0x8(%ebp),%eax
  80116c:	8a 00                	mov    (%eax),%al
  80116e:	0f b6 d0             	movzbl %al,%edx
  801171:	8b 45 0c             	mov    0xc(%ebp),%eax
  801174:	0f b6 c0             	movzbl %al,%eax
  801177:	39 c2                	cmp    %eax,%edx
  801179:	74 0d                	je     801188 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80117b:	ff 45 08             	incl   0x8(%ebp)
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801184:	72 e3                	jb     801169 <memfind+0x13>
  801186:	eb 01                	jmp    801189 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801188:	90                   	nop
	return (void *) s;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80118c:	c9                   	leave  
  80118d:	c3                   	ret    

0080118e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80118e:	55                   	push   %ebp
  80118f:	89 e5                	mov    %esp,%ebp
  801191:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801194:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80119b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011a2:	eb 03                	jmp    8011a7 <strtol+0x19>
		s++;
  8011a4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011aa:	8a 00                	mov    (%eax),%al
  8011ac:	3c 20                	cmp    $0x20,%al
  8011ae:	74 f4                	je     8011a4 <strtol+0x16>
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	3c 09                	cmp    $0x9,%al
  8011b7:	74 eb                	je     8011a4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	3c 2b                	cmp    $0x2b,%al
  8011c0:	75 05                	jne    8011c7 <strtol+0x39>
		s++;
  8011c2:	ff 45 08             	incl   0x8(%ebp)
  8011c5:	eb 13                	jmp    8011da <strtol+0x4c>
	else if (*s == '-')
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	3c 2d                	cmp    $0x2d,%al
  8011ce:	75 0a                	jne    8011da <strtol+0x4c>
		s++, neg = 1;
  8011d0:	ff 45 08             	incl   0x8(%ebp)
  8011d3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011da:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011de:	74 06                	je     8011e6 <strtol+0x58>
  8011e0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011e4:	75 20                	jne    801206 <strtol+0x78>
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8a 00                	mov    (%eax),%al
  8011eb:	3c 30                	cmp    $0x30,%al
  8011ed:	75 17                	jne    801206 <strtol+0x78>
  8011ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f2:	40                   	inc    %eax
  8011f3:	8a 00                	mov    (%eax),%al
  8011f5:	3c 78                	cmp    $0x78,%al
  8011f7:	75 0d                	jne    801206 <strtol+0x78>
		s += 2, base = 16;
  8011f9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011fd:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801204:	eb 28                	jmp    80122e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801206:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80120a:	75 15                	jne    801221 <strtol+0x93>
  80120c:	8b 45 08             	mov    0x8(%ebp),%eax
  80120f:	8a 00                	mov    (%eax),%al
  801211:	3c 30                	cmp    $0x30,%al
  801213:	75 0c                	jne    801221 <strtol+0x93>
		s++, base = 8;
  801215:	ff 45 08             	incl   0x8(%ebp)
  801218:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80121f:	eb 0d                	jmp    80122e <strtol+0xa0>
	else if (base == 0)
  801221:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801225:	75 07                	jne    80122e <strtol+0xa0>
		base = 10;
  801227:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80122e:	8b 45 08             	mov    0x8(%ebp),%eax
  801231:	8a 00                	mov    (%eax),%al
  801233:	3c 2f                	cmp    $0x2f,%al
  801235:	7e 19                	jle    801250 <strtol+0xc2>
  801237:	8b 45 08             	mov    0x8(%ebp),%eax
  80123a:	8a 00                	mov    (%eax),%al
  80123c:	3c 39                	cmp    $0x39,%al
  80123e:	7f 10                	jg     801250 <strtol+0xc2>
			dig = *s - '0';
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	0f be c0             	movsbl %al,%eax
  801248:	83 e8 30             	sub    $0x30,%eax
  80124b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80124e:	eb 42                	jmp    801292 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	8a 00                	mov    (%eax),%al
  801255:	3c 60                	cmp    $0x60,%al
  801257:	7e 19                	jle    801272 <strtol+0xe4>
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	3c 7a                	cmp    $0x7a,%al
  801260:	7f 10                	jg     801272 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	0f be c0             	movsbl %al,%eax
  80126a:	83 e8 57             	sub    $0x57,%eax
  80126d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801270:	eb 20                	jmp    801292 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	8a 00                	mov    (%eax),%al
  801277:	3c 40                	cmp    $0x40,%al
  801279:	7e 39                	jle    8012b4 <strtol+0x126>
  80127b:	8b 45 08             	mov    0x8(%ebp),%eax
  80127e:	8a 00                	mov    (%eax),%al
  801280:	3c 5a                	cmp    $0x5a,%al
  801282:	7f 30                	jg     8012b4 <strtol+0x126>
			dig = *s - 'A' + 10;
  801284:	8b 45 08             	mov    0x8(%ebp),%eax
  801287:	8a 00                	mov    (%eax),%al
  801289:	0f be c0             	movsbl %al,%eax
  80128c:	83 e8 37             	sub    $0x37,%eax
  80128f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801292:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801295:	3b 45 10             	cmp    0x10(%ebp),%eax
  801298:	7d 19                	jge    8012b3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80129a:	ff 45 08             	incl   0x8(%ebp)
  80129d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012a4:	89 c2                	mov    %eax,%edx
  8012a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a9:	01 d0                	add    %edx,%eax
  8012ab:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012ae:	e9 7b ff ff ff       	jmp    80122e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012b3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012b4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012b8:	74 08                	je     8012c2 <strtol+0x134>
		*endptr = (char *) s;
  8012ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8012c0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012c2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012c6:	74 07                	je     8012cf <strtol+0x141>
  8012c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012cb:	f7 d8                	neg    %eax
  8012cd:	eb 03                	jmp    8012d2 <strtol+0x144>
  8012cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012d2:	c9                   	leave  
  8012d3:	c3                   	ret    

008012d4 <ltostr>:

void
ltostr(long value, char *str)
{
  8012d4:	55                   	push   %ebp
  8012d5:	89 e5                	mov    %esp,%ebp
  8012d7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012da:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012e1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012e8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012ec:	79 13                	jns    801301 <ltostr+0x2d>
	{
		neg = 1;
  8012ee:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012fb:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012fe:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801301:	8b 45 08             	mov    0x8(%ebp),%eax
  801304:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801309:	99                   	cltd   
  80130a:	f7 f9                	idiv   %ecx
  80130c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80130f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801312:	8d 50 01             	lea    0x1(%eax),%edx
  801315:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801318:	89 c2                	mov    %eax,%edx
  80131a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131d:	01 d0                	add    %edx,%eax
  80131f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801322:	83 c2 30             	add    $0x30,%edx
  801325:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801327:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80132a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80132f:	f7 e9                	imul   %ecx
  801331:	c1 fa 02             	sar    $0x2,%edx
  801334:	89 c8                	mov    %ecx,%eax
  801336:	c1 f8 1f             	sar    $0x1f,%eax
  801339:	29 c2                	sub    %eax,%edx
  80133b:	89 d0                	mov    %edx,%eax
  80133d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801340:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801344:	75 bb                	jne    801301 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801346:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80134d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801350:	48                   	dec    %eax
  801351:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801354:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801358:	74 3d                	je     801397 <ltostr+0xc3>
		start = 1 ;
  80135a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801361:	eb 34                	jmp    801397 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801363:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801366:	8b 45 0c             	mov    0xc(%ebp),%eax
  801369:	01 d0                	add    %edx,%eax
  80136b:	8a 00                	mov    (%eax),%al
  80136d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801370:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801373:	8b 45 0c             	mov    0xc(%ebp),%eax
  801376:	01 c2                	add    %eax,%edx
  801378:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80137b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137e:	01 c8                	add    %ecx,%eax
  801380:	8a 00                	mov    (%eax),%al
  801382:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801384:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801387:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138a:	01 c2                	add    %eax,%edx
  80138c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80138f:	88 02                	mov    %al,(%edx)
		start++ ;
  801391:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801394:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801397:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80139a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80139d:	7c c4                	jl     801363 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80139f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a5:	01 d0                	add    %edx,%eax
  8013a7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013aa:	90                   	nop
  8013ab:	c9                   	leave  
  8013ac:	c3                   	ret    

008013ad <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013ad:	55                   	push   %ebp
  8013ae:	89 e5                	mov    %esp,%ebp
  8013b0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013b3:	ff 75 08             	pushl  0x8(%ebp)
  8013b6:	e8 c4 f9 ff ff       	call   800d7f <strlen>
  8013bb:	83 c4 04             	add    $0x4,%esp
  8013be:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013c1:	ff 75 0c             	pushl  0xc(%ebp)
  8013c4:	e8 b6 f9 ff ff       	call   800d7f <strlen>
  8013c9:	83 c4 04             	add    $0x4,%esp
  8013cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013cf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013d6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013dd:	eb 17                	jmp    8013f6 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013df:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e5:	01 c2                	add    %eax,%edx
  8013e7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ed:	01 c8                	add    %ecx,%eax
  8013ef:	8a 00                	mov    (%eax),%al
  8013f1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013f3:	ff 45 fc             	incl   -0x4(%ebp)
  8013f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013fc:	7c e1                	jl     8013df <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013fe:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801405:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80140c:	eb 1f                	jmp    80142d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80140e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801411:	8d 50 01             	lea    0x1(%eax),%edx
  801414:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801417:	89 c2                	mov    %eax,%edx
  801419:	8b 45 10             	mov    0x10(%ebp),%eax
  80141c:	01 c2                	add    %eax,%edx
  80141e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801421:	8b 45 0c             	mov    0xc(%ebp),%eax
  801424:	01 c8                	add    %ecx,%eax
  801426:	8a 00                	mov    (%eax),%al
  801428:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80142a:	ff 45 f8             	incl   -0x8(%ebp)
  80142d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801430:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801433:	7c d9                	jl     80140e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801435:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801438:	8b 45 10             	mov    0x10(%ebp),%eax
  80143b:	01 d0                	add    %edx,%eax
  80143d:	c6 00 00             	movb   $0x0,(%eax)
}
  801440:	90                   	nop
  801441:	c9                   	leave  
  801442:	c3                   	ret    

00801443 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801443:	55                   	push   %ebp
  801444:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801446:	8b 45 14             	mov    0x14(%ebp),%eax
  801449:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80144f:	8b 45 14             	mov    0x14(%ebp),%eax
  801452:	8b 00                	mov    (%eax),%eax
  801454:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145b:	8b 45 10             	mov    0x10(%ebp),%eax
  80145e:	01 d0                	add    %edx,%eax
  801460:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801466:	eb 0c                	jmp    801474 <strsplit+0x31>
			*string++ = 0;
  801468:	8b 45 08             	mov    0x8(%ebp),%eax
  80146b:	8d 50 01             	lea    0x1(%eax),%edx
  80146e:	89 55 08             	mov    %edx,0x8(%ebp)
  801471:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801474:	8b 45 08             	mov    0x8(%ebp),%eax
  801477:	8a 00                	mov    (%eax),%al
  801479:	84 c0                	test   %al,%al
  80147b:	74 18                	je     801495 <strsplit+0x52>
  80147d:	8b 45 08             	mov    0x8(%ebp),%eax
  801480:	8a 00                	mov    (%eax),%al
  801482:	0f be c0             	movsbl %al,%eax
  801485:	50                   	push   %eax
  801486:	ff 75 0c             	pushl  0xc(%ebp)
  801489:	e8 83 fa ff ff       	call   800f11 <strchr>
  80148e:	83 c4 08             	add    $0x8,%esp
  801491:	85 c0                	test   %eax,%eax
  801493:	75 d3                	jne    801468 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	84 c0                	test   %al,%al
  80149c:	74 5a                	je     8014f8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80149e:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a1:	8b 00                	mov    (%eax),%eax
  8014a3:	83 f8 0f             	cmp    $0xf,%eax
  8014a6:	75 07                	jne    8014af <strsplit+0x6c>
		{
			return 0;
  8014a8:	b8 00 00 00 00       	mov    $0x0,%eax
  8014ad:	eb 66                	jmp    801515 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014af:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b2:	8b 00                	mov    (%eax),%eax
  8014b4:	8d 48 01             	lea    0x1(%eax),%ecx
  8014b7:	8b 55 14             	mov    0x14(%ebp),%edx
  8014ba:	89 0a                	mov    %ecx,(%edx)
  8014bc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014c6:	01 c2                	add    %eax,%edx
  8014c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cb:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014cd:	eb 03                	jmp    8014d2 <strsplit+0x8f>
			string++;
  8014cf:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d5:	8a 00                	mov    (%eax),%al
  8014d7:	84 c0                	test   %al,%al
  8014d9:	74 8b                	je     801466 <strsplit+0x23>
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	8a 00                	mov    (%eax),%al
  8014e0:	0f be c0             	movsbl %al,%eax
  8014e3:	50                   	push   %eax
  8014e4:	ff 75 0c             	pushl  0xc(%ebp)
  8014e7:	e8 25 fa ff ff       	call   800f11 <strchr>
  8014ec:	83 c4 08             	add    $0x8,%esp
  8014ef:	85 c0                	test   %eax,%eax
  8014f1:	74 dc                	je     8014cf <strsplit+0x8c>
			string++;
	}
  8014f3:	e9 6e ff ff ff       	jmp    801466 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014f8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8014fc:	8b 00                	mov    (%eax),%eax
  8014fe:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801505:	8b 45 10             	mov    0x10(%ebp),%eax
  801508:	01 d0                	add    %edx,%eax
  80150a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801510:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801515:	c9                   	leave  
  801516:	c3                   	ret    

00801517 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801517:	55                   	push   %ebp
  801518:	89 e5                	mov    %esp,%ebp
  80151a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80151d:	8b 45 08             	mov    0x8(%ebp),%eax
  801520:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801523:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80152a:	eb 4a                	jmp    801576 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80152c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	01 c2                	add    %eax,%edx
  801534:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801537:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153a:	01 c8                	add    %ecx,%eax
  80153c:	8a 00                	mov    (%eax),%al
  80153e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801540:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801543:	8b 45 0c             	mov    0xc(%ebp),%eax
  801546:	01 d0                	add    %edx,%eax
  801548:	8a 00                	mov    (%eax),%al
  80154a:	3c 40                	cmp    $0x40,%al
  80154c:	7e 25                	jle    801573 <str2lower+0x5c>
  80154e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801551:	8b 45 0c             	mov    0xc(%ebp),%eax
  801554:	01 d0                	add    %edx,%eax
  801556:	8a 00                	mov    (%eax),%al
  801558:	3c 5a                	cmp    $0x5a,%al
  80155a:	7f 17                	jg     801573 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80155c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155f:	8b 45 08             	mov    0x8(%ebp),%eax
  801562:	01 d0                	add    %edx,%eax
  801564:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801567:	8b 55 08             	mov    0x8(%ebp),%edx
  80156a:	01 ca                	add    %ecx,%edx
  80156c:	8a 12                	mov    (%edx),%dl
  80156e:	83 c2 20             	add    $0x20,%edx
  801571:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801573:	ff 45 fc             	incl   -0x4(%ebp)
  801576:	ff 75 0c             	pushl  0xc(%ebp)
  801579:	e8 01 f8 ff ff       	call   800d7f <strlen>
  80157e:	83 c4 04             	add    $0x4,%esp
  801581:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801584:	7f a6                	jg     80152c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801586:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801589:	c9                   	leave  
  80158a:	c3                   	ret    

0080158b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
  80158e:	57                   	push   %edi
  80158f:	56                   	push   %esi
  801590:	53                   	push   %ebx
  801591:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801594:	8b 45 08             	mov    0x8(%ebp),%eax
  801597:	8b 55 0c             	mov    0xc(%ebp),%edx
  80159a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80159d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015a0:	8b 7d 18             	mov    0x18(%ebp),%edi
  8015a3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8015a6:	cd 30                	int    $0x30
  8015a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8015ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8015ae:	83 c4 10             	add    $0x10,%esp
  8015b1:	5b                   	pop    %ebx
  8015b2:	5e                   	pop    %esi
  8015b3:	5f                   	pop    %edi
  8015b4:	5d                   	pop    %ebp
  8015b5:	c3                   	ret    

008015b6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8015b6:	55                   	push   %ebp
  8015b7:	89 e5                	mov    %esp,%ebp
  8015b9:	83 ec 04             	sub    $0x4,%esp
  8015bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8015bf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8015c2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015c5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cc:	6a 00                	push   $0x0
  8015ce:	51                   	push   %ecx
  8015cf:	52                   	push   %edx
  8015d0:	ff 75 0c             	pushl  0xc(%ebp)
  8015d3:	50                   	push   %eax
  8015d4:	6a 00                	push   $0x0
  8015d6:	e8 b0 ff ff ff       	call   80158b <syscall>
  8015db:	83 c4 18             	add    $0x18,%esp
}
  8015de:	90                   	nop
  8015df:	c9                   	leave  
  8015e0:	c3                   	ret    

008015e1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015e1:	55                   	push   %ebp
  8015e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 02                	push   $0x2
  8015f0:	e8 96 ff ff ff       	call   80158b <syscall>
  8015f5:	83 c4 18             	add    $0x18,%esp
}
  8015f8:	c9                   	leave  
  8015f9:	c3                   	ret    

008015fa <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015fa:	55                   	push   %ebp
  8015fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 00                	push   $0x0
  801601:	6a 00                	push   $0x0
  801603:	6a 00                	push   $0x0
  801605:	6a 00                	push   $0x0
  801607:	6a 03                	push   $0x3
  801609:	e8 7d ff ff ff       	call   80158b <syscall>
  80160e:	83 c4 18             	add    $0x18,%esp
}
  801611:	90                   	nop
  801612:	c9                   	leave  
  801613:	c3                   	ret    

00801614 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801614:	55                   	push   %ebp
  801615:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801617:	6a 00                	push   $0x0
  801619:	6a 00                	push   $0x0
  80161b:	6a 00                	push   $0x0
  80161d:	6a 00                	push   $0x0
  80161f:	6a 00                	push   $0x0
  801621:	6a 04                	push   $0x4
  801623:	e8 63 ff ff ff       	call   80158b <syscall>
  801628:	83 c4 18             	add    $0x18,%esp
}
  80162b:	90                   	nop
  80162c:	c9                   	leave  
  80162d:	c3                   	ret    

0080162e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80162e:	55                   	push   %ebp
  80162f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801631:	8b 55 0c             	mov    0xc(%ebp),%edx
  801634:	8b 45 08             	mov    0x8(%ebp),%eax
  801637:	6a 00                	push   $0x0
  801639:	6a 00                	push   $0x0
  80163b:	6a 00                	push   $0x0
  80163d:	52                   	push   %edx
  80163e:	50                   	push   %eax
  80163f:	6a 08                	push   $0x8
  801641:	e8 45 ff ff ff       	call   80158b <syscall>
  801646:	83 c4 18             	add    $0x18,%esp
}
  801649:	c9                   	leave  
  80164a:	c3                   	ret    

0080164b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80164b:	55                   	push   %ebp
  80164c:	89 e5                	mov    %esp,%ebp
  80164e:	56                   	push   %esi
  80164f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801650:	8b 75 18             	mov    0x18(%ebp),%esi
  801653:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801656:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801659:	8b 55 0c             	mov    0xc(%ebp),%edx
  80165c:	8b 45 08             	mov    0x8(%ebp),%eax
  80165f:	56                   	push   %esi
  801660:	53                   	push   %ebx
  801661:	51                   	push   %ecx
  801662:	52                   	push   %edx
  801663:	50                   	push   %eax
  801664:	6a 09                	push   $0x9
  801666:	e8 20 ff ff ff       	call   80158b <syscall>
  80166b:	83 c4 18             	add    $0x18,%esp
}
  80166e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801671:	5b                   	pop    %ebx
  801672:	5e                   	pop    %esi
  801673:	5d                   	pop    %ebp
  801674:	c3                   	ret    

00801675 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801675:	55                   	push   %ebp
  801676:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	ff 75 08             	pushl  0x8(%ebp)
  801683:	6a 0a                	push   $0xa
  801685:	e8 01 ff ff ff       	call   80158b <syscall>
  80168a:	83 c4 18             	add    $0x18,%esp
}
  80168d:	c9                   	leave  
  80168e:	c3                   	ret    

0080168f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80168f:	55                   	push   %ebp
  801690:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	ff 75 0c             	pushl  0xc(%ebp)
  80169b:	ff 75 08             	pushl  0x8(%ebp)
  80169e:	6a 0b                	push   $0xb
  8016a0:	e8 e6 fe ff ff       	call   80158b <syscall>
  8016a5:	83 c4 18             	add    $0x18,%esp
}
  8016a8:	c9                   	leave  
  8016a9:	c3                   	ret    

008016aa <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8016aa:	55                   	push   %ebp
  8016ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 0c                	push   $0xc
  8016b9:	e8 cd fe ff ff       	call   80158b <syscall>
  8016be:	83 c4 18             	add    $0x18,%esp
}
  8016c1:	c9                   	leave  
  8016c2:	c3                   	ret    

008016c3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016c3:	55                   	push   %ebp
  8016c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 00                	push   $0x0
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 0d                	push   $0xd
  8016d2:	e8 b4 fe ff ff       	call   80158b <syscall>
  8016d7:	83 c4 18             	add    $0x18,%esp
}
  8016da:	c9                   	leave  
  8016db:	c3                   	ret    

008016dc <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016dc:	55                   	push   %ebp
  8016dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 0e                	push   $0xe
  8016eb:	e8 9b fe ff ff       	call   80158b <syscall>
  8016f0:	83 c4 18             	add    $0x18,%esp
}
  8016f3:	c9                   	leave  
  8016f4:	c3                   	ret    

008016f5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016f5:	55                   	push   %ebp
  8016f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016f8:	6a 00                	push   $0x0
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 0f                	push   $0xf
  801704:	e8 82 fe ff ff       	call   80158b <syscall>
  801709:	83 c4 18             	add    $0x18,%esp
}
  80170c:	c9                   	leave  
  80170d:	c3                   	ret    

0080170e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80170e:	55                   	push   %ebp
  80170f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	ff 75 08             	pushl  0x8(%ebp)
  80171c:	6a 10                	push   $0x10
  80171e:	e8 68 fe ff ff       	call   80158b <syscall>
  801723:	83 c4 18             	add    $0x18,%esp
}
  801726:	c9                   	leave  
  801727:	c3                   	ret    

00801728 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801728:	55                   	push   %ebp
  801729:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 11                	push   $0x11
  801737:	e8 4f fe ff ff       	call   80158b <syscall>
  80173c:	83 c4 18             	add    $0x18,%esp
}
  80173f:	90                   	nop
  801740:	c9                   	leave  
  801741:	c3                   	ret    

00801742 <sys_cputc>:

void
sys_cputc(const char c)
{
  801742:	55                   	push   %ebp
  801743:	89 e5                	mov    %esp,%ebp
  801745:	83 ec 04             	sub    $0x4,%esp
  801748:	8b 45 08             	mov    0x8(%ebp),%eax
  80174b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80174e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	6a 00                	push   $0x0
  80175a:	50                   	push   %eax
  80175b:	6a 01                	push   $0x1
  80175d:	e8 29 fe ff ff       	call   80158b <syscall>
  801762:	83 c4 18             	add    $0x18,%esp
}
  801765:	90                   	nop
  801766:	c9                   	leave  
  801767:	c3                   	ret    

00801768 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801768:	55                   	push   %ebp
  801769:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	6a 14                	push   $0x14
  801777:	e8 0f fe ff ff       	call   80158b <syscall>
  80177c:	83 c4 18             	add    $0x18,%esp
}
  80177f:	90                   	nop
  801780:	c9                   	leave  
  801781:	c3                   	ret    

00801782 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801782:	55                   	push   %ebp
  801783:	89 e5                	mov    %esp,%ebp
  801785:	83 ec 04             	sub    $0x4,%esp
  801788:	8b 45 10             	mov    0x10(%ebp),%eax
  80178b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80178e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801791:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801795:	8b 45 08             	mov    0x8(%ebp),%eax
  801798:	6a 00                	push   $0x0
  80179a:	51                   	push   %ecx
  80179b:	52                   	push   %edx
  80179c:	ff 75 0c             	pushl  0xc(%ebp)
  80179f:	50                   	push   %eax
  8017a0:	6a 15                	push   $0x15
  8017a2:	e8 e4 fd ff ff       	call   80158b <syscall>
  8017a7:	83 c4 18             	add    $0x18,%esp
}
  8017aa:	c9                   	leave  
  8017ab:	c3                   	ret    

008017ac <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8017ac:	55                   	push   %ebp
  8017ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8017af:	8b 55 10             	mov    0x10(%ebp),%edx
  8017b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b5:	6a 00                	push   $0x0
  8017b7:	6a 00                	push   $0x0
  8017b9:	52                   	push   %edx
  8017ba:	50                   	push   %eax
  8017bb:	ff 75 08             	pushl  0x8(%ebp)
  8017be:	6a 16                	push   $0x16
  8017c0:	e8 c6 fd ff ff       	call   80158b <syscall>
  8017c5:	83 c4 18             	add    $0x18,%esp
}
  8017c8:	c9                   	leave  
  8017c9:	c3                   	ret    

008017ca <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017ca:	55                   	push   %ebp
  8017cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	52                   	push   %edx
  8017da:	50                   	push   %eax
  8017db:	6a 17                	push   $0x17
  8017dd:	e8 a9 fd ff ff       	call   80158b <syscall>
  8017e2:	83 c4 18             	add    $0x18,%esp
}
  8017e5:	c9                   	leave  
  8017e6:	c3                   	ret    

008017e7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017e7:	55                   	push   %ebp
  8017e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	52                   	push   %edx
  8017f7:	50                   	push   %eax
  8017f8:	6a 18                	push   $0x18
  8017fa:	e8 8c fd ff ff       	call   80158b <syscall>
  8017ff:	83 c4 18             	add    $0x18,%esp
}
  801802:	c9                   	leave  
  801803:	c3                   	ret    

00801804 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801804:	55                   	push   %ebp
  801805:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801807:	8b 45 08             	mov    0x8(%ebp),%eax
  80180a:	6a 00                	push   $0x0
  80180c:	ff 75 14             	pushl  0x14(%ebp)
  80180f:	ff 75 10             	pushl  0x10(%ebp)
  801812:	ff 75 0c             	pushl  0xc(%ebp)
  801815:	50                   	push   %eax
  801816:	6a 19                	push   $0x19
  801818:	e8 6e fd ff ff       	call   80158b <syscall>
  80181d:	83 c4 18             	add    $0x18,%esp
}
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801825:	8b 45 08             	mov    0x8(%ebp),%eax
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	50                   	push   %eax
  801831:	6a 1a                	push   $0x1a
  801833:	e8 53 fd ff ff       	call   80158b <syscall>
  801838:	83 c4 18             	add    $0x18,%esp
}
  80183b:	90                   	nop
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801841:	8b 45 08             	mov    0x8(%ebp),%eax
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	50                   	push   %eax
  80184d:	6a 1b                	push   $0x1b
  80184f:	e8 37 fd ff ff       	call   80158b <syscall>
  801854:	83 c4 18             	add    $0x18,%esp
}
  801857:	c9                   	leave  
  801858:	c3                   	ret    

00801859 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801859:	55                   	push   %ebp
  80185a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 05                	push   $0x5
  801868:	e8 1e fd ff ff       	call   80158b <syscall>
  80186d:	83 c4 18             	add    $0x18,%esp
}
  801870:	c9                   	leave  
  801871:	c3                   	ret    

00801872 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801872:	55                   	push   %ebp
  801873:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801875:	6a 00                	push   $0x0
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 06                	push   $0x6
  801881:	e8 05 fd ff ff       	call   80158b <syscall>
  801886:	83 c4 18             	add    $0x18,%esp
}
  801889:	c9                   	leave  
  80188a:	c3                   	ret    

0080188b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80188b:	55                   	push   %ebp
  80188c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	6a 00                	push   $0x0
  801896:	6a 00                	push   $0x0
  801898:	6a 07                	push   $0x7
  80189a:	e8 ec fc ff ff       	call   80158b <syscall>
  80189f:	83 c4 18             	add    $0x18,%esp
}
  8018a2:	c9                   	leave  
  8018a3:	c3                   	ret    

008018a4 <sys_exit_env>:


void sys_exit_env(void)
{
  8018a4:	55                   	push   %ebp
  8018a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 1c                	push   $0x1c
  8018b3:	e8 d3 fc ff ff       	call   80158b <syscall>
  8018b8:	83 c4 18             	add    $0x18,%esp
}
  8018bb:	90                   	nop
  8018bc:	c9                   	leave  
  8018bd:	c3                   	ret    

008018be <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018be:	55                   	push   %ebp
  8018bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	ff 75 10             	pushl  0x10(%ebp)
  8018c8:	ff 75 0c             	pushl  0xc(%ebp)
  8018cb:	ff 75 08             	pushl  0x8(%ebp)
  8018ce:	6a 13                	push   $0x13
  8018d0:	e8 b6 fc ff ff       	call   80158b <syscall>
  8018d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d8:	90                   	nop
}
  8018d9:	c9                   	leave  
  8018da:	c3                   	ret    

008018db <sys_rcr2>:
uint32 sys_rcr2()
{
  8018db:	55                   	push   %ebp
  8018dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	6a 00                	push   $0x0
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 1e                	push   $0x1e
  8018ea:	e8 9c fc ff ff       	call   80158b <syscall>
  8018ef:	83 c4 18             	add    $0x18,%esp
}
  8018f2:	c9                   	leave  
  8018f3:	c3                   	ret    

008018f4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018f4:	55                   	push   %ebp
  8018f5:	89 e5                	mov    %esp,%ebp
  8018f7:	83 ec 04             	sub    $0x4,%esp
  8018fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801900:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	50                   	push   %eax
  80190d:	6a 1f                	push   $0x1f
  80190f:	e8 77 fc ff ff       	call   80158b <syscall>
  801914:	83 c4 18             	add    $0x18,%esp
	return ;
  801917:	90                   	nop
}
  801918:	c9                   	leave  
  801919:	c3                   	ret    

0080191a <rsttst>:
void rsttst()
{
  80191a:	55                   	push   %ebp
  80191b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80191d:	6a 00                	push   $0x0
  80191f:	6a 00                	push   $0x0
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 21                	push   $0x21
  801929:	e8 5d fc ff ff       	call   80158b <syscall>
  80192e:	83 c4 18             	add    $0x18,%esp
	return ;
  801931:	90                   	nop
}
  801932:	c9                   	leave  
  801933:	c3                   	ret    

00801934 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801934:	55                   	push   %ebp
  801935:	89 e5                	mov    %esp,%ebp
  801937:	83 ec 04             	sub    $0x4,%esp
  80193a:	8b 45 14             	mov    0x14(%ebp),%eax
  80193d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801940:	8b 55 18             	mov    0x18(%ebp),%edx
  801943:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801947:	52                   	push   %edx
  801948:	50                   	push   %eax
  801949:	ff 75 10             	pushl  0x10(%ebp)
  80194c:	ff 75 0c             	pushl  0xc(%ebp)
  80194f:	ff 75 08             	pushl  0x8(%ebp)
  801952:	6a 20                	push   $0x20
  801954:	e8 32 fc ff ff       	call   80158b <syscall>
  801959:	83 c4 18             	add    $0x18,%esp
	return ;
  80195c:	90                   	nop
}
  80195d:	c9                   	leave  
  80195e:	c3                   	ret    

0080195f <chktst>:
void chktst(uint32 n)
{
  80195f:	55                   	push   %ebp
  801960:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801962:	6a 00                	push   $0x0
  801964:	6a 00                	push   $0x0
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	ff 75 08             	pushl  0x8(%ebp)
  80196d:	6a 22                	push   $0x22
  80196f:	e8 17 fc ff ff       	call   80158b <syscall>
  801974:	83 c4 18             	add    $0x18,%esp
	return ;
  801977:	90                   	nop
}
  801978:	c9                   	leave  
  801979:	c3                   	ret    

0080197a <inctst>:

void inctst()
{
  80197a:	55                   	push   %ebp
  80197b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80197d:	6a 00                	push   $0x0
  80197f:	6a 00                	push   $0x0
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 23                	push   $0x23
  801989:	e8 fd fb ff ff       	call   80158b <syscall>
  80198e:	83 c4 18             	add    $0x18,%esp
	return ;
  801991:	90                   	nop
}
  801992:	c9                   	leave  
  801993:	c3                   	ret    

00801994 <gettst>:
uint32 gettst()
{
  801994:	55                   	push   %ebp
  801995:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 24                	push   $0x24
  8019a3:	e8 e3 fb ff ff       	call   80158b <syscall>
  8019a8:	83 c4 18             	add    $0x18,%esp
}
  8019ab:	c9                   	leave  
  8019ac:	c3                   	ret    

008019ad <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8019ad:	55                   	push   %ebp
  8019ae:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8019b0:	6a 00                	push   $0x0
  8019b2:	6a 00                	push   $0x0
  8019b4:	6a 00                	push   $0x0
  8019b6:	6a 00                	push   $0x0
  8019b8:	6a 00                	push   $0x0
  8019ba:	6a 25                	push   $0x25
  8019bc:	e8 ca fb ff ff       	call   80158b <syscall>
  8019c1:	83 c4 18             	add    $0x18,%esp
  8019c4:	a3 e4 f0 80 00       	mov    %eax,0x80f0e4
	return uheapPlaceStrategy ;
  8019c9:	a1 e4 f0 80 00       	mov    0x80f0e4,%eax
}
  8019ce:	c9                   	leave  
  8019cf:	c3                   	ret    

008019d0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019d0:	55                   	push   %ebp
  8019d1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d6:	a3 e4 f0 80 00       	mov    %eax,0x80f0e4
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	ff 75 08             	pushl  0x8(%ebp)
  8019e6:	6a 26                	push   $0x26
  8019e8:	e8 9e fb ff ff       	call   80158b <syscall>
  8019ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f0:	90                   	nop
}
  8019f1:	c9                   	leave  
  8019f2:	c3                   	ret    

008019f3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019f3:	55                   	push   %ebp
  8019f4:	89 e5                	mov    %esp,%ebp
  8019f6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019f7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a00:	8b 45 08             	mov    0x8(%ebp),%eax
  801a03:	6a 00                	push   $0x0
  801a05:	53                   	push   %ebx
  801a06:	51                   	push   %ecx
  801a07:	52                   	push   %edx
  801a08:	50                   	push   %eax
  801a09:	6a 27                	push   $0x27
  801a0b:	e8 7b fb ff ff       	call   80158b <syscall>
  801a10:	83 c4 18             	add    $0x18,%esp
}
  801a13:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a16:	c9                   	leave  
  801a17:	c3                   	ret    

00801a18 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a18:	55                   	push   %ebp
  801a19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a1b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a21:	6a 00                	push   $0x0
  801a23:	6a 00                	push   $0x0
  801a25:	6a 00                	push   $0x0
  801a27:	52                   	push   %edx
  801a28:	50                   	push   %eax
  801a29:	6a 28                	push   $0x28
  801a2b:	e8 5b fb ff ff       	call   80158b <syscall>
  801a30:	83 c4 18             	add    $0x18,%esp
}
  801a33:	c9                   	leave  
  801a34:	c3                   	ret    

00801a35 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a35:	55                   	push   %ebp
  801a36:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a38:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a3b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a41:	6a 00                	push   $0x0
  801a43:	51                   	push   %ecx
  801a44:	ff 75 10             	pushl  0x10(%ebp)
  801a47:	52                   	push   %edx
  801a48:	50                   	push   %eax
  801a49:	6a 29                	push   $0x29
  801a4b:	e8 3b fb ff ff       	call   80158b <syscall>
  801a50:	83 c4 18             	add    $0x18,%esp
}
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    

00801a55 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a55:	55                   	push   %ebp
  801a56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	ff 75 10             	pushl  0x10(%ebp)
  801a5f:	ff 75 0c             	pushl  0xc(%ebp)
  801a62:	ff 75 08             	pushl  0x8(%ebp)
  801a65:	6a 12                	push   $0x12
  801a67:	e8 1f fb ff ff       	call   80158b <syscall>
  801a6c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a6f:	90                   	nop
}
  801a70:	c9                   	leave  
  801a71:	c3                   	ret    

00801a72 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a72:	55                   	push   %ebp
  801a73:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a75:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a78:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	52                   	push   %edx
  801a82:	50                   	push   %eax
  801a83:	6a 2a                	push   $0x2a
  801a85:	e8 01 fb ff ff       	call   80158b <syscall>
  801a8a:	83 c4 18             	add    $0x18,%esp
	return;
  801a8d:	90                   	nop
}
  801a8e:	c9                   	leave  
  801a8f:	c3                   	ret    

00801a90 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a90:	55                   	push   %ebp
  801a91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a93:	6a 00                	push   $0x0
  801a95:	6a 00                	push   $0x0
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 2b                	push   $0x2b
  801a9f:	e8 e7 fa ff ff       	call   80158b <syscall>
  801aa4:	83 c4 18             	add    $0x18,%esp
}
  801aa7:	c9                   	leave  
  801aa8:	c3                   	ret    

00801aa9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801aa9:	55                   	push   %ebp
  801aaa:	89 e5                	mov    %esp,%ebp
  801aac:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801aaf:	83 ec 04             	sub    $0x4,%esp
  801ab2:	68 e8 25 80 00       	push   $0x8025e8
  801ab7:	68 0a 01 00 00       	push   $0x10a
  801abc:	68 f8 25 80 00       	push   $0x8025f8
  801ac1:	e8 12 e9 ff ff       	call   8003d8 <_panic>

00801ac6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801ac6:	55                   	push   %ebp
  801ac7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801ac9:	6a 00                	push   $0x0
  801acb:	6a 00                	push   $0x0
  801acd:	6a 00                	push   $0x0
  801acf:	ff 75 0c             	pushl  0xc(%ebp)
  801ad2:	ff 75 08             	pushl  0x8(%ebp)
  801ad5:	6a 33                	push   $0x33
  801ad7:	e8 af fa ff ff       	call   80158b <syscall>
  801adc:	83 c4 18             	add    $0x18,%esp
	return;
  801adf:	90                   	nop
}
  801ae0:	c9                   	leave  
  801ae1:	c3                   	ret    

00801ae2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ae2:	55                   	push   %ebp
  801ae3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801ae5:	6a 00                	push   $0x0
  801ae7:	6a 00                	push   $0x0
  801ae9:	6a 00                	push   $0x0
  801aeb:	ff 75 0c             	pushl  0xc(%ebp)
  801aee:	ff 75 08             	pushl  0x8(%ebp)
  801af1:	6a 34                	push   $0x34
  801af3:	e8 93 fa ff ff       	call   80158b <syscall>
  801af8:	83 c4 18             	add    $0x18,%esp
	return ;
  801afb:	90                   	nop
}
  801afc:	c9                   	leave  
  801afd:	c3                   	ret    
  801afe:	66 90                	xchg   %ax,%ax

00801b00 <__udivdi3>:
  801b00:	55                   	push   %ebp
  801b01:	57                   	push   %edi
  801b02:	56                   	push   %esi
  801b03:	53                   	push   %ebx
  801b04:	83 ec 1c             	sub    $0x1c,%esp
  801b07:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801b0b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801b0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b13:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801b17:	89 ca                	mov    %ecx,%edx
  801b19:	89 f8                	mov    %edi,%eax
  801b1b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801b1f:	85 f6                	test   %esi,%esi
  801b21:	75 2d                	jne    801b50 <__udivdi3+0x50>
  801b23:	39 cf                	cmp    %ecx,%edi
  801b25:	77 65                	ja     801b8c <__udivdi3+0x8c>
  801b27:	89 fd                	mov    %edi,%ebp
  801b29:	85 ff                	test   %edi,%edi
  801b2b:	75 0b                	jne    801b38 <__udivdi3+0x38>
  801b2d:	b8 01 00 00 00       	mov    $0x1,%eax
  801b32:	31 d2                	xor    %edx,%edx
  801b34:	f7 f7                	div    %edi
  801b36:	89 c5                	mov    %eax,%ebp
  801b38:	31 d2                	xor    %edx,%edx
  801b3a:	89 c8                	mov    %ecx,%eax
  801b3c:	f7 f5                	div    %ebp
  801b3e:	89 c1                	mov    %eax,%ecx
  801b40:	89 d8                	mov    %ebx,%eax
  801b42:	f7 f5                	div    %ebp
  801b44:	89 cf                	mov    %ecx,%edi
  801b46:	89 fa                	mov    %edi,%edx
  801b48:	83 c4 1c             	add    $0x1c,%esp
  801b4b:	5b                   	pop    %ebx
  801b4c:	5e                   	pop    %esi
  801b4d:	5f                   	pop    %edi
  801b4e:	5d                   	pop    %ebp
  801b4f:	c3                   	ret    
  801b50:	39 ce                	cmp    %ecx,%esi
  801b52:	77 28                	ja     801b7c <__udivdi3+0x7c>
  801b54:	0f bd fe             	bsr    %esi,%edi
  801b57:	83 f7 1f             	xor    $0x1f,%edi
  801b5a:	75 40                	jne    801b9c <__udivdi3+0x9c>
  801b5c:	39 ce                	cmp    %ecx,%esi
  801b5e:	72 0a                	jb     801b6a <__udivdi3+0x6a>
  801b60:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b64:	0f 87 9e 00 00 00    	ja     801c08 <__udivdi3+0x108>
  801b6a:	b8 01 00 00 00       	mov    $0x1,%eax
  801b6f:	89 fa                	mov    %edi,%edx
  801b71:	83 c4 1c             	add    $0x1c,%esp
  801b74:	5b                   	pop    %ebx
  801b75:	5e                   	pop    %esi
  801b76:	5f                   	pop    %edi
  801b77:	5d                   	pop    %ebp
  801b78:	c3                   	ret    
  801b79:	8d 76 00             	lea    0x0(%esi),%esi
  801b7c:	31 ff                	xor    %edi,%edi
  801b7e:	31 c0                	xor    %eax,%eax
  801b80:	89 fa                	mov    %edi,%edx
  801b82:	83 c4 1c             	add    $0x1c,%esp
  801b85:	5b                   	pop    %ebx
  801b86:	5e                   	pop    %esi
  801b87:	5f                   	pop    %edi
  801b88:	5d                   	pop    %ebp
  801b89:	c3                   	ret    
  801b8a:	66 90                	xchg   %ax,%ax
  801b8c:	89 d8                	mov    %ebx,%eax
  801b8e:	f7 f7                	div    %edi
  801b90:	31 ff                	xor    %edi,%edi
  801b92:	89 fa                	mov    %edi,%edx
  801b94:	83 c4 1c             	add    $0x1c,%esp
  801b97:	5b                   	pop    %ebx
  801b98:	5e                   	pop    %esi
  801b99:	5f                   	pop    %edi
  801b9a:	5d                   	pop    %ebp
  801b9b:	c3                   	ret    
  801b9c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ba1:	89 eb                	mov    %ebp,%ebx
  801ba3:	29 fb                	sub    %edi,%ebx
  801ba5:	89 f9                	mov    %edi,%ecx
  801ba7:	d3 e6                	shl    %cl,%esi
  801ba9:	89 c5                	mov    %eax,%ebp
  801bab:	88 d9                	mov    %bl,%cl
  801bad:	d3 ed                	shr    %cl,%ebp
  801baf:	89 e9                	mov    %ebp,%ecx
  801bb1:	09 f1                	or     %esi,%ecx
  801bb3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801bb7:	89 f9                	mov    %edi,%ecx
  801bb9:	d3 e0                	shl    %cl,%eax
  801bbb:	89 c5                	mov    %eax,%ebp
  801bbd:	89 d6                	mov    %edx,%esi
  801bbf:	88 d9                	mov    %bl,%cl
  801bc1:	d3 ee                	shr    %cl,%esi
  801bc3:	89 f9                	mov    %edi,%ecx
  801bc5:	d3 e2                	shl    %cl,%edx
  801bc7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bcb:	88 d9                	mov    %bl,%cl
  801bcd:	d3 e8                	shr    %cl,%eax
  801bcf:	09 c2                	or     %eax,%edx
  801bd1:	89 d0                	mov    %edx,%eax
  801bd3:	89 f2                	mov    %esi,%edx
  801bd5:	f7 74 24 0c          	divl   0xc(%esp)
  801bd9:	89 d6                	mov    %edx,%esi
  801bdb:	89 c3                	mov    %eax,%ebx
  801bdd:	f7 e5                	mul    %ebp
  801bdf:	39 d6                	cmp    %edx,%esi
  801be1:	72 19                	jb     801bfc <__udivdi3+0xfc>
  801be3:	74 0b                	je     801bf0 <__udivdi3+0xf0>
  801be5:	89 d8                	mov    %ebx,%eax
  801be7:	31 ff                	xor    %edi,%edi
  801be9:	e9 58 ff ff ff       	jmp    801b46 <__udivdi3+0x46>
  801bee:	66 90                	xchg   %ax,%ax
  801bf0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bf4:	89 f9                	mov    %edi,%ecx
  801bf6:	d3 e2                	shl    %cl,%edx
  801bf8:	39 c2                	cmp    %eax,%edx
  801bfa:	73 e9                	jae    801be5 <__udivdi3+0xe5>
  801bfc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bff:	31 ff                	xor    %edi,%edi
  801c01:	e9 40 ff ff ff       	jmp    801b46 <__udivdi3+0x46>
  801c06:	66 90                	xchg   %ax,%ax
  801c08:	31 c0                	xor    %eax,%eax
  801c0a:	e9 37 ff ff ff       	jmp    801b46 <__udivdi3+0x46>
  801c0f:	90                   	nop

00801c10 <__umoddi3>:
  801c10:	55                   	push   %ebp
  801c11:	57                   	push   %edi
  801c12:	56                   	push   %esi
  801c13:	53                   	push   %ebx
  801c14:	83 ec 1c             	sub    $0x1c,%esp
  801c17:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801c1b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801c1f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c23:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801c27:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c2b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c2f:	89 f3                	mov    %esi,%ebx
  801c31:	89 fa                	mov    %edi,%edx
  801c33:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c37:	89 34 24             	mov    %esi,(%esp)
  801c3a:	85 c0                	test   %eax,%eax
  801c3c:	75 1a                	jne    801c58 <__umoddi3+0x48>
  801c3e:	39 f7                	cmp    %esi,%edi
  801c40:	0f 86 a2 00 00 00    	jbe    801ce8 <__umoddi3+0xd8>
  801c46:	89 c8                	mov    %ecx,%eax
  801c48:	89 f2                	mov    %esi,%edx
  801c4a:	f7 f7                	div    %edi
  801c4c:	89 d0                	mov    %edx,%eax
  801c4e:	31 d2                	xor    %edx,%edx
  801c50:	83 c4 1c             	add    $0x1c,%esp
  801c53:	5b                   	pop    %ebx
  801c54:	5e                   	pop    %esi
  801c55:	5f                   	pop    %edi
  801c56:	5d                   	pop    %ebp
  801c57:	c3                   	ret    
  801c58:	39 f0                	cmp    %esi,%eax
  801c5a:	0f 87 ac 00 00 00    	ja     801d0c <__umoddi3+0xfc>
  801c60:	0f bd e8             	bsr    %eax,%ebp
  801c63:	83 f5 1f             	xor    $0x1f,%ebp
  801c66:	0f 84 ac 00 00 00    	je     801d18 <__umoddi3+0x108>
  801c6c:	bf 20 00 00 00       	mov    $0x20,%edi
  801c71:	29 ef                	sub    %ebp,%edi
  801c73:	89 fe                	mov    %edi,%esi
  801c75:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c79:	89 e9                	mov    %ebp,%ecx
  801c7b:	d3 e0                	shl    %cl,%eax
  801c7d:	89 d7                	mov    %edx,%edi
  801c7f:	89 f1                	mov    %esi,%ecx
  801c81:	d3 ef                	shr    %cl,%edi
  801c83:	09 c7                	or     %eax,%edi
  801c85:	89 e9                	mov    %ebp,%ecx
  801c87:	d3 e2                	shl    %cl,%edx
  801c89:	89 14 24             	mov    %edx,(%esp)
  801c8c:	89 d8                	mov    %ebx,%eax
  801c8e:	d3 e0                	shl    %cl,%eax
  801c90:	89 c2                	mov    %eax,%edx
  801c92:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c96:	d3 e0                	shl    %cl,%eax
  801c98:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c9c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ca0:	89 f1                	mov    %esi,%ecx
  801ca2:	d3 e8                	shr    %cl,%eax
  801ca4:	09 d0                	or     %edx,%eax
  801ca6:	d3 eb                	shr    %cl,%ebx
  801ca8:	89 da                	mov    %ebx,%edx
  801caa:	f7 f7                	div    %edi
  801cac:	89 d3                	mov    %edx,%ebx
  801cae:	f7 24 24             	mull   (%esp)
  801cb1:	89 c6                	mov    %eax,%esi
  801cb3:	89 d1                	mov    %edx,%ecx
  801cb5:	39 d3                	cmp    %edx,%ebx
  801cb7:	0f 82 87 00 00 00    	jb     801d44 <__umoddi3+0x134>
  801cbd:	0f 84 91 00 00 00    	je     801d54 <__umoddi3+0x144>
  801cc3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801cc7:	29 f2                	sub    %esi,%edx
  801cc9:	19 cb                	sbb    %ecx,%ebx
  801ccb:	89 d8                	mov    %ebx,%eax
  801ccd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801cd1:	d3 e0                	shl    %cl,%eax
  801cd3:	89 e9                	mov    %ebp,%ecx
  801cd5:	d3 ea                	shr    %cl,%edx
  801cd7:	09 d0                	or     %edx,%eax
  801cd9:	89 e9                	mov    %ebp,%ecx
  801cdb:	d3 eb                	shr    %cl,%ebx
  801cdd:	89 da                	mov    %ebx,%edx
  801cdf:	83 c4 1c             	add    $0x1c,%esp
  801ce2:	5b                   	pop    %ebx
  801ce3:	5e                   	pop    %esi
  801ce4:	5f                   	pop    %edi
  801ce5:	5d                   	pop    %ebp
  801ce6:	c3                   	ret    
  801ce7:	90                   	nop
  801ce8:	89 fd                	mov    %edi,%ebp
  801cea:	85 ff                	test   %edi,%edi
  801cec:	75 0b                	jne    801cf9 <__umoddi3+0xe9>
  801cee:	b8 01 00 00 00       	mov    $0x1,%eax
  801cf3:	31 d2                	xor    %edx,%edx
  801cf5:	f7 f7                	div    %edi
  801cf7:	89 c5                	mov    %eax,%ebp
  801cf9:	89 f0                	mov    %esi,%eax
  801cfb:	31 d2                	xor    %edx,%edx
  801cfd:	f7 f5                	div    %ebp
  801cff:	89 c8                	mov    %ecx,%eax
  801d01:	f7 f5                	div    %ebp
  801d03:	89 d0                	mov    %edx,%eax
  801d05:	e9 44 ff ff ff       	jmp    801c4e <__umoddi3+0x3e>
  801d0a:	66 90                	xchg   %ax,%ax
  801d0c:	89 c8                	mov    %ecx,%eax
  801d0e:	89 f2                	mov    %esi,%edx
  801d10:	83 c4 1c             	add    $0x1c,%esp
  801d13:	5b                   	pop    %ebx
  801d14:	5e                   	pop    %esi
  801d15:	5f                   	pop    %edi
  801d16:	5d                   	pop    %ebp
  801d17:	c3                   	ret    
  801d18:	3b 04 24             	cmp    (%esp),%eax
  801d1b:	72 06                	jb     801d23 <__umoddi3+0x113>
  801d1d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801d21:	77 0f                	ja     801d32 <__umoddi3+0x122>
  801d23:	89 f2                	mov    %esi,%edx
  801d25:	29 f9                	sub    %edi,%ecx
  801d27:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d2b:	89 14 24             	mov    %edx,(%esp)
  801d2e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d32:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d36:	8b 14 24             	mov    (%esp),%edx
  801d39:	83 c4 1c             	add    $0x1c,%esp
  801d3c:	5b                   	pop    %ebx
  801d3d:	5e                   	pop    %esi
  801d3e:	5f                   	pop    %edi
  801d3f:	5d                   	pop    %ebp
  801d40:	c3                   	ret    
  801d41:	8d 76 00             	lea    0x0(%esi),%esi
  801d44:	2b 04 24             	sub    (%esp),%eax
  801d47:	19 fa                	sbb    %edi,%edx
  801d49:	89 d1                	mov    %edx,%ecx
  801d4b:	89 c6                	mov    %eax,%esi
  801d4d:	e9 71 ff ff ff       	jmp    801cc3 <__umoddi3+0xb3>
  801d52:	66 90                	xchg   %ax,%ax
  801d54:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d58:	72 ea                	jb     801d44 <__umoddi3+0x134>
  801d5a:	89 d9                	mov    %ebx,%ecx
  801d5c:	e9 62 ff ff ff       	jmp    801cc3 <__umoddi3+0xb3>
