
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
  80009b:	e8 4e 1a 00 00       	call   801aee <sys_check_LRU_lists>
  8000a0:	83 c4 10             	add    $0x10,%esp
  8000a3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(check == 0)
  8000a6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8000aa:	75 14                	jne    8000c0 <_main+0x88>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  8000ac:	83 ec 04             	sub    $0x4,%esp
  8000af:	68 60 1e 80 00       	push   $0x801e60
  8000b4:	6a 28                	push   $0x28
  8000b6:	68 e4 1e 80 00       	push   $0x801ee4
  8000bb:	e8 13 04 00 00       	call   8004d3 <_panic>
	}

	int freePages = sys_calculate_free_frames();
  8000c0:	e8 e0 16 00 00       	call   8017a5 <sys_calculate_free_frames>
  8000c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  8000c8:	e8 23 17 00 00       	call   8017f0 <sys_pf_calculate_allocated_pages>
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
  800146:	68 0c 1f 80 00       	push   $0x801f0c
  80014b:	6a 0b                	push   $0xb
  80014d:	e8 7c 06 00 00       	call   8007ce <cprintf_colored>
  800152:	83 c4 10             	add    $0x10,%esp
	{
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file\n"); }
  800155:	e8 96 16 00 00       	call   8017f0 <sys_pf_calculate_allocated_pages>
  80015a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80015d:	74 1b                	je     80017a <_main+0x142>
  80015f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800166:	83 ec 04             	sub    $0x4,%esp
  800169:	68 3c 1f 80 00       	push   $0x801f3c
  80016e:	6a 46                	push   $0x46
  800170:	68 e4 1e 80 00       	push   $0x801ee4
  800175:	e8 59 03 00 00       	call   8004d3 <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  80017a:	e8 26 16 00 00       	call   8017a5 <sys_calculate_free_frames>
  80017f:	89 c3                	mov    %eax,%ebx
  800181:	e8 38 16 00 00       	call   8017be <sys_calculate_modified_frames>
  800186:	01 d8                	add    %ebx,%eax
  800188:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  80018b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80018e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  800191:	74 1b                	je     8001ae <_main+0x176>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
  800193:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  80019a:	83 ec 04             	sub    $0x4,%esp
  80019d:	68 a8 1f 80 00       	push   $0x801fa8
  8001a2:	6a 4a                	push   $0x4a
  8001a4:	68 e4 1e 80 00       	push   $0x801ee4
  8001a9:	e8 25 03 00 00       	call   8004d3 <_panic>
	}

	cprintf_colored(TEXT_light_cyan, "%~\nChecking CONTENT in Mem ... \n");
  8001ae:	83 ec 08             	sub    $0x8,%esp
  8001b1:	68 10 20 80 00       	push   $0x802010
  8001b6:	6a 0b                	push   $0xb
  8001b8:	e8 11 06 00 00       	call   8007ce <cprintf_colored>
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
  8001e1:	68 34 20 80 00       	push   $0x802034
  8001e6:	6a 50                	push   $0x50
  8001e8:	68 e4 1e 80 00       	push   $0x801ee4
  8001ed:	e8 e1 02 00 00       	call   8004d3 <_panic>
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
  800202:	e8 e9 15 00 00       	call   8017f0 <sys_pf_calculate_allocated_pages>
  800207:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80020a:	74 1b                	je     800227 <_main+0x1ef>
  80020c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800213:	83 ec 04             	sub    $0x4,%esp
  800216:	68 3c 1f 80 00       	push   $0x801f3c
  80021b:	6a 51                	push   $0x51
  80021d:	68 e4 1e 80 00       	push   $0x801ee4
  800222:	e8 ac 02 00 00       	call   8004d3 <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  800227:	e8 79 15 00 00       	call   8017a5 <sys_calculate_free_frames>
  80022c:	89 c3                	mov    %eax,%ebx
  80022e:	e8 8b 15 00 00       	call   8017be <sys_calculate_modified_frames>
  800233:	01 d8                	add    %ebx,%eax
  800235:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if( (freePages - freePagesAfter) != 0 )
  800238:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80023b:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80023e:	74 1b                	je     80025b <_main+0x223>
			{ is_correct = 0; panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated\n"); }
  800240:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800247:	83 ec 04             	sub    $0x4,%esp
  80024a:	68 a8 1f 80 00       	push   $0x801fa8
  80024f:	6a 55                	push   $0x55
  800251:	68 e4 1e 80 00       	push   $0x801ee4
  800256:	e8 78 02 00 00       	call   8004d3 <_panic>

	}

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [ALLOCATION] using APRROXIMATED LRU is completed successfully\n");
  80025b:	83 ec 08             	sub    $0x8,%esp
  80025e:	68 60 20 80 00       	push   $0x802060
  800263:	6a 0a                	push   $0xa
  800265:	e8 64 05 00 00       	call   8007ce <cprintf_colored>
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
  80027f:	e8 e9 16 00 00       	call   80196d <sys_getenvindex>
  800284:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800287:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80028a:	89 d0                	mov    %edx,%eax
  80028c:	c1 e0 03             	shl    $0x3,%eax
  80028f:	01 d0                	add    %edx,%eax
  800291:	c1 e0 07             	shl    $0x7,%eax
  800294:	29 d0                	sub    %edx,%eax
  800296:	c1 e0 02             	shl    $0x2,%eax
  800299:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80029e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a8:	8a 40 10             	mov    0x10(%eax),%al
  8002ab:	84 c0                	test   %al,%al
  8002ad:	74 0d                	je     8002bc <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002af:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b4:	83 c0 10             	add    $0x10,%eax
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
  8002e4:	0f 84 b7 01 00 00    	je     8004a1 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002ea:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002f0:	bb 08 22 80 00       	mov    $0x802208,%ebx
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
  800328:	e8 40 18 00 00       	call   801b6d <sys_utilities>
  80032d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800330:	e8 c0 13 00 00       	call   8016f5 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800335:	83 ec 0c             	sub    $0xc,%esp
  800338:	68 e4 20 80 00       	push   $0x8020e4
  80033d:	e8 5f 04 00 00       	call   8007a1 <cprintf>
  800342:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800345:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800348:	85 c0                	test   %eax,%eax
  80034a:	74 58                	je     8003a4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80034c:	e8 3a 18 00 00       	call   801b8b <sys_get_optimal_num_faults>
  800351:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800354:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80035a:	bb 6c 22 80 00       	mov    $0x80226c,%ebx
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
  800387:	e8 e1 17 00 00       	call   801b6d <sys_utilities>
  80038c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80038f:	83 ec 08             	sub    $0x8,%esp
  800392:	ff 75 dc             	pushl  -0x24(%ebp)
  800395:	68 0c 21 80 00       	push   $0x80210c
  80039a:	e8 02 04 00 00       	call   8007a1 <cprintf>
  80039f:	83 c4 10             	add    $0x10,%esp
  8003a2:	eb 59                	jmp    8003fd <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003a4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003a9:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8003af:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b4:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8003ba:	83 ec 04             	sub    $0x4,%esp
  8003bd:	52                   	push   %edx
  8003be:	50                   	push   %eax
  8003bf:	68 30 21 80 00       	push   $0x802130
  8003c4:	e8 d8 03 00 00       	call   8007a1 <cprintf>
  8003c9:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d1:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8003d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003dc:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8003e2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e7:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003ed:	51                   	push   %ecx
  8003ee:	52                   	push   %edx
  8003ef:	50                   	push   %eax
  8003f0:	68 58 21 80 00       	push   $0x802158
  8003f5:	e8 a7 03 00 00       	call   8007a1 <cprintf>
  8003fa:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8003fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800402:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800408:	83 ec 08             	sub    $0x8,%esp
  80040b:	50                   	push   %eax
  80040c:	68 b0 21 80 00       	push   $0x8021b0
  800411:	e8 8b 03 00 00       	call   8007a1 <cprintf>
  800416:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800419:	83 ec 0c             	sub    $0xc,%esp
  80041c:	68 c4 21 80 00       	push   $0x8021c4
  800421:	e8 7b 03 00 00       	call   8007a1 <cprintf>
  800426:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800429:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800430:	eb 28                	jmp    80045a <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800432:	a1 20 30 80 00       	mov    0x803020,%eax
  800437:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80043a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800440:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800443:	83 ec 04             	sub    $0x4,%esp
  800446:	50                   	push   %eax
  800447:	ff 75 e4             	pushl  -0x1c(%ebp)
  80044a:	68 db 21 80 00       	push   $0x8021db
  80044f:	e8 4d 03 00 00       	call   8007a1 <cprintf>
  800454:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800457:	ff 45 e4             	incl   -0x1c(%ebp)
  80045a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80045e:	7e d2                	jle    800432 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800460:	83 ec 0c             	sub    $0xc,%esp
  800463:	68 ea 21 80 00       	push   $0x8021ea
  800468:	e8 34 03 00 00       	call   8007a1 <cprintf>
  80046d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800470:	a1 20 30 80 00       	mov    0x803020,%eax
  800475:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80047b:	83 ec 08             	sub    $0x8,%esp
  80047e:	50                   	push   %eax
  80047f:	68 ee 21 80 00       	push   $0x8021ee
  800484:	e8 18 03 00 00       	call   8007a1 <cprintf>
  800489:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80048c:	83 ec 0c             	sub    $0xc,%esp
  80048f:	68 e4 20 80 00       	push   $0x8020e4
  800494:	e8 08 03 00 00       	call   8007a1 <cprintf>
  800499:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80049c:	e8 6e 12 00 00       	call   80170f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004a1:	e8 1f 00 00 00       	call   8004c5 <exit>
}
  8004a6:	90                   	nop
  8004a7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004aa:	5b                   	pop    %ebx
  8004ab:	5e                   	pop    %esi
  8004ac:	5f                   	pop    %edi
  8004ad:	5d                   	pop    %ebp
  8004ae:	c3                   	ret    

008004af <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004af:	55                   	push   %ebp
  8004b0:	89 e5                	mov    %esp,%ebp
  8004b2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004b5:	83 ec 0c             	sub    $0xc,%esp
  8004b8:	6a 00                	push   $0x0
  8004ba:	e8 7a 14 00 00       	call   801939 <sys_destroy_env>
  8004bf:	83 c4 10             	add    $0x10,%esp
}
  8004c2:	90                   	nop
  8004c3:	c9                   	leave  
  8004c4:	c3                   	ret    

008004c5 <exit>:

void
exit(void)
{
  8004c5:	55                   	push   %ebp
  8004c6:	89 e5                	mov    %esp,%ebp
  8004c8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004cb:	e8 cf 14 00 00       	call   80199f <sys_exit_env>
}
  8004d0:	90                   	nop
  8004d1:	c9                   	leave  
  8004d2:	c3                   	ret    

008004d3 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004d3:	55                   	push   %ebp
  8004d4:	89 e5                	mov    %esp,%ebp
  8004d6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004d9:	8d 45 10             	lea    0x10(%ebp),%eax
  8004dc:	83 c0 04             	add    $0x4,%eax
  8004df:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004e2:	a1 a8 f1 a0 00       	mov    0xa0f1a8,%eax
  8004e7:	85 c0                	test   %eax,%eax
  8004e9:	74 16                	je     800501 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004eb:	a1 a8 f1 a0 00       	mov    0xa0f1a8,%eax
  8004f0:	83 ec 08             	sub    $0x8,%esp
  8004f3:	50                   	push   %eax
  8004f4:	68 d0 22 80 00       	push   $0x8022d0
  8004f9:	e8 a3 02 00 00       	call   8007a1 <cprintf>
  8004fe:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800501:	a1 0c 30 80 00       	mov    0x80300c,%eax
  800506:	83 ec 0c             	sub    $0xc,%esp
  800509:	ff 75 0c             	pushl  0xc(%ebp)
  80050c:	ff 75 08             	pushl  0x8(%ebp)
  80050f:	50                   	push   %eax
  800510:	68 d8 22 80 00       	push   $0x8022d8
  800515:	6a 74                	push   $0x74
  800517:	e8 b2 02 00 00       	call   8007ce <cprintf_colored>
  80051c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80051f:	8b 45 10             	mov    0x10(%ebp),%eax
  800522:	83 ec 08             	sub    $0x8,%esp
  800525:	ff 75 f4             	pushl  -0xc(%ebp)
  800528:	50                   	push   %eax
  800529:	e8 04 02 00 00       	call   800732 <vcprintf>
  80052e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800531:	83 ec 08             	sub    $0x8,%esp
  800534:	6a 00                	push   $0x0
  800536:	68 00 23 80 00       	push   $0x802300
  80053b:	e8 f2 01 00 00       	call   800732 <vcprintf>
  800540:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800543:	e8 7d ff ff ff       	call   8004c5 <exit>

	// should not return here
	while (1) ;
  800548:	eb fe                	jmp    800548 <_panic+0x75>

