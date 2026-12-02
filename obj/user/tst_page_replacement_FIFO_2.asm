
obj/user/tst_page_replacement_FIFO_2:     file format elf32-i386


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
  800031:	e8 90 02 00 00       	call   8002c6 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

extern volatile bool printStats;

#define kilo 1024
void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 88 00 00 00    	sub    $0x88,%esp
	printStats = 0;
  800041:	c7 05 4c 30 80 00 00 	movl   $0x0,0x80304c
  800048:	00 00 00 
	//			0xeebfd000, 																					//Stack
	//			0x80a000, 0x80b000, 0x804000, 0x80c000,0x807000,0x808000,0x800000,0x801000,0x809000,0x803000,	//Code & Data
	//	} ;

	{
		expectedMidVAs[0] = 0xeebfd000;
  80004b:	c7 45 a8 00 d0 bf ee 	movl   $0xeebfd000,-0x58(%ebp)
		expectedMidVAs[1] = 0x80a000;
  800052:	c7 45 ac 00 a0 80 00 	movl   $0x80a000,-0x54(%ebp)
		expectedMidVAs[2] = 0x800000;
  800059:	c7 45 b0 00 00 80 00 	movl   $0x800000,-0x50(%ebp)
		expectedMidVAs[3] = 0x80b000;
  800060:	c7 45 b4 00 b0 80 00 	movl   $0x80b000,-0x4c(%ebp)
		expectedMidVAs[4] = 0x801000;
  800067:	c7 45 b8 00 10 80 00 	movl   $0x801000,-0x48(%ebp)
		expectedMidVAs[5] = 0x803000;
  80006e:	c7 45 bc 00 30 80 00 	movl   $0x803000,-0x44(%ebp)
		expectedMidVAs[6] = 0x804000;
  800075:	c7 45 c0 00 40 80 00 	movl   $0x804000,-0x40(%ebp)
		expectedMidVAs[7] = 0x80c000;
  80007c:	c7 45 c4 00 c0 80 00 	movl   $0x80c000,-0x3c(%ebp)
		expectedMidVAs[8] = 0x807000;
  800083:	c7 45 c8 00 70 80 00 	movl   $0x807000,-0x38(%ebp)
		expectedMidVAs[9] = 0x808000;
  80008a:	c7 45 cc 00 80 80 00 	movl   $0x808000,-0x34(%ebp)
		expectedMidVAs[10] = 0x809000;
  800091:	c7 45 d0 00 90 80 00 	movl   $0x809000,-0x30(%ebp)
//			0x803000,0x805000,0x806000,0x807000,0x808000, //Data
//	} ;

	uint32 expectedFinalVAs[11] ;
	{
		expectedFinalVAs[0] =  0x801000;
  800098:	c7 85 7c ff ff ff 00 	movl   $0x801000,-0x84(%ebp)
  80009f:	10 80 00 
		expectedFinalVAs[1] =  0x803000;
  8000a2:	c7 45 80 00 30 80 00 	movl   $0x803000,-0x80(%ebp)
		expectedFinalVAs[2] =  0x804000;
  8000a9:	c7 45 84 00 40 80 00 	movl   $0x804000,-0x7c(%ebp)
		expectedFinalVAs[3] =  0x80c000;
  8000b0:	c7 45 88 00 c0 80 00 	movl   $0x80c000,-0x78(%ebp)
		expectedFinalVAs[4] =  0xeebfd000;
  8000b7:	c7 45 8c 00 d0 bf ee 	movl   $0xeebfd000,-0x74(%ebp)
		expectedFinalVAs[5] =  0x800000;
  8000be:	c7 45 90 00 00 80 00 	movl   $0x800000,-0x70(%ebp)
		expectedFinalVAs[6] =  0x805000;
  8000c5:	c7 45 94 00 50 80 00 	movl   $0x805000,-0x6c(%ebp)
		expectedFinalVAs[7] =  0x806000;
  8000cc:	c7 45 98 00 60 80 00 	movl   $0x806000,-0x68(%ebp)
		expectedFinalVAs[8] =  0x807000;
  8000d3:	c7 45 9c 00 70 80 00 	movl   $0x807000,-0x64(%ebp)
		expectedFinalVAs[9] =  0x808000;
  8000da:	c7 45 a0 00 80 80 00 	movl   $0x808000,-0x60(%ebp)
		expectedFinalVAs[10] =  0x809000;
  8000e1:	c7 45 a4 00 90 80 00 	movl   $0x809000,-0x5c(%ebp)
	}

	char* tempArr = (char*)0x90000000;
  8000e8:	c7 45 e8 00 00 00 90 	movl   $0x90000000,-0x18(%ebp)
	uint32 tempArrSize = 5*PAGE_SIZE;
  8000ef:	c7 45 e4 00 50 00 00 	movl   $0x5000,-0x1c(%ebp)
	//("STEP 0: checking Initial WS entries ...\n");
	bool found ;

#if USE_KHEAP
	{
		found = sys_check_WS_list(expectedInitialVAs, 11, 0x800000, 1);
  8000f6:	6a 01                	push   $0x1
  8000f8:	68 00 00 80 00       	push   $0x800000
  8000fd:	6a 0b                	push   $0xb
  8000ff:	68 20 30 80 00       	push   $0x803020
  800104:	e8 7b 1a 00 00       	call   801b84 <sys_check_WS_list>
  800109:	83 c4 10             	add    $0x10,%esp
  80010c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if (found != 1) panic("INITIAL PAGE WS entry checking failed! Review size of the WS!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  80010f:	83 7d e0 01          	cmpl   $0x1,-0x20(%ebp)
  800113:	74 14                	je     800129 <_main+0xf1>
  800115:	83 ec 04             	sub    $0x4,%esp
  800118:	68 c0 1e 80 00       	push   $0x801ec0
  80011d:	6a 47                	push   $0x47
  80011f:	68 34 1f 80 00       	push   $0x801f34
  800124:	e8 fe 03 00 00       	call   800527 <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	int freePages = sys_calculate_free_frames();
  800129:	e8 cb 16 00 00       	call   8017f9 <sys_calculate_free_frames>
  80012e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  800131:	e8 0e 17 00 00       	call   801844 <sys_pf_calculate_allocated_pages>
  800136:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1];
  800139:	a0 9f e0 80 00       	mov    0x80e09f,%al
  80013e:	88 45 d7             	mov    %al,-0x29(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1];
  800141:	a0 9f f0 80 00       	mov    0x80f09f,%al
  800146:	88 45 d6             	mov    %al,-0x2a(%ebp)
	char garbage4, garbage5;

	//Writing (Modified)
	int i;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800149:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800150:	eb 26                	jmp    800178 <_main+0x140>
	{
		__arr__[i] = 'A' ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	05 a0 30 80 00       	add    $0x8030a0,%eax
  80015a:	c6 00 41             	movb   $0x41,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr2__ ;
		//__ptr__++ ; __ptr2__++ ;
		/*==========================================================================*/
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ ;
  80015d:	a1 00 30 80 00       	mov    0x803000,%eax
  800162:	8a 00                	mov    (%eax),%al
  800164:	88 45 f7             	mov    %al,-0x9(%ebp)
		garbage5 = *__ptr2__ ;
  800167:	a1 04 30 80 00       	mov    0x803004,%eax
  80016c:	8a 00                	mov    (%eax),%al
  80016e:	88 45 f6             	mov    %al,-0xa(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1];
	char garbage4, garbage5;

	//Writing (Modified)
	int i;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800171:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  800178:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  80017f:	7e d1                	jle    800152 <_main+0x11a>
		garbage5 = *__ptr2__ ;
	}

	//Check FIFO 1
	{
		found = sys_check_WS_list(expectedMidVAs, 11, 0x807000, 1);
  800181:	6a 01                	push   $0x1
  800183:	68 00 70 80 00       	push   $0x807000
  800188:	6a 0b                	push   $0xb
  80018a:	8d 45 a8             	lea    -0x58(%ebp),%eax
  80018d:	50                   	push   %eax
  80018e:	e8 f1 19 00 00       	call   801b84 <sys_check_WS_list>
  800193:	83 c4 10             	add    $0x10,%esp
  800196:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if (found != 1) panic("Page FIFO algo failed.. trace it by printing WS before and after page fault");
  800199:	83 7d e0 01          	cmpl   $0x1,-0x20(%ebp)
  80019d:	74 14                	je     8001b3 <_main+0x17b>
  80019f:	83 ec 04             	sub    $0x4,%esp
  8001a2:	68 58 1f 80 00       	push   $0x801f58
  8001a7:	6a 66                	push   $0x66
  8001a9:	68 34 1f 80 00       	push   $0x801f34
  8001ae:	e8 74 03 00 00       	call   800527 <_panic>
	}

	//char* tempArr = malloc(4*PAGE_SIZE);
	sys_allocate_user_mem((uint32)tempArr, tempArrSize);
  8001b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8001b6:	83 ec 08             	sub    $0x8,%esp
  8001b9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001bc:	50                   	push   %eax
  8001bd:	e8 6f 1a 00 00       	call   801c31 <sys_allocate_user_mem>
  8001c2:	83 c4 10             	add    $0x10,%esp
	//cprintf("1\n");

	int c;
	for(c = 0;c < tempArrSize - 1;c++)
  8001c5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8001cc:	eb 0e                	jmp    8001dc <_main+0x1a4>
	{
		tempArr[c] = 'a';
  8001ce:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8001d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8001d4:	01 d0                	add    %edx,%eax
  8001d6:	c6 00 61             	movb   $0x61,(%eax)
	//char* tempArr = malloc(4*PAGE_SIZE);
	sys_allocate_user_mem((uint32)tempArr, tempArrSize);
	//cprintf("1\n");

	int c;
	for(c = 0;c < tempArrSize - 1;c++)
  8001d9:	ff 45 ec             	incl   -0x14(%ebp)
  8001dc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8001e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001e5:	39 c2                	cmp    %eax,%edx
  8001e7:	77 e5                	ja     8001ce <_main+0x196>
		tempArr[c] = 'a';
	}

	//cprintf("2\n");

	sys_free_user_mem((uint32)tempArr, tempArrSize);
  8001e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8001ec:	83 ec 08             	sub    $0x8,%esp
  8001ef:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001f2:	50                   	push   %eax
  8001f3:	e8 1d 1a 00 00       	call   801c15 <sys_free_user_mem>
  8001f8:	83 c4 10             	add    $0x10,%esp

	//cprintf("3\n");

	//Check after free either push records up or leave them empty
	for (i = PAGE_SIZE*0 ; i < PAGE_SIZE*7 ; i+=PAGE_SIZE/2)
  8001fb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800202:	eb 26                	jmp    80022a <_main+0x1f2>
	{
		__arr__[i] = 'A' ;
  800204:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800207:	05 a0 30 80 00       	add    $0x8030a0,%eax
  80020c:	c6 00 41             	movb   $0x41,(%eax)
		//always use pages at 0x801000 and 0x804000
		garbage4 = *__ptr__ ;
  80020f:	a1 00 30 80 00       	mov    0x803000,%eax
  800214:	8a 00                	mov    (%eax),%al
  800216:	88 45 f7             	mov    %al,-0x9(%ebp)
		garbage5 = *__ptr2__ ;
  800219:	a1 04 30 80 00       	mov    0x803004,%eax
  80021e:	8a 00                	mov    (%eax),%al
  800220:	88 45 f6             	mov    %al,-0xa(%ebp)
	sys_free_user_mem((uint32)tempArr, tempArrSize);

	//cprintf("3\n");

	//Check after free either push records up or leave them empty
	for (i = PAGE_SIZE*0 ; i < PAGE_SIZE*7 ; i+=PAGE_SIZE/2)
  800223:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  80022a:	81 7d f0 ff 6f 00 00 	cmpl   $0x6fff,-0x10(%ebp)
  800231:	7e d1                	jle    800204 <_main+0x1cc>

	//===================

	//cprintf_colored(TEXT_light_cyan, "%~Checking PAGE FIFO algorithm after Free and replacement... \n");
	{
		found = sys_check_WS_list(expectedFinalVAs, 11, 0x801000, 1);
  800233:	6a 01                	push   $0x1
  800235:	68 00 10 80 00       	push   $0x801000
  80023a:	6a 0b                	push   $0xb
  80023c:	8d 85 7c ff ff ff    	lea    -0x84(%ebp),%eax
  800242:	50                   	push   %eax
  800243:	e8 3c 19 00 00       	call   801b84 <sys_check_WS_list>
  800248:	83 c4 10             	add    $0x10,%esp
  80024b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if (found != 1) panic("Page FIFO algo failed [AFTER Freeing an Allocated Space].. MAKE SURE to update the last_WS_element & the correct FIFO order after freeing space");
  80024e:	83 7d e0 01          	cmpl   $0x1,-0x20(%ebp)
  800252:	74 17                	je     80026b <_main+0x233>
  800254:	83 ec 04             	sub    $0x4,%esp
  800257:	68 a4 1f 80 00       	push   $0x801fa4
  80025c:	68 88 00 00 00       	push   $0x88
  800261:	68 34 1f 80 00       	push   $0x801f34
  800266:	e8 bc 02 00 00       	call   800527 <_panic>
	}

	{
		if (garbage4 != *__ptr__) panic("test failed!");
  80026b:	a1 00 30 80 00       	mov    0x803000,%eax
  800270:	8a 00                	mov    (%eax),%al
  800272:	3a 45 f7             	cmp    -0x9(%ebp),%al
  800275:	74 17                	je     80028e <_main+0x256>
  800277:	83 ec 04             	sub    $0x4,%esp
  80027a:	68 34 20 80 00       	push   $0x802034
  80027f:	68 8c 00 00 00       	push   $0x8c
  800284:	68 34 1f 80 00       	push   $0x801f34
  800289:	e8 99 02 00 00       	call   800527 <_panic>
		if (garbage5 != *__ptr2__) panic("test failed!");
  80028e:	a1 04 30 80 00       	mov    0x803004,%eax
  800293:	8a 00                	mov    (%eax),%al
  800295:	3a 45 f6             	cmp    -0xa(%ebp),%al
  800298:	74 17                	je     8002b1 <_main+0x279>
  80029a:	83 ec 04             	sub    $0x4,%esp
  80029d:	68 34 20 80 00       	push   $0x802034
  8002a2:	68 8d 00 00 00       	push   $0x8d
  8002a7:	68 34 1f 80 00       	push   $0x801f34
  8002ac:	e8 76 02 00 00       	call   800527 <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! test PAGE replacement [FIFO 2] is completed successfully\n");
  8002b1:	83 ec 08             	sub    $0x8,%esp
  8002b4:	68 44 20 80 00       	push   $0x802044
  8002b9:	6a 0a                	push   $0xa
  8002bb:	e8 62 05 00 00       	call   800822 <cprintf_colored>
  8002c0:	83 c4 10             	add    $0x10,%esp

	return;
  8002c3:	90                   	nop
}
  8002c4:	c9                   	leave  
  8002c5:	c3                   	ret    

008002c6 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002c6:	55                   	push   %ebp
  8002c7:	89 e5                	mov    %esp,%ebp
  8002c9:	57                   	push   %edi
  8002ca:	56                   	push   %esi
  8002cb:	53                   	push   %ebx
  8002cc:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002d2:	e8 ea 16 00 00       	call   8019c1 <sys_getenvindex>
  8002d7:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002da:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002dd:	89 d0                	mov    %edx,%eax
  8002df:	c1 e0 03             	shl    $0x3,%eax
  8002e2:	01 d0                	add    %edx,%eax
  8002e4:	c1 e0 07             	shl    $0x7,%eax
  8002e7:	01 d0                	add    %edx,%eax
  8002e9:	c1 e0 02             	shl    $0x2,%eax
  8002ec:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002f1:	a3 60 30 80 00       	mov    %eax,0x803060

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002f6:	a1 60 30 80 00       	mov    0x803060,%eax
  8002fb:	8a 40 18             	mov    0x18(%eax),%al
  8002fe:	84 c0                	test   %al,%al
  800300:	74 0d                	je     80030f <libmain+0x49>
		binaryname = myEnv->prog_name;
  800302:	a1 60 30 80 00       	mov    0x803060,%eax
  800307:	83 c0 18             	add    $0x18,%eax
  80030a:	a3 50 30 80 00       	mov    %eax,0x803050

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80030f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800313:	7e 0a                	jle    80031f <libmain+0x59>
		binaryname = argv[0];
  800315:	8b 45 0c             	mov    0xc(%ebp),%eax
  800318:	8b 00                	mov    (%eax),%eax
  80031a:	a3 50 30 80 00       	mov    %eax,0x803050

	// call user main routine
	_main(argc, argv);
  80031f:	83 ec 08             	sub    $0x8,%esp
  800322:	ff 75 0c             	pushl  0xc(%ebp)
  800325:	ff 75 08             	pushl  0x8(%ebp)
  800328:	e8 0b fd ff ff       	call   800038 <_main>
  80032d:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800330:	a1 4c 30 80 00       	mov    0x80304c,%eax
  800335:	85 c0                	test   %eax,%eax
  800337:	0f 84 b8 01 00 00    	je     8004f5 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80033d:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800343:	bb d0 21 80 00       	mov    $0x8021d0,%ebx
  800348:	ba 0e 00 00 00       	mov    $0xe,%edx
  80034d:	89 c7                	mov    %eax,%edi
  80034f:	89 de                	mov    %ebx,%esi
  800351:	89 d1                	mov    %edx,%ecx
  800353:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800355:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80035b:	b9 56 00 00 00       	mov    $0x56,%ecx
  800360:	b0 00                	mov    $0x0,%al
  800362:	89 d7                	mov    %edx,%edi
  800364:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800366:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80036d:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800370:	83 ec 08             	sub    $0x8,%esp
  800373:	50                   	push   %eax
  800374:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80037a:	50                   	push   %eax
  80037b:	e8 41 18 00 00       	call   801bc1 <sys_utilities>
  800380:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800383:	e8 c1 13 00 00       	call   801749 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800388:	83 ec 0c             	sub    $0xc,%esp
  80038b:	68 ac 20 80 00       	push   $0x8020ac
  800390:	e8 60 04 00 00       	call   8007f5 <cprintf>
  800395:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800398:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80039b:	85 c0                	test   %eax,%eax
  80039d:	74 58                	je     8003f7 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80039f:	e8 3b 18 00 00       	call   801bdf <sys_get_optimal_num_faults>
  8003a4:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003a7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003ad:	bb 34 22 80 00       	mov    $0x802234,%ebx
  8003b2:	ba 11 00 00 00       	mov    $0x11,%edx
  8003b7:	89 c7                	mov    %eax,%edi
  8003b9:	89 de                	mov    %ebx,%esi
  8003bb:	89 d1                	mov    %edx,%ecx
  8003bd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003bf:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003c2:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003c7:	b0 00                	mov    $0x0,%al
  8003c9:	89 d7                	mov    %edx,%edi
  8003cb:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003cd:	83 ec 08             	sub    $0x8,%esp
  8003d0:	ff 75 dc             	pushl  -0x24(%ebp)
  8003d3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003d9:	50                   	push   %eax
  8003da:	e8 e2 17 00 00       	call   801bc1 <sys_utilities>
  8003df:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003e2:	83 ec 08             	sub    $0x8,%esp
  8003e5:	ff 75 dc             	pushl  -0x24(%ebp)
  8003e8:	68 d4 20 80 00       	push   $0x8020d4
  8003ed:	e8 03 04 00 00       	call   8007f5 <cprintf>
  8003f2:	83 c4 10             	add    $0x10,%esp
  8003f5:	eb 59                	jmp    800450 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003f7:	a1 60 30 80 00       	mov    0x803060,%eax
  8003fc:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800402:	a1 60 30 80 00       	mov    0x803060,%eax
  800407:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80040d:	83 ec 04             	sub    $0x4,%esp
  800410:	52                   	push   %edx
  800411:	50                   	push   %eax
  800412:	68 f8 20 80 00       	push   $0x8020f8
  800417:	e8 d9 03 00 00       	call   8007f5 <cprintf>
  80041c:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80041f:	a1 60 30 80 00       	mov    0x803060,%eax
  800424:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80042a:	a1 60 30 80 00       	mov    0x803060,%eax
  80042f:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800435:	a1 60 30 80 00       	mov    0x803060,%eax
  80043a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800440:	51                   	push   %ecx
  800441:	52                   	push   %edx
  800442:	50                   	push   %eax
  800443:	68 20 21 80 00       	push   $0x802120
  800448:	e8 a8 03 00 00       	call   8007f5 <cprintf>
  80044d:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800450:	a1 60 30 80 00       	mov    0x803060,%eax
  800455:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80045b:	83 ec 08             	sub    $0x8,%esp
  80045e:	50                   	push   %eax
  80045f:	68 78 21 80 00       	push   $0x802178
  800464:	e8 8c 03 00 00       	call   8007f5 <cprintf>
  800469:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80046c:	83 ec 0c             	sub    $0xc,%esp
  80046f:	68 8c 21 80 00       	push   $0x80218c
  800474:	e8 7c 03 00 00       	call   8007f5 <cprintf>
  800479:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80047c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800483:	eb 29                	jmp    8004ae <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800485:	a1 60 30 80 00       	mov    0x803060,%eax
  80048a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80048d:	81 c2 74 04 00 00    	add    $0x474,%edx
  800493:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800497:	83 ec 04             	sub    $0x4,%esp
  80049a:	50                   	push   %eax
  80049b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80049e:	68 a3 21 80 00       	push   $0x8021a3
  8004a3:	e8 4d 03 00 00       	call   8007f5 <cprintf>
  8004a8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ab:	ff 45 e4             	incl   -0x1c(%ebp)
  8004ae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004b2:	7e d1                	jle    800485 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004b4:	83 ec 0c             	sub    $0xc,%esp
  8004b7:	68 b2 21 80 00       	push   $0x8021b2
  8004bc:	e8 34 03 00 00       	call   8007f5 <cprintf>
  8004c1:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004c4:	a1 60 30 80 00       	mov    0x803060,%eax
  8004c9:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004cf:	83 ec 08             	sub    $0x8,%esp
  8004d2:	50                   	push   %eax
  8004d3:	68 b6 21 80 00       	push   $0x8021b6
  8004d8:	e8 18 03 00 00       	call   8007f5 <cprintf>
  8004dd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004e0:	83 ec 0c             	sub    $0xc,%esp
  8004e3:	68 ac 20 80 00       	push   $0x8020ac
  8004e8:	e8 08 03 00 00       	call   8007f5 <cprintf>
  8004ed:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004f0:	e8 6e 12 00 00       	call   801763 <sys_unlock_cons>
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
  80050e:	e8 7a 14 00 00       	call   80198d <sys_destroy_env>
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
  80051f:	e8 cf 14 00 00       	call   8019f3 <sys_exit_env>
}
  800524:	90                   	nop
  800525:	c9                   	leave  
  800526:	c3                   	ret    

00800527 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800527:	55                   	push   %ebp
  800528:	89 e5                	mov    %esp,%ebp
  80052a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80052d:	8d 45 10             	lea    0x10(%ebp),%eax
  800530:	83 c0 04             	add    $0x4,%eax
  800533:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800536:	a1 e8 f1 a0 00       	mov    0xa0f1e8,%eax
  80053b:	85 c0                	test   %eax,%eax
  80053d:	74 16                	je     800555 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80053f:	a1 e8 f1 a0 00       	mov    0xa0f1e8,%eax
  800544:	83 ec 08             	sub    $0x8,%esp
  800547:	50                   	push   %eax
  800548:	68 98 22 80 00       	push   $0x802298
  80054d:	e8 a3 02 00 00       	call   8007f5 <cprintf>
  800552:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800555:	a1 50 30 80 00       	mov    0x803050,%eax
  80055a:	83 ec 0c             	sub    $0xc,%esp
  80055d:	ff 75 0c             	pushl  0xc(%ebp)
  800560:	ff 75 08             	pushl  0x8(%ebp)
  800563:	50                   	push   %eax
  800564:	68 a0 22 80 00       	push   $0x8022a0
  800569:	6a 74                	push   $0x74
  80056b:	e8 b2 02 00 00       	call   800822 <cprintf_colored>
  800570:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800573:	8b 45 10             	mov    0x10(%ebp),%eax
  800576:	83 ec 08             	sub    $0x8,%esp
  800579:	ff 75 f4             	pushl  -0xc(%ebp)
  80057c:	50                   	push   %eax
  80057d:	e8 04 02 00 00       	call   800786 <vcprintf>
  800582:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800585:	83 ec 08             	sub    $0x8,%esp
  800588:	6a 00                	push   $0x0
  80058a:	68 c8 22 80 00       	push   $0x8022c8
  80058f:	e8 f2 01 00 00       	call   800786 <vcprintf>
  800594:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800597:	e8 7d ff ff ff       	call   800519 <exit>

	// should not return here
	while (1) ;
  80059c:	eb fe                	jmp    80059c <_panic+0x75>

0080059e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80059e:	55                   	push   %ebp
  80059f:	89 e5                	mov    %esp,%ebp
  8005a1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005a4:	a1 60 30 80 00       	mov    0x803060,%eax
  8005a9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b2:	39 c2                	cmp    %eax,%edx
  8005b4:	74 14                	je     8005ca <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005b6:	83 ec 04             	sub    $0x4,%esp
  8005b9:	68 cc 22 80 00       	push   $0x8022cc
  8005be:	6a 26                	push   $0x26
  8005c0:	68 18 23 80 00       	push   $0x802318
  8005c5:	e8 5d ff ff ff       	call   800527 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005ca:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005d1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005d8:	e9 c5 00 00 00       	jmp    8006a2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ea:	01 d0                	add    %edx,%eax
  8005ec:	8b 00                	mov    (%eax),%eax
  8005ee:	85 c0                	test   %eax,%eax
  8005f0:	75 08                	jne    8005fa <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005f2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005f5:	e9 a5 00 00 00       	jmp    80069f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005fa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800601:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800608:	eb 69                	jmp    800673 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80060a:	a1 60 30 80 00       	mov    0x803060,%eax
  80060f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800615:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800618:	89 d0                	mov    %edx,%eax
  80061a:	01 c0                	add    %eax,%eax
  80061c:	01 d0                	add    %edx,%eax
  80061e:	c1 e0 03             	shl    $0x3,%eax
  800621:	01 c8                	add    %ecx,%eax
  800623:	8a 40 04             	mov    0x4(%eax),%al
  800626:	84 c0                	test   %al,%al
  800628:	75 46                	jne    800670 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80062a:	a1 60 30 80 00       	mov    0x803060,%eax
  80062f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800635:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800638:	89 d0                	mov    %edx,%eax
  80063a:	01 c0                	add    %eax,%eax
  80063c:	01 d0                	add    %edx,%eax
  80063e:	c1 e0 03             	shl    $0x3,%eax
  800641:	01 c8                	add    %ecx,%eax
  800643:	8b 00                	mov    (%eax),%eax
  800645:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800648:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80064b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800650:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800652:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800655:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80065c:	8b 45 08             	mov    0x8(%ebp),%eax
  80065f:	01 c8                	add    %ecx,%eax
  800661:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800663:	39 c2                	cmp    %eax,%edx
  800665:	75 09                	jne    800670 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800667:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80066e:	eb 15                	jmp    800685 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800670:	ff 45 e8             	incl   -0x18(%ebp)
  800673:	a1 60 30 80 00       	mov    0x803060,%eax
  800678:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80067e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800681:	39 c2                	cmp    %eax,%edx
  800683:	77 85                	ja     80060a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800685:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800689:	75 14                	jne    80069f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80068b:	83 ec 04             	sub    $0x4,%esp
  80068e:	68 24 23 80 00       	push   $0x802324
  800693:	6a 3a                	push   $0x3a
  800695:	68 18 23 80 00       	push   $0x802318
  80069a:	e8 88 fe ff ff       	call   800527 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80069f:	ff 45 f0             	incl   -0x10(%ebp)
  8006a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006a5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006a8:	0f 8c 2f ff ff ff    	jl     8005dd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006ae:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006b5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006bc:	eb 26                	jmp    8006e4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006be:	a1 60 30 80 00       	mov    0x803060,%eax
  8006c3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006c9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006cc:	89 d0                	mov    %edx,%eax
  8006ce:	01 c0                	add    %eax,%eax
  8006d0:	01 d0                	add    %edx,%eax
  8006d2:	c1 e0 03             	shl    $0x3,%eax
  8006d5:	01 c8                	add    %ecx,%eax
  8006d7:	8a 40 04             	mov    0x4(%eax),%al
  8006da:	3c 01                	cmp    $0x1,%al
  8006dc:	75 03                	jne    8006e1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006de:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006e1:	ff 45 e0             	incl   -0x20(%ebp)
  8006e4:	a1 60 30 80 00       	mov    0x803060,%eax
  8006e9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006f2:	39 c2                	cmp    %eax,%edx
  8006f4:	77 c8                	ja     8006be <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006f9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006fc:	74 14                	je     800712 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006fe:	83 ec 04             	sub    $0x4,%esp
  800701:	68 78 23 80 00       	push   $0x802378
  800706:	6a 44                	push   $0x44
  800708:	68 18 23 80 00       	push   $0x802318
  80070d:	e8 15 fe ff ff       	call   800527 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800712:	90                   	nop
  800713:	c9                   	leave  
  800714:	c3                   	ret    

00800715 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800715:	55                   	push   %ebp
  800716:	89 e5                	mov    %esp,%ebp
  800718:	53                   	push   %ebx
  800719:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80071c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071f:	8b 00                	mov    (%eax),%eax
  800721:	8d 48 01             	lea    0x1(%eax),%ecx
  800724:	8b 55 0c             	mov    0xc(%ebp),%edx
  800727:	89 0a                	mov    %ecx,(%edx)
  800729:	8b 55 08             	mov    0x8(%ebp),%edx
  80072c:	88 d1                	mov    %dl,%cl
  80072e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800731:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800735:	8b 45 0c             	mov    0xc(%ebp),%eax
  800738:	8b 00                	mov    (%eax),%eax
  80073a:	3d ff 00 00 00       	cmp    $0xff,%eax
  80073f:	75 30                	jne    800771 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800741:	8b 15 ec f1 a0 00    	mov    0xa0f1ec,%edx
  800747:	a0 80 30 80 00       	mov    0x803080,%al
  80074c:	0f b6 c0             	movzbl %al,%eax
  80074f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800752:	8b 09                	mov    (%ecx),%ecx
  800754:	89 cb                	mov    %ecx,%ebx
  800756:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800759:	83 c1 08             	add    $0x8,%ecx
  80075c:	52                   	push   %edx
  80075d:	50                   	push   %eax
  80075e:	53                   	push   %ebx
  80075f:	51                   	push   %ecx
  800760:	e8 a0 0f 00 00       	call   801705 <sys_cputs>
  800765:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80076b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800771:	8b 45 0c             	mov    0xc(%ebp),%eax
  800774:	8b 40 04             	mov    0x4(%eax),%eax
  800777:	8d 50 01             	lea    0x1(%eax),%edx
  80077a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80077d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800780:	90                   	nop
  800781:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800784:	c9                   	leave  
  800785:	c3                   	ret    

00800786 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800786:	55                   	push   %ebp
  800787:	89 e5                	mov    %esp,%ebp
  800789:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80078f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800796:	00 00 00 
	b.cnt = 0;
  800799:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007a0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007a3:	ff 75 0c             	pushl  0xc(%ebp)
  8007a6:	ff 75 08             	pushl  0x8(%ebp)
  8007a9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007af:	50                   	push   %eax
  8007b0:	68 15 07 80 00       	push   $0x800715
  8007b5:	e8 5a 02 00 00       	call   800a14 <vprintfmt>
  8007ba:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007bd:	8b 15 ec f1 a0 00    	mov    0xa0f1ec,%edx
  8007c3:	a0 80 30 80 00       	mov    0x803080,%al
  8007c8:	0f b6 c0             	movzbl %al,%eax
  8007cb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007d1:	52                   	push   %edx
  8007d2:	50                   	push   %eax
  8007d3:	51                   	push   %ecx
  8007d4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007da:	83 c0 08             	add    $0x8,%eax
  8007dd:	50                   	push   %eax
  8007de:	e8 22 0f 00 00       	call   801705 <sys_cputs>
  8007e3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007e6:	c6 05 80 30 80 00 00 	movb   $0x0,0x803080
	return b.cnt;
  8007ed:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007f3:	c9                   	leave  
  8007f4:	c3                   	ret    

008007f5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007f5:	55                   	push   %ebp
  8007f6:	89 e5                	mov    %esp,%ebp
  8007f8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007fb:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
	va_start(ap, fmt);
  800802:	8d 45 0c             	lea    0xc(%ebp),%eax
  800805:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800808:	8b 45 08             	mov    0x8(%ebp),%eax
  80080b:	83 ec 08             	sub    $0x8,%esp
  80080e:	ff 75 f4             	pushl  -0xc(%ebp)
  800811:	50                   	push   %eax
  800812:	e8 6f ff ff ff       	call   800786 <vcprintf>
  800817:	83 c4 10             	add    $0x10,%esp
  80081a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80081d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800820:	c9                   	leave  
  800821:	c3                   	ret    

00800822 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800822:	55                   	push   %ebp
  800823:	89 e5                	mov    %esp,%ebp
  800825:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800828:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
	curTextClr = (textClr << 8) ; //set text color by the given value
  80082f:	8b 45 08             	mov    0x8(%ebp),%eax
  800832:	c1 e0 08             	shl    $0x8,%eax
  800835:	a3 ec f1 a0 00       	mov    %eax,0xa0f1ec
	va_start(ap, fmt);
  80083a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80083d:	83 c0 04             	add    $0x4,%eax
  800840:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800843:	8b 45 0c             	mov    0xc(%ebp),%eax
  800846:	83 ec 08             	sub    $0x8,%esp
  800849:	ff 75 f4             	pushl  -0xc(%ebp)
  80084c:	50                   	push   %eax
  80084d:	e8 34 ff ff ff       	call   800786 <vcprintf>
  800852:	83 c4 10             	add    $0x10,%esp
  800855:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800858:	c7 05 ec f1 a0 00 00 	movl   $0x700,0xa0f1ec
  80085f:	07 00 00 

	return cnt;
  800862:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800865:	c9                   	leave  
  800866:	c3                   	ret    

00800867 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800867:	55                   	push   %ebp
  800868:	89 e5                	mov    %esp,%ebp
  80086a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80086d:	e8 d7 0e 00 00       	call   801749 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800872:	8d 45 0c             	lea    0xc(%ebp),%eax
  800875:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800878:	8b 45 08             	mov    0x8(%ebp),%eax
  80087b:	83 ec 08             	sub    $0x8,%esp
  80087e:	ff 75 f4             	pushl  -0xc(%ebp)
  800881:	50                   	push   %eax
  800882:	e8 ff fe ff ff       	call   800786 <vcprintf>
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80088d:	e8 d1 0e 00 00       	call   801763 <sys_unlock_cons>
	return cnt;
  800892:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800895:	c9                   	leave  
  800896:	c3                   	ret    

00800897 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800897:	55                   	push   %ebp
  800898:	89 e5                	mov    %esp,%ebp
  80089a:	53                   	push   %ebx
  80089b:	83 ec 14             	sub    $0x14,%esp
  80089e:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8008a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008aa:	8b 45 18             	mov    0x18(%ebp),%eax
  8008ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8008b2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008b5:	77 55                	ja     80090c <printnum+0x75>
  8008b7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008ba:	72 05                	jb     8008c1 <printnum+0x2a>
  8008bc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008bf:	77 4b                	ja     80090c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008c1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008c4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008c7:	8b 45 18             	mov    0x18(%ebp),%eax
  8008ca:	ba 00 00 00 00       	mov    $0x0,%edx
  8008cf:	52                   	push   %edx
  8008d0:	50                   	push   %eax
  8008d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8008d4:	ff 75 f0             	pushl  -0x10(%ebp)
  8008d7:	e8 74 13 00 00       	call   801c50 <__udivdi3>
  8008dc:	83 c4 10             	add    $0x10,%esp
  8008df:	83 ec 04             	sub    $0x4,%esp
  8008e2:	ff 75 20             	pushl  0x20(%ebp)
  8008e5:	53                   	push   %ebx
  8008e6:	ff 75 18             	pushl  0x18(%ebp)
  8008e9:	52                   	push   %edx
  8008ea:	50                   	push   %eax
  8008eb:	ff 75 0c             	pushl  0xc(%ebp)
  8008ee:	ff 75 08             	pushl  0x8(%ebp)
  8008f1:	e8 a1 ff ff ff       	call   800897 <printnum>
  8008f6:	83 c4 20             	add    $0x20,%esp
  8008f9:	eb 1a                	jmp    800915 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008fb:	83 ec 08             	sub    $0x8,%esp
  8008fe:	ff 75 0c             	pushl  0xc(%ebp)
  800901:	ff 75 20             	pushl  0x20(%ebp)
  800904:	8b 45 08             	mov    0x8(%ebp),%eax
  800907:	ff d0                	call   *%eax
  800909:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80090c:	ff 4d 1c             	decl   0x1c(%ebp)
  80090f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800913:	7f e6                	jg     8008fb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800915:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800918:	bb 00 00 00 00       	mov    $0x0,%ebx
  80091d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800920:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800923:	53                   	push   %ebx
  800924:	51                   	push   %ecx
  800925:	52                   	push   %edx
  800926:	50                   	push   %eax
  800927:	e8 34 14 00 00       	call   801d60 <__umoddi3>
  80092c:	83 c4 10             	add    $0x10,%esp
  80092f:	05 f4 25 80 00       	add    $0x8025f4,%eax
  800934:	8a 00                	mov    (%eax),%al
  800936:	0f be c0             	movsbl %al,%eax
  800939:	83 ec 08             	sub    $0x8,%esp
  80093c:	ff 75 0c             	pushl  0xc(%ebp)
  80093f:	50                   	push   %eax
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	ff d0                	call   *%eax
  800945:	83 c4 10             	add    $0x10,%esp
}
  800948:	90                   	nop
  800949:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80094c:	c9                   	leave  
  80094d:	c3                   	ret    

0080094e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80094e:	55                   	push   %ebp
  80094f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800951:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800955:	7e 1c                	jle    800973 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800957:	8b 45 08             	mov    0x8(%ebp),%eax
  80095a:	8b 00                	mov    (%eax),%eax
  80095c:	8d 50 08             	lea    0x8(%eax),%edx
  80095f:	8b 45 08             	mov    0x8(%ebp),%eax
  800962:	89 10                	mov    %edx,(%eax)
  800964:	8b 45 08             	mov    0x8(%ebp),%eax
  800967:	8b 00                	mov    (%eax),%eax
  800969:	83 e8 08             	sub    $0x8,%eax
  80096c:	8b 50 04             	mov    0x4(%eax),%edx
  80096f:	8b 00                	mov    (%eax),%eax
  800971:	eb 40                	jmp    8009b3 <getuint+0x65>
	else if (lflag)
  800973:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800977:	74 1e                	je     800997 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800979:	8b 45 08             	mov    0x8(%ebp),%eax
  80097c:	8b 00                	mov    (%eax),%eax
  80097e:	8d 50 04             	lea    0x4(%eax),%edx
  800981:	8b 45 08             	mov    0x8(%ebp),%eax
  800984:	89 10                	mov    %edx,(%eax)
  800986:	8b 45 08             	mov    0x8(%ebp),%eax
  800989:	8b 00                	mov    (%eax),%eax
  80098b:	83 e8 04             	sub    $0x4,%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	ba 00 00 00 00       	mov    $0x0,%edx
  800995:	eb 1c                	jmp    8009b3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800997:	8b 45 08             	mov    0x8(%ebp),%eax
  80099a:	8b 00                	mov    (%eax),%eax
  80099c:	8d 50 04             	lea    0x4(%eax),%edx
  80099f:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a2:	89 10                	mov    %edx,(%eax)
  8009a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a7:	8b 00                	mov    (%eax),%eax
  8009a9:	83 e8 04             	sub    $0x4,%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009b3:	5d                   	pop    %ebp
  8009b4:	c3                   	ret    

008009b5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009b5:	55                   	push   %ebp
  8009b6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009b8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009bc:	7e 1c                	jle    8009da <getint+0x25>
		return va_arg(*ap, long long);
  8009be:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c1:	8b 00                	mov    (%eax),%eax
  8009c3:	8d 50 08             	lea    0x8(%eax),%edx
  8009c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c9:	89 10                	mov    %edx,(%eax)
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	8b 00                	mov    (%eax),%eax
  8009d0:	83 e8 08             	sub    $0x8,%eax
  8009d3:	8b 50 04             	mov    0x4(%eax),%edx
  8009d6:	8b 00                	mov    (%eax),%eax
  8009d8:	eb 38                	jmp    800a12 <getint+0x5d>
	else if (lflag)
  8009da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009de:	74 1a                	je     8009fa <getint+0x45>
		return va_arg(*ap, long);
  8009e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e3:	8b 00                	mov    (%eax),%eax
  8009e5:	8d 50 04             	lea    0x4(%eax),%edx
  8009e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009eb:	89 10                	mov    %edx,(%eax)
  8009ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f0:	8b 00                	mov    (%eax),%eax
  8009f2:	83 e8 04             	sub    $0x4,%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	99                   	cltd   
  8009f8:	eb 18                	jmp    800a12 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fd:	8b 00                	mov    (%eax),%eax
  8009ff:	8d 50 04             	lea    0x4(%eax),%edx
  800a02:	8b 45 08             	mov    0x8(%ebp),%eax
  800a05:	89 10                	mov    %edx,(%eax)
  800a07:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0a:	8b 00                	mov    (%eax),%eax
  800a0c:	83 e8 04             	sub    $0x4,%eax
  800a0f:	8b 00                	mov    (%eax),%eax
  800a11:	99                   	cltd   
}
  800a12:	5d                   	pop    %ebp
  800a13:	c3                   	ret    

