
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
  800056:	e8 bd 19 00 00       	call   801a18 <sys_check_WS_list>
  80005b:	83 c4 10             	add    $0x10,%esp
  80005e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("INITIAL PAGE WS entry checking failed! Review size of the WS!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800061:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  800065:	74 14                	je     80007b <_main+0x43>
  800067:	83 ec 04             	sub    $0x4,%esp
  80006a:	68 60 1d 80 00       	push   $0x801d60
  80006f:	6a 22                	push   $0x22
  800071:	68 d4 1d 80 00       	push   $0x801dd4
  800076:	e8 40 03 00 00       	call   8003bb <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	int freePages = sys_calculate_free_frames();
  80007b:	e8 0d 16 00 00       	call   80168d <sys_calculate_free_frames>
  800080:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800083:	e8 50 16 00 00       	call   8016d8 <sys_pf_calculate_allocated_pages>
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
  8000e1:	e8 32 19 00 00       	call   801a18 <sys_check_WS_list>
  8000e6:	83 c4 10             	add    $0x10,%esp
  8000e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (found != 1) panic("Page FIFO algo failed.. trace it by printing WS before and after page fault");
  8000ec:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  8000f0:	74 14                	je     800106 <_main+0xce>
  8000f2:	83 ec 04             	sub    $0x4,%esp
  8000f5:	68 f8 1d 80 00       	push   $0x801df8
  8000fa:	6a 41                	push   $0x41
  8000fc:	68 d4 1d 80 00       	push   $0x801dd4
  800101:	e8 b5 02 00 00       	call   8003bb <_panic>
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
  800121:	e8 95 02 00 00       	call   8003bb <_panic>
		if (garbage5 != *__ptr__2) panic("test failed!");
  800126:	a1 04 30 80 00       	mov    0x803004,%eax
  80012b:	8a 00                	mov    (%eax),%al
  80012d:	3a 45 f6             	cmp    -0xa(%ebp),%al
  800130:	74 14                	je     800146 <_main+0x10e>
  800132:	83 ec 04             	sub    $0x4,%esp
  800135:	68 44 1e 80 00       	push   $0x801e44
  80013a:	6a 45                	push   $0x45
  80013c:	68 d4 1d 80 00       	push   $0x801dd4
  800141:	e8 75 02 00 00       	call   8003bb <_panic>
	}
	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [FIFO 1] is completed successfully\n");
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	68 54 1e 80 00       	push   $0x801e54
  80014e:	6a 0a                	push   $0xa
  800150:	e8 61 05 00 00       	call   8006b6 <cprintf_colored>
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
  800167:	e8 e9 16 00 00       	call   801855 <sys_getenvindex>
  80016c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80016f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800172:	89 d0                	mov    %edx,%eax
  800174:	c1 e0 03             	shl    $0x3,%eax
  800177:	01 d0                	add    %edx,%eax
  800179:	c1 e0 07             	shl    $0x7,%eax
  80017c:	29 d0                	sub    %edx,%eax
  80017e:	c1 e0 02             	shl    $0x2,%eax
  800181:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800186:	a3 a0 30 80 00       	mov    %eax,0x8030a0

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80018b:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800190:	8a 40 10             	mov    0x10(%eax),%al
  800193:	84 c0                	test   %al,%al
  800195:	74 0d                	je     8001a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800197:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80019c:	83 c0 10             	add    $0x10,%eax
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
  8001cc:	0f 84 b7 01 00 00    	je     800389 <libmain+0x22e>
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
  800210:	e8 40 18 00 00       	call   801a55 <sys_utilities>
  800215:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800218:	e8 c0 13 00 00       	call   8015dd <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80021d:	83 ec 0c             	sub    $0xc,%esp
  800220:	68 bc 1e 80 00       	push   $0x801ebc
  800225:	e8 5f 04 00 00       	call   800689 <cprintf>
  80022a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80022d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800230:	85 c0                	test   %eax,%eax
  800232:	74 58                	je     80028c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800234:	e8 3a 18 00 00       	call   801a73 <sys_get_optimal_num_faults>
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
  80026f:	e8 e1 17 00 00       	call   801a55 <sys_utilities>
  800274:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	ff 75 dc             	pushl  -0x24(%ebp)
  80027d:	68 e4 1e 80 00       	push   $0x801ee4
  800282:	e8 02 04 00 00       	call   800689 <cprintf>
  800287:	83 c4 10             	add    $0x10,%esp
  80028a:	eb 59                	jmp    8002e5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80028c:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800291:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800297:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80029c:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8002a2:	83 ec 04             	sub    $0x4,%esp
  8002a5:	52                   	push   %edx
  8002a6:	50                   	push   %eax
  8002a7:	68 08 1f 80 00       	push   $0x801f08
  8002ac:	e8 d8 03 00 00       	call   800689 <cprintf>
  8002b1:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002b4:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002b9:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8002bf:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002c4:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8002ca:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002cf:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002d5:	51                   	push   %ecx
  8002d6:	52                   	push   %edx
  8002d7:	50                   	push   %eax
  8002d8:	68 30 1f 80 00       	push   $0x801f30
  8002dd:	e8 a7 03 00 00       	call   800689 <cprintf>
  8002e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002e5:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8002ea:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002f0:	83 ec 08             	sub    $0x8,%esp
  8002f3:	50                   	push   %eax
  8002f4:	68 88 1f 80 00       	push   $0x801f88
  8002f9:	e8 8b 03 00 00       	call   800689 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800301:	83 ec 0c             	sub    $0xc,%esp
  800304:	68 9c 1f 80 00       	push   $0x801f9c
  800309:	e8 7b 03 00 00       	call   800689 <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800311:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800318:	eb 28                	jmp    800342 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80031a:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80031f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800322:	81 c2 74 04 00 00    	add    $0x474,%edx
  800328:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80032b:	83 ec 04             	sub    $0x4,%esp
  80032e:	50                   	push   %eax
  80032f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800332:	68 b3 1f 80 00       	push   $0x801fb3
  800337:	e8 4d 03 00 00       	call   800689 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80033f:	ff 45 e4             	incl   -0x1c(%ebp)
  800342:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800346:	7e d2                	jle    80031a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800348:	83 ec 0c             	sub    $0xc,%esp
  80034b:	68 c2 1f 80 00       	push   $0x801fc2
  800350:	e8 34 03 00 00       	call   800689 <cprintf>
  800355:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800358:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80035d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800363:	83 ec 08             	sub    $0x8,%esp
  800366:	50                   	push   %eax
  800367:	68 c6 1f 80 00       	push   $0x801fc6
  80036c:	e8 18 03 00 00       	call   800689 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800374:	83 ec 0c             	sub    $0xc,%esp
  800377:	68 bc 1e 80 00       	push   $0x801ebc
  80037c:	e8 08 03 00 00       	call   800689 <cprintf>
  800381:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800384:	e8 6e 12 00 00       	call   8015f7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800389:	e8 1f 00 00 00       	call   8003ad <exit>
}
  80038e:	90                   	nop
  80038f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800392:	5b                   	pop    %ebx
  800393:	5e                   	pop    %esi
  800394:	5f                   	pop    %edi
  800395:	5d                   	pop    %ebp
  800396:	c3                   	ret    

00800397 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800397:	55                   	push   %ebp
  800398:	89 e5                	mov    %esp,%ebp
  80039a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80039d:	83 ec 0c             	sub    $0xc,%esp
  8003a0:	6a 00                	push   $0x0
  8003a2:	e8 7a 14 00 00       	call   801821 <sys_destroy_env>
  8003a7:	83 c4 10             	add    $0x10,%esp
}
  8003aa:	90                   	nop
  8003ab:	c9                   	leave  
  8003ac:	c3                   	ret    

008003ad <exit>:

void
exit(void)
{
  8003ad:	55                   	push   %ebp
  8003ae:	89 e5                	mov    %esp,%ebp
  8003b0:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003b3:	e8 cf 14 00 00       	call   801887 <sys_exit_env>
}
  8003b8:	90                   	nop
  8003b9:	c9                   	leave  
  8003ba:	c3                   	ret    

008003bb <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003bb:	55                   	push   %ebp
  8003bc:	89 e5                	mov    %esp,%ebp
  8003be:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003c1:	8d 45 10             	lea    0x10(%ebp),%eax
  8003c4:	83 c0 04             	add    $0x4,%eax
  8003c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003ca:	a1 c8 f1 80 00       	mov    0x80f1c8,%eax
  8003cf:	85 c0                	test   %eax,%eax
  8003d1:	74 16                	je     8003e9 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003d3:	a1 c8 f1 80 00       	mov    0x80f1c8,%eax
  8003d8:	83 ec 08             	sub    $0x8,%esp
  8003db:	50                   	push   %eax
  8003dc:	68 a8 20 80 00       	push   $0x8020a8
  8003e1:	e8 a3 02 00 00       	call   800689 <cprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003e9:	a1 90 30 80 00       	mov    0x803090,%eax
  8003ee:	83 ec 0c             	sub    $0xc,%esp
  8003f1:	ff 75 0c             	pushl  0xc(%ebp)
  8003f4:	ff 75 08             	pushl  0x8(%ebp)
  8003f7:	50                   	push   %eax
  8003f8:	68 b0 20 80 00       	push   $0x8020b0
  8003fd:	6a 74                	push   $0x74
  8003ff:	e8 b2 02 00 00       	call   8006b6 <cprintf_colored>
  800404:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800407:	8b 45 10             	mov    0x10(%ebp),%eax
  80040a:	83 ec 08             	sub    $0x8,%esp
  80040d:	ff 75 f4             	pushl  -0xc(%ebp)
  800410:	50                   	push   %eax
  800411:	e8 04 02 00 00       	call   80061a <vcprintf>
  800416:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800419:	83 ec 08             	sub    $0x8,%esp
  80041c:	6a 00                	push   $0x0
  80041e:	68 d8 20 80 00       	push   $0x8020d8
  800423:	e8 f2 01 00 00       	call   80061a <vcprintf>
  800428:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80042b:	e8 7d ff ff ff       	call   8003ad <exit>

	// should not return here
	while (1) ;
  800430:	eb fe                	jmp    800430 <_panic+0x75>

00800432 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800432:	55                   	push   %ebp
  800433:	89 e5                	mov    %esp,%ebp
  800435:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800438:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80043d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800443:	8b 45 0c             	mov    0xc(%ebp),%eax
  800446:	39 c2                	cmp    %eax,%edx
  800448:	74 14                	je     80045e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80044a:	83 ec 04             	sub    $0x4,%esp
  80044d:	68 dc 20 80 00       	push   $0x8020dc
  800452:	6a 26                	push   $0x26
  800454:	68 28 21 80 00       	push   $0x802128
  800459:	e8 5d ff ff ff       	call   8003bb <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80045e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800465:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80046c:	e9 c5 00 00 00       	jmp    800536 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800471:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800474:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047b:	8b 45 08             	mov    0x8(%ebp),%eax
  80047e:	01 d0                	add    %edx,%eax
  800480:	8b 00                	mov    (%eax),%eax
  800482:	85 c0                	test   %eax,%eax
  800484:	75 08                	jne    80048e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800486:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800489:	e9 a5 00 00 00       	jmp    800533 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80048e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800495:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80049c:	eb 69                	jmp    800507 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80049e:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004a3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004a9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004ac:	89 d0                	mov    %edx,%eax
  8004ae:	01 c0                	add    %eax,%eax
  8004b0:	01 d0                	add    %edx,%eax
  8004b2:	c1 e0 03             	shl    $0x3,%eax
  8004b5:	01 c8                	add    %ecx,%eax
  8004b7:	8a 40 04             	mov    0x4(%eax),%al
  8004ba:	84 c0                	test   %al,%al
  8004bc:	75 46                	jne    800504 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004be:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  8004c3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004c9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004cc:	89 d0                	mov    %edx,%eax
  8004ce:	01 c0                	add    %eax,%eax
  8004d0:	01 d0                	add    %edx,%eax
  8004d2:	c1 e0 03             	shl    $0x3,%eax
  8004d5:	01 c8                	add    %ecx,%eax
  8004d7:	8b 00                	mov    (%eax),%eax
  8004d9:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004dc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004df:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004e4:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e9:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f3:	01 c8                	add    %ecx,%eax
  8004f5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004f7:	39 c2                	cmp    %eax,%edx
  8004f9:	75 09                	jne    800504 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004fb:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800502:	eb 15                	jmp    800519 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800504:	ff 45 e8             	incl   -0x18(%ebp)
  800507:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80050c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800512:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800515:	39 c2                	cmp    %eax,%edx
  800517:	77 85                	ja     80049e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800519:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80051d:	75 14                	jne    800533 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80051f:	83 ec 04             	sub    $0x4,%esp
  800522:	68 34 21 80 00       	push   $0x802134
  800527:	6a 3a                	push   $0x3a
  800529:	68 28 21 80 00       	push   $0x802128
  80052e:	e8 88 fe ff ff       	call   8003bb <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800533:	ff 45 f0             	incl   -0x10(%ebp)
  800536:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800539:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80053c:	0f 8c 2f ff ff ff    	jl     800471 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800542:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800549:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800550:	eb 26                	jmp    800578 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800552:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  800557:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80055d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800560:	89 d0                	mov    %edx,%eax
  800562:	01 c0                	add    %eax,%eax
  800564:	01 d0                	add    %edx,%eax
  800566:	c1 e0 03             	shl    $0x3,%eax
  800569:	01 c8                	add    %ecx,%eax
  80056b:	8a 40 04             	mov    0x4(%eax),%al
  80056e:	3c 01                	cmp    $0x1,%al
  800570:	75 03                	jne    800575 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800572:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800575:	ff 45 e0             	incl   -0x20(%ebp)
  800578:	a1 a0 30 80 00       	mov    0x8030a0,%eax
  80057d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800583:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800586:	39 c2                	cmp    %eax,%edx
  800588:	77 c8                	ja     800552 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80058a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80058d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800590:	74 14                	je     8005a6 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800592:	83 ec 04             	sub    $0x4,%esp
  800595:	68 88 21 80 00       	push   $0x802188
  80059a:	6a 44                	push   $0x44
  80059c:	68 28 21 80 00       	push   $0x802128
  8005a1:	e8 15 fe ff ff       	call   8003bb <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005a6:	90                   	nop
  8005a7:	c9                   	leave  
  8005a8:	c3                   	ret    

