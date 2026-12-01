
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
  800056:	e8 be 19 00 00       	call   801a19 <sys_check_WS_list>
  80005b:	83 c4 10             	add    $0x10,%esp
  80005e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("INITIAL PAGE WS entry checking failed! Review size of the WS!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800061:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  800065:	74 14                	je     80007b <_main+0x43>
  800067:	83 ec 04             	sub    $0x4,%esp
  80006a:	68 60 1d 80 00       	push   $0x801d60
  80006f:	6a 22                	push   $0x22
  800071:	68 d4 1d 80 00       	push   $0x801dd4
  800076:	e8 41 03 00 00       	call   8003bc <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	int freePages = sys_calculate_free_frames();
  80007b:	e8 0e 16 00 00       	call   80168e <sys_calculate_free_frames>
  800080:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800083:	e8 51 16 00 00       	call   8016d9 <sys_pf_calculate_allocated_pages>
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
  8000e1:	e8 33 19 00 00       	call   801a19 <sys_check_WS_list>
  8000e6:	83 c4 10             	add    $0x10,%esp
  8000e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("Page FIFO algo failed.. trace it by printing WS before and after page fault");
  8000ec:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  8000f0:	74 14                	je     800106 <_main+0xce>
  8000f2:	83 ec 04             	sub    $0x4,%esp
  8000f5:	68 f8 1d 80 00       	push   $0x801df8
  8000fa:	6a 41                	push   $0x41
  8000fc:	68 d4 1d 80 00       	push   $0x801dd4
  800101:	e8 b6 02 00 00       	call   8003bc <_panic>
	}
	{
		if (garbage4 != *__ptr__) panic("test failed!");
  800106:	a1 00 30 80 00       	mov    0x803000,%eax
  80010b:	8a 00                	mov    (%eax),%al
  80010d:	3a 45 f7             	cmp    -0x9(%ebp),%al
  800110:	74 14                	je     800126 <_main+0xee>
  800112:	83 ec 04             	sub    $0x4,%esp
  800115:	68 44 1e 80 00       	push   $0x801e44
  80011a:	6a 44                	push   $0x44
  80011c:	68 d4 1d 80 00       	push   $0x801dd4
  800121:	e8 96 02 00 00       	call   8003bc <_panic>
		if (garbage5 != *__ptr__2) panic("test failed!");
  800126:	a1 04 30 80 00       	mov    0x803004,%eax
  80012b:	8a 00                	mov    (%eax),%al
  80012d:	3a 45 f6             	cmp    -0xa(%ebp),%al
  800130:	74 14                	je     800146 <_main+0x10e>
  800132:	83 ec 04             	sub    $0x4,%esp
  800135:	68 44 1e 80 00       	push   $0x801e44
  80013a:	6a 45                	push   $0x45
  80013c:	68 d4 1d 80 00       	push   $0x801dd4
  800141:	e8 76 02 00 00       	call   8003bc <_panic>
	}
	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [FIFO 1] is completed successfully\n");
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	68 54 1e 80 00       	push   $0x801e54
  80014e:	6a 0a                	push   $0xa
  800150:	e8 62 05 00 00       	call   8006b7 <cprintf_colored>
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
  800167:	e8 ea 16 00 00       	call   801856 <sys_getenvindex>
  80016c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80016f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800172:	89 d0                	mov    %edx,%eax
  800174:	c1 e0 03             	shl    $0x3,%eax
  800177:	01 d0                	add    %edx,%eax
  800179:	c1 e0 07             	shl    $0x7,%eax
  80017c:	01 d0                	add    %edx,%eax
  80017e:	c1 e0 02             	shl    $0x2,%eax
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
  8001cc:	0f 84 b8 01 00 00    	je     80038a <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001d8:	bb e0 1f 80 00       	mov    $0x801fe0,%ebx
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
  800210:	e8 41 18 00 00       	call   801a56 <sys_utilities>
  800215:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800218:	e8 c1 13 00 00       	call   8015de <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80021d:	83 ec 0c             	sub    $0xc,%esp
  800220:	68 bc 1e 80 00       	push   $0x801ebc
  800225:	e8 60 04 00 00       	call   80068a <cprintf>
  80022a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80022d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800230:	85 c0                	test   %eax,%eax
  800232:	74 58                	je     80028c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800234:	e8 3b 18 00 00       	call   801a74 <sys_get_optimal_num_faults>
  800239:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80023c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800242:	bb 44 20 80 00       	mov    $0x802044,%ebx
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
  80026f:	e8 e2 17 00 00       	call   801a56 <sys_utilities>
  800274:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	ff 75 dc             	pushl  -0x24(%ebp)
  80027d:	68 e4 1e 80 00       	push   $0x801ee4
  800282:	e8 03 04 00 00       	call   80068a <cprintf>
  800287:	83 c4 10             	add    $0x10,%esp
  80028a:	eb 59                	jmp    8002e5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80028c:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800291:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800297:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80029c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002a2:	83 ec 04             	sub    $0x4,%esp
  8002a5:	52                   	push   %edx
  8002a6:	50                   	push   %eax
  8002a7:	68 08 1f 80 00       	push   $0x801f08
  8002ac:	e8 d9 03 00 00       	call   80068a <cprintf>
  8002b1:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002b4:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002b9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8002bf:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002c4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002ca:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002cf:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002d5:	51                   	push   %ecx
  8002d6:	52                   	push   %edx
  8002d7:	50                   	push   %eax
  8002d8:	68 30 1f 80 00       	push   $0x801f30
  8002dd:	e8 a8 03 00 00       	call   80068a <cprintf>
  8002e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002e5:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002ea:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002f0:	83 ec 08             	sub    $0x8,%esp
  8002f3:	50                   	push   %eax
  8002f4:	68 88 1f 80 00       	push   $0x801f88
  8002f9:	e8 8c 03 00 00       	call   80068a <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800301:	83 ec 0c             	sub    $0xc,%esp
  800304:	68 9c 1f 80 00       	push   $0x801f9c
  800309:	e8 7c 03 00 00       	call   80068a <cprintf>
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
  800333:	68 b3 1f 80 00       	push   $0x801fb3
  800338:	e8 4d 03 00 00       	call   80068a <cprintf>
  80033d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800340:	ff 45 e4             	incl   -0x1c(%ebp)
  800343:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800347:	7e d1                	jle    80031a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800349:	83 ec 0c             	sub    $0xc,%esp
  80034c:	68 c2 1f 80 00       	push   $0x801fc2
  800351:	e8 34 03 00 00       	call   80068a <cprintf>
  800356:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800359:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80035e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800364:	83 ec 08             	sub    $0x8,%esp
  800367:	50                   	push   %eax
  800368:	68 c6 1f 80 00       	push   $0x801fc6
  80036d:	e8 18 03 00 00       	call   80068a <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800375:	83 ec 0c             	sub    $0xc,%esp
  800378:	68 bc 1e 80 00       	push   $0x801ebc
  80037d:	e8 08 03 00 00       	call   80068a <cprintf>
  800382:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800385:	e8 6e 12 00 00       	call   8015f8 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80038a:	e8 1f 00 00 00       	call   8003ae <exit>
}
  80038f:	90                   	nop
  800390:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800393:	5b                   	pop    %ebx
  800394:	5e                   	pop    %esi
  800395:	5f                   	pop    %edi
  800396:	5d                   	pop    %ebp
  800397:	c3                   	ret    

00800398 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800398:	55                   	push   %ebp
  800399:	89 e5                	mov    %esp,%ebp
  80039b:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80039e:	83 ec 0c             	sub    $0xc,%esp
  8003a1:	6a 00                	push   $0x0
  8003a3:	e8 7a 14 00 00       	call   801822 <sys_destroy_env>
  8003a8:	83 c4 10             	add    $0x10,%esp
}
  8003ab:	90                   	nop
  8003ac:	c9                   	leave  
  8003ad:	c3                   	ret    

008003ae <exit>:

void
exit(void)
{
  8003ae:	55                   	push   %ebp
  8003af:	89 e5                	mov    %esp,%ebp
  8003b1:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003b4:	e8 cf 14 00 00       	call   801888 <sys_exit_env>
}
  8003b9:	90                   	nop
  8003ba:	c9                   	leave  
  8003bb:	c3                   	ret    

008003bc <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003bc:	55                   	push   %ebp
  8003bd:	89 e5                	mov    %esp,%ebp
  8003bf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003c2:	8d 45 10             	lea    0x10(%ebp),%eax
  8003c5:	83 c0 04             	add    $0x4,%eax
  8003c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003cb:	a1 28 f2 a0 00       	mov    0xa0f228,%eax
  8003d0:	85 c0                	test   %eax,%eax
  8003d2:	74 16                	je     8003ea <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003d4:	a1 28 f2 a0 00       	mov    0xa0f228,%eax
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	50                   	push   %eax
  8003dd:	68 a8 20 80 00       	push   $0x8020a8
  8003e2:	e8 a3 02 00 00       	call   80068a <cprintf>
  8003e7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003ea:	a1 90 30 80 00       	mov    0x803090,%eax
  8003ef:	83 ec 0c             	sub    $0xc,%esp
  8003f2:	ff 75 0c             	pushl  0xc(%ebp)
  8003f5:	ff 75 08             	pushl  0x8(%ebp)
  8003f8:	50                   	push   %eax
  8003f9:	68 b0 20 80 00       	push   $0x8020b0
  8003fe:	6a 74                	push   $0x74
  800400:	e8 b2 02 00 00       	call   8006b7 <cprintf_colored>
  800405:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800408:	8b 45 10             	mov    0x10(%ebp),%eax
  80040b:	83 ec 08             	sub    $0x8,%esp
  80040e:	ff 75 f4             	pushl  -0xc(%ebp)
  800411:	50                   	push   %eax
  800412:	e8 04 02 00 00       	call   80061b <vcprintf>
  800417:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	6a 00                	push   $0x0
  80041f:	68 d8 20 80 00       	push   $0x8020d8
  800424:	e8 f2 01 00 00       	call   80061b <vcprintf>
  800429:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80042c:	e8 7d ff ff ff       	call   8003ae <exit>

	// should not return here
	while (1) ;
  800431:	eb fe                	jmp    800431 <_panic+0x75>

00800433 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800433:	55                   	push   %ebp
  800434:	89 e5                	mov    %esp,%ebp
  800436:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800439:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80043e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800444:	8b 45 0c             	mov    0xc(%ebp),%eax
  800447:	39 c2                	cmp    %eax,%edx
  800449:	74 14                	je     80045f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80044b:	83 ec 04             	sub    $0x4,%esp
  80044e:	68 dc 20 80 00       	push   $0x8020dc
  800453:	6a 26                	push   $0x26
  800455:	68 28 21 80 00       	push   $0x802128
  80045a:	e8 5d ff ff ff       	call   8003bc <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80045f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800466:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80046d:	e9 c5 00 00 00       	jmp    800537 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800472:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800475:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047c:	8b 45 08             	mov    0x8(%ebp),%eax
  80047f:	01 d0                	add    %edx,%eax
  800481:	8b 00                	mov    (%eax),%eax
  800483:	85 c0                	test   %eax,%eax
  800485:	75 08                	jne    80048f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800487:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80048a:	e9 a5 00 00 00       	jmp    800534 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80048f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800496:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80049d:	eb 69                	jmp    800508 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80049f:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004a4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004aa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004ad:	89 d0                	mov    %edx,%eax
  8004af:	01 c0                	add    %eax,%eax
  8004b1:	01 d0                	add    %edx,%eax
  8004b3:	c1 e0 03             	shl    $0x3,%eax
  8004b6:	01 c8                	add    %ecx,%eax
  8004b8:	8a 40 04             	mov    0x4(%eax),%al
  8004bb:	84 c0                	test   %al,%al
  8004bd:	75 46                	jne    800505 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004bf:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004c4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004ca:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004cd:	89 d0                	mov    %edx,%eax
  8004cf:	01 c0                	add    %eax,%eax
  8004d1:	01 d0                	add    %edx,%eax
  8004d3:	c1 e0 03             	shl    $0x3,%eax
  8004d6:	01 c8                	add    %ecx,%eax
  8004d8:	8b 00                	mov    (%eax),%eax
  8004da:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004dd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004e0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004e5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004ea:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f4:	01 c8                	add    %ecx,%eax
  8004f6:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004f8:	39 c2                	cmp    %eax,%edx
  8004fa:	75 09                	jne    800505 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004fc:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800503:	eb 15                	jmp    80051a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800505:	ff 45 e8             	incl   -0x18(%ebp)
  800508:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80050d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800513:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800516:	39 c2                	cmp    %eax,%edx
  800518:	77 85                	ja     80049f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80051a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80051e:	75 14                	jne    800534 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800520:	83 ec 04             	sub    $0x4,%esp
  800523:	68 34 21 80 00       	push   $0x802134
  800528:	6a 3a                	push   $0x3a
  80052a:	68 28 21 80 00       	push   $0x802128
  80052f:	e8 88 fe ff ff       	call   8003bc <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800534:	ff 45 f0             	incl   -0x10(%ebp)
  800537:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80053a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80053d:	0f 8c 2f ff ff ff    	jl     800472 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800543:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80054a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800551:	eb 26                	jmp    800579 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800553:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800558:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80055e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800561:	89 d0                	mov    %edx,%eax
  800563:	01 c0                	add    %eax,%eax
  800565:	01 d0                	add    %edx,%eax
  800567:	c1 e0 03             	shl    $0x3,%eax
  80056a:	01 c8                	add    %ecx,%eax
  80056c:	8a 40 04             	mov    0x4(%eax),%al
  80056f:	3c 01                	cmp    $0x1,%al
  800571:	75 03                	jne    800576 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800573:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800576:	ff 45 e0             	incl   -0x20(%ebp)
  800579:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80057e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800584:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800587:	39 c2                	cmp    %eax,%edx
  800589:	77 c8                	ja     800553 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80058b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80058e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800591:	74 14                	je     8005a7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800593:	83 ec 04             	sub    $0x4,%esp
  800596:	68 88 21 80 00       	push   $0x802188
  80059b:	6a 44                	push   $0x44
  80059d:	68 28 21 80 00       	push   $0x802128
  8005a2:	e8 15 fe ff ff       	call   8003bc <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005a7:	90                   	nop
  8005a8:	c9                   	leave  
  8005a9:	c3                   	ret    