0080054a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80054a:	55                   	push   %ebp
  80054b:	89 e5                	mov    %esp,%ebp
  80054d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800550:	a1 20 30 80 00       	mov    0x803020,%eax
  800555:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80055b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80055e:	39 c2                	cmp    %eax,%edx
  800560:	74 14                	je     800576 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800562:	83 ec 04             	sub    $0x4,%esp
  800565:	68 04 23 80 00       	push   $0x802304
  80056a:	6a 26                	push   $0x26
  80056c:	68 50 23 80 00       	push   $0x802350
  800571:	e8 5d ff ff ff       	call   8004d3 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800576:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80057d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800584:	e9 c5 00 00 00       	jmp    80064e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800589:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80058c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800593:	8b 45 08             	mov    0x8(%ebp),%eax
  800596:	01 d0                	add    %edx,%eax
  800598:	8b 00                	mov    (%eax),%eax
  80059a:	85 c0                	test   %eax,%eax
  80059c:	75 08                	jne    8005a6 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80059e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005a1:	e9 a5 00 00 00       	jmp    80064b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005a6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005ad:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005b4:	eb 69                	jmp    80061f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8005bb:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005c1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005c4:	89 d0                	mov    %edx,%eax
  8005c6:	01 c0                	add    %eax,%eax
  8005c8:	01 d0                	add    %edx,%eax
  8005ca:	c1 e0 03             	shl    $0x3,%eax
  8005cd:	01 c8                	add    %ecx,%eax
  8005cf:	8a 40 04             	mov    0x4(%eax),%al
  8005d2:	84 c0                	test   %al,%al
  8005d4:	75 46                	jne    80061c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005d6:	a1 20 30 80 00       	mov    0x803020,%eax
  8005db:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005e1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005e4:	89 d0                	mov    %edx,%eax
  8005e6:	01 c0                	add    %eax,%eax
  8005e8:	01 d0                	add    %edx,%eax
  8005ea:	c1 e0 03             	shl    $0x3,%eax
  8005ed:	01 c8                	add    %ecx,%eax
  8005ef:	8b 00                	mov    (%eax),%eax
  8005f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005f4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005f7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005fc:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800601:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800608:	8b 45 08             	mov    0x8(%ebp),%eax
  80060b:	01 c8                	add    %ecx,%eax
  80060d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80060f:	39 c2                	cmp    %eax,%edx
  800611:	75 09                	jne    80061c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800613:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80061a:	eb 15                	jmp    800631 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80061c:	ff 45 e8             	incl   -0x18(%ebp)
  80061f:	a1 20 30 80 00       	mov    0x803020,%eax
  800624:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80062a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80062d:	39 c2                	cmp    %eax,%edx
  80062f:	77 85                	ja     8005b6 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800631:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800635:	75 14                	jne    80064b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800637:	83 ec 04             	sub    $0x4,%esp
  80063a:	68 5c 23 80 00       	push   $0x80235c
  80063f:	6a 3a                	push   $0x3a
  800641:	68 50 23 80 00       	push   $0x802350
  800646:	e8 88 fe ff ff       	call   8004d3 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80064b:	ff 45 f0             	incl   -0x10(%ebp)
  80064e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800651:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800654:	0f 8c 2f ff ff ff    	jl     800589 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80065a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800661:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800668:	eb 26                	jmp    800690 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80066a:	a1 20 30 80 00       	mov    0x803020,%eax
  80066f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800675:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800678:	89 d0                	mov    %edx,%eax
  80067a:	01 c0                	add    %eax,%eax
  80067c:	01 d0                	add    %edx,%eax
  80067e:	c1 e0 03             	shl    $0x3,%eax
  800681:	01 c8                	add    %ecx,%eax
  800683:	8a 40 04             	mov    0x4(%eax),%al
  800686:	3c 01                	cmp    $0x1,%al
  800688:	75 03                	jne    80068d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80068a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068d:	ff 45 e0             	incl   -0x20(%ebp)
  800690:	a1 20 30 80 00       	mov    0x803020,%eax
  800695:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80069b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80069e:	39 c2                	cmp    %eax,%edx
  8006a0:	77 c8                	ja     80066a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006a8:	74 14                	je     8006be <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006aa:	83 ec 04             	sub    $0x4,%esp
  8006ad:	68 b0 23 80 00       	push   $0x8023b0
  8006b2:	6a 44                	push   $0x44
  8006b4:	68 50 23 80 00       	push   $0x802350
  8006b9:	e8 15 fe ff ff       	call   8004d3 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006be:	90                   	nop
  8006bf:	c9                   	leave  
  8006c0:	c3                   	ret    

008006c1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006c1:	55                   	push   %ebp
  8006c2:	89 e5                	mov    %esp,%ebp
  8006c4:	53                   	push   %ebx
  8006c5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006cb:	8b 00                	mov    (%eax),%eax
  8006cd:	8d 48 01             	lea    0x1(%eax),%ecx
  8006d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006d3:	89 0a                	mov    %ecx,(%edx)
  8006d5:	8b 55 08             	mov    0x8(%ebp),%edx
  8006d8:	88 d1                	mov    %dl,%cl
  8006da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006dd:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006e4:	8b 00                	mov    (%eax),%eax
  8006e6:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006eb:	75 30                	jne    80071d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006ed:	8b 15 ac f1 a0 00    	mov    0xa0f1ac,%edx
  8006f3:	a0 40 30 80 00       	mov    0x803040,%al
  8006f8:	0f b6 c0             	movzbl %al,%eax
  8006fb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006fe:	8b 09                	mov    (%ecx),%ecx
  800700:	89 cb                	mov    %ecx,%ebx
  800702:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800705:	83 c1 08             	add    $0x8,%ecx
  800708:	52                   	push   %edx
  800709:	50                   	push   %eax
  80070a:	53                   	push   %ebx
  80070b:	51                   	push   %ecx
  80070c:	e8 a0 0f 00 00       	call   8016b1 <sys_cputs>
  800711:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800714:	8b 45 0c             	mov    0xc(%ebp),%eax
  800717:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80071d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800720:	8b 40 04             	mov    0x4(%eax),%eax
  800723:	8d 50 01             	lea    0x1(%eax),%edx
  800726:	8b 45 0c             	mov    0xc(%ebp),%eax
  800729:	89 50 04             	mov    %edx,0x4(%eax)
}
  80072c:	90                   	nop
  80072d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800730:	c9                   	leave  
  800731:	c3                   	ret    

00800732 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800732:	55                   	push   %ebp
  800733:	89 e5                	mov    %esp,%ebp
  800735:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80073b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800742:	00 00 00 
	b.cnt = 0;
  800745:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80074c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80074f:	ff 75 0c             	pushl  0xc(%ebp)
  800752:	ff 75 08             	pushl  0x8(%ebp)
  800755:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80075b:	50                   	push   %eax
  80075c:	68 c1 06 80 00       	push   $0x8006c1
  800761:	e8 5a 02 00 00       	call   8009c0 <vprintfmt>
  800766:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800769:	8b 15 ac f1 a0 00    	mov    0xa0f1ac,%edx
  80076f:	a0 40 30 80 00       	mov    0x803040,%al
  800774:	0f b6 c0             	movzbl %al,%eax
  800777:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80077d:	52                   	push   %edx
  80077e:	50                   	push   %eax
  80077f:	51                   	push   %ecx
  800780:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800786:	83 c0 08             	add    $0x8,%eax
  800789:	50                   	push   %eax
  80078a:	e8 22 0f 00 00       	call   8016b1 <sys_cputs>
  80078f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800792:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800799:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80079f:	c9                   	leave  
  8007a0:	c3                   	ret    

008007a1 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007a1:	55                   	push   %ebp
  8007a2:	89 e5                	mov    %esp,%ebp
  8007a4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007a7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007ae:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	83 ec 08             	sub    $0x8,%esp
  8007ba:	ff 75 f4             	pushl  -0xc(%ebp)
  8007bd:	50                   	push   %eax
  8007be:	e8 6f ff ff ff       	call   800732 <vcprintf>
  8007c3:	83 c4 10             	add    $0x10,%esp
  8007c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007cc:	c9                   	leave  
  8007cd:	c3                   	ret    

008007ce <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007ce:	55                   	push   %ebp
  8007cf:	89 e5                	mov    %esp,%ebp
  8007d1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007d4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007db:	8b 45 08             	mov    0x8(%ebp),%eax
  8007de:	c1 e0 08             	shl    $0x8,%eax
  8007e1:	a3 ac f1 a0 00       	mov    %eax,0xa0f1ac
	va_start(ap, fmt);
  8007e6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007e9:	83 c0 04             	add    $0x4,%eax
  8007ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007f2:	83 ec 08             	sub    $0x8,%esp
  8007f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8007f8:	50                   	push   %eax
  8007f9:	e8 34 ff ff ff       	call   800732 <vcprintf>
  8007fe:	83 c4 10             	add    $0x10,%esp
  800801:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800804:	c7 05 ac f1 a0 00 00 	movl   $0x700,0xa0f1ac
  80080b:	07 00 00 

	return cnt;
  80080e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800811:	c9                   	leave  
  800812:	c3                   	ret    

00800813 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800813:	55                   	push   %ebp
  800814:	89 e5                	mov    %esp,%ebp
  800816:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800819:	e8 d7 0e 00 00       	call   8016f5 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80081e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800821:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800824:	8b 45 08             	mov    0x8(%ebp),%eax
  800827:	83 ec 08             	sub    $0x8,%esp
  80082a:	ff 75 f4             	pushl  -0xc(%ebp)
  80082d:	50                   	push   %eax
  80082e:	e8 ff fe ff ff       	call   800732 <vcprintf>
  800833:	83 c4 10             	add    $0x10,%esp
  800836:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800839:	e8 d1 0e 00 00       	call   80170f <sys_unlock_cons>
	return cnt;
  80083e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800841:	c9                   	leave  
  800842:	c3                   	ret    

00800843 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800843:	55                   	push   %ebp
  800844:	89 e5                	mov    %esp,%ebp
  800846:	53                   	push   %ebx
  800847:	83 ec 14             	sub    $0x14,%esp
  80084a:	8b 45 10             	mov    0x10(%ebp),%eax
  80084d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800850:	8b 45 14             	mov    0x14(%ebp),%eax
  800853:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800856:	8b 45 18             	mov    0x18(%ebp),%eax
  800859:	ba 00 00 00 00       	mov    $0x0,%edx
  80085e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800861:	77 55                	ja     8008b8 <printnum+0x75>
  800863:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800866:	72 05                	jb     80086d <printnum+0x2a>
  800868:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80086b:	77 4b                	ja     8008b8 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80086d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800870:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800873:	8b 45 18             	mov    0x18(%ebp),%eax
  800876:	ba 00 00 00 00       	mov    $0x0,%edx
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	ff 75 f4             	pushl  -0xc(%ebp)
  800880:	ff 75 f0             	pushl  -0x10(%ebp)
  800883:	e8 74 13 00 00       	call   801bfc <__udivdi3>
  800888:	83 c4 10             	add    $0x10,%esp
  80088b:	83 ec 04             	sub    $0x4,%esp
  80088e:	ff 75 20             	pushl  0x20(%ebp)
  800891:	53                   	push   %ebx
  800892:	ff 75 18             	pushl  0x18(%ebp)
  800895:	52                   	push   %edx
  800896:	50                   	push   %eax
  800897:	ff 75 0c             	pushl  0xc(%ebp)
  80089a:	ff 75 08             	pushl  0x8(%ebp)
  80089d:	e8 a1 ff ff ff       	call   800843 <printnum>
  8008a2:	83 c4 20             	add    $0x20,%esp
  8008a5:	eb 1a                	jmp    8008c1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008a7:	83 ec 08             	sub    $0x8,%esp
  8008aa:	ff 75 0c             	pushl  0xc(%ebp)
  8008ad:	ff 75 20             	pushl  0x20(%ebp)
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	ff d0                	call   *%eax
  8008b5:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008b8:	ff 4d 1c             	decl   0x1c(%ebp)
  8008bb:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008bf:	7f e6                	jg     8008a7 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008c1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008c4:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008cf:	53                   	push   %ebx
  8008d0:	51                   	push   %ecx
  8008d1:	52                   	push   %edx
  8008d2:	50                   	push   %eax
  8008d3:	e8 34 14 00 00       	call   801d0c <__umoddi3>
  8008d8:	83 c4 10             	add    $0x10,%esp
  8008db:	05 14 26 80 00       	add    $0x802614,%eax
  8008e0:	8a 00                	mov    (%eax),%al
  8008e2:	0f be c0             	movsbl %al,%eax
  8008e5:	83 ec 08             	sub    $0x8,%esp
  8008e8:	ff 75 0c             	pushl  0xc(%ebp)
  8008eb:	50                   	push   %eax
  8008ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ef:	ff d0                	call   *%eax
  8008f1:	83 c4 10             	add    $0x10,%esp
}
  8008f4:	90                   	nop
  8008f5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008f8:	c9                   	leave  
  8008f9:	c3                   	ret    

008008fa <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008fa:	55                   	push   %ebp
  8008fb:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008fd:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800901:	7e 1c                	jle    80091f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800903:	8b 45 08             	mov    0x8(%ebp),%eax
  800906:	8b 00                	mov    (%eax),%eax
  800908:	8d 50 08             	lea    0x8(%eax),%edx
  80090b:	8b 45 08             	mov    0x8(%ebp),%eax
  80090e:	89 10                	mov    %edx,(%eax)
  800910:	8b 45 08             	mov    0x8(%ebp),%eax
  800913:	8b 00                	mov    (%eax),%eax
  800915:	83 e8 08             	sub    $0x8,%eax
  800918:	8b 50 04             	mov    0x4(%eax),%edx
  80091b:	8b 00                	mov    (%eax),%eax
  80091d:	eb 40                	jmp    80095f <getuint+0x65>
	else if (lflag)
  80091f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800923:	74 1e                	je     800943 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800925:	8b 45 08             	mov    0x8(%ebp),%eax
  800928:	8b 00                	mov    (%eax),%eax
  80092a:	8d 50 04             	lea    0x4(%eax),%edx
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	89 10                	mov    %edx,(%eax)
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	8b 00                	mov    (%eax),%eax
  800937:	83 e8 04             	sub    $0x4,%eax
  80093a:	8b 00                	mov    (%eax),%eax
  80093c:	ba 00 00 00 00       	mov    $0x0,%edx
  800941:	eb 1c                	jmp    80095f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800943:	8b 45 08             	mov    0x8(%ebp),%eax
  800946:	8b 00                	mov    (%eax),%eax
  800948:	8d 50 04             	lea    0x4(%eax),%edx
  80094b:	8b 45 08             	mov    0x8(%ebp),%eax
  80094e:	89 10                	mov    %edx,(%eax)
  800950:	8b 45 08             	mov    0x8(%ebp),%eax
  800953:	8b 00                	mov    (%eax),%eax
  800955:	83 e8 04             	sub    $0x4,%eax
  800958:	8b 00                	mov    (%eax),%eax
  80095a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80095f:	5d                   	pop    %ebp
  800960:	c3                   	ret    

00800961 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800961:	55                   	push   %ebp
  800962:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800964:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800968:	7e 1c                	jle    800986 <getint+0x25>
		return va_arg(*ap, long long);
  80096a:	8b 45 08             	mov    0x8(%ebp),%eax
  80096d:	8b 00                	mov    (%eax),%eax
  80096f:	8d 50 08             	lea    0x8(%eax),%edx
  800972:	8b 45 08             	mov    0x8(%ebp),%eax
  800975:	89 10                	mov    %edx,(%eax)
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	8b 00                	mov    (%eax),%eax
  80097c:	83 e8 08             	sub    $0x8,%eax
  80097f:	8b 50 04             	mov    0x4(%eax),%edx
  800982:	8b 00                	mov    (%eax),%eax
  800984:	eb 38                	jmp    8009be <getint+0x5d>
	else if (lflag)
  800986:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80098a:	74 1a                	je     8009a6 <getint+0x45>
		return va_arg(*ap, long);
  80098c:	8b 45 08             	mov    0x8(%ebp),%eax
  80098f:	8b 00                	mov    (%eax),%eax
  800991:	8d 50 04             	lea    0x4(%eax),%edx
  800994:	8b 45 08             	mov    0x8(%ebp),%eax
  800997:	89 10                	mov    %edx,(%eax)
  800999:	8b 45 08             	mov    0x8(%ebp),%eax
  80099c:	8b 00                	mov    (%eax),%eax
  80099e:	83 e8 04             	sub    $0x4,%eax
  8009a1:	8b 00                	mov    (%eax),%eax
  8009a3:	99                   	cltd   
  8009a4:	eb 18                	jmp    8009be <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a9:	8b 00                	mov    (%eax),%eax
  8009ab:	8d 50 04             	lea    0x4(%eax),%edx
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	89 10                	mov    %edx,(%eax)
  8009b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b6:	8b 00                	mov    (%eax),%eax
  8009b8:	83 e8 04             	sub    $0x4,%eax
  8009bb:	8b 00                	mov    (%eax),%eax
  8009bd:	99                   	cltd   
}
  8009be:	5d                   	pop    %ebp
  8009bf:	c3                   	ret    

