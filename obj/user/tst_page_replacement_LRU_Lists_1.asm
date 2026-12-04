
obj/user/tst_page_replacement_LRU_Lists_1:     file format elf32-i386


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
  800031:	e8 3d 02 00 00       	call   800273 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
char* __ptr__ = (char* )0x0801000 ;
char* __ptr2__ = (char* )0x0804000 ;
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	83 ec 54             	sub    $0x54,%esp
	printStats = 0;
  80003f:	c7 05 08 30 80 00 00 	movl   $0x0,0x803008
  800046:	00 00 00 

	//("STEP 0: checking Initial WS entries ...\n");
	{
		uint32 actual_active_list[5] ;
		{
			actual_active_list[0] = 0xeebfd000;
  800049:	c7 45 c0 00 d0 bf ee 	movl   $0xeebfd000,-0x40(%ebp)
			actual_active_list[1] = 0x803000;
  800050:	c7 45 c4 00 30 80 00 	movl   $0x803000,-0x3c(%ebp)
			actual_active_list[2] = 0x802000;
  800057:	c7 45 c8 00 20 80 00 	movl   $0x802000,-0x38(%ebp)
			actual_active_list[3] = 0x801000;
  80005e:	c7 45 cc 00 10 80 00 	movl   $0x801000,-0x34(%ebp)
			actual_active_list[4] = 0x800000;
  800065:	c7 45 d0 00 00 80 00 	movl   $0x800000,-0x30(%ebp)
		}
		uint32 actual_second_list[5] ;
		{
			actual_second_list[0] = 0x808000 ;
  80006c:	c7 45 ac 00 80 80 00 	movl   $0x808000,-0x54(%ebp)
			actual_second_list[1] = 0x807000 ;
  800073:	c7 45 b0 00 70 80 00 	movl   $0x807000,-0x50(%ebp)
			actual_second_list[2] = 0x806000 ;
  80007a:	c7 45 b4 00 60 80 00 	movl   $0x806000,-0x4c(%ebp)
			actual_second_list[3] = 0x805000 ;
  800081:	c7 45 b8 00 50 80 00 	movl   $0x805000,-0x48(%ebp)
			actual_second_list[4] = 0x804000 ;
  800088:	c7 45 bc 00 40 80 00 	movl   $0x804000,-0x44(%ebp)
		}
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 5, 5);
  80008f:	6a 05                	push   $0x5
  800091:	6a 05                	push   $0x5
  800093:	8d 45 ac             	lea    -0x54(%ebp),%eax
  800096:	50                   	push   %eax
  800097:	8d 45 c0             	lea    -0x40(%ebp),%eax
  80009a:	50                   	push   %eax
  80009b:	e8 6b 1a 00 00       	call   801b0b <sys_check_LRU_lists>
  8000a0:	83 c4 10             	add    $0x10,%esp
  8000a3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(check == 0)
  8000a6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8000aa:	75 14                	jne    8000c0 <_main+0x88>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  8000ac:	83 ec 04             	sub    $0x4,%esp
  8000af:	68 80 1e 80 00       	push   $0x801e80
  8000b4:	6a 28                	push   $0x28
  8000b6:	68 04 1f 80 00       	push   $0x801f04
  8000bb:	e8 30 04 00 00       	call   8004f0 <_panic>
	}

	int freePages = sys_calculate_free_frames();
  8000c0:	e8 fd 16 00 00       	call   8017c2 <sys_calculate_free_frames>
  8000c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  8000c8:	e8 40 17 00 00       	call   80180d <sys_pf_calculate_allocated_pages>
  8000cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1] ;
  8000d0:	a0 5f e0 80 00       	mov    0x80e05f,%al
  8000d5:	88 45 e3             	mov    %al,-0x1d(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
  8000d8:	a0 5f f0 80 00       	mov    0x80f05f,%al
  8000dd:	88 45 e2             	mov    %al,-0x1e(%ebp)
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000e7:	eb 4a                	jmp    800133 <_main+0xfb>
	{
		__arr__[i] = 'A' ;
  8000e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000ec:	05 60 30 80 00       	add    $0x803060,%eax
  8000f1:	c6 00 41             	movb   $0x41,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr2__ ;
		/*==========================================================================*/
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ + garbage5;
  8000f4:	a1 00 30 80 00       	mov    0x803000,%eax
  8000f9:	8a 00                	mov    (%eax),%al
  8000fb:	88 c2                	mov    %al,%dl
  8000fd:	8a 45 f7             	mov    -0x9(%ebp),%al
  800100:	01 d0                	add    %edx,%eax
  800102:	88 45 e1             	mov    %al,-0x1f(%ebp)
		garbage5 = *__ptr2__ + garbage4;
  800105:	a1 04 30 80 00       	mov    0x803004,%eax
  80010a:	8a 00                	mov    (%eax),%al
  80010c:	88 c2                	mov    %al,%dl
  80010e:	8a 45 e1             	mov    -0x1f(%ebp),%al
  800111:	01 d0                	add    %edx,%eax
  800113:	88 45 f7             	mov    %al,-0x9(%ebp)
		__ptr__++ ; __ptr2__++ ;
  800116:	a1 00 30 80 00       	mov    0x803000,%eax
  80011b:	40                   	inc    %eax
  80011c:	a3 00 30 80 00       	mov    %eax,0x803000
  800121:	a1 04 30 80 00       	mov    0x803004,%eax
  800126:	40                   	inc    %eax
  800127:	a3 04 30 80 00       	mov    %eax,0x803004
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  80012c:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  800133:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  80013a:	7e ad                	jle    8000e9 <_main+0xb1>
		garbage5 = *__ptr2__ + garbage4;
		__ptr__++ ; __ptr2__++ ;
	}

	//===================
	bool is_correct = 1;
  80013c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)

	cprintf_colored(TEXT_light_cyan, "%~Checking Allocation in Mem & Page File... \n");
  800143:	83 ec 08             	sub    $0x8,%esp
  800146:	68 2c 1f 80 00       	push   $0x801f2c
  80014b:	6a 0b                	push   $0xb
  80014d:	e8 99 06 00 00       	call   8007eb <cprintf_colored>
  800152:	83 c4 10             	add    $0x10,%esp
	{
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file\n"); }
  800155:	e8 b3 16 00 00       	call   80180d <sys_pf_calculate_allocated_pages>
  80015a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80015d:	74 1b                	je     80017a <_main+0x142>
  80015f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800166:	83 ec 04             	sub    $0x4,%esp
  800169:	68 5c 1f 80 00       	push   $0x801f5c
  80016e:	6a 46                	push   $0x46
  800170:	68 04 1f 80 00       	push   $0x801f04
  800175:	e8 76 03 00 00       	call   8004f0 <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  80017a:	e8 43 16 00 00       	call   8017c2 <sys_calculate_free_frames>
  80017f:	89 c3                	mov    %eax,%ebx
  800181:	e8 55 16 00 00       	call   8017db <sys_calculate_modified_frames>
  800186:	01 d8                	add    %ebx,%eax
  800188:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  80018b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80018e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  800191:	74 1b                	je     8001ae <_main+0x176>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
  800193:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  80019a:	83 ec 04             	sub    $0x4,%esp
  80019d:	68 c8 1f 80 00       	push   $0x801fc8
  8001a2:	6a 4a                	push   $0x4a
  8001a4:	68 04 1f 80 00       	push   $0x801f04
  8001a9:	e8 42 03 00 00       	call   8004f0 <_panic>
	}

	cprintf_colored(TEXT_light_cyan, "%~\nChecking CONTENT in Mem ... \n");
  8001ae:	83 ec 08             	sub    $0x8,%esp
  8001b1:	68 30 20 80 00       	push   $0x802030
  8001b6:	6a 0b                	push   $0xb
  8001b8:	e8 2e 06 00 00       	call   8007eb <cprintf_colored>
  8001bd:	83 c4 10             	add    $0x10,%esp
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8001c0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001c7:	eb 30                	jmp    8001f9 <_main+0x1c1>
			if( __arr__[i] != 'A') { is_correct = 0; panic("Modified page(s) not restored correctly\n"); }
  8001c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001cc:	05 60 30 80 00       	add    $0x803060,%eax
  8001d1:	8a 00                	mov    (%eax),%al
  8001d3:	3c 41                	cmp    $0x41,%al
  8001d5:	74 1b                	je     8001f2 <_main+0x1ba>
  8001d7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8001de:	83 ec 04             	sub    $0x4,%esp
  8001e1:	68 54 20 80 00       	push   $0x802054
  8001e6:	6a 50                	push   $0x50
  8001e8:	68 04 1f 80 00       	push   $0x801f04
  8001ed:	e8 fe 02 00 00       	call   8004f0 <_panic>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
	}

	cprintf_colored(TEXT_light_cyan, "%~\nChecking CONTENT in Mem ... \n");
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8001f2:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8001f9:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  800200:	7e c7                	jle    8001c9 <_main+0x191>
			if( __arr__[i] != 'A') { is_correct = 0; panic("Modified page(s) not restored correctly\n"); }
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file\n"); }
  800202:	e8 06 16 00 00       	call   80180d <sys_pf_calculate_allocated_pages>
  800207:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80020a:	74 1b                	je     800227 <_main+0x1ef>
  80020c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800213:	83 ec 04             	sub    $0x4,%esp
  800216:	68 5c 1f 80 00       	push   $0x801f5c
  80021b:	6a 51                	push   $0x51
  80021d:	68 04 1f 80 00       	push   $0x801f04
  800222:	e8 c9 02 00 00       	call   8004f0 <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  800227:	e8 96 15 00 00       	call   8017c2 <sys_calculate_free_frames>
  80022c:	89 c3                	mov    %eax,%ebx
  80022e:	e8 a8 15 00 00       	call   8017db <sys_calculate_modified_frames>
  800233:	01 d8                	add    %ebx,%eax
  800235:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  800238:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80023b:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80023e:	74 1b                	je     80025b <_main+0x223>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
  800240:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800247:	83 ec 04             	sub    $0x4,%esp
  80024a:	68 c8 1f 80 00       	push   $0x801fc8
  80024f:	6a 55                	push   $0x55
  800251:	68 04 1f 80 00       	push   $0x801f04
  800256:	e8 95 02 00 00       	call   8004f0 <_panic>

	}

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [ALLOCATION] using APRROXIMATED LRU is completed successfully\n");
  80025b:	83 ec 08             	sub    $0x8,%esp
  80025e:	68 80 20 80 00       	push   $0x802080
  800263:	6a 0a                	push   $0xa
  800265:	e8 81 05 00 00       	call   8007eb <cprintf_colored>
  80026a:	83 c4 10             	add    $0x10,%esp

	return;
  80026d:	90                   	nop
}
  80026e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800271:	c9                   	leave  
  800272:	c3                   	ret    

00800273 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800273:	55                   	push   %ebp
  800274:	89 e5                	mov    %esp,%ebp
  800276:	57                   	push   %edi
  800277:	56                   	push   %esi
  800278:	53                   	push   %ebx
  800279:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80027f:	e8 06 17 00 00       	call   80198a <sys_getenvindex>
  800284:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800287:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80028a:	89 d0                	mov    %edx,%eax
  80028c:	c1 e0 03             	shl    $0x3,%eax
  80028f:	01 d0                	add    %edx,%eax
  800291:	c1 e0 05             	shl    $0x5,%eax
  800294:	01 d0                	add    %edx,%eax
  800296:	c1 e0 04             	shl    $0x4,%eax
  800299:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80029e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a8:	8a 40 18             	mov    0x18(%eax),%al
  8002ab:	84 c0                	test   %al,%al
  8002ad:	74 0d                	je     8002bc <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002af:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b4:	83 c0 18             	add    $0x18,%eax
  8002b7:	a3 0c 30 80 00       	mov    %eax,0x80300c

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002bc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002c0:	7e 0a                	jle    8002cc <libmain+0x59>
		binaryname = argv[0];
  8002c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002c5:	8b 00                	mov    (%eax),%eax
  8002c7:	a3 0c 30 80 00       	mov    %eax,0x80300c

	// call user main routine
	_main(argc, argv);
  8002cc:	83 ec 08             	sub    $0x8,%esp
  8002cf:	ff 75 0c             	pushl  0xc(%ebp)
  8002d2:	ff 75 08             	pushl  0x8(%ebp)
  8002d5:	e8 5e fd ff ff       	call   800038 <_main>
  8002da:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002dd:	a1 08 30 80 00       	mov    0x803008,%eax
  8002e2:	85 c0                	test   %eax,%eax
  8002e4:	0f 84 d4 01 00 00    	je     8004be <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002ea:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002f0:	bb 67 22 80 00       	mov    $0x802267,%ebx
  8002f5:	ba 0e 00 00 00       	mov    $0xe,%edx
  8002fa:	89 c7                	mov    %eax,%edi
  8002fc:	89 de                	mov    %ebx,%esi
  8002fe:	89 d1                	mov    %edx,%ecx
  800300:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800302:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800308:	b9 56 00 00 00       	mov    $0x56,%ecx
  80030d:	b0 00                	mov    $0x0,%al
  80030f:	89 d7                	mov    %edx,%edi
  800311:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800313:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80031a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80031d:	83 ec 08             	sub    $0x8,%esp
  800320:	50                   	push   %eax
  800321:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800327:	50                   	push   %eax
  800328:	e8 5d 18 00 00       	call   801b8a <sys_utilities>
  80032d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800330:	e8 dd 13 00 00       	call   801712 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800335:	83 ec 0c             	sub    $0xc,%esp
  800338:	68 04 21 80 00       	push   $0x802104
  80033d:	e8 7c 04 00 00       	call   8007be <cprintf>
  800342:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800345:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800348:	85 c0                	test   %eax,%eax
  80034a:	74 58                	je     8003a4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80034c:	e8 57 18 00 00       	call   801ba8 <sys_get_optimal_num_faults>
  800351:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800354:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80035a:	bb cb 22 80 00       	mov    $0x8022cb,%ebx
  80035f:	ba 11 00 00 00       	mov    $0x11,%edx
  800364:	89 c7                	mov    %eax,%edi
  800366:	89 de                	mov    %ebx,%esi
  800368:	89 d1                	mov    %edx,%ecx
  80036a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80036c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80036f:	b9 53 00 00 00       	mov    $0x53,%ecx
  800374:	b0 00                	mov    $0x0,%al
  800376:	89 d7                	mov    %edx,%edi
  800378:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80037a:	83 ec 08             	sub    $0x8,%esp
  80037d:	ff 75 dc             	pushl  -0x24(%ebp)
  800380:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800386:	50                   	push   %eax
  800387:	e8 fe 17 00 00       	call   801b8a <sys_utilities>
  80038c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80038f:	83 ec 08             	sub    $0x8,%esp
  800392:	ff 75 dc             	pushl  -0x24(%ebp)
  800395:	68 2c 21 80 00       	push   $0x80212c
  80039a:	e8 1f 04 00 00       	call   8007be <cprintf>
  80039f:	83 c4 10             	add    $0x10,%esp
  8003a2:	eb 59                	jmp    8003fd <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003a4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003a9:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  8003af:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b4:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  8003ba:	83 ec 04             	sub    $0x4,%esp
  8003bd:	52                   	push   %edx
  8003be:	50                   	push   %eax
  8003bf:	68 50 21 80 00       	push   $0x802150
  8003c4:	e8 f5 03 00 00       	call   8007be <cprintf>
  8003c9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d1:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  8003d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003dc:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8003e2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e7:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  8003ed:	51                   	push   %ecx
  8003ee:	52                   	push   %edx
  8003ef:	50                   	push   %eax
  8003f0:	68 7c 21 80 00       	push   $0x80217c
  8003f5:	e8 c4 03 00 00       	call   8007be <cprintf>
  8003fa:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8003fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800402:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800408:	83 ec 08             	sub    $0x8,%esp
  80040b:	50                   	push   %eax
  80040c:	68 d9 21 80 00       	push   $0x8021d9
  800411:	e8 a8 03 00 00       	call   8007be <cprintf>
  800416:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800419:	83 ec 0c             	sub    $0xc,%esp
  80041c:	68 f2 21 80 00       	push   $0x8021f2
  800421:	e8 98 03 00 00       	call   8007be <cprintf>
  800426:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800429:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800430:	eb 29                	jmp    80045b <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800432:	a1 20 30 80 00       	mov    0x803020,%eax
  800437:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80043a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800440:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800444:	83 ec 04             	sub    $0x4,%esp
  800447:	50                   	push   %eax
  800448:	ff 75 e4             	pushl  -0x1c(%ebp)
  80044b:	68 0e 22 80 00       	push   $0x80220e
  800450:	e8 69 03 00 00       	call   8007be <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	ff 45 e4             	incl   -0x1c(%ebp)
  80045b:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80045f:	7e d1                	jle    800432 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800461:	83 ec 0c             	sub    $0xc,%esp
  800464:	68 1d 22 80 00       	push   $0x80221d
  800469:	e8 50 03 00 00       	call   8007be <cprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800471:	a1 20 30 80 00       	mov    0x803020,%eax
  800476:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80047c:	83 ec 08             	sub    $0x8,%esp
  80047f:	50                   	push   %eax
  800480:	68 24 22 80 00       	push   $0x802224
  800485:	e8 34 03 00 00       	call   8007be <cprintf>
  80048a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80048d:	a1 20 30 80 00       	mov    0x803020,%eax
  800492:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800498:	83 ec 08             	sub    $0x8,%esp
  80049b:	50                   	push   %eax
  80049c:	68 44 22 80 00       	push   $0x802244
  8004a1:	e8 18 03 00 00       	call   8007be <cprintf>
  8004a6:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004a9:	83 ec 0c             	sub    $0xc,%esp
  8004ac:	68 04 21 80 00       	push   $0x802104
  8004b1:	e8 08 03 00 00       	call   8007be <cprintf>
  8004b6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004b9:	e8 6e 12 00 00       	call   80172c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004be:	e8 1f 00 00 00       	call   8004e2 <exit>
}
  8004c3:	90                   	nop
  8004c4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004c7:	5b                   	pop    %ebx
  8004c8:	5e                   	pop    %esi
  8004c9:	5f                   	pop    %edi
  8004ca:	5d                   	pop    %ebp
  8004cb:	c3                   	ret    

