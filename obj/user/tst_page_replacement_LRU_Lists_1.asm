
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
  80009b:	e8 4f 1a 00 00       	call   801aef <sys_check_LRU_lists>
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
  8000bb:	e8 14 04 00 00       	call   8004d4 <_panic>
	}

	int freePages = sys_calculate_free_frames();
  8000c0:	e8 e1 16 00 00       	call   8017a6 <sys_calculate_free_frames>
  8000c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  8000c8:	e8 24 17 00 00       	call   8017f1 <sys_pf_calculate_allocated_pages>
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
  80014d:	e8 7d 06 00 00       	call   8007cf <cprintf_colored>
  800152:	83 c4 10             	add    $0x10,%esp
	{
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("Unexpected extra/less pages have been added to page file.. NOT Expected to add new pages to the page file\n"); }
  800155:	e8 97 16 00 00       	call   8017f1 <sys_pf_calculate_allocated_pages>
  80015a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80015d:	74 1b                	je     80017a <_main+0x142>
  80015f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800166:	83 ec 04             	sub    $0x4,%esp
  800169:	68 3c 1f 80 00       	push   $0x801f3c
  80016e:	6a 46                	push   $0x46
  800170:	68 e4 1e 80 00       	push   $0x801ee4
  800175:	e8 5a 03 00 00       	call   8004d4 <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  80017a:	e8 27 16 00 00       	call   8017a6 <sys_calculate_free_frames>
  80017f:	89 c3                	mov    %eax,%ebx
  800181:	e8 39 16 00 00       	call   8017bf <sys_calculate_modified_frames>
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
  8001a9:	e8 26 03 00 00       	call   8004d4 <_panic>
	}

	cprintf_colored(TEXT_light_cyan, "%~\nChecking CONTENT in Mem ... \n");
  8001ae:	83 ec 08             	sub    $0x8,%esp
  8001b1:	68 10 20 80 00       	push   $0x802010
  8001b6:	6a 0b                	push   $0xb
  8001b8:	e8 12 06 00 00       	call   8007cf <cprintf_colored>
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
  8001ed:	e8 e2 02 00 00       	call   8004d4 <_panic>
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
  800202:	e8 ea 15 00 00       	call   8017f1 <sys_pf_calculate_allocated_pages>
  800207:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80020a:	74 1b                	je     800227 <_main+0x1ef>
  80020c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  800213:	83 ec 04             	sub    $0x4,%esp
  800216:	68 3c 1f 80 00       	push   $0x801f3c
  80021b:	6a 51                	push   $0x51
  80021d:	68 e4 1e 80 00       	push   $0x801ee4
  800222:	e8 ad 02 00 00       	call   8004d4 <_panic>

		uint32 freePagesAfter = (sys_calculate_free_frames() + sys_calculate_modified_frames());
  800227:	e8 7a 15 00 00       	call   8017a6 <sys_calculate_free_frames>
  80022c:	89 c3                	mov    %eax,%ebx
  80022e:	e8 8c 15 00 00       	call   8017bf <sys_calculate_modified_frames>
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
  800256:	e8 79 02 00 00       	call   8004d4 <_panic>

	}

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [ALLOCATION] using APRROXIMATED LRU is completed successfully\n");
  80025b:	83 ec 08             	sub    $0x8,%esp
  80025e:	68 60 20 80 00       	push   $0x802060
  800263:	6a 0a                	push   $0xa
  800265:	e8 65 05 00 00       	call   8007cf <cprintf_colored>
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
  80027f:	e8 ea 16 00 00       	call   80196e <sys_getenvindex>
  800284:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800287:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80028a:	89 d0                	mov    %edx,%eax
  80028c:	c1 e0 03             	shl    $0x3,%eax
  80028f:	01 d0                	add    %edx,%eax
  800291:	c1 e0 07             	shl    $0x7,%eax
  800294:	01 d0                	add    %edx,%eax
  800296:	c1 e0 02             	shl    $0x2,%eax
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
  8002e4:	0f 84 b8 01 00 00    	je     8004a2 <libmain+0x22f>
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
  800328:	e8 41 18 00 00       	call   801b6e <sys_utilities>
  80032d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800330:	e8 c1 13 00 00       	call   8016f6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800335:	83 ec 0c             	sub    $0xc,%esp
  800338:	68 e4 20 80 00       	push   $0x8020e4
  80033d:	e8 60 04 00 00       	call   8007a2 <cprintf>
  800342:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800345:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800348:	85 c0                	test   %eax,%eax
  80034a:	74 58                	je     8003a4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80034c:	e8 3b 18 00 00       	call   801b8c <sys_get_optimal_num_faults>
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
  800387:	e8 e2 17 00 00       	call   801b6e <sys_utilities>
  80038c:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80038f:	83 ec 08             	sub    $0x8,%esp
  800392:	ff 75 dc             	pushl  -0x24(%ebp)
  800395:	68 0c 21 80 00       	push   $0x80210c
  80039a:	e8 03 04 00 00       	call   8007a2 <cprintf>
  80039f:	83 c4 10             	add    $0x10,%esp
  8003a2:	eb 59                	jmp    8003fd <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003a4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003a9:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003af:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003ba:	83 ec 04             	sub    $0x4,%esp
  8003bd:	52                   	push   %edx
  8003be:	50                   	push   %eax
  8003bf:	68 30 21 80 00       	push   $0x802130
  8003c4:	e8 d9 03 00 00       	call   8007a2 <cprintf>
  8003c9:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d1:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8003d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003dc:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8003e2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e7:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003ed:	51                   	push   %ecx
  8003ee:	52                   	push   %edx
  8003ef:	50                   	push   %eax
  8003f0:	68 58 21 80 00       	push   $0x802158
  8003f5:	e8 a8 03 00 00       	call   8007a2 <cprintf>
  8003fa:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8003fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800402:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800408:	83 ec 08             	sub    $0x8,%esp
  80040b:	50                   	push   %eax
  80040c:	68 b0 21 80 00       	push   $0x8021b0
  800411:	e8 8c 03 00 00       	call   8007a2 <cprintf>
  800416:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800419:	83 ec 0c             	sub    $0xc,%esp
  80041c:	68 c4 21 80 00       	push   $0x8021c4
  800421:	e8 7c 03 00 00       	call   8007a2 <cprintf>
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
  80044b:	68 db 21 80 00       	push   $0x8021db
  800450:	e8 4d 03 00 00       	call   8007a2 <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	ff 45 e4             	incl   -0x1c(%ebp)
  80045b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80045f:	7e d1                	jle    800432 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800461:	83 ec 0c             	sub    $0xc,%esp
  800464:	68 ea 21 80 00       	push   $0x8021ea
  800469:	e8 34 03 00 00       	call   8007a2 <cprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800471:	a1 20 30 80 00       	mov    0x803020,%eax
  800476:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80047c:	83 ec 08             	sub    $0x8,%esp
  80047f:	50                   	push   %eax
  800480:	68 ee 21 80 00       	push   $0x8021ee
  800485:	e8 18 03 00 00       	call   8007a2 <cprintf>
  80048a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80048d:	83 ec 0c             	sub    $0xc,%esp
  800490:	68 e4 20 80 00       	push   $0x8020e4
  800495:	e8 08 03 00 00       	call   8007a2 <cprintf>
  80049a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80049d:	e8 6e 12 00 00       	call   801710 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004a2:	e8 1f 00 00 00       	call   8004c6 <exit>
}
  8004a7:	90                   	nop
  8004a8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004ab:	5b                   	pop    %ebx
  8004ac:	5e                   	pop    %esi
  8004ad:	5f                   	pop    %edi
  8004ae:	5d                   	pop    %ebp
  8004af:	c3                   	ret    

008004b0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004b0:	55                   	push   %ebp
  8004b1:	89 e5                	mov    %esp,%ebp
  8004b3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004b6:	83 ec 0c             	sub    $0xc,%esp
  8004b9:	6a 00                	push   $0x0
  8004bb:	e8 7a 14 00 00       	call   80193a <sys_destroy_env>
  8004c0:	83 c4 10             	add    $0x10,%esp
}
  8004c3:	90                   	nop
  8004c4:	c9                   	leave  
  8004c5:	c3                   	ret    

008004c6 <exit>:

void
exit(void)
{
  8004c6:	55                   	push   %ebp
  8004c7:	89 e5                	mov    %esp,%ebp
  8004c9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004cc:	e8 cf 14 00 00       	call   8019a0 <sys_exit_env>
}
  8004d1:	90                   	nop
  8004d2:	c9                   	leave  
  8004d3:	c3                   	ret    

008004d4 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004d4:	55                   	push   %ebp
  8004d5:	89 e5                	mov    %esp,%ebp
  8004d7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004da:	8d 45 10             	lea    0x10(%ebp),%eax
  8004dd:	83 c0 04             	add    $0x4,%eax
  8004e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004e3:	a1 a8 f1 a0 00       	mov    0xa0f1a8,%eax
  8004e8:	85 c0                	test   %eax,%eax
  8004ea:	74 16                	je     800502 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8004ec:	a1 a8 f1 a0 00       	mov    0xa0f1a8,%eax
  8004f1:	83 ec 08             	sub    $0x8,%esp
  8004f4:	50                   	push   %eax
  8004f5:	68 d0 22 80 00       	push   $0x8022d0
  8004fa:	e8 a3 02 00 00       	call   8007a2 <cprintf>
  8004ff:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800502:	a1 0c 30 80 00       	mov    0x80300c,%eax
  800507:	83 ec 0c             	sub    $0xc,%esp
  80050a:	ff 75 0c             	pushl  0xc(%ebp)
  80050d:	ff 75 08             	pushl  0x8(%ebp)
  800510:	50                   	push   %eax
  800511:	68 d8 22 80 00       	push   $0x8022d8
  800516:	6a 74                	push   $0x74
  800518:	e8 b2 02 00 00       	call   8007cf <cprintf_colored>
  80051d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800520:	8b 45 10             	mov    0x10(%ebp),%eax
  800523:	83 ec 08             	sub    $0x8,%esp
  800526:	ff 75 f4             	pushl  -0xc(%ebp)
  800529:	50                   	push   %eax
  80052a:	e8 04 02 00 00       	call   800733 <vcprintf>
  80052f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800532:	83 ec 08             	sub    $0x8,%esp
  800535:	6a 00                	push   $0x0
  800537:	68 00 23 80 00       	push   $0x802300
  80053c:	e8 f2 01 00 00       	call   800733 <vcprintf>
  800541:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800544:	e8 7d ff ff ff       	call   8004c6 <exit>

	// should not return here
	while (1) ;
  800549:	eb fe                	jmp    800549 <_panic+0x75>