008009c0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009c0:	55                   	push   %ebp
  8009c1:	89 e5                	mov    %esp,%ebp
  8009c3:	56                   	push   %esi
  8009c4:	53                   	push   %ebx
  8009c5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009c8:	eb 17                	jmp    8009e1 <vprintfmt+0x21>
			if (ch == '\0')
  8009ca:	85 db                	test   %ebx,%ebx
  8009cc:	0f 84 c1 03 00 00    	je     800d93 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009d2:	83 ec 08             	sub    $0x8,%esp
  8009d5:	ff 75 0c             	pushl  0xc(%ebp)
  8009d8:	53                   	push   %ebx
  8009d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dc:	ff d0                	call   *%eax
  8009de:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8009e4:	8d 50 01             	lea    0x1(%eax),%edx
  8009e7:	89 55 10             	mov    %edx,0x10(%ebp)
  8009ea:	8a 00                	mov    (%eax),%al
  8009ec:	0f b6 d8             	movzbl %al,%ebx
  8009ef:	83 fb 25             	cmp    $0x25,%ebx
  8009f2:	75 d6                	jne    8009ca <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009f4:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009f8:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8009ff:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a06:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a0d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a14:	8b 45 10             	mov    0x10(%ebp),%eax
  800a17:	8d 50 01             	lea    0x1(%eax),%edx
  800a1a:	89 55 10             	mov    %edx,0x10(%ebp)
  800a1d:	8a 00                	mov    (%eax),%al
  800a1f:	0f b6 d8             	movzbl %al,%ebx
  800a22:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a25:	83 f8 5b             	cmp    $0x5b,%eax
  800a28:	0f 87 3d 03 00 00    	ja     800d6b <vprintfmt+0x3ab>
  800a2e:	8b 04 85 38 26 80 00 	mov    0x802638(,%eax,4),%eax
  800a35:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a37:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a3b:	eb d7                	jmp    800a14 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a3d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a41:	eb d1                	jmp    800a14 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a43:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a4a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a4d:	89 d0                	mov    %edx,%eax
  800a4f:	c1 e0 02             	shl    $0x2,%eax
  800a52:	01 d0                	add    %edx,%eax
  800a54:	01 c0                	add    %eax,%eax
  800a56:	01 d8                	add    %ebx,%eax
  800a58:	83 e8 30             	sub    $0x30,%eax
  800a5b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a61:	8a 00                	mov    (%eax),%al
  800a63:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a66:	83 fb 2f             	cmp    $0x2f,%ebx
  800a69:	7e 3e                	jle    800aa9 <vprintfmt+0xe9>
  800a6b:	83 fb 39             	cmp    $0x39,%ebx
  800a6e:	7f 39                	jg     800aa9 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a70:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a73:	eb d5                	jmp    800a4a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a75:	8b 45 14             	mov    0x14(%ebp),%eax
  800a78:	83 c0 04             	add    $0x4,%eax
  800a7b:	89 45 14             	mov    %eax,0x14(%ebp)
  800a7e:	8b 45 14             	mov    0x14(%ebp),%eax
  800a81:	83 e8 04             	sub    $0x4,%eax
  800a84:	8b 00                	mov    (%eax),%eax
  800a86:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a89:	eb 1f                	jmp    800aaa <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a8b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a8f:	79 83                	jns    800a14 <vprintfmt+0x54>
				width = 0;
  800a91:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a98:	e9 77 ff ff ff       	jmp    800a14 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a9d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800aa4:	e9 6b ff ff ff       	jmp    800a14 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800aa9:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800aaa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aae:	0f 89 60 ff ff ff    	jns    800a14 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ab4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ab7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800aba:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ac1:	e9 4e ff ff ff       	jmp    800a14 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ac6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ac9:	e9 46 ff ff ff       	jmp    800a14 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ace:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad1:	83 c0 04             	add    $0x4,%eax
  800ad4:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad7:	8b 45 14             	mov    0x14(%ebp),%eax
  800ada:	83 e8 04             	sub    $0x4,%eax
  800add:	8b 00                	mov    (%eax),%eax
  800adf:	83 ec 08             	sub    $0x8,%esp
  800ae2:	ff 75 0c             	pushl  0xc(%ebp)
  800ae5:	50                   	push   %eax
  800ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae9:	ff d0                	call   *%eax
  800aeb:	83 c4 10             	add    $0x10,%esp
			break;
  800aee:	e9 9b 02 00 00       	jmp    800d8e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800af3:	8b 45 14             	mov    0x14(%ebp),%eax
  800af6:	83 c0 04             	add    $0x4,%eax
  800af9:	89 45 14             	mov    %eax,0x14(%ebp)
  800afc:	8b 45 14             	mov    0x14(%ebp),%eax
  800aff:	83 e8 04             	sub    $0x4,%eax
  800b02:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b04:	85 db                	test   %ebx,%ebx
  800b06:	79 02                	jns    800b0a <vprintfmt+0x14a>
				err = -err;
  800b08:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b0a:	83 fb 64             	cmp    $0x64,%ebx
  800b0d:	7f 0b                	jg     800b1a <vprintfmt+0x15a>
  800b0f:	8b 34 9d 80 24 80 00 	mov    0x802480(,%ebx,4),%esi
  800b16:	85 f6                	test   %esi,%esi
  800b18:	75 19                	jne    800b33 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b1a:	53                   	push   %ebx
  800b1b:	68 25 26 80 00       	push   $0x802625
  800b20:	ff 75 0c             	pushl  0xc(%ebp)
  800b23:	ff 75 08             	pushl  0x8(%ebp)
  800b26:	e8 70 02 00 00       	call   800d9b <printfmt>
  800b2b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b2e:	e9 5b 02 00 00       	jmp    800d8e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b33:	56                   	push   %esi
  800b34:	68 2e 26 80 00       	push   $0x80262e
  800b39:	ff 75 0c             	pushl  0xc(%ebp)
  800b3c:	ff 75 08             	pushl  0x8(%ebp)
  800b3f:	e8 57 02 00 00       	call   800d9b <printfmt>
  800b44:	83 c4 10             	add    $0x10,%esp
			break;
  800b47:	e9 42 02 00 00       	jmp    800d8e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b4c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4f:	83 c0 04             	add    $0x4,%eax
  800b52:	89 45 14             	mov    %eax,0x14(%ebp)
  800b55:	8b 45 14             	mov    0x14(%ebp),%eax
  800b58:	83 e8 04             	sub    $0x4,%eax
  800b5b:	8b 30                	mov    (%eax),%esi
  800b5d:	85 f6                	test   %esi,%esi
  800b5f:	75 05                	jne    800b66 <vprintfmt+0x1a6>
				p = "(null)";
  800b61:	be 31 26 80 00       	mov    $0x802631,%esi
			if (width > 0 && padc != '-')
  800b66:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b6a:	7e 6d                	jle    800bd9 <vprintfmt+0x219>
  800b6c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b70:	74 67                	je     800bd9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b75:	83 ec 08             	sub    $0x8,%esp
  800b78:	50                   	push   %eax
  800b79:	56                   	push   %esi
  800b7a:	e8 1e 03 00 00       	call   800e9d <strnlen>
  800b7f:	83 c4 10             	add    $0x10,%esp
  800b82:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b85:	eb 16                	jmp    800b9d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b87:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b8b:	83 ec 08             	sub    $0x8,%esp
  800b8e:	ff 75 0c             	pushl  0xc(%ebp)
  800b91:	50                   	push   %eax
  800b92:	8b 45 08             	mov    0x8(%ebp),%eax
  800b95:	ff d0                	call   *%eax
  800b97:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b9a:	ff 4d e4             	decl   -0x1c(%ebp)
  800b9d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ba1:	7f e4                	jg     800b87 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ba3:	eb 34                	jmp    800bd9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800ba5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ba9:	74 1c                	je     800bc7 <vprintfmt+0x207>
  800bab:	83 fb 1f             	cmp    $0x1f,%ebx
  800bae:	7e 05                	jle    800bb5 <vprintfmt+0x1f5>
  800bb0:	83 fb 7e             	cmp    $0x7e,%ebx
  800bb3:	7e 12                	jle    800bc7 <vprintfmt+0x207>
					putch('?', putdat);
  800bb5:	83 ec 08             	sub    $0x8,%esp
  800bb8:	ff 75 0c             	pushl  0xc(%ebp)
  800bbb:	6a 3f                	push   $0x3f
  800bbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc0:	ff d0                	call   *%eax
  800bc2:	83 c4 10             	add    $0x10,%esp
  800bc5:	eb 0f                	jmp    800bd6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bc7:	83 ec 08             	sub    $0x8,%esp
  800bca:	ff 75 0c             	pushl  0xc(%ebp)
  800bcd:	53                   	push   %ebx
  800bce:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd1:	ff d0                	call   *%eax
  800bd3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bd6:	ff 4d e4             	decl   -0x1c(%ebp)
  800bd9:	89 f0                	mov    %esi,%eax
  800bdb:	8d 70 01             	lea    0x1(%eax),%esi
  800bde:	8a 00                	mov    (%eax),%al
  800be0:	0f be d8             	movsbl %al,%ebx
  800be3:	85 db                	test   %ebx,%ebx
  800be5:	74 24                	je     800c0b <vprintfmt+0x24b>
  800be7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800beb:	78 b8                	js     800ba5 <vprintfmt+0x1e5>
  800bed:	ff 4d e0             	decl   -0x20(%ebp)
  800bf0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bf4:	79 af                	jns    800ba5 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bf6:	eb 13                	jmp    800c0b <vprintfmt+0x24b>
				putch(' ', putdat);
  800bf8:	83 ec 08             	sub    $0x8,%esp
  800bfb:	ff 75 0c             	pushl  0xc(%ebp)
  800bfe:	6a 20                	push   $0x20
  800c00:	8b 45 08             	mov    0x8(%ebp),%eax
  800c03:	ff d0                	call   *%eax
  800c05:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c08:	ff 4d e4             	decl   -0x1c(%ebp)
  800c0b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c0f:	7f e7                	jg     800bf8 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c11:	e9 78 01 00 00       	jmp    800d8e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c16:	83 ec 08             	sub    $0x8,%esp
  800c19:	ff 75 e8             	pushl  -0x18(%ebp)
  800c1c:	8d 45 14             	lea    0x14(%ebp),%eax
  800c1f:	50                   	push   %eax
  800c20:	e8 3c fd ff ff       	call   800961 <getint>
  800c25:	83 c4 10             	add    $0x10,%esp
  800c28:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c31:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c34:	85 d2                	test   %edx,%edx
  800c36:	79 23                	jns    800c5b <vprintfmt+0x29b>
				putch('-', putdat);
  800c38:	83 ec 08             	sub    $0x8,%esp
  800c3b:	ff 75 0c             	pushl  0xc(%ebp)
  800c3e:	6a 2d                	push   $0x2d
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	ff d0                	call   *%eax
  800c45:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c4e:	f7 d8                	neg    %eax
  800c50:	83 d2 00             	adc    $0x0,%edx
  800c53:	f7 da                	neg    %edx
  800c55:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c58:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c5b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c62:	e9 bc 00 00 00       	jmp    800d23 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c6d:	8d 45 14             	lea    0x14(%ebp),%eax
  800c70:	50                   	push   %eax
  800c71:	e8 84 fc ff ff       	call   8008fa <getuint>
  800c76:	83 c4 10             	add    $0x10,%esp
  800c79:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c7c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c7f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c86:	e9 98 00 00 00       	jmp    800d23 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c8b:	83 ec 08             	sub    $0x8,%esp
  800c8e:	ff 75 0c             	pushl  0xc(%ebp)
  800c91:	6a 58                	push   $0x58
  800c93:	8b 45 08             	mov    0x8(%ebp),%eax
  800c96:	ff d0                	call   *%eax
  800c98:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c9b:	83 ec 08             	sub    $0x8,%esp
  800c9e:	ff 75 0c             	pushl  0xc(%ebp)
  800ca1:	6a 58                	push   $0x58
  800ca3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca6:	ff d0                	call   *%eax
  800ca8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cab:	83 ec 08             	sub    $0x8,%esp
  800cae:	ff 75 0c             	pushl  0xc(%ebp)
  800cb1:	6a 58                	push   $0x58
  800cb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb6:	ff d0                	call   *%eax
  800cb8:	83 c4 10             	add    $0x10,%esp
			break;
  800cbb:	e9 ce 00 00 00       	jmp    800d8e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cc0:	83 ec 08             	sub    $0x8,%esp
  800cc3:	ff 75 0c             	pushl  0xc(%ebp)
  800cc6:	6a 30                	push   $0x30
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	ff d0                	call   *%eax
  800ccd:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cd0:	83 ec 08             	sub    $0x8,%esp
  800cd3:	ff 75 0c             	pushl  0xc(%ebp)
  800cd6:	6a 78                	push   $0x78
  800cd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdb:	ff d0                	call   *%eax
  800cdd:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800ce0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ce3:	83 c0 04             	add    $0x4,%eax
  800ce6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ce9:	8b 45 14             	mov    0x14(%ebp),%eax
  800cec:	83 e8 04             	sub    $0x4,%eax
  800cef:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800cf1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cf4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cfb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d02:	eb 1f                	jmp    800d23 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d04:	83 ec 08             	sub    $0x8,%esp
  800d07:	ff 75 e8             	pushl  -0x18(%ebp)
  800d0a:	8d 45 14             	lea    0x14(%ebp),%eax
  800d0d:	50                   	push   %eax
  800d0e:	e8 e7 fb ff ff       	call   8008fa <getuint>
  800d13:	83 c4 10             	add    $0x10,%esp
  800d16:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d19:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d1c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d23:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d27:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d2a:	83 ec 04             	sub    $0x4,%esp
  800d2d:	52                   	push   %edx
  800d2e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d31:	50                   	push   %eax
  800d32:	ff 75 f4             	pushl  -0xc(%ebp)
  800d35:	ff 75 f0             	pushl  -0x10(%ebp)
  800d38:	ff 75 0c             	pushl  0xc(%ebp)
  800d3b:	ff 75 08             	pushl  0x8(%ebp)
  800d3e:	e8 00 fb ff ff       	call   800843 <printnum>
  800d43:	83 c4 20             	add    $0x20,%esp
			break;
  800d46:	eb 46                	jmp    800d8e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d48:	83 ec 08             	sub    $0x8,%esp
  800d4b:	ff 75 0c             	pushl  0xc(%ebp)
  800d4e:	53                   	push   %ebx
  800d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d52:	ff d0                	call   *%eax
  800d54:	83 c4 10             	add    $0x10,%esp
			break;
  800d57:	eb 35                	jmp    800d8e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d59:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d60:	eb 2c                	jmp    800d8e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d62:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d69:	eb 23                	jmp    800d8e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d6b:	83 ec 08             	sub    $0x8,%esp
  800d6e:	ff 75 0c             	pushl  0xc(%ebp)
  800d71:	6a 25                	push   $0x25
  800d73:	8b 45 08             	mov    0x8(%ebp),%eax
  800d76:	ff d0                	call   *%eax
  800d78:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d7b:	ff 4d 10             	decl   0x10(%ebp)
  800d7e:	eb 03                	jmp    800d83 <vprintfmt+0x3c3>
  800d80:	ff 4d 10             	decl   0x10(%ebp)
  800d83:	8b 45 10             	mov    0x10(%ebp),%eax
  800d86:	48                   	dec    %eax
  800d87:	8a 00                	mov    (%eax),%al
  800d89:	3c 25                	cmp    $0x25,%al
  800d8b:	75 f3                	jne    800d80 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d8d:	90                   	nop
		}
	}
  800d8e:	e9 35 fc ff ff       	jmp    8009c8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d93:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d94:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d97:	5b                   	pop    %ebx
  800d98:	5e                   	pop    %esi
  800d99:	5d                   	pop    %ebp
  800d9a:	c3                   	ret    