008005a9 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005a9:	55                   	push   %ebp
  8005aa:	89 e5                	mov    %esp,%ebp
  8005ac:	53                   	push   %ebx
  8005ad:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b3:	8b 00                	mov    (%eax),%eax
  8005b5:	8d 48 01             	lea    0x1(%eax),%ecx
  8005b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005bb:	89 0a                	mov    %ecx,(%edx)
  8005bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8005c0:	88 d1                	mov    %dl,%cl
  8005c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005c5:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005cc:	8b 00                	mov    (%eax),%eax
  8005ce:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005d3:	75 30                	jne    800605 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005d5:	8b 15 cc f1 80 00    	mov    0x80f1cc,%edx
  8005db:	a0 c0 30 80 00       	mov    0x8030c0,%al
  8005e0:	0f b6 c0             	movzbl %al,%eax
  8005e3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005e6:	8b 09                	mov    (%ecx),%ecx
  8005e8:	89 cb                	mov    %ecx,%ebx
  8005ea:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005ed:	83 c1 08             	add    $0x8,%ecx
  8005f0:	52                   	push   %edx
  8005f1:	50                   	push   %eax
  8005f2:	53                   	push   %ebx
  8005f3:	51                   	push   %ecx
  8005f4:	e8 a0 0f 00 00       	call   801599 <sys_cputs>
  8005f9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ff:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800605:	8b 45 0c             	mov    0xc(%ebp),%eax
  800608:	8b 40 04             	mov    0x4(%eax),%eax
  80060b:	8d 50 01             	lea    0x1(%eax),%edx
  80060e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800611:	89 50 04             	mov    %edx,0x4(%eax)
}
  800614:	90                   	nop
  800615:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800618:	c9                   	leave  
  800619:	c3                   	ret    

0080061a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80061a:	55                   	push   %ebp
  80061b:	89 e5                	mov    %esp,%ebp
  80061d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800623:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80062a:	00 00 00 
	b.cnt = 0;
  80062d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800634:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800637:	ff 75 0c             	pushl  0xc(%ebp)
  80063a:	ff 75 08             	pushl  0x8(%ebp)
  80063d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800643:	50                   	push   %eax
  800644:	68 a9 05 80 00       	push   $0x8005a9
  800649:	e8 5a 02 00 00       	call   8008a8 <vprintfmt>
  80064e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800651:	8b 15 cc f1 80 00    	mov    0x80f1cc,%edx
  800657:	a0 c0 30 80 00       	mov    0x8030c0,%al
  80065c:	0f b6 c0             	movzbl %al,%eax
  80065f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800665:	52                   	push   %edx
  800666:	50                   	push   %eax
  800667:	51                   	push   %ecx
  800668:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80066e:	83 c0 08             	add    $0x8,%eax
  800671:	50                   	push   %eax
  800672:	e8 22 0f 00 00       	call   801599 <sys_cputs>
  800677:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80067a:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
	return b.cnt;
  800681:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800687:	c9                   	leave  
  800688:	c3                   	ret    

00800689 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800689:	55                   	push   %ebp
  80068a:	89 e5                	mov    %esp,%ebp
  80068c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80068f:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	va_start(ap, fmt);
  800696:	8d 45 0c             	lea    0xc(%ebp),%eax
  800699:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	83 ec 08             	sub    $0x8,%esp
  8006a2:	ff 75 f4             	pushl  -0xc(%ebp)
  8006a5:	50                   	push   %eax
  8006a6:	e8 6f ff ff ff       	call   80061a <vcprintf>
  8006ab:	83 c4 10             	add    $0x10,%esp
  8006ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006b4:	c9                   	leave  
  8006b5:	c3                   	ret    

008006b6 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006b6:	55                   	push   %ebp
  8006b7:	89 e5                	mov    %esp,%ebp
  8006b9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006bc:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c6:	c1 e0 08             	shl    $0x8,%eax
  8006c9:	a3 cc f1 80 00       	mov    %eax,0x80f1cc
	va_start(ap, fmt);
  8006ce:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006d1:	83 c0 04             	add    $0x4,%eax
  8006d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006da:	83 ec 08             	sub    $0x8,%esp
  8006dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e0:	50                   	push   %eax
  8006e1:	e8 34 ff ff ff       	call   80061a <vcprintf>
  8006e6:	83 c4 10             	add    $0x10,%esp
  8006e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006ec:	c7 05 cc f1 80 00 00 	movl   $0x700,0x80f1cc
  8006f3:	07 00 00 

	return cnt;
  8006f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006f9:	c9                   	leave  
  8006fa:	c3                   	ret    

008006fb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006fb:	55                   	push   %ebp
  8006fc:	89 e5                	mov    %esp,%ebp
  8006fe:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800701:	e8 d7 0e 00 00       	call   8015dd <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800706:	8d 45 0c             	lea    0xc(%ebp),%eax
  800709:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80070c:	8b 45 08             	mov    0x8(%ebp),%eax
  80070f:	83 ec 08             	sub    $0x8,%esp
  800712:	ff 75 f4             	pushl  -0xc(%ebp)
  800715:	50                   	push   %eax
  800716:	e8 ff fe ff ff       	call   80061a <vcprintf>
  80071b:	83 c4 10             	add    $0x10,%esp
  80071e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800721:	e8 d1 0e 00 00       	call   8015f7 <sys_unlock_cons>
	return cnt;
  800726:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800729:	c9                   	leave  
  80072a:	c3                   	ret    

0080072b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80072b:	55                   	push   %ebp
  80072c:	89 e5                	mov    %esp,%ebp
  80072e:	53                   	push   %ebx
  80072f:	83 ec 14             	sub    $0x14,%esp
  800732:	8b 45 10             	mov    0x10(%ebp),%eax
  800735:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800738:	8b 45 14             	mov    0x14(%ebp),%eax
  80073b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80073e:	8b 45 18             	mov    0x18(%ebp),%eax
  800741:	ba 00 00 00 00       	mov    $0x0,%edx
  800746:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800749:	77 55                	ja     8007a0 <printnum+0x75>
  80074b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80074e:	72 05                	jb     800755 <printnum+0x2a>
  800750:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800753:	77 4b                	ja     8007a0 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800755:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800758:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80075b:	8b 45 18             	mov    0x18(%ebp),%eax
  80075e:	ba 00 00 00 00       	mov    $0x0,%edx
  800763:	52                   	push   %edx
  800764:	50                   	push   %eax
  800765:	ff 75 f4             	pushl  -0xc(%ebp)
  800768:	ff 75 f0             	pushl  -0x10(%ebp)
  80076b:	e8 74 13 00 00       	call   801ae4 <__udivdi3>
  800770:	83 c4 10             	add    $0x10,%esp
  800773:	83 ec 04             	sub    $0x4,%esp
  800776:	ff 75 20             	pushl  0x20(%ebp)
  800779:	53                   	push   %ebx
  80077a:	ff 75 18             	pushl  0x18(%ebp)
  80077d:	52                   	push   %edx
  80077e:	50                   	push   %eax
  80077f:	ff 75 0c             	pushl  0xc(%ebp)
  800782:	ff 75 08             	pushl  0x8(%ebp)
  800785:	e8 a1 ff ff ff       	call   80072b <printnum>
  80078a:	83 c4 20             	add    $0x20,%esp
  80078d:	eb 1a                	jmp    8007a9 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80078f:	83 ec 08             	sub    $0x8,%esp
  800792:	ff 75 0c             	pushl  0xc(%ebp)
  800795:	ff 75 20             	pushl  0x20(%ebp)
  800798:	8b 45 08             	mov    0x8(%ebp),%eax
  80079b:	ff d0                	call   *%eax
  80079d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007a0:	ff 4d 1c             	decl   0x1c(%ebp)
  8007a3:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007a7:	7f e6                	jg     80078f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007a9:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007ac:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007b7:	53                   	push   %ebx
  8007b8:	51                   	push   %ecx
  8007b9:	52                   	push   %edx
  8007ba:	50                   	push   %eax
  8007bb:	e8 34 14 00 00       	call   801bf4 <__umoddi3>
  8007c0:	83 c4 10             	add    $0x10,%esp
  8007c3:	05 f4 23 80 00       	add    $0x8023f4,%eax
  8007c8:	8a 00                	mov    (%eax),%al
  8007ca:	0f be c0             	movsbl %al,%eax
  8007cd:	83 ec 08             	sub    $0x8,%esp
  8007d0:	ff 75 0c             	pushl  0xc(%ebp)
  8007d3:	50                   	push   %eax
  8007d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d7:	ff d0                	call   *%eax
  8007d9:	83 c4 10             	add    $0x10,%esp
}
  8007dc:	90                   	nop
  8007dd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007e0:	c9                   	leave  
  8007e1:	c3                   	ret    

008007e2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007e2:	55                   	push   %ebp
  8007e3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007e5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007e9:	7e 1c                	jle    800807 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ee:	8b 00                	mov    (%eax),%eax
  8007f0:	8d 50 08             	lea    0x8(%eax),%edx
  8007f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f6:	89 10                	mov    %edx,(%eax)
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	8b 00                	mov    (%eax),%eax
  8007fd:	83 e8 08             	sub    $0x8,%eax
  800800:	8b 50 04             	mov    0x4(%eax),%edx
  800803:	8b 00                	mov    (%eax),%eax
  800805:	eb 40                	jmp    800847 <getuint+0x65>
	else if (lflag)
  800807:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80080b:	74 1e                	je     80082b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	8b 00                	mov    (%eax),%eax
  800812:	8d 50 04             	lea    0x4(%eax),%edx
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	89 10                	mov    %edx,(%eax)
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	8b 00                	mov    (%eax),%eax
  80081f:	83 e8 04             	sub    $0x4,%eax
  800822:	8b 00                	mov    (%eax),%eax
  800824:	ba 00 00 00 00       	mov    $0x0,%edx
  800829:	eb 1c                	jmp    800847 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80082b:	8b 45 08             	mov    0x8(%ebp),%eax
  80082e:	8b 00                	mov    (%eax),%eax
  800830:	8d 50 04             	lea    0x4(%eax),%edx
  800833:	8b 45 08             	mov    0x8(%ebp),%eax
  800836:	89 10                	mov    %edx,(%eax)
  800838:	8b 45 08             	mov    0x8(%ebp),%eax
  80083b:	8b 00                	mov    (%eax),%eax
  80083d:	83 e8 04             	sub    $0x4,%eax
  800840:	8b 00                	mov    (%eax),%eax
  800842:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800847:	5d                   	pop    %ebp
  800848:	c3                   	ret    