0080054b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80054b:	55                   	push   %ebp
  80054c:	89 e5                	mov    %esp,%ebp
  80054e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800551:	a1 20 30 80 00       	mov    0x803020,%eax
  800556:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80055c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80055f:	39 c2                	cmp    %eax,%edx
  800561:	74 14                	je     800577 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800563:	83 ec 04             	sub    $0x4,%esp
  800566:	68 04 23 80 00       	push   $0x802304
  80056b:	6a 26                	push   $0x26
  80056d:	68 50 23 80 00       	push   $0x802350
  800572:	e8 5d ff ff ff       	call   8004d4 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800577:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80057e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800585:	e9 c5 00 00 00       	jmp    80064f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80058a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80058d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800594:	8b 45 08             	mov    0x8(%ebp),%eax
  800597:	01 d0                	add    %edx,%eax
  800599:	8b 00                	mov    (%eax),%eax
  80059b:	85 c0                	test   %eax,%eax
  80059d:	75 08                	jne    8005a7 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80059f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005a2:	e9 a5 00 00 00       	jmp    80064c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005a7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005ae:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005b5:	eb 69                	jmp    800620 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005b7:	a1 20 30 80 00       	mov    0x803020,%eax
  8005bc:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005c2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005c5:	89 d0                	mov    %edx,%eax
  8005c7:	01 c0                	add    %eax,%eax
  8005c9:	01 d0                	add    %edx,%eax
  8005cb:	c1 e0 03             	shl    $0x3,%eax
  8005ce:	01 c8                	add    %ecx,%eax
  8005d0:	8a 40 04             	mov    0x4(%eax),%al
  8005d3:	84 c0                	test   %al,%al
  8005d5:	75 46                	jne    80061d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8005dc:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005e2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005e5:	89 d0                	mov    %edx,%eax
  8005e7:	01 c0                	add    %eax,%eax
  8005e9:	01 d0                	add    %edx,%eax
  8005eb:	c1 e0 03             	shl    $0x3,%eax
  8005ee:	01 c8                	add    %ecx,%eax
  8005f0:	8b 00                	mov    (%eax),%eax
  8005f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8005f5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005f8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8005fd:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8005ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800602:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800609:	8b 45 08             	mov    0x8(%ebp),%eax
  80060c:	01 c8                	add    %ecx,%eax
  80060e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800610:	39 c2                	cmp    %eax,%edx
  800612:	75 09                	jne    80061d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800614:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80061b:	eb 15                	jmp    800632 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80061d:	ff 45 e8             	incl   -0x18(%ebp)
  800620:	a1 20 30 80 00       	mov    0x803020,%eax
  800625:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80062b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80062e:	39 c2                	cmp    %eax,%edx
  800630:	77 85                	ja     8005b7 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800632:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800636:	75 14                	jne    80064c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800638:	83 ec 04             	sub    $0x4,%esp
  80063b:	68 5c 23 80 00       	push   $0x80235c
  800640:	6a 3a                	push   $0x3a
  800642:	68 50 23 80 00       	push   $0x802350
  800647:	e8 88 fe ff ff       	call   8004d4 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80064c:	ff 45 f0             	incl   -0x10(%ebp)
  80064f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800652:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800655:	0f 8c 2f ff ff ff    	jl     80058a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80065b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800662:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800669:	eb 26                	jmp    800691 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80066b:	a1 20 30 80 00       	mov    0x803020,%eax
  800670:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800676:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800679:	89 d0                	mov    %edx,%eax
  80067b:	01 c0                	add    %eax,%eax
  80067d:	01 d0                	add    %edx,%eax
  80067f:	c1 e0 03             	shl    $0x3,%eax
  800682:	01 c8                	add    %ecx,%eax
  800684:	8a 40 04             	mov    0x4(%eax),%al
  800687:	3c 01                	cmp    $0x1,%al
  800689:	75 03                	jne    80068e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80068b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068e:	ff 45 e0             	incl   -0x20(%ebp)
  800691:	a1 20 30 80 00       	mov    0x803020,%eax
  800696:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80069c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80069f:	39 c2                	cmp    %eax,%edx
  8006a1:	77 c8                	ja     80066b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006a9:	74 14                	je     8006bf <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006ab:	83 ec 04             	sub    $0x4,%esp
  8006ae:	68 b0 23 80 00       	push   $0x8023b0
  8006b3:	6a 44                	push   $0x44
  8006b5:	68 50 23 80 00       	push   $0x802350
  8006ba:	e8 15 fe ff ff       	call   8004d4 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006bf:	90                   	nop
  8006c0:	c9                   	leave  
  8006c1:	c3                   	ret    

008006c2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006c2:	55                   	push   %ebp
  8006c3:	89 e5                	mov    %esp,%ebp
  8006c5:	53                   	push   %ebx
  8006c6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006cc:	8b 00                	mov    (%eax),%eax
  8006ce:	8d 48 01             	lea    0x1(%eax),%ecx
  8006d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006d4:	89 0a                	mov    %ecx,(%edx)
  8006d6:	8b 55 08             	mov    0x8(%ebp),%edx
  8006d9:	88 d1                	mov    %dl,%cl
  8006db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006de:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006e5:	8b 00                	mov    (%eax),%eax
  8006e7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8006ec:	75 30                	jne    80071e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8006ee:	8b 15 ac f1 a0 00    	mov    0xa0f1ac,%edx
  8006f4:	a0 40 30 80 00       	mov    0x803040,%al
  8006f9:	0f b6 c0             	movzbl %al,%eax
  8006fc:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8006ff:	8b 09                	mov    (%ecx),%ecx
  800701:	89 cb                	mov    %ecx,%ebx
  800703:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800706:	83 c1 08             	add    $0x8,%ecx
  800709:	52                   	push   %edx
  80070a:	50                   	push   %eax
  80070b:	53                   	push   %ebx
  80070c:	51                   	push   %ecx
  80070d:	e8 a0 0f 00 00       	call   8016b2 <sys_cputs>
  800712:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800715:	8b 45 0c             	mov    0xc(%ebp),%eax
  800718:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80071e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800721:	8b 40 04             	mov    0x4(%eax),%eax
  800724:	8d 50 01             	lea    0x1(%eax),%edx
  800727:	8b 45 0c             	mov    0xc(%ebp),%eax
  80072a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80072d:	90                   	nop
  80072e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800731:	c9                   	leave  
  800732:	c3                   	ret    

00800733 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800733:	55                   	push   %ebp
  800734:	89 e5                	mov    %esp,%ebp
  800736:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80073c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800743:	00 00 00 
	b.cnt = 0;
  800746:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80074d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800750:	ff 75 0c             	pushl  0xc(%ebp)
  800753:	ff 75 08             	pushl  0x8(%ebp)
  800756:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80075c:	50                   	push   %eax
  80075d:	68 c2 06 80 00       	push   $0x8006c2
  800762:	e8 5a 02 00 00       	call   8009c1 <vprintfmt>
  800767:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80076a:	8b 15 ac f1 a0 00    	mov    0xa0f1ac,%edx
  800770:	a0 40 30 80 00       	mov    0x803040,%al
  800775:	0f b6 c0             	movzbl %al,%eax
  800778:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80077e:	52                   	push   %edx
  80077f:	50                   	push   %eax
  800780:	51                   	push   %ecx
  800781:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800787:	83 c0 08             	add    $0x8,%eax
  80078a:	50                   	push   %eax
  80078b:	e8 22 0f 00 00       	call   8016b2 <sys_cputs>
  800790:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800793:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80079a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007a0:	c9                   	leave  
  8007a1:	c3                   	ret    

008007a2 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007a2:	55                   	push   %ebp
  8007a3:	89 e5                	mov    %esp,%ebp
  8007a5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007a8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007af:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b8:	83 ec 08             	sub    $0x8,%esp
  8007bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8007be:	50                   	push   %eax
  8007bf:	e8 6f ff ff ff       	call   800733 <vcprintf>
  8007c4:	83 c4 10             	add    $0x10,%esp
  8007c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007cd:	c9                   	leave  
  8007ce:	c3                   	ret    

008007cf <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007cf:	55                   	push   %ebp
  8007d0:	89 e5                	mov    %esp,%ebp
  8007d2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007d5:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007df:	c1 e0 08             	shl    $0x8,%eax
  8007e2:	a3 ac f1 a0 00       	mov    %eax,0xa0f1ac
	va_start(ap, fmt);
  8007e7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007ea:	83 c0 04             	add    $0x4,%eax
  8007ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007f3:	83 ec 08             	sub    $0x8,%esp
  8007f6:	ff 75 f4             	pushl  -0xc(%ebp)
  8007f9:	50                   	push   %eax
  8007fa:	e8 34 ff ff ff       	call   800733 <vcprintf>
  8007ff:	83 c4 10             	add    $0x10,%esp
  800802:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800805:	c7 05 ac f1 a0 00 00 	movl   $0x700,0xa0f1ac
  80080c:	07 00 00 

	return cnt;
  80080f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800812:	c9                   	leave  
  800813:	c3                   	ret    

00800814 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800814:	55                   	push   %ebp
  800815:	89 e5                	mov    %esp,%ebp
  800817:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80081a:	e8 d7 0e 00 00       	call   8016f6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80081f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800822:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800825:	8b 45 08             	mov    0x8(%ebp),%eax
  800828:	83 ec 08             	sub    $0x8,%esp
  80082b:	ff 75 f4             	pushl  -0xc(%ebp)
  80082e:	50                   	push   %eax
  80082f:	e8 ff fe ff ff       	call   800733 <vcprintf>
  800834:	83 c4 10             	add    $0x10,%esp
  800837:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80083a:	e8 d1 0e 00 00       	call   801710 <sys_unlock_cons>
	return cnt;
  80083f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800842:	c9                   	leave  
  800843:	c3                   	ret    

00800844 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800844:	55                   	push   %ebp
  800845:	89 e5                	mov    %esp,%ebp
  800847:	53                   	push   %ebx
  800848:	83 ec 14             	sub    $0x14,%esp
  80084b:	8b 45 10             	mov    0x10(%ebp),%eax
  80084e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800851:	8b 45 14             	mov    0x14(%ebp),%eax
  800854:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800857:	8b 45 18             	mov    0x18(%ebp),%eax
  80085a:	ba 00 00 00 00       	mov    $0x0,%edx
  80085f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800862:	77 55                	ja     8008b9 <printnum+0x75>
  800864:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800867:	72 05                	jb     80086e <printnum+0x2a>
  800869:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80086c:	77 4b                	ja     8008b9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80086e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800871:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800874:	8b 45 18             	mov    0x18(%ebp),%eax
  800877:	ba 00 00 00 00       	mov    $0x0,%edx
  80087c:	52                   	push   %edx
  80087d:	50                   	push   %eax
  80087e:	ff 75 f4             	pushl  -0xc(%ebp)
  800881:	ff 75 f0             	pushl  -0x10(%ebp)
  800884:	e8 73 13 00 00       	call   801bfc <__udivdi3>
  800889:	83 c4 10             	add    $0x10,%esp
  80088c:	83 ec 04             	sub    $0x4,%esp
  80088f:	ff 75 20             	pushl  0x20(%ebp)
  800892:	53                   	push   %ebx
  800893:	ff 75 18             	pushl  0x18(%ebp)
  800896:	52                   	push   %edx
  800897:	50                   	push   %eax
  800898:	ff 75 0c             	pushl  0xc(%ebp)
  80089b:	ff 75 08             	pushl  0x8(%ebp)
  80089e:	e8 a1 ff ff ff       	call   800844 <printnum>
  8008a3:	83 c4 20             	add    $0x20,%esp
  8008a6:	eb 1a                	jmp    8008c2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008a8:	83 ec 08             	sub    $0x8,%esp
  8008ab:	ff 75 0c             	pushl  0xc(%ebp)
  8008ae:	ff 75 20             	pushl  0x20(%ebp)
  8008b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b4:	ff d0                	call   *%eax
  8008b6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008b9:	ff 4d 1c             	decl   0x1c(%ebp)
  8008bc:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008c0:	7f e6                	jg     8008a8 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008c2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008c5:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008cd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d0:	53                   	push   %ebx
  8008d1:	51                   	push   %ecx
  8008d2:	52                   	push   %edx
  8008d3:	50                   	push   %eax
  8008d4:	e8 33 14 00 00       	call   801d0c <__umoddi3>
  8008d9:	83 c4 10             	add    $0x10,%esp
  8008dc:	05 14 26 80 00       	add    $0x802614,%eax
  8008e1:	8a 00                	mov    (%eax),%al
  8008e3:	0f be c0             	movsbl %al,%eax
  8008e6:	83 ec 08             	sub    $0x8,%esp
  8008e9:	ff 75 0c             	pushl  0xc(%ebp)
  8008ec:	50                   	push   %eax
  8008ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f0:	ff d0                	call   *%eax
  8008f2:	83 c4 10             	add    $0x10,%esp
}
  8008f5:	90                   	nop
  8008f6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008f9:	c9                   	leave  
  8008fa:	c3                   	ret    

008008fb <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8008fb:	55                   	push   %ebp
  8008fc:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008fe:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800902:	7e 1c                	jle    800920 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800904:	8b 45 08             	mov    0x8(%ebp),%eax
  800907:	8b 00                	mov    (%eax),%eax
  800909:	8d 50 08             	lea    0x8(%eax),%edx
  80090c:	8b 45 08             	mov    0x8(%ebp),%eax
  80090f:	89 10                	mov    %edx,(%eax)
  800911:	8b 45 08             	mov    0x8(%ebp),%eax
  800914:	8b 00                	mov    (%eax),%eax
  800916:	83 e8 08             	sub    $0x8,%eax
  800919:	8b 50 04             	mov    0x4(%eax),%edx
  80091c:	8b 00                	mov    (%eax),%eax
  80091e:	eb 40                	jmp    800960 <getuint+0x65>
	else if (lflag)
  800920:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800924:	74 1e                	je     800944 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800926:	8b 45 08             	mov    0x8(%ebp),%eax
  800929:	8b 00                	mov    (%eax),%eax
  80092b:	8d 50 04             	lea    0x4(%eax),%edx
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	89 10                	mov    %edx,(%eax)
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	8b 00                	mov    (%eax),%eax
  800938:	83 e8 04             	sub    $0x4,%eax
  80093b:	8b 00                	mov    (%eax),%eax
  80093d:	ba 00 00 00 00       	mov    $0x0,%edx
  800942:	eb 1c                	jmp    800960 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800944:	8b 45 08             	mov    0x8(%ebp),%eax
  800947:	8b 00                	mov    (%eax),%eax
  800949:	8d 50 04             	lea    0x4(%eax),%edx
  80094c:	8b 45 08             	mov    0x8(%ebp),%eax
  80094f:	89 10                	mov    %edx,(%eax)
  800951:	8b 45 08             	mov    0x8(%ebp),%eax
  800954:	8b 00                	mov    (%eax),%eax
  800956:	83 e8 04             	sub    $0x4,%eax
  800959:	8b 00                	mov    (%eax),%eax
  80095b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800960:	5d                   	pop    %ebp
  800961:	c3                   	ret    