00800a14 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a14:	55                   	push   %ebp
  800a15:	89 e5                	mov    %esp,%ebp
  800a17:	56                   	push   %esi
  800a18:	53                   	push   %ebx
  800a19:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a1c:	eb 17                	jmp    800a35 <vprintfmt+0x21>
			if (ch == '\0')
  800a1e:	85 db                	test   %ebx,%ebx
  800a20:	0f 84 c1 03 00 00    	je     800de7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a26:	83 ec 08             	sub    $0x8,%esp
  800a29:	ff 75 0c             	pushl  0xc(%ebp)
  800a2c:	53                   	push   %ebx
  800a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a30:	ff d0                	call   *%eax
  800a32:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a35:	8b 45 10             	mov    0x10(%ebp),%eax
  800a38:	8d 50 01             	lea    0x1(%eax),%edx
  800a3b:	89 55 10             	mov    %edx,0x10(%ebp)
  800a3e:	8a 00                	mov    (%eax),%al
  800a40:	0f b6 d8             	movzbl %al,%ebx
  800a43:	83 fb 25             	cmp    $0x25,%ebx
  800a46:	75 d6                	jne    800a1e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a48:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a4c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a53:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a5a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a61:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a68:	8b 45 10             	mov    0x10(%ebp),%eax
  800a6b:	8d 50 01             	lea    0x1(%eax),%edx
  800a6e:	89 55 10             	mov    %edx,0x10(%ebp)
  800a71:	8a 00                	mov    (%eax),%al
  800a73:	0f b6 d8             	movzbl %al,%ebx
  800a76:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a79:	83 f8 5b             	cmp    $0x5b,%eax
  800a7c:	0f 87 3d 03 00 00    	ja     800dbf <vprintfmt+0x3ab>
  800a82:	8b 04 85 18 26 80 00 	mov    0x802618(,%eax,4),%eax
  800a89:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a8b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a8f:	eb d7                	jmp    800a68 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a91:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a95:	eb d1                	jmp    800a68 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a97:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a9e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800aa1:	89 d0                	mov    %edx,%eax
  800aa3:	c1 e0 02             	shl    $0x2,%eax
  800aa6:	01 d0                	add    %edx,%eax
  800aa8:	01 c0                	add    %eax,%eax
  800aaa:	01 d8                	add    %ebx,%eax
  800aac:	83 e8 30             	sub    $0x30,%eax
  800aaf:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ab2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab5:	8a 00                	mov    (%eax),%al
  800ab7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800aba:	83 fb 2f             	cmp    $0x2f,%ebx
  800abd:	7e 3e                	jle    800afd <vprintfmt+0xe9>
  800abf:	83 fb 39             	cmp    $0x39,%ebx
  800ac2:	7f 39                	jg     800afd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ac4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ac7:	eb d5                	jmp    800a9e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ac9:	8b 45 14             	mov    0x14(%ebp),%eax
  800acc:	83 c0 04             	add    $0x4,%eax
  800acf:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad2:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad5:	83 e8 04             	sub    $0x4,%eax
  800ad8:	8b 00                	mov    (%eax),%eax
  800ada:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800add:	eb 1f                	jmp    800afe <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800adf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ae3:	79 83                	jns    800a68 <vprintfmt+0x54>
				width = 0;
  800ae5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800aec:	e9 77 ff ff ff       	jmp    800a68 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800af1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800af8:	e9 6b ff ff ff       	jmp    800a68 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800afd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800afe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b02:	0f 89 60 ff ff ff    	jns    800a68 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b0b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b0e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b15:	e9 4e ff ff ff       	jmp    800a68 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b1a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b1d:	e9 46 ff ff ff       	jmp    800a68 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b22:	8b 45 14             	mov    0x14(%ebp),%eax
  800b25:	83 c0 04             	add    $0x4,%eax
  800b28:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2e:	83 e8 04             	sub    $0x4,%eax
  800b31:	8b 00                	mov    (%eax),%eax
  800b33:	83 ec 08             	sub    $0x8,%esp
  800b36:	ff 75 0c             	pushl  0xc(%ebp)
  800b39:	50                   	push   %eax
  800b3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3d:	ff d0                	call   *%eax
  800b3f:	83 c4 10             	add    $0x10,%esp
			break;
  800b42:	e9 9b 02 00 00       	jmp    800de2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 c0 04             	add    $0x4,%eax
  800b4d:	89 45 14             	mov    %eax,0x14(%ebp)
  800b50:	8b 45 14             	mov    0x14(%ebp),%eax
  800b53:	83 e8 04             	sub    $0x4,%eax
  800b56:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b58:	85 db                	test   %ebx,%ebx
  800b5a:	79 02                	jns    800b5e <vprintfmt+0x14a>
				err = -err;
  800b5c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b5e:	83 fb 64             	cmp    $0x64,%ebx
  800b61:	7f 0b                	jg     800b6e <vprintfmt+0x15a>
  800b63:	8b 34 9d 60 24 80 00 	mov    0x802460(,%ebx,4),%esi
  800b6a:	85 f6                	test   %esi,%esi
  800b6c:	75 19                	jne    800b87 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b6e:	53                   	push   %ebx
  800b6f:	68 05 26 80 00       	push   $0x802605
  800b74:	ff 75 0c             	pushl  0xc(%ebp)
  800b77:	ff 75 08             	pushl  0x8(%ebp)
  800b7a:	e8 70 02 00 00       	call   800def <printfmt>
  800b7f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b82:	e9 5b 02 00 00       	jmp    800de2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b87:	56                   	push   %esi
  800b88:	68 0e 26 80 00       	push   $0x80260e
  800b8d:	ff 75 0c             	pushl  0xc(%ebp)
  800b90:	ff 75 08             	pushl  0x8(%ebp)
  800b93:	e8 57 02 00 00       	call   800def <printfmt>
  800b98:	83 c4 10             	add    $0x10,%esp
			break;
  800b9b:	e9 42 02 00 00       	jmp    800de2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ba0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba3:	83 c0 04             	add    $0x4,%eax
  800ba6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ba9:	8b 45 14             	mov    0x14(%ebp),%eax
  800bac:	83 e8 04             	sub    $0x4,%eax
  800baf:	8b 30                	mov    (%eax),%esi
  800bb1:	85 f6                	test   %esi,%esi
  800bb3:	75 05                	jne    800bba <vprintfmt+0x1a6>
				p = "(null)";
  800bb5:	be 11 26 80 00       	mov    $0x802611,%esi
			if (width > 0 && padc != '-')
  800bba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bbe:	7e 6d                	jle    800c2d <vprintfmt+0x219>
  800bc0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bc4:	74 67                	je     800c2d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bc6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bc9:	83 ec 08             	sub    $0x8,%esp
  800bcc:	50                   	push   %eax
  800bcd:	56                   	push   %esi
  800bce:	e8 1e 03 00 00       	call   800ef1 <strnlen>
  800bd3:	83 c4 10             	add    $0x10,%esp
  800bd6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bd9:	eb 16                	jmp    800bf1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bdb:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bdf:	83 ec 08             	sub    $0x8,%esp
  800be2:	ff 75 0c             	pushl  0xc(%ebp)
  800be5:	50                   	push   %eax
  800be6:	8b 45 08             	mov    0x8(%ebp),%eax
  800be9:	ff d0                	call   *%eax
  800beb:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bee:	ff 4d e4             	decl   -0x1c(%ebp)
  800bf1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bf5:	7f e4                	jg     800bdb <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bf7:	eb 34                	jmp    800c2d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bf9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bfd:	74 1c                	je     800c1b <vprintfmt+0x207>
  800bff:	83 fb 1f             	cmp    $0x1f,%ebx
  800c02:	7e 05                	jle    800c09 <vprintfmt+0x1f5>
  800c04:	83 fb 7e             	cmp    $0x7e,%ebx
  800c07:	7e 12                	jle    800c1b <vprintfmt+0x207>
					putch('?', putdat);
  800c09:	83 ec 08             	sub    $0x8,%esp
  800c0c:	ff 75 0c             	pushl  0xc(%ebp)
  800c0f:	6a 3f                	push   $0x3f
  800c11:	8b 45 08             	mov    0x8(%ebp),%eax
  800c14:	ff d0                	call   *%eax
  800c16:	83 c4 10             	add    $0x10,%esp
  800c19:	eb 0f                	jmp    800c2a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c1b:	83 ec 08             	sub    $0x8,%esp
  800c1e:	ff 75 0c             	pushl  0xc(%ebp)
  800c21:	53                   	push   %ebx
  800c22:	8b 45 08             	mov    0x8(%ebp),%eax
  800c25:	ff d0                	call   *%eax
  800c27:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c2a:	ff 4d e4             	decl   -0x1c(%ebp)
  800c2d:	89 f0                	mov    %esi,%eax
  800c2f:	8d 70 01             	lea    0x1(%eax),%esi
  800c32:	8a 00                	mov    (%eax),%al
  800c34:	0f be d8             	movsbl %al,%ebx
  800c37:	85 db                	test   %ebx,%ebx
  800c39:	74 24                	je     800c5f <vprintfmt+0x24b>
  800c3b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c3f:	78 b8                	js     800bf9 <vprintfmt+0x1e5>
  800c41:	ff 4d e0             	decl   -0x20(%ebp)
  800c44:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c48:	79 af                	jns    800bf9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c4a:	eb 13                	jmp    800c5f <vprintfmt+0x24b>
				putch(' ', putdat);
  800c4c:	83 ec 08             	sub    $0x8,%esp
  800c4f:	ff 75 0c             	pushl  0xc(%ebp)
  800c52:	6a 20                	push   $0x20
  800c54:	8b 45 08             	mov    0x8(%ebp),%eax
  800c57:	ff d0                	call   *%eax
  800c59:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c5c:	ff 4d e4             	decl   -0x1c(%ebp)
  800c5f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c63:	7f e7                	jg     800c4c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c65:	e9 78 01 00 00       	jmp    800de2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c6a:	83 ec 08             	sub    $0x8,%esp
  800c6d:	ff 75 e8             	pushl  -0x18(%ebp)
  800c70:	8d 45 14             	lea    0x14(%ebp),%eax
  800c73:	50                   	push   %eax
  800c74:	e8 3c fd ff ff       	call   8009b5 <getint>
  800c79:	83 c4 10             	add    $0x10,%esp
  800c7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c7f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c88:	85 d2                	test   %edx,%edx
  800c8a:	79 23                	jns    800caf <vprintfmt+0x29b>
				putch('-', putdat);
  800c8c:	83 ec 08             	sub    $0x8,%esp
  800c8f:	ff 75 0c             	pushl  0xc(%ebp)
  800c92:	6a 2d                	push   $0x2d
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	ff d0                	call   *%eax
  800c99:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c9f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca2:	f7 d8                	neg    %eax
  800ca4:	83 d2 00             	adc    $0x0,%edx
  800ca7:	f7 da                	neg    %edx
  800ca9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cac:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800caf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cb6:	e9 bc 00 00 00       	jmp    800d77 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 e8             	pushl  -0x18(%ebp)
  800cc1:	8d 45 14             	lea    0x14(%ebp),%eax
  800cc4:	50                   	push   %eax
  800cc5:	e8 84 fc ff ff       	call   80094e <getuint>
  800cca:	83 c4 10             	add    $0x10,%esp
  800ccd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cd0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cd3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cda:	e9 98 00 00 00       	jmp    800d77 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cdf:	83 ec 08             	sub    $0x8,%esp
  800ce2:	ff 75 0c             	pushl  0xc(%ebp)
  800ce5:	6a 58                	push   $0x58
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cea:	ff d0                	call   *%eax
  800cec:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cef:	83 ec 08             	sub    $0x8,%esp
  800cf2:	ff 75 0c             	pushl  0xc(%ebp)
  800cf5:	6a 58                	push   $0x58
  800cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfa:	ff d0                	call   *%eax
  800cfc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cff:	83 ec 08             	sub    $0x8,%esp
  800d02:	ff 75 0c             	pushl  0xc(%ebp)
  800d05:	6a 58                	push   $0x58
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	ff d0                	call   *%eax
  800d0c:	83 c4 10             	add    $0x10,%esp
			break;
  800d0f:	e9 ce 00 00 00       	jmp    800de2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d14:	83 ec 08             	sub    $0x8,%esp
  800d17:	ff 75 0c             	pushl  0xc(%ebp)
  800d1a:	6a 30                	push   $0x30
  800d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1f:	ff d0                	call   *%eax
  800d21:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d24:	83 ec 08             	sub    $0x8,%esp
  800d27:	ff 75 0c             	pushl  0xc(%ebp)
  800d2a:	6a 78                	push   $0x78
  800d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2f:	ff d0                	call   *%eax
  800d31:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d34:	8b 45 14             	mov    0x14(%ebp),%eax
  800d37:	83 c0 04             	add    $0x4,%eax
  800d3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800d3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800d40:	83 e8 04             	sub    $0x4,%eax
  800d43:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d45:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d48:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d4f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d56:	eb 1f                	jmp    800d77 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d58:	83 ec 08             	sub    $0x8,%esp
  800d5b:	ff 75 e8             	pushl  -0x18(%ebp)
  800d5e:	8d 45 14             	lea    0x14(%ebp),%eax
  800d61:	50                   	push   %eax
  800d62:	e8 e7 fb ff ff       	call   80094e <getuint>
  800d67:	83 c4 10             	add    $0x10,%esp
  800d6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d6d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d70:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d77:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d7e:	83 ec 04             	sub    $0x4,%esp
  800d81:	52                   	push   %edx
  800d82:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d85:	50                   	push   %eax
  800d86:	ff 75 f4             	pushl  -0xc(%ebp)
  800d89:	ff 75 f0             	pushl  -0x10(%ebp)
  800d8c:	ff 75 0c             	pushl  0xc(%ebp)
  800d8f:	ff 75 08             	pushl  0x8(%ebp)
  800d92:	e8 00 fb ff ff       	call   800897 <printnum>
  800d97:	83 c4 20             	add    $0x20,%esp
			break;
  800d9a:	eb 46                	jmp    800de2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d9c:	83 ec 08             	sub    $0x8,%esp
  800d9f:	ff 75 0c             	pushl  0xc(%ebp)
  800da2:	53                   	push   %ebx
  800da3:	8b 45 08             	mov    0x8(%ebp),%eax
  800da6:	ff d0                	call   *%eax
  800da8:	83 c4 10             	add    $0x10,%esp
			break;
  800dab:	eb 35                	jmp    800de2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dad:	c6 05 80 30 80 00 00 	movb   $0x0,0x803080
			break;
  800db4:	eb 2c                	jmp    800de2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800db6:	c6 05 80 30 80 00 01 	movb   $0x1,0x803080
			break;
  800dbd:	eb 23                	jmp    800de2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800dbf:	83 ec 08             	sub    $0x8,%esp
  800dc2:	ff 75 0c             	pushl  0xc(%ebp)
  800dc5:	6a 25                	push   $0x25
  800dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dca:	ff d0                	call   *%eax
  800dcc:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dcf:	ff 4d 10             	decl   0x10(%ebp)
  800dd2:	eb 03                	jmp    800dd7 <vprintfmt+0x3c3>
  800dd4:	ff 4d 10             	decl   0x10(%ebp)
  800dd7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dda:	48                   	dec    %eax
  800ddb:	8a 00                	mov    (%eax),%al
  800ddd:	3c 25                	cmp    $0x25,%al
  800ddf:	75 f3                	jne    800dd4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800de1:	90                   	nop
		}
	}
  800de2:	e9 35 fc ff ff       	jmp    800a1c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800de7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800de8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800deb:	5b                   	pop    %ebx
  800dec:	5e                   	pop    %esi
  800ded:	5d                   	pop    %ebp
  800dee:	c3                   	ret    