00800d9b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d9b:	55                   	push   %ebp
  800d9c:	89 e5                	mov    %esp,%ebp
  800d9e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800da1:	8d 45 10             	lea    0x10(%ebp),%eax
  800da4:	83 c0 04             	add    $0x4,%eax
  800da7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800daa:	8b 45 10             	mov    0x10(%ebp),%eax
  800dad:	ff 75 f4             	pushl  -0xc(%ebp)
  800db0:	50                   	push   %eax
  800db1:	ff 75 0c             	pushl  0xc(%ebp)
  800db4:	ff 75 08             	pushl  0x8(%ebp)
  800db7:	e8 04 fc ff ff       	call   8009c0 <vprintfmt>
  800dbc:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800dbf:	90                   	nop
  800dc0:	c9                   	leave  
  800dc1:	c3                   	ret    

00800dc2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800dc2:	55                   	push   %ebp
  800dc3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800dc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc8:	8b 40 08             	mov    0x8(%eax),%eax
  800dcb:	8d 50 01             	lea    0x1(%eax),%edx
  800dce:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800dd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd7:	8b 10                	mov    (%eax),%edx
  800dd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddc:	8b 40 04             	mov    0x4(%eax),%eax
  800ddf:	39 c2                	cmp    %eax,%edx
  800de1:	73 12                	jae    800df5 <sprintputch+0x33>
		*b->buf++ = ch;
  800de3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de6:	8b 00                	mov    (%eax),%eax
  800de8:	8d 48 01             	lea    0x1(%eax),%ecx
  800deb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dee:	89 0a                	mov    %ecx,(%edx)
  800df0:	8b 55 08             	mov    0x8(%ebp),%edx
  800df3:	88 10                	mov    %dl,(%eax)
}
  800df5:	90                   	nop
  800df6:	5d                   	pop    %ebp
  800df7:	c3                   	ret    

00800df8 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800df8:	55                   	push   %ebp
  800df9:	89 e5                	mov    %esp,%ebp
  800dfb:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800e01:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	01 d0                	add    %edx,%eax
  800e0f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e12:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e19:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e1d:	74 06                	je     800e25 <vsnprintf+0x2d>
  800e1f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e23:	7f 07                	jg     800e2c <vsnprintf+0x34>
		return -E_INVAL;
  800e25:	b8 03 00 00 00       	mov    $0x3,%eax
  800e2a:	eb 20                	jmp    800e4c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e2c:	ff 75 14             	pushl  0x14(%ebp)
  800e2f:	ff 75 10             	pushl  0x10(%ebp)
  800e32:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e35:	50                   	push   %eax
  800e36:	68 c2 0d 80 00       	push   $0x800dc2
  800e3b:	e8 80 fb ff ff       	call   8009c0 <vprintfmt>
  800e40:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e46:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e49:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e4c:	c9                   	leave  
  800e4d:	c3                   	ret    

00800e4e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e4e:	55                   	push   %ebp
  800e4f:	89 e5                	mov    %esp,%ebp
  800e51:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e54:	8d 45 10             	lea    0x10(%ebp),%eax
  800e57:	83 c0 04             	add    $0x4,%eax
  800e5a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e5d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e60:	ff 75 f4             	pushl  -0xc(%ebp)
  800e63:	50                   	push   %eax
  800e64:	ff 75 0c             	pushl  0xc(%ebp)
  800e67:	ff 75 08             	pushl  0x8(%ebp)
  800e6a:	e8 89 ff ff ff       	call   800df8 <vsnprintf>
  800e6f:	83 c4 10             	add    $0x10,%esp
  800e72:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e75:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e78:	c9                   	leave  
  800e79:	c3                   	ret    

00800e7a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e7a:	55                   	push   %ebp
  800e7b:	89 e5                	mov    %esp,%ebp
  800e7d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e80:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e87:	eb 06                	jmp    800e8f <strlen+0x15>
		n++;
  800e89:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e8c:	ff 45 08             	incl   0x8(%ebp)
  800e8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e92:	8a 00                	mov    (%eax),%al
  800e94:	84 c0                	test   %al,%al
  800e96:	75 f1                	jne    800e89 <strlen+0xf>
		n++;
	return n;
  800e98:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e9b:	c9                   	leave  
  800e9c:	c3                   	ret    

00800e9d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e9d:	55                   	push   %ebp
  800e9e:	89 e5                	mov    %esp,%ebp
  800ea0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ea3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eaa:	eb 09                	jmp    800eb5 <strnlen+0x18>
		n++;
  800eac:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eaf:	ff 45 08             	incl   0x8(%ebp)
  800eb2:	ff 4d 0c             	decl   0xc(%ebp)
  800eb5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb9:	74 09                	je     800ec4 <strnlen+0x27>
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	84 c0                	test   %al,%al
  800ec2:	75 e8                	jne    800eac <strnlen+0xf>
		n++;
	return n;
  800ec4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ec7:	c9                   	leave  
  800ec8:	c3                   	ret    

00800ec9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ec9:	55                   	push   %ebp
  800eca:	89 e5                	mov    %esp,%ebp
  800ecc:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ed5:	90                   	nop
  800ed6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed9:	8d 50 01             	lea    0x1(%eax),%edx
  800edc:	89 55 08             	mov    %edx,0x8(%ebp)
  800edf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ee2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ee5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ee8:	8a 12                	mov    (%edx),%dl
  800eea:	88 10                	mov    %dl,(%eax)
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	84 c0                	test   %al,%al
  800ef0:	75 e4                	jne    800ed6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ef2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ef5:	c9                   	leave  
  800ef6:	c3                   	ret    

00800ef7 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ef7:	55                   	push   %ebp
  800ef8:	89 e5                	mov    %esp,%ebp
  800efa:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f0a:	eb 1f                	jmp    800f2b <strncpy+0x34>
		*dst++ = *src;
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8d 50 01             	lea    0x1(%eax),%edx
  800f12:	89 55 08             	mov    %edx,0x8(%ebp)
  800f15:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f18:	8a 12                	mov    (%edx),%dl
  800f1a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	84 c0                	test   %al,%al
  800f23:	74 03                	je     800f28 <strncpy+0x31>
			src++;
  800f25:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f28:	ff 45 fc             	incl   -0x4(%ebp)
  800f2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f2e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f31:	72 d9                	jb     800f0c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f33:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f36:	c9                   	leave  
  800f37:	c3                   	ret    

00800f38 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f38:	55                   	push   %ebp
  800f39:	89 e5                	mov    %esp,%ebp
  800f3b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f44:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f48:	74 30                	je     800f7a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f4a:	eb 16                	jmp    800f62 <strlcpy+0x2a>
			*dst++ = *src++;
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	8d 50 01             	lea    0x1(%eax),%edx
  800f52:	89 55 08             	mov    %edx,0x8(%ebp)
  800f55:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f58:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f5b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f5e:	8a 12                	mov    (%edx),%dl
  800f60:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f62:	ff 4d 10             	decl   0x10(%ebp)
  800f65:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f69:	74 09                	je     800f74 <strlcpy+0x3c>
  800f6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6e:	8a 00                	mov    (%eax),%al
  800f70:	84 c0                	test   %al,%al
  800f72:	75 d8                	jne    800f4c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f7a:	8b 55 08             	mov    0x8(%ebp),%edx
  800f7d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f80:	29 c2                	sub    %eax,%edx
  800f82:	89 d0                	mov    %edx,%eax
}
  800f84:	c9                   	leave  
  800f85:	c3                   	ret    

00800f86 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f86:	55                   	push   %ebp
  800f87:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f89:	eb 06                	jmp    800f91 <strcmp+0xb>
		p++, q++;
  800f8b:	ff 45 08             	incl   0x8(%ebp)
  800f8e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	84 c0                	test   %al,%al
  800f98:	74 0e                	je     800fa8 <strcmp+0x22>
  800f9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9d:	8a 10                	mov    (%eax),%dl
  800f9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa2:	8a 00                	mov    (%eax),%al
  800fa4:	38 c2                	cmp    %al,%dl
  800fa6:	74 e3                	je     800f8b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	8a 00                	mov    (%eax),%al
  800fad:	0f b6 d0             	movzbl %al,%edx
  800fb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb3:	8a 00                	mov    (%eax),%al
  800fb5:	0f b6 c0             	movzbl %al,%eax
  800fb8:	29 c2                	sub    %eax,%edx
  800fba:	89 d0                	mov    %edx,%eax
}
  800fbc:	5d                   	pop    %ebp
  800fbd:	c3                   	ret    

00800fbe <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fbe:	55                   	push   %ebp
  800fbf:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fc1:	eb 09                	jmp    800fcc <strncmp+0xe>
		n--, p++, q++;
  800fc3:	ff 4d 10             	decl   0x10(%ebp)
  800fc6:	ff 45 08             	incl   0x8(%ebp)
  800fc9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fcc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fd0:	74 17                	je     800fe9 <strncmp+0x2b>
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd5:	8a 00                	mov    (%eax),%al
  800fd7:	84 c0                	test   %al,%al
  800fd9:	74 0e                	je     800fe9 <strncmp+0x2b>
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fde:	8a 10                	mov    (%eax),%dl
  800fe0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe3:	8a 00                	mov    (%eax),%al
  800fe5:	38 c2                	cmp    %al,%dl
  800fe7:	74 da                	je     800fc3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fe9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fed:	75 07                	jne    800ff6 <strncmp+0x38>
		return 0;
  800fef:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff4:	eb 14                	jmp    80100a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff9:	8a 00                	mov    (%eax),%al
  800ffb:	0f b6 d0             	movzbl %al,%edx
  800ffe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801001:	8a 00                	mov    (%eax),%al
  801003:	0f b6 c0             	movzbl %al,%eax
  801006:	29 c2                	sub    %eax,%edx
  801008:	89 d0                	mov    %edx,%eax
}
  80100a:	5d                   	pop    %ebp
  80100b:	c3                   	ret    

0080100c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80100c:	55                   	push   %ebp
  80100d:	89 e5                	mov    %esp,%ebp
  80100f:	83 ec 04             	sub    $0x4,%esp
  801012:	8b 45 0c             	mov    0xc(%ebp),%eax
  801015:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801018:	eb 12                	jmp    80102c <strchr+0x20>
		if (*s == c)
  80101a:	8b 45 08             	mov    0x8(%ebp),%eax
  80101d:	8a 00                	mov    (%eax),%al
  80101f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801022:	75 05                	jne    801029 <strchr+0x1d>
			return (char *) s;
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	eb 11                	jmp    80103a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801029:	ff 45 08             	incl   0x8(%ebp)
  80102c:	8b 45 08             	mov    0x8(%ebp),%eax
  80102f:	8a 00                	mov    (%eax),%al
  801031:	84 c0                	test   %al,%al
  801033:	75 e5                	jne    80101a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801035:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80103a:	c9                   	leave  
  80103b:	c3                   	ret    

0080103c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80103c:	55                   	push   %ebp
  80103d:	89 e5                	mov    %esp,%ebp
  80103f:	83 ec 04             	sub    $0x4,%esp
  801042:	8b 45 0c             	mov    0xc(%ebp),%eax
  801045:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801048:	eb 0d                	jmp    801057 <strfind+0x1b>
		if (*s == c)
  80104a:	8b 45 08             	mov    0x8(%ebp),%eax
  80104d:	8a 00                	mov    (%eax),%al
  80104f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801052:	74 0e                	je     801062 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801054:	ff 45 08             	incl   0x8(%ebp)
  801057:	8b 45 08             	mov    0x8(%ebp),%eax
  80105a:	8a 00                	mov    (%eax),%al
  80105c:	84 c0                	test   %al,%al
  80105e:	75 ea                	jne    80104a <strfind+0xe>
  801060:	eb 01                	jmp    801063 <strfind+0x27>
		if (*s == c)
			break;
  801062:	90                   	nop
	return (char *) s;
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801066:	c9                   	leave  
  801067:	c3                   	ret    

00801068 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801068:	55                   	push   %ebp
  801069:	89 e5                	mov    %esp,%ebp
  80106b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80106e:	8b 45 08             	mov    0x8(%ebp),%eax
  801071:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801074:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801078:	76 63                	jbe    8010dd <memset+0x75>
		uint64 data_block = c;
  80107a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107d:	99                   	cltd   
  80107e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801081:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801084:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801087:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80108a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80108e:	c1 e0 08             	shl    $0x8,%eax
  801091:	09 45 f0             	or     %eax,-0x10(%ebp)
  801094:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801097:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80109a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80109d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010a1:	c1 e0 10             	shl    $0x10,%eax
  8010a4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010a7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b0:	89 c2                	mov    %eax,%edx
  8010b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8010b7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010ba:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010bd:	eb 18                	jmp    8010d7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010bf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010c2:	8d 41 08             	lea    0x8(%ecx),%eax
  8010c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ce:	89 01                	mov    %eax,(%ecx)
  8010d0:	89 51 04             	mov    %edx,0x4(%ecx)
  8010d3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010d7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010db:	77 e2                	ja     8010bf <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010dd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010e1:	74 23                	je     801106 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010e9:	eb 0e                	jmp    8010f9 <memset+0x91>
			*p8++ = (uint8)c;
  8010eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ee:	8d 50 01             	lea    0x1(%eax),%edx
  8010f1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010f7:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ff:	89 55 10             	mov    %edx,0x10(%ebp)
  801102:	85 c0                	test   %eax,%eax
  801104:	75 e5                	jne    8010eb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801106:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801109:	c9                   	leave  
  80110a:	c3                   	ret    