008005aa <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005aa:	55                   	push   %ebp
  8005ab:	89 e5                	mov    %esp,%ebp
  8005ad:	53                   	push   %ebx
  8005ae:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b4:	8b 00                	mov    (%eax),%eax
  8005b6:	8d 48 01             	lea    0x1(%eax),%ecx
  8005b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005bc:	89 0a                	mov    %ecx,(%edx)
  8005be:	8b 55 08             	mov    0x8(%ebp),%edx
  8005c1:	88 d1                	mov    %dl,%cl
  8005c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005c6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005cd:	8b 00                	mov    (%eax),%eax
  8005cf:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005d4:	75 30                	jne    800606 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005d6:	8b 15 2c f2 a0 00    	mov    0xa0f22c,%edx
  8005dc:	a0 c0 30 80 00       	mov    0x8030c0,%al
  8005e1:	0f b6 c0             	movzbl %al,%eax
  8005e4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005e7:	8b 09                	mov    (%ecx),%ecx
  8005e9:	89 cb                	mov    %ecx,%ebx
  8005eb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005ee:	83 c1 08             	add    $0x8,%ecx
  8005f1:	52                   	push   %edx
  8005f2:	50                   	push   %eax
  8005f3:	53                   	push   %ebx
  8005f4:	51                   	push   %ecx
  8005f5:	e8 a0 0f 00 00       	call   80159a <sys_cputs>
  8005fa:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800600:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800606:	8b 45 0c             	mov    0xc(%ebp),%eax
  800609:	8b 40 04             	mov    0x4(%eax),%eax
  80060c:	8d 50 01             	lea    0x1(%eax),%edx
  80060f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800612:	89 50 04             	mov    %edx,0x4(%eax)
}
  800615:	90                   	nop
  800616:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800619:	c9                   	leave  
  80061a:	c3                   	ret    

0080061b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80061b:	55                   	push   %ebp
  80061c:	89 e5                	mov    %esp,%ebp
  80061e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800624:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80062b:	00 00 00 
	b.cnt = 0;
  80062e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800635:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800638:	ff 75 0c             	pushl  0xc(%ebp)
  80063b:	ff 75 08             	pushl  0x8(%ebp)
  80063e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800644:	50                   	push   %eax
  800645:	68 aa 05 80 00       	push   $0x8005aa
  80064a:	e8 5a 02 00 00       	call   8008a9 <vprintfmt>
  80064f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800652:	8b 15 2c f2 a0 00    	mov    0xa0f22c,%edx
  800658:	a0 c0 30 80 00       	mov    0x8030c0,%al
  80065d:	0f b6 c0             	movzbl %al,%eax
  800660:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800666:	52                   	push   %edx
  800667:	50                   	push   %eax
  800668:	51                   	push   %ecx
  800669:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80066f:	83 c0 08             	add    $0x8,%eax
  800672:	50                   	push   %eax
  800673:	e8 22 0f 00 00       	call   80159a <sys_cputs>
  800678:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80067b:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
	return b.cnt;
  800682:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800688:	c9                   	leave  
  800689:	c3                   	ret    

0080068a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80068a:	55                   	push   %ebp
  80068b:	89 e5                	mov    %esp,%ebp
  80068d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800690:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	va_start(ap, fmt);
  800697:	8d 45 0c             	lea    0xc(%ebp),%eax
  80069a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80069d:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a0:	83 ec 08             	sub    $0x8,%esp
  8006a3:	ff 75 f4             	pushl  -0xc(%ebp)
  8006a6:	50                   	push   %eax
  8006a7:	e8 6f ff ff ff       	call   80061b <vcprintf>
  8006ac:	83 c4 10             	add    $0x10,%esp
  8006af:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006b5:	c9                   	leave  
  8006b6:	c3                   	ret    

008006b7 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006b7:	55                   	push   %ebp
  8006b8:	89 e5                	mov    %esp,%ebp
  8006ba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006bd:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c7:	c1 e0 08             	shl    $0x8,%eax
  8006ca:	a3 2c f2 a0 00       	mov    %eax,0xa0f22c
	va_start(ap, fmt);
  8006cf:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006d2:	83 c0 04             	add    $0x4,%eax
  8006d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006db:	83 ec 08             	sub    $0x8,%esp
  8006de:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e1:	50                   	push   %eax
  8006e2:	e8 34 ff ff ff       	call   80061b <vcprintf>
  8006e7:	83 c4 10             	add    $0x10,%esp
  8006ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006ed:	c7 05 2c f2 a0 00 00 	movl   $0x700,0xa0f22c
  8006f4:	07 00 00 

	return cnt;
  8006f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006fa:	c9                   	leave  
  8006fb:	c3                   	ret    

008006fc <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006fc:	55                   	push   %ebp
  8006fd:	89 e5                	mov    %esp,%ebp
  8006ff:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800702:	e8 d7 0e 00 00       	call   8015de <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800707:	8d 45 0c             	lea    0xc(%ebp),%eax
  80070a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80070d:	8b 45 08             	mov    0x8(%ebp),%eax
  800710:	83 ec 08             	sub    $0x8,%esp
  800713:	ff 75 f4             	pushl  -0xc(%ebp)
  800716:	50                   	push   %eax
  800717:	e8 ff fe ff ff       	call   80061b <vcprintf>
  80071c:	83 c4 10             	add    $0x10,%esp
  80071f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800722:	e8 d1 0e 00 00       	call   8015f8 <sys_unlock_cons>
	return cnt;
  800727:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80072a:	c9                   	leave  
  80072b:	c3                   	ret    

0080072c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80072c:	55                   	push   %ebp
  80072d:	89 e5                	mov    %esp,%ebp
  80072f:	53                   	push   %ebx
  800730:	83 ec 14             	sub    $0x14,%esp
  800733:	8b 45 10             	mov    0x10(%ebp),%eax
  800736:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800739:	8b 45 14             	mov    0x14(%ebp),%eax
  80073c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80073f:	8b 45 18             	mov    0x18(%ebp),%eax
  800742:	ba 00 00 00 00       	mov    $0x0,%edx
  800747:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80074a:	77 55                	ja     8007a1 <printnum+0x75>
  80074c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80074f:	72 05                	jb     800756 <printnum+0x2a>
  800751:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800754:	77 4b                	ja     8007a1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800756:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800759:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80075c:	8b 45 18             	mov    0x18(%ebp),%eax
  80075f:	ba 00 00 00 00       	mov    $0x0,%edx
  800764:	52                   	push   %edx
  800765:	50                   	push   %eax
  800766:	ff 75 f4             	pushl  -0xc(%ebp)
  800769:	ff 75 f0             	pushl  -0x10(%ebp)
  80076c:	e8 73 13 00 00       	call   801ae4 <__udivdi3>
  800771:	83 c4 10             	add    $0x10,%esp
  800774:	83 ec 04             	sub    $0x4,%esp
  800777:	ff 75 20             	pushl  0x20(%ebp)
  80077a:	53                   	push   %ebx
  80077b:	ff 75 18             	pushl  0x18(%ebp)
  80077e:	52                   	push   %edx
  80077f:	50                   	push   %eax
  800780:	ff 75 0c             	pushl  0xc(%ebp)
  800783:	ff 75 08             	pushl  0x8(%ebp)
  800786:	e8 a1 ff ff ff       	call   80072c <printnum>
  80078b:	83 c4 20             	add    $0x20,%esp
  80078e:	eb 1a                	jmp    8007aa <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800790:	83 ec 08             	sub    $0x8,%esp
  800793:	ff 75 0c             	pushl  0xc(%ebp)
  800796:	ff 75 20             	pushl  0x20(%ebp)
  800799:	8b 45 08             	mov    0x8(%ebp),%eax
  80079c:	ff d0                	call   *%eax
  80079e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007a1:	ff 4d 1c             	decl   0x1c(%ebp)
  8007a4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007a8:	7f e6                	jg     800790 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007aa:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007ad:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007b8:	53                   	push   %ebx
  8007b9:	51                   	push   %ecx
  8007ba:	52                   	push   %edx
  8007bb:	50                   	push   %eax
  8007bc:	e8 33 14 00 00       	call   801bf4 <__umoddi3>
  8007c1:	83 c4 10             	add    $0x10,%esp
  8007c4:	05 f4 23 80 00       	add    $0x8023f4,%eax
  8007c9:	8a 00                	mov    (%eax),%al
  8007cb:	0f be c0             	movsbl %al,%eax
  8007ce:	83 ec 08             	sub    $0x8,%esp
  8007d1:	ff 75 0c             	pushl  0xc(%ebp)
  8007d4:	50                   	push   %eax
  8007d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d8:	ff d0                	call   *%eax
  8007da:	83 c4 10             	add    $0x10,%esp
}
  8007dd:	90                   	nop
  8007de:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007e1:	c9                   	leave  
  8007e2:	c3                   	ret    

008007e3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007e3:	55                   	push   %ebp
  8007e4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007e6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007ea:	7e 1c                	jle    800808 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ef:	8b 00                	mov    (%eax),%eax
  8007f1:	8d 50 08             	lea    0x8(%eax),%edx
  8007f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f7:	89 10                	mov    %edx,(%eax)
  8007f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fc:	8b 00                	mov    (%eax),%eax
  8007fe:	83 e8 08             	sub    $0x8,%eax
  800801:	8b 50 04             	mov    0x4(%eax),%edx
  800804:	8b 00                	mov    (%eax),%eax
  800806:	eb 40                	jmp    800848 <getuint+0x65>
	else if (lflag)
  800808:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80080c:	74 1e                	je     80082c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	8b 00                	mov    (%eax),%eax
  800813:	8d 50 04             	lea    0x4(%eax),%edx
  800816:	8b 45 08             	mov    0x8(%ebp),%eax
  800819:	89 10                	mov    %edx,(%eax)
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	8b 00                	mov    (%eax),%eax
  800820:	83 e8 04             	sub    $0x4,%eax
  800823:	8b 00                	mov    (%eax),%eax
  800825:	ba 00 00 00 00       	mov    $0x0,%edx
  80082a:	eb 1c                	jmp    800848 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80082c:	8b 45 08             	mov    0x8(%ebp),%eax
  80082f:	8b 00                	mov    (%eax),%eax
  800831:	8d 50 04             	lea    0x4(%eax),%edx
  800834:	8b 45 08             	mov    0x8(%ebp),%eax
  800837:	89 10                	mov    %edx,(%eax)
  800839:	8b 45 08             	mov    0x8(%ebp),%eax
  80083c:	8b 00                	mov    (%eax),%eax
  80083e:	83 e8 04             	sub    $0x4,%eax
  800841:	8b 00                	mov    (%eax),%eax
  800843:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800848:	5d                   	pop    %ebp
  800849:	c3                   	ret    

0080084a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80084a:	55                   	push   %ebp
  80084b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80084d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800851:	7e 1c                	jle    80086f <getint+0x25>
		return va_arg(*ap, long long);
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	8b 00                	mov    (%eax),%eax
  800858:	8d 50 08             	lea    0x8(%eax),%edx
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	89 10                	mov    %edx,(%eax)
  800860:	8b 45 08             	mov    0x8(%ebp),%eax
  800863:	8b 00                	mov    (%eax),%eax
  800865:	83 e8 08             	sub    $0x8,%eax
  800868:	8b 50 04             	mov    0x4(%eax),%edx
  80086b:	8b 00                	mov    (%eax),%eax
  80086d:	eb 38                	jmp    8008a7 <getint+0x5d>
	else if (lflag)
  80086f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800873:	74 1a                	je     80088f <getint+0x45>
		return va_arg(*ap, long);
  800875:	8b 45 08             	mov    0x8(%ebp),%eax
  800878:	8b 00                	mov    (%eax),%eax
  80087a:	8d 50 04             	lea    0x4(%eax),%edx
  80087d:	8b 45 08             	mov    0x8(%ebp),%eax
  800880:	89 10                	mov    %edx,(%eax)
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	8b 00                	mov    (%eax),%eax
  800887:	83 e8 04             	sub    $0x4,%eax
  80088a:	8b 00                	mov    (%eax),%eax
  80088c:	99                   	cltd   
  80088d:	eb 18                	jmp    8008a7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80088f:	8b 45 08             	mov    0x8(%ebp),%eax
  800892:	8b 00                	mov    (%eax),%eax
  800894:	8d 50 04             	lea    0x4(%eax),%edx
  800897:	8b 45 08             	mov    0x8(%ebp),%eax
  80089a:	89 10                	mov    %edx,(%eax)
  80089c:	8b 45 08             	mov    0x8(%ebp),%eax
  80089f:	8b 00                	mov    (%eax),%eax
  8008a1:	83 e8 04             	sub    $0x4,%eax
  8008a4:	8b 00                	mov    (%eax),%eax
  8008a6:	99                   	cltd   
}
  8008a7:	5d                   	pop    %ebp
  8008a8:	c3                   	ret    