00800def <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800def:	55                   	push   %ebp
  800df0:	89 e5                	mov    %esp,%ebp
  800df2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800df5:	8d 45 10             	lea    0x10(%ebp),%eax
  800df8:	83 c0 04             	add    $0x4,%eax
  800dfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dfe:	8b 45 10             	mov    0x10(%ebp),%eax
  800e01:	ff 75 f4             	pushl  -0xc(%ebp)
  800e04:	50                   	push   %eax
  800e05:	ff 75 0c             	pushl  0xc(%ebp)
  800e08:	ff 75 08             	pushl  0x8(%ebp)
  800e0b:	e8 04 fc ff ff       	call   800a14 <vprintfmt>
  800e10:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e13:	90                   	nop
  800e14:	c9                   	leave  
  800e15:	c3                   	ret    

00800e16 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e16:	55                   	push   %ebp
  800e17:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1c:	8b 40 08             	mov    0x8(%eax),%eax
  800e1f:	8d 50 01             	lea    0x1(%eax),%edx
  800e22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e25:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2b:	8b 10                	mov    (%eax),%edx
  800e2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e30:	8b 40 04             	mov    0x4(%eax),%eax
  800e33:	39 c2                	cmp    %eax,%edx
  800e35:	73 12                	jae    800e49 <sprintputch+0x33>
		*b->buf++ = ch;
  800e37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3a:	8b 00                	mov    (%eax),%eax
  800e3c:	8d 48 01             	lea    0x1(%eax),%ecx
  800e3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e42:	89 0a                	mov    %ecx,(%edx)
  800e44:	8b 55 08             	mov    0x8(%ebp),%edx
  800e47:	88 10                	mov    %dl,(%eax)
}
  800e49:	90                   	nop
  800e4a:	5d                   	pop    %ebp
  800e4b:	c3                   	ret    