008004cc <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004cc:	55                   	push   %ebp
  8004cd:	89 e5                	mov    %esp,%ebp
  8004cf:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004d2:	83 ec 0c             	sub    $0xc,%esp
  8004d5:	6a 00                	push   $0x0
  8004d7:	e8 7a 14 00 00       	call   801956 <sys_destroy_env>
  8004dc:	83 c4 10             	add    $0x10,%esp
}
  8004df:	90                   	nop
  8004e0:	c9                   	leave  
  8004e1:	c3                   	ret    

008004e2 <exit>:

void
exit(void)
{
  8004e2:	55                   	push   %ebp
  8004e3:	89 e5                	mov    %esp,%ebp
  8004e5:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004e8:	e8 cf 14 00 00       	call   8019bc <sys_exit_env>
}
  8004ed:	90                   	nop
  8004ee:	c9                   	leave  
  8004ef:	c3                   	ret    

008004f0 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004f0:	55                   	push   %ebp
  8004f1:	89 e5                	mov    %esp,%ebp
  8004f3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004f6:	8d 45 10             	lea    0x10(%ebp),%eax
  8004f9:	83 c0 04             	add    $0x4,%eax
  8004fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004ff:	a1 48 f1 80 00       	mov    0x80f148,%eax
  800504:	85 c0                	test   %eax,%eax
  800506:	74 16                	je     80051e <_panic+0x2e>
		cprintf("%s: ", argv0);
  800508:	a1 48 f1 80 00       	mov    0x80f148,%eax
  80050d:	83 ec 08             	sub    $0x8,%esp
  800510:	50                   	push   %eax
  800511:	68 30 23 80 00       	push   $0x802330
  800516:	e8 a3 02 00 00       	call   8007be <cprintf>
  80051b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80051e:	a1 0c 30 80 00       	mov    0x80300c,%eax
  800523:	83 ec 0c             	sub    $0xc,%esp
  800526:	ff 75 0c             	pushl  0xc(%ebp)
  800529:	ff 75 08             	pushl  0x8(%ebp)
  80052c:	50                   	push   %eax
  80052d:	68 38 23 80 00       	push   $0x802338
  800532:	6a 74                	push   $0x74
  800534:	e8 b2 02 00 00       	call   8007eb <cprintf_colored>
  800539:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80053c:	8b 45 10             	mov    0x10(%ebp),%eax
  80053f:	83 ec 08             	sub    $0x8,%esp
  800542:	ff 75 f4             	pushl  -0xc(%ebp)
  800545:	50                   	push   %eax
  800546:	e8 04 02 00 00       	call   80074f <vcprintf>
  80054b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80054e:	83 ec 08             	sub    $0x8,%esp
  800551:	6a 00                	push   $0x0
  800553:	68 60 23 80 00       	push   $0x802360
  800558:	e8 f2 01 00 00       	call   80074f <vcprintf>
  80055d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800560:	e8 7d ff ff ff       	call   8004e2 <exit>

	// should not return here
	while (1) ;
  800565:	eb fe                	jmp    800565 <_panic+0x75>

00800567 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800567:	55                   	push   %ebp
  800568:	89 e5                	mov    %esp,%ebp
  80056a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80056d:	a1 20 30 80 00       	mov    0x803020,%eax
  800572:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800578:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057b:	39 c2                	cmp    %eax,%edx
  80057d:	74 14                	je     800593 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80057f:	83 ec 04             	sub    $0x4,%esp
  800582:	68 64 23 80 00       	push   $0x802364
  800587:	6a 26                	push   $0x26
  800589:	68 b0 23 80 00       	push   $0x8023b0
  80058e:	e8 5d ff ff ff       	call   8004f0 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800593:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80059a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005a1:	e9 c5 00 00 00       	jmp    80066b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b3:	01 d0                	add    %edx,%eax
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	85 c0                	test   %eax,%eax
  8005b9:	75 08                	jne    8005c3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005bb:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005be:	e9 a5 00 00 00       	jmp    800668 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005c3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005ca:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005d1:	eb 69                	jmp    80063c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005d3:	a1 20 30 80 00       	mov    0x803020,%eax
  8005d8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005de:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005e1:	89 d0                	mov    %edx,%eax
  8005e3:	01 c0                	add    %eax,%eax
  8005e5:	01 d0                	add    %edx,%eax
  8005e7:	c1 e0 03             	shl    $0x3,%eax
  8005ea:	01 c8                	add    %ecx,%eax
  8005ec:	8a 40 04             	mov    0x4(%eax),%al
  8005ef:	84 c0                	test   %al,%al
  8005f1:	75 46                	jne    800639 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005f3:	a1 20 30 80 00       	mov    0x803020,%eax
  8005f8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005fe:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800601:	89 d0                	mov    %edx,%eax
  800603:	01 c0                	add    %eax,%eax
  800605:	01 d0                	add    %edx,%eax
  800607:	c1 e0 03             	shl    $0x3,%eax
  80060a:	01 c8                	add    %ecx,%eax
  80060c:	8b 00                	mov    (%eax),%eax
  80060e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800611:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800614:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800619:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80061b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80061e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800625:	8b 45 08             	mov    0x8(%ebp),%eax
  800628:	01 c8                	add    %ecx,%eax
  80062a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80062c:	39 c2                	cmp    %eax,%edx
  80062e:	75 09                	jne    800639 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800630:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800637:	eb 15                	jmp    80064e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800639:	ff 45 e8             	incl   -0x18(%ebp)
  80063c:	a1 20 30 80 00       	mov    0x803020,%eax
  800641:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800647:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80064a:	39 c2                	cmp    %eax,%edx
  80064c:	77 85                	ja     8005d3 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80064e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800652:	75 14                	jne    800668 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800654:	83 ec 04             	sub    $0x4,%esp
  800657:	68 bc 23 80 00       	push   $0x8023bc
  80065c:	6a 3a                	push   $0x3a
  80065e:	68 b0 23 80 00       	push   $0x8023b0
  800663:	e8 88 fe ff ff       	call   8004f0 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800668:	ff 45 f0             	incl   -0x10(%ebp)
  80066b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800671:	0f 8c 2f ff ff ff    	jl     8005a6 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800677:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80067e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800685:	eb 26                	jmp    8006ad <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800687:	a1 20 30 80 00       	mov    0x803020,%eax
  80068c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800692:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800695:	89 d0                	mov    %edx,%eax
  800697:	01 c0                	add    %eax,%eax
  800699:	01 d0                	add    %edx,%eax
  80069b:	c1 e0 03             	shl    $0x3,%eax
  80069e:	01 c8                	add    %ecx,%eax
  8006a0:	8a 40 04             	mov    0x4(%eax),%al
  8006a3:	3c 01                	cmp    $0x1,%al
  8006a5:	75 03                	jne    8006aa <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006a7:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006aa:	ff 45 e0             	incl   -0x20(%ebp)
  8006ad:	a1 20 30 80 00       	mov    0x803020,%eax
  8006b2:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006b8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006bb:	39 c2                	cmp    %eax,%edx
  8006bd:	77 c8                	ja     800687 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006c2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006c5:	74 14                	je     8006db <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006c7:	83 ec 04             	sub    $0x4,%esp
  8006ca:	68 10 24 80 00       	push   $0x802410
  8006cf:	6a 44                	push   $0x44
  8006d1:	68 b0 23 80 00       	push   $0x8023b0
  8006d6:	e8 15 fe ff ff       	call   8004f0 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006db:	90                   	nop
  8006dc:	c9                   	leave  
  8006dd:	c3                   	ret    

008006de <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006de:	55                   	push   %ebp
  8006df:	89 e5                	mov    %esp,%ebp
  8006e1:	53                   	push   %ebx
  8006e2:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006e8:	8b 00                	mov    (%eax),%eax
  8006ea:	8d 48 01             	lea    0x1(%eax),%ecx
  8006ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006f0:	89 0a                	mov    %ecx,(%edx)
  8006f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8006f5:	88 d1                	mov    %dl,%cl
  8006f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006fa:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800701:	8b 00                	mov    (%eax),%eax
  800703:	3d ff 00 00 00       	cmp    $0xff,%eax
  800708:	75 30                	jne    80073a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80070a:	8b 15 4c f1 80 00    	mov    0x80f14c,%edx
  800710:	a0 40 30 80 00       	mov    0x803040,%al
  800715:	0f b6 c0             	movzbl %al,%eax
  800718:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80071b:	8b 09                	mov    (%ecx),%ecx
  80071d:	89 cb                	mov    %ecx,%ebx
  80071f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800722:	83 c1 08             	add    $0x8,%ecx
  800725:	52                   	push   %edx
  800726:	50                   	push   %eax
  800727:	53                   	push   %ebx
  800728:	51                   	push   %ecx
  800729:	e8 a0 0f 00 00       	call   8016ce <sys_cputs>
  80072e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800731:	8b 45 0c             	mov    0xc(%ebp),%eax
  800734:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80073a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80073d:	8b 40 04             	mov    0x4(%eax),%eax
  800740:	8d 50 01             	lea    0x1(%eax),%edx
  800743:	8b 45 0c             	mov    0xc(%ebp),%eax
  800746:	89 50 04             	mov    %edx,0x4(%eax)
}
  800749:	90                   	nop
  80074a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80074d:	c9                   	leave  
  80074e:	c3                   	ret    

0080074f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80074f:	55                   	push   %ebp
  800750:	89 e5                	mov    %esp,%ebp
  800752:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800758:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80075f:	00 00 00 
	b.cnt = 0;
  800762:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800769:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80076c:	ff 75 0c             	pushl  0xc(%ebp)
  80076f:	ff 75 08             	pushl  0x8(%ebp)
  800772:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800778:	50                   	push   %eax
  800779:	68 de 06 80 00       	push   $0x8006de
  80077e:	e8 5a 02 00 00       	call   8009dd <vprintfmt>
  800783:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800786:	8b 15 4c f1 80 00    	mov    0x80f14c,%edx
  80078c:	a0 40 30 80 00       	mov    0x803040,%al
  800791:	0f b6 c0             	movzbl %al,%eax
  800794:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80079a:	52                   	push   %edx
  80079b:	50                   	push   %eax
  80079c:	51                   	push   %ecx
  80079d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007a3:	83 c0 08             	add    $0x8,%eax
  8007a6:	50                   	push   %eax
  8007a7:	e8 22 0f 00 00       	call   8016ce <sys_cputs>
  8007ac:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007af:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007b6:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007bc:	c9                   	leave  
  8007bd:	c3                   	ret    

008007be <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007be:	55                   	push   %ebp
  8007bf:	89 e5                	mov    %esp,%ebp
  8007c1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007c4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007cb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d4:	83 ec 08             	sub    $0x8,%esp
  8007d7:	ff 75 f4             	pushl  -0xc(%ebp)
  8007da:	50                   	push   %eax
  8007db:	e8 6f ff ff ff       	call   80074f <vcprintf>
  8007e0:	83 c4 10             	add    $0x10,%esp
  8007e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007e9:	c9                   	leave  
  8007ea:	c3                   	ret    

008007eb <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007eb:	55                   	push   %ebp
  8007ec:	89 e5                	mov    %esp,%ebp
  8007ee:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007f1:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	c1 e0 08             	shl    $0x8,%eax
  8007fe:	a3 4c f1 80 00       	mov    %eax,0x80f14c
	va_start(ap, fmt);
  800803:	8d 45 0c             	lea    0xc(%ebp),%eax
  800806:	83 c0 04             	add    $0x4,%eax
  800809:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80080c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80080f:	83 ec 08             	sub    $0x8,%esp
  800812:	ff 75 f4             	pushl  -0xc(%ebp)
  800815:	50                   	push   %eax
  800816:	e8 34 ff ff ff       	call   80074f <vcprintf>
  80081b:	83 c4 10             	add    $0x10,%esp
  80081e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800821:	c7 05 4c f1 80 00 00 	movl   $0x700,0x80f14c
  800828:	07 00 00 

	return cnt;
  80082b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80082e:	c9                   	leave  
  80082f:	c3                   	ret    

00800830 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800830:	55                   	push   %ebp
  800831:	89 e5                	mov    %esp,%ebp
  800833:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800836:	e8 d7 0e 00 00       	call   801712 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80083b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80083e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	83 ec 08             	sub    $0x8,%esp
  800847:	ff 75 f4             	pushl  -0xc(%ebp)
  80084a:	50                   	push   %eax
  80084b:	e8 ff fe ff ff       	call   80074f <vcprintf>
  800850:	83 c4 10             	add    $0x10,%esp
  800853:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800856:	e8 d1 0e 00 00       	call   80172c <sys_unlock_cons>
	return cnt;
  80085b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085e:	c9                   	leave  
  80085f:	c3                   	ret    