008008a9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008a9:	55                   	push   %ebp
  8008aa:	89 e5                	mov    %esp,%ebp
  8008ac:	56                   	push   %esi
  8008ad:	53                   	push   %ebx
  8008ae:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008b1:	eb 17                	jmp    8008ca <vprintfmt+0x21>
			if (ch == '\0')
  8008b3:	85 db                	test   %ebx,%ebx
  8008b5:	0f 84 c1 03 00 00    	je     800c7c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008bb:	83 ec 08             	sub    $0x8,%esp
  8008be:	ff 75 0c             	pushl  0xc(%ebp)
  8008c1:	53                   	push   %ebx
  8008c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c5:	ff d0                	call   *%eax
  8008c7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8008cd:	8d 50 01             	lea    0x1(%eax),%edx
  8008d0:	89 55 10             	mov    %edx,0x10(%ebp)
  8008d3:	8a 00                	mov    (%eax),%al
  8008d5:	0f b6 d8             	movzbl %al,%ebx
  8008d8:	83 fb 25             	cmp    $0x25,%ebx
  8008db:	75 d6                	jne    8008b3 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008dd:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008e1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008e8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008ef:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008f6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008fd:	8b 45 10             	mov    0x10(%ebp),%eax
  800900:	8d 50 01             	lea    0x1(%eax),%edx
  800903:	89 55 10             	mov    %edx,0x10(%ebp)
  800906:	8a 00                	mov    (%eax),%al
  800908:	0f b6 d8             	movzbl %al,%ebx
  80090b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80090e:	83 f8 5b             	cmp    $0x5b,%eax
  800911:	0f 87 3d 03 00 00    	ja     800c54 <vprintfmt+0x3ab>
  800917:	8b 04 85 18 24 80 00 	mov    0x802418(,%eax,4),%eax
  80091e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800920:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800924:	eb d7                	jmp    8008fd <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800926:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80092a:	eb d1                	jmp    8008fd <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80092c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800933:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800936:	89 d0                	mov    %edx,%eax
  800938:	c1 e0 02             	shl    $0x2,%eax
  80093b:	01 d0                	add    %edx,%eax
  80093d:	01 c0                	add    %eax,%eax
  80093f:	01 d8                	add    %ebx,%eax
  800941:	83 e8 30             	sub    $0x30,%eax
  800944:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800947:	8b 45 10             	mov    0x10(%ebp),%eax
  80094a:	8a 00                	mov    (%eax),%al
  80094c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80094f:	83 fb 2f             	cmp    $0x2f,%ebx
  800952:	7e 3e                	jle    800992 <vprintfmt+0xe9>
  800954:	83 fb 39             	cmp    $0x39,%ebx
  800957:	7f 39                	jg     800992 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800959:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80095c:	eb d5                	jmp    800933 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80095e:	8b 45 14             	mov    0x14(%ebp),%eax
  800961:	83 c0 04             	add    $0x4,%eax
  800964:	89 45 14             	mov    %eax,0x14(%ebp)
  800967:	8b 45 14             	mov    0x14(%ebp),%eax
  80096a:	83 e8 04             	sub    $0x4,%eax
  80096d:	8b 00                	mov    (%eax),%eax
  80096f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800972:	eb 1f                	jmp    800993 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800974:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800978:	79 83                	jns    8008fd <vprintfmt+0x54>
				width = 0;
  80097a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800981:	e9 77 ff ff ff       	jmp    8008fd <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800986:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80098d:	e9 6b ff ff ff       	jmp    8008fd <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800992:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800993:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800997:	0f 89 60 ff ff ff    	jns    8008fd <vprintfmt+0x54>
				width = precision, precision = -1;
  80099d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009a0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009a3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009aa:	e9 4e ff ff ff       	jmp    8008fd <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009af:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009b2:	e9 46 ff ff ff       	jmp    8008fd <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ba:	83 c0 04             	add    $0x4,%eax
  8009bd:	89 45 14             	mov    %eax,0x14(%ebp)
  8009c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c3:	83 e8 04             	sub    $0x4,%eax
  8009c6:	8b 00                	mov    (%eax),%eax
  8009c8:	83 ec 08             	sub    $0x8,%esp
  8009cb:	ff 75 0c             	pushl  0xc(%ebp)
  8009ce:	50                   	push   %eax
  8009cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d2:	ff d0                	call   *%eax
  8009d4:	83 c4 10             	add    $0x10,%esp
			break;
  8009d7:	e9 9b 02 00 00       	jmp    800c77 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009df:	83 c0 04             	add    $0x4,%eax
  8009e2:	89 45 14             	mov    %eax,0x14(%ebp)
  8009e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e8:	83 e8 04             	sub    $0x4,%eax
  8009eb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009ed:	85 db                	test   %ebx,%ebx
  8009ef:	79 02                	jns    8009f3 <vprintfmt+0x14a>
				err = -err;
  8009f1:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009f3:	83 fb 64             	cmp    $0x64,%ebx
  8009f6:	7f 0b                	jg     800a03 <vprintfmt+0x15a>
  8009f8:	8b 34 9d 60 22 80 00 	mov    0x802260(,%ebx,4),%esi
  8009ff:	85 f6                	test   %esi,%esi
  800a01:	75 19                	jne    800a1c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a03:	53                   	push   %ebx
  800a04:	68 05 24 80 00       	push   $0x802405
  800a09:	ff 75 0c             	pushl  0xc(%ebp)
  800a0c:	ff 75 08             	pushl  0x8(%ebp)
  800a0f:	e8 70 02 00 00       	call   800c84 <printfmt>
  800a14:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a17:	e9 5b 02 00 00       	jmp    800c77 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a1c:	56                   	push   %esi
  800a1d:	68 0e 24 80 00       	push   $0x80240e
  800a22:	ff 75 0c             	pushl  0xc(%ebp)
  800a25:	ff 75 08             	pushl  0x8(%ebp)
  800a28:	e8 57 02 00 00       	call   800c84 <printfmt>
  800a2d:	83 c4 10             	add    $0x10,%esp
			break;
  800a30:	e9 42 02 00 00       	jmp    800c77 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a35:	8b 45 14             	mov    0x14(%ebp),%eax
  800a38:	83 c0 04             	add    $0x4,%eax
  800a3b:	89 45 14             	mov    %eax,0x14(%ebp)
  800a3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800a41:	83 e8 04             	sub    $0x4,%eax
  800a44:	8b 30                	mov    (%eax),%esi
  800a46:	85 f6                	test   %esi,%esi
  800a48:	75 05                	jne    800a4f <vprintfmt+0x1a6>
				p = "(null)";
  800a4a:	be 11 24 80 00       	mov    $0x802411,%esi
			if (width > 0 && padc != '-')
  800a4f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a53:	7e 6d                	jle    800ac2 <vprintfmt+0x219>
  800a55:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a59:	74 67                	je     800ac2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	50                   	push   %eax
  800a62:	56                   	push   %esi
  800a63:	e8 1e 03 00 00       	call   800d86 <strnlen>
  800a68:	83 c4 10             	add    $0x10,%esp
  800a6b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a6e:	eb 16                	jmp    800a86 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a70:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a74:	83 ec 08             	sub    $0x8,%esp
  800a77:	ff 75 0c             	pushl  0xc(%ebp)
  800a7a:	50                   	push   %eax
  800a7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7e:	ff d0                	call   *%eax
  800a80:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a83:	ff 4d e4             	decl   -0x1c(%ebp)
  800a86:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a8a:	7f e4                	jg     800a70 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a8c:	eb 34                	jmp    800ac2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a8e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a92:	74 1c                	je     800ab0 <vprintfmt+0x207>
  800a94:	83 fb 1f             	cmp    $0x1f,%ebx
  800a97:	7e 05                	jle    800a9e <vprintfmt+0x1f5>
  800a99:	83 fb 7e             	cmp    $0x7e,%ebx
  800a9c:	7e 12                	jle    800ab0 <vprintfmt+0x207>
					putch('?', putdat);
  800a9e:	83 ec 08             	sub    $0x8,%esp
  800aa1:	ff 75 0c             	pushl  0xc(%ebp)
  800aa4:	6a 3f                	push   $0x3f
  800aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa9:	ff d0                	call   *%eax
  800aab:	83 c4 10             	add    $0x10,%esp
  800aae:	eb 0f                	jmp    800abf <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ab0:	83 ec 08             	sub    $0x8,%esp
  800ab3:	ff 75 0c             	pushl  0xc(%ebp)
  800ab6:	53                   	push   %ebx
  800ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aba:	ff d0                	call   *%eax
  800abc:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800abf:	ff 4d e4             	decl   -0x1c(%ebp)
  800ac2:	89 f0                	mov    %esi,%eax
  800ac4:	8d 70 01             	lea    0x1(%eax),%esi
  800ac7:	8a 00                	mov    (%eax),%al
  800ac9:	0f be d8             	movsbl %al,%ebx
  800acc:	85 db                	test   %ebx,%ebx
  800ace:	74 24                	je     800af4 <vprintfmt+0x24b>
  800ad0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ad4:	78 b8                	js     800a8e <vprintfmt+0x1e5>
  800ad6:	ff 4d e0             	decl   -0x20(%ebp)
  800ad9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800add:	79 af                	jns    800a8e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800adf:	eb 13                	jmp    800af4 <vprintfmt+0x24b>
				putch(' ', putdat);
  800ae1:	83 ec 08             	sub    $0x8,%esp
  800ae4:	ff 75 0c             	pushl  0xc(%ebp)
  800ae7:	6a 20                	push   $0x20
  800ae9:	8b 45 08             	mov    0x8(%ebp),%eax
  800aec:	ff d0                	call   *%eax
  800aee:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800af1:	ff 4d e4             	decl   -0x1c(%ebp)
  800af4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af8:	7f e7                	jg     800ae1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800afa:	e9 78 01 00 00       	jmp    800c77 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800aff:	83 ec 08             	sub    $0x8,%esp
  800b02:	ff 75 e8             	pushl  -0x18(%ebp)
  800b05:	8d 45 14             	lea    0x14(%ebp),%eax
  800b08:	50                   	push   %eax
  800b09:	e8 3c fd ff ff       	call   80084a <getint>
  800b0e:	83 c4 10             	add    $0x10,%esp
  800b11:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b14:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b1a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b1d:	85 d2                	test   %edx,%edx
  800b1f:	79 23                	jns    800b44 <vprintfmt+0x29b>
				putch('-', putdat);
  800b21:	83 ec 08             	sub    $0x8,%esp
  800b24:	ff 75 0c             	pushl  0xc(%ebp)
  800b27:	6a 2d                	push   $0x2d
  800b29:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2c:	ff d0                	call   *%eax
  800b2e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b31:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b34:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b37:	f7 d8                	neg    %eax
  800b39:	83 d2 00             	adc    $0x0,%edx
  800b3c:	f7 da                	neg    %edx
  800b3e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b41:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b44:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b4b:	e9 bc 00 00 00       	jmp    800c0c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b50:	83 ec 08             	sub    $0x8,%esp
  800b53:	ff 75 e8             	pushl  -0x18(%ebp)
  800b56:	8d 45 14             	lea    0x14(%ebp),%eax
  800b59:	50                   	push   %eax
  800b5a:	e8 84 fc ff ff       	call   8007e3 <getuint>
  800b5f:	83 c4 10             	add    $0x10,%esp
  800b62:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b65:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b68:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b6f:	e9 98 00 00 00       	jmp    800c0c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b74:	83 ec 08             	sub    $0x8,%esp
  800b77:	ff 75 0c             	pushl  0xc(%ebp)
  800b7a:	6a 58                	push   $0x58
  800b7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7f:	ff d0                	call   *%eax
  800b81:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b84:	83 ec 08             	sub    $0x8,%esp
  800b87:	ff 75 0c             	pushl  0xc(%ebp)
  800b8a:	6a 58                	push   $0x58
  800b8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8f:	ff d0                	call   *%eax
  800b91:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b94:	83 ec 08             	sub    $0x8,%esp
  800b97:	ff 75 0c             	pushl  0xc(%ebp)
  800b9a:	6a 58                	push   $0x58
  800b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9f:	ff d0                	call   *%eax
  800ba1:	83 c4 10             	add    $0x10,%esp
			break;
  800ba4:	e9 ce 00 00 00       	jmp    800c77 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800ba9:	83 ec 08             	sub    $0x8,%esp
  800bac:	ff 75 0c             	pushl  0xc(%ebp)
  800baf:	6a 30                	push   $0x30
  800bb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb4:	ff d0                	call   *%eax
  800bb6:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bb9:	83 ec 08             	sub    $0x8,%esp
  800bbc:	ff 75 0c             	pushl  0xc(%ebp)
  800bbf:	6a 78                	push   $0x78
  800bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc4:	ff d0                	call   *%eax
  800bc6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bc9:	8b 45 14             	mov    0x14(%ebp),%eax
  800bcc:	83 c0 04             	add    $0x4,%eax
  800bcf:	89 45 14             	mov    %eax,0x14(%ebp)
  800bd2:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd5:	83 e8 04             	sub    $0x4,%eax
  800bd8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bda:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bdd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800be4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800beb:	eb 1f                	jmp    800c0c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bed:	83 ec 08             	sub    $0x8,%esp
  800bf0:	ff 75 e8             	pushl  -0x18(%ebp)
  800bf3:	8d 45 14             	lea    0x14(%ebp),%eax
  800bf6:	50                   	push   %eax
  800bf7:	e8 e7 fb ff ff       	call   8007e3 <getuint>
  800bfc:	83 c4 10             	add    $0x10,%esp
  800bff:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c02:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c05:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c0c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c10:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c13:	83 ec 04             	sub    $0x4,%esp
  800c16:	52                   	push   %edx
  800c17:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c1a:	50                   	push   %eax
  800c1b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c1e:	ff 75 f0             	pushl  -0x10(%ebp)
  800c21:	ff 75 0c             	pushl  0xc(%ebp)
  800c24:	ff 75 08             	pushl  0x8(%ebp)
  800c27:	e8 00 fb ff ff       	call   80072c <printnum>
  800c2c:	83 c4 20             	add    $0x20,%esp
			break;
  800c2f:	eb 46                	jmp    800c77 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c31:	83 ec 08             	sub    $0x8,%esp
  800c34:	ff 75 0c             	pushl  0xc(%ebp)
  800c37:	53                   	push   %ebx
  800c38:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3b:	ff d0                	call   *%eax
  800c3d:	83 c4 10             	add    $0x10,%esp
			break;
  800c40:	eb 35                	jmp    800c77 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c42:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
			break;
  800c49:	eb 2c                	jmp    800c77 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c4b:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
			break;
  800c52:	eb 23                	jmp    800c77 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c54:	83 ec 08             	sub    $0x8,%esp
  800c57:	ff 75 0c             	pushl  0xc(%ebp)
  800c5a:	6a 25                	push   $0x25
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	ff d0                	call   *%eax
  800c61:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c64:	ff 4d 10             	decl   0x10(%ebp)
  800c67:	eb 03                	jmp    800c6c <vprintfmt+0x3c3>
  800c69:	ff 4d 10             	decl   0x10(%ebp)
  800c6c:	8b 45 10             	mov    0x10(%ebp),%eax
  800c6f:	48                   	dec    %eax
  800c70:	8a 00                	mov    (%eax),%al
  800c72:	3c 25                	cmp    $0x25,%al
  800c74:	75 f3                	jne    800c69 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c76:	90                   	nop
		}
	}
  800c77:	e9 35 fc ff ff       	jmp    8008b1 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c7c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c7d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c80:	5b                   	pop    %ebx
  800c81:	5e                   	pop    %esi
  800c82:	5d                   	pop    %ebp
  800c83:	c3                   	ret    