00800e4c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e4c:	55                   	push   %ebp
  800e4d:	89 e5                	mov    %esp,%ebp
  800e4f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e61:	01 d0                	add    %edx,%eax
  800e63:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e66:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e6d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e71:	74 06                	je     800e79 <vsnprintf+0x2d>
  800e73:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e77:	7f 07                	jg     800e80 <vsnprintf+0x34>
		return -E_INVAL;
  800e79:	b8 03 00 00 00       	mov    $0x3,%eax
  800e7e:	eb 20                	jmp    800ea0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e80:	ff 75 14             	pushl  0x14(%ebp)
  800e83:	ff 75 10             	pushl  0x10(%ebp)
  800e86:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e89:	50                   	push   %eax
  800e8a:	68 16 0e 80 00       	push   $0x800e16
  800e8f:	e8 80 fb ff ff       	call   800a14 <vprintfmt>
  800e94:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e9a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ea0:	c9                   	leave  
  800ea1:	c3                   	ret    

00800ea2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ea2:	55                   	push   %ebp
  800ea3:	89 e5                	mov    %esp,%ebp
  800ea5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ea8:	8d 45 10             	lea    0x10(%ebp),%eax
  800eab:	83 c0 04             	add    $0x4,%eax
  800eae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800eb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800eb4:	ff 75 f4             	pushl  -0xc(%ebp)
  800eb7:	50                   	push   %eax
  800eb8:	ff 75 0c             	pushl  0xc(%ebp)
  800ebb:	ff 75 08             	pushl  0x8(%ebp)
  800ebe:	e8 89 ff ff ff       	call   800e4c <vsnprintf>
  800ec3:	83 c4 10             	add    $0x10,%esp
  800ec6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ec9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ecc:	c9                   	leave  
  800ecd:	c3                   	ret    

00800ece <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ece:	55                   	push   %ebp
  800ecf:	89 e5                	mov    %esp,%ebp
  800ed1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ed4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800edb:	eb 06                	jmp    800ee3 <strlen+0x15>
		n++;
  800edd:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ee0:	ff 45 08             	incl   0x8(%ebp)
  800ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee6:	8a 00                	mov    (%eax),%al
  800ee8:	84 c0                	test   %al,%al
  800eea:	75 f1                	jne    800edd <strlen+0xf>
		n++;
	return n;
  800eec:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eef:	c9                   	leave  
  800ef0:	c3                   	ret    

00800ef1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ef1:	55                   	push   %ebp
  800ef2:	89 e5                	mov    %esp,%ebp
  800ef4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ef7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800efe:	eb 09                	jmp    800f09 <strnlen+0x18>
		n++;
  800f00:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f03:	ff 45 08             	incl   0x8(%ebp)
  800f06:	ff 4d 0c             	decl   0xc(%ebp)
  800f09:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f0d:	74 09                	je     800f18 <strnlen+0x27>
  800f0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f12:	8a 00                	mov    (%eax),%al
  800f14:	84 c0                	test   %al,%al
  800f16:	75 e8                	jne    800f00 <strnlen+0xf>
		n++;
	return n;
  800f18:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f1b:	c9                   	leave  
  800f1c:	c3                   	ret    

00800f1d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f1d:	55                   	push   %ebp
  800f1e:	89 e5                	mov    %esp,%ebp
  800f20:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
  800f26:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f29:	90                   	nop
  800f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2d:	8d 50 01             	lea    0x1(%eax),%edx
  800f30:	89 55 08             	mov    %edx,0x8(%ebp)
  800f33:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f36:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f39:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f3c:	8a 12                	mov    (%edx),%dl
  800f3e:	88 10                	mov    %dl,(%eax)
  800f40:	8a 00                	mov    (%eax),%al
  800f42:	84 c0                	test   %al,%al
  800f44:	75 e4                	jne    800f2a <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f46:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f49:	c9                   	leave  
  800f4a:	c3                   	ret    

00800f4b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f4b:	55                   	push   %ebp
  800f4c:	89 e5                	mov    %esp,%ebp
  800f4e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f57:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f5e:	eb 1f                	jmp    800f7f <strncpy+0x34>
		*dst++ = *src;
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
  800f63:	8d 50 01             	lea    0x1(%eax),%edx
  800f66:	89 55 08             	mov    %edx,0x8(%ebp)
  800f69:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f6c:	8a 12                	mov    (%edx),%dl
  800f6e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	84 c0                	test   %al,%al
  800f77:	74 03                	je     800f7c <strncpy+0x31>
			src++;
  800f79:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f7c:	ff 45 fc             	incl   -0x4(%ebp)
  800f7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f82:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f85:	72 d9                	jb     800f60 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f87:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f8a:	c9                   	leave  
  800f8b:	c3                   	ret    

00800f8c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f8c:	55                   	push   %ebp
  800f8d:	89 e5                	mov    %esp,%ebp
  800f8f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f98:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f9c:	74 30                	je     800fce <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f9e:	eb 16                	jmp    800fb6 <strlcpy+0x2a>
			*dst++ = *src++;
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	8d 50 01             	lea    0x1(%eax),%edx
  800fa6:	89 55 08             	mov    %edx,0x8(%ebp)
  800fa9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fac:	8d 4a 01             	lea    0x1(%edx),%ecx
  800faf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fb2:	8a 12                	mov    (%edx),%dl
  800fb4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fb6:	ff 4d 10             	decl   0x10(%ebp)
  800fb9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fbd:	74 09                	je     800fc8 <strlcpy+0x3c>
  800fbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc2:	8a 00                	mov    (%eax),%al
  800fc4:	84 c0                	test   %al,%al
  800fc6:	75 d8                	jne    800fa0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fce:	8b 55 08             	mov    0x8(%ebp),%edx
  800fd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd4:	29 c2                	sub    %eax,%edx
  800fd6:	89 d0                	mov    %edx,%eax
}
  800fd8:	c9                   	leave  
  800fd9:	c3                   	ret    