00800860 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800860:	55                   	push   %ebp
  800861:	89 e5                	mov    %esp,%ebp
  800863:	53                   	push   %ebx
  800864:	83 ec 14             	sub    $0x14,%esp
  800867:	8b 45 10             	mov    0x10(%ebp),%eax
  80086a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80086d:	8b 45 14             	mov    0x14(%ebp),%eax
  800870:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800873:	8b 45 18             	mov    0x18(%ebp),%eax
  800876:	ba 00 00 00 00       	mov    $0x0,%edx
  80087b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80087e:	77 55                	ja     8008d5 <printnum+0x75>
  800880:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800883:	72 05                	jb     80088a <printnum+0x2a>
  800885:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800888:	77 4b                	ja     8008d5 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80088a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80088d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800890:	8b 45 18             	mov    0x18(%ebp),%eax
  800893:	ba 00 00 00 00       	mov    $0x0,%edx
  800898:	52                   	push   %edx
  800899:	50                   	push   %eax
  80089a:	ff 75 f4             	pushl  -0xc(%ebp)
  80089d:	ff 75 f0             	pushl  -0x10(%ebp)
  8008a0:	e8 73 13 00 00       	call   801c18 <__udivdi3>
  8008a5:	83 c4 10             	add    $0x10,%esp
  8008a8:	83 ec 04             	sub    $0x4,%esp
  8008ab:	ff 75 20             	pushl  0x20(%ebp)
  8008ae:	53                   	push   %ebx
  8008af:	ff 75 18             	pushl  0x18(%ebp)
  8008b2:	52                   	push   %edx
  8008b3:	50                   	push   %eax
  8008b4:	ff 75 0c             	pushl  0xc(%ebp)
  8008b7:	ff 75 08             	pushl  0x8(%ebp)
  8008ba:	e8 a1 ff ff ff       	call   800860 <printnum>
  8008bf:	83 c4 20             	add    $0x20,%esp
  8008c2:	eb 1a                	jmp    8008de <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008c4:	83 ec 08             	sub    $0x8,%esp
  8008c7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ca:	ff 75 20             	pushl  0x20(%ebp)
  8008cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d0:	ff d0                	call   *%eax
  8008d2:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008d5:	ff 4d 1c             	decl   0x1c(%ebp)
  8008d8:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008dc:	7f e6                	jg     8008c4 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008de:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008e1:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008ec:	53                   	push   %ebx
  8008ed:	51                   	push   %ecx
  8008ee:	52                   	push   %edx
  8008ef:	50                   	push   %eax
  8008f0:	e8 33 14 00 00       	call   801d28 <__umoddi3>
  8008f5:	83 c4 10             	add    $0x10,%esp
  8008f8:	05 74 26 80 00       	add    $0x802674,%eax
  8008fd:	8a 00                	mov    (%eax),%al
  8008ff:	0f be c0             	movsbl %al,%eax
  800902:	83 ec 08             	sub    $0x8,%esp
  800905:	ff 75 0c             	pushl  0xc(%ebp)
  800908:	50                   	push   %eax
  800909:	8b 45 08             	mov    0x8(%ebp),%eax
  80090c:	ff d0                	call   *%eax
  80090e:	83 c4 10             	add    $0x10,%esp
}
  800911:	90                   	nop
  800912:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800915:	c9                   	leave  
  800916:	c3                   	ret    

00800917 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800917:	55                   	push   %ebp
  800918:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80091a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80091e:	7e 1c                	jle    80093c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800920:	8b 45 08             	mov    0x8(%ebp),%eax
  800923:	8b 00                	mov    (%eax),%eax
  800925:	8d 50 08             	lea    0x8(%eax),%edx
  800928:	8b 45 08             	mov    0x8(%ebp),%eax
  80092b:	89 10                	mov    %edx,(%eax)
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	8b 00                	mov    (%eax),%eax
  800932:	83 e8 08             	sub    $0x8,%eax
  800935:	8b 50 04             	mov    0x4(%eax),%edx
  800938:	8b 00                	mov    (%eax),%eax
  80093a:	eb 40                	jmp    80097c <getuint+0x65>
	else if (lflag)
  80093c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800940:	74 1e                	je     800960 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800942:	8b 45 08             	mov    0x8(%ebp),%eax
  800945:	8b 00                	mov    (%eax),%eax
  800947:	8d 50 04             	lea    0x4(%eax),%edx
  80094a:	8b 45 08             	mov    0x8(%ebp),%eax
  80094d:	89 10                	mov    %edx,(%eax)
  80094f:	8b 45 08             	mov    0x8(%ebp),%eax
  800952:	8b 00                	mov    (%eax),%eax
  800954:	83 e8 04             	sub    $0x4,%eax
  800957:	8b 00                	mov    (%eax),%eax
  800959:	ba 00 00 00 00       	mov    $0x0,%edx
  80095e:	eb 1c                	jmp    80097c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800960:	8b 45 08             	mov    0x8(%ebp),%eax
  800963:	8b 00                	mov    (%eax),%eax
  800965:	8d 50 04             	lea    0x4(%eax),%edx
  800968:	8b 45 08             	mov    0x8(%ebp),%eax
  80096b:	89 10                	mov    %edx,(%eax)
  80096d:	8b 45 08             	mov    0x8(%ebp),%eax
  800970:	8b 00                	mov    (%eax),%eax
  800972:	83 e8 04             	sub    $0x4,%eax
  800975:	8b 00                	mov    (%eax),%eax
  800977:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80097c:	5d                   	pop    %ebp
  80097d:	c3                   	ret    

0080097e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80097e:	55                   	push   %ebp
  80097f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800981:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800985:	7e 1c                	jle    8009a3 <getint+0x25>
		return va_arg(*ap, long long);
  800987:	8b 45 08             	mov    0x8(%ebp),%eax
  80098a:	8b 00                	mov    (%eax),%eax
  80098c:	8d 50 08             	lea    0x8(%eax),%edx
  80098f:	8b 45 08             	mov    0x8(%ebp),%eax
  800992:	89 10                	mov    %edx,(%eax)
  800994:	8b 45 08             	mov    0x8(%ebp),%eax
  800997:	8b 00                	mov    (%eax),%eax
  800999:	83 e8 08             	sub    $0x8,%eax
  80099c:	8b 50 04             	mov    0x4(%eax),%edx
  80099f:	8b 00                	mov    (%eax),%eax
  8009a1:	eb 38                	jmp    8009db <getint+0x5d>
	else if (lflag)
  8009a3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a7:	74 1a                	je     8009c3 <getint+0x45>
		return va_arg(*ap, long);
  8009a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	8d 50 04             	lea    0x4(%eax),%edx
  8009b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b4:	89 10                	mov    %edx,(%eax)
  8009b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b9:	8b 00                	mov    (%eax),%eax
  8009bb:	83 e8 04             	sub    $0x4,%eax
  8009be:	8b 00                	mov    (%eax),%eax
  8009c0:	99                   	cltd   
  8009c1:	eb 18                	jmp    8009db <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	8b 00                	mov    (%eax),%eax
  8009c8:	8d 50 04             	lea    0x4(%eax),%edx
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	89 10                	mov    %edx,(%eax)
  8009d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d3:	8b 00                	mov    (%eax),%eax
  8009d5:	83 e8 04             	sub    $0x4,%eax
  8009d8:	8b 00                	mov    (%eax),%eax
  8009da:	99                   	cltd   
}
  8009db:	5d                   	pop    %ebp
  8009dc:	c3                   	ret    

008009dd <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009dd:	55                   	push   %ebp
  8009de:	89 e5                	mov    %esp,%ebp
  8009e0:	56                   	push   %esi
  8009e1:	53                   	push   %ebx
  8009e2:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009e5:	eb 17                	jmp    8009fe <vprintfmt+0x21>
			if (ch == '\0')
  8009e7:	85 db                	test   %ebx,%ebx
  8009e9:	0f 84 c1 03 00 00    	je     800db0 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009ef:	83 ec 08             	sub    $0x8,%esp
  8009f2:	ff 75 0c             	pushl  0xc(%ebp)
  8009f5:	53                   	push   %ebx
  8009f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f9:	ff d0                	call   *%eax
  8009fb:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009fe:	8b 45 10             	mov    0x10(%ebp),%eax
  800a01:	8d 50 01             	lea    0x1(%eax),%edx
  800a04:	89 55 10             	mov    %edx,0x10(%ebp)
  800a07:	8a 00                	mov    (%eax),%al
  800a09:	0f b6 d8             	movzbl %al,%ebx
  800a0c:	83 fb 25             	cmp    $0x25,%ebx
  800a0f:	75 d6                	jne    8009e7 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a11:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a15:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a1c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a23:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a2a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a31:	8b 45 10             	mov    0x10(%ebp),%eax
  800a34:	8d 50 01             	lea    0x1(%eax),%edx
  800a37:	89 55 10             	mov    %edx,0x10(%ebp)
  800a3a:	8a 00                	mov    (%eax),%al
  800a3c:	0f b6 d8             	movzbl %al,%ebx
  800a3f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a42:	83 f8 5b             	cmp    $0x5b,%eax
  800a45:	0f 87 3d 03 00 00    	ja     800d88 <vprintfmt+0x3ab>
  800a4b:	8b 04 85 98 26 80 00 	mov    0x802698(,%eax,4),%eax
  800a52:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a54:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a58:	eb d7                	jmp    800a31 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a5a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a5e:	eb d1                	jmp    800a31 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a60:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a67:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a6a:	89 d0                	mov    %edx,%eax
  800a6c:	c1 e0 02             	shl    $0x2,%eax
  800a6f:	01 d0                	add    %edx,%eax
  800a71:	01 c0                	add    %eax,%eax
  800a73:	01 d8                	add    %ebx,%eax
  800a75:	83 e8 30             	sub    $0x30,%eax
  800a78:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a7b:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7e:	8a 00                	mov    (%eax),%al
  800a80:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a83:	83 fb 2f             	cmp    $0x2f,%ebx
  800a86:	7e 3e                	jle    800ac6 <vprintfmt+0xe9>
  800a88:	83 fb 39             	cmp    $0x39,%ebx
  800a8b:	7f 39                	jg     800ac6 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a8d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a90:	eb d5                	jmp    800a67 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a92:	8b 45 14             	mov    0x14(%ebp),%eax
  800a95:	83 c0 04             	add    $0x4,%eax
  800a98:	89 45 14             	mov    %eax,0x14(%ebp)
  800a9b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a9e:	83 e8 04             	sub    $0x4,%eax
  800aa1:	8b 00                	mov    (%eax),%eax
  800aa3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800aa6:	eb 1f                	jmp    800ac7 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800aa8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aac:	79 83                	jns    800a31 <vprintfmt+0x54>
				width = 0;
  800aae:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ab5:	e9 77 ff ff ff       	jmp    800a31 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800aba:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ac1:	e9 6b ff ff ff       	jmp    800a31 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800ac6:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ac7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800acb:	0f 89 60 ff ff ff    	jns    800a31 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ad1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ad4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800ad7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ade:	e9 4e ff ff ff       	jmp    800a31 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ae3:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ae6:	e9 46 ff ff ff       	jmp    800a31 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800aeb:	8b 45 14             	mov    0x14(%ebp),%eax
  800aee:	83 c0 04             	add    $0x4,%eax
  800af1:	89 45 14             	mov    %eax,0x14(%ebp)
  800af4:	8b 45 14             	mov    0x14(%ebp),%eax
  800af7:	83 e8 04             	sub    $0x4,%eax
  800afa:	8b 00                	mov    (%eax),%eax
  800afc:	83 ec 08             	sub    $0x8,%esp
  800aff:	ff 75 0c             	pushl  0xc(%ebp)
  800b02:	50                   	push   %eax
  800b03:	8b 45 08             	mov    0x8(%ebp),%eax
  800b06:	ff d0                	call   *%eax
  800b08:	83 c4 10             	add    $0x10,%esp
			break;
  800b0b:	e9 9b 02 00 00       	jmp    800dab <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b10:	8b 45 14             	mov    0x14(%ebp),%eax
  800b13:	83 c0 04             	add    $0x4,%eax
  800b16:	89 45 14             	mov    %eax,0x14(%ebp)
  800b19:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1c:	83 e8 04             	sub    $0x4,%eax
  800b1f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b21:	85 db                	test   %ebx,%ebx
  800b23:	79 02                	jns    800b27 <vprintfmt+0x14a>
				err = -err;
  800b25:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b27:	83 fb 64             	cmp    $0x64,%ebx
  800b2a:	7f 0b                	jg     800b37 <vprintfmt+0x15a>
  800b2c:	8b 34 9d e0 24 80 00 	mov    0x8024e0(,%ebx,4),%esi
  800b33:	85 f6                	test   %esi,%esi
  800b35:	75 19                	jne    800b50 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b37:	53                   	push   %ebx
  800b38:	68 85 26 80 00       	push   $0x802685
  800b3d:	ff 75 0c             	pushl  0xc(%ebp)
  800b40:	ff 75 08             	pushl  0x8(%ebp)
  800b43:	e8 70 02 00 00       	call   800db8 <printfmt>
  800b48:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b4b:	e9 5b 02 00 00       	jmp    800dab <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b50:	56                   	push   %esi
  800b51:	68 8e 26 80 00       	push   $0x80268e
  800b56:	ff 75 0c             	pushl  0xc(%ebp)
  800b59:	ff 75 08             	pushl  0x8(%ebp)
  800b5c:	e8 57 02 00 00       	call   800db8 <printfmt>
  800b61:	83 c4 10             	add    $0x10,%esp
			break;
  800b64:	e9 42 02 00 00       	jmp    800dab <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b69:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6c:	83 c0 04             	add    $0x4,%eax
  800b6f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b72:	8b 45 14             	mov    0x14(%ebp),%eax
  800b75:	83 e8 04             	sub    $0x4,%eax
  800b78:	8b 30                	mov    (%eax),%esi
  800b7a:	85 f6                	test   %esi,%esi
  800b7c:	75 05                	jne    800b83 <vprintfmt+0x1a6>
				p = "(null)";
  800b7e:	be 91 26 80 00       	mov    $0x802691,%esi
			if (width > 0 && padc != '-')
  800b83:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b87:	7e 6d                	jle    800bf6 <vprintfmt+0x219>
  800b89:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b8d:	74 67                	je     800bf6 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b8f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b92:	83 ec 08             	sub    $0x8,%esp
  800b95:	50                   	push   %eax
  800b96:	56                   	push   %esi
  800b97:	e8 1e 03 00 00       	call   800eba <strnlen>
  800b9c:	83 c4 10             	add    $0x10,%esp
  800b9f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800ba2:	eb 16                	jmp    800bba <vprintfmt+0x1dd>
					putch(padc, putdat);
  800ba4:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ba8:	83 ec 08             	sub    $0x8,%esp
  800bab:	ff 75 0c             	pushl  0xc(%ebp)
  800bae:	50                   	push   %eax
  800baf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb2:	ff d0                	call   *%eax
  800bb4:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bb7:	ff 4d e4             	decl   -0x1c(%ebp)
  800bba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bbe:	7f e4                	jg     800ba4 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bc0:	eb 34                	jmp    800bf6 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bc2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bc6:	74 1c                	je     800be4 <vprintfmt+0x207>
  800bc8:	83 fb 1f             	cmp    $0x1f,%ebx
  800bcb:	7e 05                	jle    800bd2 <vprintfmt+0x1f5>
  800bcd:	83 fb 7e             	cmp    $0x7e,%ebx
  800bd0:	7e 12                	jle    800be4 <vprintfmt+0x207>
					putch('?', putdat);
  800bd2:	83 ec 08             	sub    $0x8,%esp
  800bd5:	ff 75 0c             	pushl  0xc(%ebp)
  800bd8:	6a 3f                	push   $0x3f
  800bda:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdd:	ff d0                	call   *%eax
  800bdf:	83 c4 10             	add    $0x10,%esp
  800be2:	eb 0f                	jmp    800bf3 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800be4:	83 ec 08             	sub    $0x8,%esp
  800be7:	ff 75 0c             	pushl  0xc(%ebp)
  800bea:	53                   	push   %ebx
  800beb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bee:	ff d0                	call   *%eax
  800bf0:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bf3:	ff 4d e4             	decl   -0x1c(%ebp)
  800bf6:	89 f0                	mov    %esi,%eax
  800bf8:	8d 70 01             	lea    0x1(%eax),%esi
  800bfb:	8a 00                	mov    (%eax),%al
  800bfd:	0f be d8             	movsbl %al,%ebx
  800c00:	85 db                	test   %ebx,%ebx
  800c02:	74 24                	je     800c28 <vprintfmt+0x24b>
  800c04:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c08:	78 b8                	js     800bc2 <vprintfmt+0x1e5>
  800c0a:	ff 4d e0             	decl   -0x20(%ebp)
  800c0d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c11:	79 af                	jns    800bc2 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c13:	eb 13                	jmp    800c28 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c15:	83 ec 08             	sub    $0x8,%esp
  800c18:	ff 75 0c             	pushl  0xc(%ebp)
  800c1b:	6a 20                	push   $0x20
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	ff d0                	call   *%eax
  800c22:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c25:	ff 4d e4             	decl   -0x1c(%ebp)
  800c28:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c2c:	7f e7                	jg     800c15 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c2e:	e9 78 01 00 00       	jmp    800dab <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c33:	83 ec 08             	sub    $0x8,%esp
  800c36:	ff 75 e8             	pushl  -0x18(%ebp)
  800c39:	8d 45 14             	lea    0x14(%ebp),%eax
  800c3c:	50                   	push   %eax
  800c3d:	e8 3c fd ff ff       	call   80097e <getint>
  800c42:	83 c4 10             	add    $0x10,%esp
  800c45:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c48:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c51:	85 d2                	test   %edx,%edx
  800c53:	79 23                	jns    800c78 <vprintfmt+0x29b>
				putch('-', putdat);
  800c55:	83 ec 08             	sub    $0x8,%esp
  800c58:	ff 75 0c             	pushl  0xc(%ebp)
  800c5b:	6a 2d                	push   $0x2d
  800c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c60:	ff d0                	call   *%eax
  800c62:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c68:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c6b:	f7 d8                	neg    %eax
  800c6d:	83 d2 00             	adc    $0x0,%edx
  800c70:	f7 da                	neg    %edx
  800c72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c75:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c78:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c7f:	e9 bc 00 00 00       	jmp    800d40 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c84:	83 ec 08             	sub    $0x8,%esp
  800c87:	ff 75 e8             	pushl  -0x18(%ebp)
  800c8a:	8d 45 14             	lea    0x14(%ebp),%eax
  800c8d:	50                   	push   %eax
  800c8e:	e8 84 fc ff ff       	call   800917 <getuint>
  800c93:	83 c4 10             	add    $0x10,%esp
  800c96:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c99:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c9c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ca3:	e9 98 00 00 00       	jmp    800d40 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ca8:	83 ec 08             	sub    $0x8,%esp
  800cab:	ff 75 0c             	pushl  0xc(%ebp)
  800cae:	6a 58                	push   $0x58
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	ff d0                	call   *%eax
  800cb5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cb8:	83 ec 08             	sub    $0x8,%esp
  800cbb:	ff 75 0c             	pushl  0xc(%ebp)
  800cbe:	6a 58                	push   $0x58
  800cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc3:	ff d0                	call   *%eax
  800cc5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cc8:	83 ec 08             	sub    $0x8,%esp
  800ccb:	ff 75 0c             	pushl  0xc(%ebp)
  800cce:	6a 58                	push   $0x58
  800cd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd3:	ff d0                	call   *%eax
  800cd5:	83 c4 10             	add    $0x10,%esp
			break;
  800cd8:	e9 ce 00 00 00       	jmp    800dab <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cdd:	83 ec 08             	sub    $0x8,%esp
  800ce0:	ff 75 0c             	pushl  0xc(%ebp)
  800ce3:	6a 30                	push   $0x30
  800ce5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce8:	ff d0                	call   *%eax
  800cea:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ced:	83 ec 08             	sub    $0x8,%esp
  800cf0:	ff 75 0c             	pushl  0xc(%ebp)
  800cf3:	6a 78                	push   $0x78
  800cf5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf8:	ff d0                	call   *%eax
  800cfa:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cfd:	8b 45 14             	mov    0x14(%ebp),%eax
  800d00:	83 c0 04             	add    $0x4,%eax
  800d03:	89 45 14             	mov    %eax,0x14(%ebp)
  800d06:	8b 45 14             	mov    0x14(%ebp),%eax
  800d09:	83 e8 04             	sub    $0x4,%eax
  800d0c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d11:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d18:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d1f:	eb 1f                	jmp    800d40 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d21:	83 ec 08             	sub    $0x8,%esp
  800d24:	ff 75 e8             	pushl  -0x18(%ebp)
  800d27:	8d 45 14             	lea    0x14(%ebp),%eax
  800d2a:	50                   	push   %eax
  800d2b:	e8 e7 fb ff ff       	call   800917 <getuint>
  800d30:	83 c4 10             	add    $0x10,%esp
  800d33:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d36:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d39:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d40:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d44:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d47:	83 ec 04             	sub    $0x4,%esp
  800d4a:	52                   	push   %edx
  800d4b:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d4e:	50                   	push   %eax
  800d4f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d52:	ff 75 f0             	pushl  -0x10(%ebp)
  800d55:	ff 75 0c             	pushl  0xc(%ebp)
  800d58:	ff 75 08             	pushl  0x8(%ebp)
  800d5b:	e8 00 fb ff ff       	call   800860 <printnum>
  800d60:	83 c4 20             	add    $0x20,%esp
			break;
  800d63:	eb 46                	jmp    800dab <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d65:	83 ec 08             	sub    $0x8,%esp
  800d68:	ff 75 0c             	pushl  0xc(%ebp)
  800d6b:	53                   	push   %ebx
  800d6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6f:	ff d0                	call   *%eax
  800d71:	83 c4 10             	add    $0x10,%esp
			break;
  800d74:	eb 35                	jmp    800dab <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d76:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d7d:	eb 2c                	jmp    800dab <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d7f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d86:	eb 23                	jmp    800dab <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d88:	83 ec 08             	sub    $0x8,%esp
  800d8b:	ff 75 0c             	pushl  0xc(%ebp)
  800d8e:	6a 25                	push   $0x25
  800d90:	8b 45 08             	mov    0x8(%ebp),%eax
  800d93:	ff d0                	call   *%eax
  800d95:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d98:	ff 4d 10             	decl   0x10(%ebp)
  800d9b:	eb 03                	jmp    800da0 <vprintfmt+0x3c3>
  800d9d:	ff 4d 10             	decl   0x10(%ebp)
  800da0:	8b 45 10             	mov    0x10(%ebp),%eax
  800da3:	48                   	dec    %eax
  800da4:	8a 00                	mov    (%eax),%al
  800da6:	3c 25                	cmp    $0x25,%al
  800da8:	75 f3                	jne    800d9d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800daa:	90                   	nop
		}
	}
  800dab:	e9 35 fc ff ff       	jmp    8009e5 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800db0:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800db1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800db4:	5b                   	pop    %ebx
  800db5:	5e                   	pop    %esi
  800db6:	5d                   	pop    %ebp
  800db7:	c3                   	ret    