00800c84 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c84:	55                   	push   %ebp
  800c85:	89 e5                	mov    %esp,%ebp
  800c87:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c8a:	8d 45 10             	lea    0x10(%ebp),%eax
  800c8d:	83 c0 04             	add    $0x4,%eax
  800c90:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c93:	8b 45 10             	mov    0x10(%ebp),%eax
  800c96:	ff 75 f4             	pushl  -0xc(%ebp)
  800c99:	50                   	push   %eax
  800c9a:	ff 75 0c             	pushl  0xc(%ebp)
  800c9d:	ff 75 08             	pushl  0x8(%ebp)
  800ca0:	e8 04 fc ff ff       	call   8008a9 <vprintfmt>
  800ca5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ca8:	90                   	nop
  800ca9:	c9                   	leave  
  800caa:	c3                   	ret    

00800cab <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cab:	55                   	push   %ebp
  800cac:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb1:	8b 40 08             	mov    0x8(%eax),%eax
  800cb4:	8d 50 01             	lea    0x1(%eax),%edx
  800cb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cba:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc0:	8b 10                	mov    (%eax),%edx
  800cc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc5:	8b 40 04             	mov    0x4(%eax),%eax
  800cc8:	39 c2                	cmp    %eax,%edx
  800cca:	73 12                	jae    800cde <sprintputch+0x33>
		*b->buf++ = ch;
  800ccc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccf:	8b 00                	mov    (%eax),%eax
  800cd1:	8d 48 01             	lea    0x1(%eax),%ecx
  800cd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cd7:	89 0a                	mov    %ecx,(%edx)
  800cd9:	8b 55 08             	mov    0x8(%ebp),%edx
  800cdc:	88 10                	mov    %dl,(%eax)
}
  800cde:	90                   	nop
  800cdf:	5d                   	pop    %ebp
  800ce0:	c3                   	ret    

00800ce1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800ce1:	55                   	push   %ebp
  800ce2:	89 e5                	mov    %esp,%ebp
  800ce4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cea:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ced:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf6:	01 d0                	add    %edx,%eax
  800cf8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cfb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d02:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d06:	74 06                	je     800d0e <vsnprintf+0x2d>
  800d08:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d0c:	7f 07                	jg     800d15 <vsnprintf+0x34>
		return -E_INVAL;
  800d0e:	b8 03 00 00 00       	mov    $0x3,%eax
  800d13:	eb 20                	jmp    800d35 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d15:	ff 75 14             	pushl  0x14(%ebp)
  800d18:	ff 75 10             	pushl  0x10(%ebp)
  800d1b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d1e:	50                   	push   %eax
  800d1f:	68 ab 0c 80 00       	push   $0x800cab
  800d24:	e8 80 fb ff ff       	call   8008a9 <vprintfmt>
  800d29:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d2f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d32:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d35:	c9                   	leave  
  800d36:	c3                   	ret    

00800d37 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d37:	55                   	push   %ebp
  800d38:	89 e5                	mov    %esp,%ebp
  800d3a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d3d:	8d 45 10             	lea    0x10(%ebp),%eax
  800d40:	83 c0 04             	add    $0x4,%eax
  800d43:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d46:	8b 45 10             	mov    0x10(%ebp),%eax
  800d49:	ff 75 f4             	pushl  -0xc(%ebp)
  800d4c:	50                   	push   %eax
  800d4d:	ff 75 0c             	pushl  0xc(%ebp)
  800d50:	ff 75 08             	pushl  0x8(%ebp)
  800d53:	e8 89 ff ff ff       	call   800ce1 <vsnprintf>
  800d58:	83 c4 10             	add    $0x10,%esp
  800d5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d61:	c9                   	leave  
  800d62:	c3                   	ret    

00800d63 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d63:	55                   	push   %ebp
  800d64:	89 e5                	mov    %esp,%ebp
  800d66:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d70:	eb 06                	jmp    800d78 <strlen+0x15>
		n++;
  800d72:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d75:	ff 45 08             	incl   0x8(%ebp)
  800d78:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7b:	8a 00                	mov    (%eax),%al
  800d7d:	84 c0                	test   %al,%al
  800d7f:	75 f1                	jne    800d72 <strlen+0xf>
		n++;
	return n;
  800d81:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d84:	c9                   	leave  
  800d85:	c3                   	ret    

00800d86 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d86:	55                   	push   %ebp
  800d87:	89 e5                	mov    %esp,%ebp
  800d89:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d8c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d93:	eb 09                	jmp    800d9e <strnlen+0x18>
		n++;
  800d95:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d98:	ff 45 08             	incl   0x8(%ebp)
  800d9b:	ff 4d 0c             	decl   0xc(%ebp)
  800d9e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800da2:	74 09                	je     800dad <strnlen+0x27>
  800da4:	8b 45 08             	mov    0x8(%ebp),%eax
  800da7:	8a 00                	mov    (%eax),%al
  800da9:	84 c0                	test   %al,%al
  800dab:	75 e8                	jne    800d95 <strnlen+0xf>
		n++;
	return n;
  800dad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800db0:	c9                   	leave  
  800db1:	c3                   	ret    

00800db2 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800db2:	55                   	push   %ebp
  800db3:	89 e5                	mov    %esp,%ebp
  800db5:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800db8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dbe:	90                   	nop
  800dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc2:	8d 50 01             	lea    0x1(%eax),%edx
  800dc5:	89 55 08             	mov    %edx,0x8(%ebp)
  800dc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dcb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dce:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dd1:	8a 12                	mov    (%edx),%dl
  800dd3:	88 10                	mov    %dl,(%eax)
  800dd5:	8a 00                	mov    (%eax),%al
  800dd7:	84 c0                	test   %al,%al
  800dd9:	75 e4                	jne    800dbf <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ddb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dde:	c9                   	leave  
  800ddf:	c3                   	ret    

00800de0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800de0:	55                   	push   %ebp
  800de1:	89 e5                	mov    %esp,%ebp
  800de3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800de6:	8b 45 08             	mov    0x8(%ebp),%eax
  800de9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800df3:	eb 1f                	jmp    800e14 <strncpy+0x34>
		*dst++ = *src;
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	8d 50 01             	lea    0x1(%eax),%edx
  800dfb:	89 55 08             	mov    %edx,0x8(%ebp)
  800dfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e01:	8a 12                	mov    (%edx),%dl
  800e03:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	8a 00                	mov    (%eax),%al
  800e0a:	84 c0                	test   %al,%al
  800e0c:	74 03                	je     800e11 <strncpy+0x31>
			src++;
  800e0e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e11:	ff 45 fc             	incl   -0x4(%ebp)
  800e14:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e17:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e1a:	72 d9                	jb     800df5 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e1c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e1f:	c9                   	leave  
  800e20:	c3                   	ret    

00800e21 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e21:	55                   	push   %ebp
  800e22:	89 e5                	mov    %esp,%ebp
  800e24:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e2d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e31:	74 30                	je     800e63 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e33:	eb 16                	jmp    800e4b <strlcpy+0x2a>
			*dst++ = *src++;
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	8d 50 01             	lea    0x1(%eax),%edx
  800e3b:	89 55 08             	mov    %edx,0x8(%ebp)
  800e3e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e41:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e44:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e47:	8a 12                	mov    (%edx),%dl
  800e49:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e4b:	ff 4d 10             	decl   0x10(%ebp)
  800e4e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e52:	74 09                	je     800e5d <strlcpy+0x3c>
  800e54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e57:	8a 00                	mov    (%eax),%al
  800e59:	84 c0                	test   %al,%al
  800e5b:	75 d8                	jne    800e35 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e63:	8b 55 08             	mov    0x8(%ebp),%edx
  800e66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e69:	29 c2                	sub    %eax,%edx
  800e6b:	89 d0                	mov    %edx,%eax
}
  800e6d:	c9                   	leave  
  800e6e:	c3                   	ret    

00800e6f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e6f:	55                   	push   %ebp
  800e70:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e72:	eb 06                	jmp    800e7a <strcmp+0xb>
		p++, q++;
  800e74:	ff 45 08             	incl   0x8(%ebp)
  800e77:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	8a 00                	mov    (%eax),%al
  800e7f:	84 c0                	test   %al,%al
  800e81:	74 0e                	je     800e91 <strcmp+0x22>
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
  800e86:	8a 10                	mov    (%eax),%dl
  800e88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8b:	8a 00                	mov    (%eax),%al
  800e8d:	38 c2                	cmp    %al,%dl
  800e8f:	74 e3                	je     800e74 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e91:	8b 45 08             	mov    0x8(%ebp),%eax
  800e94:	8a 00                	mov    (%eax),%al
  800e96:	0f b6 d0             	movzbl %al,%edx
  800e99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9c:	8a 00                	mov    (%eax),%al
  800e9e:	0f b6 c0             	movzbl %al,%eax
  800ea1:	29 c2                	sub    %eax,%edx
  800ea3:	89 d0                	mov    %edx,%eax
}
  800ea5:	5d                   	pop    %ebp
  800ea6:	c3                   	ret    

00800ea7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ea7:	55                   	push   %ebp
  800ea8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800eaa:	eb 09                	jmp    800eb5 <strncmp+0xe>
		n--, p++, q++;
  800eac:	ff 4d 10             	decl   0x10(%ebp)
  800eaf:	ff 45 08             	incl   0x8(%ebp)
  800eb2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800eb5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eb9:	74 17                	je     800ed2 <strncmp+0x2b>
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	84 c0                	test   %al,%al
  800ec2:	74 0e                	je     800ed2 <strncmp+0x2b>
  800ec4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec7:	8a 10                	mov    (%eax),%dl
  800ec9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecc:	8a 00                	mov    (%eax),%al
  800ece:	38 c2                	cmp    %al,%dl
  800ed0:	74 da                	je     800eac <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ed2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ed6:	75 07                	jne    800edf <strncmp+0x38>
		return 0;
  800ed8:	b8 00 00 00 00       	mov    $0x0,%eax
  800edd:	eb 14                	jmp    800ef3 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800edf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee2:	8a 00                	mov    (%eax),%al
  800ee4:	0f b6 d0             	movzbl %al,%edx
  800ee7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eea:	8a 00                	mov    (%eax),%al
  800eec:	0f b6 c0             	movzbl %al,%eax
  800eef:	29 c2                	sub    %eax,%edx
  800ef1:	89 d0                	mov    %edx,%eax
}
  800ef3:	5d                   	pop    %ebp
  800ef4:	c3                   	ret    

00800ef5 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ef5:	55                   	push   %ebp
  800ef6:	89 e5                	mov    %esp,%ebp
  800ef8:	83 ec 04             	sub    $0x4,%esp
  800efb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efe:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f01:	eb 12                	jmp    800f15 <strchr+0x20>
		if (*s == c)
  800f03:	8b 45 08             	mov    0x8(%ebp),%eax
  800f06:	8a 00                	mov    (%eax),%al
  800f08:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f0b:	75 05                	jne    800f12 <strchr+0x1d>
			return (char *) s;
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	eb 11                	jmp    800f23 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f12:	ff 45 08             	incl   0x8(%ebp)
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	84 c0                	test   %al,%al
  800f1c:	75 e5                	jne    800f03 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f1e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f23:	c9                   	leave  
  800f24:	c3                   	ret    

00800f25 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f25:	55                   	push   %ebp
  800f26:	89 e5                	mov    %esp,%ebp
  800f28:	83 ec 04             	sub    $0x4,%esp
  800f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f31:	eb 0d                	jmp    800f40 <strfind+0x1b>
		if (*s == c)
  800f33:	8b 45 08             	mov    0x8(%ebp),%eax
  800f36:	8a 00                	mov    (%eax),%al
  800f38:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f3b:	74 0e                	je     800f4b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f3d:	ff 45 08             	incl   0x8(%ebp)
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	8a 00                	mov    (%eax),%al
  800f45:	84 c0                	test   %al,%al
  800f47:	75 ea                	jne    800f33 <strfind+0xe>
  800f49:	eb 01                	jmp    800f4c <strfind+0x27>
		if (*s == c)
			break;
  800f4b:	90                   	nop
	return (char *) s;
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f4f:	c9                   	leave  
  800f50:	c3                   	ret    

00800f51 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f51:	55                   	push   %ebp
  800f52:	89 e5                	mov    %esp,%ebp
  800f54:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f57:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f5d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f61:	76 63                	jbe    800fc6 <memset+0x75>
		uint64 data_block = c;
  800f63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f66:	99                   	cltd   
  800f67:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f6a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f70:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f73:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f77:	c1 e0 08             	shl    $0x8,%eax
  800f7a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f7d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f83:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f86:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f8a:	c1 e0 10             	shl    $0x10,%eax
  800f8d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f90:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f99:	89 c2                	mov    %eax,%edx
  800f9b:	b8 00 00 00 00       	mov    $0x0,%eax
  800fa0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fa6:	eb 18                	jmp    800fc0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fa8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fab:	8d 41 08             	lea    0x8(%ecx),%eax
  800fae:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb7:	89 01                	mov    %eax,(%ecx)
  800fb9:	89 51 04             	mov    %edx,0x4(%ecx)
  800fbc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fc0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fc4:	77 e2                	ja     800fa8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fc6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fca:	74 23                	je     800fef <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fcc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fcf:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fd2:	eb 0e                	jmp    800fe2 <memset+0x91>
			*p8++ = (uint8)c;
  800fd4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd7:	8d 50 01             	lea    0x1(%eax),%edx
  800fda:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fdd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fe0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fe2:	8b 45 10             	mov    0x10(%ebp),%eax
  800fe5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fe8:	89 55 10             	mov    %edx,0x10(%ebp)
  800feb:	85 c0                	test   %eax,%eax
  800fed:	75 e5                	jne    800fd4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fef:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ff2:	c9                   	leave  
  800ff3:	c3                   	ret    