00800962 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800962:	55                   	push   %ebp
  800963:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800965:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800969:	7e 1c                	jle    800987 <getint+0x25>
		return va_arg(*ap, long long);
  80096b:	8b 45 08             	mov    0x8(%ebp),%eax
  80096e:	8b 00                	mov    (%eax),%eax
  800970:	8d 50 08             	lea    0x8(%eax),%edx
  800973:	8b 45 08             	mov    0x8(%ebp),%eax
  800976:	89 10                	mov    %edx,(%eax)
  800978:	8b 45 08             	mov    0x8(%ebp),%eax
  80097b:	8b 00                	mov    (%eax),%eax
  80097d:	83 e8 08             	sub    $0x8,%eax
  800980:	8b 50 04             	mov    0x4(%eax),%edx
  800983:	8b 00                	mov    (%eax),%eax
  800985:	eb 38                	jmp    8009bf <getint+0x5d>
	else if (lflag)
  800987:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80098b:	74 1a                	je     8009a7 <getint+0x45>
		return va_arg(*ap, long);
  80098d:	8b 45 08             	mov    0x8(%ebp),%eax
  800990:	8b 00                	mov    (%eax),%eax
  800992:	8d 50 04             	lea    0x4(%eax),%edx
  800995:	8b 45 08             	mov    0x8(%ebp),%eax
  800998:	89 10                	mov    %edx,(%eax)
  80099a:	8b 45 08             	mov    0x8(%ebp),%eax
  80099d:	8b 00                	mov    (%eax),%eax
  80099f:	83 e8 04             	sub    $0x4,%eax
  8009a2:	8b 00                	mov    (%eax),%eax
  8009a4:	99                   	cltd   
  8009a5:	eb 18                	jmp    8009bf <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	8d 50 04             	lea    0x4(%eax),%edx
  8009af:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b2:	89 10                	mov    %edx,(%eax)
  8009b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b7:	8b 00                	mov    (%eax),%eax
  8009b9:	83 e8 04             	sub    $0x4,%eax
  8009bc:	8b 00                	mov    (%eax),%eax
  8009be:	99                   	cltd   
}
  8009bf:	5d                   	pop    %ebp
  8009c0:	c3                   	ret    

008009c1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009c1:	55                   	push   %ebp
  8009c2:	89 e5                	mov    %esp,%ebp
  8009c4:	56                   	push   %esi
  8009c5:	53                   	push   %ebx
  8009c6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009c9:	eb 17                	jmp    8009e2 <vprintfmt+0x21>
			if (ch == '\0')
  8009cb:	85 db                	test   %ebx,%ebx
  8009cd:	0f 84 c1 03 00 00    	je     800d94 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009d3:	83 ec 08             	sub    $0x8,%esp
  8009d6:	ff 75 0c             	pushl  0xc(%ebp)
  8009d9:	53                   	push   %ebx
  8009da:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dd:	ff d0                	call   *%eax
  8009df:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8009e5:	8d 50 01             	lea    0x1(%eax),%edx
  8009e8:	89 55 10             	mov    %edx,0x10(%ebp)
  8009eb:	8a 00                	mov    (%eax),%al
  8009ed:	0f b6 d8             	movzbl %al,%ebx
  8009f0:	83 fb 25             	cmp    $0x25,%ebx
  8009f3:	75 d6                	jne    8009cb <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8009f5:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8009f9:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a00:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a07:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a0e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a15:	8b 45 10             	mov    0x10(%ebp),%eax
  800a18:	8d 50 01             	lea    0x1(%eax),%edx
  800a1b:	89 55 10             	mov    %edx,0x10(%ebp)
  800a1e:	8a 00                	mov    (%eax),%al
  800a20:	0f b6 d8             	movzbl %al,%ebx
  800a23:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a26:	83 f8 5b             	cmp    $0x5b,%eax
  800a29:	0f 87 3d 03 00 00    	ja     800d6c <vprintfmt+0x3ab>
  800a2f:	8b 04 85 38 26 80 00 	mov    0x802638(,%eax,4),%eax
  800a36:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a38:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a3c:	eb d7                	jmp    800a15 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a3e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a42:	eb d1                	jmp    800a15 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a44:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a4b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a4e:	89 d0                	mov    %edx,%eax
  800a50:	c1 e0 02             	shl    $0x2,%eax
  800a53:	01 d0                	add    %edx,%eax
  800a55:	01 c0                	add    %eax,%eax
  800a57:	01 d8                	add    %ebx,%eax
  800a59:	83 e8 30             	sub    $0x30,%eax
  800a5c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a5f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a62:	8a 00                	mov    (%eax),%al
  800a64:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a67:	83 fb 2f             	cmp    $0x2f,%ebx
  800a6a:	7e 3e                	jle    800aaa <vprintfmt+0xe9>
  800a6c:	83 fb 39             	cmp    $0x39,%ebx
  800a6f:	7f 39                	jg     800aaa <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a71:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a74:	eb d5                	jmp    800a4b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a76:	8b 45 14             	mov    0x14(%ebp),%eax
  800a79:	83 c0 04             	add    $0x4,%eax
  800a7c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a7f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a82:	83 e8 04             	sub    $0x4,%eax
  800a85:	8b 00                	mov    (%eax),%eax
  800a87:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a8a:	eb 1f                	jmp    800aab <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a90:	79 83                	jns    800a15 <vprintfmt+0x54>
				width = 0;
  800a92:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a99:	e9 77 ff ff ff       	jmp    800a15 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a9e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800aa5:	e9 6b ff ff ff       	jmp    800a15 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800aaa:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800aab:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aaf:	0f 89 60 ff ff ff    	jns    800a15 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ab5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ab8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800abb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ac2:	e9 4e ff ff ff       	jmp    800a15 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ac7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800aca:	e9 46 ff ff ff       	jmp    800a15 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800acf:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad2:	83 c0 04             	add    $0x4,%eax
  800ad5:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad8:	8b 45 14             	mov    0x14(%ebp),%eax
  800adb:	83 e8 04             	sub    $0x4,%eax
  800ade:	8b 00                	mov    (%eax),%eax
  800ae0:	83 ec 08             	sub    $0x8,%esp
  800ae3:	ff 75 0c             	pushl  0xc(%ebp)
  800ae6:	50                   	push   %eax
  800ae7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aea:	ff d0                	call   *%eax
  800aec:	83 c4 10             	add    $0x10,%esp
			break;
  800aef:	e9 9b 02 00 00       	jmp    800d8f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800af4:	8b 45 14             	mov    0x14(%ebp),%eax
  800af7:	83 c0 04             	add    $0x4,%eax
  800afa:	89 45 14             	mov    %eax,0x14(%ebp)
  800afd:	8b 45 14             	mov    0x14(%ebp),%eax
  800b00:	83 e8 04             	sub    $0x4,%eax
  800b03:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b05:	85 db                	test   %ebx,%ebx
  800b07:	79 02                	jns    800b0b <vprintfmt+0x14a>
				err = -err;
  800b09:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b0b:	83 fb 64             	cmp    $0x64,%ebx
  800b0e:	7f 0b                	jg     800b1b <vprintfmt+0x15a>
  800b10:	8b 34 9d 80 24 80 00 	mov    0x802480(,%ebx,4),%esi
  800b17:	85 f6                	test   %esi,%esi
  800b19:	75 19                	jne    800b34 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b1b:	53                   	push   %ebx
  800b1c:	68 25 26 80 00       	push   $0x802625
  800b21:	ff 75 0c             	pushl  0xc(%ebp)
  800b24:	ff 75 08             	pushl  0x8(%ebp)
  800b27:	e8 70 02 00 00       	call   800d9c <printfmt>
  800b2c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b2f:	e9 5b 02 00 00       	jmp    800d8f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b34:	56                   	push   %esi
  800b35:	68 2e 26 80 00       	push   $0x80262e
  800b3a:	ff 75 0c             	pushl  0xc(%ebp)
  800b3d:	ff 75 08             	pushl  0x8(%ebp)
  800b40:	e8 57 02 00 00       	call   800d9c <printfmt>
  800b45:	83 c4 10             	add    $0x10,%esp
			break;
  800b48:	e9 42 02 00 00       	jmp    800d8f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b4d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b50:	83 c0 04             	add    $0x4,%eax
  800b53:	89 45 14             	mov    %eax,0x14(%ebp)
  800b56:	8b 45 14             	mov    0x14(%ebp),%eax
  800b59:	83 e8 04             	sub    $0x4,%eax
  800b5c:	8b 30                	mov    (%eax),%esi
  800b5e:	85 f6                	test   %esi,%esi
  800b60:	75 05                	jne    800b67 <vprintfmt+0x1a6>
				p = "(null)";
  800b62:	be 31 26 80 00       	mov    $0x802631,%esi
			if (width > 0 && padc != '-')
  800b67:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b6b:	7e 6d                	jle    800bda <vprintfmt+0x219>
  800b6d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b71:	74 67                	je     800bda <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b76:	83 ec 08             	sub    $0x8,%esp
  800b79:	50                   	push   %eax
  800b7a:	56                   	push   %esi
  800b7b:	e8 1e 03 00 00       	call   800e9e <strnlen>
  800b80:	83 c4 10             	add    $0x10,%esp
  800b83:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b86:	eb 16                	jmp    800b9e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b88:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b8c:	83 ec 08             	sub    $0x8,%esp
  800b8f:	ff 75 0c             	pushl  0xc(%ebp)
  800b92:	50                   	push   %eax
  800b93:	8b 45 08             	mov    0x8(%ebp),%eax
  800b96:	ff d0                	call   *%eax
  800b98:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b9b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b9e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ba2:	7f e4                	jg     800b88 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ba4:	eb 34                	jmp    800bda <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800ba6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800baa:	74 1c                	je     800bc8 <vprintfmt+0x207>
  800bac:	83 fb 1f             	cmp    $0x1f,%ebx
  800baf:	7e 05                	jle    800bb6 <vprintfmt+0x1f5>
  800bb1:	83 fb 7e             	cmp    $0x7e,%ebx
  800bb4:	7e 12                	jle    800bc8 <vprintfmt+0x207>
					putch('?', putdat);
  800bb6:	83 ec 08             	sub    $0x8,%esp
  800bb9:	ff 75 0c             	pushl  0xc(%ebp)
  800bbc:	6a 3f                	push   $0x3f
  800bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc1:	ff d0                	call   *%eax
  800bc3:	83 c4 10             	add    $0x10,%esp
  800bc6:	eb 0f                	jmp    800bd7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bc8:	83 ec 08             	sub    $0x8,%esp
  800bcb:	ff 75 0c             	pushl  0xc(%ebp)
  800bce:	53                   	push   %ebx
  800bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd2:	ff d0                	call   *%eax
  800bd4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bd7:	ff 4d e4             	decl   -0x1c(%ebp)
  800bda:	89 f0                	mov    %esi,%eax
  800bdc:	8d 70 01             	lea    0x1(%eax),%esi
  800bdf:	8a 00                	mov    (%eax),%al
  800be1:	0f be d8             	movsbl %al,%ebx
  800be4:	85 db                	test   %ebx,%ebx
  800be6:	74 24                	je     800c0c <vprintfmt+0x24b>
  800be8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bec:	78 b8                	js     800ba6 <vprintfmt+0x1e5>
  800bee:	ff 4d e0             	decl   -0x20(%ebp)
  800bf1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800bf5:	79 af                	jns    800ba6 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800bf7:	eb 13                	jmp    800c0c <vprintfmt+0x24b>
				putch(' ', putdat);
  800bf9:	83 ec 08             	sub    $0x8,%esp
  800bfc:	ff 75 0c             	pushl  0xc(%ebp)
  800bff:	6a 20                	push   $0x20
  800c01:	8b 45 08             	mov    0x8(%ebp),%eax
  800c04:	ff d0                	call   *%eax
  800c06:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c09:	ff 4d e4             	decl   -0x1c(%ebp)
  800c0c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c10:	7f e7                	jg     800bf9 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c12:	e9 78 01 00 00       	jmp    800d8f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c17:	83 ec 08             	sub    $0x8,%esp
  800c1a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c1d:	8d 45 14             	lea    0x14(%ebp),%eax
  800c20:	50                   	push   %eax
  800c21:	e8 3c fd ff ff       	call   800962 <getint>
  800c26:	83 c4 10             	add    $0x10,%esp
  800c29:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c32:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c35:	85 d2                	test   %edx,%edx
  800c37:	79 23                	jns    800c5c <vprintfmt+0x29b>
				putch('-', putdat);
  800c39:	83 ec 08             	sub    $0x8,%esp
  800c3c:	ff 75 0c             	pushl  0xc(%ebp)
  800c3f:	6a 2d                	push   $0x2d
  800c41:	8b 45 08             	mov    0x8(%ebp),%eax
  800c44:	ff d0                	call   *%eax
  800c46:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c4f:	f7 d8                	neg    %eax
  800c51:	83 d2 00             	adc    $0x0,%edx
  800c54:	f7 da                	neg    %edx
  800c56:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c59:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c5c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c63:	e9 bc 00 00 00       	jmp    800d24 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c68:	83 ec 08             	sub    $0x8,%esp
  800c6b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c6e:	8d 45 14             	lea    0x14(%ebp),%eax
  800c71:	50                   	push   %eax
  800c72:	e8 84 fc ff ff       	call   8008fb <getuint>
  800c77:	83 c4 10             	add    $0x10,%esp
  800c7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c7d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c80:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c87:	e9 98 00 00 00       	jmp    800d24 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c8c:	83 ec 08             	sub    $0x8,%esp
  800c8f:	ff 75 0c             	pushl  0xc(%ebp)
  800c92:	6a 58                	push   $0x58
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	ff d0                	call   *%eax
  800c99:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c9c:	83 ec 08             	sub    $0x8,%esp
  800c9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ca2:	6a 58                	push   $0x58
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	ff d0                	call   *%eax
  800ca9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cac:	83 ec 08             	sub    $0x8,%esp
  800caf:	ff 75 0c             	pushl  0xc(%ebp)
  800cb2:	6a 58                	push   $0x58
  800cb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb7:	ff d0                	call   *%eax
  800cb9:	83 c4 10             	add    $0x10,%esp
			break;
  800cbc:	e9 ce 00 00 00       	jmp    800d8f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cc1:	83 ec 08             	sub    $0x8,%esp
  800cc4:	ff 75 0c             	pushl  0xc(%ebp)
  800cc7:	6a 30                	push   $0x30
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	ff d0                	call   *%eax
  800cce:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cd1:	83 ec 08             	sub    $0x8,%esp
  800cd4:	ff 75 0c             	pushl  0xc(%ebp)
  800cd7:	6a 78                	push   $0x78
  800cd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdc:	ff d0                	call   *%eax
  800cde:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800ce1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ce4:	83 c0 04             	add    $0x4,%eax
  800ce7:	89 45 14             	mov    %eax,0x14(%ebp)
  800cea:	8b 45 14             	mov    0x14(%ebp),%eax
  800ced:	83 e8 04             	sub    $0x4,%eax
  800cf0:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800cf2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cf5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800cfc:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d03:	eb 1f                	jmp    800d24 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d05:	83 ec 08             	sub    $0x8,%esp
  800d08:	ff 75 e8             	pushl  -0x18(%ebp)
  800d0b:	8d 45 14             	lea    0x14(%ebp),%eax
  800d0e:	50                   	push   %eax
  800d0f:	e8 e7 fb ff ff       	call   8008fb <getuint>
  800d14:	83 c4 10             	add    $0x10,%esp
  800d17:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d1a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d1d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d24:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d2b:	83 ec 04             	sub    $0x4,%esp
  800d2e:	52                   	push   %edx
  800d2f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d32:	50                   	push   %eax
  800d33:	ff 75 f4             	pushl  -0xc(%ebp)
  800d36:	ff 75 f0             	pushl  -0x10(%ebp)
  800d39:	ff 75 0c             	pushl  0xc(%ebp)
  800d3c:	ff 75 08             	pushl  0x8(%ebp)
  800d3f:	e8 00 fb ff ff       	call   800844 <printnum>
  800d44:	83 c4 20             	add    $0x20,%esp
			break;
  800d47:	eb 46                	jmp    800d8f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d49:	83 ec 08             	sub    $0x8,%esp
  800d4c:	ff 75 0c             	pushl  0xc(%ebp)
  800d4f:	53                   	push   %ebx
  800d50:	8b 45 08             	mov    0x8(%ebp),%eax
  800d53:	ff d0                	call   *%eax
  800d55:	83 c4 10             	add    $0x10,%esp
			break;
  800d58:	eb 35                	jmp    800d8f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d5a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d61:	eb 2c                	jmp    800d8f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d63:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d6a:	eb 23                	jmp    800d8f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d6c:	83 ec 08             	sub    $0x8,%esp
  800d6f:	ff 75 0c             	pushl  0xc(%ebp)
  800d72:	6a 25                	push   $0x25
  800d74:	8b 45 08             	mov    0x8(%ebp),%eax
  800d77:	ff d0                	call   *%eax
  800d79:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d7c:	ff 4d 10             	decl   0x10(%ebp)
  800d7f:	eb 03                	jmp    800d84 <vprintfmt+0x3c3>
  800d81:	ff 4d 10             	decl   0x10(%ebp)
  800d84:	8b 45 10             	mov    0x10(%ebp),%eax
  800d87:	48                   	dec    %eax
  800d88:	8a 00                	mov    (%eax),%al
  800d8a:	3c 25                	cmp    $0x25,%al
  800d8c:	75 f3                	jne    800d81 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d8e:	90                   	nop
		}
	}
  800d8f:	e9 35 fc ff ff       	jmp    8009c9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d94:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d95:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d98:	5b                   	pop    %ebx
  800d99:	5e                   	pop    %esi
  800d9a:	5d                   	pop    %ebp
  800d9b:	c3                   	ret    