0080110b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80110b:	55                   	push   %ebp
  80110c:	89 e5                	mov    %esp,%ebp
  80110e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801111:	8b 45 0c             	mov    0xc(%ebp),%eax
  801114:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801117:	8b 45 08             	mov    0x8(%ebp),%eax
  80111a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80111d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801121:	76 24                	jbe    801147 <memcpy+0x3c>
		while(n >= 8){
  801123:	eb 1c                	jmp    801141 <memcpy+0x36>
			*d64 = *s64;
  801125:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801128:	8b 50 04             	mov    0x4(%eax),%edx
  80112b:	8b 00                	mov    (%eax),%eax
  80112d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801130:	89 01                	mov    %eax,(%ecx)
  801132:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801135:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801139:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80113d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801141:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801145:	77 de                	ja     801125 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801147:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80114b:	74 31                	je     80117e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80114d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801150:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801153:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801156:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801159:	eb 16                	jmp    801171 <memcpy+0x66>
			*d8++ = *s8++;
  80115b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115e:	8d 50 01             	lea    0x1(%eax),%edx
  801161:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801164:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801167:	8d 4a 01             	lea    0x1(%edx),%ecx
  80116a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80116d:	8a 12                	mov    (%edx),%dl
  80116f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801171:	8b 45 10             	mov    0x10(%ebp),%eax
  801174:	8d 50 ff             	lea    -0x1(%eax),%edx
  801177:	89 55 10             	mov    %edx,0x10(%ebp)
  80117a:	85 c0                	test   %eax,%eax
  80117c:	75 dd                	jne    80115b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801181:	c9                   	leave  
  801182:	c3                   	ret    

00801183 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801183:	55                   	push   %ebp
  801184:	89 e5                	mov    %esp,%ebp
  801186:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801189:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80118f:	8b 45 08             	mov    0x8(%ebp),%eax
  801192:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801195:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801198:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80119b:	73 50                	jae    8011ed <memmove+0x6a>
  80119d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a3:	01 d0                	add    %edx,%eax
  8011a5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011a8:	76 43                	jbe    8011ed <memmove+0x6a>
		s += n;
  8011aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ad:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b3:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011b6:	eb 10                	jmp    8011c8 <memmove+0x45>
			*--d = *--s;
  8011b8:	ff 4d f8             	decl   -0x8(%ebp)
  8011bb:	ff 4d fc             	decl   -0x4(%ebp)
  8011be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c1:	8a 10                	mov    (%eax),%dl
  8011c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011ce:	89 55 10             	mov    %edx,0x10(%ebp)
  8011d1:	85 c0                	test   %eax,%eax
  8011d3:	75 e3                	jne    8011b8 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011d5:	eb 23                	jmp    8011fa <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011da:	8d 50 01             	lea    0x1(%eax),%edx
  8011dd:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011e0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011e3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011e6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011e9:	8a 12                	mov    (%edx),%dl
  8011eb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011f3:	89 55 10             	mov    %edx,0x10(%ebp)
  8011f6:	85 c0                	test   %eax,%eax
  8011f8:	75 dd                	jne    8011d7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011fa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011fd:	c9                   	leave  
  8011fe:	c3                   	ret    

008011ff <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8011ff:	55                   	push   %ebp
  801200:	89 e5                	mov    %esp,%ebp
  801202:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801205:	8b 45 08             	mov    0x8(%ebp),%eax
  801208:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80120b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801211:	eb 2a                	jmp    80123d <memcmp+0x3e>
		if (*s1 != *s2)
  801213:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801216:	8a 10                	mov    (%eax),%dl
  801218:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121b:	8a 00                	mov    (%eax),%al
  80121d:	38 c2                	cmp    %al,%dl
  80121f:	74 16                	je     801237 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801221:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801224:	8a 00                	mov    (%eax),%al
  801226:	0f b6 d0             	movzbl %al,%edx
  801229:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122c:	8a 00                	mov    (%eax),%al
  80122e:	0f b6 c0             	movzbl %al,%eax
  801231:	29 c2                	sub    %eax,%edx
  801233:	89 d0                	mov    %edx,%eax
  801235:	eb 18                	jmp    80124f <memcmp+0x50>
		s1++, s2++;
  801237:	ff 45 fc             	incl   -0x4(%ebp)
  80123a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80123d:	8b 45 10             	mov    0x10(%ebp),%eax
  801240:	8d 50 ff             	lea    -0x1(%eax),%edx
  801243:	89 55 10             	mov    %edx,0x10(%ebp)
  801246:	85 c0                	test   %eax,%eax
  801248:	75 c9                	jne    801213 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80124a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80124f:	c9                   	leave  
  801250:	c3                   	ret    

00801251 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801251:	55                   	push   %ebp
  801252:	89 e5                	mov    %esp,%ebp
  801254:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801257:	8b 55 08             	mov    0x8(%ebp),%edx
  80125a:	8b 45 10             	mov    0x10(%ebp),%eax
  80125d:	01 d0                	add    %edx,%eax
  80125f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801262:	eb 15                	jmp    801279 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801264:	8b 45 08             	mov    0x8(%ebp),%eax
  801267:	8a 00                	mov    (%eax),%al
  801269:	0f b6 d0             	movzbl %al,%edx
  80126c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126f:	0f b6 c0             	movzbl %al,%eax
  801272:	39 c2                	cmp    %eax,%edx
  801274:	74 0d                	je     801283 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801276:	ff 45 08             	incl   0x8(%ebp)
  801279:	8b 45 08             	mov    0x8(%ebp),%eax
  80127c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80127f:	72 e3                	jb     801264 <memfind+0x13>
  801281:	eb 01                	jmp    801284 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801283:	90                   	nop
	return (void *) s;
  801284:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801287:	c9                   	leave  
  801288:	c3                   	ret    

00801289 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801289:	55                   	push   %ebp
  80128a:	89 e5                	mov    %esp,%ebp
  80128c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80128f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801296:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80129d:	eb 03                	jmp    8012a2 <strtol+0x19>
		s++;
  80129f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a5:	8a 00                	mov    (%eax),%al
  8012a7:	3c 20                	cmp    $0x20,%al
  8012a9:	74 f4                	je     80129f <strtol+0x16>
  8012ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ae:	8a 00                	mov    (%eax),%al
  8012b0:	3c 09                	cmp    $0x9,%al
  8012b2:	74 eb                	je     80129f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b7:	8a 00                	mov    (%eax),%al
  8012b9:	3c 2b                	cmp    $0x2b,%al
  8012bb:	75 05                	jne    8012c2 <strtol+0x39>
		s++;
  8012bd:	ff 45 08             	incl   0x8(%ebp)
  8012c0:	eb 13                	jmp    8012d5 <strtol+0x4c>
	else if (*s == '-')
  8012c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c5:	8a 00                	mov    (%eax),%al
  8012c7:	3c 2d                	cmp    $0x2d,%al
  8012c9:	75 0a                	jne    8012d5 <strtol+0x4c>
		s++, neg = 1;
  8012cb:	ff 45 08             	incl   0x8(%ebp)
  8012ce:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012d5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012d9:	74 06                	je     8012e1 <strtol+0x58>
  8012db:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012df:	75 20                	jne    801301 <strtol+0x78>
  8012e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e4:	8a 00                	mov    (%eax),%al
  8012e6:	3c 30                	cmp    $0x30,%al
  8012e8:	75 17                	jne    801301 <strtol+0x78>
  8012ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ed:	40                   	inc    %eax
  8012ee:	8a 00                	mov    (%eax),%al
  8012f0:	3c 78                	cmp    $0x78,%al
  8012f2:	75 0d                	jne    801301 <strtol+0x78>
		s += 2, base = 16;
  8012f4:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012f8:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8012ff:	eb 28                	jmp    801329 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801301:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801305:	75 15                	jne    80131c <strtol+0x93>
  801307:	8b 45 08             	mov    0x8(%ebp),%eax
  80130a:	8a 00                	mov    (%eax),%al
  80130c:	3c 30                	cmp    $0x30,%al
  80130e:	75 0c                	jne    80131c <strtol+0x93>
		s++, base = 8;
  801310:	ff 45 08             	incl   0x8(%ebp)
  801313:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80131a:	eb 0d                	jmp    801329 <strtol+0xa0>
	else if (base == 0)
  80131c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801320:	75 07                	jne    801329 <strtol+0xa0>
		base = 10;
  801322:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801329:	8b 45 08             	mov    0x8(%ebp),%eax
  80132c:	8a 00                	mov    (%eax),%al
  80132e:	3c 2f                	cmp    $0x2f,%al
  801330:	7e 19                	jle    80134b <strtol+0xc2>
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	8a 00                	mov    (%eax),%al
  801337:	3c 39                	cmp    $0x39,%al
  801339:	7f 10                	jg     80134b <strtol+0xc2>
			dig = *s - '0';
  80133b:	8b 45 08             	mov    0x8(%ebp),%eax
  80133e:	8a 00                	mov    (%eax),%al
  801340:	0f be c0             	movsbl %al,%eax
  801343:	83 e8 30             	sub    $0x30,%eax
  801346:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801349:	eb 42                	jmp    80138d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80134b:	8b 45 08             	mov    0x8(%ebp),%eax
  80134e:	8a 00                	mov    (%eax),%al
  801350:	3c 60                	cmp    $0x60,%al
  801352:	7e 19                	jle    80136d <strtol+0xe4>
  801354:	8b 45 08             	mov    0x8(%ebp),%eax
  801357:	8a 00                	mov    (%eax),%al
  801359:	3c 7a                	cmp    $0x7a,%al
  80135b:	7f 10                	jg     80136d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80135d:	8b 45 08             	mov    0x8(%ebp),%eax
  801360:	8a 00                	mov    (%eax),%al
  801362:	0f be c0             	movsbl %al,%eax
  801365:	83 e8 57             	sub    $0x57,%eax
  801368:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80136b:	eb 20                	jmp    80138d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80136d:	8b 45 08             	mov    0x8(%ebp),%eax
  801370:	8a 00                	mov    (%eax),%al
  801372:	3c 40                	cmp    $0x40,%al
  801374:	7e 39                	jle    8013af <strtol+0x126>
  801376:	8b 45 08             	mov    0x8(%ebp),%eax
  801379:	8a 00                	mov    (%eax),%al
  80137b:	3c 5a                	cmp    $0x5a,%al
  80137d:	7f 30                	jg     8013af <strtol+0x126>
			dig = *s - 'A' + 10;
  80137f:	8b 45 08             	mov    0x8(%ebp),%eax
  801382:	8a 00                	mov    (%eax),%al
  801384:	0f be c0             	movsbl %al,%eax
  801387:	83 e8 37             	sub    $0x37,%eax
  80138a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80138d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801390:	3b 45 10             	cmp    0x10(%ebp),%eax
  801393:	7d 19                	jge    8013ae <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801395:	ff 45 08             	incl   0x8(%ebp)
  801398:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80139b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80139f:	89 c2                	mov    %eax,%edx
  8013a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013a4:	01 d0                	add    %edx,%eax
  8013a6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013a9:	e9 7b ff ff ff       	jmp    801329 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013ae:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013af:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013b3:	74 08                	je     8013bd <strtol+0x134>
		*endptr = (char *) s;
  8013b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8013bb:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013bd:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013c1:	74 07                	je     8013ca <strtol+0x141>
  8013c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c6:	f7 d8                	neg    %eax
  8013c8:	eb 03                	jmp    8013cd <strtol+0x144>
  8013ca:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013cd:	c9                   	leave  
  8013ce:	c3                   	ret    

008013cf <ltostr>:

void
ltostr(long value, char *str)
{
  8013cf:	55                   	push   %ebp
  8013d0:	89 e5                	mov    %esp,%ebp
  8013d2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013d5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013dc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013e3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013e7:	79 13                	jns    8013fc <ltostr+0x2d>
	{
		neg = 1;
  8013e9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f3:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013f6:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013f9:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801404:	99                   	cltd   
  801405:	f7 f9                	idiv   %ecx
  801407:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80140a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80140d:	8d 50 01             	lea    0x1(%eax),%edx
  801410:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801413:	89 c2                	mov    %eax,%edx
  801415:	8b 45 0c             	mov    0xc(%ebp),%eax
  801418:	01 d0                	add    %edx,%eax
  80141a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80141d:	83 c2 30             	add    $0x30,%edx
  801420:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801422:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801425:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80142a:	f7 e9                	imul   %ecx
  80142c:	c1 fa 02             	sar    $0x2,%edx
  80142f:	89 c8                	mov    %ecx,%eax
  801431:	c1 f8 1f             	sar    $0x1f,%eax
  801434:	29 c2                	sub    %eax,%edx
  801436:	89 d0                	mov    %edx,%eax
  801438:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80143b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80143f:	75 bb                	jne    8013fc <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801441:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801448:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80144b:	48                   	dec    %eax
  80144c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80144f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801453:	74 3d                	je     801492 <ltostr+0xc3>
		start = 1 ;
  801455:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80145c:	eb 34                	jmp    801492 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80145e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801461:	8b 45 0c             	mov    0xc(%ebp),%eax
  801464:	01 d0                	add    %edx,%eax
  801466:	8a 00                	mov    (%eax),%al
  801468:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80146b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80146e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801471:	01 c2                	add    %eax,%edx
  801473:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801476:	8b 45 0c             	mov    0xc(%ebp),%eax
  801479:	01 c8                	add    %ecx,%eax
  80147b:	8a 00                	mov    (%eax),%al
  80147d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80147f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801482:	8b 45 0c             	mov    0xc(%ebp),%eax
  801485:	01 c2                	add    %eax,%edx
  801487:	8a 45 eb             	mov    -0x15(%ebp),%al
  80148a:	88 02                	mov    %al,(%edx)
		start++ ;
  80148c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80148f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801492:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801495:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801498:	7c c4                	jl     80145e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80149a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80149d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a0:	01 d0                	add    %edx,%eax
  8014a2:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014a5:	90                   	nop
  8014a6:	c9                   	leave  
  8014a7:	c3                   	ret    

008014a8 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014a8:	55                   	push   %ebp
  8014a9:	89 e5                	mov    %esp,%ebp
  8014ab:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014ae:	ff 75 08             	pushl  0x8(%ebp)
  8014b1:	e8 c4 f9 ff ff       	call   800e7a <strlen>
  8014b6:	83 c4 04             	add    $0x4,%esp
  8014b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014bc:	ff 75 0c             	pushl  0xc(%ebp)
  8014bf:	e8 b6 f9 ff ff       	call   800e7a <strlen>
  8014c4:	83 c4 04             	add    $0x4,%esp
  8014c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014ca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014d1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014d8:	eb 17                	jmp    8014f1 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e0:	01 c2                	add    %eax,%edx
  8014e2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e8:	01 c8                	add    %ecx,%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014ee:	ff 45 fc             	incl   -0x4(%ebp)
  8014f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014f4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014f7:	7c e1                	jl     8014da <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014f9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801500:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801507:	eb 1f                	jmp    801528 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801509:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150c:	8d 50 01             	lea    0x1(%eax),%edx
  80150f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801512:	89 c2                	mov    %eax,%edx
  801514:	8b 45 10             	mov    0x10(%ebp),%eax
  801517:	01 c2                	add    %eax,%edx
  801519:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80151c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151f:	01 c8                	add    %ecx,%eax
  801521:	8a 00                	mov    (%eax),%al
  801523:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801525:	ff 45 f8             	incl   -0x8(%ebp)
  801528:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80152b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80152e:	7c d9                	jl     801509 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801530:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801533:	8b 45 10             	mov    0x10(%ebp),%eax
  801536:	01 d0                	add    %edx,%eax
  801538:	c6 00 00             	movb   $0x0,(%eax)
}
  80153b:	90                   	nop
  80153c:	c9                   	leave  
  80153d:	c3                   	ret    

0080153e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80153e:	55                   	push   %ebp
  80153f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801541:	8b 45 14             	mov    0x14(%ebp),%eax
  801544:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80154a:	8b 45 14             	mov    0x14(%ebp),%eax
  80154d:	8b 00                	mov    (%eax),%eax
  80154f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801556:	8b 45 10             	mov    0x10(%ebp),%eax
  801559:	01 d0                	add    %edx,%eax
  80155b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801561:	eb 0c                	jmp    80156f <strsplit+0x31>
			*string++ = 0;
  801563:	8b 45 08             	mov    0x8(%ebp),%eax
  801566:	8d 50 01             	lea    0x1(%eax),%edx
  801569:	89 55 08             	mov    %edx,0x8(%ebp)
  80156c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
  801572:	8a 00                	mov    (%eax),%al
  801574:	84 c0                	test   %al,%al
  801576:	74 18                	je     801590 <strsplit+0x52>
  801578:	8b 45 08             	mov    0x8(%ebp),%eax
  80157b:	8a 00                	mov    (%eax),%al
  80157d:	0f be c0             	movsbl %al,%eax
  801580:	50                   	push   %eax
  801581:	ff 75 0c             	pushl  0xc(%ebp)
  801584:	e8 83 fa ff ff       	call   80100c <strchr>
  801589:	83 c4 08             	add    $0x8,%esp
  80158c:	85 c0                	test   %eax,%eax
  80158e:	75 d3                	jne    801563 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	8a 00                	mov    (%eax),%al
  801595:	84 c0                	test   %al,%al
  801597:	74 5a                	je     8015f3 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801599:	8b 45 14             	mov    0x14(%ebp),%eax
  80159c:	8b 00                	mov    (%eax),%eax
  80159e:	83 f8 0f             	cmp    $0xf,%eax
  8015a1:	75 07                	jne    8015aa <strsplit+0x6c>
		{
			return 0;
  8015a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8015a8:	eb 66                	jmp    801610 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8015ad:	8b 00                	mov    (%eax),%eax
  8015af:	8d 48 01             	lea    0x1(%eax),%ecx
  8015b2:	8b 55 14             	mov    0x14(%ebp),%edx
  8015b5:	89 0a                	mov    %ecx,(%edx)
  8015b7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015be:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c1:	01 c2                	add    %eax,%edx
  8015c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015c8:	eb 03                	jmp    8015cd <strsplit+0x8f>
			string++;
  8015ca:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d0:	8a 00                	mov    (%eax),%al
  8015d2:	84 c0                	test   %al,%al
  8015d4:	74 8b                	je     801561 <strsplit+0x23>
  8015d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d9:	8a 00                	mov    (%eax),%al
  8015db:	0f be c0             	movsbl %al,%eax
  8015de:	50                   	push   %eax
  8015df:	ff 75 0c             	pushl  0xc(%ebp)
  8015e2:	e8 25 fa ff ff       	call   80100c <strchr>
  8015e7:	83 c4 08             	add    $0x8,%esp
  8015ea:	85 c0                	test   %eax,%eax
  8015ec:	74 dc                	je     8015ca <strsplit+0x8c>
			string++;
	}
  8015ee:	e9 6e ff ff ff       	jmp    801561 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015f3:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f7:	8b 00                	mov    (%eax),%eax
  8015f9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801600:	8b 45 10             	mov    0x10(%ebp),%eax
  801603:	01 d0                	add    %edx,%eax
  801605:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80160b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801610:	c9                   	leave  
  801611:	c3                   	ret    

00801612 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801612:	55                   	push   %ebp
  801613:	89 e5                	mov    %esp,%ebp
  801615:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
  80161b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80161e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801625:	eb 4a                	jmp    801671 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801627:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80162a:	8b 45 08             	mov    0x8(%ebp),%eax
  80162d:	01 c2                	add    %eax,%edx
  80162f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801632:	8b 45 0c             	mov    0xc(%ebp),%eax
  801635:	01 c8                	add    %ecx,%eax
  801637:	8a 00                	mov    (%eax),%al
  801639:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80163b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80163e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801641:	01 d0                	add    %edx,%eax
  801643:	8a 00                	mov    (%eax),%al
  801645:	3c 40                	cmp    $0x40,%al
  801647:	7e 25                	jle    80166e <str2lower+0x5c>
  801649:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80164c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80164f:	01 d0                	add    %edx,%eax
  801651:	8a 00                	mov    (%eax),%al
  801653:	3c 5a                	cmp    $0x5a,%al
  801655:	7f 17                	jg     80166e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801657:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165a:	8b 45 08             	mov    0x8(%ebp),%eax
  80165d:	01 d0                	add    %edx,%eax
  80165f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801662:	8b 55 08             	mov    0x8(%ebp),%edx
  801665:	01 ca                	add    %ecx,%edx
  801667:	8a 12                	mov    (%edx),%dl
  801669:	83 c2 20             	add    $0x20,%edx
  80166c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80166e:	ff 45 fc             	incl   -0x4(%ebp)
  801671:	ff 75 0c             	pushl  0xc(%ebp)
  801674:	e8 01 f8 ff ff       	call   800e7a <strlen>
  801679:	83 c4 04             	add    $0x4,%esp
  80167c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80167f:	7f a6                	jg     801627 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801681:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801684:	c9                   	leave  
  801685:	c3                   	ret    

00801686 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801686:	55                   	push   %ebp
  801687:	89 e5                	mov    %esp,%ebp
  801689:	57                   	push   %edi
  80168a:	56                   	push   %esi
  80168b:	53                   	push   %ebx
  80168c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80168f:	8b 45 08             	mov    0x8(%ebp),%eax
  801692:	8b 55 0c             	mov    0xc(%ebp),%edx
  801695:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801698:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80169b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80169e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016a1:	cd 30                	int    $0x30
  8016a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016a9:	83 c4 10             	add    $0x10,%esp
  8016ac:	5b                   	pop    %ebx
  8016ad:	5e                   	pop    %esi
  8016ae:	5f                   	pop    %edi
  8016af:	5d                   	pop    %ebp
  8016b0:	c3                   	ret    

008016b1 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016b1:	55                   	push   %ebp
  8016b2:	89 e5                	mov    %esp,%ebp
  8016b4:	83 ec 04             	sub    $0x4,%esp
  8016b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ba:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016bd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016c0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c7:	6a 00                	push   $0x0
  8016c9:	51                   	push   %ecx
  8016ca:	52                   	push   %edx
  8016cb:	ff 75 0c             	pushl  0xc(%ebp)
  8016ce:	50                   	push   %eax
  8016cf:	6a 00                	push   $0x0
  8016d1:	e8 b0 ff ff ff       	call   801686 <syscall>
  8016d6:	83 c4 18             	add    $0x18,%esp
}
  8016d9:	90                   	nop
  8016da:	c9                   	leave  
  8016db:	c3                   	ret    

008016dc <sys_cgetc>:

int
sys_cgetc(void)
{
  8016dc:	55                   	push   %ebp
  8016dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 02                	push   $0x2
  8016eb:	e8 96 ff ff ff       	call   801686 <syscall>
  8016f0:	83 c4 18             	add    $0x18,%esp
}
  8016f3:	c9                   	leave  
  8016f4:	c3                   	ret    

008016f5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8016f5:	55                   	push   %ebp
  8016f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8016f8:	6a 00                	push   $0x0
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 03                	push   $0x3
  801704:	e8 7d ff ff ff       	call   801686 <syscall>
  801709:	83 c4 18             	add    $0x18,%esp
}
  80170c:	90                   	nop
  80170d:	c9                   	leave  
  80170e:	c3                   	ret    