00800ff4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800ff4:	55                   	push   %ebp
  800ff5:	89 e5                	mov    %esp,%ebp
  800ff7:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800ffa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801006:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80100a:	76 24                	jbe    801030 <memcpy+0x3c>
		while(n >= 8){
  80100c:	eb 1c                	jmp    80102a <memcpy+0x36>
			*d64 = *s64;
  80100e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801011:	8b 50 04             	mov    0x4(%eax),%edx
  801014:	8b 00                	mov    (%eax),%eax
  801016:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801019:	89 01                	mov    %eax,(%ecx)
  80101b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80101e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801022:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801026:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80102a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80102e:	77 de                	ja     80100e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801030:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801034:	74 31                	je     801067 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801036:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801039:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80103c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80103f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801042:	eb 16                	jmp    80105a <memcpy+0x66>
			*d8++ = *s8++;
  801044:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801047:	8d 50 01             	lea    0x1(%eax),%edx
  80104a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80104d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801050:	8d 4a 01             	lea    0x1(%edx),%ecx
  801053:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801056:	8a 12                	mov    (%edx),%dl
  801058:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80105a:	8b 45 10             	mov    0x10(%ebp),%eax
  80105d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801060:	89 55 10             	mov    %edx,0x10(%ebp)
  801063:	85 c0                	test   %eax,%eax
  801065:	75 dd                	jne    801044 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801067:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80106a:	c9                   	leave  
  80106b:	c3                   	ret    

0080106c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80106c:	55                   	push   %ebp
  80106d:	89 e5                	mov    %esp,%ebp
  80106f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801072:	8b 45 0c             	mov    0xc(%ebp),%eax
  801075:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80107e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801081:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801084:	73 50                	jae    8010d6 <memmove+0x6a>
  801086:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801089:	8b 45 10             	mov    0x10(%ebp),%eax
  80108c:	01 d0                	add    %edx,%eax
  80108e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801091:	76 43                	jbe    8010d6 <memmove+0x6a>
		s += n;
  801093:	8b 45 10             	mov    0x10(%ebp),%eax
  801096:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801099:	8b 45 10             	mov    0x10(%ebp),%eax
  80109c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80109f:	eb 10                	jmp    8010b1 <memmove+0x45>
			*--d = *--s;
  8010a1:	ff 4d f8             	decl   -0x8(%ebp)
  8010a4:	ff 4d fc             	decl   -0x4(%ebp)
  8010a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010aa:	8a 10                	mov    (%eax),%dl
  8010ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010af:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b7:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ba:	85 c0                	test   %eax,%eax
  8010bc:	75 e3                	jne    8010a1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010be:	eb 23                	jmp    8010e3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c3:	8d 50 01             	lea    0x1(%eax),%edx
  8010c6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010c9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010cc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010cf:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010d2:	8a 12                	mov    (%edx),%dl
  8010d4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010dc:	89 55 10             	mov    %edx,0x10(%ebp)
  8010df:	85 c0                	test   %eax,%eax
  8010e1:	75 dd                	jne    8010c0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010e3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e6:	c9                   	leave  
  8010e7:	c3                   	ret    

008010e8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010e8:	55                   	push   %ebp
  8010e9:	89 e5                	mov    %esp,%ebp
  8010eb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f7:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010fa:	eb 2a                	jmp    801126 <memcmp+0x3e>
		if (*s1 != *s2)
  8010fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ff:	8a 10                	mov    (%eax),%dl
  801101:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801104:	8a 00                	mov    (%eax),%al
  801106:	38 c2                	cmp    %al,%dl
  801108:	74 16                	je     801120 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80110a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80110d:	8a 00                	mov    (%eax),%al
  80110f:	0f b6 d0             	movzbl %al,%edx
  801112:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	0f b6 c0             	movzbl %al,%eax
  80111a:	29 c2                	sub    %eax,%edx
  80111c:	89 d0                	mov    %edx,%eax
  80111e:	eb 18                	jmp    801138 <memcmp+0x50>
		s1++, s2++;
  801120:	ff 45 fc             	incl   -0x4(%ebp)
  801123:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801126:	8b 45 10             	mov    0x10(%ebp),%eax
  801129:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112c:	89 55 10             	mov    %edx,0x10(%ebp)
  80112f:	85 c0                	test   %eax,%eax
  801131:	75 c9                	jne    8010fc <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801133:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801138:	c9                   	leave  
  801139:	c3                   	ret    

0080113a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80113a:	55                   	push   %ebp
  80113b:	89 e5                	mov    %esp,%ebp
  80113d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801140:	8b 55 08             	mov    0x8(%ebp),%edx
  801143:	8b 45 10             	mov    0x10(%ebp),%eax
  801146:	01 d0                	add    %edx,%eax
  801148:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80114b:	eb 15                	jmp    801162 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80114d:	8b 45 08             	mov    0x8(%ebp),%eax
  801150:	8a 00                	mov    (%eax),%al
  801152:	0f b6 d0             	movzbl %al,%edx
  801155:	8b 45 0c             	mov    0xc(%ebp),%eax
  801158:	0f b6 c0             	movzbl %al,%eax
  80115b:	39 c2                	cmp    %eax,%edx
  80115d:	74 0d                	je     80116c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80115f:	ff 45 08             	incl   0x8(%ebp)
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801168:	72 e3                	jb     80114d <memfind+0x13>
  80116a:	eb 01                	jmp    80116d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80116c:	90                   	nop
	return (void *) s;
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801170:	c9                   	leave  
  801171:	c3                   	ret    

00801172 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801172:	55                   	push   %ebp
  801173:	89 e5                	mov    %esp,%ebp
  801175:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801178:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80117f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801186:	eb 03                	jmp    80118b <strtol+0x19>
		s++;
  801188:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80118b:	8b 45 08             	mov    0x8(%ebp),%eax
  80118e:	8a 00                	mov    (%eax),%al
  801190:	3c 20                	cmp    $0x20,%al
  801192:	74 f4                	je     801188 <strtol+0x16>
  801194:	8b 45 08             	mov    0x8(%ebp),%eax
  801197:	8a 00                	mov    (%eax),%al
  801199:	3c 09                	cmp    $0x9,%al
  80119b:	74 eb                	je     801188 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80119d:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a0:	8a 00                	mov    (%eax),%al
  8011a2:	3c 2b                	cmp    $0x2b,%al
  8011a4:	75 05                	jne    8011ab <strtol+0x39>
		s++;
  8011a6:	ff 45 08             	incl   0x8(%ebp)
  8011a9:	eb 13                	jmp    8011be <strtol+0x4c>
	else if (*s == '-')
  8011ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ae:	8a 00                	mov    (%eax),%al
  8011b0:	3c 2d                	cmp    $0x2d,%al
  8011b2:	75 0a                	jne    8011be <strtol+0x4c>
		s++, neg = 1;
  8011b4:	ff 45 08             	incl   0x8(%ebp)
  8011b7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011be:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011c2:	74 06                	je     8011ca <strtol+0x58>
  8011c4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011c8:	75 20                	jne    8011ea <strtol+0x78>
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	3c 30                	cmp    $0x30,%al
  8011d1:	75 17                	jne    8011ea <strtol+0x78>
  8011d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d6:	40                   	inc    %eax
  8011d7:	8a 00                	mov    (%eax),%al
  8011d9:	3c 78                	cmp    $0x78,%al
  8011db:	75 0d                	jne    8011ea <strtol+0x78>
		s += 2, base = 16;
  8011dd:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011e1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011e8:	eb 28                	jmp    801212 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011ea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ee:	75 15                	jne    801205 <strtol+0x93>
  8011f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f3:	8a 00                	mov    (%eax),%al
  8011f5:	3c 30                	cmp    $0x30,%al
  8011f7:	75 0c                	jne    801205 <strtol+0x93>
		s++, base = 8;
  8011f9:	ff 45 08             	incl   0x8(%ebp)
  8011fc:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801203:	eb 0d                	jmp    801212 <strtol+0xa0>
	else if (base == 0)
  801205:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801209:	75 07                	jne    801212 <strtol+0xa0>
		base = 10;
  80120b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801212:	8b 45 08             	mov    0x8(%ebp),%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	3c 2f                	cmp    $0x2f,%al
  801219:	7e 19                	jle    801234 <strtol+0xc2>
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	3c 39                	cmp    $0x39,%al
  801222:	7f 10                	jg     801234 <strtol+0xc2>
			dig = *s - '0';
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	0f be c0             	movsbl %al,%eax
  80122c:	83 e8 30             	sub    $0x30,%eax
  80122f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801232:	eb 42                	jmp    801276 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	3c 60                	cmp    $0x60,%al
  80123b:	7e 19                	jle    801256 <strtol+0xe4>
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	3c 7a                	cmp    $0x7a,%al
  801244:	7f 10                	jg     801256 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	8a 00                	mov    (%eax),%al
  80124b:	0f be c0             	movsbl %al,%eax
  80124e:	83 e8 57             	sub    $0x57,%eax
  801251:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801254:	eb 20                	jmp    801276 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	8a 00                	mov    (%eax),%al
  80125b:	3c 40                	cmp    $0x40,%al
  80125d:	7e 39                	jle    801298 <strtol+0x126>
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	3c 5a                	cmp    $0x5a,%al
  801266:	7f 30                	jg     801298 <strtol+0x126>
			dig = *s - 'A' + 10;
  801268:	8b 45 08             	mov    0x8(%ebp),%eax
  80126b:	8a 00                	mov    (%eax),%al
  80126d:	0f be c0             	movsbl %al,%eax
  801270:	83 e8 37             	sub    $0x37,%eax
  801273:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801276:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801279:	3b 45 10             	cmp    0x10(%ebp),%eax
  80127c:	7d 19                	jge    801297 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80127e:	ff 45 08             	incl   0x8(%ebp)
  801281:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801284:	0f af 45 10          	imul   0x10(%ebp),%eax
  801288:	89 c2                	mov    %eax,%edx
  80128a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80128d:	01 d0                	add    %edx,%eax
  80128f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801292:	e9 7b ff ff ff       	jmp    801212 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801297:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801298:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80129c:	74 08                	je     8012a6 <strtol+0x134>
		*endptr = (char *) s;
  80129e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a1:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012a6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012aa:	74 07                	je     8012b3 <strtol+0x141>
  8012ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012af:	f7 d8                	neg    %eax
  8012b1:	eb 03                	jmp    8012b6 <strtol+0x144>
  8012b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012b6:	c9                   	leave  
  8012b7:	c3                   	ret    

008012b8 <ltostr>:

void
ltostr(long value, char *str)
{
  8012b8:	55                   	push   %ebp
  8012b9:	89 e5                	mov    %esp,%ebp
  8012bb:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012be:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012c5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012cc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012d0:	79 13                	jns    8012e5 <ltostr+0x2d>
	{
		neg = 1;
  8012d2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012dc:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012df:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012e2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012ed:	99                   	cltd   
  8012ee:	f7 f9                	idiv   %ecx
  8012f0:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f6:	8d 50 01             	lea    0x1(%eax),%edx
  8012f9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012fc:	89 c2                	mov    %eax,%edx
  8012fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801301:	01 d0                	add    %edx,%eax
  801303:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801306:	83 c2 30             	add    $0x30,%edx
  801309:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80130b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80130e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801313:	f7 e9                	imul   %ecx
  801315:	c1 fa 02             	sar    $0x2,%edx
  801318:	89 c8                	mov    %ecx,%eax
  80131a:	c1 f8 1f             	sar    $0x1f,%eax
  80131d:	29 c2                	sub    %eax,%edx
  80131f:	89 d0                	mov    %edx,%eax
  801321:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801324:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801328:	75 bb                	jne    8012e5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80132a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801331:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801334:	48                   	dec    %eax
  801335:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801338:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80133c:	74 3d                	je     80137b <ltostr+0xc3>
		start = 1 ;
  80133e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801345:	eb 34                	jmp    80137b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801347:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80134a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134d:	01 d0                	add    %edx,%eax
  80134f:	8a 00                	mov    (%eax),%al
  801351:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801354:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801357:	8b 45 0c             	mov    0xc(%ebp),%eax
  80135a:	01 c2                	add    %eax,%edx
  80135c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80135f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801362:	01 c8                	add    %ecx,%eax
  801364:	8a 00                	mov    (%eax),%al
  801366:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801368:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80136b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136e:	01 c2                	add    %eax,%edx
  801370:	8a 45 eb             	mov    -0x15(%ebp),%al
  801373:	88 02                	mov    %al,(%edx)
		start++ ;
  801375:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801378:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80137b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80137e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801381:	7c c4                	jl     801347 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801383:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801386:	8b 45 0c             	mov    0xc(%ebp),%eax
  801389:	01 d0                	add    %edx,%eax
  80138b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80138e:	90                   	nop
  80138f:	c9                   	leave  
  801390:	c3                   	ret    

00801391 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801391:	55                   	push   %ebp
  801392:	89 e5                	mov    %esp,%ebp
  801394:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801397:	ff 75 08             	pushl  0x8(%ebp)
  80139a:	e8 c4 f9 ff ff       	call   800d63 <strlen>
  80139f:	83 c4 04             	add    $0x4,%esp
  8013a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013a5:	ff 75 0c             	pushl  0xc(%ebp)
  8013a8:	e8 b6 f9 ff ff       	call   800d63 <strlen>
  8013ad:	83 c4 04             	add    $0x4,%esp
  8013b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013b3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013ba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013c1:	eb 17                	jmp    8013da <strcconcat+0x49>
		final[s] = str1[s] ;
  8013c3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8013c9:	01 c2                	add    %eax,%edx
  8013cb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d1:	01 c8                	add    %ecx,%eax
  8013d3:	8a 00                	mov    (%eax),%al
  8013d5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013d7:	ff 45 fc             	incl   -0x4(%ebp)
  8013da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013dd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013e0:	7c e1                	jl     8013c3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013e2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013e9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013f0:	eb 1f                	jmp    801411 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f5:	8d 50 01             	lea    0x1(%eax),%edx
  8013f8:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013fb:	89 c2                	mov    %eax,%edx
  8013fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801400:	01 c2                	add    %eax,%edx
  801402:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801405:	8b 45 0c             	mov    0xc(%ebp),%eax
  801408:	01 c8                	add    %ecx,%eax
  80140a:	8a 00                	mov    (%eax),%al
  80140c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80140e:	ff 45 f8             	incl   -0x8(%ebp)
  801411:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801414:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801417:	7c d9                	jl     8013f2 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801419:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80141c:	8b 45 10             	mov    0x10(%ebp),%eax
  80141f:	01 d0                	add    %edx,%eax
  801421:	c6 00 00             	movb   $0x0,(%eax)
}
  801424:	90                   	nop
  801425:	c9                   	leave  
  801426:	c3                   	ret    

00801427 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801427:	55                   	push   %ebp
  801428:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80142a:	8b 45 14             	mov    0x14(%ebp),%eax
  80142d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801433:	8b 45 14             	mov    0x14(%ebp),%eax
  801436:	8b 00                	mov    (%eax),%eax
  801438:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80143f:	8b 45 10             	mov    0x10(%ebp),%eax
  801442:	01 d0                	add    %edx,%eax
  801444:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80144a:	eb 0c                	jmp    801458 <strsplit+0x31>
			*string++ = 0;
  80144c:	8b 45 08             	mov    0x8(%ebp),%eax
  80144f:	8d 50 01             	lea    0x1(%eax),%edx
  801452:	89 55 08             	mov    %edx,0x8(%ebp)
  801455:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	8a 00                	mov    (%eax),%al
  80145d:	84 c0                	test   %al,%al
  80145f:	74 18                	je     801479 <strsplit+0x52>
  801461:	8b 45 08             	mov    0x8(%ebp),%eax
  801464:	8a 00                	mov    (%eax),%al
  801466:	0f be c0             	movsbl %al,%eax
  801469:	50                   	push   %eax
  80146a:	ff 75 0c             	pushl  0xc(%ebp)
  80146d:	e8 83 fa ff ff       	call   800ef5 <strchr>
  801472:	83 c4 08             	add    $0x8,%esp
  801475:	85 c0                	test   %eax,%eax
  801477:	75 d3                	jne    80144c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801479:	8b 45 08             	mov    0x8(%ebp),%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	84 c0                	test   %al,%al
  801480:	74 5a                	je     8014dc <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801482:	8b 45 14             	mov    0x14(%ebp),%eax
  801485:	8b 00                	mov    (%eax),%eax
  801487:	83 f8 0f             	cmp    $0xf,%eax
  80148a:	75 07                	jne    801493 <strsplit+0x6c>
		{
			return 0;
  80148c:	b8 00 00 00 00       	mov    $0x0,%eax
  801491:	eb 66                	jmp    8014f9 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801493:	8b 45 14             	mov    0x14(%ebp),%eax
  801496:	8b 00                	mov    (%eax),%eax
  801498:	8d 48 01             	lea    0x1(%eax),%ecx
  80149b:	8b 55 14             	mov    0x14(%ebp),%edx
  80149e:	89 0a                	mov    %ecx,(%edx)
  8014a0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8014aa:	01 c2                	add    %eax,%edx
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014b1:	eb 03                	jmp    8014b6 <strsplit+0x8f>
			string++;
  8014b3:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	8a 00                	mov    (%eax),%al
  8014bb:	84 c0                	test   %al,%al
  8014bd:	74 8b                	je     80144a <strsplit+0x23>
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	8a 00                	mov    (%eax),%al
  8014c4:	0f be c0             	movsbl %al,%eax
  8014c7:	50                   	push   %eax
  8014c8:	ff 75 0c             	pushl  0xc(%ebp)
  8014cb:	e8 25 fa ff ff       	call   800ef5 <strchr>
  8014d0:	83 c4 08             	add    $0x8,%esp
  8014d3:	85 c0                	test   %eax,%eax
  8014d5:	74 dc                	je     8014b3 <strsplit+0x8c>
			string++;
	}
  8014d7:	e9 6e ff ff ff       	jmp    80144a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014dc:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e0:	8b 00                	mov    (%eax),%eax
  8014e2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ec:	01 d0                	add    %edx,%eax
  8014ee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014f4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014f9:	c9                   	leave  
  8014fa:	c3                   	ret    

008014fb <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014fb:	55                   	push   %ebp
  8014fc:	89 e5                	mov    %esp,%ebp
  8014fe:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801501:	8b 45 08             	mov    0x8(%ebp),%eax
  801504:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801507:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80150e:	eb 4a                	jmp    80155a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801510:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801513:	8b 45 08             	mov    0x8(%ebp),%eax
  801516:	01 c2                	add    %eax,%edx
  801518:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80151b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151e:	01 c8                	add    %ecx,%eax
  801520:	8a 00                	mov    (%eax),%al
  801522:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801524:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801527:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152a:	01 d0                	add    %edx,%eax
  80152c:	8a 00                	mov    (%eax),%al
  80152e:	3c 40                	cmp    $0x40,%al
  801530:	7e 25                	jle    801557 <str2lower+0x5c>
  801532:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801535:	8b 45 0c             	mov    0xc(%ebp),%eax
  801538:	01 d0                	add    %edx,%eax
  80153a:	8a 00                	mov    (%eax),%al
  80153c:	3c 5a                	cmp    $0x5a,%al
  80153e:	7f 17                	jg     801557 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801540:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801543:	8b 45 08             	mov    0x8(%ebp),%eax
  801546:	01 d0                	add    %edx,%eax
  801548:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80154b:	8b 55 08             	mov    0x8(%ebp),%edx
  80154e:	01 ca                	add    %ecx,%edx
  801550:	8a 12                	mov    (%edx),%dl
  801552:	83 c2 20             	add    $0x20,%edx
  801555:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801557:	ff 45 fc             	incl   -0x4(%ebp)
  80155a:	ff 75 0c             	pushl  0xc(%ebp)
  80155d:	e8 01 f8 ff ff       	call   800d63 <strlen>
  801562:	83 c4 04             	add    $0x4,%esp
  801565:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801568:	7f a6                	jg     801510 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80156a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80156d:	c9                   	leave  
  80156e:	c3                   	ret    

0080156f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80156f:	55                   	push   %ebp
  801570:	89 e5                	mov    %esp,%ebp
  801572:	57                   	push   %edi
  801573:	56                   	push   %esi
  801574:	53                   	push   %ebx
  801575:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801578:	8b 45 08             	mov    0x8(%ebp),%eax
  80157b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80157e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801581:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801584:	8b 7d 18             	mov    0x18(%ebp),%edi
  801587:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80158a:	cd 30                	int    $0x30
  80158c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80158f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801592:	83 c4 10             	add    $0x10,%esp
  801595:	5b                   	pop    %ebx
  801596:	5e                   	pop    %esi
  801597:	5f                   	pop    %edi
  801598:	5d                   	pop    %ebp
  801599:	c3                   	ret    

0080159a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80159a:	55                   	push   %ebp
  80159b:	89 e5                	mov    %esp,%ebp
  80159d:	83 ec 04             	sub    $0x4,%esp
  8015a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8015a6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015a9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b0:	6a 00                	push   $0x0
  8015b2:	51                   	push   %ecx
  8015b3:	52                   	push   %edx
  8015b4:	ff 75 0c             	pushl  0xc(%ebp)
  8015b7:	50                   	push   %eax
  8015b8:	6a 00                	push   $0x0
  8015ba:	e8 b0 ff ff ff       	call   80156f <syscall>
  8015bf:	83 c4 18             	add    $0x18,%esp
}
  8015c2:	90                   	nop
  8015c3:	c9                   	leave  
  8015c4:	c3                   	ret    

008015c5 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015c5:	55                   	push   %ebp
  8015c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 02                	push   $0x2
  8015d4:	e8 96 ff ff ff       	call   80156f <syscall>
  8015d9:	83 c4 18             	add    $0x18,%esp
}
  8015dc:	c9                   	leave  
  8015dd:	c3                   	ret    