00800d9c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d9c:	55                   	push   %ebp
  800d9d:	89 e5                	mov    %esp,%ebp
  800d9f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800da2:	8d 45 10             	lea    0x10(%ebp),%eax
  800da5:	83 c0 04             	add    $0x4,%eax
  800da8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dab:	8b 45 10             	mov    0x10(%ebp),%eax
  800dae:	ff 75 f4             	pushl  -0xc(%ebp)
  800db1:	50                   	push   %eax
  800db2:	ff 75 0c             	pushl  0xc(%ebp)
  800db5:	ff 75 08             	pushl  0x8(%ebp)
  800db8:	e8 04 fc ff ff       	call   8009c1 <vprintfmt>
  800dbd:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800dc0:	90                   	nop
  800dc1:	c9                   	leave  
  800dc2:	c3                   	ret    

00800dc3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800dc3:	55                   	push   %ebp
  800dc4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800dc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc9:	8b 40 08             	mov    0x8(%eax),%eax
  800dcc:	8d 50 01             	lea    0x1(%eax),%edx
  800dcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800dd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd8:	8b 10                	mov    (%eax),%edx
  800dda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddd:	8b 40 04             	mov    0x4(%eax),%eax
  800de0:	39 c2                	cmp    %eax,%edx
  800de2:	73 12                	jae    800df6 <sprintputch+0x33>
		*b->buf++ = ch;
  800de4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de7:	8b 00                	mov    (%eax),%eax
  800de9:	8d 48 01             	lea    0x1(%eax),%ecx
  800dec:	8b 55 0c             	mov    0xc(%ebp),%edx
  800def:	89 0a                	mov    %ecx,(%edx)
  800df1:	8b 55 08             	mov    0x8(%ebp),%edx
  800df4:	88 10                	mov    %dl,(%eax)
}
  800df6:	90                   	nop
  800df7:	5d                   	pop    %ebp
  800df8:	c3                   	ret    

00800df9 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800df9:	55                   	push   %ebp
  800dfa:	89 e5                	mov    %esp,%ebp
  800dfc:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800dff:	8b 45 08             	mov    0x8(%ebp),%eax
  800e02:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	01 d0                	add    %edx,%eax
  800e10:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e13:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e1a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e1e:	74 06                	je     800e26 <vsnprintf+0x2d>
  800e20:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e24:	7f 07                	jg     800e2d <vsnprintf+0x34>
		return -E_INVAL;
  800e26:	b8 03 00 00 00       	mov    $0x3,%eax
  800e2b:	eb 20                	jmp    800e4d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e2d:	ff 75 14             	pushl  0x14(%ebp)
  800e30:	ff 75 10             	pushl  0x10(%ebp)
  800e33:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e36:	50                   	push   %eax
  800e37:	68 c3 0d 80 00       	push   $0x800dc3
  800e3c:	e8 80 fb ff ff       	call   8009c1 <vprintfmt>
  800e41:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e44:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e47:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e4d:	c9                   	leave  
  800e4e:	c3                   	ret    

00800e4f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e4f:	55                   	push   %ebp
  800e50:	89 e5                	mov    %esp,%ebp
  800e52:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e55:	8d 45 10             	lea    0x10(%ebp),%eax
  800e58:	83 c0 04             	add    $0x4,%eax
  800e5b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e61:	ff 75 f4             	pushl  -0xc(%ebp)
  800e64:	50                   	push   %eax
  800e65:	ff 75 0c             	pushl  0xc(%ebp)
  800e68:	ff 75 08             	pushl  0x8(%ebp)
  800e6b:	e8 89 ff ff ff       	call   800df9 <vsnprintf>
  800e70:	83 c4 10             	add    $0x10,%esp
  800e73:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e76:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e79:	c9                   	leave  
  800e7a:	c3                   	ret    

00800e7b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e7b:	55                   	push   %ebp
  800e7c:	89 e5                	mov    %esp,%ebp
  800e7e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e81:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e88:	eb 06                	jmp    800e90 <strlen+0x15>
		n++;
  800e8a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e8d:	ff 45 08             	incl   0x8(%ebp)
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
  800e93:	8a 00                	mov    (%eax),%al
  800e95:	84 c0                	test   %al,%al
  800e97:	75 f1                	jne    800e8a <strlen+0xf>
		n++;
	return n;
  800e99:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e9c:	c9                   	leave  
  800e9d:	c3                   	ret    

00800e9e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e9e:	55                   	push   %ebp
  800e9f:	89 e5                	mov    %esp,%ebp
  800ea1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ea4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eab:	eb 09                	jmp    800eb6 <strnlen+0x18>
		n++;
  800ead:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eb0:	ff 45 08             	incl   0x8(%ebp)
  800eb3:	ff 4d 0c             	decl   0xc(%ebp)
  800eb6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eba:	74 09                	je     800ec5 <strnlen+0x27>
  800ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebf:	8a 00                	mov    (%eax),%al
  800ec1:	84 c0                	test   %al,%al
  800ec3:	75 e8                	jne    800ead <strnlen+0xf>
		n++;
	return n;
  800ec5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ec8:	c9                   	leave  
  800ec9:	c3                   	ret    

00800eca <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800eca:	55                   	push   %ebp
  800ecb:	89 e5                	mov    %esp,%ebp
  800ecd:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ed0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ed6:	90                   	nop
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	8d 50 01             	lea    0x1(%eax),%edx
  800edd:	89 55 08             	mov    %edx,0x8(%ebp)
  800ee0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ee3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ee6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ee9:	8a 12                	mov    (%edx),%dl
  800eeb:	88 10                	mov    %dl,(%eax)
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	84 c0                	test   %al,%al
  800ef1:	75 e4                	jne    800ed7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ef3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ef6:	c9                   	leave  
  800ef7:	c3                   	ret    

00800ef8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ef8:	55                   	push   %ebp
  800ef9:	89 e5                	mov    %esp,%ebp
  800efb:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f04:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f0b:	eb 1f                	jmp    800f2c <strncpy+0x34>
		*dst++ = *src;
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	8d 50 01             	lea    0x1(%eax),%edx
  800f13:	89 55 08             	mov    %edx,0x8(%ebp)
  800f16:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f19:	8a 12                	mov    (%edx),%dl
  800f1b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f20:	8a 00                	mov    (%eax),%al
  800f22:	84 c0                	test   %al,%al
  800f24:	74 03                	je     800f29 <strncpy+0x31>
			src++;
  800f26:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f29:	ff 45 fc             	incl   -0x4(%ebp)
  800f2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f2f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f32:	72 d9                	jb     800f0d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f34:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f37:	c9                   	leave  
  800f38:	c3                   	ret    

00800f39 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f39:	55                   	push   %ebp
  800f3a:	89 e5                	mov    %esp,%ebp
  800f3c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f45:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f49:	74 30                	je     800f7b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f4b:	eb 16                	jmp    800f63 <strlcpy+0x2a>
			*dst++ = *src++;
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	8d 50 01             	lea    0x1(%eax),%edx
  800f53:	89 55 08             	mov    %edx,0x8(%ebp)
  800f56:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f59:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f5c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f5f:	8a 12                	mov    (%edx),%dl
  800f61:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f63:	ff 4d 10             	decl   0x10(%ebp)
  800f66:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f6a:	74 09                	je     800f75 <strlcpy+0x3c>
  800f6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6f:	8a 00                	mov    (%eax),%al
  800f71:	84 c0                	test   %al,%al
  800f73:	75 d8                	jne    800f4d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f7b:	8b 55 08             	mov    0x8(%ebp),%edx
  800f7e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f81:	29 c2                	sub    %eax,%edx
  800f83:	89 d0                	mov    %edx,%eax
}
  800f85:	c9                   	leave  
  800f86:	c3                   	ret    