00800849 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800849:	55                   	push   %ebp
  80084a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80084c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800850:	7e 1c                	jle    80086e <getint+0x25>
		return va_arg(*ap, long long);
  800852:	8b 45 08             	mov    0x8(%ebp),%eax
  800855:	8b 00                	mov    (%eax),%eax
  800857:	8d 50 08             	lea    0x8(%eax),%edx
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	89 10                	mov    %edx,(%eax)
  80085f:	8b 45 08             	mov    0x8(%ebp),%eax
  800862:	8b 00                	mov    (%eax),%eax
  800864:	83 e8 08             	sub    $0x8,%eax
  800867:	8b 50 04             	mov    0x4(%eax),%edx
  80086a:	8b 00                	mov    (%eax),%eax
  80086c:	eb 38                	jmp    8008a6 <getint+0x5d>
	else if (lflag)
  80086e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800872:	74 1a                	je     80088e <getint+0x45>
		return va_arg(*ap, long);
  800874:	8b 45 08             	mov    0x8(%ebp),%eax
  800877:	8b 00                	mov    (%eax),%eax
  800879:	8d 50 04             	lea    0x4(%eax),%edx
  80087c:	8b 45 08             	mov    0x8(%ebp),%eax
  80087f:	89 10                	mov    %edx,(%eax)
  800881:	8b 45 08             	mov    0x8(%ebp),%eax
  800884:	8b 00                	mov    (%eax),%eax
  800886:	83 e8 04             	sub    $0x4,%eax
  800889:	8b 00                	mov    (%eax),%eax
  80088b:	99                   	cltd   
  80088c:	eb 18                	jmp    8008a6 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80088e:	8b 45 08             	mov    0x8(%ebp),%eax
  800891:	8b 00                	mov    (%eax),%eax
  800893:	8d 50 04             	lea    0x4(%eax),%edx
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	89 10                	mov    %edx,(%eax)
  80089b:	8b 45 08             	mov    0x8(%ebp),%eax
  80089e:	8b 00                	mov    (%eax),%eax
  8008a0:	83 e8 04             	sub    $0x4,%eax
  8008a3:	8b 00                	mov    (%eax),%eax
  8008a5:	99                   	cltd   
}
  8008a6:	5d                   	pop    %ebp
  8008a7:	c3                   	ret    

008008a8 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008a8:	55                   	push   %ebp
  8008a9:	89 e5                	mov    %esp,%ebp
  8008ab:	56                   	push   %esi
  8008ac:	53                   	push   %ebx
  8008ad:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008b0:	eb 17                	jmp    8008c9 <vprintfmt+0x21>
			if (ch == '\0')
  8008b2:	85 db                	test   %ebx,%ebx
  8008b4:	0f 84 c1 03 00 00    	je     800c7b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	ff 75 0c             	pushl  0xc(%ebp)
  8008c0:	53                   	push   %ebx
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	ff d0                	call   *%eax
  8008c6:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8008cc:	8d 50 01             	lea    0x1(%eax),%edx
  8008cf:	89 55 10             	mov    %edx,0x10(%ebp)
  8008d2:	8a 00                	mov    (%eax),%al
  8008d4:	0f b6 d8             	movzbl %al,%ebx
  8008d7:	83 fb 25             	cmp    $0x25,%ebx
  8008da:	75 d6                	jne    8008b2 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008dc:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008e0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008e7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008ee:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008f5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ff:	8d 50 01             	lea    0x1(%eax),%edx
  800902:	89 55 10             	mov    %edx,0x10(%ebp)
  800905:	8a 00                	mov    (%eax),%al
  800907:	0f b6 d8             	movzbl %al,%ebx
  80090a:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80090d:	83 f8 5b             	cmp    $0x5b,%eax
  800910:	0f 87 3d 03 00 00    	ja     800c53 <vprintfmt+0x3ab>
  800916:	8b 04 85 18 24 80 00 	mov    0x802418(,%eax,4),%eax
  80091d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80091f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800923:	eb d7                	jmp    8008fc <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800925:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800929:	eb d1                	jmp    8008fc <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80092b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800932:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800935:	89 d0                	mov    %edx,%eax
  800937:	c1 e0 02             	shl    $0x2,%eax
  80093a:	01 d0                	add    %edx,%eax
  80093c:	01 c0                	add    %eax,%eax
  80093e:	01 d8                	add    %ebx,%eax
  800940:	83 e8 30             	sub    $0x30,%eax
  800943:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800946:	8b 45 10             	mov    0x10(%ebp),%eax
  800949:	8a 00                	mov    (%eax),%al
  80094b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80094e:	83 fb 2f             	cmp    $0x2f,%ebx
  800951:	7e 3e                	jle    800991 <vprintfmt+0xe9>
  800953:	83 fb 39             	cmp    $0x39,%ebx
  800956:	7f 39                	jg     800991 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800958:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80095b:	eb d5                	jmp    800932 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80095d:	8b 45 14             	mov    0x14(%ebp),%eax
  800960:	83 c0 04             	add    $0x4,%eax
  800963:	89 45 14             	mov    %eax,0x14(%ebp)
  800966:	8b 45 14             	mov    0x14(%ebp),%eax
  800969:	83 e8 04             	sub    $0x4,%eax
  80096c:	8b 00                	mov    (%eax),%eax
  80096e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800971:	eb 1f                	jmp    800992 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800973:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800977:	79 83                	jns    8008fc <vprintfmt+0x54>
				width = 0;
  800979:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800980:	e9 77 ff ff ff       	jmp    8008fc <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800985:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80098c:	e9 6b ff ff ff       	jmp    8008fc <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800991:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800992:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800996:	0f 89 60 ff ff ff    	jns    8008fc <vprintfmt+0x54>
				width = precision, precision = -1;
  80099c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80099f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009a2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009a9:	e9 4e ff ff ff       	jmp    8008fc <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009ae:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009b1:	e9 46 ff ff ff       	jmp    8008fc <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b9:	83 c0 04             	add    $0x4,%eax
  8009bc:	89 45 14             	mov    %eax,0x14(%ebp)
  8009bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c2:	83 e8 04             	sub    $0x4,%eax
  8009c5:	8b 00                	mov    (%eax),%eax
  8009c7:	83 ec 08             	sub    $0x8,%esp
  8009ca:	ff 75 0c             	pushl  0xc(%ebp)
  8009cd:	50                   	push   %eax
  8009ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d1:	ff d0                	call   *%eax
  8009d3:	83 c4 10             	add    $0x10,%esp
			break;
  8009d6:	e9 9b 02 00 00       	jmp    800c76 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009db:	8b 45 14             	mov    0x14(%ebp),%eax
  8009de:	83 c0 04             	add    $0x4,%eax
  8009e1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e7:	83 e8 04             	sub    $0x4,%eax
  8009ea:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009ec:	85 db                	test   %ebx,%ebx
  8009ee:	79 02                	jns    8009f2 <vprintfmt+0x14a>
				err = -err;
  8009f0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009f2:	83 fb 64             	cmp    $0x64,%ebx
  8009f5:	7f 0b                	jg     800a02 <vprintfmt+0x15a>
  8009f7:	8b 34 9d 60 22 80 00 	mov    0x802260(,%ebx,4),%esi
  8009fe:	85 f6                	test   %esi,%esi
  800a00:	75 19                	jne    800a1b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a02:	53                   	push   %ebx
  800a03:	68 05 24 80 00       	push   $0x802405
  800a08:	ff 75 0c             	pushl  0xc(%ebp)
  800a0b:	ff 75 08             	pushl  0x8(%ebp)
  800a0e:	e8 70 02 00 00       	call   800c83 <printfmt>
  800a13:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a16:	e9 5b 02 00 00       	jmp    800c76 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a1b:	56                   	push   %esi
  800a1c:	68 0e 24 80 00       	push   $0x80240e
  800a21:	ff 75 0c             	pushl  0xc(%ebp)
  800a24:	ff 75 08             	pushl  0x8(%ebp)
  800a27:	e8 57 02 00 00       	call   800c83 <printfmt>
  800a2c:	83 c4 10             	add    $0x10,%esp
			break;
  800a2f:	e9 42 02 00 00       	jmp    800c76 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a34:	8b 45 14             	mov    0x14(%ebp),%eax
  800a37:	83 c0 04             	add    $0x4,%eax
  800a3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800a3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a40:	83 e8 04             	sub    $0x4,%eax
  800a43:	8b 30                	mov    (%eax),%esi
  800a45:	85 f6                	test   %esi,%esi
  800a47:	75 05                	jne    800a4e <vprintfmt+0x1a6>
				p = "(null)";
  800a49:	be 11 24 80 00       	mov    $0x802411,%esi
			if (width > 0 && padc != '-')
  800a4e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a52:	7e 6d                	jle    800ac1 <vprintfmt+0x219>
  800a54:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a58:	74 67                	je     800ac1 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a5d:	83 ec 08             	sub    $0x8,%esp
  800a60:	50                   	push   %eax
  800a61:	56                   	push   %esi
  800a62:	e8 1e 03 00 00       	call   800d85 <strnlen>
  800a67:	83 c4 10             	add    $0x10,%esp
  800a6a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a6d:	eb 16                	jmp    800a85 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a6f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a73:	83 ec 08             	sub    $0x8,%esp
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	50                   	push   %eax
  800a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7d:	ff d0                	call   *%eax
  800a7f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a82:	ff 4d e4             	decl   -0x1c(%ebp)
  800a85:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a89:	7f e4                	jg     800a6f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a8b:	eb 34                	jmp    800ac1 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a8d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a91:	74 1c                	je     800aaf <vprintfmt+0x207>
  800a93:	83 fb 1f             	cmp    $0x1f,%ebx
  800a96:	7e 05                	jle    800a9d <vprintfmt+0x1f5>
  800a98:	83 fb 7e             	cmp    $0x7e,%ebx
  800a9b:	7e 12                	jle    800aaf <vprintfmt+0x207>
					putch('?', putdat);
  800a9d:	83 ec 08             	sub    $0x8,%esp
  800aa0:	ff 75 0c             	pushl  0xc(%ebp)
  800aa3:	6a 3f                	push   $0x3f
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	ff d0                	call   *%eax
  800aaa:	83 c4 10             	add    $0x10,%esp
  800aad:	eb 0f                	jmp    800abe <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800aaf:	83 ec 08             	sub    $0x8,%esp
  800ab2:	ff 75 0c             	pushl  0xc(%ebp)
  800ab5:	53                   	push   %ebx
  800ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab9:	ff d0                	call   *%eax
  800abb:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800abe:	ff 4d e4             	decl   -0x1c(%ebp)
  800ac1:	89 f0                	mov    %esi,%eax
  800ac3:	8d 70 01             	lea    0x1(%eax),%esi
  800ac6:	8a 00                	mov    (%eax),%al
  800ac8:	0f be d8             	movsbl %al,%ebx
  800acb:	85 db                	test   %ebx,%ebx
  800acd:	74 24                	je     800af3 <vprintfmt+0x24b>
  800acf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ad3:	78 b8                	js     800a8d <vprintfmt+0x1e5>
  800ad5:	ff 4d e0             	decl   -0x20(%ebp)
  800ad8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800adc:	79 af                	jns    800a8d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ade:	eb 13                	jmp    800af3 <vprintfmt+0x24b>
				putch(' ', putdat);
  800ae0:	83 ec 08             	sub    $0x8,%esp
  800ae3:	ff 75 0c             	pushl  0xc(%ebp)
  800ae6:	6a 20                	push   $0x20
  800ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aeb:	ff d0                	call   *%eax
  800aed:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800af0:	ff 4d e4             	decl   -0x1c(%ebp)
  800af3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af7:	7f e7                	jg     800ae0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800af9:	e9 78 01 00 00       	jmp    800c76 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800afe:	83 ec 08             	sub    $0x8,%esp
  800b01:	ff 75 e8             	pushl  -0x18(%ebp)
  800b04:	8d 45 14             	lea    0x14(%ebp),%eax
  800b07:	50                   	push   %eax
  800b08:	e8 3c fd ff ff       	call   800849 <getint>
  800b0d:	83 c4 10             	add    $0x10,%esp
  800b10:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b13:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b19:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b1c:	85 d2                	test   %edx,%edx
  800b1e:	79 23                	jns    800b43 <vprintfmt+0x29b>
				putch('-', putdat);
  800b20:	83 ec 08             	sub    $0x8,%esp
  800b23:	ff 75 0c             	pushl  0xc(%ebp)
  800b26:	6a 2d                	push   $0x2d
  800b28:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2b:	ff d0                	call   *%eax
  800b2d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b33:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b36:	f7 d8                	neg    %eax
  800b38:	83 d2 00             	adc    $0x0,%edx
  800b3b:	f7 da                	neg    %edx
  800b3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b40:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b43:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b4a:	e9 bc 00 00 00       	jmp    800c0b <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	ff 75 e8             	pushl  -0x18(%ebp)
  800b55:	8d 45 14             	lea    0x14(%ebp),%eax
  800b58:	50                   	push   %eax
  800b59:	e8 84 fc ff ff       	call   8007e2 <getuint>
  800b5e:	83 c4 10             	add    $0x10,%esp
  800b61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b64:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b67:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b6e:	e9 98 00 00 00       	jmp    800c0b <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b73:	83 ec 08             	sub    $0x8,%esp
  800b76:	ff 75 0c             	pushl  0xc(%ebp)
  800b79:	6a 58                	push   $0x58
  800b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7e:	ff d0                	call   *%eax
  800b80:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b83:	83 ec 08             	sub    $0x8,%esp
  800b86:	ff 75 0c             	pushl  0xc(%ebp)
  800b89:	6a 58                	push   $0x58
  800b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8e:	ff d0                	call   *%eax
  800b90:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b93:	83 ec 08             	sub    $0x8,%esp
  800b96:	ff 75 0c             	pushl  0xc(%ebp)
  800b99:	6a 58                	push   $0x58
  800b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9e:	ff d0                	call   *%eax
  800ba0:	83 c4 10             	add    $0x10,%esp
			break;
  800ba3:	e9 ce 00 00 00       	jmp    800c76 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800ba8:	83 ec 08             	sub    $0x8,%esp
  800bab:	ff 75 0c             	pushl  0xc(%ebp)
  800bae:	6a 30                	push   $0x30
  800bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb3:	ff d0                	call   *%eax
  800bb5:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 0c             	pushl  0xc(%ebp)
  800bbe:	6a 78                	push   $0x78
  800bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc3:	ff d0                	call   *%eax
  800bc5:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bc8:	8b 45 14             	mov    0x14(%ebp),%eax
  800bcb:	83 c0 04             	add    $0x4,%eax
  800bce:	89 45 14             	mov    %eax,0x14(%ebp)
  800bd1:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd4:	83 e8 04             	sub    $0x4,%eax
  800bd7:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bdc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800be3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bea:	eb 1f                	jmp    800c0b <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bec:	83 ec 08             	sub    $0x8,%esp
  800bef:	ff 75 e8             	pushl  -0x18(%ebp)
  800bf2:	8d 45 14             	lea    0x14(%ebp),%eax
  800bf5:	50                   	push   %eax
  800bf6:	e8 e7 fb ff ff       	call   8007e2 <getuint>
  800bfb:	83 c4 10             	add    $0x10,%esp
  800bfe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c01:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c04:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c0b:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c12:	83 ec 04             	sub    $0x4,%esp
  800c15:	52                   	push   %edx
  800c16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c19:	50                   	push   %eax
  800c1a:	ff 75 f4             	pushl  -0xc(%ebp)
  800c1d:	ff 75 f0             	pushl  -0x10(%ebp)
  800c20:	ff 75 0c             	pushl  0xc(%ebp)
  800c23:	ff 75 08             	pushl  0x8(%ebp)
  800c26:	e8 00 fb ff ff       	call   80072b <printnum>
  800c2b:	83 c4 20             	add    $0x20,%esp
			break;
  800c2e:	eb 46                	jmp    800c76 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c30:	83 ec 08             	sub    $0x8,%esp
  800c33:	ff 75 0c             	pushl  0xc(%ebp)
  800c36:	53                   	push   %ebx
  800c37:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3a:	ff d0                	call   *%eax
  800c3c:	83 c4 10             	add    $0x10,%esp
			break;
  800c3f:	eb 35                	jmp    800c76 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c41:	c6 05 c0 30 80 00 00 	movb   $0x0,0x8030c0
			break;
  800c48:	eb 2c                	jmp    800c76 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c4a:	c6 05 c0 30 80 00 01 	movb   $0x1,0x8030c0
			break;
  800c51:	eb 23                	jmp    800c76 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c53:	83 ec 08             	sub    $0x8,%esp
  800c56:	ff 75 0c             	pushl  0xc(%ebp)
  800c59:	6a 25                	push   $0x25
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	ff d0                	call   *%eax
  800c60:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c63:	ff 4d 10             	decl   0x10(%ebp)
  800c66:	eb 03                	jmp    800c6b <vprintfmt+0x3c3>
  800c68:	ff 4d 10             	decl   0x10(%ebp)
  800c6b:	8b 45 10             	mov    0x10(%ebp),%eax
  800c6e:	48                   	dec    %eax
  800c6f:	8a 00                	mov    (%eax),%al
  800c71:	3c 25                	cmp    $0x25,%al
  800c73:	75 f3                	jne    800c68 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c75:	90                   	nop
		}
	}
  800c76:	e9 35 fc ff ff       	jmp    8008b0 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c7b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c7c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c7f:	5b                   	pop    %ebx
  800c80:	5e                   	pop    %esi
  800c81:	5d                   	pop    %ebp
  800c82:	c3                   	ret    