008015de <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015de:	55                   	push   %ebp
  8015df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 03                	push   $0x3
  8015ed:	e8 7d ff ff ff       	call   80156f <syscall>
  8015f2:	83 c4 18             	add    $0x18,%esp
}
  8015f5:	90                   	nop
  8015f6:	c9                   	leave  
  8015f7:	c3                   	ret    

008015f8 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015f8:	55                   	push   %ebp
  8015f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 00                	push   $0x0
  801601:	6a 00                	push   $0x0
  801603:	6a 00                	push   $0x0
  801605:	6a 04                	push   $0x4
  801607:	e8 63 ff ff ff       	call   80156f <syscall>
  80160c:	83 c4 18             	add    $0x18,%esp
}
  80160f:	90                   	nop
  801610:	c9                   	leave  
  801611:	c3                   	ret    

00801612 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801612:	55                   	push   %ebp
  801613:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801615:	8b 55 0c             	mov    0xc(%ebp),%edx
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
  80161b:	6a 00                	push   $0x0
  80161d:	6a 00                	push   $0x0
  80161f:	6a 00                	push   $0x0
  801621:	52                   	push   %edx
  801622:	50                   	push   %eax
  801623:	6a 08                	push   $0x8
  801625:	e8 45 ff ff ff       	call   80156f <syscall>
  80162a:	83 c4 18             	add    $0x18,%esp
}
  80162d:	c9                   	leave  
  80162e:	c3                   	ret    

0080162f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80162f:	55                   	push   %ebp
  801630:	89 e5                	mov    %esp,%ebp
  801632:	56                   	push   %esi
  801633:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801634:	8b 75 18             	mov    0x18(%ebp),%esi
  801637:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80163a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80163d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801640:	8b 45 08             	mov    0x8(%ebp),%eax
  801643:	56                   	push   %esi
  801644:	53                   	push   %ebx
  801645:	51                   	push   %ecx
  801646:	52                   	push   %edx
  801647:	50                   	push   %eax
  801648:	6a 09                	push   $0x9
  80164a:	e8 20 ff ff ff       	call   80156f <syscall>
  80164f:	83 c4 18             	add    $0x18,%esp
}
  801652:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801655:	5b                   	pop    %ebx
  801656:	5e                   	pop    %esi
  801657:	5d                   	pop    %ebp
  801658:	c3                   	ret    

00801659 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801659:	55                   	push   %ebp
  80165a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	ff 75 08             	pushl  0x8(%ebp)
  801667:	6a 0a                	push   $0xa
  801669:	e8 01 ff ff ff       	call   80156f <syscall>
  80166e:	83 c4 18             	add    $0x18,%esp
}
  801671:	c9                   	leave  
  801672:	c3                   	ret    

00801673 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801673:	55                   	push   %ebp
  801674:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	ff 75 0c             	pushl  0xc(%ebp)
  80167f:	ff 75 08             	pushl  0x8(%ebp)
  801682:	6a 0b                	push   $0xb
  801684:	e8 e6 fe ff ff       	call   80156f <syscall>
  801689:	83 c4 18             	add    $0x18,%esp
}
  80168c:	c9                   	leave  
  80168d:	c3                   	ret    

0080168e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80168e:	55                   	push   %ebp
  80168f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	6a 00                	push   $0x0
  801699:	6a 00                	push   $0x0
  80169b:	6a 0c                	push   $0xc
  80169d:	e8 cd fe ff ff       	call   80156f <syscall>
  8016a2:	83 c4 18             	add    $0x18,%esp
}
  8016a5:	c9                   	leave  
  8016a6:	c3                   	ret    

008016a7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016a7:	55                   	push   %ebp
  8016a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 0d                	push   $0xd
  8016b6:	e8 b4 fe ff ff       	call   80156f <syscall>
  8016bb:	83 c4 18             	add    $0x18,%esp
}
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 0e                	push   $0xe
  8016cf:	e8 9b fe ff ff       	call   80156f <syscall>
  8016d4:	83 c4 18             	add    $0x18,%esp
}
  8016d7:	c9                   	leave  
  8016d8:	c3                   	ret    

008016d9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016d9:	55                   	push   %ebp
  8016da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016dc:	6a 00                	push   $0x0
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 0f                	push   $0xf
  8016e8:	e8 82 fe ff ff       	call   80156f <syscall>
  8016ed:	83 c4 18             	add    $0x18,%esp
}
  8016f0:	c9                   	leave  
  8016f1:	c3                   	ret    

008016f2 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016f2:	55                   	push   %ebp
  8016f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	ff 75 08             	pushl  0x8(%ebp)
  801700:	6a 10                	push   $0x10
  801702:	e8 68 fe ff ff       	call   80156f <syscall>
  801707:	83 c4 18             	add    $0x18,%esp
}
  80170a:	c9                   	leave  
  80170b:	c3                   	ret    

0080170c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80170c:	55                   	push   %ebp
  80170d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 11                	push   $0x11
  80171b:	e8 4f fe ff ff       	call   80156f <syscall>
  801720:	83 c4 18             	add    $0x18,%esp
}
  801723:	90                   	nop
  801724:	c9                   	leave  
  801725:	c3                   	ret    

00801726 <sys_cputc>:

void
sys_cputc(const char c)
{
  801726:	55                   	push   %ebp
  801727:	89 e5                	mov    %esp,%ebp
  801729:	83 ec 04             	sub    $0x4,%esp
  80172c:	8b 45 08             	mov    0x8(%ebp),%eax
  80172f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801732:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	6a 00                	push   $0x0
  80173c:	6a 00                	push   $0x0
  80173e:	50                   	push   %eax
  80173f:	6a 01                	push   $0x1
  801741:	e8 29 fe ff ff       	call   80156f <syscall>
  801746:	83 c4 18             	add    $0x18,%esp
}
  801749:	90                   	nop
  80174a:	c9                   	leave  
  80174b:	c3                   	ret    

0080174c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80174c:	55                   	push   %ebp
  80174d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	6a 00                	push   $0x0
  801759:	6a 14                	push   $0x14
  80175b:	e8 0f fe ff ff       	call   80156f <syscall>
  801760:	83 c4 18             	add    $0x18,%esp
}
  801763:	90                   	nop
  801764:	c9                   	leave  
  801765:	c3                   	ret    

00801766 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801766:	55                   	push   %ebp
  801767:	89 e5                	mov    %esp,%ebp
  801769:	83 ec 04             	sub    $0x4,%esp
  80176c:	8b 45 10             	mov    0x10(%ebp),%eax
  80176f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801772:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801775:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801779:	8b 45 08             	mov    0x8(%ebp),%eax
  80177c:	6a 00                	push   $0x0
  80177e:	51                   	push   %ecx
  80177f:	52                   	push   %edx
  801780:	ff 75 0c             	pushl  0xc(%ebp)
  801783:	50                   	push   %eax
  801784:	6a 15                	push   $0x15
  801786:	e8 e4 fd ff ff       	call   80156f <syscall>
  80178b:	83 c4 18             	add    $0x18,%esp
}
  80178e:	c9                   	leave  
  80178f:	c3                   	ret    

00801790 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801790:	55                   	push   %ebp
  801791:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801793:	8b 55 10             	mov    0x10(%ebp),%edx
  801796:	8b 45 0c             	mov    0xc(%ebp),%eax
  801799:	6a 00                	push   $0x0
  80179b:	6a 00                	push   $0x0
  80179d:	52                   	push   %edx
  80179e:	50                   	push   %eax
  80179f:	ff 75 08             	pushl  0x8(%ebp)
  8017a2:	6a 16                	push   $0x16
  8017a4:	e8 c6 fd ff ff       	call   80156f <syscall>
  8017a9:	83 c4 18             	add    $0x18,%esp
}
  8017ac:	c9                   	leave  
  8017ad:	c3                   	ret    