00800fda <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fda:	55                   	push   %ebp
  800fdb:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fdd:	eb 06                	jmp    800fe5 <strcmp+0xb>
		p++, q++;
  800fdf:	ff 45 08             	incl   0x8(%ebp)
  800fe2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe8:	8a 00                	mov    (%eax),%al
  800fea:	84 c0                	test   %al,%al
  800fec:	74 0e                	je     800ffc <strcmp+0x22>
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff1:	8a 10                	mov    (%eax),%dl
  800ff3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff6:	8a 00                	mov    (%eax),%al
  800ff8:	38 c2                	cmp    %al,%dl
  800ffa:	74 e3                	je     800fdf <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ffc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fff:	8a 00                	mov    (%eax),%al
  801001:	0f b6 d0             	movzbl %al,%edx
  801004:	8b 45 0c             	mov    0xc(%ebp),%eax
  801007:	8a 00                	mov    (%eax),%al
  801009:	0f b6 c0             	movzbl %al,%eax
  80100c:	29 c2                	sub    %eax,%edx
  80100e:	89 d0                	mov    %edx,%eax
}
  801010:	5d                   	pop    %ebp
  801011:	c3                   	ret    

00801012 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801012:	55                   	push   %ebp
  801013:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801015:	eb 09                	jmp    801020 <strncmp+0xe>
		n--, p++, q++;
  801017:	ff 4d 10             	decl   0x10(%ebp)
  80101a:	ff 45 08             	incl   0x8(%ebp)
  80101d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801020:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801024:	74 17                	je     80103d <strncmp+0x2b>
  801026:	8b 45 08             	mov    0x8(%ebp),%eax
  801029:	8a 00                	mov    (%eax),%al
  80102b:	84 c0                	test   %al,%al
  80102d:	74 0e                	je     80103d <strncmp+0x2b>
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
  801032:	8a 10                	mov    (%eax),%dl
  801034:	8b 45 0c             	mov    0xc(%ebp),%eax
  801037:	8a 00                	mov    (%eax),%al
  801039:	38 c2                	cmp    %al,%dl
  80103b:	74 da                	je     801017 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80103d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801041:	75 07                	jne    80104a <strncmp+0x38>
		return 0;
  801043:	b8 00 00 00 00       	mov    $0x0,%eax
  801048:	eb 14                	jmp    80105e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80104a:	8b 45 08             	mov    0x8(%ebp),%eax
  80104d:	8a 00                	mov    (%eax),%al
  80104f:	0f b6 d0             	movzbl %al,%edx
  801052:	8b 45 0c             	mov    0xc(%ebp),%eax
  801055:	8a 00                	mov    (%eax),%al
  801057:	0f b6 c0             	movzbl %al,%eax
  80105a:	29 c2                	sub    %eax,%edx
  80105c:	89 d0                	mov    %edx,%eax
}
  80105e:	5d                   	pop    %ebp
  80105f:	c3                   	ret    

00801060 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801060:	55                   	push   %ebp
  801061:	89 e5                	mov    %esp,%ebp
  801063:	83 ec 04             	sub    $0x4,%esp
  801066:	8b 45 0c             	mov    0xc(%ebp),%eax
  801069:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80106c:	eb 12                	jmp    801080 <strchr+0x20>
		if (*s == c)
  80106e:	8b 45 08             	mov    0x8(%ebp),%eax
  801071:	8a 00                	mov    (%eax),%al
  801073:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801076:	75 05                	jne    80107d <strchr+0x1d>
			return (char *) s;
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	eb 11                	jmp    80108e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80107d:	ff 45 08             	incl   0x8(%ebp)
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
  801083:	8a 00                	mov    (%eax),%al
  801085:	84 c0                	test   %al,%al
  801087:	75 e5                	jne    80106e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801089:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80108e:	c9                   	leave  
  80108f:	c3                   	ret    

00801090 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801090:	55                   	push   %ebp
  801091:	89 e5                	mov    %esp,%ebp
  801093:	83 ec 04             	sub    $0x4,%esp
  801096:	8b 45 0c             	mov    0xc(%ebp),%eax
  801099:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80109c:	eb 0d                	jmp    8010ab <strfind+0x1b>
		if (*s == c)
  80109e:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a1:	8a 00                	mov    (%eax),%al
  8010a3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010a6:	74 0e                	je     8010b6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010a8:	ff 45 08             	incl   0x8(%ebp)
  8010ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ae:	8a 00                	mov    (%eax),%al
  8010b0:	84 c0                	test   %al,%al
  8010b2:	75 ea                	jne    80109e <strfind+0xe>
  8010b4:	eb 01                	jmp    8010b7 <strfind+0x27>
		if (*s == c)
			break;
  8010b6:	90                   	nop
	return (char *) s;
  8010b7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ba:	c9                   	leave  
  8010bb:	c3                   	ret    

008010bc <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010bc:	55                   	push   %ebp
  8010bd:	89 e5                	mov    %esp,%ebp
  8010bf:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010c8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010cc:	76 63                	jbe    801131 <memset+0x75>
		uint64 data_block = c;
  8010ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d1:	99                   	cltd   
  8010d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010d5:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010de:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010e2:	c1 e0 08             	shl    $0x8,%eax
  8010e5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010e8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010f5:	c1 e0 10             	shl    $0x10,%eax
  8010f8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010fb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801101:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801104:	89 c2                	mov    %eax,%edx
  801106:	b8 00 00 00 00       	mov    $0x0,%eax
  80110b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80110e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801111:	eb 18                	jmp    80112b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801113:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801116:	8d 41 08             	lea    0x8(%ecx),%eax
  801119:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80111c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801122:	89 01                	mov    %eax,(%ecx)
  801124:	89 51 04             	mov    %edx,0x4(%ecx)
  801127:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80112b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80112f:	77 e2                	ja     801113 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801131:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801135:	74 23                	je     80115a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801137:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80113d:	eb 0e                	jmp    80114d <memset+0x91>
			*p8++ = (uint8)c;
  80113f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801142:	8d 50 01             	lea    0x1(%eax),%edx
  801145:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801148:	8b 55 0c             	mov    0xc(%ebp),%edx
  80114b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80114d:	8b 45 10             	mov    0x10(%ebp),%eax
  801150:	8d 50 ff             	lea    -0x1(%eax),%edx
  801153:	89 55 10             	mov    %edx,0x10(%ebp)
  801156:	85 c0                	test   %eax,%eax
  801158:	75 e5                	jne    80113f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80115a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80115d:	c9                   	leave  
  80115e:	c3                   	ret    