00800c83 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c83:	55                   	push   %ebp
  800c84:	89 e5                	mov    %esp,%ebp
  800c86:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c89:	8d 45 10             	lea    0x10(%ebp),%eax
  800c8c:	83 c0 04             	add    $0x4,%eax
  800c8f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c92:	8b 45 10             	mov    0x10(%ebp),%eax
  800c95:	ff 75 f4             	pushl  -0xc(%ebp)
  800c98:	50                   	push   %eax
  800c99:	ff 75 0c             	pushl  0xc(%ebp)
  800c9c:	ff 75 08             	pushl  0x8(%ebp)
  800c9f:	e8 04 fc ff ff       	call   8008a8 <vprintfmt>
  800ca4:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ca7:	90                   	nop
  800ca8:	c9                   	leave  
  800ca9:	c3                   	ret    

00800caa <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800caa:	55                   	push   %ebp
  800cab:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb0:	8b 40 08             	mov    0x8(%eax),%eax
  800cb3:	8d 50 01             	lea    0x1(%eax),%edx
  800cb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb9:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbf:	8b 10                	mov    (%eax),%edx
  800cc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc4:	8b 40 04             	mov    0x4(%eax),%eax
  800cc7:	39 c2                	cmp    %eax,%edx
  800cc9:	73 12                	jae    800cdd <sprintputch+0x33>
		*b->buf++ = ch;
  800ccb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cce:	8b 00                	mov    (%eax),%eax
  800cd0:	8d 48 01             	lea    0x1(%eax),%ecx
  800cd3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cd6:	89 0a                	mov    %ecx,(%edx)
  800cd8:	8b 55 08             	mov    0x8(%ebp),%edx
  800cdb:	88 10                	mov    %dl,(%eax)
}
  800cdd:	90                   	nop
  800cde:	5d                   	pop    %ebp
  800cdf:	c3                   	ret    

00800ce0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800ce0:	55                   	push   %ebp
  800ce1:	89 e5                	mov    %esp,%ebp
  800ce3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ce6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cef:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cf2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf5:	01 d0                	add    %edx,%eax
  800cf7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cfa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d01:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d05:	74 06                	je     800d0d <vsnprintf+0x2d>
  800d07:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d0b:	7f 07                	jg     800d14 <vsnprintf+0x34>
		return -E_INVAL;
  800d0d:	b8 03 00 00 00       	mov    $0x3,%eax
  800d12:	eb 20                	jmp    800d34 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d14:	ff 75 14             	pushl  0x14(%ebp)
  800d17:	ff 75 10             	pushl  0x10(%ebp)
  800d1a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d1d:	50                   	push   %eax
  800d1e:	68 aa 0c 80 00       	push   $0x800caa
  800d23:	e8 80 fb ff ff       	call   8008a8 <vprintfmt>
  800d28:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d2e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d31:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d34:	c9                   	leave  
  800d35:	c3                   	ret    

00800d36 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d36:	55                   	push   %ebp
  800d37:	89 e5                	mov    %esp,%ebp
  800d39:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d3c:	8d 45 10             	lea    0x10(%ebp),%eax
  800d3f:	83 c0 04             	add    $0x4,%eax
  800d42:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d45:	8b 45 10             	mov    0x10(%ebp),%eax
  800d48:	ff 75 f4             	pushl  -0xc(%ebp)
  800d4b:	50                   	push   %eax
  800d4c:	ff 75 0c             	pushl  0xc(%ebp)
  800d4f:	ff 75 08             	pushl  0x8(%ebp)
  800d52:	e8 89 ff ff ff       	call   800ce0 <vsnprintf>
  800d57:	83 c4 10             	add    $0x10,%esp
  800d5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d60:	c9                   	leave  
  800d61:	c3                   	ret    

00800d62 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d62:	55                   	push   %ebp
  800d63:	89 e5                	mov    %esp,%ebp
  800d65:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d68:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d6f:	eb 06                	jmp    800d77 <strlen+0x15>
		n++;
  800d71:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d74:	ff 45 08             	incl   0x8(%ebp)
  800d77:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7a:	8a 00                	mov    (%eax),%al
  800d7c:	84 c0                	test   %al,%al
  800d7e:	75 f1                	jne    800d71 <strlen+0xf>
		n++;
	return n;
  800d80:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d83:	c9                   	leave  
  800d84:	c3                   	ret    

00800d85 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d85:	55                   	push   %ebp
  800d86:	89 e5                	mov    %esp,%ebp
  800d88:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d8b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d92:	eb 09                	jmp    800d9d <strnlen+0x18>
		n++;
  800d94:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d97:	ff 45 08             	incl   0x8(%ebp)
  800d9a:	ff 4d 0c             	decl   0xc(%ebp)
  800d9d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800da1:	74 09                	je     800dac <strnlen+0x27>
  800da3:	8b 45 08             	mov    0x8(%ebp),%eax
  800da6:	8a 00                	mov    (%eax),%al
  800da8:	84 c0                	test   %al,%al
  800daa:	75 e8                	jne    800d94 <strnlen+0xf>
		n++;
	return n;
  800dac:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800daf:	c9                   	leave  
  800db0:	c3                   	ret    

00800db1 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800db1:	55                   	push   %ebp
  800db2:	89 e5                	mov    %esp,%ebp
  800db4:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800db7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dba:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dbd:	90                   	nop
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	8d 50 01             	lea    0x1(%eax),%edx
  800dc4:	89 55 08             	mov    %edx,0x8(%ebp)
  800dc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dca:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dcd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dd0:	8a 12                	mov    (%edx),%dl
  800dd2:	88 10                	mov    %dl,(%eax)
  800dd4:	8a 00                	mov    (%eax),%al
  800dd6:	84 c0                	test   %al,%al
  800dd8:	75 e4                	jne    800dbe <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dda:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ddd:	c9                   	leave  
  800dde:	c3                   	ret    

00800ddf <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ddf:	55                   	push   %ebp
  800de0:	89 e5                	mov    %esp,%ebp
  800de2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800deb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800df2:	eb 1f                	jmp    800e13 <strncpy+0x34>
		*dst++ = *src;
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	8d 50 01             	lea    0x1(%eax),%edx
  800dfa:	89 55 08             	mov    %edx,0x8(%ebp)
  800dfd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e00:	8a 12                	mov    (%edx),%dl
  800e02:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	8a 00                	mov    (%eax),%al
  800e09:	84 c0                	test   %al,%al
  800e0b:	74 03                	je     800e10 <strncpy+0x31>
			src++;
  800e0d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e10:	ff 45 fc             	incl   -0x4(%ebp)
  800e13:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e16:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e19:	72 d9                	jb     800df4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e1b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e1e:	c9                   	leave  
  800e1f:	c3                   	ret    

00800e20 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e20:	55                   	push   %ebp
  800e21:	89 e5                	mov    %esp,%ebp
  800e23:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e30:	74 30                	je     800e62 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e32:	eb 16                	jmp    800e4a <strlcpy+0x2a>
			*dst++ = *src++;
  800e34:	8b 45 08             	mov    0x8(%ebp),%eax
  800e37:	8d 50 01             	lea    0x1(%eax),%edx
  800e3a:	89 55 08             	mov    %edx,0x8(%ebp)
  800e3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e40:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e43:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e46:	8a 12                	mov    (%edx),%dl
  800e48:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e4a:	ff 4d 10             	decl   0x10(%ebp)
  800e4d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e51:	74 09                	je     800e5c <strlcpy+0x3c>
  800e53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	84 c0                	test   %al,%al
  800e5a:	75 d8                	jne    800e34 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e62:	8b 55 08             	mov    0x8(%ebp),%edx
  800e65:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e68:	29 c2                	sub    %eax,%edx
  800e6a:	89 d0                	mov    %edx,%eax
}
  800e6c:	c9                   	leave  
  800e6d:	c3                   	ret    