00800db8 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800db8:	55                   	push   %ebp
  800db9:	89 e5                	mov    %esp,%ebp
  800dbb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dbe:	8d 45 10             	lea    0x10(%ebp),%eax
  800dc1:	83 c0 04             	add    $0x4,%eax
  800dc4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dc7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dca:	ff 75 f4             	pushl  -0xc(%ebp)
  800dcd:	50                   	push   %eax
  800dce:	ff 75 0c             	pushl  0xc(%ebp)
  800dd1:	ff 75 08             	pushl  0x8(%ebp)
  800dd4:	e8 04 fc ff ff       	call   8009dd <vprintfmt>
  800dd9:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ddc:	90                   	nop
  800ddd:	c9                   	leave  
  800dde:	c3                   	ret    

00800ddf <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ddf:	55                   	push   %ebp
  800de0:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800de2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de5:	8b 40 08             	mov    0x8(%eax),%eax
  800de8:	8d 50 01             	lea    0x1(%eax),%edx
  800deb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dee:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df4:	8b 10                	mov    (%eax),%edx
  800df6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df9:	8b 40 04             	mov    0x4(%eax),%eax
  800dfc:	39 c2                	cmp    %eax,%edx
  800dfe:	73 12                	jae    800e12 <sprintputch+0x33>
		*b->buf++ = ch;
  800e00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e03:	8b 00                	mov    (%eax),%eax
  800e05:	8d 48 01             	lea    0x1(%eax),%ecx
  800e08:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e0b:	89 0a                	mov    %ecx,(%edx)
  800e0d:	8b 55 08             	mov    0x8(%ebp),%edx
  800e10:	88 10                	mov    %dl,(%eax)
}
  800e12:	90                   	nop
  800e13:	5d                   	pop    %ebp
  800e14:	c3                   	ret    

00800e15 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e15:	55                   	push   %ebp
  800e16:	89 e5                	mov    %esp,%ebp
  800e18:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e24:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	01 d0                	add    %edx,%eax
  800e2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e2f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e36:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e3a:	74 06                	je     800e42 <vsnprintf+0x2d>
  800e3c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e40:	7f 07                	jg     800e49 <vsnprintf+0x34>
		return -E_INVAL;
  800e42:	b8 03 00 00 00       	mov    $0x3,%eax
  800e47:	eb 20                	jmp    800e69 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e49:	ff 75 14             	pushl  0x14(%ebp)
  800e4c:	ff 75 10             	pushl  0x10(%ebp)
  800e4f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e52:	50                   	push   %eax
  800e53:	68 df 0d 80 00       	push   $0x800ddf
  800e58:	e8 80 fb ff ff       	call   8009dd <vprintfmt>
  800e5d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e63:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e66:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e69:	c9                   	leave  
  800e6a:	c3                   	ret    

00800e6b <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e6b:	55                   	push   %ebp
  800e6c:	89 e5                	mov    %esp,%ebp
  800e6e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e71:	8d 45 10             	lea    0x10(%ebp),%eax
  800e74:	83 c0 04             	add    $0x4,%eax
  800e77:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e7a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e7d:	ff 75 f4             	pushl  -0xc(%ebp)
  800e80:	50                   	push   %eax
  800e81:	ff 75 0c             	pushl  0xc(%ebp)
  800e84:	ff 75 08             	pushl  0x8(%ebp)
  800e87:	e8 89 ff ff ff       	call   800e15 <vsnprintf>
  800e8c:	83 c4 10             	add    $0x10,%esp
  800e8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e92:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e95:	c9                   	leave  
  800e96:	c3                   	ret    

00800e97 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e97:	55                   	push   %ebp
  800e98:	89 e5                	mov    %esp,%ebp
  800e9a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e9d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ea4:	eb 06                	jmp    800eac <strlen+0x15>
		n++;
  800ea6:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ea9:	ff 45 08             	incl   0x8(%ebp)
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	84 c0                	test   %al,%al
  800eb3:	75 f1                	jne    800ea6 <strlen+0xf>
		n++;
	return n;
  800eb5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eb8:	c9                   	leave  
  800eb9:	c3                   	ret    

00800eba <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800eba:	55                   	push   %ebp
  800ebb:	89 e5                	mov    %esp,%ebp
  800ebd:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ec0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ec7:	eb 09                	jmp    800ed2 <strnlen+0x18>
		n++;
  800ec9:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ecc:	ff 45 08             	incl   0x8(%ebp)
  800ecf:	ff 4d 0c             	decl   0xc(%ebp)
  800ed2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ed6:	74 09                	je     800ee1 <strnlen+0x27>
  800ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  800edb:	8a 00                	mov    (%eax),%al
  800edd:	84 c0                	test   %al,%al
  800edf:	75 e8                	jne    800ec9 <strnlen+0xf>
		n++;
	return n;
  800ee1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee4:	c9                   	leave  
  800ee5:	c3                   	ret    

00800ee6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ee6:	55                   	push   %ebp
  800ee7:	89 e5                	mov    %esp,%ebp
  800ee9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ef2:	90                   	nop
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	8d 50 01             	lea    0x1(%eax),%edx
  800ef9:	89 55 08             	mov    %edx,0x8(%ebp)
  800efc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eff:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f02:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f05:	8a 12                	mov    (%edx),%dl
  800f07:	88 10                	mov    %dl,(%eax)
  800f09:	8a 00                	mov    (%eax),%al
  800f0b:	84 c0                	test   %al,%al
  800f0d:	75 e4                	jne    800ef3 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f0f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f12:	c9                   	leave  
  800f13:	c3                   	ret    

00800f14 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f14:	55                   	push   %ebp
  800f15:	89 e5                	mov    %esp,%ebp
  800f17:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f20:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f27:	eb 1f                	jmp    800f48 <strncpy+0x34>
		*dst++ = *src;
  800f29:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2c:	8d 50 01             	lea    0x1(%eax),%edx
  800f2f:	89 55 08             	mov    %edx,0x8(%ebp)
  800f32:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f35:	8a 12                	mov    (%edx),%dl
  800f37:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3c:	8a 00                	mov    (%eax),%al
  800f3e:	84 c0                	test   %al,%al
  800f40:	74 03                	je     800f45 <strncpy+0x31>
			src++;
  800f42:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f45:	ff 45 fc             	incl   -0x4(%ebp)
  800f48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f4b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f4e:	72 d9                	jb     800f29 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f50:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f53:	c9                   	leave  
  800f54:	c3                   	ret    

00800f55 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f55:	55                   	push   %ebp
  800f56:	89 e5                	mov    %esp,%ebp
  800f58:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f65:	74 30                	je     800f97 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f67:	eb 16                	jmp    800f7f <strlcpy+0x2a>
			*dst++ = *src++;
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	8d 50 01             	lea    0x1(%eax),%edx
  800f6f:	89 55 08             	mov    %edx,0x8(%ebp)
  800f72:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f75:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f78:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f7b:	8a 12                	mov    (%edx),%dl
  800f7d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f7f:	ff 4d 10             	decl   0x10(%ebp)
  800f82:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f86:	74 09                	je     800f91 <strlcpy+0x3c>
  800f88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f8b:	8a 00                	mov    (%eax),%al
  800f8d:	84 c0                	test   %al,%al
  800f8f:	75 d8                	jne    800f69 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f97:	8b 55 08             	mov    0x8(%ebp),%edx
  800f9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9d:	29 c2                	sub    %eax,%edx
  800f9f:	89 d0                	mov    %edx,%eax
}
  800fa1:	c9                   	leave  
  800fa2:	c3                   	ret    

00800fa3 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fa3:	55                   	push   %ebp
  800fa4:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fa6:	eb 06                	jmp    800fae <strcmp+0xb>
		p++, q++;
  800fa8:	ff 45 08             	incl   0x8(%ebp)
  800fab:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	8a 00                	mov    (%eax),%al
  800fb3:	84 c0                	test   %al,%al
  800fb5:	74 0e                	je     800fc5 <strcmp+0x22>
  800fb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fba:	8a 10                	mov    (%eax),%dl
  800fbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbf:	8a 00                	mov    (%eax),%al
  800fc1:	38 c2                	cmp    %al,%dl
  800fc3:	74 e3                	je     800fa8 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc8:	8a 00                	mov    (%eax),%al
  800fca:	0f b6 d0             	movzbl %al,%edx
  800fcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd0:	8a 00                	mov    (%eax),%al
  800fd2:	0f b6 c0             	movzbl %al,%eax
  800fd5:	29 c2                	sub    %eax,%edx
  800fd7:	89 d0                	mov    %edx,%eax
}
  800fd9:	5d                   	pop    %ebp
  800fda:	c3                   	ret    