0080170f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80170f:	55                   	push   %ebp
  801710:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 04                	push   $0x4
  80171e:	e8 63 ff ff ff       	call   801686 <syscall>
  801723:	83 c4 18             	add    $0x18,%esp
}
  801726:	90                   	nop
  801727:	c9                   	leave  
  801728:	c3                   	ret    

00801729 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801729:	55                   	push   %ebp
  80172a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80172c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172f:	8b 45 08             	mov    0x8(%ebp),%eax
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	52                   	push   %edx
  801739:	50                   	push   %eax
  80173a:	6a 08                	push   $0x8
  80173c:	e8 45 ff ff ff       	call   801686 <syscall>
  801741:	83 c4 18             	add    $0x18,%esp
}
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
  801749:	56                   	push   %esi
  80174a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80174b:	8b 75 18             	mov    0x18(%ebp),%esi
  80174e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801751:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801754:	8b 55 0c             	mov    0xc(%ebp),%edx
  801757:	8b 45 08             	mov    0x8(%ebp),%eax
  80175a:	56                   	push   %esi
  80175b:	53                   	push   %ebx
  80175c:	51                   	push   %ecx
  80175d:	52                   	push   %edx
  80175e:	50                   	push   %eax
  80175f:	6a 09                	push   $0x9
  801761:	e8 20 ff ff ff       	call   801686 <syscall>
  801766:	83 c4 18             	add    $0x18,%esp
}
  801769:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80176c:	5b                   	pop    %ebx
  80176d:	5e                   	pop    %esi
  80176e:	5d                   	pop    %ebp
  80176f:	c3                   	ret    

00801770 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801770:	55                   	push   %ebp
  801771:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801773:	6a 00                	push   $0x0
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	ff 75 08             	pushl  0x8(%ebp)
  80177e:	6a 0a                	push   $0xa
  801780:	e8 01 ff ff ff       	call   801686 <syscall>
  801785:	83 c4 18             	add    $0x18,%esp
}
  801788:	c9                   	leave  
  801789:	c3                   	ret    

0080178a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80178a:	55                   	push   %ebp
  80178b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	6a 00                	push   $0x0
  801793:	ff 75 0c             	pushl  0xc(%ebp)
  801796:	ff 75 08             	pushl  0x8(%ebp)
  801799:	6a 0b                	push   $0xb
  80179b:	e8 e6 fe ff ff       	call   801686 <syscall>
  8017a0:	83 c4 18             	add    $0x18,%esp
}
  8017a3:	c9                   	leave  
  8017a4:	c3                   	ret    

008017a5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017a5:	55                   	push   %ebp
  8017a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 00                	push   $0x0
  8017b0:	6a 00                	push   $0x0
  8017b2:	6a 0c                	push   $0xc
  8017b4:	e8 cd fe ff ff       	call   801686 <syscall>
  8017b9:	83 c4 18             	add    $0x18,%esp
}
  8017bc:	c9                   	leave  
  8017bd:	c3                   	ret    

008017be <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017be:	55                   	push   %ebp
  8017bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	6a 0d                	push   $0xd
  8017cd:	e8 b4 fe ff ff       	call   801686 <syscall>
  8017d2:	83 c4 18             	add    $0x18,%esp
}
  8017d5:	c9                   	leave  
  8017d6:	c3                   	ret    

008017d7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017d7:	55                   	push   %ebp
  8017d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 0e                	push   $0xe
  8017e6:	e8 9b fe ff ff       	call   801686 <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
}
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 0f                	push   $0xf
  8017ff:	e8 82 fe ff ff       	call   801686 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	c9                   	leave  
  801808:	c3                   	ret    

00801809 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	ff 75 08             	pushl  0x8(%ebp)
  801817:	6a 10                	push   $0x10
  801819:	e8 68 fe ff ff       	call   801686 <syscall>
  80181e:	83 c4 18             	add    $0x18,%esp
}
  801821:	c9                   	leave  
  801822:	c3                   	ret    

00801823 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801823:	55                   	push   %ebp
  801824:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 11                	push   $0x11
  801832:	e8 4f fe ff ff       	call   801686 <syscall>
  801837:	83 c4 18             	add    $0x18,%esp
}
  80183a:	90                   	nop
  80183b:	c9                   	leave  
  80183c:	c3                   	ret    

0080183d <sys_cputc>:

void
sys_cputc(const char c)
{
  80183d:	55                   	push   %ebp
  80183e:	89 e5                	mov    %esp,%ebp
  801840:	83 ec 04             	sub    $0x4,%esp
  801843:	8b 45 08             	mov    0x8(%ebp),%eax
  801846:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801849:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	6a 00                	push   $0x0
  801853:	6a 00                	push   $0x0
  801855:	50                   	push   %eax
  801856:	6a 01                	push   $0x1
  801858:	e8 29 fe ff ff       	call   801686 <syscall>
  80185d:	83 c4 18             	add    $0x18,%esp
}
  801860:	90                   	nop
  801861:	c9                   	leave  
  801862:	c3                   	ret    

00801863 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801863:	55                   	push   %ebp
  801864:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	6a 14                	push   $0x14
  801872:	e8 0f fe ff ff       	call   801686 <syscall>
  801877:	83 c4 18             	add    $0x18,%esp
}
  80187a:	90                   	nop
  80187b:	c9                   	leave  
  80187c:	c3                   	ret    

0080187d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80187d:	55                   	push   %ebp
  80187e:	89 e5                	mov    %esp,%ebp
  801880:	83 ec 04             	sub    $0x4,%esp
  801883:	8b 45 10             	mov    0x10(%ebp),%eax
  801886:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801889:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80188c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801890:	8b 45 08             	mov    0x8(%ebp),%eax
  801893:	6a 00                	push   $0x0
  801895:	51                   	push   %ecx
  801896:	52                   	push   %edx
  801897:	ff 75 0c             	pushl  0xc(%ebp)
  80189a:	50                   	push   %eax
  80189b:	6a 15                	push   $0x15
  80189d:	e8 e4 fd ff ff       	call   801686 <syscall>
  8018a2:	83 c4 18             	add    $0x18,%esp
}
  8018a5:	c9                   	leave  
  8018a6:	c3                   	ret    