00800e6e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e6e:	55                   	push   %ebp
  800e6f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e71:	eb 06                	jmp    800e79 <strcmp+0xb>
		p++, q++;
  800e73:	ff 45 08             	incl   0x8(%ebp)
  800e76:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	8a 00                	mov    (%eax),%al
  800e7e:	84 c0                	test   %al,%al
  800e80:	74 0e                	je     800e90 <strcmp+0x22>
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	8a 10                	mov    (%eax),%dl
  800e87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8a:	8a 00                	mov    (%eax),%al
  800e8c:	38 c2                	cmp    %al,%dl
  800e8e:	74 e3                	je     800e73 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
  800e93:	8a 00                	mov    (%eax),%al
  800e95:	0f b6 d0             	movzbl %al,%edx
  800e98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9b:	8a 00                	mov    (%eax),%al
  800e9d:	0f b6 c0             	movzbl %al,%eax
  800ea0:	29 c2                	sub    %eax,%edx
  800ea2:	89 d0                	mov    %edx,%eax
}
  800ea4:	5d                   	pop    %ebp
  800ea5:	c3                   	ret    

00800ea6 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ea6:	55                   	push   %ebp
  800ea7:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ea9:	eb 09                	jmp    800eb4 <strncmp+0xe>
		n--, p++, q++;
  800eab:	ff 4d 10             	decl   0x10(%ebp)
  800eae:	ff 45 08             	incl   0x8(%ebp)
  800eb1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800eb4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eb8:	74 17                	je     800ed1 <strncmp+0x2b>
  800eba:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebd:	8a 00                	mov    (%eax),%al
  800ebf:	84 c0                	test   %al,%al
  800ec1:	74 0e                	je     800ed1 <strncmp+0x2b>
  800ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec6:	8a 10                	mov    (%eax),%dl
  800ec8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecb:	8a 00                	mov    (%eax),%al
  800ecd:	38 c2                	cmp    %al,%dl
  800ecf:	74 da                	je     800eab <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ed1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ed5:	75 07                	jne    800ede <strncmp+0x38>
		return 0;
  800ed7:	b8 00 00 00 00       	mov    $0x0,%eax
  800edc:	eb 14                	jmp    800ef2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ede:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee1:	8a 00                	mov    (%eax),%al
  800ee3:	0f b6 d0             	movzbl %al,%edx
  800ee6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	0f b6 c0             	movzbl %al,%eax
  800eee:	29 c2                	sub    %eax,%edx
  800ef0:	89 d0                	mov    %edx,%eax
}
  800ef2:	5d                   	pop    %ebp
  800ef3:	c3                   	ret    

00800ef4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ef4:	55                   	push   %ebp
  800ef5:	89 e5                	mov    %esp,%ebp
  800ef7:	83 ec 04             	sub    $0x4,%esp
  800efa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f00:	eb 12                	jmp    800f14 <strchr+0x20>
		if (*s == c)
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	8a 00                	mov    (%eax),%al
  800f07:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f0a:	75 05                	jne    800f11 <strchr+0x1d>
			return (char *) s;
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	eb 11                	jmp    800f22 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f11:	ff 45 08             	incl   0x8(%ebp)
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	84 c0                	test   %al,%al
  800f1b:	75 e5                	jne    800f02 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f1d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f22:	c9                   	leave  
  800f23:	c3                   	ret    

00800f24 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f24:	55                   	push   %ebp
  800f25:	89 e5                	mov    %esp,%ebp
  800f27:	83 ec 04             	sub    $0x4,%esp
  800f2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f30:	eb 0d                	jmp    800f3f <strfind+0x1b>
		if (*s == c)
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
  800f35:	8a 00                	mov    (%eax),%al
  800f37:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f3a:	74 0e                	je     800f4a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f3c:	ff 45 08             	incl   0x8(%ebp)
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8a 00                	mov    (%eax),%al
  800f44:	84 c0                	test   %al,%al
  800f46:	75 ea                	jne    800f32 <strfind+0xe>
  800f48:	eb 01                	jmp    800f4b <strfind+0x27>
		if (*s == c)
			break;
  800f4a:	90                   	nop
	return (char *) s;
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f4e:	c9                   	leave  
  800f4f:	c3                   	ret    

00800f50 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f50:	55                   	push   %ebp
  800f51:	89 e5                	mov    %esp,%ebp
  800f53:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f56:	8b 45 08             	mov    0x8(%ebp),%eax
  800f59:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f5c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f60:	76 63                	jbe    800fc5 <memset+0x75>
		uint64 data_block = c;
  800f62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f65:	99                   	cltd   
  800f66:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f69:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f72:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f76:	c1 e0 08             	shl    $0x8,%eax
  800f79:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f7c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f82:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f85:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f89:	c1 e0 10             	shl    $0x10,%eax
  800f8c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f8f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f98:	89 c2                	mov    %eax,%edx
  800f9a:	b8 00 00 00 00       	mov    $0x0,%eax
  800f9f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa2:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fa5:	eb 18                	jmp    800fbf <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fa7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800faa:	8d 41 08             	lea    0x8(%ecx),%eax
  800fad:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb6:	89 01                	mov    %eax,(%ecx)
  800fb8:	89 51 04             	mov    %edx,0x4(%ecx)
  800fbb:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fbf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fc3:	77 e2                	ja     800fa7 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fc5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc9:	74 23                	je     800fee <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fcb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fce:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fd1:	eb 0e                	jmp    800fe1 <memset+0x91>
			*p8++ = (uint8)c;
  800fd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd6:	8d 50 01             	lea    0x1(%eax),%edx
  800fd9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fdc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fdf:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fe1:	8b 45 10             	mov    0x10(%ebp),%eax
  800fe4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fe7:	89 55 10             	mov    %edx,0x10(%ebp)
  800fea:	85 c0                	test   %eax,%eax
  800fec:	75 e5                	jne    800fd3 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ff1:	c9                   	leave  
  800ff2:	c3                   	ret    