00800fdb <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fdb:	55                   	push   %ebp
  800fdc:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fde:	eb 09                	jmp    800fe9 <strncmp+0xe>
		n--, p++, q++;
  800fe0:	ff 4d 10             	decl   0x10(%ebp)
  800fe3:	ff 45 08             	incl   0x8(%ebp)
  800fe6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fe9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fed:	74 17                	je     801006 <strncmp+0x2b>
  800fef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff2:	8a 00                	mov    (%eax),%al
  800ff4:	84 c0                	test   %al,%al
  800ff6:	74 0e                	je     801006 <strncmp+0x2b>
  800ff8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffb:	8a 10                	mov    (%eax),%dl
  800ffd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801000:	8a 00                	mov    (%eax),%al
  801002:	38 c2                	cmp    %al,%dl
  801004:	74 da                	je     800fe0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801006:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80100a:	75 07                	jne    801013 <strncmp+0x38>
		return 0;
  80100c:	b8 00 00 00 00       	mov    $0x0,%eax
  801011:	eb 14                	jmp    801027 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	8a 00                	mov    (%eax),%al
  801018:	0f b6 d0             	movzbl %al,%edx
  80101b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101e:	8a 00                	mov    (%eax),%al
  801020:	0f b6 c0             	movzbl %al,%eax
  801023:	29 c2                	sub    %eax,%edx
  801025:	89 d0                	mov    %edx,%eax
}
  801027:	5d                   	pop    %ebp
  801028:	c3                   	ret    

00801029 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801029:	55                   	push   %ebp
  80102a:	89 e5                	mov    %esp,%ebp
  80102c:	83 ec 04             	sub    $0x4,%esp
  80102f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801032:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801035:	eb 12                	jmp    801049 <strchr+0x20>
		if (*s == c)
  801037:	8b 45 08             	mov    0x8(%ebp),%eax
  80103a:	8a 00                	mov    (%eax),%al
  80103c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80103f:	75 05                	jne    801046 <strchr+0x1d>
			return (char *) s;
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
  801044:	eb 11                	jmp    801057 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801046:	ff 45 08             	incl   0x8(%ebp)
  801049:	8b 45 08             	mov    0x8(%ebp),%eax
  80104c:	8a 00                	mov    (%eax),%al
  80104e:	84 c0                	test   %al,%al
  801050:	75 e5                	jne    801037 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801052:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801057:	c9                   	leave  
  801058:	c3                   	ret    

00801059 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801059:	55                   	push   %ebp
  80105a:	89 e5                	mov    %esp,%ebp
  80105c:	83 ec 04             	sub    $0x4,%esp
  80105f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801062:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801065:	eb 0d                	jmp    801074 <strfind+0x1b>
		if (*s == c)
  801067:	8b 45 08             	mov    0x8(%ebp),%eax
  80106a:	8a 00                	mov    (%eax),%al
  80106c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80106f:	74 0e                	je     80107f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801071:	ff 45 08             	incl   0x8(%ebp)
  801074:	8b 45 08             	mov    0x8(%ebp),%eax
  801077:	8a 00                	mov    (%eax),%al
  801079:	84 c0                	test   %al,%al
  80107b:	75 ea                	jne    801067 <strfind+0xe>
  80107d:	eb 01                	jmp    801080 <strfind+0x27>
		if (*s == c)
			break;
  80107f:	90                   	nop
	return (char *) s;
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801083:	c9                   	leave  
  801084:	c3                   	ret    

00801085 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801085:	55                   	push   %ebp
  801086:	89 e5                	mov    %esp,%ebp
  801088:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80108b:	8b 45 08             	mov    0x8(%ebp),%eax
  80108e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801091:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801095:	76 63                	jbe    8010fa <memset+0x75>
		uint64 data_block = c;
  801097:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109a:	99                   	cltd   
  80109b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80109e:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010a4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a7:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010ab:	c1 e0 08             	shl    $0x8,%eax
  8010ae:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010b1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ba:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010be:	c1 e0 10             	shl    $0x10,%eax
  8010c1:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010c4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010cd:	89 c2                	mov    %eax,%edx
  8010cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8010d4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010d7:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010da:	eb 18                	jmp    8010f4 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010dc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010df:	8d 41 08             	lea    0x8(%ecx),%eax
  8010e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010eb:	89 01                	mov    %eax,(%ecx)
  8010ed:	89 51 04             	mov    %edx,0x4(%ecx)
  8010f0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010f4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010f8:	77 e2                	ja     8010dc <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010fe:	74 23                	je     801123 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801100:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801103:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801106:	eb 0e                	jmp    801116 <memset+0x91>
			*p8++ = (uint8)c;
  801108:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80110b:	8d 50 01             	lea    0x1(%eax),%edx
  80110e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801111:	8b 55 0c             	mov    0xc(%ebp),%edx
  801114:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801116:	8b 45 10             	mov    0x10(%ebp),%eax
  801119:	8d 50 ff             	lea    -0x1(%eax),%edx
  80111c:	89 55 10             	mov    %edx,0x10(%ebp)
  80111f:	85 c0                	test   %eax,%eax
  801121:	75 e5                	jne    801108 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801123:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801126:	c9                   	leave  
  801127:	c3                   	ret    