0080115f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80115f:	55                   	push   %ebp
  801160:	89 e5                	mov    %esp,%ebp
  801162:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801165:	8b 45 0c             	mov    0xc(%ebp),%eax
  801168:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80116b:	8b 45 08             	mov    0x8(%ebp),%eax
  80116e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801171:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801175:	76 24                	jbe    80119b <memcpy+0x3c>
		while(n >= 8){
  801177:	eb 1c                	jmp    801195 <memcpy+0x36>
			*d64 = *s64;
  801179:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117c:	8b 50 04             	mov    0x4(%eax),%edx
  80117f:	8b 00                	mov    (%eax),%eax
  801181:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801184:	89 01                	mov    %eax,(%ecx)
  801186:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801189:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80118d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801191:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801195:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801199:	77 de                	ja     801179 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80119b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80119f:	74 31                	je     8011d2 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011ad:	eb 16                	jmp    8011c5 <memcpy+0x66>
			*d8++ = *s8++;
  8011af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011b2:	8d 50 01             	lea    0x1(%eax),%edx
  8011b5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011b8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011bb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011be:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011c1:	8a 12                	mov    (%edx),%dl
  8011c3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011cb:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ce:	85 c0                	test   %eax,%eax
  8011d0:	75 dd                	jne    8011af <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011d2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011d5:	c9                   	leave  
  8011d6:	c3                   	ret    

008011d7 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011d7:	55                   	push   %ebp
  8011d8:	89 e5                	mov    %esp,%ebp
  8011da:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ec:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011ef:	73 50                	jae    801241 <memmove+0x6a>
  8011f1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f7:	01 d0                	add    %edx,%eax
  8011f9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011fc:	76 43                	jbe    801241 <memmove+0x6a>
		s += n;
  8011fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801201:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801204:	8b 45 10             	mov    0x10(%ebp),%eax
  801207:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80120a:	eb 10                	jmp    80121c <memmove+0x45>
			*--d = *--s;
  80120c:	ff 4d f8             	decl   -0x8(%ebp)
  80120f:	ff 4d fc             	decl   -0x4(%ebp)
  801212:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801215:	8a 10                	mov    (%eax),%dl
  801217:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80121c:	8b 45 10             	mov    0x10(%ebp),%eax
  80121f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801222:	89 55 10             	mov    %edx,0x10(%ebp)
  801225:	85 c0                	test   %eax,%eax
  801227:	75 e3                	jne    80120c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801229:	eb 23                	jmp    80124e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80122b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122e:	8d 50 01             	lea    0x1(%eax),%edx
  801231:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801234:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801237:	8d 4a 01             	lea    0x1(%edx),%ecx
  80123a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80123d:	8a 12                	mov    (%edx),%dl
  80123f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801241:	8b 45 10             	mov    0x10(%ebp),%eax
  801244:	8d 50 ff             	lea    -0x1(%eax),%edx
  801247:	89 55 10             	mov    %edx,0x10(%ebp)
  80124a:	85 c0                	test   %eax,%eax
  80124c:	75 dd                	jne    80122b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801251:	c9                   	leave  
  801252:	c3                   	ret    

00801253 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801253:	55                   	push   %ebp
  801254:	89 e5                	mov    %esp,%ebp
  801256:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80125f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801262:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801265:	eb 2a                	jmp    801291 <memcmp+0x3e>
		if (*s1 != *s2)
  801267:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80126a:	8a 10                	mov    (%eax),%dl
  80126c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	38 c2                	cmp    %al,%dl
  801273:	74 16                	je     80128b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801275:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	0f b6 d0             	movzbl %al,%edx
  80127d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801280:	8a 00                	mov    (%eax),%al
  801282:	0f b6 c0             	movzbl %al,%eax
  801285:	29 c2                	sub    %eax,%edx
  801287:	89 d0                	mov    %edx,%eax
  801289:	eb 18                	jmp    8012a3 <memcmp+0x50>
		s1++, s2++;
  80128b:	ff 45 fc             	incl   -0x4(%ebp)
  80128e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801291:	8b 45 10             	mov    0x10(%ebp),%eax
  801294:	8d 50 ff             	lea    -0x1(%eax),%edx
  801297:	89 55 10             	mov    %edx,0x10(%ebp)
  80129a:	85 c0                	test   %eax,%eax
  80129c:	75 c9                	jne    801267 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80129e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012a3:	c9                   	leave  
  8012a4:	c3                   	ret    

008012a5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012a5:	55                   	push   %ebp
  8012a6:	89 e5                	mov    %esp,%ebp
  8012a8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b1:	01 d0                	add    %edx,%eax
  8012b3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012b6:	eb 15                	jmp    8012cd <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bb:	8a 00                	mov    (%eax),%al
  8012bd:	0f b6 d0             	movzbl %al,%edx
  8012c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c3:	0f b6 c0             	movzbl %al,%eax
  8012c6:	39 c2                	cmp    %eax,%edx
  8012c8:	74 0d                	je     8012d7 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012ca:	ff 45 08             	incl   0x8(%ebp)
  8012cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012d3:	72 e3                	jb     8012b8 <memfind+0x13>
  8012d5:	eb 01                	jmp    8012d8 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012d7:	90                   	nop
	return (void *) s;
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012db:	c9                   	leave  
  8012dc:	c3                   	ret    

008012dd <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012dd:	55                   	push   %ebp
  8012de:	89 e5                	mov    %esp,%ebp
  8012e0:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012e3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012ea:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012f1:	eb 03                	jmp    8012f6 <strtol+0x19>
		s++;
  8012f3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f9:	8a 00                	mov    (%eax),%al
  8012fb:	3c 20                	cmp    $0x20,%al
  8012fd:	74 f4                	je     8012f3 <strtol+0x16>
  8012ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801302:	8a 00                	mov    (%eax),%al
  801304:	3c 09                	cmp    $0x9,%al
  801306:	74 eb                	je     8012f3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801308:	8b 45 08             	mov    0x8(%ebp),%eax
  80130b:	8a 00                	mov    (%eax),%al
  80130d:	3c 2b                	cmp    $0x2b,%al
  80130f:	75 05                	jne    801316 <strtol+0x39>
		s++;
  801311:	ff 45 08             	incl   0x8(%ebp)
  801314:	eb 13                	jmp    801329 <strtol+0x4c>
	else if (*s == '-')
  801316:	8b 45 08             	mov    0x8(%ebp),%eax
  801319:	8a 00                	mov    (%eax),%al
  80131b:	3c 2d                	cmp    $0x2d,%al
  80131d:	75 0a                	jne    801329 <strtol+0x4c>
		s++, neg = 1;
  80131f:	ff 45 08             	incl   0x8(%ebp)
  801322:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801329:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80132d:	74 06                	je     801335 <strtol+0x58>
  80132f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801333:	75 20                	jne    801355 <strtol+0x78>
  801335:	8b 45 08             	mov    0x8(%ebp),%eax
  801338:	8a 00                	mov    (%eax),%al
  80133a:	3c 30                	cmp    $0x30,%al
  80133c:	75 17                	jne    801355 <strtol+0x78>
  80133e:	8b 45 08             	mov    0x8(%ebp),%eax
  801341:	40                   	inc    %eax
  801342:	8a 00                	mov    (%eax),%al
  801344:	3c 78                	cmp    $0x78,%al
  801346:	75 0d                	jne    801355 <strtol+0x78>
		s += 2, base = 16;
  801348:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80134c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801353:	eb 28                	jmp    80137d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801355:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801359:	75 15                	jne    801370 <strtol+0x93>
  80135b:	8b 45 08             	mov    0x8(%ebp),%eax
  80135e:	8a 00                	mov    (%eax),%al
  801360:	3c 30                	cmp    $0x30,%al
  801362:	75 0c                	jne    801370 <strtol+0x93>
		s++, base = 8;
  801364:	ff 45 08             	incl   0x8(%ebp)
  801367:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80136e:	eb 0d                	jmp    80137d <strtol+0xa0>
	else if (base == 0)
  801370:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801374:	75 07                	jne    80137d <strtol+0xa0>
		base = 10;
  801376:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80137d:	8b 45 08             	mov    0x8(%ebp),%eax
  801380:	8a 00                	mov    (%eax),%al
  801382:	3c 2f                	cmp    $0x2f,%al
  801384:	7e 19                	jle    80139f <strtol+0xc2>
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	8a 00                	mov    (%eax),%al
  80138b:	3c 39                	cmp    $0x39,%al
  80138d:	7f 10                	jg     80139f <strtol+0xc2>
			dig = *s - '0';
  80138f:	8b 45 08             	mov    0x8(%ebp),%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	0f be c0             	movsbl %al,%eax
  801397:	83 e8 30             	sub    $0x30,%eax
  80139a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80139d:	eb 42                	jmp    8013e1 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80139f:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	3c 60                	cmp    $0x60,%al
  8013a6:	7e 19                	jle    8013c1 <strtol+0xe4>
  8013a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ab:	8a 00                	mov    (%eax),%al
  8013ad:	3c 7a                	cmp    $0x7a,%al
  8013af:	7f 10                	jg     8013c1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	0f be c0             	movsbl %al,%eax
  8013b9:	83 e8 57             	sub    $0x57,%eax
  8013bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013bf:	eb 20                	jmp    8013e1 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c4:	8a 00                	mov    (%eax),%al
  8013c6:	3c 40                	cmp    $0x40,%al
  8013c8:	7e 39                	jle    801403 <strtol+0x126>
  8013ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cd:	8a 00                	mov    (%eax),%al
  8013cf:	3c 5a                	cmp    $0x5a,%al
  8013d1:	7f 30                	jg     801403 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	8a 00                	mov    (%eax),%al
  8013d8:	0f be c0             	movsbl %al,%eax
  8013db:	83 e8 37             	sub    $0x37,%eax
  8013de:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013e4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013e7:	7d 19                	jge    801402 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013e9:	ff 45 08             	incl   0x8(%ebp)
  8013ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ef:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013f3:	89 c2                	mov    %eax,%edx
  8013f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013f8:	01 d0                	add    %edx,%eax
  8013fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013fd:	e9 7b ff ff ff       	jmp    80137d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801402:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801403:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801407:	74 08                	je     801411 <strtol+0x134>
		*endptr = (char *) s;
  801409:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140c:	8b 55 08             	mov    0x8(%ebp),%edx
  80140f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801411:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801415:	74 07                	je     80141e <strtol+0x141>
  801417:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80141a:	f7 d8                	neg    %eax
  80141c:	eb 03                	jmp    801421 <strtol+0x144>
  80141e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801421:	c9                   	leave  
  801422:	c3                   	ret    

00801423 <ltostr>:

void
ltostr(long value, char *str)
{
  801423:	55                   	push   %ebp
  801424:	89 e5                	mov    %esp,%ebp
  801426:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801429:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801430:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801437:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80143b:	79 13                	jns    801450 <ltostr+0x2d>
	{
		neg = 1;
  80143d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801444:	8b 45 0c             	mov    0xc(%ebp),%eax
  801447:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80144a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80144d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801450:	8b 45 08             	mov    0x8(%ebp),%eax
  801453:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801458:	99                   	cltd   
  801459:	f7 f9                	idiv   %ecx
  80145b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80145e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801461:	8d 50 01             	lea    0x1(%eax),%edx
  801464:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801467:	89 c2                	mov    %eax,%edx
  801469:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146c:	01 d0                	add    %edx,%eax
  80146e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801471:	83 c2 30             	add    $0x30,%edx
  801474:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801476:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801479:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80147e:	f7 e9                	imul   %ecx
  801480:	c1 fa 02             	sar    $0x2,%edx
  801483:	89 c8                	mov    %ecx,%eax
  801485:	c1 f8 1f             	sar    $0x1f,%eax
  801488:	29 c2                	sub    %eax,%edx
  80148a:	89 d0                	mov    %edx,%eax
  80148c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80148f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801493:	75 bb                	jne    801450 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801495:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80149c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80149f:	48                   	dec    %eax
  8014a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014a3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014a7:	74 3d                	je     8014e6 <ltostr+0xc3>
		start = 1 ;
  8014a9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014b0:	eb 34                	jmp    8014e6 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b8:	01 d0                	add    %edx,%eax
  8014ba:	8a 00                	mov    (%eax),%al
  8014bc:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c5:	01 c2                	add    %eax,%edx
  8014c7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cd:	01 c8                	add    %ecx,%eax
  8014cf:	8a 00                	mov    (%eax),%al
  8014d1:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014d3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d9:	01 c2                	add    %eax,%edx
  8014db:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014de:	88 02                	mov    %al,(%edx)
		start++ ;
  8014e0:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014e3:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014e9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014ec:	7c c4                	jl     8014b2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014ee:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f4:	01 d0                	add    %edx,%eax
  8014f6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014f9:	90                   	nop
  8014fa:	c9                   	leave  
  8014fb:	c3                   	ret    

008014fc <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014fc:	55                   	push   %ebp
  8014fd:	89 e5                	mov    %esp,%ebp
  8014ff:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801502:	ff 75 08             	pushl  0x8(%ebp)
  801505:	e8 c4 f9 ff ff       	call   800ece <strlen>
  80150a:	83 c4 04             	add    $0x4,%esp
  80150d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801510:	ff 75 0c             	pushl  0xc(%ebp)
  801513:	e8 b6 f9 ff ff       	call   800ece <strlen>
  801518:	83 c4 04             	add    $0x4,%esp
  80151b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80151e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801525:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80152c:	eb 17                	jmp    801545 <strcconcat+0x49>
		final[s] = str1[s] ;
  80152e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801531:	8b 45 10             	mov    0x10(%ebp),%eax
  801534:	01 c2                	add    %eax,%edx
  801536:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	01 c8                	add    %ecx,%eax
  80153e:	8a 00                	mov    (%eax),%al
  801540:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801542:	ff 45 fc             	incl   -0x4(%ebp)
  801545:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801548:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80154b:	7c e1                	jl     80152e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80154d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801554:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80155b:	eb 1f                	jmp    80157c <strcconcat+0x80>
		final[s++] = str2[i] ;
  80155d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801560:	8d 50 01             	lea    0x1(%eax),%edx
  801563:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801566:	89 c2                	mov    %eax,%edx
  801568:	8b 45 10             	mov    0x10(%ebp),%eax
  80156b:	01 c2                	add    %eax,%edx
  80156d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801570:	8b 45 0c             	mov    0xc(%ebp),%eax
  801573:	01 c8                	add    %ecx,%eax
  801575:	8a 00                	mov    (%eax),%al
  801577:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801579:	ff 45 f8             	incl   -0x8(%ebp)
  80157c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80157f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801582:	7c d9                	jl     80155d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801584:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801587:	8b 45 10             	mov    0x10(%ebp),%eax
  80158a:	01 d0                	add    %edx,%eax
  80158c:	c6 00 00             	movb   $0x0,(%eax)
}
  80158f:	90                   	nop
  801590:	c9                   	leave  
  801591:	c3                   	ret    

00801592 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801592:	55                   	push   %ebp
  801593:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801595:	8b 45 14             	mov    0x14(%ebp),%eax
  801598:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80159e:	8b 45 14             	mov    0x14(%ebp),%eax
  8015a1:	8b 00                	mov    (%eax),%eax
  8015a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ad:	01 d0                	add    %edx,%eax
  8015af:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015b5:	eb 0c                	jmp    8015c3 <strsplit+0x31>
			*string++ = 0;
  8015b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ba:	8d 50 01             	lea    0x1(%eax),%edx
  8015bd:	89 55 08             	mov    %edx,0x8(%ebp)
  8015c0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c6:	8a 00                	mov    (%eax),%al
  8015c8:	84 c0                	test   %al,%al
  8015ca:	74 18                	je     8015e4 <strsplit+0x52>
  8015cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cf:	8a 00                	mov    (%eax),%al
  8015d1:	0f be c0             	movsbl %al,%eax
  8015d4:	50                   	push   %eax
  8015d5:	ff 75 0c             	pushl  0xc(%ebp)
  8015d8:	e8 83 fa ff ff       	call   801060 <strchr>
  8015dd:	83 c4 08             	add    $0x8,%esp
  8015e0:	85 c0                	test   %eax,%eax
  8015e2:	75 d3                	jne    8015b7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e7:	8a 00                	mov    (%eax),%al
  8015e9:	84 c0                	test   %al,%al
  8015eb:	74 5a                	je     801647 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f0:	8b 00                	mov    (%eax),%eax
  8015f2:	83 f8 0f             	cmp    $0xf,%eax
  8015f5:	75 07                	jne    8015fe <strsplit+0x6c>
		{
			return 0;
  8015f7:	b8 00 00 00 00       	mov    $0x0,%eax
  8015fc:	eb 66                	jmp    801664 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015fe:	8b 45 14             	mov    0x14(%ebp),%eax
  801601:	8b 00                	mov    (%eax),%eax
  801603:	8d 48 01             	lea    0x1(%eax),%ecx
  801606:	8b 55 14             	mov    0x14(%ebp),%edx
  801609:	89 0a                	mov    %ecx,(%edx)
  80160b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801612:	8b 45 10             	mov    0x10(%ebp),%eax
  801615:	01 c2                	add    %eax,%edx
  801617:	8b 45 08             	mov    0x8(%ebp),%eax
  80161a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80161c:	eb 03                	jmp    801621 <strsplit+0x8f>
			string++;
  80161e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	8a 00                	mov    (%eax),%al
  801626:	84 c0                	test   %al,%al
  801628:	74 8b                	je     8015b5 <strsplit+0x23>
  80162a:	8b 45 08             	mov    0x8(%ebp),%eax
  80162d:	8a 00                	mov    (%eax),%al
  80162f:	0f be c0             	movsbl %al,%eax
  801632:	50                   	push   %eax
  801633:	ff 75 0c             	pushl  0xc(%ebp)
  801636:	e8 25 fa ff ff       	call   801060 <strchr>
  80163b:	83 c4 08             	add    $0x8,%esp
  80163e:	85 c0                	test   %eax,%eax
  801640:	74 dc                	je     80161e <strsplit+0x8c>
			string++;
	}
  801642:	e9 6e ff ff ff       	jmp    8015b5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801647:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801648:	8b 45 14             	mov    0x14(%ebp),%eax
  80164b:	8b 00                	mov    (%eax),%eax
  80164d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801654:	8b 45 10             	mov    0x10(%ebp),%eax
  801657:	01 d0                	add    %edx,%eax
  801659:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80165f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801664:	c9                   	leave  
  801665:	c3                   	ret    

00801666 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801666:	55                   	push   %ebp
  801667:	89 e5                	mov    %esp,%ebp
  801669:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80166c:	8b 45 08             	mov    0x8(%ebp),%eax
  80166f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801672:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801679:	eb 4a                	jmp    8016c5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80167b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80167e:	8b 45 08             	mov    0x8(%ebp),%eax
  801681:	01 c2                	add    %eax,%edx
  801683:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801686:	8b 45 0c             	mov    0xc(%ebp),%eax
  801689:	01 c8                	add    %ecx,%eax
  80168b:	8a 00                	mov    (%eax),%al
  80168d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80168f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801692:	8b 45 0c             	mov    0xc(%ebp),%eax
  801695:	01 d0                	add    %edx,%eax
  801697:	8a 00                	mov    (%eax),%al
  801699:	3c 40                	cmp    $0x40,%al
  80169b:	7e 25                	jle    8016c2 <str2lower+0x5c>
  80169d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a3:	01 d0                	add    %edx,%eax
  8016a5:	8a 00                	mov    (%eax),%al
  8016a7:	3c 5a                	cmp    $0x5a,%al
  8016a9:	7f 17                	jg     8016c2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016ab:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b1:	01 d0                	add    %edx,%eax
  8016b3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016b6:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b9:	01 ca                	add    %ecx,%edx
  8016bb:	8a 12                	mov    (%edx),%dl
  8016bd:	83 c2 20             	add    $0x20,%edx
  8016c0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016c2:	ff 45 fc             	incl   -0x4(%ebp)
  8016c5:	ff 75 0c             	pushl  0xc(%ebp)
  8016c8:	e8 01 f8 ff ff       	call   800ece <strlen>
  8016cd:	83 c4 04             	add    $0x4,%esp
  8016d0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016d3:	7f a6                	jg     80167b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016d8:	c9                   	leave  
  8016d9:	c3                   	ret    

008016da <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016da:	55                   	push   %ebp
  8016db:	89 e5                	mov    %esp,%ebp
  8016dd:	57                   	push   %edi
  8016de:	56                   	push   %esi
  8016df:	53                   	push   %ebx
  8016e0:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016ec:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016ef:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016f2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016f5:	cd 30                	int    $0x30
  8016f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016fd:	83 c4 10             	add    $0x10,%esp
  801700:	5b                   	pop    %ebx
  801701:	5e                   	pop    %esi
  801702:	5f                   	pop    %edi
  801703:	5d                   	pop    %ebp
  801704:	c3                   	ret    

00801705 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801705:	55                   	push   %ebp
  801706:	89 e5                	mov    %esp,%ebp
  801708:	83 ec 04             	sub    $0x4,%esp
  80170b:	8b 45 10             	mov    0x10(%ebp),%eax
  80170e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801711:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801714:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801718:	8b 45 08             	mov    0x8(%ebp),%eax
  80171b:	6a 00                	push   $0x0
  80171d:	51                   	push   %ecx
  80171e:	52                   	push   %edx
  80171f:	ff 75 0c             	pushl  0xc(%ebp)
  801722:	50                   	push   %eax
  801723:	6a 00                	push   $0x0
  801725:	e8 b0 ff ff ff       	call   8016da <syscall>
  80172a:	83 c4 18             	add    $0x18,%esp
}
  80172d:	90                   	nop
  80172e:	c9                   	leave  
  80172f:	c3                   	ret    

00801730 <sys_cgetc>:

int
sys_cgetc(void)
{
  801730:	55                   	push   %ebp
  801731:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 00                	push   $0x0
  80173d:	6a 02                	push   $0x2
  80173f:	e8 96 ff ff ff       	call   8016da <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	c9                   	leave  
  801748:	c3                   	ret    

00801749 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801749:	55                   	push   %ebp
  80174a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 03                	push   $0x3
  801758:	e8 7d ff ff ff       	call   8016da <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
}
  801760:	90                   	nop
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801766:	6a 00                	push   $0x0
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 04                	push   $0x4
  801772:	e8 63 ff ff ff       	call   8016da <syscall>
  801777:	83 c4 18             	add    $0x18,%esp
}
  80177a:	90                   	nop
  80177b:	c9                   	leave  
  80177c:	c3                   	ret    

0080177d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80177d:	55                   	push   %ebp
  80177e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	52                   	push   %edx
  80178d:	50                   	push   %eax
  80178e:	6a 08                	push   $0x8
  801790:	e8 45 ff ff ff       	call   8016da <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
  80179d:	56                   	push   %esi
  80179e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80179f:	8b 75 18             	mov    0x18(%ebp),%esi
  8017a2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017a5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ae:	56                   	push   %esi
  8017af:	53                   	push   %ebx
  8017b0:	51                   	push   %ecx
  8017b1:	52                   	push   %edx
  8017b2:	50                   	push   %eax
  8017b3:	6a 09                	push   $0x9
  8017b5:	e8 20 ff ff ff       	call   8016da <syscall>
  8017ba:	83 c4 18             	add    $0x18,%esp
}
  8017bd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017c0:	5b                   	pop    %ebx
  8017c1:	5e                   	pop    %esi
  8017c2:	5d                   	pop    %ebp
  8017c3:	c3                   	ret    

008017c4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017c4:	55                   	push   %ebp
  8017c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 00                	push   $0x0
  8017cf:	ff 75 08             	pushl  0x8(%ebp)
  8017d2:	6a 0a                	push   $0xa
  8017d4:	e8 01 ff ff ff       	call   8016da <syscall>
  8017d9:	83 c4 18             	add    $0x18,%esp
}
  8017dc:	c9                   	leave  
  8017dd:	c3                   	ret    

008017de <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017de:	55                   	push   %ebp
  8017df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	ff 75 0c             	pushl  0xc(%ebp)
  8017ea:	ff 75 08             	pushl  0x8(%ebp)
  8017ed:	6a 0b                	push   $0xb
  8017ef:	e8 e6 fe ff ff       	call   8016da <syscall>
  8017f4:	83 c4 18             	add    $0x18,%esp
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 00                	push   $0x0
  801804:	6a 00                	push   $0x0
  801806:	6a 0c                	push   $0xc
  801808:	e8 cd fe ff ff       	call   8016da <syscall>
  80180d:	83 c4 18             	add    $0x18,%esp
}
  801810:	c9                   	leave  
  801811:	c3                   	ret    

00801812 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801812:	55                   	push   %ebp
  801813:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 0d                	push   $0xd
  801821:	e8 b4 fe ff ff       	call   8016da <syscall>
  801826:	83 c4 18             	add    $0x18,%esp
}
  801829:	c9                   	leave  
  80182a:	c3                   	ret    

0080182b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 00                	push   $0x0
  801838:	6a 0e                	push   $0xe
  80183a:	e8 9b fe ff ff       	call   8016da <syscall>
  80183f:	83 c4 18             	add    $0x18,%esp
}
  801842:	c9                   	leave  
  801843:	c3                   	ret    

00801844 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801844:	55                   	push   %ebp
  801845:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	6a 0f                	push   $0xf
  801853:	e8 82 fe ff ff       	call   8016da <syscall>
  801858:	83 c4 18             	add    $0x18,%esp
}
  80185b:	c9                   	leave  
  80185c:	c3                   	ret    