00800f87 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f87:	55                   	push   %ebp
  800f88:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f8a:	eb 06                	jmp    800f92 <strcmp+0xb>
		p++, q++;
  800f8c:	ff 45 08             	incl   0x8(%ebp)
  800f8f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8a 00                	mov    (%eax),%al
  800f97:	84 c0                	test   %al,%al
  800f99:	74 0e                	je     800fa9 <strcmp+0x22>
  800f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9e:	8a 10                	mov    (%eax),%dl
  800fa0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa3:	8a 00                	mov    (%eax),%al
  800fa5:	38 c2                	cmp    %al,%dl
  800fa7:	74 e3                	je     800f8c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fac:	8a 00                	mov    (%eax),%al
  800fae:	0f b6 d0             	movzbl %al,%edx
  800fb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb4:	8a 00                	mov    (%eax),%al
  800fb6:	0f b6 c0             	movzbl %al,%eax
  800fb9:	29 c2                	sub    %eax,%edx
  800fbb:	89 d0                	mov    %edx,%eax
}
  800fbd:	5d                   	pop    %ebp
  800fbe:	c3                   	ret    

00800fbf <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fbf:	55                   	push   %ebp
  800fc0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fc2:	eb 09                	jmp    800fcd <strncmp+0xe>
		n--, p++, q++;
  800fc4:	ff 4d 10             	decl   0x10(%ebp)
  800fc7:	ff 45 08             	incl   0x8(%ebp)
  800fca:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fcd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fd1:	74 17                	je     800fea <strncmp+0x2b>
  800fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd6:	8a 00                	mov    (%eax),%al
  800fd8:	84 c0                	test   %al,%al
  800fda:	74 0e                	je     800fea <strncmp+0x2b>
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdf:	8a 10                	mov    (%eax),%dl
  800fe1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe4:	8a 00                	mov    (%eax),%al
  800fe6:	38 c2                	cmp    %al,%dl
  800fe8:	74 da                	je     800fc4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800fea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fee:	75 07                	jne    800ff7 <strncmp+0x38>
		return 0;
  800ff0:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff5:	eb 14                	jmp    80100b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	8a 00                	mov    (%eax),%al
  800ffc:	0f b6 d0             	movzbl %al,%edx
  800fff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801002:	8a 00                	mov    (%eax),%al
  801004:	0f b6 c0             	movzbl %al,%eax
  801007:	29 c2                	sub    %eax,%edx
  801009:	89 d0                	mov    %edx,%eax
}
  80100b:	5d                   	pop    %ebp
  80100c:	c3                   	ret    

0080100d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80100d:	55                   	push   %ebp
  80100e:	89 e5                	mov    %esp,%ebp
  801010:	83 ec 04             	sub    $0x4,%esp
  801013:	8b 45 0c             	mov    0xc(%ebp),%eax
  801016:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801019:	eb 12                	jmp    80102d <strchr+0x20>
		if (*s == c)
  80101b:	8b 45 08             	mov    0x8(%ebp),%eax
  80101e:	8a 00                	mov    (%eax),%al
  801020:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801023:	75 05                	jne    80102a <strchr+0x1d>
			return (char *) s;
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	eb 11                	jmp    80103b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80102a:	ff 45 08             	incl   0x8(%ebp)
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8a 00                	mov    (%eax),%al
  801032:	84 c0                	test   %al,%al
  801034:	75 e5                	jne    80101b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801036:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80103b:	c9                   	leave  
  80103c:	c3                   	ret    

0080103d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80103d:	55                   	push   %ebp
  80103e:	89 e5                	mov    %esp,%ebp
  801040:	83 ec 04             	sub    $0x4,%esp
  801043:	8b 45 0c             	mov    0xc(%ebp),%eax
  801046:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801049:	eb 0d                	jmp    801058 <strfind+0x1b>
		if (*s == c)
  80104b:	8b 45 08             	mov    0x8(%ebp),%eax
  80104e:	8a 00                	mov    (%eax),%al
  801050:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801053:	74 0e                	je     801063 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801055:	ff 45 08             	incl   0x8(%ebp)
  801058:	8b 45 08             	mov    0x8(%ebp),%eax
  80105b:	8a 00                	mov    (%eax),%al
  80105d:	84 c0                	test   %al,%al
  80105f:	75 ea                	jne    80104b <strfind+0xe>
  801061:	eb 01                	jmp    801064 <strfind+0x27>
		if (*s == c)
			break;
  801063:	90                   	nop
	return (char *) s;
  801064:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801067:	c9                   	leave  
  801068:	c3                   	ret    

00801069 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801069:	55                   	push   %ebp
  80106a:	89 e5                	mov    %esp,%ebp
  80106c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80106f:	8b 45 08             	mov    0x8(%ebp),%eax
  801072:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801075:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801079:	76 63                	jbe    8010de <memset+0x75>
		uint64 data_block = c;
  80107b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107e:	99                   	cltd   
  80107f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801082:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801085:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801088:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80108b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80108f:	c1 e0 08             	shl    $0x8,%eax
  801092:	09 45 f0             	or     %eax,-0x10(%ebp)
  801095:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801098:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80109b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80109e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010a2:	c1 e0 10             	shl    $0x10,%eax
  8010a5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010a8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b1:	89 c2                	mov    %eax,%edx
  8010b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8010b8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010bb:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010be:	eb 18                	jmp    8010d8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010c0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010c3:	8d 41 08             	lea    0x8(%ecx),%eax
  8010c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010cc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010cf:	89 01                	mov    %eax,(%ecx)
  8010d1:	89 51 04             	mov    %edx,0x4(%ecx)
  8010d4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010d8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010dc:	77 e2                	ja     8010c0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010de:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010e2:	74 23                	je     801107 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010ea:	eb 0e                	jmp    8010fa <memset+0x91>
			*p8++ = (uint8)c;
  8010ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ef:	8d 50 01             	lea    0x1(%eax),%edx
  8010f2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010f8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8010fa:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fd:	8d 50 ff             	lea    -0x1(%eax),%edx
  801100:	89 55 10             	mov    %edx,0x10(%ebp)
  801103:	85 c0                	test   %eax,%eax
  801105:	75 e5                	jne    8010ec <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801107:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80110a:	c9                   	leave  
  80110b:	c3                   	ret    