00800ff3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800ff3:	55                   	push   %ebp
  800ff4:	89 e5                	mov    %esp,%ebp
  800ff6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800ff9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fff:	8b 45 08             	mov    0x8(%ebp),%eax
  801002:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801005:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801009:	76 24                	jbe    80102f <memcpy+0x3c>
		while(n >= 8){
  80100b:	eb 1c                	jmp    801029 <memcpy+0x36>
			*d64 = *s64;
  80100d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801010:	8b 50 04             	mov    0x4(%eax),%edx
  801013:	8b 00                	mov    (%eax),%eax
  801015:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801018:	89 01                	mov    %eax,(%ecx)
  80101a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80101d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801021:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801025:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801029:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80102d:	77 de                	ja     80100d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80102f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801033:	74 31                	je     801066 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801035:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801038:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80103b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80103e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801041:	eb 16                	jmp    801059 <memcpy+0x66>
			*d8++ = *s8++;
  801043:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801046:	8d 50 01             	lea    0x1(%eax),%edx
  801049:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80104c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80104f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801052:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801055:	8a 12                	mov    (%edx),%dl
  801057:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801059:	8b 45 10             	mov    0x10(%ebp),%eax
  80105c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80105f:	89 55 10             	mov    %edx,0x10(%ebp)
  801062:	85 c0                	test   %eax,%eax
  801064:	75 dd                	jne    801043 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801066:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801069:	c9                   	leave  
  80106a:	c3                   	ret    

0080106b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80106b:	55                   	push   %ebp
  80106c:	89 e5                	mov    %esp,%ebp
  80106e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801071:	8b 45 0c             	mov    0xc(%ebp),%eax
  801074:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
  80107a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80107d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801080:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801083:	73 50                	jae    8010d5 <memmove+0x6a>
  801085:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801088:	8b 45 10             	mov    0x10(%ebp),%eax
  80108b:	01 d0                	add    %edx,%eax
  80108d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801090:	76 43                	jbe    8010d5 <memmove+0x6a>
		s += n;
  801092:	8b 45 10             	mov    0x10(%ebp),%eax
  801095:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801098:	8b 45 10             	mov    0x10(%ebp),%eax
  80109b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80109e:	eb 10                	jmp    8010b0 <memmove+0x45>
			*--d = *--s;
  8010a0:	ff 4d f8             	decl   -0x8(%ebp)
  8010a3:	ff 4d fc             	decl   -0x4(%ebp)
  8010a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a9:	8a 10                	mov    (%eax),%dl
  8010ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ae:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b9:	85 c0                	test   %eax,%eax
  8010bb:	75 e3                	jne    8010a0 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010bd:	eb 23                	jmp    8010e2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c2:	8d 50 01             	lea    0x1(%eax),%edx
  8010c5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010c8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010cb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010ce:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010d1:	8a 12                	mov    (%edx),%dl
  8010d3:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010db:	89 55 10             	mov    %edx,0x10(%ebp)
  8010de:	85 c0                	test   %eax,%eax
  8010e0:	75 dd                	jne    8010bf <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010e2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e5:	c9                   	leave  
  8010e6:	c3                   	ret    

008010e7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010e7:	55                   	push   %ebp
  8010e8:	89 e5                	mov    %esp,%ebp
  8010ea:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010f9:	eb 2a                	jmp    801125 <memcmp+0x3e>
		if (*s1 != *s2)
  8010fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fe:	8a 10                	mov    (%eax),%dl
  801100:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	38 c2                	cmp    %al,%dl
  801107:	74 16                	je     80111f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801109:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	0f b6 d0             	movzbl %al,%edx
  801111:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801114:	8a 00                	mov    (%eax),%al
  801116:	0f b6 c0             	movzbl %al,%eax
  801119:	29 c2                	sub    %eax,%edx
  80111b:	89 d0                	mov    %edx,%eax
  80111d:	eb 18                	jmp    801137 <memcmp+0x50>
		s1++, s2++;
  80111f:	ff 45 fc             	incl   -0x4(%ebp)
  801122:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801125:	8b 45 10             	mov    0x10(%ebp),%eax
  801128:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112b:	89 55 10             	mov    %edx,0x10(%ebp)
  80112e:	85 c0                	test   %eax,%eax
  801130:	75 c9                	jne    8010fb <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801132:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801137:	c9                   	leave  
  801138:	c3                   	ret    

00801139 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801139:	55                   	push   %ebp
  80113a:	89 e5                	mov    %esp,%ebp
  80113c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80113f:	8b 55 08             	mov    0x8(%ebp),%edx
  801142:	8b 45 10             	mov    0x10(%ebp),%eax
  801145:	01 d0                	add    %edx,%eax
  801147:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80114a:	eb 15                	jmp    801161 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80114c:	8b 45 08             	mov    0x8(%ebp),%eax
  80114f:	8a 00                	mov    (%eax),%al
  801151:	0f b6 d0             	movzbl %al,%edx
  801154:	8b 45 0c             	mov    0xc(%ebp),%eax
  801157:	0f b6 c0             	movzbl %al,%eax
  80115a:	39 c2                	cmp    %eax,%edx
  80115c:	74 0d                	je     80116b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80115e:	ff 45 08             	incl   0x8(%ebp)
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801167:	72 e3                	jb     80114c <memfind+0x13>
  801169:	eb 01                	jmp    80116c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80116b:	90                   	nop
	return (void *) s;
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80116f:	c9                   	leave  
  801170:	c3                   	ret    

00801171 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801171:	55                   	push   %ebp
  801172:	89 e5                	mov    %esp,%ebp
  801174:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801177:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80117e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801185:	eb 03                	jmp    80118a <strtol+0x19>
		s++;
  801187:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	8a 00                	mov    (%eax),%al
  80118f:	3c 20                	cmp    $0x20,%al
  801191:	74 f4                	je     801187 <strtol+0x16>
  801193:	8b 45 08             	mov    0x8(%ebp),%eax
  801196:	8a 00                	mov    (%eax),%al
  801198:	3c 09                	cmp    $0x9,%al
  80119a:	74 eb                	je     801187 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
  80119f:	8a 00                	mov    (%eax),%al
  8011a1:	3c 2b                	cmp    $0x2b,%al
  8011a3:	75 05                	jne    8011aa <strtol+0x39>
		s++;
  8011a5:	ff 45 08             	incl   0x8(%ebp)
  8011a8:	eb 13                	jmp    8011bd <strtol+0x4c>
	else if (*s == '-')
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	8a 00                	mov    (%eax),%al
  8011af:	3c 2d                	cmp    $0x2d,%al
  8011b1:	75 0a                	jne    8011bd <strtol+0x4c>
		s++, neg = 1;
  8011b3:	ff 45 08             	incl   0x8(%ebp)
  8011b6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011c1:	74 06                	je     8011c9 <strtol+0x58>
  8011c3:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011c7:	75 20                	jne    8011e9 <strtol+0x78>
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cc:	8a 00                	mov    (%eax),%al
  8011ce:	3c 30                	cmp    $0x30,%al
  8011d0:	75 17                	jne    8011e9 <strtol+0x78>
  8011d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d5:	40                   	inc    %eax
  8011d6:	8a 00                	mov    (%eax),%al
  8011d8:	3c 78                	cmp    $0x78,%al
  8011da:	75 0d                	jne    8011e9 <strtol+0x78>
		s += 2, base = 16;
  8011dc:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011e0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011e7:	eb 28                	jmp    801211 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011e9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ed:	75 15                	jne    801204 <strtol+0x93>
  8011ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f2:	8a 00                	mov    (%eax),%al
  8011f4:	3c 30                	cmp    $0x30,%al
  8011f6:	75 0c                	jne    801204 <strtol+0x93>
		s++, base = 8;
  8011f8:	ff 45 08             	incl   0x8(%ebp)
  8011fb:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801202:	eb 0d                	jmp    801211 <strtol+0xa0>
	else if (base == 0)
  801204:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801208:	75 07                	jne    801211 <strtol+0xa0>
		base = 10;
  80120a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	3c 2f                	cmp    $0x2f,%al
  801218:	7e 19                	jle    801233 <strtol+0xc2>
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 39                	cmp    $0x39,%al
  801221:	7f 10                	jg     801233 <strtol+0xc2>
			dig = *s - '0';
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	8a 00                	mov    (%eax),%al
  801228:	0f be c0             	movsbl %al,%eax
  80122b:	83 e8 30             	sub    $0x30,%eax
  80122e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801231:	eb 42                	jmp    801275 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	8a 00                	mov    (%eax),%al
  801238:	3c 60                	cmp    $0x60,%al
  80123a:	7e 19                	jle    801255 <strtol+0xe4>
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	3c 7a                	cmp    $0x7a,%al
  801243:	7f 10                	jg     801255 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	0f be c0             	movsbl %al,%eax
  80124d:	83 e8 57             	sub    $0x57,%eax
  801250:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801253:	eb 20                	jmp    801275 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801255:	8b 45 08             	mov    0x8(%ebp),%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	3c 40                	cmp    $0x40,%al
  80125c:	7e 39                	jle    801297 <strtol+0x126>
  80125e:	8b 45 08             	mov    0x8(%ebp),%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	3c 5a                	cmp    $0x5a,%al
  801265:	7f 30                	jg     801297 <strtol+0x126>
			dig = *s - 'A' + 10;
  801267:	8b 45 08             	mov    0x8(%ebp),%eax
  80126a:	8a 00                	mov    (%eax),%al
  80126c:	0f be c0             	movsbl %al,%eax
  80126f:	83 e8 37             	sub    $0x37,%eax
  801272:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801275:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801278:	3b 45 10             	cmp    0x10(%ebp),%eax
  80127b:	7d 19                	jge    801296 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80127d:	ff 45 08             	incl   0x8(%ebp)
  801280:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801283:	0f af 45 10          	imul   0x10(%ebp),%eax
  801287:	89 c2                	mov    %eax,%edx
  801289:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80128c:	01 d0                	add    %edx,%eax
  80128e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801291:	e9 7b ff ff ff       	jmp    801211 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801296:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801297:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80129b:	74 08                	je     8012a5 <strtol+0x134>
		*endptr = (char *) s;
  80129d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a0:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a3:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012a5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012a9:	74 07                	je     8012b2 <strtol+0x141>
  8012ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ae:	f7 d8                	neg    %eax
  8012b0:	eb 03                	jmp    8012b5 <strtol+0x144>
  8012b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012b5:	c9                   	leave  
  8012b6:	c3                   	ret    

008012b7 <ltostr>:

void
ltostr(long value, char *str)
{
  8012b7:	55                   	push   %ebp
  8012b8:	89 e5                	mov    %esp,%ebp
  8012ba:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012c4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012cf:	79 13                	jns    8012e4 <ltostr+0x2d>
	{
		neg = 1;
  8012d1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012db:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012de:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012e1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012ec:	99                   	cltd   
  8012ed:	f7 f9                	idiv   %ecx
  8012ef:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f5:	8d 50 01             	lea    0x1(%eax),%edx
  8012f8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012fb:	89 c2                	mov    %eax,%edx
  8012fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801300:	01 d0                	add    %edx,%eax
  801302:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801305:	83 c2 30             	add    $0x30,%edx
  801308:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80130a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80130d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801312:	f7 e9                	imul   %ecx
  801314:	c1 fa 02             	sar    $0x2,%edx
  801317:	89 c8                	mov    %ecx,%eax
  801319:	c1 f8 1f             	sar    $0x1f,%eax
  80131c:	29 c2                	sub    %eax,%edx
  80131e:	89 d0                	mov    %edx,%eax
  801320:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801323:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801327:	75 bb                	jne    8012e4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801329:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801330:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801333:	48                   	dec    %eax
  801334:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801337:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80133b:	74 3d                	je     80137a <ltostr+0xc3>
		start = 1 ;
  80133d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801344:	eb 34                	jmp    80137a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801346:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801349:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134c:	01 d0                	add    %edx,%eax
  80134e:	8a 00                	mov    (%eax),%al
  801350:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801353:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801356:	8b 45 0c             	mov    0xc(%ebp),%eax
  801359:	01 c2                	add    %eax,%edx
  80135b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80135e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801361:	01 c8                	add    %ecx,%eax
  801363:	8a 00                	mov    (%eax),%al
  801365:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801367:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80136a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136d:	01 c2                	add    %eax,%edx
  80136f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801372:	88 02                	mov    %al,(%edx)
		start++ ;
  801374:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801377:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80137a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80137d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801380:	7c c4                	jl     801346 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801382:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801385:	8b 45 0c             	mov    0xc(%ebp),%eax
  801388:	01 d0                	add    %edx,%eax
  80138a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80138d:	90                   	nop
  80138e:	c9                   	leave  
  80138f:	c3                   	ret    

00801390 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801390:	55                   	push   %ebp
  801391:	89 e5                	mov    %esp,%ebp
  801393:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801396:	ff 75 08             	pushl  0x8(%ebp)
  801399:	e8 c4 f9 ff ff       	call   800d62 <strlen>
  80139e:	83 c4 04             	add    $0x4,%esp
  8013a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013a4:	ff 75 0c             	pushl  0xc(%ebp)
  8013a7:	e8 b6 f9 ff ff       	call   800d62 <strlen>
  8013ac:	83 c4 04             	add    $0x4,%esp
  8013af:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013b2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013b9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013c0:	eb 17                	jmp    8013d9 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013c2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013c8:	01 c2                	add    %eax,%edx
  8013ca:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	01 c8                	add    %ecx,%eax
  8013d2:	8a 00                	mov    (%eax),%al
  8013d4:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013d6:	ff 45 fc             	incl   -0x4(%ebp)
  8013d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013dc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013df:	7c e1                	jl     8013c2 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013e1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013e8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013ef:	eb 1f                	jmp    801410 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f4:	8d 50 01             	lea    0x1(%eax),%edx
  8013f7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013fa:	89 c2                	mov    %eax,%edx
  8013fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ff:	01 c2                	add    %eax,%edx
  801401:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801404:	8b 45 0c             	mov    0xc(%ebp),%eax
  801407:	01 c8                	add    %ecx,%eax
  801409:	8a 00                	mov    (%eax),%al
  80140b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80140d:	ff 45 f8             	incl   -0x8(%ebp)
  801410:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801413:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801416:	7c d9                	jl     8013f1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801418:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80141b:	8b 45 10             	mov    0x10(%ebp),%eax
  80141e:	01 d0                	add    %edx,%eax
  801420:	c6 00 00             	movb   $0x0,(%eax)
}
  801423:	90                   	nop
  801424:	c9                   	leave  
  801425:	c3                   	ret    

00801426 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801426:	55                   	push   %ebp
  801427:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801429:	8b 45 14             	mov    0x14(%ebp),%eax
  80142c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801432:	8b 45 14             	mov    0x14(%ebp),%eax
  801435:	8b 00                	mov    (%eax),%eax
  801437:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80143e:	8b 45 10             	mov    0x10(%ebp),%eax
  801441:	01 d0                	add    %edx,%eax
  801443:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801449:	eb 0c                	jmp    801457 <strsplit+0x31>
			*string++ = 0;
  80144b:	8b 45 08             	mov    0x8(%ebp),%eax
  80144e:	8d 50 01             	lea    0x1(%eax),%edx
  801451:	89 55 08             	mov    %edx,0x8(%ebp)
  801454:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801457:	8b 45 08             	mov    0x8(%ebp),%eax
  80145a:	8a 00                	mov    (%eax),%al
  80145c:	84 c0                	test   %al,%al
  80145e:	74 18                	je     801478 <strsplit+0x52>
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	8a 00                	mov    (%eax),%al
  801465:	0f be c0             	movsbl %al,%eax
  801468:	50                   	push   %eax
  801469:	ff 75 0c             	pushl  0xc(%ebp)
  80146c:	e8 83 fa ff ff       	call   800ef4 <strchr>
  801471:	83 c4 08             	add    $0x8,%esp
  801474:	85 c0                	test   %eax,%eax
  801476:	75 d3                	jne    80144b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801478:	8b 45 08             	mov    0x8(%ebp),%eax
  80147b:	8a 00                	mov    (%eax),%al
  80147d:	84 c0                	test   %al,%al
  80147f:	74 5a                	je     8014db <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801481:	8b 45 14             	mov    0x14(%ebp),%eax
  801484:	8b 00                	mov    (%eax),%eax
  801486:	83 f8 0f             	cmp    $0xf,%eax
  801489:	75 07                	jne    801492 <strsplit+0x6c>
		{
			return 0;
  80148b:	b8 00 00 00 00       	mov    $0x0,%eax
  801490:	eb 66                	jmp    8014f8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801492:	8b 45 14             	mov    0x14(%ebp),%eax
  801495:	8b 00                	mov    (%eax),%eax
  801497:	8d 48 01             	lea    0x1(%eax),%ecx
  80149a:	8b 55 14             	mov    0x14(%ebp),%edx
  80149d:	89 0a                	mov    %ecx,(%edx)
  80149f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8014a9:	01 c2                	add    %eax,%edx
  8014ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ae:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014b0:	eb 03                	jmp    8014b5 <strsplit+0x8f>
			string++;
  8014b2:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b8:	8a 00                	mov    (%eax),%al
  8014ba:	84 c0                	test   %al,%al
  8014bc:	74 8b                	je     801449 <strsplit+0x23>
  8014be:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c1:	8a 00                	mov    (%eax),%al
  8014c3:	0f be c0             	movsbl %al,%eax
  8014c6:	50                   	push   %eax
  8014c7:	ff 75 0c             	pushl  0xc(%ebp)
  8014ca:	e8 25 fa ff ff       	call   800ef4 <strchr>
  8014cf:	83 c4 08             	add    $0x8,%esp
  8014d2:	85 c0                	test   %eax,%eax
  8014d4:	74 dc                	je     8014b2 <strsplit+0x8c>
			string++;
	}
  8014d6:	e9 6e ff ff ff       	jmp    801449 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014db:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8014df:	8b 00                	mov    (%eax),%eax
  8014e1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014eb:	01 d0                	add    %edx,%eax
  8014ed:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014f3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014f8:	c9                   	leave  
  8014f9:	c3                   	ret    

008014fa <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014fa:	55                   	push   %ebp
  8014fb:	89 e5                	mov    %esp,%ebp
  8014fd:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801500:	8b 45 08             	mov    0x8(%ebp),%eax
  801503:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801506:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80150d:	eb 4a                	jmp    801559 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80150f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	01 c2                	add    %eax,%edx
  801517:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80151a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151d:	01 c8                	add    %ecx,%eax
  80151f:	8a 00                	mov    (%eax),%al
  801521:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801523:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801526:	8b 45 0c             	mov    0xc(%ebp),%eax
  801529:	01 d0                	add    %edx,%eax
  80152b:	8a 00                	mov    (%eax),%al
  80152d:	3c 40                	cmp    $0x40,%al
  80152f:	7e 25                	jle    801556 <str2lower+0x5c>
  801531:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801534:	8b 45 0c             	mov    0xc(%ebp),%eax
  801537:	01 d0                	add    %edx,%eax
  801539:	8a 00                	mov    (%eax),%al
  80153b:	3c 5a                	cmp    $0x5a,%al
  80153d:	7f 17                	jg     801556 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80153f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801542:	8b 45 08             	mov    0x8(%ebp),%eax
  801545:	01 d0                	add    %edx,%eax
  801547:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80154a:	8b 55 08             	mov    0x8(%ebp),%edx
  80154d:	01 ca                	add    %ecx,%edx
  80154f:	8a 12                	mov    (%edx),%dl
  801551:	83 c2 20             	add    $0x20,%edx
  801554:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801556:	ff 45 fc             	incl   -0x4(%ebp)
  801559:	ff 75 0c             	pushl  0xc(%ebp)
  80155c:	e8 01 f8 ff ff       	call   800d62 <strlen>
  801561:	83 c4 04             	add    $0x4,%esp
  801564:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801567:	7f a6                	jg     80150f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801569:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80156c:	c9                   	leave  
  80156d:	c3                   	ret    

0080156e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80156e:	55                   	push   %ebp
  80156f:	89 e5                	mov    %esp,%ebp
  801571:	57                   	push   %edi
  801572:	56                   	push   %esi
  801573:	53                   	push   %ebx
  801574:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
  80157a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80157d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801580:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801583:	8b 7d 18             	mov    0x18(%ebp),%edi
  801586:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801589:	cd 30                	int    $0x30
  80158b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80158e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801591:	83 c4 10             	add    $0x10,%esp
  801594:	5b                   	pop    %ebx
  801595:	5e                   	pop    %esi
  801596:	5f                   	pop    %edi
  801597:	5d                   	pop    %ebp
  801598:	c3                   	ret    

00801599 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801599:	55                   	push   %ebp
  80159a:	89 e5                	mov    %esp,%ebp
  80159c:	83 ec 04             	sub    $0x4,%esp
  80159f:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8015a5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015a8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	6a 00                	push   $0x0
  8015b1:	51                   	push   %ecx
  8015b2:	52                   	push   %edx
  8015b3:	ff 75 0c             	pushl  0xc(%ebp)
  8015b6:	50                   	push   %eax
  8015b7:	6a 00                	push   $0x0
  8015b9:	e8 b0 ff ff ff       	call   80156e <syscall>
  8015be:	83 c4 18             	add    $0x18,%esp
}
  8015c1:	90                   	nop
  8015c2:	c9                   	leave  
  8015c3:	c3                   	ret    

008015c4 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015c4:	55                   	push   %ebp
  8015c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 02                	push   $0x2
  8015d3:	e8 96 ff ff ff       	call   80156e <syscall>
  8015d8:	83 c4 18             	add    $0x18,%esp
}
  8015db:	c9                   	leave  
  8015dc:	c3                   	ret    