008018a7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018a7:	55                   	push   %ebp
  8018a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018aa:	8b 55 10             	mov    0x10(%ebp),%edx
  8018ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b0:	6a 00                	push   $0x0
  8018b2:	6a 00                	push   $0x0
  8018b4:	52                   	push   %edx
  8018b5:	50                   	push   %eax
  8018b6:	ff 75 08             	pushl  0x8(%ebp)
  8018b9:	6a 16                	push   $0x16
  8018bb:	e8 c6 fd ff ff       	call   801686 <syscall>
  8018c0:	83 c4 18             	add    $0x18,%esp
}
  8018c3:	c9                   	leave  
  8018c4:	c3                   	ret    

008018c5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018c5:	55                   	push   %ebp
  8018c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	6a 00                	push   $0x0
  8018d4:	52                   	push   %edx
  8018d5:	50                   	push   %eax
  8018d6:	6a 17                	push   $0x17
  8018d8:	e8 a9 fd ff ff       	call   801686 <syscall>
  8018dd:	83 c4 18             	add    $0x18,%esp
}
  8018e0:	c9                   	leave  
  8018e1:	c3                   	ret    

008018e2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018e2:	55                   	push   %ebp
  8018e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	52                   	push   %edx
  8018f2:	50                   	push   %eax
  8018f3:	6a 18                	push   $0x18
  8018f5:	e8 8c fd ff ff       	call   801686 <syscall>
  8018fa:	83 c4 18             	add    $0x18,%esp
}
  8018fd:	c9                   	leave  
  8018fe:	c3                   	ret    

008018ff <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8018ff:	55                   	push   %ebp
  801900:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801902:	8b 45 08             	mov    0x8(%ebp),%eax
  801905:	6a 00                	push   $0x0
  801907:	ff 75 14             	pushl  0x14(%ebp)
  80190a:	ff 75 10             	pushl  0x10(%ebp)
  80190d:	ff 75 0c             	pushl  0xc(%ebp)
  801910:	50                   	push   %eax
  801911:	6a 19                	push   $0x19
  801913:	e8 6e fd ff ff       	call   801686 <syscall>
  801918:	83 c4 18             	add    $0x18,%esp
}
  80191b:	c9                   	leave  
  80191c:	c3                   	ret    

0080191d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80191d:	55                   	push   %ebp
  80191e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801920:	8b 45 08             	mov    0x8(%ebp),%eax
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	50                   	push   %eax
  80192c:	6a 1a                	push   $0x1a
  80192e:	e8 53 fd ff ff       	call   801686 <syscall>
  801933:	83 c4 18             	add    $0x18,%esp
}
  801936:	90                   	nop
  801937:	c9                   	leave  
  801938:	c3                   	ret    

00801939 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801939:	55                   	push   %ebp
  80193a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80193c:	8b 45 08             	mov    0x8(%ebp),%eax
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 00                	push   $0x0
  801945:	6a 00                	push   $0x0
  801947:	50                   	push   %eax
  801948:	6a 1b                	push   $0x1b
  80194a:	e8 37 fd ff ff       	call   801686 <syscall>
  80194f:	83 c4 18             	add    $0x18,%esp
}
  801952:	c9                   	leave  
  801953:	c3                   	ret    

00801954 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801954:	55                   	push   %ebp
  801955:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	6a 05                	push   $0x5
  801963:	e8 1e fd ff ff       	call   801686 <syscall>
  801968:	83 c4 18             	add    $0x18,%esp
}
  80196b:	c9                   	leave  
  80196c:	c3                   	ret    

0080196d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80196d:	55                   	push   %ebp
  80196e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 06                	push   $0x6
  80197c:	e8 05 fd ff ff       	call   801686 <syscall>
  801981:	83 c4 18             	add    $0x18,%esp
}
  801984:	c9                   	leave  
  801985:	c3                   	ret    

00801986 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801986:	55                   	push   %ebp
  801987:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 07                	push   $0x7
  801995:	e8 ec fc ff ff       	call   801686 <syscall>
  80199a:	83 c4 18             	add    $0x18,%esp
}
  80199d:	c9                   	leave  
  80199e:	c3                   	ret    

0080199f <sys_exit_env>:


void sys_exit_env(void)
{
  80199f:	55                   	push   %ebp
  8019a0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 1c                	push   $0x1c
  8019ae:	e8 d3 fc ff ff       	call   801686 <syscall>
  8019b3:	83 c4 18             	add    $0x18,%esp
}
  8019b6:	90                   	nop
  8019b7:	c9                   	leave  
  8019b8:	c3                   	ret    

008019b9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019b9:	55                   	push   %ebp
  8019ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019bc:	6a 00                	push   $0x0
  8019be:	6a 00                	push   $0x0
  8019c0:	ff 75 10             	pushl  0x10(%ebp)
  8019c3:	ff 75 0c             	pushl  0xc(%ebp)
  8019c6:	ff 75 08             	pushl  0x8(%ebp)
  8019c9:	6a 13                	push   $0x13
  8019cb:	e8 b6 fc ff ff       	call   801686 <syscall>
  8019d0:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d3:	90                   	nop
}
  8019d4:	c9                   	leave  
  8019d5:	c3                   	ret    

008019d6 <sys_rcr2>:
uint32 sys_rcr2()
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019d9:	6a 00                	push   $0x0
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 1e                	push   $0x1e
  8019e5:	e8 9c fc ff ff       	call   801686 <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
}
  8019ed:	c9                   	leave  
  8019ee:	c3                   	ret    

008019ef <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8019ef:	55                   	push   %ebp
  8019f0:	89 e5                	mov    %esp,%ebp
  8019f2:	83 ec 04             	sub    $0x4,%esp
  8019f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8019fb:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8019ff:	6a 00                	push   $0x0
  801a01:	6a 00                	push   $0x0
  801a03:	6a 00                	push   $0x0
  801a05:	6a 00                	push   $0x0
  801a07:	50                   	push   %eax
  801a08:	6a 1f                	push   $0x1f
  801a0a:	e8 77 fc ff ff       	call   801686 <syscall>
  801a0f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a12:	90                   	nop
}
  801a13:	c9                   	leave  
  801a14:	c3                   	ret    

00801a15 <rsttst>:
void rsttst()
{
  801a15:	55                   	push   %ebp
  801a16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	6a 21                	push   $0x21
  801a24:	e8 5d fc ff ff       	call   801686 <syscall>
  801a29:	83 c4 18             	add    $0x18,%esp
	return ;
  801a2c:	90                   	nop
}
  801a2d:	c9                   	leave  
  801a2e:	c3                   	ret    

00801a2f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a2f:	55                   	push   %ebp
  801a30:	89 e5                	mov    %esp,%ebp
  801a32:	83 ec 04             	sub    $0x4,%esp
  801a35:	8b 45 14             	mov    0x14(%ebp),%eax
  801a38:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a3b:	8b 55 18             	mov    0x18(%ebp),%edx
  801a3e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a42:	52                   	push   %edx
  801a43:	50                   	push   %eax
  801a44:	ff 75 10             	pushl  0x10(%ebp)
  801a47:	ff 75 0c             	pushl  0xc(%ebp)
  801a4a:	ff 75 08             	pushl  0x8(%ebp)
  801a4d:	6a 20                	push   $0x20
  801a4f:	e8 32 fc ff ff       	call   801686 <syscall>
  801a54:	83 c4 18             	add    $0x18,%esp
	return ;
  801a57:	90                   	nop
}
  801a58:	c9                   	leave  
  801a59:	c3                   	ret    

00801a5a <chktst>:
void chktst(uint32 n)
{
  801a5a:	55                   	push   %ebp
  801a5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	ff 75 08             	pushl  0x8(%ebp)
  801a68:	6a 22                	push   $0x22
  801a6a:	e8 17 fc ff ff       	call   801686 <syscall>
  801a6f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a72:	90                   	nop
}
  801a73:	c9                   	leave  
  801a74:	c3                   	ret    

00801a75 <inctst>:

void inctst()
{
  801a75:	55                   	push   %ebp
  801a76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a78:	6a 00                	push   $0x0
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	6a 23                	push   $0x23
  801a84:	e8 fd fb ff ff       	call   801686 <syscall>
  801a89:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8c:	90                   	nop
}
  801a8d:	c9                   	leave  
  801a8e:	c3                   	ret    

00801a8f <gettst>:
uint32 gettst()
{
  801a8f:	55                   	push   %ebp
  801a90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a92:	6a 00                	push   $0x0
  801a94:	6a 00                	push   $0x0
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 24                	push   $0x24
  801a9e:	e8 e3 fb ff ff       	call   801686 <syscall>
  801aa3:	83 c4 18             	add    $0x18,%esp
}
  801aa6:	c9                   	leave  
  801aa7:	c3                   	ret    

00801aa8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801aa8:	55                   	push   %ebp
  801aa9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801aab:	6a 00                	push   $0x0
  801aad:	6a 00                	push   $0x0
  801aaf:	6a 00                	push   $0x0
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 25                	push   $0x25
  801ab7:	e8 ca fb ff ff       	call   801686 <syscall>
  801abc:	83 c4 18             	add    $0x18,%esp
  801abf:	a3 b8 f0 98 00       	mov    %eax,0x98f0b8
	return uheapPlaceStrategy ;
  801ac4:	a1 b8 f0 98 00       	mov    0x98f0b8,%eax
}
  801ac9:	c9                   	leave  
  801aca:	c3                   	ret    

00801acb <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801acb:	55                   	push   %ebp
  801acc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801ace:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad1:	a3 b8 f0 98 00       	mov    %eax,0x98f0b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801ad6:	6a 00                	push   $0x0
  801ad8:	6a 00                	push   $0x0
  801ada:	6a 00                	push   $0x0
  801adc:	6a 00                	push   $0x0
  801ade:	ff 75 08             	pushl  0x8(%ebp)
  801ae1:	6a 26                	push   $0x26
  801ae3:	e8 9e fb ff ff       	call   801686 <syscall>
  801ae8:	83 c4 18             	add    $0x18,%esp
	return ;
  801aeb:	90                   	nop
}
  801aec:	c9                   	leave  
  801aed:	c3                   	ret    

00801aee <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801aee:	55                   	push   %ebp
  801aef:	89 e5                	mov    %esp,%ebp
  801af1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801af2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801af5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801af8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801afb:	8b 45 08             	mov    0x8(%ebp),%eax
  801afe:	6a 00                	push   $0x0
  801b00:	53                   	push   %ebx
  801b01:	51                   	push   %ecx
  801b02:	52                   	push   %edx
  801b03:	50                   	push   %eax
  801b04:	6a 27                	push   $0x27
  801b06:	e8 7b fb ff ff       	call   801686 <syscall>
  801b0b:	83 c4 18             	add    $0x18,%esp
}
  801b0e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b11:	c9                   	leave  
  801b12:	c3                   	ret    

00801b13 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b13:	55                   	push   %ebp
  801b14:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b16:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b19:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	6a 00                	push   $0x0
  801b22:	52                   	push   %edx
  801b23:	50                   	push   %eax
  801b24:	6a 28                	push   $0x28
  801b26:	e8 5b fb ff ff       	call   801686 <syscall>
  801b2b:	83 c4 18             	add    $0x18,%esp
}
  801b2e:	c9                   	leave  
  801b2f:	c3                   	ret    

00801b30 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b30:	55                   	push   %ebp
  801b31:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b33:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b36:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b39:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3c:	6a 00                	push   $0x0
  801b3e:	51                   	push   %ecx
  801b3f:	ff 75 10             	pushl  0x10(%ebp)
  801b42:	52                   	push   %edx
  801b43:	50                   	push   %eax
  801b44:	6a 29                	push   $0x29
  801b46:	e8 3b fb ff ff       	call   801686 <syscall>
  801b4b:	83 c4 18             	add    $0x18,%esp
}
  801b4e:	c9                   	leave  
  801b4f:	c3                   	ret    

00801b50 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b50:	55                   	push   %ebp
  801b51:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b53:	6a 00                	push   $0x0
  801b55:	6a 00                	push   $0x0
  801b57:	ff 75 10             	pushl  0x10(%ebp)
  801b5a:	ff 75 0c             	pushl  0xc(%ebp)
  801b5d:	ff 75 08             	pushl  0x8(%ebp)
  801b60:	6a 12                	push   $0x12
  801b62:	e8 1f fb ff ff       	call   801686 <syscall>
  801b67:	83 c4 18             	add    $0x18,%esp
	return ;
  801b6a:	90                   	nop
}
  801b6b:	c9                   	leave  
  801b6c:	c3                   	ret    

00801b6d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b6d:	55                   	push   %ebp
  801b6e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b70:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b73:	8b 45 08             	mov    0x8(%ebp),%eax
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	6a 00                	push   $0x0
  801b7c:	52                   	push   %edx
  801b7d:	50                   	push   %eax
  801b7e:	6a 2a                	push   $0x2a
  801b80:	e8 01 fb ff ff       	call   801686 <syscall>
  801b85:	83 c4 18             	add    $0x18,%esp
	return;
  801b88:	90                   	nop
}
  801b89:	c9                   	leave  
  801b8a:	c3                   	ret    

00801b8b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b8b:	55                   	push   %ebp
  801b8c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b8e:	6a 00                	push   $0x0
  801b90:	6a 00                	push   $0x0
  801b92:	6a 00                	push   $0x0
  801b94:	6a 00                	push   $0x0
  801b96:	6a 00                	push   $0x0
  801b98:	6a 2b                	push   $0x2b
  801b9a:	e8 e7 fa ff ff       	call   801686 <syscall>
  801b9f:	83 c4 18             	add    $0x18,%esp
}
  801ba2:	c9                   	leave  
  801ba3:	c3                   	ret    

00801ba4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801ba4:	55                   	push   %ebp
  801ba5:	89 e5                	mov    %esp,%ebp
  801ba7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801baa:	83 ec 04             	sub    $0x4,%esp
  801bad:	68 a8 27 80 00       	push   $0x8027a8
  801bb2:	68 0a 01 00 00       	push   $0x10a
  801bb7:	68 b8 27 80 00       	push   $0x8027b8
  801bbc:	e8 12 e9 ff ff       	call   8004d3 <_panic>

00801bc1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bc1:	55                   	push   %ebp
  801bc2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 00                	push   $0x0
  801bc8:	6a 00                	push   $0x0
  801bca:	ff 75 0c             	pushl  0xc(%ebp)
  801bcd:	ff 75 08             	pushl  0x8(%ebp)
  801bd0:	6a 33                	push   $0x33
  801bd2:	e8 af fa ff ff       	call   801686 <syscall>
  801bd7:	83 c4 18             	add    $0x18,%esp
	return;
  801bda:	90                   	nop
}
  801bdb:	c9                   	leave  
  801bdc:	c3                   	ret    

00801bdd <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bdd:	55                   	push   %ebp
  801bde:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801be0:	6a 00                	push   $0x0
  801be2:	6a 00                	push   $0x0
  801be4:	6a 00                	push   $0x0
  801be6:	ff 75 0c             	pushl  0xc(%ebp)
  801be9:	ff 75 08             	pushl  0x8(%ebp)
  801bec:	6a 34                	push   $0x34
  801bee:	e8 93 fa ff ff       	call   801686 <syscall>
  801bf3:	83 c4 18             	add    $0x18,%esp
	return ;
  801bf6:	90                   	nop
}
  801bf7:	c9                   	leave  
  801bf8:	c3                   	ret    
  801bf9:	66 90                	xchg   %ax,%ax
  801bfb:	90                   	nop