0080110c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80110c:	55                   	push   %ebp
  80110d:	89 e5                	mov    %esp,%ebp
  80110f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801112:	8b 45 0c             	mov    0xc(%ebp),%eax
  801115:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
  80111b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80111e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801122:	76 24                	jbe    801148 <memcpy+0x3c>
		while(n >= 8){
  801124:	eb 1c                	jmp    801142 <memcpy+0x36>
			*d64 = *s64;
  801126:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801129:	8b 50 04             	mov    0x4(%eax),%edx
  80112c:	8b 00                	mov    (%eax),%eax
  80112e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801131:	89 01                	mov    %eax,(%ecx)
  801133:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801136:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80113a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80113e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801142:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801146:	77 de                	ja     801126 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801148:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80114c:	74 31                	je     80117f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80114e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801151:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801154:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801157:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80115a:	eb 16                	jmp    801172 <memcpy+0x66>
			*d8++ = *s8++;
  80115c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115f:	8d 50 01             	lea    0x1(%eax),%edx
  801162:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801165:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801168:	8d 4a 01             	lea    0x1(%edx),%ecx
  80116b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80116e:	8a 12                	mov    (%edx),%dl
  801170:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801172:	8b 45 10             	mov    0x10(%ebp),%eax
  801175:	8d 50 ff             	lea    -0x1(%eax),%edx
  801178:	89 55 10             	mov    %edx,0x10(%ebp)
  80117b:	85 c0                	test   %eax,%eax
  80117d:	75 dd                	jne    80115c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801182:	c9                   	leave  
  801183:	c3                   	ret    

00801184 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801184:	55                   	push   %ebp
  801185:	89 e5                	mov    %esp,%ebp
  801187:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80118a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801196:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801199:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80119c:	73 50                	jae    8011ee <memmove+0x6a>
  80119e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a4:	01 d0                	add    %edx,%eax
  8011a6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011a9:	76 43                	jbe    8011ee <memmove+0x6a>
		s += n;
  8011ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ae:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011b7:	eb 10                	jmp    8011c9 <memmove+0x45>
			*--d = *--s;
  8011b9:	ff 4d f8             	decl   -0x8(%ebp)
  8011bc:	ff 4d fc             	decl   -0x4(%ebp)
  8011bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c2:	8a 10                	mov    (%eax),%dl
  8011c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011cc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011cf:	89 55 10             	mov    %edx,0x10(%ebp)
  8011d2:	85 c0                	test   %eax,%eax
  8011d4:	75 e3                	jne    8011b9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011d6:	eb 23                	jmp    8011fb <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011db:	8d 50 01             	lea    0x1(%eax),%edx
  8011de:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011e1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011e4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011e7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8011ea:	8a 12                	mov    (%edx),%dl
  8011ec:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8011ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011f4:	89 55 10             	mov    %edx,0x10(%ebp)
  8011f7:	85 c0                	test   %eax,%eax
  8011f9:	75 dd                	jne    8011d8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011fe:	c9                   	leave  
  8011ff:	c3                   	ret    

00801200 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801200:	55                   	push   %ebp
  801201:	89 e5                	mov    %esp,%ebp
  801203:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801206:	8b 45 08             	mov    0x8(%ebp),%eax
  801209:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80120c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801212:	eb 2a                	jmp    80123e <memcmp+0x3e>
		if (*s1 != *s2)
  801214:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801217:	8a 10                	mov    (%eax),%dl
  801219:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121c:	8a 00                	mov    (%eax),%al
  80121e:	38 c2                	cmp    %al,%dl
  801220:	74 16                	je     801238 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801222:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801225:	8a 00                	mov    (%eax),%al
  801227:	0f b6 d0             	movzbl %al,%edx
  80122a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122d:	8a 00                	mov    (%eax),%al
  80122f:	0f b6 c0             	movzbl %al,%eax
  801232:	29 c2                	sub    %eax,%edx
  801234:	89 d0                	mov    %edx,%eax
  801236:	eb 18                	jmp    801250 <memcmp+0x50>
		s1++, s2++;
  801238:	ff 45 fc             	incl   -0x4(%ebp)
  80123b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80123e:	8b 45 10             	mov    0x10(%ebp),%eax
  801241:	8d 50 ff             	lea    -0x1(%eax),%edx
  801244:	89 55 10             	mov    %edx,0x10(%ebp)
  801247:	85 c0                	test   %eax,%eax
  801249:	75 c9                	jne    801214 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80124b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801250:	c9                   	leave  
  801251:	c3                   	ret    

00801252 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801252:	55                   	push   %ebp
  801253:	89 e5                	mov    %esp,%ebp
  801255:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801258:	8b 55 08             	mov    0x8(%ebp),%edx
  80125b:	8b 45 10             	mov    0x10(%ebp),%eax
  80125e:	01 d0                	add    %edx,%eax
  801260:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801263:	eb 15                	jmp    80127a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801265:	8b 45 08             	mov    0x8(%ebp),%eax
  801268:	8a 00                	mov    (%eax),%al
  80126a:	0f b6 d0             	movzbl %al,%edx
  80126d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801270:	0f b6 c0             	movzbl %al,%eax
  801273:	39 c2                	cmp    %eax,%edx
  801275:	74 0d                	je     801284 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801277:	ff 45 08             	incl   0x8(%ebp)
  80127a:	8b 45 08             	mov    0x8(%ebp),%eax
  80127d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801280:	72 e3                	jb     801265 <memfind+0x13>
  801282:	eb 01                	jmp    801285 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801284:	90                   	nop
	return (void *) s;
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801288:	c9                   	leave  
  801289:	c3                   	ret    

0080128a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80128a:	55                   	push   %ebp
  80128b:	89 e5                	mov    %esp,%ebp
  80128d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801290:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801297:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80129e:	eb 03                	jmp    8012a3 <strtol+0x19>
		s++;
  8012a0:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a6:	8a 00                	mov    (%eax),%al
  8012a8:	3c 20                	cmp    $0x20,%al
  8012aa:	74 f4                	je     8012a0 <strtol+0x16>
  8012ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8012af:	8a 00                	mov    (%eax),%al
  8012b1:	3c 09                	cmp    $0x9,%al
  8012b3:	74 eb                	je     8012a0 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b8:	8a 00                	mov    (%eax),%al
  8012ba:	3c 2b                	cmp    $0x2b,%al
  8012bc:	75 05                	jne    8012c3 <strtol+0x39>
		s++;
  8012be:	ff 45 08             	incl   0x8(%ebp)
  8012c1:	eb 13                	jmp    8012d6 <strtol+0x4c>
	else if (*s == '-')
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	8a 00                	mov    (%eax),%al
  8012c8:	3c 2d                	cmp    $0x2d,%al
  8012ca:	75 0a                	jne    8012d6 <strtol+0x4c>
		s++, neg = 1;
  8012cc:	ff 45 08             	incl   0x8(%ebp)
  8012cf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012d6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012da:	74 06                	je     8012e2 <strtol+0x58>
  8012dc:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012e0:	75 20                	jne    801302 <strtol+0x78>
  8012e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e5:	8a 00                	mov    (%eax),%al
  8012e7:	3c 30                	cmp    $0x30,%al
  8012e9:	75 17                	jne    801302 <strtol+0x78>
  8012eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ee:	40                   	inc    %eax
  8012ef:	8a 00                	mov    (%eax),%al
  8012f1:	3c 78                	cmp    $0x78,%al
  8012f3:	75 0d                	jne    801302 <strtol+0x78>
		s += 2, base = 16;
  8012f5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8012f9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801300:	eb 28                	jmp    80132a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801302:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801306:	75 15                	jne    80131d <strtol+0x93>
  801308:	8b 45 08             	mov    0x8(%ebp),%eax
  80130b:	8a 00                	mov    (%eax),%al
  80130d:	3c 30                	cmp    $0x30,%al
  80130f:	75 0c                	jne    80131d <strtol+0x93>
		s++, base = 8;
  801311:	ff 45 08             	incl   0x8(%ebp)
  801314:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80131b:	eb 0d                	jmp    80132a <strtol+0xa0>
	else if (base == 0)
  80131d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801321:	75 07                	jne    80132a <strtol+0xa0>
		base = 10;
  801323:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	8a 00                	mov    (%eax),%al
  80132f:	3c 2f                	cmp    $0x2f,%al
  801331:	7e 19                	jle    80134c <strtol+0xc2>
  801333:	8b 45 08             	mov    0x8(%ebp),%eax
  801336:	8a 00                	mov    (%eax),%al
  801338:	3c 39                	cmp    $0x39,%al
  80133a:	7f 10                	jg     80134c <strtol+0xc2>
			dig = *s - '0';
  80133c:	8b 45 08             	mov    0x8(%ebp),%eax
  80133f:	8a 00                	mov    (%eax),%al
  801341:	0f be c0             	movsbl %al,%eax
  801344:	83 e8 30             	sub    $0x30,%eax
  801347:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80134a:	eb 42                	jmp    80138e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80134c:	8b 45 08             	mov    0x8(%ebp),%eax
  80134f:	8a 00                	mov    (%eax),%al
  801351:	3c 60                	cmp    $0x60,%al
  801353:	7e 19                	jle    80136e <strtol+0xe4>
  801355:	8b 45 08             	mov    0x8(%ebp),%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	3c 7a                	cmp    $0x7a,%al
  80135c:	7f 10                	jg     80136e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80135e:	8b 45 08             	mov    0x8(%ebp),%eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	0f be c0             	movsbl %al,%eax
  801366:	83 e8 57             	sub    $0x57,%eax
  801369:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80136c:	eb 20                	jmp    80138e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80136e:	8b 45 08             	mov    0x8(%ebp),%eax
  801371:	8a 00                	mov    (%eax),%al
  801373:	3c 40                	cmp    $0x40,%al
  801375:	7e 39                	jle    8013b0 <strtol+0x126>
  801377:	8b 45 08             	mov    0x8(%ebp),%eax
  80137a:	8a 00                	mov    (%eax),%al
  80137c:	3c 5a                	cmp    $0x5a,%al
  80137e:	7f 30                	jg     8013b0 <strtol+0x126>
			dig = *s - 'A' + 10;
  801380:	8b 45 08             	mov    0x8(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	0f be c0             	movsbl %al,%eax
  801388:	83 e8 37             	sub    $0x37,%eax
  80138b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80138e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801391:	3b 45 10             	cmp    0x10(%ebp),%eax
  801394:	7d 19                	jge    8013af <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801396:	ff 45 08             	incl   0x8(%ebp)
  801399:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80139c:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013a0:	89 c2                	mov    %eax,%edx
  8013a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013a5:	01 d0                	add    %edx,%eax
  8013a7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013aa:	e9 7b ff ff ff       	jmp    80132a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013af:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013b0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013b4:	74 08                	je     8013be <strtol+0x134>
		*endptr = (char *) s;
  8013b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8013bc:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013be:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013c2:	74 07                	je     8013cb <strtol+0x141>
  8013c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c7:	f7 d8                	neg    %eax
  8013c9:	eb 03                	jmp    8013ce <strtol+0x144>
  8013cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013ce:	c9                   	leave  
  8013cf:	c3                   	ret    

008013d0 <ltostr>:

void
ltostr(long value, char *str)
{
  8013d0:	55                   	push   %ebp
  8013d1:	89 e5                	mov    %esp,%ebp
  8013d3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013d6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013dd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013e4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013e8:	79 13                	jns    8013fd <ltostr+0x2d>
	{
		neg = 1;
  8013ea:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8013f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8013f7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8013fa:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8013fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801400:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801405:	99                   	cltd   
  801406:	f7 f9                	idiv   %ecx
  801408:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80140b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80140e:	8d 50 01             	lea    0x1(%eax),%edx
  801411:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801414:	89 c2                	mov    %eax,%edx
  801416:	8b 45 0c             	mov    0xc(%ebp),%eax
  801419:	01 d0                	add    %edx,%eax
  80141b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80141e:	83 c2 30             	add    $0x30,%edx
  801421:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801423:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801426:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80142b:	f7 e9                	imul   %ecx
  80142d:	c1 fa 02             	sar    $0x2,%edx
  801430:	89 c8                	mov    %ecx,%eax
  801432:	c1 f8 1f             	sar    $0x1f,%eax
  801435:	29 c2                	sub    %eax,%edx
  801437:	89 d0                	mov    %edx,%eax
  801439:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80143c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801440:	75 bb                	jne    8013fd <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801442:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801449:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80144c:	48                   	dec    %eax
  80144d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801450:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801454:	74 3d                	je     801493 <ltostr+0xc3>
		start = 1 ;
  801456:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80145d:	eb 34                	jmp    801493 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80145f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801462:	8b 45 0c             	mov    0xc(%ebp),%eax
  801465:	01 d0                	add    %edx,%eax
  801467:	8a 00                	mov    (%eax),%al
  801469:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80146c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80146f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801472:	01 c2                	add    %eax,%edx
  801474:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801477:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147a:	01 c8                	add    %ecx,%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801480:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801483:	8b 45 0c             	mov    0xc(%ebp),%eax
  801486:	01 c2                	add    %eax,%edx
  801488:	8a 45 eb             	mov    -0x15(%ebp),%al
  80148b:	88 02                	mov    %al,(%edx)
		start++ ;
  80148d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801490:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801493:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801496:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801499:	7c c4                	jl     80145f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80149b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80149e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a1:	01 d0                	add    %edx,%eax
  8014a3:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014a6:	90                   	nop
  8014a7:	c9                   	leave  
  8014a8:	c3                   	ret    

008014a9 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014a9:	55                   	push   %ebp
  8014aa:	89 e5                	mov    %esp,%ebp
  8014ac:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014af:	ff 75 08             	pushl  0x8(%ebp)
  8014b2:	e8 c4 f9 ff ff       	call   800e7b <strlen>
  8014b7:	83 c4 04             	add    $0x4,%esp
  8014ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014bd:	ff 75 0c             	pushl  0xc(%ebp)
  8014c0:	e8 b6 f9 ff ff       	call   800e7b <strlen>
  8014c5:	83 c4 04             	add    $0x4,%esp
  8014c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014cb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014d2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014d9:	eb 17                	jmp    8014f2 <strcconcat+0x49>
		final[s] = str1[s] ;
  8014db:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014de:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e1:	01 c2                	add    %eax,%edx
  8014e3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	01 c8                	add    %ecx,%eax
  8014eb:	8a 00                	mov    (%eax),%al
  8014ed:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8014ef:	ff 45 fc             	incl   -0x4(%ebp)
  8014f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014f5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8014f8:	7c e1                	jl     8014db <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8014fa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801501:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801508:	eb 1f                	jmp    801529 <strcconcat+0x80>
		final[s++] = str2[i] ;
  80150a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150d:	8d 50 01             	lea    0x1(%eax),%edx
  801510:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801513:	89 c2                	mov    %eax,%edx
  801515:	8b 45 10             	mov    0x10(%ebp),%eax
  801518:	01 c2                	add    %eax,%edx
  80151a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80151d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801520:	01 c8                	add    %ecx,%eax
  801522:	8a 00                	mov    (%eax),%al
  801524:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801526:	ff 45 f8             	incl   -0x8(%ebp)
  801529:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80152c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80152f:	7c d9                	jl     80150a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801531:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801534:	8b 45 10             	mov    0x10(%ebp),%eax
  801537:	01 d0                	add    %edx,%eax
  801539:	c6 00 00             	movb   $0x0,(%eax)
}
  80153c:	90                   	nop
  80153d:	c9                   	leave  
  80153e:	c3                   	ret    

0080153f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80153f:	55                   	push   %ebp
  801540:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801542:	8b 45 14             	mov    0x14(%ebp),%eax
  801545:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80154b:	8b 45 14             	mov    0x14(%ebp),%eax
  80154e:	8b 00                	mov    (%eax),%eax
  801550:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801557:	8b 45 10             	mov    0x10(%ebp),%eax
  80155a:	01 d0                	add    %edx,%eax
  80155c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801562:	eb 0c                	jmp    801570 <strsplit+0x31>
			*string++ = 0;
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	8d 50 01             	lea    0x1(%eax),%edx
  80156a:	89 55 08             	mov    %edx,0x8(%ebp)
  80156d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801570:	8b 45 08             	mov    0x8(%ebp),%eax
  801573:	8a 00                	mov    (%eax),%al
  801575:	84 c0                	test   %al,%al
  801577:	74 18                	je     801591 <strsplit+0x52>
  801579:	8b 45 08             	mov    0x8(%ebp),%eax
  80157c:	8a 00                	mov    (%eax),%al
  80157e:	0f be c0             	movsbl %al,%eax
  801581:	50                   	push   %eax
  801582:	ff 75 0c             	pushl  0xc(%ebp)
  801585:	e8 83 fa ff ff       	call   80100d <strchr>
  80158a:	83 c4 08             	add    $0x8,%esp
  80158d:	85 c0                	test   %eax,%eax
  80158f:	75 d3                	jne    801564 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801591:	8b 45 08             	mov    0x8(%ebp),%eax
  801594:	8a 00                	mov    (%eax),%al
  801596:	84 c0                	test   %al,%al
  801598:	74 5a                	je     8015f4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80159a:	8b 45 14             	mov    0x14(%ebp),%eax
  80159d:	8b 00                	mov    (%eax),%eax
  80159f:	83 f8 0f             	cmp    $0xf,%eax
  8015a2:	75 07                	jne    8015ab <strsplit+0x6c>
		{
			return 0;
  8015a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8015a9:	eb 66                	jmp    801611 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8015ae:	8b 00                	mov    (%eax),%eax
  8015b0:	8d 48 01             	lea    0x1(%eax),%ecx
  8015b3:	8b 55 14             	mov    0x14(%ebp),%edx
  8015b6:	89 0a                	mov    %ecx,(%edx)
  8015b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c2:	01 c2                	add    %eax,%edx
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015c9:	eb 03                	jmp    8015ce <strsplit+0x8f>
			string++;
  8015cb:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d1:	8a 00                	mov    (%eax),%al
  8015d3:	84 c0                	test   %al,%al
  8015d5:	74 8b                	je     801562 <strsplit+0x23>
  8015d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015da:	8a 00                	mov    (%eax),%al
  8015dc:	0f be c0             	movsbl %al,%eax
  8015df:	50                   	push   %eax
  8015e0:	ff 75 0c             	pushl  0xc(%ebp)
  8015e3:	e8 25 fa ff ff       	call   80100d <strchr>
  8015e8:	83 c4 08             	add    $0x8,%esp
  8015eb:	85 c0                	test   %eax,%eax
  8015ed:	74 dc                	je     8015cb <strsplit+0x8c>
			string++;
	}
  8015ef:	e9 6e ff ff ff       	jmp    801562 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8015f4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8015f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f8:	8b 00                	mov    (%eax),%eax
  8015fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801601:	8b 45 10             	mov    0x10(%ebp),%eax
  801604:	01 d0                	add    %edx,%eax
  801606:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80160c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801611:	c9                   	leave  
  801612:	c3                   	ret    

00801613 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801613:	55                   	push   %ebp
  801614:	89 e5                	mov    %esp,%ebp
  801616:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801619:	8b 45 08             	mov    0x8(%ebp),%eax
  80161c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80161f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801626:	eb 4a                	jmp    801672 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801628:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80162b:	8b 45 08             	mov    0x8(%ebp),%eax
  80162e:	01 c2                	add    %eax,%edx
  801630:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801633:	8b 45 0c             	mov    0xc(%ebp),%eax
  801636:	01 c8                	add    %ecx,%eax
  801638:	8a 00                	mov    (%eax),%al
  80163a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80163c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80163f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801642:	01 d0                	add    %edx,%eax
  801644:	8a 00                	mov    (%eax),%al
  801646:	3c 40                	cmp    $0x40,%al
  801648:	7e 25                	jle    80166f <str2lower+0x5c>
  80164a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80164d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801650:	01 d0                	add    %edx,%eax
  801652:	8a 00                	mov    (%eax),%al
  801654:	3c 5a                	cmp    $0x5a,%al
  801656:	7f 17                	jg     80166f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801658:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165b:	8b 45 08             	mov    0x8(%ebp),%eax
  80165e:	01 d0                	add    %edx,%eax
  801660:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801663:	8b 55 08             	mov    0x8(%ebp),%edx
  801666:	01 ca                	add    %ecx,%edx
  801668:	8a 12                	mov    (%edx),%dl
  80166a:	83 c2 20             	add    $0x20,%edx
  80166d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80166f:	ff 45 fc             	incl   -0x4(%ebp)
  801672:	ff 75 0c             	pushl  0xc(%ebp)
  801675:	e8 01 f8 ff ff       	call   800e7b <strlen>
  80167a:	83 c4 04             	add    $0x4,%esp
  80167d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801680:	7f a6                	jg     801628 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801682:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
  80168a:	57                   	push   %edi
  80168b:	56                   	push   %esi
  80168c:	53                   	push   %ebx
  80168d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	8b 55 0c             	mov    0xc(%ebp),%edx
  801696:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801699:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80169c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80169f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016a2:	cd 30                	int    $0x30
  8016a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016aa:	83 c4 10             	add    $0x10,%esp
  8016ad:	5b                   	pop    %ebx
  8016ae:	5e                   	pop    %esi
  8016af:	5f                   	pop    %edi
  8016b0:	5d                   	pop    %ebp
  8016b1:	c3                   	ret    

008016b2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016b2:	55                   	push   %ebp
  8016b3:	89 e5                	mov    %esp,%ebp
  8016b5:	83 ec 04             	sub    $0x4,%esp
  8016b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016bb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016be:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016c1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c8:	6a 00                	push   $0x0
  8016ca:	51                   	push   %ecx
  8016cb:	52                   	push   %edx
  8016cc:	ff 75 0c             	pushl  0xc(%ebp)
  8016cf:	50                   	push   %eax
  8016d0:	6a 00                	push   $0x0
  8016d2:	e8 b0 ff ff ff       	call   801687 <syscall>
  8016d7:	83 c4 18             	add    $0x18,%esp
}
  8016da:	90                   	nop
  8016db:	c9                   	leave  
  8016dc:	c3                   	ret    

008016dd <sys_cgetc>:

int
sys_cgetc(void)
{
  8016dd:	55                   	push   %ebp
  8016de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 02                	push   $0x2
  8016ec:	e8 96 ff ff ff       	call   801687 <syscall>
  8016f1:	83 c4 18             	add    $0x18,%esp
}
  8016f4:	c9                   	leave  
  8016f5:	c3                   	ret    

008016f6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8016f6:	55                   	push   %ebp
  8016f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 03                	push   $0x3
  801705:	e8 7d ff ff ff       	call   801687 <syscall>
  80170a:	83 c4 18             	add    $0x18,%esp
}
  80170d:	90                   	nop
  80170e:	c9                   	leave  
  80170f:	c3                   	ret    

00801710 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801710:	55                   	push   %ebp
  801711:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 04                	push   $0x4
  80171f:	e8 63 ff ff ff       	call   801687 <syscall>
  801724:	83 c4 18             	add    $0x18,%esp
}
  801727:	90                   	nop
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80172d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801730:	8b 45 08             	mov    0x8(%ebp),%eax
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	52                   	push   %edx
  80173a:	50                   	push   %eax
  80173b:	6a 08                	push   $0x8
  80173d:	e8 45 ff ff ff       	call   801687 <syscall>
  801742:	83 c4 18             	add    $0x18,%esp
}
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
  80174a:	56                   	push   %esi
  80174b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80174c:	8b 75 18             	mov    0x18(%ebp),%esi
  80174f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801752:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801755:	8b 55 0c             	mov    0xc(%ebp),%edx
  801758:	8b 45 08             	mov    0x8(%ebp),%eax
  80175b:	56                   	push   %esi
  80175c:	53                   	push   %ebx
  80175d:	51                   	push   %ecx
  80175e:	52                   	push   %edx
  80175f:	50                   	push   %eax
  801760:	6a 09                	push   $0x9
  801762:	e8 20 ff ff ff       	call   801687 <syscall>
  801767:	83 c4 18             	add    $0x18,%esp
}
  80176a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80176d:	5b                   	pop    %ebx
  80176e:	5e                   	pop    %esi
  80176f:	5d                   	pop    %ebp
  801770:	c3                   	ret    