0080185d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80185d:	55                   	push   %ebp
  80185e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	ff 75 08             	pushl  0x8(%ebp)
  80186b:	6a 10                	push   $0x10
  80186d:	e8 68 fe ff ff       	call   8016da <syscall>
  801872:	83 c4 18             	add    $0x18,%esp
}
  801875:	c9                   	leave  
  801876:	c3                   	ret    

00801877 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801877:	55                   	push   %ebp
  801878:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	6a 11                	push   $0x11
  801886:	e8 4f fe ff ff       	call   8016da <syscall>
  80188b:	83 c4 18             	add    $0x18,%esp
}
  80188e:	90                   	nop
  80188f:	c9                   	leave  
  801890:	c3                   	ret    

00801891 <sys_cputc>:

void
sys_cputc(const char c)
{
  801891:	55                   	push   %ebp
  801892:	89 e5                	mov    %esp,%ebp
  801894:	83 ec 04             	sub    $0x4,%esp
  801897:	8b 45 08             	mov    0x8(%ebp),%eax
  80189a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80189d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	50                   	push   %eax
  8018aa:	6a 01                	push   $0x1
  8018ac:	e8 29 fe ff ff       	call   8016da <syscall>
  8018b1:	83 c4 18             	add    $0x18,%esp
}
  8018b4:	90                   	nop
  8018b5:	c9                   	leave  
  8018b6:	c3                   	ret    

008018b7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018b7:	55                   	push   %ebp
  8018b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 00                	push   $0x0
  8018c0:	6a 00                	push   $0x0
  8018c2:	6a 00                	push   $0x0
  8018c4:	6a 14                	push   $0x14
  8018c6:	e8 0f fe ff ff       	call   8016da <syscall>
  8018cb:	83 c4 18             	add    $0x18,%esp
}
  8018ce:	90                   	nop
  8018cf:	c9                   	leave  
  8018d0:	c3                   	ret    

008018d1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018d1:	55                   	push   %ebp
  8018d2:	89 e5                	mov    %esp,%ebp
  8018d4:	83 ec 04             	sub    $0x4,%esp
  8018d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8018da:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018dd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018e0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e7:	6a 00                	push   $0x0
  8018e9:	51                   	push   %ecx
  8018ea:	52                   	push   %edx
  8018eb:	ff 75 0c             	pushl  0xc(%ebp)
  8018ee:	50                   	push   %eax
  8018ef:	6a 15                	push   $0x15
  8018f1:	e8 e4 fd ff ff       	call   8016da <syscall>
  8018f6:	83 c4 18             	add    $0x18,%esp
}
  8018f9:	c9                   	leave  
  8018fa:	c3                   	ret    

008018fb <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018fb:	55                   	push   %ebp
  8018fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018fe:	8b 55 10             	mov    0x10(%ebp),%edx
  801901:	8b 45 0c             	mov    0xc(%ebp),%eax
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	52                   	push   %edx
  801909:	50                   	push   %eax
  80190a:	ff 75 08             	pushl  0x8(%ebp)
  80190d:	6a 16                	push   $0x16
  80190f:	e8 c6 fd ff ff       	call   8016da <syscall>
  801914:	83 c4 18             	add    $0x18,%esp
}
  801917:	c9                   	leave  
  801918:	c3                   	ret    

00801919 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801919:	55                   	push   %ebp
  80191a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80191c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80191f:	8b 45 08             	mov    0x8(%ebp),%eax
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	52                   	push   %edx
  801929:	50                   	push   %eax
  80192a:	6a 17                	push   $0x17
  80192c:	e8 a9 fd ff ff       	call   8016da <syscall>
  801931:	83 c4 18             	add    $0x18,%esp
}
  801934:	c9                   	leave  
  801935:	c3                   	ret    

00801936 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801936:	55                   	push   %ebp
  801937:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801939:	8b 55 0c             	mov    0xc(%ebp),%edx
  80193c:	8b 45 08             	mov    0x8(%ebp),%eax
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 00                	push   $0x0
  801945:	52                   	push   %edx
  801946:	50                   	push   %eax
  801947:	6a 18                	push   $0x18
  801949:	e8 8c fd ff ff       	call   8016da <syscall>
  80194e:	83 c4 18             	add    $0x18,%esp
}
  801951:	c9                   	leave  
  801952:	c3                   	ret    

00801953 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801953:	55                   	push   %ebp
  801954:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801956:	8b 45 08             	mov    0x8(%ebp),%eax
  801959:	6a 00                	push   $0x0
  80195b:	ff 75 14             	pushl  0x14(%ebp)
  80195e:	ff 75 10             	pushl  0x10(%ebp)
  801961:	ff 75 0c             	pushl  0xc(%ebp)
  801964:	50                   	push   %eax
  801965:	6a 19                	push   $0x19
  801967:	e8 6e fd ff ff       	call   8016da <syscall>
  80196c:	83 c4 18             	add    $0x18,%esp
}
  80196f:	c9                   	leave  
  801970:	c3                   	ret    

00801971 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801971:	55                   	push   %ebp
  801972:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801974:	8b 45 08             	mov    0x8(%ebp),%eax
  801977:	6a 00                	push   $0x0
  801979:	6a 00                	push   $0x0
  80197b:	6a 00                	push   $0x0
  80197d:	6a 00                	push   $0x0
  80197f:	50                   	push   %eax
  801980:	6a 1a                	push   $0x1a
  801982:	e8 53 fd ff ff       	call   8016da <syscall>
  801987:	83 c4 18             	add    $0x18,%esp
}
  80198a:	90                   	nop
  80198b:	c9                   	leave  
  80198c:	c3                   	ret    

0080198d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80198d:	55                   	push   %ebp
  80198e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801990:	8b 45 08             	mov    0x8(%ebp),%eax
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	50                   	push   %eax
  80199c:	6a 1b                	push   $0x1b
  80199e:	e8 37 fd ff ff       	call   8016da <syscall>
  8019a3:	83 c4 18             	add    $0x18,%esp
}
  8019a6:	c9                   	leave  
  8019a7:	c3                   	ret    

008019a8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019a8:	55                   	push   %ebp
  8019a9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 05                	push   $0x5
  8019b7:	e8 1e fd ff ff       	call   8016da <syscall>
  8019bc:	83 c4 18             	add    $0x18,%esp
}
  8019bf:	c9                   	leave  
  8019c0:	c3                   	ret    

008019c1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019c1:	55                   	push   %ebp
  8019c2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 00                	push   $0x0
  8019ca:	6a 00                	push   $0x0
  8019cc:	6a 00                	push   $0x0
  8019ce:	6a 06                	push   $0x6
  8019d0:	e8 05 fd ff ff       	call   8016da <syscall>
  8019d5:	83 c4 18             	add    $0x18,%esp
}
  8019d8:	c9                   	leave  
  8019d9:	c3                   	ret    

008019da <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019da:	55                   	push   %ebp
  8019db:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	6a 07                	push   $0x7
  8019e9:	e8 ec fc ff ff       	call   8016da <syscall>
  8019ee:	83 c4 18             	add    $0x18,%esp
}
  8019f1:	c9                   	leave  
  8019f2:	c3                   	ret    

008019f3 <sys_exit_env>:


void sys_exit_env(void)
{
  8019f3:	55                   	push   %ebp
  8019f4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 1c                	push   $0x1c
  801a02:	e8 d3 fc ff ff       	call   8016da <syscall>
  801a07:	83 c4 18             	add    $0x18,%esp
}
  801a0a:	90                   	nop
  801a0b:	c9                   	leave  
  801a0c:	c3                   	ret    

00801a0d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a0d:	55                   	push   %ebp
  801a0e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	ff 75 10             	pushl  0x10(%ebp)
  801a17:	ff 75 0c             	pushl  0xc(%ebp)
  801a1a:	ff 75 08             	pushl  0x8(%ebp)
  801a1d:	6a 13                	push   $0x13
  801a1f:	e8 b6 fc ff ff       	call   8016da <syscall>
  801a24:	83 c4 18             	add    $0x18,%esp
	return ;
  801a27:	90                   	nop
}
  801a28:	c9                   	leave  
  801a29:	c3                   	ret    

00801a2a <sys_rcr2>:
uint32 sys_rcr2()
{
  801a2a:	55                   	push   %ebp
  801a2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 00                	push   $0x0
  801a35:	6a 00                	push   $0x0
  801a37:	6a 1e                	push   $0x1e
  801a39:	e8 9c fc ff ff       	call   8016da <syscall>
  801a3e:	83 c4 18             	add    $0x18,%esp
}
  801a41:	c9                   	leave  
  801a42:	c3                   	ret    

00801a43 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a43:	55                   	push   %ebp
  801a44:	89 e5                	mov    %esp,%ebp
  801a46:	83 ec 04             	sub    $0x4,%esp
  801a49:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a4f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	50                   	push   %eax
  801a5c:	6a 1f                	push   $0x1f
  801a5e:	e8 77 fc ff ff       	call   8016da <syscall>
  801a63:	83 c4 18             	add    $0x18,%esp
	return ;
  801a66:	90                   	nop
}
  801a67:	c9                   	leave  
  801a68:	c3                   	ret    

00801a69 <rsttst>:
void rsttst()
{
  801a69:	55                   	push   %ebp
  801a6a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a6c:	6a 00                	push   $0x0
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 00                	push   $0x0
  801a76:	6a 21                	push   $0x21
  801a78:	e8 5d fc ff ff       	call   8016da <syscall>
  801a7d:	83 c4 18             	add    $0x18,%esp
	return ;
  801a80:	90                   	nop
}
  801a81:	c9                   	leave  
  801a82:	c3                   	ret    

00801a83 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a83:	55                   	push   %ebp
  801a84:	89 e5                	mov    %esp,%ebp
  801a86:	83 ec 04             	sub    $0x4,%esp
  801a89:	8b 45 14             	mov    0x14(%ebp),%eax
  801a8c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a8f:	8b 55 18             	mov    0x18(%ebp),%edx
  801a92:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a96:	52                   	push   %edx
  801a97:	50                   	push   %eax
  801a98:	ff 75 10             	pushl  0x10(%ebp)
  801a9b:	ff 75 0c             	pushl  0xc(%ebp)
  801a9e:	ff 75 08             	pushl  0x8(%ebp)
  801aa1:	6a 20                	push   $0x20
  801aa3:	e8 32 fc ff ff       	call   8016da <syscall>
  801aa8:	83 c4 18             	add    $0x18,%esp
	return ;
  801aab:	90                   	nop
}
  801aac:	c9                   	leave  
  801aad:	c3                   	ret    

00801aae <chktst>:
void chktst(uint32 n)
{
  801aae:	55                   	push   %ebp
  801aaf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	ff 75 08             	pushl  0x8(%ebp)
  801abc:	6a 22                	push   $0x22
  801abe:	e8 17 fc ff ff       	call   8016da <syscall>
  801ac3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac6:	90                   	nop
}
  801ac7:	c9                   	leave  
  801ac8:	c3                   	ret    

00801ac9 <inctst>:

void inctst()
{
  801ac9:	55                   	push   %ebp
  801aca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 00                	push   $0x0
  801ad4:	6a 00                	push   $0x0
  801ad6:	6a 23                	push   $0x23
  801ad8:	e8 fd fb ff ff       	call   8016da <syscall>
  801add:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae0:	90                   	nop
}
  801ae1:	c9                   	leave  
  801ae2:	c3                   	ret    

00801ae3 <gettst>:
uint32 gettst()
{
  801ae3:	55                   	push   %ebp
  801ae4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	6a 24                	push   $0x24
  801af2:	e8 e3 fb ff ff       	call   8016da <syscall>
  801af7:	83 c4 18             	add    $0x18,%esp
}
  801afa:	c9                   	leave  
  801afb:	c3                   	ret    

00801afc <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801afc:	55                   	push   %ebp
  801afd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	6a 00                	push   $0x0
  801b07:	6a 00                	push   $0x0
  801b09:	6a 25                	push   $0x25
  801b0b:	e8 ca fb ff ff       	call   8016da <syscall>
  801b10:	83 c4 18             	add    $0x18,%esp
  801b13:	a3 f8 f0 98 00       	mov    %eax,0x98f0f8
	return uheapPlaceStrategy ;
  801b18:	a1 f8 f0 98 00       	mov    0x98f0f8,%eax
}
  801b1d:	c9                   	leave  
  801b1e:	c3                   	ret    

00801b1f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b1f:	55                   	push   %ebp
  801b20:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b22:	8b 45 08             	mov    0x8(%ebp),%eax
  801b25:	a3 f8 f0 98 00       	mov    %eax,0x98f0f8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b2a:	6a 00                	push   $0x0
  801b2c:	6a 00                	push   $0x0
  801b2e:	6a 00                	push   $0x0
  801b30:	6a 00                	push   $0x0
  801b32:	ff 75 08             	pushl  0x8(%ebp)
  801b35:	6a 26                	push   $0x26
  801b37:	e8 9e fb ff ff       	call   8016da <syscall>
  801b3c:	83 c4 18             	add    $0x18,%esp
	return ;
  801b3f:	90                   	nop
}
  801b40:	c9                   	leave  
  801b41:	c3                   	ret    

00801b42 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b42:	55                   	push   %ebp
  801b43:	89 e5                	mov    %esp,%ebp
  801b45:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b46:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b49:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b4c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b52:	6a 00                	push   $0x0
  801b54:	53                   	push   %ebx
  801b55:	51                   	push   %ecx
  801b56:	52                   	push   %edx
  801b57:	50                   	push   %eax
  801b58:	6a 27                	push   $0x27
  801b5a:	e8 7b fb ff ff       	call   8016da <syscall>
  801b5f:	83 c4 18             	add    $0x18,%esp
}
  801b62:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b65:	c9                   	leave  
  801b66:	c3                   	ret    

00801b67 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b67:	55                   	push   %ebp
  801b68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b70:	6a 00                	push   $0x0
  801b72:	6a 00                	push   $0x0
  801b74:	6a 00                	push   $0x0
  801b76:	52                   	push   %edx
  801b77:	50                   	push   %eax
  801b78:	6a 28                	push   $0x28
  801b7a:	e8 5b fb ff ff       	call   8016da <syscall>
  801b7f:	83 c4 18             	add    $0x18,%esp
}
  801b82:	c9                   	leave  
  801b83:	c3                   	ret    

00801b84 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b84:	55                   	push   %ebp
  801b85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b87:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b90:	6a 00                	push   $0x0
  801b92:	51                   	push   %ecx
  801b93:	ff 75 10             	pushl  0x10(%ebp)
  801b96:	52                   	push   %edx
  801b97:	50                   	push   %eax
  801b98:	6a 29                	push   $0x29
  801b9a:	e8 3b fb ff ff       	call   8016da <syscall>
  801b9f:	83 c4 18             	add    $0x18,%esp
}
  801ba2:	c9                   	leave  
  801ba3:	c3                   	ret    

00801ba4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ba4:	55                   	push   %ebp
  801ba5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ba7:	6a 00                	push   $0x0
  801ba9:	6a 00                	push   $0x0
  801bab:	ff 75 10             	pushl  0x10(%ebp)
  801bae:	ff 75 0c             	pushl  0xc(%ebp)
  801bb1:	ff 75 08             	pushl  0x8(%ebp)
  801bb4:	6a 12                	push   $0x12
  801bb6:	e8 1f fb ff ff       	call   8016da <syscall>
  801bbb:	83 c4 18             	add    $0x18,%esp
	return ;
  801bbe:	90                   	nop
}
  801bbf:	c9                   	leave  
  801bc0:	c3                   	ret    

00801bc1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bc1:	55                   	push   %ebp
  801bc2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bc4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bca:	6a 00                	push   $0x0
  801bcc:	6a 00                	push   $0x0
  801bce:	6a 00                	push   $0x0
  801bd0:	52                   	push   %edx
  801bd1:	50                   	push   %eax
  801bd2:	6a 2a                	push   $0x2a
  801bd4:	e8 01 fb ff ff       	call   8016da <syscall>
  801bd9:	83 c4 18             	add    $0x18,%esp
	return;
  801bdc:	90                   	nop
}
  801bdd:	c9                   	leave  
  801bde:	c3                   	ret    