00801bfc <__udivdi3>:
  801bfc:	55                   	push   %ebp
  801bfd:	57                   	push   %edi
  801bfe:	56                   	push   %esi
  801bff:	53                   	push   %ebx
  801c00:	83 ec 1c             	sub    $0x1c,%esp
  801c03:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c07:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c0b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c0f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c13:	89 ca                	mov    %ecx,%edx
  801c15:	89 f8                	mov    %edi,%eax
  801c17:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c1b:	85 f6                	test   %esi,%esi
  801c1d:	75 2d                	jne    801c4c <__udivdi3+0x50>
  801c1f:	39 cf                	cmp    %ecx,%edi
  801c21:	77 65                	ja     801c88 <__udivdi3+0x8c>
  801c23:	89 fd                	mov    %edi,%ebp
  801c25:	85 ff                	test   %edi,%edi
  801c27:	75 0b                	jne    801c34 <__udivdi3+0x38>
  801c29:	b8 01 00 00 00       	mov    $0x1,%eax
  801c2e:	31 d2                	xor    %edx,%edx
  801c30:	f7 f7                	div    %edi
  801c32:	89 c5                	mov    %eax,%ebp
  801c34:	31 d2                	xor    %edx,%edx
  801c36:	89 c8                	mov    %ecx,%eax
  801c38:	f7 f5                	div    %ebp
  801c3a:	89 c1                	mov    %eax,%ecx
  801c3c:	89 d8                	mov    %ebx,%eax
  801c3e:	f7 f5                	div    %ebp
  801c40:	89 cf                	mov    %ecx,%edi
  801c42:	89 fa                	mov    %edi,%edx
  801c44:	83 c4 1c             	add    $0x1c,%esp
  801c47:	5b                   	pop    %ebx
  801c48:	5e                   	pop    %esi
  801c49:	5f                   	pop    %edi
  801c4a:	5d                   	pop    %ebp
  801c4b:	c3                   	ret    
  801c4c:	39 ce                	cmp    %ecx,%esi
  801c4e:	77 28                	ja     801c78 <__udivdi3+0x7c>
  801c50:	0f bd fe             	bsr    %esi,%edi
  801c53:	83 f7 1f             	xor    $0x1f,%edi
  801c56:	75 40                	jne    801c98 <__udivdi3+0x9c>
  801c58:	39 ce                	cmp    %ecx,%esi
  801c5a:	72 0a                	jb     801c66 <__udivdi3+0x6a>
  801c5c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801c60:	0f 87 9e 00 00 00    	ja     801d04 <__udivdi3+0x108>
  801c66:	b8 01 00 00 00       	mov    $0x1,%eax
  801c6b:	89 fa                	mov    %edi,%edx
  801c6d:	83 c4 1c             	add    $0x1c,%esp
  801c70:	5b                   	pop    %ebx
  801c71:	5e                   	pop    %esi
  801c72:	5f                   	pop    %edi
  801c73:	5d                   	pop    %ebp
  801c74:	c3                   	ret    
  801c75:	8d 76 00             	lea    0x0(%esi),%esi
  801c78:	31 ff                	xor    %edi,%edi
  801c7a:	31 c0                	xor    %eax,%eax
  801c7c:	89 fa                	mov    %edi,%edx
  801c7e:	83 c4 1c             	add    $0x1c,%esp
  801c81:	5b                   	pop    %ebx
  801c82:	5e                   	pop    %esi
  801c83:	5f                   	pop    %edi
  801c84:	5d                   	pop    %ebp
  801c85:	c3                   	ret    
  801c86:	66 90                	xchg   %ax,%ax
  801c88:	89 d8                	mov    %ebx,%eax
  801c8a:	f7 f7                	div    %edi
  801c8c:	31 ff                	xor    %edi,%edi
  801c8e:	89 fa                	mov    %edi,%edx
  801c90:	83 c4 1c             	add    $0x1c,%esp
  801c93:	5b                   	pop    %ebx
  801c94:	5e                   	pop    %esi
  801c95:	5f                   	pop    %edi
  801c96:	5d                   	pop    %ebp
  801c97:	c3                   	ret    
  801c98:	bd 20 00 00 00       	mov    $0x20,%ebp
  801c9d:	89 eb                	mov    %ebp,%ebx
  801c9f:	29 fb                	sub    %edi,%ebx
  801ca1:	89 f9                	mov    %edi,%ecx
  801ca3:	d3 e6                	shl    %cl,%esi
  801ca5:	89 c5                	mov    %eax,%ebp
  801ca7:	88 d9                	mov    %bl,%cl
  801ca9:	d3 ed                	shr    %cl,%ebp
  801cab:	89 e9                	mov    %ebp,%ecx
  801cad:	09 f1                	or     %esi,%ecx
  801caf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801cb3:	89 f9                	mov    %edi,%ecx
  801cb5:	d3 e0                	shl    %cl,%eax
  801cb7:	89 c5                	mov    %eax,%ebp
  801cb9:	89 d6                	mov    %edx,%esi
  801cbb:	88 d9                	mov    %bl,%cl
  801cbd:	d3 ee                	shr    %cl,%esi
  801cbf:	89 f9                	mov    %edi,%ecx
  801cc1:	d3 e2                	shl    %cl,%edx
  801cc3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801cc7:	88 d9                	mov    %bl,%cl
  801cc9:	d3 e8                	shr    %cl,%eax
  801ccb:	09 c2                	or     %eax,%edx
  801ccd:	89 d0                	mov    %edx,%eax
  801ccf:	89 f2                	mov    %esi,%edx
  801cd1:	f7 74 24 0c          	divl   0xc(%esp)
  801cd5:	89 d6                	mov    %edx,%esi
  801cd7:	89 c3                	mov    %eax,%ebx
  801cd9:	f7 e5                	mul    %ebp
  801cdb:	39 d6                	cmp    %edx,%esi
  801cdd:	72 19                	jb     801cf8 <__udivdi3+0xfc>
  801cdf:	74 0b                	je     801cec <__udivdi3+0xf0>
  801ce1:	89 d8                	mov    %ebx,%eax
  801ce3:	31 ff                	xor    %edi,%edi
  801ce5:	e9 58 ff ff ff       	jmp    801c42 <__udivdi3+0x46>
  801cea:	66 90                	xchg   %ax,%ax
  801cec:	8b 54 24 08          	mov    0x8(%esp),%edx
  801cf0:	89 f9                	mov    %edi,%ecx
  801cf2:	d3 e2                	shl    %cl,%edx
  801cf4:	39 c2                	cmp    %eax,%edx
  801cf6:	73 e9                	jae    801ce1 <__udivdi3+0xe5>
  801cf8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801cfb:	31 ff                	xor    %edi,%edi
  801cfd:	e9 40 ff ff ff       	jmp    801c42 <__udivdi3+0x46>
  801d02:	66 90                	xchg   %ax,%ax
  801d04:	31 c0                	xor    %eax,%eax
  801d06:	e9 37 ff ff ff       	jmp    801c42 <__udivdi3+0x46>
  801d0b:	90                   	nop

00801d0c <__umoddi3>:
  801d0c:	55                   	push   %ebp
  801d0d:	57                   	push   %edi
  801d0e:	56                   	push   %esi
  801d0f:	53                   	push   %ebx
  801d10:	83 ec 1c             	sub    $0x1c,%esp
  801d13:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d17:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d1b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d1f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d23:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d27:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d2b:	89 f3                	mov    %esi,%ebx
  801d2d:	89 fa                	mov    %edi,%edx
  801d2f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d33:	89 34 24             	mov    %esi,(%esp)
  801d36:	85 c0                	test   %eax,%eax
  801d38:	75 1a                	jne    801d54 <__umoddi3+0x48>
  801d3a:	39 f7                	cmp    %esi,%edi
  801d3c:	0f 86 a2 00 00 00    	jbe    801de4 <__umoddi3+0xd8>
  801d42:	89 c8                	mov    %ecx,%eax
  801d44:	89 f2                	mov    %esi,%edx
  801d46:	f7 f7                	div    %edi
  801d48:	89 d0                	mov    %edx,%eax
  801d4a:	31 d2                	xor    %edx,%edx
  801d4c:	83 c4 1c             	add    $0x1c,%esp
  801d4f:	5b                   	pop    %ebx
  801d50:	5e                   	pop    %esi
  801d51:	5f                   	pop    %edi
  801d52:	5d                   	pop    %ebp
  801d53:	c3                   	ret    
  801d54:	39 f0                	cmp    %esi,%eax
  801d56:	0f 87 ac 00 00 00    	ja     801e08 <__umoddi3+0xfc>
  801d5c:	0f bd e8             	bsr    %eax,%ebp
  801d5f:	83 f5 1f             	xor    $0x1f,%ebp
  801d62:	0f 84 ac 00 00 00    	je     801e14 <__umoddi3+0x108>
  801d68:	bf 20 00 00 00       	mov    $0x20,%edi
  801d6d:	29 ef                	sub    %ebp,%edi
  801d6f:	89 fe                	mov    %edi,%esi
  801d71:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801d75:	89 e9                	mov    %ebp,%ecx
  801d77:	d3 e0                	shl    %cl,%eax
  801d79:	89 d7                	mov    %edx,%edi
  801d7b:	89 f1                	mov    %esi,%ecx
  801d7d:	d3 ef                	shr    %cl,%edi
  801d7f:	09 c7                	or     %eax,%edi
  801d81:	89 e9                	mov    %ebp,%ecx
  801d83:	d3 e2                	shl    %cl,%edx
  801d85:	89 14 24             	mov    %edx,(%esp)
  801d88:	89 d8                	mov    %ebx,%eax
  801d8a:	d3 e0                	shl    %cl,%eax
  801d8c:	89 c2                	mov    %eax,%edx
  801d8e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d92:	d3 e0                	shl    %cl,%eax
  801d94:	89 44 24 04          	mov    %eax,0x4(%esp)
  801d98:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d9c:	89 f1                	mov    %esi,%ecx
  801d9e:	d3 e8                	shr    %cl,%eax
  801da0:	09 d0                	or     %edx,%eax
  801da2:	d3 eb                	shr    %cl,%ebx
  801da4:	89 da                	mov    %ebx,%edx
  801da6:	f7 f7                	div    %edi
  801da8:	89 d3                	mov    %edx,%ebx
  801daa:	f7 24 24             	mull   (%esp)
  801dad:	89 c6                	mov    %eax,%esi
  801daf:	89 d1                	mov    %edx,%ecx
  801db1:	39 d3                	cmp    %edx,%ebx
  801db3:	0f 82 87 00 00 00    	jb     801e40 <__umoddi3+0x134>
  801db9:	0f 84 91 00 00 00    	je     801e50 <__umoddi3+0x144>
  801dbf:	8b 54 24 04          	mov    0x4(%esp),%edx
  801dc3:	29 f2                	sub    %esi,%edx
  801dc5:	19 cb                	sbb    %ecx,%ebx
  801dc7:	89 d8                	mov    %ebx,%eax
  801dc9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801dcd:	d3 e0                	shl    %cl,%eax
  801dcf:	89 e9                	mov    %ebp,%ecx
  801dd1:	d3 ea                	shr    %cl,%edx
  801dd3:	09 d0                	or     %edx,%eax
  801dd5:	89 e9                	mov    %ebp,%ecx
  801dd7:	d3 eb                	shr    %cl,%ebx
  801dd9:	89 da                	mov    %ebx,%edx
  801ddb:	83 c4 1c             	add    $0x1c,%esp
  801dde:	5b                   	pop    %ebx
  801ddf:	5e                   	pop    %esi
  801de0:	5f                   	pop    %edi
  801de1:	5d                   	pop    %ebp
  801de2:	c3                   	ret    
  801de3:	90                   	nop
  801de4:	89 fd                	mov    %edi,%ebp
  801de6:	85 ff                	test   %edi,%edi
  801de8:	75 0b                	jne    801df5 <__umoddi3+0xe9>
  801dea:	b8 01 00 00 00       	mov    $0x1,%eax
  801def:	31 d2                	xor    %edx,%edx
  801df1:	f7 f7                	div    %edi
  801df3:	89 c5                	mov    %eax,%ebp
  801df5:	89 f0                	mov    %esi,%eax
  801df7:	31 d2                	xor    %edx,%edx
  801df9:	f7 f5                	div    %ebp
  801dfb:	89 c8                	mov    %ecx,%eax
  801dfd:	f7 f5                	div    %ebp
  801dff:	89 d0                	mov    %edx,%eax
  801e01:	e9 44 ff ff ff       	jmp    801d4a <__umoddi3+0x3e>
  801e06:	66 90                	xchg   %ax,%ax
  801e08:	89 c8                	mov    %ecx,%eax
  801e0a:	89 f2                	mov    %esi,%edx
  801e0c:	83 c4 1c             	add    $0x1c,%esp
  801e0f:	5b                   	pop    %ebx
  801e10:	5e                   	pop    %esi
  801e11:	5f                   	pop    %edi
  801e12:	5d                   	pop    %ebp
  801e13:	c3                   	ret    
  801e14:	3b 04 24             	cmp    (%esp),%eax
  801e17:	72 06                	jb     801e1f <__umoddi3+0x113>
  801e19:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e1d:	77 0f                	ja     801e2e <__umoddi3+0x122>
  801e1f:	89 f2                	mov    %esi,%edx
  801e21:	29 f9                	sub    %edi,%ecx
  801e23:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e27:	89 14 24             	mov    %edx,(%esp)
  801e2a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e2e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e32:	8b 14 24             	mov    (%esp),%edx
  801e35:	83 c4 1c             	add    $0x1c,%esp
  801e38:	5b                   	pop    %ebx
  801e39:	5e                   	pop    %esi
  801e3a:	5f                   	pop    %edi
  801e3b:	5d                   	pop    %ebp
  801e3c:	c3                   	ret    
  801e3d:	8d 76 00             	lea    0x0(%esi),%esi
  801e40:	2b 04 24             	sub    (%esp),%eax
  801e43:	19 fa                	sbb    %edi,%edx
  801e45:	89 d1                	mov    %edx,%ecx
  801e47:	89 c6                	mov    %eax,%esi
  801e49:	e9 71 ff ff ff       	jmp    801dbf <__umoddi3+0xb3>
  801e4e:	66 90                	xchg   %ax,%ax
  801e50:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801e54:	72 ea                	jb     801e40 <__umoddi3+0x134>
  801e56:	89 d9                	mov    %ebx,%ecx
  801e58:	e9 62 ff ff ff       	jmp    801dbf <__umoddi3+0xb3>