008015dd <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015dd:	55                   	push   %ebp
  8015de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 03                	push   $0x3
  8015ec:	e8 7d ff ff ff       	call   80156e <syscall>
  8015f1:	83 c4 18             	add    $0x18,%esp
}
  8015f4:	90                   	nop
  8015f5:	c9                   	leave  
  8015f6:	c3                   	ret    

008015f7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015f7:	55                   	push   %ebp
  8015f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 00                	push   $0x0
  801602:	6a 00                	push   $0x0
  801604:	6a 04                	push   $0x4
  801606:	e8 63 ff ff ff       	call   80156e <syscall>
  80160b:	83 c4 18             	add    $0x18,%esp
}
  80160e:	90                   	nop
  80160f:	c9                   	leave  
  801610:	c3                   	ret    

00801611 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801611:	55                   	push   %ebp
  801612:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801614:	8b 55 0c             	mov    0xc(%ebp),%edx
  801617:	8b 45 08             	mov    0x8(%ebp),%eax
  80161a:	6a 00                	push   $0x0
  80161c:	6a 00                	push   $0x0
  80161e:	6a 00                	push   $0x0
  801620:	52                   	push   %edx
  801621:	50                   	push   %eax
  801622:	6a 08                	push   $0x8
  801624:	e8 45 ff ff ff       	call   80156e <syscall>
  801629:	83 c4 18             	add    $0x18,%esp
}
  80162c:	c9                   	leave  
  80162d:	c3                   	ret    

0080162e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80162e:	55                   	push   %ebp
  80162f:	89 e5                	mov    %esp,%ebp
  801631:	56                   	push   %esi
  801632:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801633:	8b 75 18             	mov    0x18(%ebp),%esi
  801636:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801639:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80163c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80163f:	8b 45 08             	mov    0x8(%ebp),%eax
  801642:	56                   	push   %esi
  801643:	53                   	push   %ebx
  801644:	51                   	push   %ecx
  801645:	52                   	push   %edx
  801646:	50                   	push   %eax
  801647:	6a 09                	push   $0x9
  801649:	e8 20 ff ff ff       	call   80156e <syscall>
  80164e:	83 c4 18             	add    $0x18,%esp
}
  801651:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801654:	5b                   	pop    %ebx
  801655:	5e                   	pop    %esi
  801656:	5d                   	pop    %ebp
  801657:	c3                   	ret    

00801658 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80165b:	6a 00                	push   $0x0
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	ff 75 08             	pushl  0x8(%ebp)
  801666:	6a 0a                	push   $0xa
  801668:	e8 01 ff ff ff       	call   80156e <syscall>
  80166d:	83 c4 18             	add    $0x18,%esp
}
  801670:	c9                   	leave  
  801671:	c3                   	ret    

00801672 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801672:	55                   	push   %ebp
  801673:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	ff 75 0c             	pushl  0xc(%ebp)
  80167e:	ff 75 08             	pushl  0x8(%ebp)
  801681:	6a 0b                	push   $0xb
  801683:	e8 e6 fe ff ff       	call   80156e <syscall>
  801688:	83 c4 18             	add    $0x18,%esp
}
  80168b:	c9                   	leave  
  80168c:	c3                   	ret    

0080168d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80168d:	55                   	push   %ebp
  80168e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	6a 00                	push   $0x0
  80169a:	6a 0c                	push   $0xc
  80169c:	e8 cd fe ff ff       	call   80156e <syscall>
  8016a1:	83 c4 18             	add    $0x18,%esp
}
  8016a4:	c9                   	leave  
  8016a5:	c3                   	ret    

008016a6 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8016a6:	55                   	push   %ebp
  8016a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	6a 0d                	push   $0xd
  8016b5:	e8 b4 fe ff ff       	call   80156e <syscall>
  8016ba:	83 c4 18             	add    $0x18,%esp
}
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 0e                	push   $0xe
  8016ce:	e8 9b fe ff ff       	call   80156e <syscall>
  8016d3:	83 c4 18             	add    $0x18,%esp
}
  8016d6:	c9                   	leave  
  8016d7:	c3                   	ret    

008016d8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016d8:	55                   	push   %ebp
  8016d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016db:	6a 00                	push   $0x0
  8016dd:	6a 00                	push   $0x0
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 0f                	push   $0xf
  8016e7:	e8 82 fe ff ff       	call   80156e <syscall>
  8016ec:	83 c4 18             	add    $0x18,%esp
}
  8016ef:	c9                   	leave  
  8016f0:	c3                   	ret    

008016f1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016f1:	55                   	push   %ebp
  8016f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016f4:	6a 00                	push   $0x0
  8016f6:	6a 00                	push   $0x0
  8016f8:	6a 00                	push   $0x0
  8016fa:	6a 00                	push   $0x0
  8016fc:	ff 75 08             	pushl  0x8(%ebp)
  8016ff:	6a 10                	push   $0x10
  801701:	e8 68 fe ff ff       	call   80156e <syscall>
  801706:	83 c4 18             	add    $0x18,%esp
}
  801709:	c9                   	leave  
  80170a:	c3                   	ret    

0080170b <sys_scarce_memory>:

void sys_scarce_memory()
{
  80170b:	55                   	push   %ebp
  80170c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80170e:	6a 00                	push   $0x0
  801710:	6a 00                	push   $0x0
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	6a 11                	push   $0x11
  80171a:	e8 4f fe ff ff       	call   80156e <syscall>
  80171f:	83 c4 18             	add    $0x18,%esp
}
  801722:	90                   	nop
  801723:	c9                   	leave  
  801724:	c3                   	ret    

00801725 <sys_cputc>:

void
sys_cputc(const char c)
{
  801725:	55                   	push   %ebp
  801726:	89 e5                	mov    %esp,%ebp
  801728:	83 ec 04             	sub    $0x4,%esp
  80172b:	8b 45 08             	mov    0x8(%ebp),%eax
  80172e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801731:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 00                	push   $0x0
  80173d:	50                   	push   %eax
  80173e:	6a 01                	push   $0x1
  801740:	e8 29 fe ff ff       	call   80156e <syscall>
  801745:	83 c4 18             	add    $0x18,%esp
}
  801748:	90                   	nop
  801749:	c9                   	leave  
  80174a:	c3                   	ret    

0080174b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80174b:	55                   	push   %ebp
  80174c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	6a 14                	push   $0x14
  80175a:	e8 0f fe ff ff       	call   80156e <syscall>
  80175f:	83 c4 18             	add    $0x18,%esp
}
  801762:	90                   	nop
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
  801768:	83 ec 04             	sub    $0x4,%esp
  80176b:	8b 45 10             	mov    0x10(%ebp),%eax
  80176e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801771:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801774:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801778:	8b 45 08             	mov    0x8(%ebp),%eax
  80177b:	6a 00                	push   $0x0
  80177d:	51                   	push   %ecx
  80177e:	52                   	push   %edx
  80177f:	ff 75 0c             	pushl  0xc(%ebp)
  801782:	50                   	push   %eax
  801783:	6a 15                	push   $0x15
  801785:	e8 e4 fd ff ff       	call   80156e <syscall>
  80178a:	83 c4 18             	add    $0x18,%esp
}
  80178d:	c9                   	leave  
  80178e:	c3                   	ret    

0080178f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80178f:	55                   	push   %ebp
  801790:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801792:	8b 55 10             	mov    0x10(%ebp),%edx
  801795:	8b 45 0c             	mov    0xc(%ebp),%eax
  801798:	6a 00                	push   $0x0
  80179a:	6a 00                	push   $0x0
  80179c:	52                   	push   %edx
  80179d:	50                   	push   %eax
  80179e:	ff 75 08             	pushl  0x8(%ebp)
  8017a1:	6a 16                	push   $0x16
  8017a3:	e8 c6 fd ff ff       	call   80156e <syscall>
  8017a8:	83 c4 18             	add    $0x18,%esp
}
  8017ab:	c9                   	leave  
  8017ac:	c3                   	ret    

008017ad <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017ad:	55                   	push   %ebp
  8017ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	52                   	push   %edx
  8017bd:	50                   	push   %eax
  8017be:	6a 17                	push   $0x17
  8017c0:	e8 a9 fd ff ff       	call   80156e <syscall>
  8017c5:	83 c4 18             	add    $0x18,%esp
}
  8017c8:	c9                   	leave  
  8017c9:	c3                   	ret    

008017ca <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017ca:	55                   	push   %ebp
  8017cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	52                   	push   %edx
  8017da:	50                   	push   %eax
  8017db:	6a 18                	push   $0x18
  8017dd:	e8 8c fd ff ff       	call   80156e <syscall>
  8017e2:	83 c4 18             	add    $0x18,%esp
}
  8017e5:	c9                   	leave  
  8017e6:	c3                   	ret    

008017e7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017e7:	55                   	push   %ebp
  8017e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ed:	6a 00                	push   $0x0
  8017ef:	ff 75 14             	pushl  0x14(%ebp)
  8017f2:	ff 75 10             	pushl  0x10(%ebp)
  8017f5:	ff 75 0c             	pushl  0xc(%ebp)
  8017f8:	50                   	push   %eax
  8017f9:	6a 19                	push   $0x19
  8017fb:	e8 6e fd ff ff       	call   80156e <syscall>
  801800:	83 c4 18             	add    $0x18,%esp
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801808:	8b 45 08             	mov    0x8(%ebp),%eax
  80180b:	6a 00                	push   $0x0
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	50                   	push   %eax
  801814:	6a 1a                	push   $0x1a
  801816:	e8 53 fd ff ff       	call   80156e <syscall>
  80181b:	83 c4 18             	add    $0x18,%esp
}
  80181e:	90                   	nop
  80181f:	c9                   	leave  
  801820:	c3                   	ret    