00801bdf <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bdf:	55                   	push   %ebp
  801be0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801be2:	6a 00                	push   $0x0
  801be4:	6a 00                	push   $0x0
  801be6:	6a 00                	push   $0x0
  801be8:	6a 00                	push   $0x0
  801bea:	6a 00                	push   $0x0
  801bec:	6a 2b                	push   $0x2b
  801bee:	e8 e7 fa ff ff       	call   8016da <syscall>
  801bf3:	83 c4 18             	add    $0x18,%esp
}
  801bf6:	c9                   	leave  
  801bf7:	c3                   	ret    

00801bf8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bf8:	55                   	push   %ebp
  801bf9:	89 e5                	mov    %esp,%ebp
  801bfb:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bfe:	83 ec 04             	sub    $0x4,%esp
  801c01:	68 88 27 80 00       	push   $0x802788
  801c06:	68 0a 01 00 00       	push   $0x10a
  801c0b:	68 98 27 80 00       	push   $0x802798
  801c10:	e8 12 e9 ff ff       	call   800527 <_panic>

00801c15 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c15:	55                   	push   %ebp
  801c16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c18:	6a 00                	push   $0x0
  801c1a:	6a 00                	push   $0x0
  801c1c:	6a 00                	push   $0x0
  801c1e:	ff 75 0c             	pushl  0xc(%ebp)
  801c21:	ff 75 08             	pushl  0x8(%ebp)
  801c24:	6a 33                	push   $0x33
  801c26:	e8 af fa ff ff       	call   8016da <syscall>
  801c2b:	83 c4 18             	add    $0x18,%esp
	return;
  801c2e:	90                   	nop
}
  801c2f:	c9                   	leave  
  801c30:	c3                   	ret    

00801c31 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c31:	55                   	push   %ebp
  801c32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c34:	6a 00                	push   $0x0
  801c36:	6a 00                	push   $0x0
  801c38:	6a 00                	push   $0x0
  801c3a:	ff 75 0c             	pushl  0xc(%ebp)
  801c3d:	ff 75 08             	pushl  0x8(%ebp)
  801c40:	6a 34                	push   $0x34
  801c42:	e8 93 fa ff ff       	call   8016da <syscall>
  801c47:	83 c4 18             	add    $0x18,%esp
	return ;
  801c4a:	90                   	nop
}
  801c4b:	c9                   	leave  
  801c4c:	c3                   	ret    
  801c4d:	66 90                	xchg   %ax,%ax
  801c4f:	90                   	nop

00801c50 <__udivdi3>:
  801c50:	55                   	push   %ebp
  801c51:	57                   	push   %edi
  801c52:	56                   	push   %esi
  801c53:	53                   	push   %ebx
  801c54:	83 ec 1c             	sub    $0x1c,%esp
  801c57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c67:	89 ca                	mov    %ecx,%edx
  801c69:	89 f8                	mov    %edi,%eax
  801c6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c6f:	85 f6                	test   %esi,%esi
  801c71:	75 2d                	jne    801ca0 <__udivdi3+0x50>
  801c73:	39 cf                	cmp    %ecx,%edi
  801c75:	77 65                	ja     801cdc <__udivdi3+0x8c>
  801c77:	89 fd                	mov    %edi,%ebp
  801c79:	85 ff                	test   %edi,%edi
  801c7b:	75 0b                	jne    801c88 <__udivdi3+0x38>
  801c7d:	b8 01 00 00 00       	mov    $0x1,%eax
  801c82:	31 d2                	xor    %edx,%edx
  801c84:	f7 f7                	div    %edi
  801c86:	89 c5                	mov    %eax,%ebp
  801c88:	31 d2                	xor    %edx,%edx
  801c8a:	89 c8                	mov    %ecx,%eax
  801c8c:	f7 f5                	div    %ebp
  801c8e:	89 c1                	mov    %eax,%ecx
  801c90:	89 d8                	mov    %ebx,%eax
  801c92:	f7 f5                	div    %ebp
  801c94:	89 cf                	mov    %ecx,%edi
  801c96:	89 fa                	mov    %edi,%edx
  801c98:	83 c4 1c             	add    $0x1c,%esp
  801c9b:	5b                   	pop    %ebx
  801c9c:	5e                   	pop    %esi
  801c9d:	5f                   	pop    %edi
  801c9e:	5d                   	pop    %ebp
  801c9f:	c3                   	ret    
  801ca0:	39 ce                	cmp    %ecx,%esi
  801ca2:	77 28                	ja     801ccc <__udivdi3+0x7c>
  801ca4:	0f bd fe             	bsr    %esi,%edi
  801ca7:	83 f7 1f             	xor    $0x1f,%edi
  801caa:	75 40                	jne    801cec <__udivdi3+0x9c>
  801cac:	39 ce                	cmp    %ecx,%esi
  801cae:	72 0a                	jb     801cba <__udivdi3+0x6a>
  801cb0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801cb4:	0f 87 9e 00 00 00    	ja     801d58 <__udivdi3+0x108>
  801cba:	b8 01 00 00 00       	mov    $0x1,%eax
  801cbf:	89 fa                	mov    %edi,%edx
  801cc1:	83 c4 1c             	add    $0x1c,%esp
  801cc4:	5b                   	pop    %ebx
  801cc5:	5e                   	pop    %esi
  801cc6:	5f                   	pop    %edi
  801cc7:	5d                   	pop    %ebp
  801cc8:	c3                   	ret    
  801cc9:	8d 76 00             	lea    0x0(%esi),%esi
  801ccc:	31 ff                	xor    %edi,%edi
  801cce:	31 c0                	xor    %eax,%eax
  801cd0:	89 fa                	mov    %edi,%edx
  801cd2:	83 c4 1c             	add    $0x1c,%esp
  801cd5:	5b                   	pop    %ebx
  801cd6:	5e                   	pop    %esi
  801cd7:	5f                   	pop    %edi
  801cd8:	5d                   	pop    %ebp
  801cd9:	c3                   	ret    
  801cda:	66 90                	xchg   %ax,%ax
  801cdc:	89 d8                	mov    %ebx,%eax
  801cde:	f7 f7                	div    %edi
  801ce0:	31 ff                	xor    %edi,%edi
  801ce2:	89 fa                	mov    %edi,%edx
  801ce4:	83 c4 1c             	add    $0x1c,%esp
  801ce7:	5b                   	pop    %ebx
  801ce8:	5e                   	pop    %esi
  801ce9:	5f                   	pop    %edi
  801cea:	5d                   	pop    %ebp
  801ceb:	c3                   	ret    
  801cec:	bd 20 00 00 00       	mov    $0x20,%ebp
  801cf1:	89 eb                	mov    %ebp,%ebx
  801cf3:	29 fb                	sub    %edi,%ebx
  801cf5:	89 f9                	mov    %edi,%ecx
  801cf7:	d3 e6                	shl    %cl,%esi
  801cf9:	89 c5                	mov    %eax,%ebp
  801cfb:	88 d9                	mov    %bl,%cl
  801cfd:	d3 ed                	shr    %cl,%ebp
  801cff:	89 e9                	mov    %ebp,%ecx
  801d01:	09 f1                	or     %esi,%ecx
  801d03:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d07:	89 f9                	mov    %edi,%ecx
  801d09:	d3 e0                	shl    %cl,%eax
  801d0b:	89 c5                	mov    %eax,%ebp
  801d0d:	89 d6                	mov    %edx,%esi
  801d0f:	88 d9                	mov    %bl,%cl
  801d11:	d3 ee                	shr    %cl,%esi
  801d13:	89 f9                	mov    %edi,%ecx
  801d15:	d3 e2                	shl    %cl,%edx
  801d17:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d1b:	88 d9                	mov    %bl,%cl
  801d1d:	d3 e8                	shr    %cl,%eax
  801d1f:	09 c2                	or     %eax,%edx
  801d21:	89 d0                	mov    %edx,%eax
  801d23:	89 f2                	mov    %esi,%edx
  801d25:	f7 74 24 0c          	divl   0xc(%esp)
  801d29:	89 d6                	mov    %edx,%esi
  801d2b:	89 c3                	mov    %eax,%ebx
  801d2d:	f7 e5                	mul    %ebp
  801d2f:	39 d6                	cmp    %edx,%esi
  801d31:	72 19                	jb     801d4c <__udivdi3+0xfc>
  801d33:	74 0b                	je     801d40 <__udivdi3+0xf0>
  801d35:	89 d8                	mov    %ebx,%eax
  801d37:	31 ff                	xor    %edi,%edi
  801d39:	e9 58 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d3e:	66 90                	xchg   %ax,%ax
  801d40:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d44:	89 f9                	mov    %edi,%ecx
  801d46:	d3 e2                	shl    %cl,%edx
  801d48:	39 c2                	cmp    %eax,%edx
  801d4a:	73 e9                	jae    801d35 <__udivdi3+0xe5>
  801d4c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d4f:	31 ff                	xor    %edi,%edi
  801d51:	e9 40 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d56:	66 90                	xchg   %ax,%ax
  801d58:	31 c0                	xor    %eax,%eax
  801d5a:	e9 37 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d5f:	90                   	nop

00801d60 <__umoddi3>:
  801d60:	55                   	push   %ebp
  801d61:	57                   	push   %edi
  801d62:	56                   	push   %esi
  801d63:	53                   	push   %ebx
  801d64:	83 ec 1c             	sub    $0x1c,%esp
  801d67:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d6b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d6f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d73:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d77:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d7b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d7f:	89 f3                	mov    %esi,%ebx
  801d81:	89 fa                	mov    %edi,%edx
  801d83:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d87:	89 34 24             	mov    %esi,(%esp)
  801d8a:	85 c0                	test   %eax,%eax
  801d8c:	75 1a                	jne    801da8 <__umoddi3+0x48>
  801d8e:	39 f7                	cmp    %esi,%edi
  801d90:	0f 86 a2 00 00 00    	jbe    801e38 <__umoddi3+0xd8>
  801d96:	89 c8                	mov    %ecx,%eax
  801d98:	89 f2                	mov    %esi,%edx
  801d9a:	f7 f7                	div    %edi
  801d9c:	89 d0                	mov    %edx,%eax
  801d9e:	31 d2                	xor    %edx,%edx
  801da0:	83 c4 1c             	add    $0x1c,%esp
  801da3:	5b                   	pop    %ebx
  801da4:	5e                   	pop    %esi
  801da5:	5f                   	pop    %edi
  801da6:	5d                   	pop    %ebp
  801da7:	c3                   	ret    
  801da8:	39 f0                	cmp    %esi,%eax
  801daa:	0f 87 ac 00 00 00    	ja     801e5c <__umoddi3+0xfc>
  801db0:	0f bd e8             	bsr    %eax,%ebp
  801db3:	83 f5 1f             	xor    $0x1f,%ebp
  801db6:	0f 84 ac 00 00 00    	je     801e68 <__umoddi3+0x108>
  801dbc:	bf 20 00 00 00       	mov    $0x20,%edi
  801dc1:	29 ef                	sub    %ebp,%edi
  801dc3:	89 fe                	mov    %edi,%esi
  801dc5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801dc9:	89 e9                	mov    %ebp,%ecx
  801dcb:	d3 e0                	shl    %cl,%eax
  801dcd:	89 d7                	mov    %edx,%edi
  801dcf:	89 f1                	mov    %esi,%ecx
  801dd1:	d3 ef                	shr    %cl,%edi
  801dd3:	09 c7                	or     %eax,%edi
  801dd5:	89 e9                	mov    %ebp,%ecx
  801dd7:	d3 e2                	shl    %cl,%edx
  801dd9:	89 14 24             	mov    %edx,(%esp)
  801ddc:	89 d8                	mov    %ebx,%eax
  801dde:	d3 e0                	shl    %cl,%eax
  801de0:	89 c2                	mov    %eax,%edx
  801de2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801de6:	d3 e0                	shl    %cl,%eax
  801de8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801dec:	8b 44 24 08          	mov    0x8(%esp),%eax
  801df0:	89 f1                	mov    %esi,%ecx
  801df2:	d3 e8                	shr    %cl,%eax
  801df4:	09 d0                	or     %edx,%eax
  801df6:	d3 eb                	shr    %cl,%ebx
  801df8:	89 da                	mov    %ebx,%edx
  801dfa:	f7 f7                	div    %edi
  801dfc:	89 d3                	mov    %edx,%ebx
  801dfe:	f7 24 24             	mull   (%esp)
  801e01:	89 c6                	mov    %eax,%esi
  801e03:	89 d1                	mov    %edx,%ecx
  801e05:	39 d3                	cmp    %edx,%ebx
  801e07:	0f 82 87 00 00 00    	jb     801e94 <__umoddi3+0x134>
  801e0d:	0f 84 91 00 00 00    	je     801ea4 <__umoddi3+0x144>
  801e13:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e17:	29 f2                	sub    %esi,%edx
  801e19:	19 cb                	sbb    %ecx,%ebx
  801e1b:	89 d8                	mov    %ebx,%eax
  801e1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e21:	d3 e0                	shl    %cl,%eax
  801e23:	89 e9                	mov    %ebp,%ecx
  801e25:	d3 ea                	shr    %cl,%edx
  801e27:	09 d0                	or     %edx,%eax
  801e29:	89 e9                	mov    %ebp,%ecx
  801e2b:	d3 eb                	shr    %cl,%ebx
  801e2d:	89 da                	mov    %ebx,%edx
  801e2f:	83 c4 1c             	add    $0x1c,%esp
  801e32:	5b                   	pop    %ebx
  801e33:	5e                   	pop    %esi
  801e34:	5f                   	pop    %edi
  801e35:	5d                   	pop    %ebp
  801e36:	c3                   	ret    
  801e37:	90                   	nop
  801e38:	89 fd                	mov    %edi,%ebp
  801e3a:	85 ff                	test   %edi,%edi
  801e3c:	75 0b                	jne    801e49 <__umoddi3+0xe9>
  801e3e:	b8 01 00 00 00       	mov    $0x1,%eax
  801e43:	31 d2                	xor    %edx,%edx
  801e45:	f7 f7                	div    %edi
  801e47:	89 c5                	mov    %eax,%ebp
  801e49:	89 f0                	mov    %esi,%eax
  801e4b:	31 d2                	xor    %edx,%edx
  801e4d:	f7 f5                	div    %ebp
  801e4f:	89 c8                	mov    %ecx,%eax
  801e51:	f7 f5                	div    %ebp
  801e53:	89 d0                	mov    %edx,%eax
  801e55:	e9 44 ff ff ff       	jmp    801d9e <__umoddi3+0x3e>
  801e5a:	66 90                	xchg   %ax,%ax
  801e5c:	89 c8                	mov    %ecx,%eax
  801e5e:	89 f2                	mov    %esi,%edx
  801e60:	83 c4 1c             	add    $0x1c,%esp
  801e63:	5b                   	pop    %ebx
  801e64:	5e                   	pop    %esi
  801e65:	5f                   	pop    %edi
  801e66:	5d                   	pop    %ebp
  801e67:	c3                   	ret    
  801e68:	3b 04 24             	cmp    (%esp),%eax
  801e6b:	72 06                	jb     801e73 <__umoddi3+0x113>
  801e6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e71:	77 0f                	ja     801e82 <__umoddi3+0x122>
  801e73:	89 f2                	mov    %esi,%edx
  801e75:	29 f9                	sub    %edi,%ecx
  801e77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e7b:	89 14 24             	mov    %edx,(%esp)
  801e7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e82:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e86:	8b 14 24             	mov    (%esp),%edx
  801e89:	83 c4 1c             	add    $0x1c,%esp
  801e8c:	5b                   	pop    %ebx
  801e8d:	5e                   	pop    %esi
  801e8e:	5f                   	pop    %edi
  801e8f:	5d                   	pop    %ebp
  801e90:	c3                   	ret    
  801e91:	8d 76 00             	lea    0x0(%esi),%esi
  801e94:	2b 04 24             	sub    (%esp),%eax
  801e97:	19 fa                	sbb    %edi,%edx
  801e99:	89 d1                	mov    %edx,%ecx
  801e9b:	89 c6                	mov    %eax,%esi
  801e9d:	e9 71 ff ff ff       	jmp    801e13 <__umoddi3+0xb3>
  801ea2:	66 90                	xchg   %ax,%ax
  801ea4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ea8:	72 ea                	jb     801e94 <__umoddi3+0x134>
  801eaa:	89 d9                	mov    %ebx,%ecx
  801eac:	e9 62 ff ff ff       	jmp    801e13 <__umoddi3+0xb3>