00801771 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801771:	55                   	push   %ebp
  801772:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	ff 75 08             	pushl  0x8(%ebp)
  80177f:	6a 0a                	push   $0xa
  801781:	e8 01 ff ff ff       	call   801687 <syscall>
  801786:	83 c4 18             	add    $0x18,%esp
}
  801789:	c9                   	leave  
  80178a:	c3                   	ret    

0080178b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80178b:	55                   	push   %ebp
  80178c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80178e:	6a 00                	push   $0x0
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	ff 75 0c             	pushl  0xc(%ebp)
  801797:	ff 75 08             	pushl  0x8(%ebp)
  80179a:	6a 0b                	push   $0xb
  80179c:	e8 e6 fe ff ff       	call   801687 <syscall>
  8017a1:	83 c4 18             	add    $0x18,%esp
}
  8017a4:	c9                   	leave  
  8017a5:	c3                   	ret    

008017a6 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017a6:	55                   	push   %ebp
  8017a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 00                	push   $0x0
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 0c                	push   $0xc
  8017b5:	e8 cd fe ff ff       	call   801687 <syscall>
  8017ba:	83 c4 18             	add    $0x18,%esp
}
  8017bd:	c9                   	leave  
  8017be:	c3                   	ret    

008017bf <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017bf:	55                   	push   %ebp
  8017c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 00                	push   $0x0
  8017cc:	6a 0d                	push   $0xd
  8017ce:	e8 b4 fe ff ff       	call   801687 <syscall>
  8017d3:	83 c4 18             	add    $0x18,%esp
}
  8017d6:	c9                   	leave  
  8017d7:	c3                   	ret    

008017d8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017d8:	55                   	push   %ebp
  8017d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 0e                	push   $0xe
  8017e7:	e8 9b fe ff ff       	call   801687 <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 0f                	push   $0xf
  801800:	e8 82 fe ff ff       	call   801687 <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
}
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	ff 75 08             	pushl  0x8(%ebp)
  801818:	6a 10                	push   $0x10
  80181a:	e8 68 fe ff ff       	call   801687 <syscall>
  80181f:	83 c4 18             	add    $0x18,%esp
}
  801822:	c9                   	leave  
  801823:	c3                   	ret    

00801824 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801824:	55                   	push   %ebp
  801825:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 11                	push   $0x11
  801833:	e8 4f fe ff ff       	call   801687 <syscall>
  801838:	83 c4 18             	add    $0x18,%esp
}
  80183b:	90                   	nop
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <sys_cputc>:

void
sys_cputc(const char c)
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
  801841:	83 ec 04             	sub    $0x4,%esp
  801844:	8b 45 08             	mov    0x8(%ebp),%eax
  801847:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80184a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	50                   	push   %eax
  801857:	6a 01                	push   $0x1
  801859:	e8 29 fe ff ff       	call   801687 <syscall>
  80185e:	83 c4 18             	add    $0x18,%esp
}
  801861:	90                   	nop
  801862:	c9                   	leave  
  801863:	c3                   	ret    

00801864 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801864:	55                   	push   %ebp
  801865:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 14                	push   $0x14
  801873:	e8 0f fe ff ff       	call   801687 <syscall>
  801878:	83 c4 18             	add    $0x18,%esp
}
  80187b:	90                   	nop
  80187c:	c9                   	leave  
  80187d:	c3                   	ret    

0080187e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80187e:	55                   	push   %ebp
  80187f:	89 e5                	mov    %esp,%ebp
  801881:	83 ec 04             	sub    $0x4,%esp
  801884:	8b 45 10             	mov    0x10(%ebp),%eax
  801887:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80188a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80188d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801891:	8b 45 08             	mov    0x8(%ebp),%eax
  801894:	6a 00                	push   $0x0
  801896:	51                   	push   %ecx
  801897:	52                   	push   %edx
  801898:	ff 75 0c             	pushl  0xc(%ebp)
  80189b:	50                   	push   %eax
  80189c:	6a 15                	push   $0x15
  80189e:	e8 e4 fd ff ff       	call   801687 <syscall>
  8018a3:	83 c4 18             	add    $0x18,%esp
}
  8018a6:	c9                   	leave  
  8018a7:	c3                   	ret    

008018a8 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018a8:	55                   	push   %ebp
  8018a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018ab:	8b 55 10             	mov    0x10(%ebp),%edx
  8018ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	52                   	push   %edx
  8018b6:	50                   	push   %eax
  8018b7:	ff 75 08             	pushl  0x8(%ebp)
  8018ba:	6a 16                	push   $0x16
  8018bc:	e8 c6 fd ff ff       	call   801687 <syscall>
  8018c1:	83 c4 18             	add    $0x18,%esp
}
  8018c4:	c9                   	leave  
  8018c5:	c3                   	ret    

008018c6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018c6:	55                   	push   %ebp
  8018c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	6a 00                	push   $0x0
  8018d5:	52                   	push   %edx
  8018d6:	50                   	push   %eax
  8018d7:	6a 17                	push   $0x17
  8018d9:	e8 a9 fd ff ff       	call   801687 <syscall>
  8018de:	83 c4 18             	add    $0x18,%esp
}
  8018e1:	c9                   	leave  
  8018e2:	c3                   	ret    

008018e3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018e3:	55                   	push   %ebp
  8018e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 00                	push   $0x0
  8018f2:	52                   	push   %edx
  8018f3:	50                   	push   %eax
  8018f4:	6a 18                	push   $0x18
  8018f6:	e8 8c fd ff ff       	call   801687 <syscall>
  8018fb:	83 c4 18             	add    $0x18,%esp
}
  8018fe:	c9                   	leave  
  8018ff:	c3                   	ret    

00801900 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801900:	55                   	push   %ebp
  801901:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801903:	8b 45 08             	mov    0x8(%ebp),%eax
  801906:	6a 00                	push   $0x0
  801908:	ff 75 14             	pushl  0x14(%ebp)
  80190b:	ff 75 10             	pushl  0x10(%ebp)
  80190e:	ff 75 0c             	pushl  0xc(%ebp)
  801911:	50                   	push   %eax
  801912:	6a 19                	push   $0x19
  801914:	e8 6e fd ff ff       	call   801687 <syscall>
  801919:	83 c4 18             	add    $0x18,%esp
}
  80191c:	c9                   	leave  
  80191d:	c3                   	ret    

0080191e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80191e:	55                   	push   %ebp
  80191f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801921:	8b 45 08             	mov    0x8(%ebp),%eax
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	6a 00                	push   $0x0
  80192a:	6a 00                	push   $0x0
  80192c:	50                   	push   %eax
  80192d:	6a 1a                	push   $0x1a
  80192f:	e8 53 fd ff ff       	call   801687 <syscall>
  801934:	83 c4 18             	add    $0x18,%esp
}
  801937:	90                   	nop
  801938:	c9                   	leave  
  801939:	c3                   	ret    

0080193a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80193a:	55                   	push   %ebp
  80193b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	6a 00                	push   $0x0
  801948:	50                   	push   %eax
  801949:	6a 1b                	push   $0x1b
  80194b:	e8 37 fd ff ff       	call   801687 <syscall>
  801950:	83 c4 18             	add    $0x18,%esp
}
  801953:	c9                   	leave  
  801954:	c3                   	ret    