008017ae <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017ae:	55                   	push   %ebp
  8017af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	52                   	push   %edx
  8017be:	50                   	push   %eax
  8017bf:	6a 17                	push   $0x17
  8017c1:	e8 a9 fd ff ff       	call   80156f <syscall>
  8017c6:	83 c4 18             	add    $0x18,%esp
}
  8017c9:	c9                   	leave  
  8017ca:	c3                   	ret    

008017cb <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017cb:	55                   	push   %ebp
  8017cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	52                   	push   %edx
  8017db:	50                   	push   %eax
  8017dc:	6a 18                	push   $0x18
  8017de:	e8 8c fd ff ff       	call   80156f <syscall>
  8017e3:	83 c4 18             	add    $0x18,%esp
}
  8017e6:	c9                   	leave  
  8017e7:	c3                   	ret    

008017e8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017e8:	55                   	push   %ebp
  8017e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ee:	6a 00                	push   $0x0
  8017f0:	ff 75 14             	pushl  0x14(%ebp)
  8017f3:	ff 75 10             	pushl  0x10(%ebp)
  8017f6:	ff 75 0c             	pushl  0xc(%ebp)
  8017f9:	50                   	push   %eax
  8017fa:	6a 19                	push   $0x19
  8017fc:	e8 6e fd ff ff       	call   80156f <syscall>
  801801:	83 c4 18             	add    $0x18,%esp
}
  801804:	c9                   	leave  
  801805:	c3                   	ret    

00801806 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801806:	55                   	push   %ebp
  801807:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801809:	8b 45 08             	mov    0x8(%ebp),%eax
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	50                   	push   %eax
  801815:	6a 1a                	push   $0x1a
  801817:	e8 53 fd ff ff       	call   80156f <syscall>
  80181c:	83 c4 18             	add    $0x18,%esp
}
  80181f:	90                   	nop
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801825:	8b 45 08             	mov    0x8(%ebp),%eax
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	50                   	push   %eax
  801831:	6a 1b                	push   $0x1b
  801833:	e8 37 fd ff ff       	call   80156f <syscall>
  801838:	83 c4 18             	add    $0x18,%esp
}
  80183b:	c9                   	leave  
  80183c:	c3                   	ret    

0080183d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80183d:	55                   	push   %ebp
  80183e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 05                	push   $0x5
  80184c:	e8 1e fd ff ff       	call   80156f <syscall>
  801851:	83 c4 18             	add    $0x18,%esp
}
  801854:	c9                   	leave  
  801855:	c3                   	ret    

00801856 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801856:	55                   	push   %ebp
  801857:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 06                	push   $0x6
  801865:	e8 05 fd ff ff       	call   80156f <syscall>
  80186a:	83 c4 18             	add    $0x18,%esp
}
  80186d:	c9                   	leave  
  80186e:	c3                   	ret    

0080186f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80186f:	55                   	push   %ebp
  801870:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 07                	push   $0x7
  80187e:	e8 ec fc ff ff       	call   80156f <syscall>
  801883:	83 c4 18             	add    $0x18,%esp
}
  801886:	c9                   	leave  
  801887:	c3                   	ret    

00801888 <sys_exit_env>:


void sys_exit_env(void)
{
  801888:	55                   	push   %ebp
  801889:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 1c                	push   $0x1c
  801897:	e8 d3 fc ff ff       	call   80156f <syscall>
  80189c:	83 c4 18             	add    $0x18,%esp
}
  80189f:	90                   	nop
  8018a0:	c9                   	leave  
  8018a1:	c3                   	ret    

008018a2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018a2:	55                   	push   %ebp
  8018a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	ff 75 10             	pushl  0x10(%ebp)
  8018ac:	ff 75 0c             	pushl  0xc(%ebp)
  8018af:	ff 75 08             	pushl  0x8(%ebp)
  8018b2:	6a 13                	push   $0x13
  8018b4:	e8 b6 fc ff ff       	call   80156f <syscall>
  8018b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bc:	90                   	nop
}
  8018bd:	c9                   	leave  
  8018be:	c3                   	ret    

008018bf <sys_rcr2>:
uint32 sys_rcr2()
{
  8018bf:	55                   	push   %ebp
  8018c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018c2:	6a 00                	push   $0x0
  8018c4:	6a 00                	push   $0x0
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 1e                	push   $0x1e
  8018ce:	e8 9c fc ff ff       	call   80156f <syscall>
  8018d3:	83 c4 18             	add    $0x18,%esp
}
  8018d6:	c9                   	leave  
  8018d7:	c3                   	ret    

008018d8 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018d8:	55                   	push   %ebp
  8018d9:	89 e5                	mov    %esp,%ebp
  8018db:	83 ec 04             	sub    $0x4,%esp
  8018de:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018e4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018e8:	6a 00                	push   $0x0
  8018ea:	6a 00                	push   $0x0
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	50                   	push   %eax
  8018f1:	6a 1f                	push   $0x1f
  8018f3:	e8 77 fc ff ff       	call   80156f <syscall>
  8018f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018fb:	90                   	nop
}
  8018fc:	c9                   	leave  
  8018fd:	c3                   	ret    

008018fe <rsttst>:
void rsttst()
{
  8018fe:	55                   	push   %ebp
  8018ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801901:	6a 00                	push   $0x0
  801903:	6a 00                	push   $0x0
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	6a 21                	push   $0x21
  80190d:	e8 5d fc ff ff       	call   80156f <syscall>
  801912:	83 c4 18             	add    $0x18,%esp
	return ;
  801915:	90                   	nop
}
  801916:	c9                   	leave  
  801917:	c3                   	ret    

00801918 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801918:	55                   	push   %ebp
  801919:	89 e5                	mov    %esp,%ebp
  80191b:	83 ec 04             	sub    $0x4,%esp
  80191e:	8b 45 14             	mov    0x14(%ebp),%eax
  801921:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801924:	8b 55 18             	mov    0x18(%ebp),%edx
  801927:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80192b:	52                   	push   %edx
  80192c:	50                   	push   %eax
  80192d:	ff 75 10             	pushl  0x10(%ebp)
  801930:	ff 75 0c             	pushl  0xc(%ebp)
  801933:	ff 75 08             	pushl  0x8(%ebp)
  801936:	6a 20                	push   $0x20
  801938:	e8 32 fc ff ff       	call   80156f <syscall>
  80193d:	83 c4 18             	add    $0x18,%esp
	return ;
  801940:	90                   	nop
}
  801941:	c9                   	leave  
  801942:	c3                   	ret    

00801943 <chktst>:
void chktst(uint32 n)
{
  801943:	55                   	push   %ebp
  801944:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801946:	6a 00                	push   $0x0
  801948:	6a 00                	push   $0x0
  80194a:	6a 00                	push   $0x0
  80194c:	6a 00                	push   $0x0
  80194e:	ff 75 08             	pushl  0x8(%ebp)
  801951:	6a 22                	push   $0x22
  801953:	e8 17 fc ff ff       	call   80156f <syscall>
  801958:	83 c4 18             	add    $0x18,%esp
	return ;
  80195b:	90                   	nop
}
  80195c:	c9                   	leave  
  80195d:	c3                   	ret    

0080195e <inctst>:

void inctst()
{
  80195e:	55                   	push   %ebp
  80195f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801961:	6a 00                	push   $0x0
  801963:	6a 00                	push   $0x0
  801965:	6a 00                	push   $0x0
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	6a 23                	push   $0x23
  80196d:	e8 fd fb ff ff       	call   80156f <syscall>
  801972:	83 c4 18             	add    $0x18,%esp
	return ;
  801975:	90                   	nop
}
  801976:	c9                   	leave  
  801977:	c3                   	ret    

00801978 <gettst>:
uint32 gettst()
{
  801978:	55                   	push   %ebp
  801979:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80197b:	6a 00                	push   $0x0
  80197d:	6a 00                	push   $0x0
  80197f:	6a 00                	push   $0x0
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 24                	push   $0x24
  801987:	e8 e3 fb ff ff       	call   80156f <syscall>
  80198c:	83 c4 18             	add    $0x18,%esp
}
  80198f:	c9                   	leave  
  801990:	c3                   	ret    

00801991 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801991:	55                   	push   %ebp
  801992:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801994:	6a 00                	push   $0x0
  801996:	6a 00                	push   $0x0
  801998:	6a 00                	push   $0x0
  80199a:	6a 00                	push   $0x0
  80199c:	6a 00                	push   $0x0
  80199e:	6a 25                	push   $0x25
  8019a0:	e8 ca fb ff ff       	call   80156f <syscall>
  8019a5:	83 c4 18             	add    $0x18,%esp
  8019a8:	a3 38 f1 98 00       	mov    %eax,0x98f138
	return uheapPlaceStrategy ;
  8019ad:	a1 38 f1 98 00       	mov    0x98f138,%eax
}
  8019b2:	c9                   	leave  
  8019b3:	c3                   	ret    

008019b4 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019b4:	55                   	push   %ebp
  8019b5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ba:	a3 38 f1 98 00       	mov    %eax,0x98f138
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	ff 75 08             	pushl  0x8(%ebp)
  8019ca:	6a 26                	push   $0x26
  8019cc:	e8 9e fb ff ff       	call   80156f <syscall>
  8019d1:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d4:	90                   	nop
}
  8019d5:	c9                   	leave  
  8019d6:	c3                   	ret    

008019d7 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019d7:	55                   	push   %ebp
  8019d8:	89 e5                	mov    %esp,%ebp
  8019da:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019db:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019de:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e7:	6a 00                	push   $0x0
  8019e9:	53                   	push   %ebx
  8019ea:	51                   	push   %ecx
  8019eb:	52                   	push   %edx
  8019ec:	50                   	push   %eax
  8019ed:	6a 27                	push   $0x27
  8019ef:	e8 7b fb ff ff       	call   80156f <syscall>
  8019f4:	83 c4 18             	add    $0x18,%esp
}
  8019f7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019fa:	c9                   	leave  
  8019fb:	c3                   	ret    

008019fc <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019fc:	55                   	push   %ebp
  8019fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a02:	8b 45 08             	mov    0x8(%ebp),%eax
  801a05:	6a 00                	push   $0x0
  801a07:	6a 00                	push   $0x0
  801a09:	6a 00                	push   $0x0
  801a0b:	52                   	push   %edx
  801a0c:	50                   	push   %eax
  801a0d:	6a 28                	push   $0x28
  801a0f:	e8 5b fb ff ff       	call   80156f <syscall>
  801a14:	83 c4 18             	add    $0x18,%esp
}
  801a17:	c9                   	leave  
  801a18:	c3                   	ret    

00801a19 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a19:	55                   	push   %ebp
  801a1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a1c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a1f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a22:	8b 45 08             	mov    0x8(%ebp),%eax
  801a25:	6a 00                	push   $0x0
  801a27:	51                   	push   %ecx
  801a28:	ff 75 10             	pushl  0x10(%ebp)
  801a2b:	52                   	push   %edx
  801a2c:	50                   	push   %eax
  801a2d:	6a 29                	push   $0x29
  801a2f:	e8 3b fb ff ff       	call   80156f <syscall>
  801a34:	83 c4 18             	add    $0x18,%esp
}
  801a37:	c9                   	leave  
  801a38:	c3                   	ret    

00801a39 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a39:	55                   	push   %ebp
  801a3a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a3c:	6a 00                	push   $0x0
  801a3e:	6a 00                	push   $0x0
  801a40:	ff 75 10             	pushl  0x10(%ebp)
  801a43:	ff 75 0c             	pushl  0xc(%ebp)
  801a46:	ff 75 08             	pushl  0x8(%ebp)
  801a49:	6a 12                	push   $0x12
  801a4b:	e8 1f fb ff ff       	call   80156f <syscall>
  801a50:	83 c4 18             	add    $0x18,%esp
	return ;
  801a53:	90                   	nop
}
  801a54:	c9                   	leave  
  801a55:	c3                   	ret    

00801a56 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a59:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	52                   	push   %edx
  801a66:	50                   	push   %eax
  801a67:	6a 2a                	push   $0x2a
  801a69:	e8 01 fb ff ff       	call   80156f <syscall>
  801a6e:	83 c4 18             	add    $0x18,%esp
	return;
  801a71:	90                   	nop
}
  801a72:	c9                   	leave  
  801a73:	c3                   	ret    

00801a74 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a74:	55                   	push   %ebp
  801a75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a77:	6a 00                	push   $0x0
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	6a 2b                	push   $0x2b
  801a83:	e8 e7 fa ff ff       	call   80156f <syscall>
  801a88:	83 c4 18             	add    $0x18,%esp
}
  801a8b:	c9                   	leave  
  801a8c:	c3                   	ret    

00801a8d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a8d:	55                   	push   %ebp
  801a8e:	89 e5                	mov    %esp,%ebp
  801a90:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a93:	83 ec 04             	sub    $0x4,%esp
  801a96:	68 88 25 80 00       	push   $0x802588
  801a9b:	68 0a 01 00 00       	push   $0x10a
  801aa0:	68 98 25 80 00       	push   $0x802598
  801aa5:	e8 12 e9 ff ff       	call   8003bc <_panic>

00801aaa <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801aaa:	55                   	push   %ebp
  801aab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801aad:	6a 00                	push   $0x0
  801aaf:	6a 00                	push   $0x0
  801ab1:	6a 00                	push   $0x0
  801ab3:	ff 75 0c             	pushl  0xc(%ebp)
  801ab6:	ff 75 08             	pushl  0x8(%ebp)
  801ab9:	6a 33                	push   $0x33
  801abb:	e8 af fa ff ff       	call   80156f <syscall>
  801ac0:	83 c4 18             	add    $0x18,%esp
	return;
  801ac3:	90                   	nop
}
  801ac4:	c9                   	leave  
  801ac5:	c3                   	ret    

00801ac6 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ac6:	55                   	push   %ebp
  801ac7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801ac9:	6a 00                	push   $0x0
  801acb:	6a 00                	push   $0x0
  801acd:	6a 00                	push   $0x0
  801acf:	ff 75 0c             	pushl  0xc(%ebp)
  801ad2:	ff 75 08             	pushl  0x8(%ebp)
  801ad5:	6a 34                	push   $0x34
  801ad7:	e8 93 fa ff ff       	call   80156f <syscall>
  801adc:	83 c4 18             	add    $0x18,%esp
	return ;
  801adf:	90                   	nop
}
  801ae0:	c9                   	leave  
  801ae1:	c3                   	ret    
  801ae2:	66 90                	xchg   %ax,%ax