00801128 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801128:	55                   	push   %ebp
  801129:	89 e5                	mov    %esp,%ebp
  80112b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80112e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801131:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
  801137:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80113a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80113e:	76 24                	jbe    801164 <memcpy+0x3c>
		while(n >= 8){
  801140:	eb 1c                	jmp    80115e <memcpy+0x36>
			*d64 = *s64;
  801142:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801145:	8b 50 04             	mov    0x4(%eax),%edx
  801148:	8b 00                	mov    (%eax),%eax
  80114a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80114d:	89 01                	mov    %eax,(%ecx)
  80114f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801152:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801156:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80115a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80115e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801162:	77 de                	ja     801142 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801164:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801168:	74 31                	je     80119b <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80116a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801170:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801173:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801176:	eb 16                	jmp    80118e <memcpy+0x66>
			*d8++ = *s8++;
  801178:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80117b:	8d 50 01             	lea    0x1(%eax),%edx
  80117e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801181:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801184:	8d 4a 01             	lea    0x1(%edx),%ecx
  801187:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80118a:	8a 12                	mov    (%edx),%dl
  80118c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80118e:	8b 45 10             	mov    0x10(%ebp),%eax
  801191:	8d 50 ff             	lea    -0x1(%eax),%edx
  801194:	89 55 10             	mov    %edx,0x10(%ebp)
  801197:	85 c0                	test   %eax,%eax
  801199:	75 dd                	jne    801178 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119e:	c9                   	leave  
  80119f:	c3                   	ret    

008011a0 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011a0:	55                   	push   %ebp
  8011a1:	89 e5                	mov    %esp,%ebp
  8011a3:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011b8:	73 50                	jae    80120a <memmove+0x6a>
  8011ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c0:	01 d0                	add    %edx,%eax
  8011c2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011c5:	76 43                	jbe    80120a <memmove+0x6a>
		s += n;
  8011c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ca:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d0:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011d3:	eb 10                	jmp    8011e5 <memmove+0x45>
			*--d = *--s;
  8011d5:	ff 4d f8             	decl   -0x8(%ebp)
  8011d8:	ff 4d fc             	decl   -0x4(%ebp)
  8011db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011de:	8a 10                	mov    (%eax),%dl
  8011e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011e3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011eb:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ee:	85 c0                	test   %eax,%eax
  8011f0:	75 e3                	jne    8011d5 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011f2:	eb 23                	jmp    801217 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f7:	8d 50 01             	lea    0x1(%eax),%edx
  8011fa:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011fd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801200:	8d 4a 01             	lea    0x1(%edx),%ecx
  801203:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801206:	8a 12                	mov    (%edx),%dl
  801208:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80120a:	8b 45 10             	mov    0x10(%ebp),%eax
  80120d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801210:	89 55 10             	mov    %edx,0x10(%ebp)
  801213:	85 c0                	test   %eax,%eax
  801215:	75 dd                	jne    8011f4 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801217:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80121a:	c9                   	leave  
  80121b:	c3                   	ret    

0080121c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80121c:	55                   	push   %ebp
  80121d:	89 e5                	mov    %esp,%ebp
  80121f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801222:	8b 45 08             	mov    0x8(%ebp),%eax
  801225:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801228:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80122e:	eb 2a                	jmp    80125a <memcmp+0x3e>
		if (*s1 != *s2)
  801230:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801233:	8a 10                	mov    (%eax),%dl
  801235:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801238:	8a 00                	mov    (%eax),%al
  80123a:	38 c2                	cmp    %al,%dl
  80123c:	74 16                	je     801254 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80123e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801241:	8a 00                	mov    (%eax),%al
  801243:	0f b6 d0             	movzbl %al,%edx
  801246:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801249:	8a 00                	mov    (%eax),%al
  80124b:	0f b6 c0             	movzbl %al,%eax
  80124e:	29 c2                	sub    %eax,%edx
  801250:	89 d0                	mov    %edx,%eax
  801252:	eb 18                	jmp    80126c <memcmp+0x50>
		s1++, s2++;
  801254:	ff 45 fc             	incl   -0x4(%ebp)
  801257:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80125a:	8b 45 10             	mov    0x10(%ebp),%eax
  80125d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801260:	89 55 10             	mov    %edx,0x10(%ebp)
  801263:	85 c0                	test   %eax,%eax
  801265:	75 c9                	jne    801230 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801267:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80126c:	c9                   	leave  
  80126d:	c3                   	ret    

0080126e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80126e:	55                   	push   %ebp
  80126f:	89 e5                	mov    %esp,%ebp
  801271:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801274:	8b 55 08             	mov    0x8(%ebp),%edx
  801277:	8b 45 10             	mov    0x10(%ebp),%eax
  80127a:	01 d0                	add    %edx,%eax
  80127c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80127f:	eb 15                	jmp    801296 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	8a 00                	mov    (%eax),%al
  801286:	0f b6 d0             	movzbl %al,%edx
  801289:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128c:	0f b6 c0             	movzbl %al,%eax
  80128f:	39 c2                	cmp    %eax,%edx
  801291:	74 0d                	je     8012a0 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801293:	ff 45 08             	incl   0x8(%ebp)
  801296:	8b 45 08             	mov    0x8(%ebp),%eax
  801299:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80129c:	72 e3                	jb     801281 <memfind+0x13>
  80129e:	eb 01                	jmp    8012a1 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012a0:	90                   	nop
	return (void *) s;
  8012a1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012a4:	c9                   	leave  
  8012a5:	c3                   	ret    

008012a6 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012a6:	55                   	push   %ebp
  8012a7:	89 e5                	mov    %esp,%ebp
  8012a9:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012ac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012b3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012ba:	eb 03                	jmp    8012bf <strtol+0x19>
		s++;
  8012bc:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c2:	8a 00                	mov    (%eax),%al
  8012c4:	3c 20                	cmp    $0x20,%al
  8012c6:	74 f4                	je     8012bc <strtol+0x16>
  8012c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cb:	8a 00                	mov    (%eax),%al
  8012cd:	3c 09                	cmp    $0x9,%al
  8012cf:	74 eb                	je     8012bc <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d4:	8a 00                	mov    (%eax),%al
  8012d6:	3c 2b                	cmp    $0x2b,%al
  8012d8:	75 05                	jne    8012df <strtol+0x39>
		s++;
  8012da:	ff 45 08             	incl   0x8(%ebp)
  8012dd:	eb 13                	jmp    8012f2 <strtol+0x4c>
	else if (*s == '-')
  8012df:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e2:	8a 00                	mov    (%eax),%al
  8012e4:	3c 2d                	cmp    $0x2d,%al
  8012e6:	75 0a                	jne    8012f2 <strtol+0x4c>
		s++, neg = 1;
  8012e8:	ff 45 08             	incl   0x8(%ebp)
  8012eb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012f2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f6:	74 06                	je     8012fe <strtol+0x58>
  8012f8:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012fc:	75 20                	jne    80131e <strtol+0x78>
  8012fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801301:	8a 00                	mov    (%eax),%al
  801303:	3c 30                	cmp    $0x30,%al
  801305:	75 17                	jne    80131e <strtol+0x78>
  801307:	8b 45 08             	mov    0x8(%ebp),%eax
  80130a:	40                   	inc    %eax
  80130b:	8a 00                	mov    (%eax),%al
  80130d:	3c 78                	cmp    $0x78,%al
  80130f:	75 0d                	jne    80131e <strtol+0x78>
		s += 2, base = 16;
  801311:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801315:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80131c:	eb 28                	jmp    801346 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80131e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801322:	75 15                	jne    801339 <strtol+0x93>
  801324:	8b 45 08             	mov    0x8(%ebp),%eax
  801327:	8a 00                	mov    (%eax),%al
  801329:	3c 30                	cmp    $0x30,%al
  80132b:	75 0c                	jne    801339 <strtol+0x93>
		s++, base = 8;
  80132d:	ff 45 08             	incl   0x8(%ebp)
  801330:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801337:	eb 0d                	jmp    801346 <strtol+0xa0>
	else if (base == 0)
  801339:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80133d:	75 07                	jne    801346 <strtol+0xa0>
		base = 10;
  80133f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801346:	8b 45 08             	mov    0x8(%ebp),%eax
  801349:	8a 00                	mov    (%eax),%al
  80134b:	3c 2f                	cmp    $0x2f,%al
  80134d:	7e 19                	jle    801368 <strtol+0xc2>
  80134f:	8b 45 08             	mov    0x8(%ebp),%eax
  801352:	8a 00                	mov    (%eax),%al
  801354:	3c 39                	cmp    $0x39,%al
  801356:	7f 10                	jg     801368 <strtol+0xc2>
			dig = *s - '0';
  801358:	8b 45 08             	mov    0x8(%ebp),%eax
  80135b:	8a 00                	mov    (%eax),%al
  80135d:	0f be c0             	movsbl %al,%eax
  801360:	83 e8 30             	sub    $0x30,%eax
  801363:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801366:	eb 42                	jmp    8013aa <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801368:	8b 45 08             	mov    0x8(%ebp),%eax
  80136b:	8a 00                	mov    (%eax),%al
  80136d:	3c 60                	cmp    $0x60,%al
  80136f:	7e 19                	jle    80138a <strtol+0xe4>
  801371:	8b 45 08             	mov    0x8(%ebp),%eax
  801374:	8a 00                	mov    (%eax),%al
  801376:	3c 7a                	cmp    $0x7a,%al
  801378:	7f 10                	jg     80138a <strtol+0xe4>
			dig = *s - 'a' + 10;
  80137a:	8b 45 08             	mov    0x8(%ebp),%eax
  80137d:	8a 00                	mov    (%eax),%al
  80137f:	0f be c0             	movsbl %al,%eax
  801382:	83 e8 57             	sub    $0x57,%eax
  801385:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801388:	eb 20                	jmp    8013aa <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80138a:	8b 45 08             	mov    0x8(%ebp),%eax
  80138d:	8a 00                	mov    (%eax),%al
  80138f:	3c 40                	cmp    $0x40,%al
  801391:	7e 39                	jle    8013cc <strtol+0x126>
  801393:	8b 45 08             	mov    0x8(%ebp),%eax
  801396:	8a 00                	mov    (%eax),%al
  801398:	3c 5a                	cmp    $0x5a,%al
  80139a:	7f 30                	jg     8013cc <strtol+0x126>
			dig = *s - 'A' + 10;
  80139c:	8b 45 08             	mov    0x8(%ebp),%eax
  80139f:	8a 00                	mov    (%eax),%al
  8013a1:	0f be c0             	movsbl %al,%eax
  8013a4:	83 e8 37             	sub    $0x37,%eax
  8013a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ad:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013b0:	7d 19                	jge    8013cb <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013b2:	ff 45 08             	incl   0x8(%ebp)
  8013b5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013b8:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013bc:	89 c2                	mov    %eax,%edx
  8013be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c1:	01 d0                	add    %edx,%eax
  8013c3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013c6:	e9 7b ff ff ff       	jmp    801346 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013cb:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013d0:	74 08                	je     8013da <strtol+0x134>
		*endptr = (char *) s;
  8013d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d5:	8b 55 08             	mov    0x8(%ebp),%edx
  8013d8:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013da:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013de:	74 07                	je     8013e7 <strtol+0x141>
  8013e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e3:	f7 d8                	neg    %eax
  8013e5:	eb 03                	jmp    8013ea <strtol+0x144>
  8013e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013ea:	c9                   	leave  
  8013eb:	c3                   	ret    

008013ec <ltostr>:

void
ltostr(long value, char *str)
{
  8013ec:	55                   	push   %ebp
  8013ed:	89 e5                	mov    %esp,%ebp
  8013ef:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013f9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801400:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801404:	79 13                	jns    801419 <ltostr+0x2d>
	{
		neg = 1;
  801406:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80140d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801410:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801413:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801416:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801419:	8b 45 08             	mov    0x8(%ebp),%eax
  80141c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801421:	99                   	cltd   
  801422:	f7 f9                	idiv   %ecx
  801424:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801427:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80142a:	8d 50 01             	lea    0x1(%eax),%edx
  80142d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801430:	89 c2                	mov    %eax,%edx
  801432:	8b 45 0c             	mov    0xc(%ebp),%eax
  801435:	01 d0                	add    %edx,%eax
  801437:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80143a:	83 c2 30             	add    $0x30,%edx
  80143d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80143f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801442:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801447:	f7 e9                	imul   %ecx
  801449:	c1 fa 02             	sar    $0x2,%edx
  80144c:	89 c8                	mov    %ecx,%eax
  80144e:	c1 f8 1f             	sar    $0x1f,%eax
  801451:	29 c2                	sub    %eax,%edx
  801453:	89 d0                	mov    %edx,%eax
  801455:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801458:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80145c:	75 bb                	jne    801419 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80145e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801465:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801468:	48                   	dec    %eax
  801469:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80146c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801470:	74 3d                	je     8014af <ltostr+0xc3>
		start = 1 ;
  801472:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801479:	eb 34                	jmp    8014af <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80147b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80147e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801481:	01 d0                	add    %edx,%eax
  801483:	8a 00                	mov    (%eax),%al
  801485:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801488:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80148b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148e:	01 c2                	add    %eax,%edx
  801490:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801493:	8b 45 0c             	mov    0xc(%ebp),%eax
  801496:	01 c8                	add    %ecx,%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80149c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80149f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a2:	01 c2                	add    %eax,%edx
  8014a4:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014a7:	88 02                	mov    %al,(%edx)
		start++ ;
  8014a9:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014ac:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014b2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014b5:	7c c4                	jl     80147b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014b7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bd:	01 d0                	add    %edx,%eax
  8014bf:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014c2:	90                   	nop
  8014c3:	c9                   	leave  
  8014c4:	c3                   	ret    

008014c5 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014c5:	55                   	push   %ebp
  8014c6:	89 e5                	mov    %esp,%ebp
  8014c8:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014cb:	ff 75 08             	pushl  0x8(%ebp)
  8014ce:	e8 c4 f9 ff ff       	call   800e97 <strlen>
  8014d3:	83 c4 04             	add    $0x4,%esp
  8014d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014d9:	ff 75 0c             	pushl  0xc(%ebp)
  8014dc:	e8 b6 f9 ff ff       	call   800e97 <strlen>
  8014e1:	83 c4 04             	add    $0x4,%esp
  8014e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f5:	eb 17                	jmp    80150e <strcconcat+0x49>
		final[s] = str1[s] ;
  8014f7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014fa:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fd:	01 c2                	add    %eax,%edx
  8014ff:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801502:	8b 45 08             	mov    0x8(%ebp),%eax
  801505:	01 c8                	add    %ecx,%eax
  801507:	8a 00                	mov    (%eax),%al
  801509:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80150b:	ff 45 fc             	incl   -0x4(%ebp)
  80150e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801511:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801514:	7c e1                	jl     8014f7 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801516:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80151d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801524:	eb 1f                	jmp    801545 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801526:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801529:	8d 50 01             	lea    0x1(%eax),%edx
  80152c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80152f:	89 c2                	mov    %eax,%edx
  801531:	8b 45 10             	mov    0x10(%ebp),%eax
  801534:	01 c2                	add    %eax,%edx
  801536:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801539:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153c:	01 c8                	add    %ecx,%eax
  80153e:	8a 00                	mov    (%eax),%al
  801540:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801542:	ff 45 f8             	incl   -0x8(%ebp)
  801545:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801548:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80154b:	7c d9                	jl     801526 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80154d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801550:	8b 45 10             	mov    0x10(%ebp),%eax
  801553:	01 d0                	add    %edx,%eax
  801555:	c6 00 00             	movb   $0x0,(%eax)
}
  801558:	90                   	nop
  801559:	c9                   	leave  
  80155a:	c3                   	ret    

0080155b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80155b:	55                   	push   %ebp
  80155c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80155e:	8b 45 14             	mov    0x14(%ebp),%eax
  801561:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801567:	8b 45 14             	mov    0x14(%ebp),%eax
  80156a:	8b 00                	mov    (%eax),%eax
  80156c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801573:	8b 45 10             	mov    0x10(%ebp),%eax
  801576:	01 d0                	add    %edx,%eax
  801578:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80157e:	eb 0c                	jmp    80158c <strsplit+0x31>
			*string++ = 0;
  801580:	8b 45 08             	mov    0x8(%ebp),%eax
  801583:	8d 50 01             	lea    0x1(%eax),%edx
  801586:	89 55 08             	mov    %edx,0x8(%ebp)
  801589:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80158c:	8b 45 08             	mov    0x8(%ebp),%eax
  80158f:	8a 00                	mov    (%eax),%al
  801591:	84 c0                	test   %al,%al
  801593:	74 18                	je     8015ad <strsplit+0x52>
  801595:	8b 45 08             	mov    0x8(%ebp),%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	0f be c0             	movsbl %al,%eax
  80159d:	50                   	push   %eax
  80159e:	ff 75 0c             	pushl  0xc(%ebp)
  8015a1:	e8 83 fa ff ff       	call   801029 <strchr>
  8015a6:	83 c4 08             	add    $0x8,%esp
  8015a9:	85 c0                	test   %eax,%eax
  8015ab:	75 d3                	jne    801580 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b0:	8a 00                	mov    (%eax),%al
  8015b2:	84 c0                	test   %al,%al
  8015b4:	74 5a                	je     801610 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b9:	8b 00                	mov    (%eax),%eax
  8015bb:	83 f8 0f             	cmp    $0xf,%eax
  8015be:	75 07                	jne    8015c7 <strsplit+0x6c>
		{
			return 0;
  8015c0:	b8 00 00 00 00       	mov    $0x0,%eax
  8015c5:	eb 66                	jmp    80162d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8015ca:	8b 00                	mov    (%eax),%eax
  8015cc:	8d 48 01             	lea    0x1(%eax),%ecx
  8015cf:	8b 55 14             	mov    0x14(%ebp),%edx
  8015d2:	89 0a                	mov    %ecx,(%edx)
  8015d4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015db:	8b 45 10             	mov    0x10(%ebp),%eax
  8015de:	01 c2                	add    %eax,%edx
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015e5:	eb 03                	jmp    8015ea <strsplit+0x8f>
			string++;
  8015e7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ed:	8a 00                	mov    (%eax),%al
  8015ef:	84 c0                	test   %al,%al
  8015f1:	74 8b                	je     80157e <strsplit+0x23>
  8015f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f6:	8a 00                	mov    (%eax),%al
  8015f8:	0f be c0             	movsbl %al,%eax
  8015fb:	50                   	push   %eax
  8015fc:	ff 75 0c             	pushl  0xc(%ebp)
  8015ff:	e8 25 fa ff ff       	call   801029 <strchr>
  801604:	83 c4 08             	add    $0x8,%esp
  801607:	85 c0                	test   %eax,%eax
  801609:	74 dc                	je     8015e7 <strsplit+0x8c>
			string++;
	}
  80160b:	e9 6e ff ff ff       	jmp    80157e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801610:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801611:	8b 45 14             	mov    0x14(%ebp),%eax
  801614:	8b 00                	mov    (%eax),%eax
  801616:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80161d:	8b 45 10             	mov    0x10(%ebp),%eax
  801620:	01 d0                	add    %edx,%eax
  801622:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801628:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80162d:	c9                   	leave  
  80162e:	c3                   	ret    

0080162f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80162f:	55                   	push   %ebp
  801630:	89 e5                	mov    %esp,%ebp
  801632:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801635:	8b 45 08             	mov    0x8(%ebp),%eax
  801638:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80163b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801642:	eb 4a                	jmp    80168e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801644:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801647:	8b 45 08             	mov    0x8(%ebp),%eax
  80164a:	01 c2                	add    %eax,%edx
  80164c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80164f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801652:	01 c8                	add    %ecx,%eax
  801654:	8a 00                	mov    (%eax),%al
  801656:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801658:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80165e:	01 d0                	add    %edx,%eax
  801660:	8a 00                	mov    (%eax),%al
  801662:	3c 40                	cmp    $0x40,%al
  801664:	7e 25                	jle    80168b <str2lower+0x5c>
  801666:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801669:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166c:	01 d0                	add    %edx,%eax
  80166e:	8a 00                	mov    (%eax),%al
  801670:	3c 5a                	cmp    $0x5a,%al
  801672:	7f 17                	jg     80168b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801674:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801677:	8b 45 08             	mov    0x8(%ebp),%eax
  80167a:	01 d0                	add    %edx,%eax
  80167c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80167f:	8b 55 08             	mov    0x8(%ebp),%edx
  801682:	01 ca                	add    %ecx,%edx
  801684:	8a 12                	mov    (%edx),%dl
  801686:	83 c2 20             	add    $0x20,%edx
  801689:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80168b:	ff 45 fc             	incl   -0x4(%ebp)
  80168e:	ff 75 0c             	pushl  0xc(%ebp)
  801691:	e8 01 f8 ff ff       	call   800e97 <strlen>
  801696:	83 c4 04             	add    $0x4,%esp
  801699:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80169c:	7f a6                	jg     801644 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80169e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016a1:	c9                   	leave  
  8016a2:	c3                   	ret    

008016a3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016a3:	55                   	push   %ebp
  8016a4:	89 e5                	mov    %esp,%ebp
  8016a6:	57                   	push   %edi
  8016a7:	56                   	push   %esi
  8016a8:	53                   	push   %ebx
  8016a9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016b5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016b8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016bb:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016be:	cd 30                	int    $0x30
  8016c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016c6:	83 c4 10             	add    $0x10,%esp
  8016c9:	5b                   	pop    %ebx
  8016ca:	5e                   	pop    %esi
  8016cb:	5f                   	pop    %edi
  8016cc:	5d                   	pop    %ebp
  8016cd:	c3                   	ret    

008016ce <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016ce:	55                   	push   %ebp
  8016cf:	89 e5                	mov    %esp,%ebp
  8016d1:	83 ec 04             	sub    $0x4,%esp
  8016d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016da:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016dd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e4:	6a 00                	push   $0x0
  8016e6:	51                   	push   %ecx
  8016e7:	52                   	push   %edx
  8016e8:	ff 75 0c             	pushl  0xc(%ebp)
  8016eb:	50                   	push   %eax
  8016ec:	6a 00                	push   $0x0
  8016ee:	e8 b0 ff ff ff       	call   8016a3 <syscall>
  8016f3:	83 c4 18             	add    $0x18,%esp
}
  8016f6:	90                   	nop
  8016f7:	c9                   	leave  
  8016f8:	c3                   	ret    

008016f9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8016f9:	55                   	push   %ebp
  8016fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 02                	push   $0x2
  801708:	e8 96 ff ff ff       	call   8016a3 <syscall>
  80170d:	83 c4 18             	add    $0x18,%esp
}
  801710:	c9                   	leave  
  801711:	c3                   	ret    

00801712 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 03                	push   $0x3
  801721:	e8 7d ff ff ff       	call   8016a3 <syscall>
  801726:	83 c4 18             	add    $0x18,%esp
}
  801729:	90                   	nop
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 04                	push   $0x4
  80173b:	e8 63 ff ff ff       	call   8016a3 <syscall>
  801740:	83 c4 18             	add    $0x18,%esp
}
  801743:	90                   	nop
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801749:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174c:	8b 45 08             	mov    0x8(%ebp),%eax
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	6a 00                	push   $0x0
  801755:	52                   	push   %edx
  801756:	50                   	push   %eax
  801757:	6a 08                	push   $0x8
  801759:	e8 45 ff ff ff       	call   8016a3 <syscall>
  80175e:	83 c4 18             	add    $0x18,%esp
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
  801766:	56                   	push   %esi
  801767:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801768:	8b 75 18             	mov    0x18(%ebp),%esi
  80176b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80176e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801771:	8b 55 0c             	mov    0xc(%ebp),%edx
  801774:	8b 45 08             	mov    0x8(%ebp),%eax
  801777:	56                   	push   %esi
  801778:	53                   	push   %ebx
  801779:	51                   	push   %ecx
  80177a:	52                   	push   %edx
  80177b:	50                   	push   %eax
  80177c:	6a 09                	push   $0x9
  80177e:	e8 20 ff ff ff       	call   8016a3 <syscall>
  801783:	83 c4 18             	add    $0x18,%esp
}
  801786:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801789:	5b                   	pop    %ebx
  80178a:	5e                   	pop    %esi
  80178b:	5d                   	pop    %ebp
  80178c:	c3                   	ret    

0080178d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	6a 00                	push   $0x0
  801796:	6a 00                	push   $0x0
  801798:	ff 75 08             	pushl  0x8(%ebp)
  80179b:	6a 0a                	push   $0xa
  80179d:	e8 01 ff ff ff       	call   8016a3 <syscall>
  8017a2:	83 c4 18             	add    $0x18,%esp
}
  8017a5:	c9                   	leave  
  8017a6:	c3                   	ret    

008017a7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017a7:	55                   	push   %ebp
  8017a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 00                	push   $0x0
  8017b0:	ff 75 0c             	pushl  0xc(%ebp)
  8017b3:	ff 75 08             	pushl  0x8(%ebp)
  8017b6:	6a 0b                	push   $0xb
  8017b8:	e8 e6 fe ff ff       	call   8016a3 <syscall>
  8017bd:	83 c4 18             	add    $0x18,%esp
}
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 0c                	push   $0xc
  8017d1:	e8 cd fe ff ff       	call   8016a3 <syscall>
  8017d6:	83 c4 18             	add    $0x18,%esp
}
  8017d9:	c9                   	leave  
  8017da:	c3                   	ret    

008017db <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017db:	55                   	push   %ebp
  8017dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 0d                	push   $0xd
  8017ea:	e8 b4 fe ff ff       	call   8016a3 <syscall>
  8017ef:	83 c4 18             	add    $0x18,%esp
}
  8017f2:	c9                   	leave  
  8017f3:	c3                   	ret    

008017f4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017f4:	55                   	push   %ebp
  8017f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	6a 0e                	push   $0xe
  801803:	e8 9b fe ff ff       	call   8016a3 <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
}
  80180b:	c9                   	leave  
  80180c:	c3                   	ret    

0080180d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80180d:	55                   	push   %ebp
  80180e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	6a 0f                	push   $0xf
  80181c:	e8 82 fe ff ff       	call   8016a3 <syscall>
  801821:	83 c4 18             	add    $0x18,%esp
}
  801824:	c9                   	leave  
  801825:	c3                   	ret    

00801826 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801826:	55                   	push   %ebp
  801827:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	ff 75 08             	pushl  0x8(%ebp)
  801834:	6a 10                	push   $0x10
  801836:	e8 68 fe ff ff       	call   8016a3 <syscall>
  80183b:	83 c4 18             	add    $0x18,%esp
}
  80183e:	c9                   	leave  
  80183f:	c3                   	ret    

00801840 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801840:	55                   	push   %ebp
  801841:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 11                	push   $0x11
  80184f:	e8 4f fe ff ff       	call   8016a3 <syscall>
  801854:	83 c4 18             	add    $0x18,%esp
}
  801857:	90                   	nop
  801858:	c9                   	leave  
  801859:	c3                   	ret    

0080185a <sys_cputc>:

void
sys_cputc(const char c)
{
  80185a:	55                   	push   %ebp
  80185b:	89 e5                	mov    %esp,%ebp
  80185d:	83 ec 04             	sub    $0x4,%esp
  801860:	8b 45 08             	mov    0x8(%ebp),%eax
  801863:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801866:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	50                   	push   %eax
  801873:	6a 01                	push   $0x1
  801875:	e8 29 fe ff ff       	call   8016a3 <syscall>
  80187a:	83 c4 18             	add    $0x18,%esp
}
  80187d:	90                   	nop
  80187e:	c9                   	leave  
  80187f:	c3                   	ret    

00801880 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801880:	55                   	push   %ebp
  801881:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	6a 00                	push   $0x0
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 14                	push   $0x14
  80188f:	e8 0f fe ff ff       	call   8016a3 <syscall>
  801894:	83 c4 18             	add    $0x18,%esp
}
  801897:	90                   	nop
  801898:	c9                   	leave  
  801899:	c3                   	ret    

0080189a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80189a:	55                   	push   %ebp
  80189b:	89 e5                	mov    %esp,%ebp
  80189d:	83 ec 04             	sub    $0x4,%esp
  8018a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018a6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018a9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b0:	6a 00                	push   $0x0
  8018b2:	51                   	push   %ecx
  8018b3:	52                   	push   %edx
  8018b4:	ff 75 0c             	pushl  0xc(%ebp)
  8018b7:	50                   	push   %eax
  8018b8:	6a 15                	push   $0x15
  8018ba:	e8 e4 fd ff ff       	call   8016a3 <syscall>
  8018bf:	83 c4 18             	add    $0x18,%esp
}
  8018c2:	c9                   	leave  
  8018c3:	c3                   	ret    

008018c4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018c4:	55                   	push   %ebp
  8018c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018c7:	8b 55 10             	mov    0x10(%ebp),%edx
  8018ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 00                	push   $0x0
  8018d1:	52                   	push   %edx
  8018d2:	50                   	push   %eax
  8018d3:	ff 75 08             	pushl  0x8(%ebp)
  8018d6:	6a 16                	push   $0x16
  8018d8:	e8 c6 fd ff ff       	call   8016a3 <syscall>
  8018dd:	83 c4 18             	add    $0x18,%esp
}
  8018e0:	c9                   	leave  
  8018e1:	c3                   	ret    

008018e2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018e2:	55                   	push   %ebp
  8018e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	52                   	push   %edx
  8018f2:	50                   	push   %eax
  8018f3:	6a 17                	push   $0x17
  8018f5:	e8 a9 fd ff ff       	call   8016a3 <syscall>
  8018fa:	83 c4 18             	add    $0x18,%esp
}
  8018fd:	c9                   	leave  
  8018fe:	c3                   	ret    

008018ff <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018ff:	55                   	push   %ebp
  801900:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801902:	8b 55 0c             	mov    0xc(%ebp),%edx
  801905:	8b 45 08             	mov    0x8(%ebp),%eax
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	52                   	push   %edx
  80190f:	50                   	push   %eax
  801910:	6a 18                	push   $0x18
  801912:	e8 8c fd ff ff       	call   8016a3 <syscall>
  801917:	83 c4 18             	add    $0x18,%esp
}
  80191a:	c9                   	leave  
  80191b:	c3                   	ret    

0080191c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80191c:	55                   	push   %ebp
  80191d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80191f:	8b 45 08             	mov    0x8(%ebp),%eax
  801922:	6a 00                	push   $0x0
  801924:	ff 75 14             	pushl  0x14(%ebp)
  801927:	ff 75 10             	pushl  0x10(%ebp)
  80192a:	ff 75 0c             	pushl  0xc(%ebp)
  80192d:	50                   	push   %eax
  80192e:	6a 19                	push   $0x19
  801930:	e8 6e fd ff ff       	call   8016a3 <syscall>
  801935:	83 c4 18             	add    $0x18,%esp
}
  801938:	c9                   	leave  
  801939:	c3                   	ret    

0080193a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80193a:	55                   	push   %ebp
  80193b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	6a 00                	push   $0x0
  801948:	50                   	push   %eax
  801949:	6a 1a                	push   $0x1a
  80194b:	e8 53 fd ff ff       	call   8016a3 <syscall>
  801950:	83 c4 18             	add    $0x18,%esp
}
  801953:	90                   	nop
  801954:	c9                   	leave  
  801955:	c3                   	ret    

00801956 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801956:	55                   	push   %ebp
  801957:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801959:	8b 45 08             	mov    0x8(%ebp),%eax
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	6a 00                	push   $0x0
  801964:	50                   	push   %eax
  801965:	6a 1b                	push   $0x1b
  801967:	e8 37 fd ff ff       	call   8016a3 <syscall>
  80196c:	83 c4 18             	add    $0x18,%esp
}
  80196f:	c9                   	leave  
  801970:	c3                   	ret    

00801971 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801971:	55                   	push   %ebp
  801972:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 00                	push   $0x0
  80197c:	6a 00                	push   $0x0
  80197e:	6a 05                	push   $0x5
  801980:	e8 1e fd ff ff       	call   8016a3 <syscall>
  801985:	83 c4 18             	add    $0x18,%esp
}
  801988:	c9                   	leave  
  801989:	c3                   	ret    

0080198a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80198a:	55                   	push   %ebp
  80198b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	6a 06                	push   $0x6
  801999:	e8 05 fd ff ff       	call   8016a3 <syscall>
  80199e:	83 c4 18             	add    $0x18,%esp
}
  8019a1:	c9                   	leave  
  8019a2:	c3                   	ret    

008019a3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019a3:	55                   	push   %ebp
  8019a4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 00                	push   $0x0
  8019ae:	6a 00                	push   $0x0
  8019b0:	6a 07                	push   $0x7
  8019b2:	e8 ec fc ff ff       	call   8016a3 <syscall>
  8019b7:	83 c4 18             	add    $0x18,%esp
}
  8019ba:	c9                   	leave  
  8019bb:	c3                   	ret    

008019bc <sys_exit_env>:


void sys_exit_env(void)
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	6a 1c                	push   $0x1c
  8019cb:	e8 d3 fc ff ff       	call   8016a3 <syscall>
  8019d0:	83 c4 18             	add    $0x18,%esp
}
  8019d3:	90                   	nop
  8019d4:	c9                   	leave  
  8019d5:	c3                   	ret    

008019d6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019d9:	6a 00                	push   $0x0
  8019db:	6a 00                	push   $0x0
  8019dd:	ff 75 10             	pushl  0x10(%ebp)
  8019e0:	ff 75 0c             	pushl  0xc(%ebp)
  8019e3:	ff 75 08             	pushl  0x8(%ebp)
  8019e6:	6a 13                	push   $0x13
  8019e8:	e8 b6 fc ff ff       	call   8016a3 <syscall>
  8019ed:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f0:	90                   	nop
}
  8019f1:	c9                   	leave  
  8019f2:	c3                   	ret    

008019f3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8019f3:	55                   	push   %ebp
  8019f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 1e                	push   $0x1e
  801a02:	e8 9c fc ff ff       	call   8016a3 <syscall>
  801a07:	83 c4 18             	add    $0x18,%esp
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
  801a0f:	83 ec 04             	sub    $0x4,%esp
  801a12:	8b 45 08             	mov    0x8(%ebp),%eax
  801a15:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a18:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	6a 00                	push   $0x0
  801a24:	50                   	push   %eax
  801a25:	6a 1f                	push   $0x1f
  801a27:	e8 77 fc ff ff       	call   8016a3 <syscall>
  801a2c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a2f:	90                   	nop
}
  801a30:	c9                   	leave  
  801a31:	c3                   	ret    

00801a32 <rsttst>:
void rsttst()
{
  801a32:	55                   	push   %ebp
  801a33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a35:	6a 00                	push   $0x0
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 00                	push   $0x0
  801a3d:	6a 00                	push   $0x0
  801a3f:	6a 21                	push   $0x21
  801a41:	e8 5d fc ff ff       	call   8016a3 <syscall>
  801a46:	83 c4 18             	add    $0x18,%esp
	return ;
  801a49:	90                   	nop
}
  801a4a:	c9                   	leave  
  801a4b:	c3                   	ret    

00801a4c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a4c:	55                   	push   %ebp
  801a4d:	89 e5                	mov    %esp,%ebp
  801a4f:	83 ec 04             	sub    $0x4,%esp
  801a52:	8b 45 14             	mov    0x14(%ebp),%eax
  801a55:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a58:	8b 55 18             	mov    0x18(%ebp),%edx
  801a5b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a5f:	52                   	push   %edx
  801a60:	50                   	push   %eax
  801a61:	ff 75 10             	pushl  0x10(%ebp)
  801a64:	ff 75 0c             	pushl  0xc(%ebp)
  801a67:	ff 75 08             	pushl  0x8(%ebp)
  801a6a:	6a 20                	push   $0x20
  801a6c:	e8 32 fc ff ff       	call   8016a3 <syscall>
  801a71:	83 c4 18             	add    $0x18,%esp
	return ;
  801a74:	90                   	nop
}
  801a75:	c9                   	leave  
  801a76:	c3                   	ret    

00801a77 <chktst>:
void chktst(uint32 n)
{
  801a77:	55                   	push   %ebp
  801a78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	ff 75 08             	pushl  0x8(%ebp)
  801a85:	6a 22                	push   $0x22
  801a87:	e8 17 fc ff ff       	call   8016a3 <syscall>
  801a8c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8f:	90                   	nop
}
  801a90:	c9                   	leave  
  801a91:	c3                   	ret    

00801a92 <inctst>:

void inctst()
{
  801a92:	55                   	push   %ebp
  801a93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a95:	6a 00                	push   $0x0
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 23                	push   $0x23
  801aa1:	e8 fd fb ff ff       	call   8016a3 <syscall>
  801aa6:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa9:	90                   	nop
}
  801aaa:	c9                   	leave  
  801aab:	c3                   	ret    

00801aac <gettst>:
uint32 gettst()
{
  801aac:	55                   	push   %ebp
  801aad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801aaf:	6a 00                	push   $0x0
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 24                	push   $0x24
  801abb:	e8 e3 fb ff ff       	call   8016a3 <syscall>
  801ac0:	83 c4 18             	add    $0x18,%esp
}
  801ac3:	c9                   	leave  
  801ac4:	c3                   	ret    

00801ac5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ac5:	55                   	push   %ebp
  801ac6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 25                	push   $0x25
  801ad4:	e8 ca fb ff ff       	call   8016a3 <syscall>
  801ad9:	83 c4 18             	add    $0x18,%esp
  801adc:	a3 64 f0 80 00       	mov    %eax,0x80f064
	return uheapPlaceStrategy ;
  801ae1:	a1 64 f0 80 00       	mov    0x80f064,%eax
}
  801ae6:	c9                   	leave  
  801ae7:	c3                   	ret    

00801ae8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801ae8:	55                   	push   %ebp
  801ae9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  801aee:	a3 64 f0 80 00       	mov    %eax,0x80f064
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801af3:	6a 00                	push   $0x0
  801af5:	6a 00                	push   $0x0
  801af7:	6a 00                	push   $0x0
  801af9:	6a 00                	push   $0x0
  801afb:	ff 75 08             	pushl  0x8(%ebp)
  801afe:	6a 26                	push   $0x26
  801b00:	e8 9e fb ff ff       	call   8016a3 <syscall>
  801b05:	83 c4 18             	add    $0x18,%esp
	return ;
  801b08:	90                   	nop
}
  801b09:	c9                   	leave  
  801b0a:	c3                   	ret    

00801b0b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b0b:	55                   	push   %ebp
  801b0c:	89 e5                	mov    %esp,%ebp
  801b0e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b0f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b12:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b15:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b18:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1b:	6a 00                	push   $0x0
  801b1d:	53                   	push   %ebx
  801b1e:	51                   	push   %ecx
  801b1f:	52                   	push   %edx
  801b20:	50                   	push   %eax
  801b21:	6a 27                	push   $0x27
  801b23:	e8 7b fb ff ff       	call   8016a3 <syscall>
  801b28:	83 c4 18             	add    $0x18,%esp
}
  801b2b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b2e:	c9                   	leave  
  801b2f:	c3                   	ret    

00801b30 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b30:	55                   	push   %ebp
  801b31:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b33:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b36:	8b 45 08             	mov    0x8(%ebp),%eax
  801b39:	6a 00                	push   $0x0
  801b3b:	6a 00                	push   $0x0
  801b3d:	6a 00                	push   $0x0
  801b3f:	52                   	push   %edx
  801b40:	50                   	push   %eax
  801b41:	6a 28                	push   $0x28
  801b43:	e8 5b fb ff ff       	call   8016a3 <syscall>
  801b48:	83 c4 18             	add    $0x18,%esp
}
  801b4b:	c9                   	leave  
  801b4c:	c3                   	ret    

00801b4d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b4d:	55                   	push   %ebp
  801b4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b50:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b53:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b56:	8b 45 08             	mov    0x8(%ebp),%eax
  801b59:	6a 00                	push   $0x0
  801b5b:	51                   	push   %ecx
  801b5c:	ff 75 10             	pushl  0x10(%ebp)
  801b5f:	52                   	push   %edx
  801b60:	50                   	push   %eax
  801b61:	6a 29                	push   $0x29
  801b63:	e8 3b fb ff ff       	call   8016a3 <syscall>
  801b68:	83 c4 18             	add    $0x18,%esp
}
  801b6b:	c9                   	leave  
  801b6c:	c3                   	ret    

00801b6d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b6d:	55                   	push   %ebp
  801b6e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b70:	6a 00                	push   $0x0
  801b72:	6a 00                	push   $0x0
  801b74:	ff 75 10             	pushl  0x10(%ebp)
  801b77:	ff 75 0c             	pushl  0xc(%ebp)
  801b7a:	ff 75 08             	pushl  0x8(%ebp)
  801b7d:	6a 12                	push   $0x12
  801b7f:	e8 1f fb ff ff       	call   8016a3 <syscall>
  801b84:	83 c4 18             	add    $0x18,%esp
	return ;
  801b87:	90                   	nop
}
  801b88:	c9                   	leave  
  801b89:	c3                   	ret    

00801b8a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b8a:	55                   	push   %ebp
  801b8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b90:	8b 45 08             	mov    0x8(%ebp),%eax
  801b93:	6a 00                	push   $0x0
  801b95:	6a 00                	push   $0x0
  801b97:	6a 00                	push   $0x0
  801b99:	52                   	push   %edx
  801b9a:	50                   	push   %eax
  801b9b:	6a 2a                	push   $0x2a
  801b9d:	e8 01 fb ff ff       	call   8016a3 <syscall>
  801ba2:	83 c4 18             	add    $0x18,%esp
	return;
  801ba5:	90                   	nop
}
  801ba6:	c9                   	leave  
  801ba7:	c3                   	ret    

00801ba8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ba8:	55                   	push   %ebp
  801ba9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bab:	6a 00                	push   $0x0
  801bad:	6a 00                	push   $0x0
  801baf:	6a 00                	push   $0x0
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 00                	push   $0x0
  801bb5:	6a 2b                	push   $0x2b
  801bb7:	e8 e7 fa ff ff       	call   8016a3 <syscall>
  801bbc:	83 c4 18             	add    $0x18,%esp
}
  801bbf:	c9                   	leave  
  801bc0:	c3                   	ret    

00801bc1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bc1:	55                   	push   %ebp
  801bc2:	89 e5                	mov    %esp,%ebp
  801bc4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bc7:	83 ec 04             	sub    $0x4,%esp
  801bca:	68 08 28 80 00       	push   $0x802808
  801bcf:	68 0a 01 00 00       	push   $0x10a
  801bd4:	68 18 28 80 00       	push   $0x802818
  801bd9:	e8 12 e9 ff ff       	call   8004f0 <_panic>