00801955 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801955:	55                   	push   %ebp
  801956:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801958:	6a 00                	push   $0x0
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	6a 05                	push   $0x5
  801964:	e8 1e fd ff ff       	call   801687 <syscall>
  801969:	83 c4 18             	add    $0x18,%esp
}
  80196c:	c9                   	leave  
  80196d:	c3                   	ret    

0080196e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80196e:	55                   	push   %ebp
  80196f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	6a 00                	push   $0x0
  80197b:	6a 06                	push   $0x6
  80197d:	e8 05 fd ff ff       	call   801687 <syscall>
  801982:	83 c4 18             	add    $0x18,%esp
}
  801985:	c9                   	leave  
  801986:	c3                   	ret    

00801987 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801987:	55                   	push   %ebp
  801988:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	6a 00                	push   $0x0
  801994:	6a 07                	push   $0x7
  801996:	e8 ec fc ff ff       	call   801687 <syscall>
  80199b:	83 c4 18             	add    $0x18,%esp
}
  80199e:	c9                   	leave  
  80199f:	c3                   	ret    

008019a0 <sys_exit_env>:


void sys_exit_env(void)
{
  8019a0:	55                   	push   %ebp
  8019a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019a3:	6a 00                	push   $0x0
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 1c                	push   $0x1c
  8019af:	e8 d3 fc ff ff       	call   801687 <syscall>
  8019b4:	83 c4 18             	add    $0x18,%esp
}
  8019b7:	90                   	nop
  8019b8:	c9                   	leave  
  8019b9:	c3                   	ret    

008019ba <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019ba:	55                   	push   %ebp
  8019bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	ff 75 10             	pushl  0x10(%ebp)
  8019c4:	ff 75 0c             	pushl  0xc(%ebp)
  8019c7:	ff 75 08             	pushl  0x8(%ebp)
  8019ca:	6a 13                	push   $0x13
  8019cc:	e8 b6 fc ff ff       	call   801687 <syscall>
  8019d1:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d4:	90                   	nop
}
  8019d5:	c9                   	leave  
  8019d6:	c3                   	ret    

008019d7 <sys_rcr2>:
uint32 sys_rcr2()
{
  8019d7:	55                   	push   %ebp
  8019d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 1e                	push   $0x1e
  8019e6:	e8 9c fc ff ff       	call   801687 <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
}
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
  8019f3:	83 ec 04             	sub    $0x4,%esp
  8019f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8019fc:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a00:	6a 00                	push   $0x0
  801a02:	6a 00                	push   $0x0
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	50                   	push   %eax
  801a09:	6a 1f                	push   $0x1f
  801a0b:	e8 77 fc ff ff       	call   801687 <syscall>
  801a10:	83 c4 18             	add    $0x18,%esp
	return ;
  801a13:	90                   	nop
}
  801a14:	c9                   	leave  
  801a15:	c3                   	ret    

00801a16 <rsttst>:
void rsttst()
{
  801a16:	55                   	push   %ebp
  801a17:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 00                	push   $0x0
  801a1d:	6a 00                	push   $0x0
  801a1f:	6a 00                	push   $0x0
  801a21:	6a 00                	push   $0x0
  801a23:	6a 21                	push   $0x21
  801a25:	e8 5d fc ff ff       	call   801687 <syscall>
  801a2a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a2d:	90                   	nop
}
  801a2e:	c9                   	leave  
  801a2f:	c3                   	ret    

00801a30 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a30:	55                   	push   %ebp
  801a31:	89 e5                	mov    %esp,%ebp
  801a33:	83 ec 04             	sub    $0x4,%esp
  801a36:	8b 45 14             	mov    0x14(%ebp),%eax
  801a39:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a3c:	8b 55 18             	mov    0x18(%ebp),%edx
  801a3f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a43:	52                   	push   %edx
  801a44:	50                   	push   %eax
  801a45:	ff 75 10             	pushl  0x10(%ebp)
  801a48:	ff 75 0c             	pushl  0xc(%ebp)
  801a4b:	ff 75 08             	pushl  0x8(%ebp)
  801a4e:	6a 20                	push   $0x20
  801a50:	e8 32 fc ff ff       	call   801687 <syscall>
  801a55:	83 c4 18             	add    $0x18,%esp
	return ;
  801a58:	90                   	nop
}
  801a59:	c9                   	leave  
  801a5a:	c3                   	ret    

00801a5b <chktst>:
void chktst(uint32 n)
{
  801a5b:	55                   	push   %ebp
  801a5c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	ff 75 08             	pushl  0x8(%ebp)
  801a69:	6a 22                	push   $0x22
  801a6b:	e8 17 fc ff ff       	call   801687 <syscall>
  801a70:	83 c4 18             	add    $0x18,%esp
	return ;
  801a73:	90                   	nop
}
  801a74:	c9                   	leave  
  801a75:	c3                   	ret    

00801a76 <inctst>:

void inctst()
{
  801a76:	55                   	push   %ebp
  801a77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a79:	6a 00                	push   $0x0
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	6a 00                	push   $0x0
  801a83:	6a 23                	push   $0x23
  801a85:	e8 fd fb ff ff       	call   801687 <syscall>
  801a8a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8d:	90                   	nop
}
  801a8e:	c9                   	leave  
  801a8f:	c3                   	ret    

00801a90 <gettst>:
uint32 gettst()
{
  801a90:	55                   	push   %ebp
  801a91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a93:	6a 00                	push   $0x0
  801a95:	6a 00                	push   $0x0
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 24                	push   $0x24
  801a9f:	e8 e3 fb ff ff       	call   801687 <syscall>
  801aa4:	83 c4 18             	add    $0x18,%esp
}
  801aa7:	c9                   	leave  
  801aa8:	c3                   	ret    

00801aa9 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801aa9:	55                   	push   %ebp
  801aaa:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801aac:	6a 00                	push   $0x0
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 00                	push   $0x0
  801ab2:	6a 00                	push   $0x0
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 25                	push   $0x25
  801ab8:	e8 ca fb ff ff       	call   801687 <syscall>
  801abd:	83 c4 18             	add    $0x18,%esp
  801ac0:	a3 b8 f0 98 00       	mov    %eax,0x98f0b8
	return uheapPlaceStrategy ;
  801ac5:	a1 b8 f0 98 00       	mov    0x98f0b8,%eax
}
  801aca:	c9                   	leave  
  801acb:	c3                   	ret    

00801acc <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801acc:	55                   	push   %ebp
  801acd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801acf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad2:	a3 b8 f0 98 00       	mov    %eax,0x98f0b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801ad7:	6a 00                	push   $0x0
  801ad9:	6a 00                	push   $0x0
  801adb:	6a 00                	push   $0x0
  801add:	6a 00                	push   $0x0
  801adf:	ff 75 08             	pushl  0x8(%ebp)
  801ae2:	6a 26                	push   $0x26
  801ae4:	e8 9e fb ff ff       	call   801687 <syscall>
  801ae9:	83 c4 18             	add    $0x18,%esp
	return ;
  801aec:	90                   	nop
}
  801aed:	c9                   	leave  
  801aee:	c3                   	ret    

00801aef <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801aef:	55                   	push   %ebp
  801af0:	89 e5                	mov    %esp,%ebp
  801af2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801af3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801af6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801af9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801afc:	8b 45 08             	mov    0x8(%ebp),%eax
  801aff:	6a 00                	push   $0x0
  801b01:	53                   	push   %ebx
  801b02:	51                   	push   %ecx
  801b03:	52                   	push   %edx
  801b04:	50                   	push   %eax
  801b05:	6a 27                	push   $0x27
  801b07:	e8 7b fb ff ff       	call   801687 <syscall>
  801b0c:	83 c4 18             	add    $0x18,%esp
}
  801b0f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b12:	c9                   	leave  
  801b13:	c3                   	ret    

00801b14 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b14:	55                   	push   %ebp
  801b15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b17:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 00                	push   $0x0
  801b21:	6a 00                	push   $0x0
  801b23:	52                   	push   %edx
  801b24:	50                   	push   %eax
  801b25:	6a 28                	push   $0x28
  801b27:	e8 5b fb ff ff       	call   801687 <syscall>
  801b2c:	83 c4 18             	add    $0x18,%esp
}
  801b2f:	c9                   	leave  
  801b30:	c3                   	ret    

00801b31 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b31:	55                   	push   %ebp
  801b32:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b34:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b37:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3d:	6a 00                	push   $0x0
  801b3f:	51                   	push   %ecx
  801b40:	ff 75 10             	pushl  0x10(%ebp)
  801b43:	52                   	push   %edx
  801b44:	50                   	push   %eax
  801b45:	6a 29                	push   $0x29
  801b47:	e8 3b fb ff ff       	call   801687 <syscall>
  801b4c:	83 c4 18             	add    $0x18,%esp
}
  801b4f:	c9                   	leave  
  801b50:	c3                   	ret    

00801b51 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b51:	55                   	push   %ebp
  801b52:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b54:	6a 00                	push   $0x0
  801b56:	6a 00                	push   $0x0
  801b58:	ff 75 10             	pushl  0x10(%ebp)
  801b5b:	ff 75 0c             	pushl  0xc(%ebp)
  801b5e:	ff 75 08             	pushl  0x8(%ebp)
  801b61:	6a 12                	push   $0x12
  801b63:	e8 1f fb ff ff       	call   801687 <syscall>
  801b68:	83 c4 18             	add    $0x18,%esp
	return ;
  801b6b:	90                   	nop
}
  801b6c:	c9                   	leave  
  801b6d:	c3                   	ret    

00801b6e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b6e:	55                   	push   %ebp
  801b6f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b71:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b74:	8b 45 08             	mov    0x8(%ebp),%eax
  801b77:	6a 00                	push   $0x0
  801b79:	6a 00                	push   $0x0
  801b7b:	6a 00                	push   $0x0
  801b7d:	52                   	push   %edx
  801b7e:	50                   	push   %eax
  801b7f:	6a 2a                	push   $0x2a
  801b81:	e8 01 fb ff ff       	call   801687 <syscall>
  801b86:	83 c4 18             	add    $0x18,%esp
	return;
  801b89:	90                   	nop
}
  801b8a:	c9                   	leave  
  801b8b:	c3                   	ret    

00801b8c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b8c:	55                   	push   %ebp
  801b8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b8f:	6a 00                	push   $0x0
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 00                	push   $0x0
  801b97:	6a 00                	push   $0x0
  801b99:	6a 2b                	push   $0x2b
  801b9b:	e8 e7 fa ff ff       	call   801687 <syscall>
  801ba0:	83 c4 18             	add    $0x18,%esp
}
  801ba3:	c9                   	leave  
  801ba4:	c3                   	ret    

00801ba5 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801ba5:	55                   	push   %ebp
  801ba6:	89 e5                	mov    %esp,%ebp
  801ba8:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bab:	83 ec 04             	sub    $0x4,%esp
  801bae:	68 a8 27 80 00       	push   $0x8027a8
  801bb3:	68 0a 01 00 00       	push   $0x10a
  801bb8:	68 b8 27 80 00       	push   $0x8027b8
  801bbd:	e8 12 e9 ff ff       	call   8004d4 <_panic>

00801bc2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bc2:	55                   	push   %ebp
  801bc3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bc5:	6a 00                	push   $0x0
  801bc7:	6a 00                	push   $0x0
  801bc9:	6a 00                	push   $0x0
  801bcb:	ff 75 0c             	pushl  0xc(%ebp)
  801bce:	ff 75 08             	pushl  0x8(%ebp)
  801bd1:	6a 33                	push   $0x33
  801bd3:	e8 af fa ff ff       	call   801687 <syscall>
  801bd8:	83 c4 18             	add    $0x18,%esp
	return;
  801bdb:	90                   	nop
}
  801bdc:	c9                   	leave  
  801bdd:	c3                   	ret    

00801bde <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bde:	55                   	push   %ebp
  801bdf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801be1:	6a 00                	push   $0x0
  801be3:	6a 00                	push   $0x0
  801be5:	6a 00                	push   $0x0
  801be7:	ff 75 0c             	pushl  0xc(%ebp)
  801bea:	ff 75 08             	pushl  0x8(%ebp)
  801bed:	6a 34                	push   $0x34
  801bef:	e8 93 fa ff ff       	call   801687 <syscall>
  801bf4:	83 c4 18             	add    $0x18,%esp
	return ;
  801bf7:	90                   	nop
}
  801bf8:	c9                   	leave  
  801bf9:	c3                   	ret    
  801bfa:	66 90                	xchg   %ax,%ax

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