00801ae4 <__udivdi3>:
  801ae4:	55                   	push   %ebp
  801ae5:	57                   	push   %edi
  801ae6:	56                   	push   %esi
  801ae7:	53                   	push   %ebx
  801ae8:	83 ec 1c             	sub    $0x1c,%esp
  801aeb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801aef:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801af3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801af7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801afb:	89 ca                	mov    %ecx,%edx
  801afd:	89 f8                	mov    %edi,%eax
  801aff:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801b03:	85 f6                	test   %esi,%esi
  801b05:	75 2d                	jne    801b34 <__udivdi3+0x50>
  801b07:	39 cf                	cmp    %ecx,%edi
  801b09:	77 65                	ja     801b70 <__udivdi3+0x8c>
  801b0b:	89 fd                	mov    %edi,%ebp
  801b0d:	85 ff                	test   %edi,%edi
  801b0f:	75 0b                	jne    801b1c <__udivdi3+0x38>
  801b11:	b8 01 00 00 00       	mov    $0x1,%eax
  801b16:	31 d2                	xor    %edx,%edx
  801b18:	f7 f7                	div    %edi
  801b1a:	89 c5                	mov    %eax,%ebp
  801b1c:	31 d2                	xor    %edx,%edx
  801b1e:	89 c8                	mov    %ecx,%eax
  801b20:	f7 f5                	div    %ebp
  801b22:	89 c1                	mov    %eax,%ecx
  801b24:	89 d8                	mov    %ebx,%eax
  801b26:	f7 f5                	div    %ebp
  801b28:	89 cf                	mov    %ecx,%edi
  801b2a:	89 fa                	mov    %edi,%edx
  801b2c:	83 c4 1c             	add    $0x1c,%esp
  801b2f:	5b                   	pop    %ebx
  801b30:	5e                   	pop    %esi
  801b31:	5f                   	pop    %edi
  801b32:	5d                   	pop    %ebp
  801b33:	c3                   	ret    
  801b34:	39 ce                	cmp    %ecx,%esi
  801b36:	77 28                	ja     801b60 <__udivdi3+0x7c>
  801b38:	0f bd fe             	bsr    %esi,%edi
  801b3b:	83 f7 1f             	xor    $0x1f,%edi
  801b3e:	75 40                	jne    801b80 <__udivdi3+0x9c>
  801b40:	39 ce                	cmp    %ecx,%esi
  801b42:	72 0a                	jb     801b4e <__udivdi3+0x6a>
  801b44:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b48:	0f 87 9e 00 00 00    	ja     801bec <__udivdi3+0x108>
  801b4e:	b8 01 00 00 00       	mov    $0x1,%eax
  801b53:	89 fa                	mov    %edi,%edx
  801b55:	83 c4 1c             	add    $0x1c,%esp
  801b58:	5b                   	pop    %ebx
  801b59:	5e                   	pop    %esi
  801b5a:	5f                   	pop    %edi
  801b5b:	5d                   	pop    %ebp
  801b5c:	c3                   	ret    
  801b5d:	8d 76 00             	lea    0x0(%esi),%esi
  801b60:	31 ff                	xor    %edi,%edi
  801b62:	31 c0                	xor    %eax,%eax
  801b64:	89 fa                	mov    %edi,%edx
  801b66:	83 c4 1c             	add    $0x1c,%esp
  801b69:	5b                   	pop    %ebx
  801b6a:	5e                   	pop    %esi
  801b6b:	5f                   	pop    %edi
  801b6c:	5d                   	pop    %ebp
  801b6d:	c3                   	ret    
  801b6e:	66 90                	xchg   %ax,%ax
  801b70:	89 d8                	mov    %ebx,%eax
  801b72:	f7 f7                	div    %edi
  801b74:	31 ff                	xor    %edi,%edi
  801b76:	89 fa                	mov    %edi,%edx
  801b78:	83 c4 1c             	add    $0x1c,%esp
  801b7b:	5b                   	pop    %ebx
  801b7c:	5e                   	pop    %esi
  801b7d:	5f                   	pop    %edi
  801b7e:	5d                   	pop    %ebp
  801b7f:	c3                   	ret    
  801b80:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b85:	89 eb                	mov    %ebp,%ebx
  801b87:	29 fb                	sub    %edi,%ebx
  801b89:	89 f9                	mov    %edi,%ecx
  801b8b:	d3 e6                	shl    %cl,%esi
  801b8d:	89 c5                	mov    %eax,%ebp
  801b8f:	88 d9                	mov    %bl,%cl
  801b91:	d3 ed                	shr    %cl,%ebp
  801b93:	89 e9                	mov    %ebp,%ecx
  801b95:	09 f1                	or     %esi,%ecx
  801b97:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b9b:	89 f9                	mov    %edi,%ecx
  801b9d:	d3 e0                	shl    %cl,%eax
  801b9f:	89 c5                	mov    %eax,%ebp
  801ba1:	89 d6                	mov    %edx,%esi
  801ba3:	88 d9                	mov    %bl,%cl
  801ba5:	d3 ee                	shr    %cl,%esi
  801ba7:	89 f9                	mov    %edi,%ecx
  801ba9:	d3 e2                	shl    %cl,%edx
  801bab:	8b 44 24 08          	mov    0x8(%esp),%eax
  801baf:	88 d9                	mov    %bl,%cl
  801bb1:	d3 e8                	shr    %cl,%eax
  801bb3:	09 c2                	or     %eax,%edx
  801bb5:	89 d0                	mov    %edx,%eax
  801bb7:	89 f2                	mov    %esi,%edx
  801bb9:	f7 74 24 0c          	divl   0xc(%esp)
  801bbd:	89 d6                	mov    %edx,%esi
  801bbf:	89 c3                	mov    %eax,%ebx
  801bc1:	f7 e5                	mul    %ebp
  801bc3:	39 d6                	cmp    %edx,%esi
  801bc5:	72 19                	jb     801be0 <__udivdi3+0xfc>
  801bc7:	74 0b                	je     801bd4 <__udivdi3+0xf0>
  801bc9:	89 d8                	mov    %ebx,%eax
  801bcb:	31 ff                	xor    %edi,%edi
  801bcd:	e9 58 ff ff ff       	jmp    801b2a <__udivdi3+0x46>
  801bd2:	66 90                	xchg   %ax,%ax
  801bd4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bd8:	89 f9                	mov    %edi,%ecx
  801bda:	d3 e2                	shl    %cl,%edx
  801bdc:	39 c2                	cmp    %eax,%edx
  801bde:	73 e9                	jae    801bc9 <__udivdi3+0xe5>
  801be0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801be3:	31 ff                	xor    %edi,%edi
  801be5:	e9 40 ff ff ff       	jmp    801b2a <__udivdi3+0x46>
  801bea:	66 90                	xchg   %ax,%ax
  801bec:	31 c0                	xor    %eax,%eax
  801bee:	e9 37 ff ff ff       	jmp    801b2a <__udivdi3+0x46>
  801bf3:	90                   	nop

00801bf4 <__umoddi3>:
  801bf4:	55                   	push   %ebp
  801bf5:	57                   	push   %edi
  801bf6:	56                   	push   %esi
  801bf7:	53                   	push   %ebx
  801bf8:	83 ec 1c             	sub    $0x1c,%esp
  801bfb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bff:	8b 74 24 34          	mov    0x34(%esp),%esi
  801c03:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c07:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801c0b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c0f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c13:	89 f3                	mov    %esi,%ebx
  801c15:	89 fa                	mov    %edi,%edx
  801c17:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c1b:	89 34 24             	mov    %esi,(%esp)
  801c1e:	85 c0                	test   %eax,%eax
  801c20:	75 1a                	jne    801c3c <__umoddi3+0x48>
  801c22:	39 f7                	cmp    %esi,%edi
  801c24:	0f 86 a2 00 00 00    	jbe    801ccc <__umoddi3+0xd8>
  801c2a:	89 c8                	mov    %ecx,%eax
  801c2c:	89 f2                	mov    %esi,%edx
  801c2e:	f7 f7                	div    %edi
  801c30:	89 d0                	mov    %edx,%eax
  801c32:	31 d2                	xor    %edx,%edx
  801c34:	83 c4 1c             	add    $0x1c,%esp
  801c37:	5b                   	pop    %ebx
  801c38:	5e                   	pop    %esi
  801c39:	5f                   	pop    %edi
  801c3a:	5d                   	pop    %ebp
  801c3b:	c3                   	ret    
  801c3c:	39 f0                	cmp    %esi,%eax
  801c3e:	0f 87 ac 00 00 00    	ja     801cf0 <__umoddi3+0xfc>
  801c44:	0f bd e8             	bsr    %eax,%ebp
  801c47:	83 f5 1f             	xor    $0x1f,%ebp
  801c4a:	0f 84 ac 00 00 00    	je     801cfc <__umoddi3+0x108>
  801c50:	bf 20 00 00 00       	mov    $0x20,%edi
  801c55:	29 ef                	sub    %ebp,%edi
  801c57:	89 fe                	mov    %edi,%esi
  801c59:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c5d:	89 e9                	mov    %ebp,%ecx
  801c5f:	d3 e0                	shl    %cl,%eax
  801c61:	89 d7                	mov    %edx,%edi
  801c63:	89 f1                	mov    %esi,%ecx
  801c65:	d3 ef                	shr    %cl,%edi
  801c67:	09 c7                	or     %eax,%edi
  801c69:	89 e9                	mov    %ebp,%ecx
  801c6b:	d3 e2                	shl    %cl,%edx
  801c6d:	89 14 24             	mov    %edx,(%esp)
  801c70:	89 d8                	mov    %ebx,%eax
  801c72:	d3 e0                	shl    %cl,%eax
  801c74:	89 c2                	mov    %eax,%edx
  801c76:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c7a:	d3 e0                	shl    %cl,%eax
  801c7c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c80:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c84:	89 f1                	mov    %esi,%ecx
  801c86:	d3 e8                	shr    %cl,%eax
  801c88:	09 d0                	or     %edx,%eax
  801c8a:	d3 eb                	shr    %cl,%ebx
  801c8c:	89 da                	mov    %ebx,%edx
  801c8e:	f7 f7                	div    %edi
  801c90:	89 d3                	mov    %edx,%ebx
  801c92:	f7 24 24             	mull   (%esp)
  801c95:	89 c6                	mov    %eax,%esi
  801c97:	89 d1                	mov    %edx,%ecx
  801c99:	39 d3                	cmp    %edx,%ebx
  801c9b:	0f 82 87 00 00 00    	jb     801d28 <__umoddi3+0x134>
  801ca1:	0f 84 91 00 00 00    	je     801d38 <__umoddi3+0x144>
  801ca7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801cab:	29 f2                	sub    %esi,%edx
  801cad:	19 cb                	sbb    %ecx,%ebx
  801caf:	89 d8                	mov    %ebx,%eax
  801cb1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801cb5:	d3 e0                	shl    %cl,%eax
  801cb7:	89 e9                	mov    %ebp,%ecx
  801cb9:	d3 ea                	shr    %cl,%edx
  801cbb:	09 d0                	or     %edx,%eax
  801cbd:	89 e9                	mov    %ebp,%ecx
  801cbf:	d3 eb                	shr    %cl,%ebx
  801cc1:	89 da                	mov    %ebx,%edx
  801cc3:	83 c4 1c             	add    $0x1c,%esp
  801cc6:	5b                   	pop    %ebx
  801cc7:	5e                   	pop    %esi
  801cc8:	5f                   	pop    %edi
  801cc9:	5d                   	pop    %ebp
  801cca:	c3                   	ret    
  801ccb:	90                   	nop
  801ccc:	89 fd                	mov    %edi,%ebp
  801cce:	85 ff                	test   %edi,%edi
  801cd0:	75 0b                	jne    801cdd <__umoddi3+0xe9>
  801cd2:	b8 01 00 00 00       	mov    $0x1,%eax
  801cd7:	31 d2                	xor    %edx,%edx
  801cd9:	f7 f7                	div    %edi
  801cdb:	89 c5                	mov    %eax,%ebp
  801cdd:	89 f0                	mov    %esi,%eax
  801cdf:	31 d2                	xor    %edx,%edx
  801ce1:	f7 f5                	div    %ebp
  801ce3:	89 c8                	mov    %ecx,%eax
  801ce5:	f7 f5                	div    %ebp
  801ce7:	89 d0                	mov    %edx,%eax
  801ce9:	e9 44 ff ff ff       	jmp    801c32 <__umoddi3+0x3e>
  801cee:	66 90                	xchg   %ax,%ax
  801cf0:	89 c8                	mov    %ecx,%eax
  801cf2:	89 f2                	mov    %esi,%edx
  801cf4:	83 c4 1c             	add    $0x1c,%esp
  801cf7:	5b                   	pop    %ebx
  801cf8:	5e                   	pop    %esi
  801cf9:	5f                   	pop    %edi
  801cfa:	5d                   	pop    %ebp
  801cfb:	c3                   	ret    
  801cfc:	3b 04 24             	cmp    (%esp),%eax
  801cff:	72 06                	jb     801d07 <__umoddi3+0x113>
  801d01:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801d05:	77 0f                	ja     801d16 <__umoddi3+0x122>
  801d07:	89 f2                	mov    %esi,%edx
  801d09:	29 f9                	sub    %edi,%ecx
  801d0b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d0f:	89 14 24             	mov    %edx,(%esp)
  801d12:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d16:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d1a:	8b 14 24             	mov    (%esp),%edx
  801d1d:	83 c4 1c             	add    $0x1c,%esp
  801d20:	5b                   	pop    %ebx
  801d21:	5e                   	pop    %esi
  801d22:	5f                   	pop    %edi
  801d23:	5d                   	pop    %ebp
  801d24:	c3                   	ret    
  801d25:	8d 76 00             	lea    0x0(%esi),%esi
  801d28:	2b 04 24             	sub    (%esp),%eax
  801d2b:	19 fa                	sbb    %edi,%edx
  801d2d:	89 d1                	mov    %edx,%ecx
  801d2f:	89 c6                	mov    %eax,%esi
  801d31:	e9 71 ff ff ff       	jmp    801ca7 <__umoddi3+0xb3>
  801d36:	66 90                	xchg   %ax,%ax
  801d38:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d3c:	72 ea                	jb     801d28 <__umoddi3+0x134>
  801d3e:	89 d9                	mov    %ebx,%ecx
  801d40:	e9 62 ff ff ff       	jmp    801ca7 <__umoddi3+0xb3>