00801821 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801821:	55                   	push   %ebp
  801822:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801824:	8b 45 08             	mov    0x8(%ebp),%eax
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	50                   	push   %eax
  801830:	6a 1b                	push   $0x1b
  801832:	e8 37 fd ff ff       	call   80156e <syscall>
  801837:	83 c4 18             	add    $0x18,%esp
}
  80183a:	c9                   	leave  
  80183b:	c3                   	ret    

0080183c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80183c:	55                   	push   %ebp
  80183d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 05                	push   $0x5
  80184b:	e8 1e fd ff ff       	call   80156e <syscall>
  801850:	83 c4 18             	add    $0x18,%esp
}
  801853:	c9                   	leave  
  801854:	c3                   	ret    

00801855 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801855:	55                   	push   %ebp
  801856:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 06                	push   $0x6
  801864:	e8 05 fd ff ff       	call   80156e <syscall>
  801869:	83 c4 18             	add    $0x18,%esp
}
  80186c:	c9                   	leave  
  80186d:	c3                   	ret    

0080186e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80186e:	55                   	push   %ebp
  80186f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 07                	push   $0x7
  80187d:	e8 ec fc ff ff       	call   80156e <syscall>
  801882:	83 c4 18             	add    $0x18,%esp
}
  801885:	c9                   	leave  
  801886:	c3                   	ret    

00801887 <sys_exit_env>:


void sys_exit_env(void)
{
  801887:	55                   	push   %ebp
  801888:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	6a 1c                	push   $0x1c
  801896:	e8 d3 fc ff ff       	call   80156e <syscall>
  80189b:	83 c4 18             	add    $0x18,%esp
}
  80189e:	90                   	nop
  80189f:	c9                   	leave  
  8018a0:	c3                   	ret    

008018a1 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8018a1:	55                   	push   %ebp
  8018a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 00                	push   $0x0
  8018a8:	ff 75 10             	pushl  0x10(%ebp)
  8018ab:	ff 75 0c             	pushl  0xc(%ebp)
  8018ae:	ff 75 08             	pushl  0x8(%ebp)
  8018b1:	6a 13                	push   $0x13
  8018b3:	e8 b6 fc ff ff       	call   80156e <syscall>
  8018b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bb:	90                   	nop
}
  8018bc:	c9                   	leave  
  8018bd:	c3                   	ret    

008018be <sys_rcr2>:
uint32 sys_rcr2()
{
  8018be:	55                   	push   %ebp
  8018bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 00                	push   $0x0
  8018c5:	6a 00                	push   $0x0
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 1e                	push   $0x1e
  8018cd:	e8 9c fc ff ff       	call   80156e <syscall>
  8018d2:	83 c4 18             	add    $0x18,%esp
}
  8018d5:	c9                   	leave  
  8018d6:	c3                   	ret    

008018d7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018d7:	55                   	push   %ebp
  8018d8:	89 e5                	mov    %esp,%ebp
  8018da:	83 ec 04             	sub    $0x4,%esp
  8018dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018e3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	50                   	push   %eax
  8018f0:	6a 1f                	push   $0x1f
  8018f2:	e8 77 fc ff ff       	call   80156e <syscall>
  8018f7:	83 c4 18             	add    $0x18,%esp
	return ;
  8018fa:	90                   	nop
}
  8018fb:	c9                   	leave  
  8018fc:	c3                   	ret    

008018fd <rsttst>:
void rsttst()
{
  8018fd:	55                   	push   %ebp
  8018fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 21                	push   $0x21
  80190c:	e8 5d fc ff ff       	call   80156e <syscall>
  801911:	83 c4 18             	add    $0x18,%esp
	return ;
  801914:	90                   	nop
}
  801915:	c9                   	leave  
  801916:	c3                   	ret    

00801917 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801917:	55                   	push   %ebp
  801918:	89 e5                	mov    %esp,%ebp
  80191a:	83 ec 04             	sub    $0x4,%esp
  80191d:	8b 45 14             	mov    0x14(%ebp),%eax
  801920:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801923:	8b 55 18             	mov    0x18(%ebp),%edx
  801926:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80192a:	52                   	push   %edx
  80192b:	50                   	push   %eax
  80192c:	ff 75 10             	pushl  0x10(%ebp)
  80192f:	ff 75 0c             	pushl  0xc(%ebp)
  801932:	ff 75 08             	pushl  0x8(%ebp)
  801935:	6a 20                	push   $0x20
  801937:	e8 32 fc ff ff       	call   80156e <syscall>
  80193c:	83 c4 18             	add    $0x18,%esp
	return ;
  80193f:	90                   	nop
}
  801940:	c9                   	leave  
  801941:	c3                   	ret    

00801942 <chktst>:
void chktst(uint32 n)
{
  801942:	55                   	push   %ebp
  801943:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801945:	6a 00                	push   $0x0
  801947:	6a 00                	push   $0x0
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	ff 75 08             	pushl  0x8(%ebp)
  801950:	6a 22                	push   $0x22
  801952:	e8 17 fc ff ff       	call   80156e <syscall>
  801957:	83 c4 18             	add    $0x18,%esp
	return ;
  80195a:	90                   	nop
}
  80195b:	c9                   	leave  
  80195c:	c3                   	ret    

0080195d <inctst>:

void inctst()
{
  80195d:	55                   	push   %ebp
  80195e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801960:	6a 00                	push   $0x0
  801962:	6a 00                	push   $0x0
  801964:	6a 00                	push   $0x0
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	6a 23                	push   $0x23
  80196c:	e8 fd fb ff ff       	call   80156e <syscall>
  801971:	83 c4 18             	add    $0x18,%esp
	return ;
  801974:	90                   	nop
}
  801975:	c9                   	leave  
  801976:	c3                   	ret    

00801977 <gettst>:
uint32 gettst()
{
  801977:	55                   	push   %ebp
  801978:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80197a:	6a 00                	push   $0x0
  80197c:	6a 00                	push   $0x0
  80197e:	6a 00                	push   $0x0
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	6a 24                	push   $0x24
  801986:	e8 e3 fb ff ff       	call   80156e <syscall>
  80198b:	83 c4 18             	add    $0x18,%esp
}
  80198e:	c9                   	leave  
  80198f:	c3                   	ret    

00801990 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801990:	55                   	push   %ebp
  801991:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	6a 25                	push   $0x25
  80199f:	e8 ca fb ff ff       	call   80156e <syscall>
  8019a4:	83 c4 18             	add    $0x18,%esp
  8019a7:	a3 e4 f0 80 00       	mov    %eax,0x80f0e4
	return uheapPlaceStrategy ;
  8019ac:	a1 e4 f0 80 00       	mov    0x80f0e4,%eax
}
  8019b1:	c9                   	leave  
  8019b2:	c3                   	ret    

008019b3 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019b3:	55                   	push   %ebp
  8019b4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b9:	a3 e4 f0 80 00       	mov    %eax,0x80f0e4
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019be:	6a 00                	push   $0x0
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	ff 75 08             	pushl  0x8(%ebp)
  8019c9:	6a 26                	push   $0x26
  8019cb:	e8 9e fb ff ff       	call   80156e <syscall>
  8019d0:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d3:	90                   	nop
}
  8019d4:	c9                   	leave  
  8019d5:	c3                   	ret    

008019d6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
  8019d9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019da:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019dd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e6:	6a 00                	push   $0x0
  8019e8:	53                   	push   %ebx
  8019e9:	51                   	push   %ecx
  8019ea:	52                   	push   %edx
  8019eb:	50                   	push   %eax
  8019ec:	6a 27                	push   $0x27
  8019ee:	e8 7b fb ff ff       	call   80156e <syscall>
  8019f3:	83 c4 18             	add    $0x18,%esp
}
  8019f6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019f9:	c9                   	leave  
  8019fa:	c3                   	ret    

008019fb <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019fb:	55                   	push   %ebp
  8019fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a01:	8b 45 08             	mov    0x8(%ebp),%eax
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	6a 00                	push   $0x0
  801a0a:	52                   	push   %edx
  801a0b:	50                   	push   %eax
  801a0c:	6a 28                	push   $0x28
  801a0e:	e8 5b fb ff ff       	call   80156e <syscall>
  801a13:	83 c4 18             	add    $0x18,%esp
}
  801a16:	c9                   	leave  
  801a17:	c3                   	ret    

00801a18 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a18:	55                   	push   %ebp
  801a19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a1b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a1e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a21:	8b 45 08             	mov    0x8(%ebp),%eax
  801a24:	6a 00                	push   $0x0
  801a26:	51                   	push   %ecx
  801a27:	ff 75 10             	pushl  0x10(%ebp)
  801a2a:	52                   	push   %edx
  801a2b:	50                   	push   %eax
  801a2c:	6a 29                	push   $0x29
  801a2e:	e8 3b fb ff ff       	call   80156e <syscall>
  801a33:	83 c4 18             	add    $0x18,%esp
}
  801a36:	c9                   	leave  
  801a37:	c3                   	ret    

00801a38 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a38:	55                   	push   %ebp
  801a39:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a3b:	6a 00                	push   $0x0
  801a3d:	6a 00                	push   $0x0
  801a3f:	ff 75 10             	pushl  0x10(%ebp)
  801a42:	ff 75 0c             	pushl  0xc(%ebp)
  801a45:	ff 75 08             	pushl  0x8(%ebp)
  801a48:	6a 12                	push   $0x12
  801a4a:	e8 1f fb ff ff       	call   80156e <syscall>
  801a4f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a52:	90                   	nop
}
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    

00801a55 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a55:	55                   	push   %ebp
  801a56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a58:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	52                   	push   %edx
  801a65:	50                   	push   %eax
  801a66:	6a 2a                	push   $0x2a
  801a68:	e8 01 fb ff ff       	call   80156e <syscall>
  801a6d:	83 c4 18             	add    $0x18,%esp
	return;
  801a70:	90                   	nop
}
  801a71:	c9                   	leave  
  801a72:	c3                   	ret    

00801a73 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a73:	55                   	push   %ebp
  801a74:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a76:	6a 00                	push   $0x0
  801a78:	6a 00                	push   $0x0
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 2b                	push   $0x2b
  801a82:	e8 e7 fa ff ff       	call   80156e <syscall>
  801a87:	83 c4 18             	add    $0x18,%esp
}
  801a8a:	c9                   	leave  
  801a8b:	c3                   	ret    

00801a8c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a8c:	55                   	push   %ebp
  801a8d:	89 e5                	mov    %esp,%ebp
  801a8f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a92:	83 ec 04             	sub    $0x4,%esp
  801a95:	68 88 25 80 00       	push   $0x802588
  801a9a:	68 0a 01 00 00       	push   $0x10a
  801a9f:	68 98 25 80 00       	push   $0x802598
  801aa4:	e8 12 e9 ff ff       	call   8003bb <_panic>

00801aa9 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801aa9:	55                   	push   %ebp
  801aaa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801aac:	6a 00                	push   $0x0
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 00                	push   $0x0
  801ab2:	ff 75 0c             	pushl  0xc(%ebp)
  801ab5:	ff 75 08             	pushl  0x8(%ebp)
  801ab8:	6a 33                	push   $0x33
  801aba:	e8 af fa ff ff       	call   80156e <syscall>
  801abf:	83 c4 18             	add    $0x18,%esp
	return;
  801ac2:	90                   	nop
}
  801ac3:	c9                   	leave  
  801ac4:	c3                   	ret    

00801ac5 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ac5:	55                   	push   %ebp
  801ac6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	ff 75 0c             	pushl  0xc(%ebp)
  801ad1:	ff 75 08             	pushl  0x8(%ebp)
  801ad4:	6a 34                	push   $0x34
  801ad6:	e8 93 fa ff ff       	call   80156e <syscall>
  801adb:	83 c4 18             	add    $0x18,%esp
	return ;
  801ade:	90                   	nop
}
  801adf:	c9                   	leave  
  801ae0:	c3                   	ret    
  801ae1:	66 90                	xchg   %ax,%ax
  801ae3:	90                   	nop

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