00801bde <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bde:	55                   	push   %ebp
  801bdf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801be1:	6a 00                	push   $0x0
  801be3:	6a 00                	push   $0x0
  801be5:	6a 00                	push   $0x0
  801be7:	ff 75 0c             	pushl  0xc(%ebp)
  801bea:	ff 75 08             	pushl  0x8(%ebp)
  801bed:	6a 33                	push   $0x33
  801bef:	e8 af fa ff ff       	call   8016a3 <syscall>
  801bf4:	83 c4 18             	add    $0x18,%esp
	return;
  801bf7:	90                   	nop
}
  801bf8:	c9                   	leave  
  801bf9:	c3                   	ret    

00801bfa <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bfa:	55                   	push   %ebp
  801bfb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801bfd:	6a 00                	push   $0x0
  801bff:	6a 00                	push   $0x0
  801c01:	6a 00                	push   $0x0
  801c03:	ff 75 0c             	pushl  0xc(%ebp)
  801c06:	ff 75 08             	pushl  0x8(%ebp)
  801c09:	6a 34                	push   $0x34
  801c0b:	e8 93 fa ff ff       	call   8016a3 <syscall>
  801c10:	83 c4 18             	add    $0x18,%esp
	return ;
  801c13:	90                   	nop
}
  801c14:	c9                   	leave  
  801c15:	c3                   	ret    
  801c16:	66 90                	xchg   %ax,%ax

00801c18 <__udivdi3>:
  801c18:	55                   	push   %ebp
  801c19:	57                   	push   %edi
  801c1a:	56                   	push   %esi
  801c1b:	53                   	push   %ebx
  801c1c:	83 ec 1c             	sub    $0x1c,%esp
  801c1f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c23:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c27:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c2b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c2f:	89 ca                	mov    %ecx,%edx
  801c31:	89 f8                	mov    %edi,%eax
  801c33:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c37:	85 f6                	test   %esi,%esi
  801c39:	75 2d                	jne    801c68 <__udivdi3+0x50>
  801c3b:	39 cf                	cmp    %ecx,%edi
  801c3d:	77 65                	ja     801ca4 <__udivdi3+0x8c>
  801c3f:	89 fd                	mov    %edi,%ebp
  801c41:	85 ff                	test   %edi,%edi
  801c43:	75 0b                	jne    801c50 <__udivdi3+0x38>
  801c45:	b8 01 00 00 00       	mov    $0x1,%eax
  801c4a:	31 d2                	xor    %edx,%edx
  801c4c:	f7 f7                	div    %edi
  801c4e:	89 c5                	mov    %eax,%ebp
  801c50:	31 d2                	xor    %edx,%edx
  801c52:	89 c8                	mov    %ecx,%eax
  801c54:	f7 f5                	div    %ebp
  801c56:	89 c1                	mov    %eax,%ecx
  801c58:	89 d8                	mov    %ebx,%eax
  801c5a:	f7 f5                	div    %ebp
  801c5c:	89 cf                	mov    %ecx,%edi
  801c5e:	89 fa                	mov    %edi,%edx
  801c60:	83 c4 1c             	add    $0x1c,%esp
  801c63:	5b                   	pop    %ebx
  801c64:	5e                   	pop    %esi
  801c65:	5f                   	pop    %edi
  801c66:	5d                   	pop    %ebp
  801c67:	c3                   	ret    
  801c68:	39 ce                	cmp    %ecx,%esi
  801c6a:	77 28                	ja     801c94 <__udivdi3+0x7c>
  801c6c:	0f bd fe             	bsr    %esi,%edi
  801c6f:	83 f7 1f             	xor    $0x1f,%edi
  801c72:	75 40                	jne    801cb4 <__udivdi3+0x9c>
  801c74:	39 ce                	cmp    %ecx,%esi
  801c76:	72 0a                	jb     801c82 <__udivdi3+0x6a>
  801c78:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801c7c:	0f 87 9e 00 00 00    	ja     801d20 <__udivdi3+0x108>
  801c82:	b8 01 00 00 00       	mov    $0x1,%eax
  801c87:	89 fa                	mov    %edi,%edx
  801c89:	83 c4 1c             	add    $0x1c,%esp
  801c8c:	5b                   	pop    %ebx
  801c8d:	5e                   	pop    %esi
  801c8e:	5f                   	pop    %edi
  801c8f:	5d                   	pop    %ebp
  801c90:	c3                   	ret    
  801c91:	8d 76 00             	lea    0x0(%esi),%esi
  801c94:	31 ff                	xor    %edi,%edi
  801c96:	31 c0                	xor    %eax,%eax
  801c98:	89 fa                	mov    %edi,%edx
  801c9a:	83 c4 1c             	add    $0x1c,%esp
  801c9d:	5b                   	pop    %ebx
  801c9e:	5e                   	pop    %esi
  801c9f:	5f                   	pop    %edi
  801ca0:	5d                   	pop    %ebp
  801ca1:	c3                   	ret    
  801ca2:	66 90                	xchg   %ax,%ax
  801ca4:	89 d8                	mov    %ebx,%eax
  801ca6:	f7 f7                	div    %edi
  801ca8:	31 ff                	xor    %edi,%edi
  801caa:	89 fa                	mov    %edi,%edx
  801cac:	83 c4 1c             	add    $0x1c,%esp
  801caf:	5b                   	pop    %ebx
  801cb0:	5e                   	pop    %esi
  801cb1:	5f                   	pop    %edi
  801cb2:	5d                   	pop    %ebp
  801cb3:	c3                   	ret    
  801cb4:	bd 20 00 00 00       	mov    $0x20,%ebp
  801cb9:	89 eb                	mov    %ebp,%ebx
  801cbb:	29 fb                	sub    %edi,%ebx
  801cbd:	89 f9                	mov    %edi,%ecx
  801cbf:	d3 e6                	shl    %cl,%esi
  801cc1:	89 c5                	mov    %eax,%ebp
  801cc3:	88 d9                	mov    %bl,%cl
  801cc5:	d3 ed                	shr    %cl,%ebp
  801cc7:	89 e9                	mov    %ebp,%ecx
  801cc9:	09 f1                	or     %esi,%ecx
  801ccb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ccf:	89 f9                	mov    %edi,%ecx
  801cd1:	d3 e0                	shl    %cl,%eax
  801cd3:	89 c5                	mov    %eax,%ebp
  801cd5:	89 d6                	mov    %edx,%esi
  801cd7:	88 d9                	mov    %bl,%cl
  801cd9:	d3 ee                	shr    %cl,%esi
  801cdb:	89 f9                	mov    %edi,%ecx
  801cdd:	d3 e2                	shl    %cl,%edx
  801cdf:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ce3:	88 d9                	mov    %bl,%cl
  801ce5:	d3 e8                	shr    %cl,%eax
  801ce7:	09 c2                	or     %eax,%edx
  801ce9:	89 d0                	mov    %edx,%eax
  801ceb:	89 f2                	mov    %esi,%edx
  801ced:	f7 74 24 0c          	divl   0xc(%esp)
  801cf1:	89 d6                	mov    %edx,%esi
  801cf3:	89 c3                	mov    %eax,%ebx
  801cf5:	f7 e5                	mul    %ebp
  801cf7:	39 d6                	cmp    %edx,%esi
  801cf9:	72 19                	jb     801d14 <__udivdi3+0xfc>
  801cfb:	74 0b                	je     801d08 <__udivdi3+0xf0>
  801cfd:	89 d8                	mov    %ebx,%eax
  801cff:	31 ff                	xor    %edi,%edi
  801d01:	e9 58 ff ff ff       	jmp    801c5e <__udivdi3+0x46>
  801d06:	66 90                	xchg   %ax,%ax
  801d08:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d0c:	89 f9                	mov    %edi,%ecx
  801d0e:	d3 e2                	shl    %cl,%edx
  801d10:	39 c2                	cmp    %eax,%edx
  801d12:	73 e9                	jae    801cfd <__udivdi3+0xe5>
  801d14:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d17:	31 ff                	xor    %edi,%edi
  801d19:	e9 40 ff ff ff       	jmp    801c5e <__udivdi3+0x46>
  801d1e:	66 90                	xchg   %ax,%ax
  801d20:	31 c0                	xor    %eax,%eax
  801d22:	e9 37 ff ff ff       	jmp    801c5e <__udivdi3+0x46>
  801d27:	90                   	nop

00801d28 <__umoddi3>:
  801d28:	55                   	push   %ebp
  801d29:	57                   	push   %edi
  801d2a:	56                   	push   %esi
  801d2b:	53                   	push   %ebx
  801d2c:	83 ec 1c             	sub    $0x1c,%esp
  801d2f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d33:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d37:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d3b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d3f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d43:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d47:	89 f3                	mov    %esi,%ebx
  801d49:	89 fa                	mov    %edi,%edx
  801d4b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d4f:	89 34 24             	mov    %esi,(%esp)
  801d52:	85 c0                	test   %eax,%eax
  801d54:	75 1a                	jne    801d70 <__umoddi3+0x48>
  801d56:	39 f7                	cmp    %esi,%edi
  801d58:	0f 86 a2 00 00 00    	jbe    801e00 <__umoddi3+0xd8>
  801d5e:	89 c8                	mov    %ecx,%eax
  801d60:	89 f2                	mov    %esi,%edx
  801d62:	f7 f7                	div    %edi
  801d64:	89 d0                	mov    %edx,%eax
  801d66:	31 d2                	xor    %edx,%edx
  801d68:	83 c4 1c             	add    $0x1c,%esp
  801d6b:	5b                   	pop    %ebx
  801d6c:	5e                   	pop    %esi
  801d6d:	5f                   	pop    %edi
  801d6e:	5d                   	pop    %ebp
  801d6f:	c3                   	ret    
  801d70:	39 f0                	cmp    %esi,%eax
  801d72:	0f 87 ac 00 00 00    	ja     801e24 <__umoddi3+0xfc>
  801d78:	0f bd e8             	bsr    %eax,%ebp
  801d7b:	83 f5 1f             	xor    $0x1f,%ebp
  801d7e:	0f 84 ac 00 00 00    	je     801e30 <__umoddi3+0x108>
  801d84:	bf 20 00 00 00       	mov    $0x20,%edi
  801d89:	29 ef                	sub    %ebp,%edi
  801d8b:	89 fe                	mov    %edi,%esi
  801d8d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801d91:	89 e9                	mov    %ebp,%ecx
  801d93:	d3 e0                	shl    %cl,%eax
  801d95:	89 d7                	mov    %edx,%edi
  801d97:	89 f1                	mov    %esi,%ecx
  801d99:	d3 ef                	shr    %cl,%edi
  801d9b:	09 c7                	or     %eax,%edi
  801d9d:	89 e9                	mov    %ebp,%ecx
  801d9f:	d3 e2                	shl    %cl,%edx
  801da1:	89 14 24             	mov    %edx,(%esp)
  801da4:	89 d8                	mov    %ebx,%eax
  801da6:	d3 e0                	shl    %cl,%eax
  801da8:	89 c2                	mov    %eax,%edx
  801daa:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dae:	d3 e0                	shl    %cl,%eax
  801db0:	89 44 24 04          	mov    %eax,0x4(%esp)
  801db4:	8b 44 24 08          	mov    0x8(%esp),%eax
  801db8:	89 f1                	mov    %esi,%ecx
  801dba:	d3 e8                	shr    %cl,%eax
  801dbc:	09 d0                	or     %edx,%eax
  801dbe:	d3 eb                	shr    %cl,%ebx
  801dc0:	89 da                	mov    %ebx,%edx
  801dc2:	f7 f7                	div    %edi
  801dc4:	89 d3                	mov    %edx,%ebx
  801dc6:	f7 24 24             	mull   (%esp)
  801dc9:	89 c6                	mov    %eax,%esi
  801dcb:	89 d1                	mov    %edx,%ecx
  801dcd:	39 d3                	cmp    %edx,%ebx
  801dcf:	0f 82 87 00 00 00    	jb     801e5c <__umoddi3+0x134>
  801dd5:	0f 84 91 00 00 00    	je     801e6c <__umoddi3+0x144>
  801ddb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ddf:	29 f2                	sub    %esi,%edx
  801de1:	19 cb                	sbb    %ecx,%ebx
  801de3:	89 d8                	mov    %ebx,%eax
  801de5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801de9:	d3 e0                	shl    %cl,%eax
  801deb:	89 e9                	mov    %ebp,%ecx
  801ded:	d3 ea                	shr    %cl,%edx
  801def:	09 d0                	or     %edx,%eax
  801df1:	89 e9                	mov    %ebp,%ecx
  801df3:	d3 eb                	shr    %cl,%ebx
  801df5:	89 da                	mov    %ebx,%edx
  801df7:	83 c4 1c             	add    $0x1c,%esp
  801dfa:	5b                   	pop    %ebx
  801dfb:	5e                   	pop    %esi
  801dfc:	5f                   	pop    %edi
  801dfd:	5d                   	pop    %ebp
  801dfe:	c3                   	ret    
  801dff:	90                   	nop
  801e00:	89 fd                	mov    %edi,%ebp
  801e02:	85 ff                	test   %edi,%edi
  801e04:	75 0b                	jne    801e11 <__umoddi3+0xe9>
  801e06:	b8 01 00 00 00       	mov    $0x1,%eax
  801e0b:	31 d2                	xor    %edx,%edx
  801e0d:	f7 f7                	div    %edi
  801e0f:	89 c5                	mov    %eax,%ebp
  801e11:	89 f0                	mov    %esi,%eax
  801e13:	31 d2                	xor    %edx,%edx
  801e15:	f7 f5                	div    %ebp
  801e17:	89 c8                	mov    %ecx,%eax
  801e19:	f7 f5                	div    %ebp
  801e1b:	89 d0                	mov    %edx,%eax
  801e1d:	e9 44 ff ff ff       	jmp    801d66 <__umoddi3+0x3e>
  801e22:	66 90                	xchg   %ax,%ax
  801e24:	89 c8                	mov    %ecx,%eax
  801e26:	89 f2                	mov    %esi,%edx
  801e28:	83 c4 1c             	add    $0x1c,%esp
  801e2b:	5b                   	pop    %ebx
  801e2c:	5e                   	pop    %esi
  801e2d:	5f                   	pop    %edi
  801e2e:	5d                   	pop    %ebp
  801e2f:	c3                   	ret    
  801e30:	3b 04 24             	cmp    (%esp),%eax
  801e33:	72 06                	jb     801e3b <__umoddi3+0x113>
  801e35:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e39:	77 0f                	ja     801e4a <__umoddi3+0x122>
  801e3b:	89 f2                	mov    %esi,%edx
  801e3d:	29 f9                	sub    %edi,%ecx
  801e3f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e43:	89 14 24             	mov    %edx,(%esp)
  801e46:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e4a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e4e:	8b 14 24             	mov    (%esp),%edx
  801e51:	83 c4 1c             	add    $0x1c,%esp
  801e54:	5b                   	pop    %ebx
  801e55:	5e                   	pop    %esi
  801e56:	5f                   	pop    %edi
  801e57:	5d                   	pop    %ebp
  801e58:	c3                   	ret    
  801e59:	8d 76 00             	lea    0x0(%esi),%esi
  801e5c:	2b 04 24             	sub    (%esp),%eax
  801e5f:	19 fa                	sbb    %edi,%edx
  801e61:	89 d1                	mov    %edx,%ecx
  801e63:	89 c6                	mov    %eax,%esi
  801e65:	e9 71 ff ff ff       	jmp    801ddb <__umoddi3+0xb3>
  801e6a:	66 90                	xchg   %ax,%ax
  801e6c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801e70:	72 ea                	jb     801e5c <__umoddi3+0x134>
  801e72:	89 d9                	mov    %ebx,%ecx
  801e74:	e9 62 ff ff ff       	jmp    801ddb <__umoddi3+0xb3>
