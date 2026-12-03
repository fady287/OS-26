
obj/user/tst_page_replacement_LRU_Lists_2:     file format elf32-i386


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
  800031:	e8 bf 02 00 00       	call   8002f5 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
uint32 actual_active_list_init[7] = {0xeebfd000, 0x805000, 0x804000, 0x803000, 0x802000, 0x801000, 0x800000};
uint32 actual_second_list_init[5] = {0x80A000, 0x809000, 0x808000, 0x807000, 0x806000};
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 68             	sub    $0x68,%esp
	printStats = 0;
  80003e:	c7 05 38 30 80 00 00 	movl   $0x0,0x803038
  800045:	00 00 00 
	int x = 0;
  800048:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)

	//("STEP 0: checking Initial WS entries ...\n");
	{
		int check = sys_check_LRU_lists(actual_active_list_init, actual_second_list_init, 7, 5);
  80004f:	6a 05                	push   $0x5
  800051:	6a 07                	push   $0x7
  800053:	68 24 30 80 00       	push   $0x803024
  800058:	68 08 30 80 00       	push   $0x803008
  80005d:	e8 0e 1b 00 00       	call   801b70 <sys_check_LRU_lists>
  800062:	83 c4 10             	add    $0x10,%esp
  800065:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if(check == 0)
  800068:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80006c:	75 14                	jne    800082 <_main+0x4a>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  80006e:	83 ec 04             	sub    $0x4,%esp
  800071:	68 e0 1e 80 00       	push   $0x801ee0
  800076:	6a 19                	push   $0x19
  800078:	68 64 1f 80 00       	push   $0x801f64
  80007d:	e8 d3 04 00 00       	call   800555 <_panic>
	}

	//Reading (Not Modified)
	char garbage1 = __arr__[PAGE_SIZE*11-1] ;
  800082:	a0 7f e0 80 00       	mov    0x80e07f,%al
  800087:	88 45 e7             	mov    %al,-0x19(%ebp)
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
  80008a:	a0 7f f0 80 00       	mov    0x80f07f,%al
  80008f:	88 45 e6             	mov    %al,-0x1a(%ebp)
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800092:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800099:	eb 4a                	jmp    8000e5 <_main+0xad>
	{
		__arr__[i] = -1 ;
  80009b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80009e:	05 80 30 80 00       	add    $0x803080,%eax
  8000a3:	c6 00 ff             	movb   $0xff,(%eax)
		/*2016: this BUGGY line is REMOVED el7! it overwrites the KERNEL CODE :( !!!*/
		//*__ptr__ = *__ptr2__ ;
		/*==========================================================================*/
		//always use pages at 0x803000 and 0x804000
		garbage4 = *__ptr__ + garbage5;
  8000a6:	a1 00 30 80 00       	mov    0x803000,%eax
  8000ab:	8a 00                	mov    (%eax),%al
  8000ad:	88 c2                	mov    %al,%dl
  8000af:	8a 45 f7             	mov    -0x9(%ebp),%al
  8000b2:	01 d0                	add    %edx,%eax
  8000b4:	88 45 e5             	mov    %al,-0x1b(%ebp)
		garbage5 = *__ptr2__ + garbage4;
  8000b7:	a1 04 30 80 00       	mov    0x803004,%eax
  8000bc:	8a 00                	mov    (%eax),%al
  8000be:	88 c2                	mov    %al,%dl
  8000c0:	8a 45 e5             	mov    -0x1b(%ebp),%al
  8000c3:	01 d0                	add    %edx,%eax
  8000c5:	88 45 f7             	mov    %al,-0x9(%ebp)
		__ptr__++ ; __ptr2__++ ;
  8000c8:	a1 00 30 80 00       	mov    0x803000,%eax
  8000cd:	40                   	inc    %eax
  8000ce:	a3 00 30 80 00       	mov    %eax,0x803000
  8000d3:	a1 04 30 80 00       	mov    0x803004,%eax
  8000d8:	40                   	inc    %eax
  8000d9:	a3 04 30 80 00       	mov    %eax,0x803004
	char garbage2 = __arr__[PAGE_SIZE*12-1] ;
	char garbage4,garbage5;

	//Writing (Modified)
	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000de:	81 45 f0 00 08 00 00 	addl   $0x800,-0x10(%ebp)
  8000e5:	81 7d f0 ff 9f 00 00 	cmpl   $0x9fff,-0x10(%ebp)
  8000ec:	7e ad                	jle    80009b <_main+0x63>
	//===================

	//("STEP 1: checking LRU LISTS after new page FAULTS...\n");
	uint32 actual_active_list[7] ;
	{
		actual_active_list[0] = 0x801000;
  8000ee:	c7 45 b4 00 10 80 00 	movl   $0x801000,-0x4c(%ebp)
		actual_active_list[1] = 0x800000;
  8000f5:	c7 45 b8 00 00 80 00 	movl   $0x800000,-0x48(%ebp)
		actual_active_list[2] = 0x80c000;
  8000fc:	c7 45 bc 00 c0 80 00 	movl   $0x80c000,-0x44(%ebp)
		actual_active_list[3] = 0xeebfd000;
  800103:	c7 45 c0 00 d0 bf ee 	movl   $0xeebfd000,-0x40(%ebp)
		actual_active_list[4] = 0x80b000;
  80010a:	c7 45 c4 00 b0 80 00 	movl   $0x80b000,-0x3c(%ebp)
		actual_active_list[5] = 0x804000;
  800111:	c7 45 c8 00 40 80 00 	movl   $0x804000,-0x38(%ebp)
		actual_active_list[6] = 0x803000;
  800118:	c7 45 cc 00 30 80 00 	movl   $0x803000,-0x34(%ebp)
	}
	uint32 actual_second_list[5] ;
	{
		actual_second_list[0] = 0x80a000 ;
  80011f:	c7 45 a0 00 a0 80 00 	movl   $0x80a000,-0x60(%ebp)
		actual_second_list[1] = 0x809000 ;
  800126:	c7 45 a4 00 90 80 00 	movl   $0x809000,-0x5c(%ebp)
		actual_second_list[2] = 0x808000 ;
  80012d:	c7 45 a8 00 80 80 00 	movl   $0x808000,-0x58(%ebp)
		actual_second_list[3] = 0x807000 ;
  800134:	c7 45 ac 00 70 80 00 	movl   $0x807000,-0x54(%ebp)
		actual_second_list[4] = 0x806000 ;
  80013b:	c7 45 b0 00 60 80 00 	movl   $0x806000,-0x50(%ebp)
	}

	bool is_correct = 1;
  800142:	c7 45 e0 01 00 00 00 	movl   $0x1,-0x20(%ebp)

	int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 7, 5);
  800149:	6a 05                	push   $0x5
  80014b:	6a 07                	push   $0x7
  80014d:	8d 45 a0             	lea    -0x60(%ebp),%eax
  800150:	50                   	push   %eax
  800151:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  800154:	50                   	push   %eax
  800155:	e8 16 1a 00 00       	call   801b70 <sys_check_LRU_lists>
  80015a:	83 c4 10             	add    $0x10,%esp
  80015d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if(check == 0)
  800160:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800164:	75 1b                	jne    800181 <_main+0x149>
		{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when new PAGE FAULTs occurred..!!\n"); }
  800166:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80016d:	83 ec 04             	sub    $0x4,%esp
  800170:	68 8c 1f 80 00       	push   $0x801f8c
  800175:	6a 49                	push   $0x49
  800177:	68 64 1f 80 00       	push   $0x801f64
  80017c:	e8 d4 03 00 00       	call   800555 <_panic>

	//("STEP 2: Checking PAGE LRU LIST algorithm after faults due to ACCESS in the second chance list... \n");
	{
		uint32* secondlistVA = (uint32*)0x809000;
  800181:	c7 45 d8 00 90 80 00 	movl   $0x809000,-0x28(%ebp)
		x = x + *secondlistVA;
  800188:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018b:	8b 10                	mov    (%eax),%edx
  80018d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800190:	01 d0                	add    %edx,%eax
  800192:	89 45 ec             	mov    %eax,-0x14(%ebp)
		secondlistVA = (uint32*)0x808000;
  800195:	c7 45 d8 00 80 80 00 	movl   $0x808000,-0x28(%ebp)
		x = x + *secondlistVA;
  80019c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019f:	8b 10                	mov    (%eax),%edx
  8001a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001a4:	01 d0                	add    %edx,%eax
  8001a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		secondlistVA = (uint32*)0x807000;
  8001a9:	c7 45 d8 00 70 80 00 	movl   $0x807000,-0x28(%ebp)
		x = x + *secondlistVA;
  8001b0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b3:	8b 10                	mov    (%eax),%edx
  8001b5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8001b8:	01 d0                	add    %edx,%eax
  8001ba:	89 45 ec             	mov    %eax,-0x14(%ebp)

		{
			actual_active_list[0] = 0x807000;
  8001bd:	c7 45 b4 00 70 80 00 	movl   $0x807000,-0x4c(%ebp)
			actual_active_list[1] = 0x808000;
  8001c4:	c7 45 b8 00 80 80 00 	movl   $0x808000,-0x48(%ebp)
			actual_active_list[2] = 0x809000;
  8001cb:	c7 45 bc 00 90 80 00 	movl   $0x809000,-0x44(%ebp)
			actual_active_list[3] = 0x801000;
  8001d2:	c7 45 c0 00 10 80 00 	movl   $0x801000,-0x40(%ebp)
			actual_active_list[4] = 0x800000;
  8001d9:	c7 45 c4 00 00 80 00 	movl   $0x800000,-0x3c(%ebp)
			actual_active_list[5] = 0x80c000;
  8001e0:	c7 45 c8 00 c0 80 00 	movl   $0x80c000,-0x38(%ebp)
			actual_active_list[6] = 0xeebfd000;
  8001e7:	c7 45 cc 00 d0 bf ee 	movl   $0xeebfd000,-0x34(%ebp)
		}
		{
			actual_second_list[0] = 0x80b000;
  8001ee:	c7 45 a0 00 b0 80 00 	movl   $0x80b000,-0x60(%ebp)
			actual_second_list[1] = 0x804000 ;
  8001f5:	c7 45 a4 00 40 80 00 	movl   $0x804000,-0x5c(%ebp)
			actual_second_list[2] = 0x803000 ;
  8001fc:	c7 45 a8 00 30 80 00 	movl   $0x803000,-0x58(%ebp)
			actual_second_list[3] = 0x80a000 ;
  800203:	c7 45 ac 00 a0 80 00 	movl   $0x80a000,-0x54(%ebp)
			actual_second_list[4] = 0x806000 ;
  80020a:	c7 45 b0 00 60 80 00 	movl   $0x806000,-0x50(%ebp)
		}

		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 7, 5);
  800211:	6a 05                	push   $0x5
  800213:	6a 07                	push   $0x7
  800215:	8d 45 a0             	lea    -0x60(%ebp),%eax
  800218:	50                   	push   %eax
  800219:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  80021c:	50                   	push   %eax
  80021d:	e8 4e 19 00 00       	call   801b70 <sys_check_LRU_lists>
  800222:	83 c4 10             	add    $0x10,%esp
  800225:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(check == 0)
  800228:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80022c:	75 1b                	jne    800249 <_main+0x211>
			{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when a new PAGE ACCESS from the SECOND LIST is occurred..!!\n"); }
  80022e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800235:	83 ec 04             	sub    $0x4,%esp
  800238:	68 d4 1f 80 00       	push   $0x801fd4
  80023d:	6a 67                	push   $0x67
  80023f:	68 64 1f 80 00       	push   $0x801f64
  800244:	e8 0c 03 00 00       	call   800555 <_panic>
	}

	//("STEP 3: NEW FAULTS to test applying LRU algorithm on the second list by removing the LRU page... \n");
	{
		//Reading (Not Modified)
		char garbage3 = __arr__[PAGE_SIZE*13-1] ;
  800249:	a0 7f 00 81 00       	mov    0x81007f,%al
  80024e:	88 45 d3             	mov    %al,-0x2d(%ebp)
		{
			actual_active_list[0] = 0xeebfd000;
  800251:	c7 45 b4 00 d0 bf ee 	movl   $0xeebfd000,-0x4c(%ebp)
			actual_active_list[1] = 0x810000;
  800258:	c7 45 b8 00 00 81 00 	movl   $0x810000,-0x48(%ebp)
			actual_active_list[2] = 0x807000;
  80025f:	c7 45 bc 00 70 80 00 	movl   $0x807000,-0x44(%ebp)
			actual_active_list[3] = 0x808000;
  800266:	c7 45 c0 00 80 80 00 	movl   $0x808000,-0x40(%ebp)
			actual_active_list[4] = 0x809000;
  80026d:	c7 45 c4 00 90 80 00 	movl   $0x809000,-0x3c(%ebp)
			actual_active_list[5] = 0x801000;
  800274:	c7 45 c8 00 10 80 00 	movl   $0x801000,-0x38(%ebp)
			actual_active_list[6] = 0x800000;
  80027b:	c7 45 cc 00 00 80 00 	movl   $0x800000,-0x34(%ebp)
		}
		{
			actual_second_list[0] = 0x80c000;
  800282:	c7 45 a0 00 c0 80 00 	movl   $0x80c000,-0x60(%ebp)
			actual_second_list[1] = 0x80b000 ;
  800289:	c7 45 a4 00 b0 80 00 	movl   $0x80b000,-0x5c(%ebp)
			actual_second_list[2] = 0x804000 ;
  800290:	c7 45 a8 00 40 80 00 	movl   $0x804000,-0x58(%ebp)
			actual_second_list[3] = 0x803000 ;
  800297:	c7 45 ac 00 30 80 00 	movl   $0x803000,-0x54(%ebp)
			actual_second_list[4] = 0x80a000 ;
  80029e:	c7 45 b0 00 a0 80 00 	movl   $0x80a000,-0x50(%ebp)
		}

		check = sys_check_LRU_lists(actual_active_list, actual_second_list, 7, 5);
  8002a5:	6a 05                	push   $0x5
  8002a7:	6a 07                	push   $0x7
  8002a9:	8d 45 a0             	lea    -0x60(%ebp),%eax
  8002ac:	50                   	push   %eax
  8002ad:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8002b0:	50                   	push   %eax
  8002b1:	e8 ba 18 00 00       	call   801b70 <sys_check_LRU_lists>
  8002b6:	83 c4 10             	add    $0x10,%esp
  8002b9:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(check == 0)
  8002bc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8002c0:	75 1e                	jne    8002e0 <_main+0x2a8>
			{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when a new PAGE FAULT occurred..!!\n"); }
  8002c2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8002c9:	83 ec 04             	sub    $0x4,%esp
  8002cc:	68 38 20 80 00       	push   $0x802038
  8002d1:	68 81 00 00 00       	push   $0x81
  8002d6:	68 64 1f 80 00       	push   $0x801f64
  8002db:	e8 75 02 00 00       	call   800555 <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~Congratulations... test PAGE replacement [LRU Alg. on the 2nd chance list] is completed successfully\n");
  8002e0:	83 ec 08             	sub    $0x8,%esp
  8002e3:	68 84 20 80 00       	push   $0x802084
  8002e8:	6a 0a                	push   $0xa
  8002ea:	e8 61 05 00 00       	call   800850 <cprintf_colored>
  8002ef:	83 c4 10             	add    $0x10,%esp
	return;
  8002f2:	90                   	nop
}
  8002f3:	c9                   	leave  
  8002f4:	c3                   	ret    

008002f5 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002f5:	55                   	push   %ebp
  8002f6:	89 e5                	mov    %esp,%ebp
  8002f8:	57                   	push   %edi
  8002f9:	56                   	push   %esi
  8002fa:	53                   	push   %ebx
  8002fb:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800301:	e8 e9 16 00 00       	call   8019ef <sys_getenvindex>
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800309:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80030c:	89 d0                	mov    %edx,%eax
  80030e:	c1 e0 03             	shl    $0x3,%eax
  800311:	01 d0                	add    %edx,%eax
  800313:	c1 e0 07             	shl    $0x7,%eax
  800316:	29 d0                	sub    %edx,%eax
  800318:	c1 e0 02             	shl    $0x2,%eax
  80031b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800320:	a3 40 30 80 00       	mov    %eax,0x803040

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800325:	a1 40 30 80 00       	mov    0x803040,%eax
  80032a:	8a 40 10             	mov    0x10(%eax),%al
  80032d:	84 c0                	test   %al,%al
  80032f:	74 0d                	je     80033e <libmain+0x49>
		binaryname = myEnv->prog_name;
  800331:	a1 40 30 80 00       	mov    0x803040,%eax
  800336:	83 c0 10             	add    $0x10,%eax
  800339:	a3 3c 30 80 00       	mov    %eax,0x80303c

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80033e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800342:	7e 0a                	jle    80034e <libmain+0x59>
		binaryname = argv[0];
  800344:	8b 45 0c             	mov    0xc(%ebp),%eax
  800347:	8b 00                	mov    (%eax),%eax
  800349:	a3 3c 30 80 00       	mov    %eax,0x80303c

	// call user main routine
	_main(argc, argv);
  80034e:	83 ec 08             	sub    $0x8,%esp
  800351:	ff 75 0c             	pushl  0xc(%ebp)
  800354:	ff 75 08             	pushl  0x8(%ebp)
  800357:	e8 dc fc ff ff       	call   800038 <_main>
  80035c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80035f:	a1 38 30 80 00       	mov    0x803038,%eax
  800364:	85 c0                	test   %eax,%eax
  800366:	0f 84 b7 01 00 00    	je     800523 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80036c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800372:	bb 28 22 80 00       	mov    $0x802228,%ebx
  800377:	ba 0e 00 00 00       	mov    $0xe,%edx
  80037c:	89 c7                	mov    %eax,%edi
  80037e:	89 de                	mov    %ebx,%esi
  800380:	89 d1                	mov    %edx,%ecx
  800382:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800384:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80038a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80038f:	b0 00                	mov    $0x0,%al
  800391:	89 d7                	mov    %edx,%edi
  800393:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800395:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80039c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80039f:	83 ec 08             	sub    $0x8,%esp
  8003a2:	50                   	push   %eax
  8003a3:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003a9:	50                   	push   %eax
  8003aa:	e8 40 18 00 00       	call   801bef <sys_utilities>
  8003af:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003b2:	e8 c0 13 00 00       	call   801777 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003b7:	83 ec 0c             	sub    $0xc,%esp
  8003ba:	68 04 21 80 00       	push   $0x802104
  8003bf:	e8 5f 04 00 00       	call   800823 <cprintf>
  8003c4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003c7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003ca:	85 c0                	test   %eax,%eax
  8003cc:	74 58                	je     800426 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ce:	e8 3a 18 00 00       	call   801c0d <sys_get_optimal_num_faults>
  8003d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003d6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003dc:	bb 8c 22 80 00       	mov    $0x80228c,%ebx
  8003e1:	ba 11 00 00 00       	mov    $0x11,%edx
  8003e6:	89 c7                	mov    %eax,%edi
  8003e8:	89 de                	mov    %ebx,%esi
  8003ea:	89 d1                	mov    %edx,%ecx
  8003ec:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003ee:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003f1:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003f6:	b0 00                	mov    $0x0,%al
  8003f8:	89 d7                	mov    %edx,%edi
  8003fa:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003fc:	83 ec 08             	sub    $0x8,%esp
  8003ff:	ff 75 dc             	pushl  -0x24(%ebp)
  800402:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800408:	50                   	push   %eax
  800409:	e8 e1 17 00 00       	call   801bef <sys_utilities>
  80040e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	ff 75 dc             	pushl  -0x24(%ebp)
  800417:	68 2c 21 80 00       	push   $0x80212c
  80041c:	e8 02 04 00 00       	call   800823 <cprintf>
  800421:	83 c4 10             	add    $0x10,%esp
  800424:	eb 59                	jmp    80047f <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800426:	a1 40 30 80 00       	mov    0x803040,%eax
  80042b:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800431:	a1 40 30 80 00       	mov    0x803040,%eax
  800436:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  80043c:	83 ec 04             	sub    $0x4,%esp
  80043f:	52                   	push   %edx
  800440:	50                   	push   %eax
  800441:	68 50 21 80 00       	push   $0x802150
  800446:	e8 d8 03 00 00       	call   800823 <cprintf>
  80044b:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80044e:	a1 40 30 80 00       	mov    0x803040,%eax
  800453:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800459:	a1 40 30 80 00       	mov    0x803040,%eax
  80045e:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800464:	a1 40 30 80 00       	mov    0x803040,%eax
  800469:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80046f:	51                   	push   %ecx
  800470:	52                   	push   %edx
  800471:	50                   	push   %eax
  800472:	68 78 21 80 00       	push   $0x802178
  800477:	e8 a7 03 00 00       	call   800823 <cprintf>
  80047c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80047f:	a1 40 30 80 00       	mov    0x803040,%eax
  800484:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80048a:	83 ec 08             	sub    $0x8,%esp
  80048d:	50                   	push   %eax
  80048e:	68 d0 21 80 00       	push   $0x8021d0
  800493:	e8 8b 03 00 00       	call   800823 <cprintf>
  800498:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80049b:	83 ec 0c             	sub    $0xc,%esp
  80049e:	68 e4 21 80 00       	push   $0x8021e4
  8004a3:	e8 7b 03 00 00       	call   800823 <cprintf>
  8004a8:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ab:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004b2:	eb 28                	jmp    8004dc <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004b4:	a1 40 30 80 00       	mov    0x803040,%eax
  8004b9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004bc:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004c2:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004c5:	83 ec 04             	sub    $0x4,%esp
  8004c8:	50                   	push   %eax
  8004c9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004cc:	68 fb 21 80 00       	push   $0x8021fb
  8004d1:	e8 4d 03 00 00       	call   800823 <cprintf>
  8004d6:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004d9:	ff 45 e4             	incl   -0x1c(%ebp)
  8004dc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004e0:	7e d2                	jle    8004b4 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004e2:	83 ec 0c             	sub    $0xc,%esp
  8004e5:	68 0a 22 80 00       	push   $0x80220a
  8004ea:	e8 34 03 00 00       	call   800823 <cprintf>
  8004ef:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004f2:	a1 40 30 80 00       	mov    0x803040,%eax
  8004f7:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8004fd:	83 ec 08             	sub    $0x8,%esp
  800500:	50                   	push   %eax
  800501:	68 0e 22 80 00       	push   $0x80220e
  800506:	e8 18 03 00 00       	call   800823 <cprintf>
  80050b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80050e:	83 ec 0c             	sub    $0xc,%esp
  800511:	68 04 21 80 00       	push   $0x802104
  800516:	e8 08 03 00 00       	call   800823 <cprintf>
  80051b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80051e:	e8 6e 12 00 00       	call   801791 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800523:	e8 1f 00 00 00       	call   800547 <exit>
}
  800528:	90                   	nop
  800529:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80052c:	5b                   	pop    %ebx
  80052d:	5e                   	pop    %esi
  80052e:	5f                   	pop    %edi
  80052f:	5d                   	pop    %ebp
  800530:	c3                   	ret    

00800531 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800531:	55                   	push   %ebp
  800532:	89 e5                	mov    %esp,%ebp
  800534:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800537:	83 ec 0c             	sub    $0xc,%esp
  80053a:	6a 00                	push   $0x0
  80053c:	e8 7a 14 00 00       	call   8019bb <sys_destroy_env>
  800541:	83 c4 10             	add    $0x10,%esp
}
  800544:	90                   	nop
  800545:	c9                   	leave  
  800546:	c3                   	ret    

00800547 <exit>:

void
exit(void)
{
  800547:	55                   	push   %ebp
  800548:	89 e5                	mov    %esp,%ebp
  80054a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80054d:	e8 cf 14 00 00       	call   801a21 <sys_exit_env>
}
  800552:	90                   	nop
  800553:	c9                   	leave  
  800554:	c3                   	ret    

00800555 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800555:	55                   	push   %ebp
  800556:	89 e5                	mov    %esp,%ebp
  800558:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80055b:	8d 45 10             	lea    0x10(%ebp),%eax
  80055e:	83 c0 04             	add    $0x4,%eax
  800561:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800564:	a1 68 01 81 00       	mov    0x810168,%eax
  800569:	85 c0                	test   %eax,%eax
  80056b:	74 16                	je     800583 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80056d:	a1 68 01 81 00       	mov    0x810168,%eax
  800572:	83 ec 08             	sub    $0x8,%esp
  800575:	50                   	push   %eax
  800576:	68 f0 22 80 00       	push   $0x8022f0
  80057b:	e8 a3 02 00 00       	call   800823 <cprintf>
  800580:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800583:	a1 3c 30 80 00       	mov    0x80303c,%eax
  800588:	83 ec 0c             	sub    $0xc,%esp
  80058b:	ff 75 0c             	pushl  0xc(%ebp)
  80058e:	ff 75 08             	pushl  0x8(%ebp)
  800591:	50                   	push   %eax
  800592:	68 f8 22 80 00       	push   $0x8022f8
  800597:	6a 74                	push   $0x74
  800599:	e8 b2 02 00 00       	call   800850 <cprintf_colored>
  80059e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8005a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8005a4:	83 ec 08             	sub    $0x8,%esp
  8005a7:	ff 75 f4             	pushl  -0xc(%ebp)
  8005aa:	50                   	push   %eax
  8005ab:	e8 04 02 00 00       	call   8007b4 <vcprintf>
  8005b0:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005b3:	83 ec 08             	sub    $0x8,%esp
  8005b6:	6a 00                	push   $0x0
  8005b8:	68 20 23 80 00       	push   $0x802320
  8005bd:	e8 f2 01 00 00       	call   8007b4 <vcprintf>
  8005c2:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005c5:	e8 7d ff ff ff       	call   800547 <exit>

	// should not return here
	while (1) ;
  8005ca:	eb fe                	jmp    8005ca <_panic+0x75>

008005cc <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005cc:	55                   	push   %ebp
  8005cd:	89 e5                	mov    %esp,%ebp
  8005cf:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005d2:	a1 40 30 80 00       	mov    0x803040,%eax
  8005d7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e0:	39 c2                	cmp    %eax,%edx
  8005e2:	74 14                	je     8005f8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005e4:	83 ec 04             	sub    $0x4,%esp
  8005e7:	68 24 23 80 00       	push   $0x802324
  8005ec:	6a 26                	push   $0x26
  8005ee:	68 70 23 80 00       	push   $0x802370
  8005f3:	e8 5d ff ff ff       	call   800555 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005ff:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800606:	e9 c5 00 00 00       	jmp    8006d0 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80060b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800615:	8b 45 08             	mov    0x8(%ebp),%eax
  800618:	01 d0                	add    %edx,%eax
  80061a:	8b 00                	mov    (%eax),%eax
  80061c:	85 c0                	test   %eax,%eax
  80061e:	75 08                	jne    800628 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800620:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800623:	e9 a5 00 00 00       	jmp    8006cd <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800628:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80062f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800636:	eb 69                	jmp    8006a1 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800638:	a1 40 30 80 00       	mov    0x803040,%eax
  80063d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800643:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800646:	89 d0                	mov    %edx,%eax
  800648:	01 c0                	add    %eax,%eax
  80064a:	01 d0                	add    %edx,%eax
  80064c:	c1 e0 03             	shl    $0x3,%eax
  80064f:	01 c8                	add    %ecx,%eax
  800651:	8a 40 04             	mov    0x4(%eax),%al
  800654:	84 c0                	test   %al,%al
  800656:	75 46                	jne    80069e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800658:	a1 40 30 80 00       	mov    0x803040,%eax
  80065d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800663:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800666:	89 d0                	mov    %edx,%eax
  800668:	01 c0                	add    %eax,%eax
  80066a:	01 d0                	add    %edx,%eax
  80066c:	c1 e0 03             	shl    $0x3,%eax
  80066f:	01 c8                	add    %ecx,%eax
  800671:	8b 00                	mov    (%eax),%eax
  800673:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800676:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800679:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80067e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800680:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800683:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80068a:	8b 45 08             	mov    0x8(%ebp),%eax
  80068d:	01 c8                	add    %ecx,%eax
  80068f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800691:	39 c2                	cmp    %eax,%edx
  800693:	75 09                	jne    80069e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800695:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80069c:	eb 15                	jmp    8006b3 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80069e:	ff 45 e8             	incl   -0x18(%ebp)
  8006a1:	a1 40 30 80 00       	mov    0x803040,%eax
  8006a6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006af:	39 c2                	cmp    %eax,%edx
  8006b1:	77 85                	ja     800638 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006b3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006b7:	75 14                	jne    8006cd <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006b9:	83 ec 04             	sub    $0x4,%esp
  8006bc:	68 7c 23 80 00       	push   $0x80237c
  8006c1:	6a 3a                	push   $0x3a
  8006c3:	68 70 23 80 00       	push   $0x802370
  8006c8:	e8 88 fe ff ff       	call   800555 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006cd:	ff 45 f0             	incl   -0x10(%ebp)
  8006d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006d6:	0f 8c 2f ff ff ff    	jl     80060b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006dc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006e3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006ea:	eb 26                	jmp    800712 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006ec:	a1 40 30 80 00       	mov    0x803040,%eax
  8006f1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006fa:	89 d0                	mov    %edx,%eax
  8006fc:	01 c0                	add    %eax,%eax
  8006fe:	01 d0                	add    %edx,%eax
  800700:	c1 e0 03             	shl    $0x3,%eax
  800703:	01 c8                	add    %ecx,%eax
  800705:	8a 40 04             	mov    0x4(%eax),%al
  800708:	3c 01                	cmp    $0x1,%al
  80070a:	75 03                	jne    80070f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80070c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80070f:	ff 45 e0             	incl   -0x20(%ebp)
  800712:	a1 40 30 80 00       	mov    0x803040,%eax
  800717:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80071d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800720:	39 c2                	cmp    %eax,%edx
  800722:	77 c8                	ja     8006ec <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800724:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800727:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80072a:	74 14                	je     800740 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80072c:	83 ec 04             	sub    $0x4,%esp
  80072f:	68 d0 23 80 00       	push   $0x8023d0
  800734:	6a 44                	push   $0x44
  800736:	68 70 23 80 00       	push   $0x802370
  80073b:	e8 15 fe ff ff       	call   800555 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800740:	90                   	nop
  800741:	c9                   	leave  
  800742:	c3                   	ret    

00800743 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800743:	55                   	push   %ebp
  800744:	89 e5                	mov    %esp,%ebp
  800746:	53                   	push   %ebx
  800747:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80074a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074d:	8b 00                	mov    (%eax),%eax
  80074f:	8d 48 01             	lea    0x1(%eax),%ecx
  800752:	8b 55 0c             	mov    0xc(%ebp),%edx
  800755:	89 0a                	mov    %ecx,(%edx)
  800757:	8b 55 08             	mov    0x8(%ebp),%edx
  80075a:	88 d1                	mov    %dl,%cl
  80075c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80075f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800763:	8b 45 0c             	mov    0xc(%ebp),%eax
  800766:	8b 00                	mov    (%eax),%eax
  800768:	3d ff 00 00 00       	cmp    $0xff,%eax
  80076d:	75 30                	jne    80079f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80076f:	8b 15 6c 01 81 00    	mov    0x81016c,%edx
  800775:	a0 60 30 80 00       	mov    0x803060,%al
  80077a:	0f b6 c0             	movzbl %al,%eax
  80077d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800780:	8b 09                	mov    (%ecx),%ecx
  800782:	89 cb                	mov    %ecx,%ebx
  800784:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800787:	83 c1 08             	add    $0x8,%ecx
  80078a:	52                   	push   %edx
  80078b:	50                   	push   %eax
  80078c:	53                   	push   %ebx
  80078d:	51                   	push   %ecx
  80078e:	e8 a0 0f 00 00       	call   801733 <sys_cputs>
  800793:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800796:	8b 45 0c             	mov    0xc(%ebp),%eax
  800799:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80079f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007a2:	8b 40 04             	mov    0x4(%eax),%eax
  8007a5:	8d 50 01             	lea    0x1(%eax),%edx
  8007a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ab:	89 50 04             	mov    %edx,0x4(%eax)
}
  8007ae:	90                   	nop
  8007af:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007b2:	c9                   	leave  
  8007b3:	c3                   	ret    

008007b4 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007b4:	55                   	push   %ebp
  8007b5:	89 e5                	mov    %esp,%ebp
  8007b7:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007bd:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007c4:	00 00 00 
	b.cnt = 0;
  8007c7:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007ce:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007d1:	ff 75 0c             	pushl  0xc(%ebp)
  8007d4:	ff 75 08             	pushl  0x8(%ebp)
  8007d7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007dd:	50                   	push   %eax
  8007de:	68 43 07 80 00       	push   $0x800743
  8007e3:	e8 5a 02 00 00       	call   800a42 <vprintfmt>
  8007e8:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007eb:	8b 15 6c 01 81 00    	mov    0x81016c,%edx
  8007f1:	a0 60 30 80 00       	mov    0x803060,%al
  8007f6:	0f b6 c0             	movzbl %al,%eax
  8007f9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007ff:	52                   	push   %edx
  800800:	50                   	push   %eax
  800801:	51                   	push   %ecx
  800802:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800808:	83 c0 08             	add    $0x8,%eax
  80080b:	50                   	push   %eax
  80080c:	e8 22 0f 00 00       	call   801733 <sys_cputs>
  800811:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800814:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
	return b.cnt;
  80081b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800821:	c9                   	leave  
  800822:	c3                   	ret    

00800823 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800823:	55                   	push   %ebp
  800824:	89 e5                	mov    %esp,%ebp
  800826:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800829:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	va_start(ap, fmt);
  800830:	8d 45 0c             	lea    0xc(%ebp),%eax
  800833:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800836:	8b 45 08             	mov    0x8(%ebp),%eax
  800839:	83 ec 08             	sub    $0x8,%esp
  80083c:	ff 75 f4             	pushl  -0xc(%ebp)
  80083f:	50                   	push   %eax
  800840:	e8 6f ff ff ff       	call   8007b4 <vcprintf>
  800845:	83 c4 10             	add    $0x10,%esp
  800848:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80084b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80084e:	c9                   	leave  
  80084f:	c3                   	ret    

00800850 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800850:	55                   	push   %ebp
  800851:	89 e5                	mov    %esp,%ebp
  800853:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800856:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	curTextClr = (textClr << 8) ; //set text color by the given value
  80085d:	8b 45 08             	mov    0x8(%ebp),%eax
  800860:	c1 e0 08             	shl    $0x8,%eax
  800863:	a3 6c 01 81 00       	mov    %eax,0x81016c
	va_start(ap, fmt);
  800868:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086b:	83 c0 04             	add    $0x4,%eax
  80086e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800871:	8b 45 0c             	mov    0xc(%ebp),%eax
  800874:	83 ec 08             	sub    $0x8,%esp
  800877:	ff 75 f4             	pushl  -0xc(%ebp)
  80087a:	50                   	push   %eax
  80087b:	e8 34 ff ff ff       	call   8007b4 <vcprintf>
  800880:	83 c4 10             	add    $0x10,%esp
  800883:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800886:	c7 05 6c 01 81 00 00 	movl   $0x700,0x81016c
  80088d:	07 00 00 

	return cnt;
  800890:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800893:	c9                   	leave  
  800894:	c3                   	ret    

00800895 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800895:	55                   	push   %ebp
  800896:	89 e5                	mov    %esp,%ebp
  800898:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80089b:	e8 d7 0e 00 00       	call   801777 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008a0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8008a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a9:	83 ec 08             	sub    $0x8,%esp
  8008ac:	ff 75 f4             	pushl  -0xc(%ebp)
  8008af:	50                   	push   %eax
  8008b0:	e8 ff fe ff ff       	call   8007b4 <vcprintf>
  8008b5:	83 c4 10             	add    $0x10,%esp
  8008b8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008bb:	e8 d1 0e 00 00       	call   801791 <sys_unlock_cons>
	return cnt;
  8008c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008c3:	c9                   	leave  
  8008c4:	c3                   	ret    

008008c5 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008c5:	55                   	push   %ebp
  8008c6:	89 e5                	mov    %esp,%ebp
  8008c8:	53                   	push   %ebx
  8008c9:	83 ec 14             	sub    $0x14,%esp
  8008cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008d8:	8b 45 18             	mov    0x18(%ebp),%eax
  8008db:	ba 00 00 00 00       	mov    $0x0,%edx
  8008e0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008e3:	77 55                	ja     80093a <printnum+0x75>
  8008e5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008e8:	72 05                	jb     8008ef <printnum+0x2a>
  8008ea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008ed:	77 4b                	ja     80093a <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008ef:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008f2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008f5:	8b 45 18             	mov    0x18(%ebp),%eax
  8008f8:	ba 00 00 00 00       	mov    $0x0,%edx
  8008fd:	52                   	push   %edx
  8008fe:	50                   	push   %eax
  8008ff:	ff 75 f4             	pushl  -0xc(%ebp)
  800902:	ff 75 f0             	pushl  -0x10(%ebp)
  800905:	e8 72 13 00 00       	call   801c7c <__udivdi3>
  80090a:	83 c4 10             	add    $0x10,%esp
  80090d:	83 ec 04             	sub    $0x4,%esp
  800910:	ff 75 20             	pushl  0x20(%ebp)
  800913:	53                   	push   %ebx
  800914:	ff 75 18             	pushl  0x18(%ebp)
  800917:	52                   	push   %edx
  800918:	50                   	push   %eax
  800919:	ff 75 0c             	pushl  0xc(%ebp)
  80091c:	ff 75 08             	pushl  0x8(%ebp)
  80091f:	e8 a1 ff ff ff       	call   8008c5 <printnum>
  800924:	83 c4 20             	add    $0x20,%esp
  800927:	eb 1a                	jmp    800943 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800929:	83 ec 08             	sub    $0x8,%esp
  80092c:	ff 75 0c             	pushl  0xc(%ebp)
  80092f:	ff 75 20             	pushl  0x20(%ebp)
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	ff d0                	call   *%eax
  800937:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80093a:	ff 4d 1c             	decl   0x1c(%ebp)
  80093d:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800941:	7f e6                	jg     800929 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800943:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800946:	bb 00 00 00 00       	mov    $0x0,%ebx
  80094b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80094e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800951:	53                   	push   %ebx
  800952:	51                   	push   %ecx
  800953:	52                   	push   %edx
  800954:	50                   	push   %eax
  800955:	e8 32 14 00 00       	call   801d8c <__umoddi3>
  80095a:	83 c4 10             	add    $0x10,%esp
  80095d:	05 34 26 80 00       	add    $0x802634,%eax
  800962:	8a 00                	mov    (%eax),%al
  800964:	0f be c0             	movsbl %al,%eax
  800967:	83 ec 08             	sub    $0x8,%esp
  80096a:	ff 75 0c             	pushl  0xc(%ebp)
  80096d:	50                   	push   %eax
  80096e:	8b 45 08             	mov    0x8(%ebp),%eax
  800971:	ff d0                	call   *%eax
  800973:	83 c4 10             	add    $0x10,%esp
}
  800976:	90                   	nop
  800977:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80097a:	c9                   	leave  
  80097b:	c3                   	ret    

0080097c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80097c:	55                   	push   %ebp
  80097d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80097f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800983:	7e 1c                	jle    8009a1 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800985:	8b 45 08             	mov    0x8(%ebp),%eax
  800988:	8b 00                	mov    (%eax),%eax
  80098a:	8d 50 08             	lea    0x8(%eax),%edx
  80098d:	8b 45 08             	mov    0x8(%ebp),%eax
  800990:	89 10                	mov    %edx,(%eax)
  800992:	8b 45 08             	mov    0x8(%ebp),%eax
  800995:	8b 00                	mov    (%eax),%eax
  800997:	83 e8 08             	sub    $0x8,%eax
  80099a:	8b 50 04             	mov    0x4(%eax),%edx
  80099d:	8b 00                	mov    (%eax),%eax
  80099f:	eb 40                	jmp    8009e1 <getuint+0x65>
	else if (lflag)
  8009a1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a5:	74 1e                	je     8009c5 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	8d 50 04             	lea    0x4(%eax),%edx
  8009af:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b2:	89 10                	mov    %edx,(%eax)
  8009b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b7:	8b 00                	mov    (%eax),%eax
  8009b9:	83 e8 04             	sub    $0x4,%eax
  8009bc:	8b 00                	mov    (%eax),%eax
  8009be:	ba 00 00 00 00       	mov    $0x0,%edx
  8009c3:	eb 1c                	jmp    8009e1 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c8:	8b 00                	mov    (%eax),%eax
  8009ca:	8d 50 04             	lea    0x4(%eax),%edx
  8009cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d0:	89 10                	mov    %edx,(%eax)
  8009d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d5:	8b 00                	mov    (%eax),%eax
  8009d7:	83 e8 04             	sub    $0x4,%eax
  8009da:	8b 00                	mov    (%eax),%eax
  8009dc:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009e1:	5d                   	pop    %ebp
  8009e2:	c3                   	ret    

008009e3 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009e3:	55                   	push   %ebp
  8009e4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009e6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009ea:	7e 1c                	jle    800a08 <getint+0x25>
		return va_arg(*ap, long long);
  8009ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ef:	8b 00                	mov    (%eax),%eax
  8009f1:	8d 50 08             	lea    0x8(%eax),%edx
  8009f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f7:	89 10                	mov    %edx,(%eax)
  8009f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fc:	8b 00                	mov    (%eax),%eax
  8009fe:	83 e8 08             	sub    $0x8,%eax
  800a01:	8b 50 04             	mov    0x4(%eax),%edx
  800a04:	8b 00                	mov    (%eax),%eax
  800a06:	eb 38                	jmp    800a40 <getint+0x5d>
	else if (lflag)
  800a08:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a0c:	74 1a                	je     800a28 <getint+0x45>
		return va_arg(*ap, long);
  800a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a11:	8b 00                	mov    (%eax),%eax
  800a13:	8d 50 04             	lea    0x4(%eax),%edx
  800a16:	8b 45 08             	mov    0x8(%ebp),%eax
  800a19:	89 10                	mov    %edx,(%eax)
  800a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1e:	8b 00                	mov    (%eax),%eax
  800a20:	83 e8 04             	sub    $0x4,%eax
  800a23:	8b 00                	mov    (%eax),%eax
  800a25:	99                   	cltd   
  800a26:	eb 18                	jmp    800a40 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a28:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2b:	8b 00                	mov    (%eax),%eax
  800a2d:	8d 50 04             	lea    0x4(%eax),%edx
  800a30:	8b 45 08             	mov    0x8(%ebp),%eax
  800a33:	89 10                	mov    %edx,(%eax)
  800a35:	8b 45 08             	mov    0x8(%ebp),%eax
  800a38:	8b 00                	mov    (%eax),%eax
  800a3a:	83 e8 04             	sub    $0x4,%eax
  800a3d:	8b 00                	mov    (%eax),%eax
  800a3f:	99                   	cltd   
}
  800a40:	5d                   	pop    %ebp
  800a41:	c3                   	ret    

00800a42 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a42:	55                   	push   %ebp
  800a43:	89 e5                	mov    %esp,%ebp
  800a45:	56                   	push   %esi
  800a46:	53                   	push   %ebx
  800a47:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a4a:	eb 17                	jmp    800a63 <vprintfmt+0x21>
			if (ch == '\0')
  800a4c:	85 db                	test   %ebx,%ebx
  800a4e:	0f 84 c1 03 00 00    	je     800e15 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a54:	83 ec 08             	sub    $0x8,%esp
  800a57:	ff 75 0c             	pushl  0xc(%ebp)
  800a5a:	53                   	push   %ebx
  800a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5e:	ff d0                	call   *%eax
  800a60:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a63:	8b 45 10             	mov    0x10(%ebp),%eax
  800a66:	8d 50 01             	lea    0x1(%eax),%edx
  800a69:	89 55 10             	mov    %edx,0x10(%ebp)
  800a6c:	8a 00                	mov    (%eax),%al
  800a6e:	0f b6 d8             	movzbl %al,%ebx
  800a71:	83 fb 25             	cmp    $0x25,%ebx
  800a74:	75 d6                	jne    800a4c <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a76:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a7a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a81:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a88:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a8f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a96:	8b 45 10             	mov    0x10(%ebp),%eax
  800a99:	8d 50 01             	lea    0x1(%eax),%edx
  800a9c:	89 55 10             	mov    %edx,0x10(%ebp)
  800a9f:	8a 00                	mov    (%eax),%al
  800aa1:	0f b6 d8             	movzbl %al,%ebx
  800aa4:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800aa7:	83 f8 5b             	cmp    $0x5b,%eax
  800aaa:	0f 87 3d 03 00 00    	ja     800ded <vprintfmt+0x3ab>
  800ab0:	8b 04 85 58 26 80 00 	mov    0x802658(,%eax,4),%eax
  800ab7:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ab9:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800abd:	eb d7                	jmp    800a96 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800abf:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ac3:	eb d1                	jmp    800a96 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ac5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800acc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800acf:	89 d0                	mov    %edx,%eax
  800ad1:	c1 e0 02             	shl    $0x2,%eax
  800ad4:	01 d0                	add    %edx,%eax
  800ad6:	01 c0                	add    %eax,%eax
  800ad8:	01 d8                	add    %ebx,%eax
  800ada:	83 e8 30             	sub    $0x30,%eax
  800add:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ae0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae3:	8a 00                	mov    (%eax),%al
  800ae5:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ae8:	83 fb 2f             	cmp    $0x2f,%ebx
  800aeb:	7e 3e                	jle    800b2b <vprintfmt+0xe9>
  800aed:	83 fb 39             	cmp    $0x39,%ebx
  800af0:	7f 39                	jg     800b2b <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800af2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800af5:	eb d5                	jmp    800acc <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800af7:	8b 45 14             	mov    0x14(%ebp),%eax
  800afa:	83 c0 04             	add    $0x4,%eax
  800afd:	89 45 14             	mov    %eax,0x14(%ebp)
  800b00:	8b 45 14             	mov    0x14(%ebp),%eax
  800b03:	83 e8 04             	sub    $0x4,%eax
  800b06:	8b 00                	mov    (%eax),%eax
  800b08:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b0b:	eb 1f                	jmp    800b2c <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b0d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b11:	79 83                	jns    800a96 <vprintfmt+0x54>
				width = 0;
  800b13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b1a:	e9 77 ff ff ff       	jmp    800a96 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b1f:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b26:	e9 6b ff ff ff       	jmp    800a96 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b2b:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b2c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b30:	0f 89 60 ff ff ff    	jns    800a96 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b39:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b3c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b43:	e9 4e ff ff ff       	jmp    800a96 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b48:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b4b:	e9 46 ff ff ff       	jmp    800a96 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b50:	8b 45 14             	mov    0x14(%ebp),%eax
  800b53:	83 c0 04             	add    $0x4,%eax
  800b56:	89 45 14             	mov    %eax,0x14(%ebp)
  800b59:	8b 45 14             	mov    0x14(%ebp),%eax
  800b5c:	83 e8 04             	sub    $0x4,%eax
  800b5f:	8b 00                	mov    (%eax),%eax
  800b61:	83 ec 08             	sub    $0x8,%esp
  800b64:	ff 75 0c             	pushl  0xc(%ebp)
  800b67:	50                   	push   %eax
  800b68:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6b:	ff d0                	call   *%eax
  800b6d:	83 c4 10             	add    $0x10,%esp
			break;
  800b70:	e9 9b 02 00 00       	jmp    800e10 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b75:	8b 45 14             	mov    0x14(%ebp),%eax
  800b78:	83 c0 04             	add    $0x4,%eax
  800b7b:	89 45 14             	mov    %eax,0x14(%ebp)
  800b7e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b81:	83 e8 04             	sub    $0x4,%eax
  800b84:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b86:	85 db                	test   %ebx,%ebx
  800b88:	79 02                	jns    800b8c <vprintfmt+0x14a>
				err = -err;
  800b8a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b8c:	83 fb 64             	cmp    $0x64,%ebx
  800b8f:	7f 0b                	jg     800b9c <vprintfmt+0x15a>
  800b91:	8b 34 9d a0 24 80 00 	mov    0x8024a0(,%ebx,4),%esi
  800b98:	85 f6                	test   %esi,%esi
  800b9a:	75 19                	jne    800bb5 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b9c:	53                   	push   %ebx
  800b9d:	68 45 26 80 00       	push   $0x802645
  800ba2:	ff 75 0c             	pushl  0xc(%ebp)
  800ba5:	ff 75 08             	pushl  0x8(%ebp)
  800ba8:	e8 70 02 00 00       	call   800e1d <printfmt>
  800bad:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800bb0:	e9 5b 02 00 00       	jmp    800e10 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800bb5:	56                   	push   %esi
  800bb6:	68 4e 26 80 00       	push   $0x80264e
  800bbb:	ff 75 0c             	pushl  0xc(%ebp)
  800bbe:	ff 75 08             	pushl  0x8(%ebp)
  800bc1:	e8 57 02 00 00       	call   800e1d <printfmt>
  800bc6:	83 c4 10             	add    $0x10,%esp
			break;
  800bc9:	e9 42 02 00 00       	jmp    800e10 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bce:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd1:	83 c0 04             	add    $0x4,%eax
  800bd4:	89 45 14             	mov    %eax,0x14(%ebp)
  800bd7:	8b 45 14             	mov    0x14(%ebp),%eax
  800bda:	83 e8 04             	sub    $0x4,%eax
  800bdd:	8b 30                	mov    (%eax),%esi
  800bdf:	85 f6                	test   %esi,%esi
  800be1:	75 05                	jne    800be8 <vprintfmt+0x1a6>
				p = "(null)";
  800be3:	be 51 26 80 00       	mov    $0x802651,%esi
			if (width > 0 && padc != '-')
  800be8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bec:	7e 6d                	jle    800c5b <vprintfmt+0x219>
  800bee:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bf2:	74 67                	je     800c5b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bf4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bf7:	83 ec 08             	sub    $0x8,%esp
  800bfa:	50                   	push   %eax
  800bfb:	56                   	push   %esi
  800bfc:	e8 1e 03 00 00       	call   800f1f <strnlen>
  800c01:	83 c4 10             	add    $0x10,%esp
  800c04:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c07:	eb 16                	jmp    800c1f <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c09:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c0d:	83 ec 08             	sub    $0x8,%esp
  800c10:	ff 75 0c             	pushl  0xc(%ebp)
  800c13:	50                   	push   %eax
  800c14:	8b 45 08             	mov    0x8(%ebp),%eax
  800c17:	ff d0                	call   *%eax
  800c19:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c1c:	ff 4d e4             	decl   -0x1c(%ebp)
  800c1f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c23:	7f e4                	jg     800c09 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c25:	eb 34                	jmp    800c5b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c27:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c2b:	74 1c                	je     800c49 <vprintfmt+0x207>
  800c2d:	83 fb 1f             	cmp    $0x1f,%ebx
  800c30:	7e 05                	jle    800c37 <vprintfmt+0x1f5>
  800c32:	83 fb 7e             	cmp    $0x7e,%ebx
  800c35:	7e 12                	jle    800c49 <vprintfmt+0x207>
					putch('?', putdat);
  800c37:	83 ec 08             	sub    $0x8,%esp
  800c3a:	ff 75 0c             	pushl  0xc(%ebp)
  800c3d:	6a 3f                	push   $0x3f
  800c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c42:	ff d0                	call   *%eax
  800c44:	83 c4 10             	add    $0x10,%esp
  800c47:	eb 0f                	jmp    800c58 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c49:	83 ec 08             	sub    $0x8,%esp
  800c4c:	ff 75 0c             	pushl  0xc(%ebp)
  800c4f:	53                   	push   %ebx
  800c50:	8b 45 08             	mov    0x8(%ebp),%eax
  800c53:	ff d0                	call   *%eax
  800c55:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c58:	ff 4d e4             	decl   -0x1c(%ebp)
  800c5b:	89 f0                	mov    %esi,%eax
  800c5d:	8d 70 01             	lea    0x1(%eax),%esi
  800c60:	8a 00                	mov    (%eax),%al
  800c62:	0f be d8             	movsbl %al,%ebx
  800c65:	85 db                	test   %ebx,%ebx
  800c67:	74 24                	je     800c8d <vprintfmt+0x24b>
  800c69:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c6d:	78 b8                	js     800c27 <vprintfmt+0x1e5>
  800c6f:	ff 4d e0             	decl   -0x20(%ebp)
  800c72:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c76:	79 af                	jns    800c27 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c78:	eb 13                	jmp    800c8d <vprintfmt+0x24b>
				putch(' ', putdat);
  800c7a:	83 ec 08             	sub    $0x8,%esp
  800c7d:	ff 75 0c             	pushl  0xc(%ebp)
  800c80:	6a 20                	push   $0x20
  800c82:	8b 45 08             	mov    0x8(%ebp),%eax
  800c85:	ff d0                	call   *%eax
  800c87:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c8a:	ff 4d e4             	decl   -0x1c(%ebp)
  800c8d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c91:	7f e7                	jg     800c7a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c93:	e9 78 01 00 00       	jmp    800e10 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c98:	83 ec 08             	sub    $0x8,%esp
  800c9b:	ff 75 e8             	pushl  -0x18(%ebp)
  800c9e:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca1:	50                   	push   %eax
  800ca2:	e8 3c fd ff ff       	call   8009e3 <getint>
  800ca7:	83 c4 10             	add    $0x10,%esp
  800caa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800cb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cb3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb6:	85 d2                	test   %edx,%edx
  800cb8:	79 23                	jns    800cdd <vprintfmt+0x29b>
				putch('-', putdat);
  800cba:	83 ec 08             	sub    $0x8,%esp
  800cbd:	ff 75 0c             	pushl  0xc(%ebp)
  800cc0:	6a 2d                	push   $0x2d
  800cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc5:	ff d0                	call   *%eax
  800cc7:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800cca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ccd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd0:	f7 d8                	neg    %eax
  800cd2:	83 d2 00             	adc    $0x0,%edx
  800cd5:	f7 da                	neg    %edx
  800cd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cda:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cdd:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ce4:	e9 bc 00 00 00       	jmp    800da5 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ce9:	83 ec 08             	sub    $0x8,%esp
  800cec:	ff 75 e8             	pushl  -0x18(%ebp)
  800cef:	8d 45 14             	lea    0x14(%ebp),%eax
  800cf2:	50                   	push   %eax
  800cf3:	e8 84 fc ff ff       	call   80097c <getuint>
  800cf8:	83 c4 10             	add    $0x10,%esp
  800cfb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cfe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d01:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d08:	e9 98 00 00 00       	jmp    800da5 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d0d:	83 ec 08             	sub    $0x8,%esp
  800d10:	ff 75 0c             	pushl  0xc(%ebp)
  800d13:	6a 58                	push   $0x58
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	ff d0                	call   *%eax
  800d1a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d1d:	83 ec 08             	sub    $0x8,%esp
  800d20:	ff 75 0c             	pushl  0xc(%ebp)
  800d23:	6a 58                	push   $0x58
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	ff d0                	call   *%eax
  800d2a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d2d:	83 ec 08             	sub    $0x8,%esp
  800d30:	ff 75 0c             	pushl  0xc(%ebp)
  800d33:	6a 58                	push   $0x58
  800d35:	8b 45 08             	mov    0x8(%ebp),%eax
  800d38:	ff d0                	call   *%eax
  800d3a:	83 c4 10             	add    $0x10,%esp
			break;
  800d3d:	e9 ce 00 00 00       	jmp    800e10 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d42:	83 ec 08             	sub    $0x8,%esp
  800d45:	ff 75 0c             	pushl  0xc(%ebp)
  800d48:	6a 30                	push   $0x30
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	ff d0                	call   *%eax
  800d4f:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d52:	83 ec 08             	sub    $0x8,%esp
  800d55:	ff 75 0c             	pushl  0xc(%ebp)
  800d58:	6a 78                	push   $0x78
  800d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5d:	ff d0                	call   *%eax
  800d5f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d62:	8b 45 14             	mov    0x14(%ebp),%eax
  800d65:	83 c0 04             	add    $0x4,%eax
  800d68:	89 45 14             	mov    %eax,0x14(%ebp)
  800d6b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d6e:	83 e8 04             	sub    $0x4,%eax
  800d71:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d73:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d76:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d7d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d84:	eb 1f                	jmp    800da5 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d86:	83 ec 08             	sub    $0x8,%esp
  800d89:	ff 75 e8             	pushl  -0x18(%ebp)
  800d8c:	8d 45 14             	lea    0x14(%ebp),%eax
  800d8f:	50                   	push   %eax
  800d90:	e8 e7 fb ff ff       	call   80097c <getuint>
  800d95:	83 c4 10             	add    $0x10,%esp
  800d98:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d9b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d9e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800da5:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800da9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800dac:	83 ec 04             	sub    $0x4,%esp
  800daf:	52                   	push   %edx
  800db0:	ff 75 e4             	pushl  -0x1c(%ebp)
  800db3:	50                   	push   %eax
  800db4:	ff 75 f4             	pushl  -0xc(%ebp)
  800db7:	ff 75 f0             	pushl  -0x10(%ebp)
  800dba:	ff 75 0c             	pushl  0xc(%ebp)
  800dbd:	ff 75 08             	pushl  0x8(%ebp)
  800dc0:	e8 00 fb ff ff       	call   8008c5 <printnum>
  800dc5:	83 c4 20             	add    $0x20,%esp
			break;
  800dc8:	eb 46                	jmp    800e10 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800dca:	83 ec 08             	sub    $0x8,%esp
  800dcd:	ff 75 0c             	pushl  0xc(%ebp)
  800dd0:	53                   	push   %ebx
  800dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd4:	ff d0                	call   *%eax
  800dd6:	83 c4 10             	add    $0x10,%esp
			break;
  800dd9:	eb 35                	jmp    800e10 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ddb:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
			break;
  800de2:	eb 2c                	jmp    800e10 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800de4:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
			break;
  800deb:	eb 23                	jmp    800e10 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ded:	83 ec 08             	sub    $0x8,%esp
  800df0:	ff 75 0c             	pushl  0xc(%ebp)
  800df3:	6a 25                	push   $0x25
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	ff d0                	call   *%eax
  800dfa:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dfd:	ff 4d 10             	decl   0x10(%ebp)
  800e00:	eb 03                	jmp    800e05 <vprintfmt+0x3c3>
  800e02:	ff 4d 10             	decl   0x10(%ebp)
  800e05:	8b 45 10             	mov    0x10(%ebp),%eax
  800e08:	48                   	dec    %eax
  800e09:	8a 00                	mov    (%eax),%al
  800e0b:	3c 25                	cmp    $0x25,%al
  800e0d:	75 f3                	jne    800e02 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e0f:	90                   	nop
		}
	}
  800e10:	e9 35 fc ff ff       	jmp    800a4a <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e15:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e16:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e19:	5b                   	pop    %ebx
  800e1a:	5e                   	pop    %esi
  800e1b:	5d                   	pop    %ebp
  800e1c:	c3                   	ret    

00800e1d <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e1d:	55                   	push   %ebp
  800e1e:	89 e5                	mov    %esp,%ebp
  800e20:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e23:	8d 45 10             	lea    0x10(%ebp),%eax
  800e26:	83 c0 04             	add    $0x4,%eax
  800e29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e2c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e2f:	ff 75 f4             	pushl  -0xc(%ebp)
  800e32:	50                   	push   %eax
  800e33:	ff 75 0c             	pushl  0xc(%ebp)
  800e36:	ff 75 08             	pushl  0x8(%ebp)
  800e39:	e8 04 fc ff ff       	call   800a42 <vprintfmt>
  800e3e:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e41:	90                   	nop
  800e42:	c9                   	leave  
  800e43:	c3                   	ret    

00800e44 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e44:	55                   	push   %ebp
  800e45:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4a:	8b 40 08             	mov    0x8(%eax),%eax
  800e4d:	8d 50 01             	lea    0x1(%eax),%edx
  800e50:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e53:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e59:	8b 10                	mov    (%eax),%edx
  800e5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5e:	8b 40 04             	mov    0x4(%eax),%eax
  800e61:	39 c2                	cmp    %eax,%edx
  800e63:	73 12                	jae    800e77 <sprintputch+0x33>
		*b->buf++ = ch;
  800e65:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e68:	8b 00                	mov    (%eax),%eax
  800e6a:	8d 48 01             	lea    0x1(%eax),%ecx
  800e6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e70:	89 0a                	mov    %ecx,(%edx)
  800e72:	8b 55 08             	mov    0x8(%ebp),%edx
  800e75:	88 10                	mov    %dl,(%eax)
}
  800e77:	90                   	nop
  800e78:	5d                   	pop    %ebp
  800e79:	c3                   	ret    

00800e7a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e7a:	55                   	push   %ebp
  800e7b:	89 e5                	mov    %esp,%ebp
  800e7d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e89:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	01 d0                	add    %edx,%eax
  800e91:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e94:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e9b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e9f:	74 06                	je     800ea7 <vsnprintf+0x2d>
  800ea1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ea5:	7f 07                	jg     800eae <vsnprintf+0x34>
		return -E_INVAL;
  800ea7:	b8 03 00 00 00       	mov    $0x3,%eax
  800eac:	eb 20                	jmp    800ece <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800eae:	ff 75 14             	pushl  0x14(%ebp)
  800eb1:	ff 75 10             	pushl  0x10(%ebp)
  800eb4:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800eb7:	50                   	push   %eax
  800eb8:	68 44 0e 80 00       	push   $0x800e44
  800ebd:	e8 80 fb ff ff       	call   800a42 <vprintfmt>
  800ec2:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ec5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ec8:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ecb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ece:	c9                   	leave  
  800ecf:	c3                   	ret    

00800ed0 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ed0:	55                   	push   %ebp
  800ed1:	89 e5                	mov    %esp,%ebp
  800ed3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ed6:	8d 45 10             	lea    0x10(%ebp),%eax
  800ed9:	83 c0 04             	add    $0x4,%eax
  800edc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800edf:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ee5:	50                   	push   %eax
  800ee6:	ff 75 0c             	pushl  0xc(%ebp)
  800ee9:	ff 75 08             	pushl  0x8(%ebp)
  800eec:	e8 89 ff ff ff       	call   800e7a <vsnprintf>
  800ef1:	83 c4 10             	add    $0x10,%esp
  800ef4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ef7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800efa:	c9                   	leave  
  800efb:	c3                   	ret    

00800efc <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800efc:	55                   	push   %ebp
  800efd:	89 e5                	mov    %esp,%ebp
  800eff:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f09:	eb 06                	jmp    800f11 <strlen+0x15>
		n++;
  800f0b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f0e:	ff 45 08             	incl   0x8(%ebp)
  800f11:	8b 45 08             	mov    0x8(%ebp),%eax
  800f14:	8a 00                	mov    (%eax),%al
  800f16:	84 c0                	test   %al,%al
  800f18:	75 f1                	jne    800f0b <strlen+0xf>
		n++;
	return n;
  800f1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f1d:	c9                   	leave  
  800f1e:	c3                   	ret    

00800f1f <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f1f:	55                   	push   %ebp
  800f20:	89 e5                	mov    %esp,%ebp
  800f22:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f25:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f2c:	eb 09                	jmp    800f37 <strnlen+0x18>
		n++;
  800f2e:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f31:	ff 45 08             	incl   0x8(%ebp)
  800f34:	ff 4d 0c             	decl   0xc(%ebp)
  800f37:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f3b:	74 09                	je     800f46 <strnlen+0x27>
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	8a 00                	mov    (%eax),%al
  800f42:	84 c0                	test   %al,%al
  800f44:	75 e8                	jne    800f2e <strnlen+0xf>
		n++;
	return n;
  800f46:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f49:	c9                   	leave  
  800f4a:	c3                   	ret    

00800f4b <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f4b:	55                   	push   %ebp
  800f4c:	89 e5                	mov    %esp,%ebp
  800f4e:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f57:	90                   	nop
  800f58:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5b:	8d 50 01             	lea    0x1(%eax),%edx
  800f5e:	89 55 08             	mov    %edx,0x8(%ebp)
  800f61:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f64:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f67:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f6a:	8a 12                	mov    (%edx),%dl
  800f6c:	88 10                	mov    %dl,(%eax)
  800f6e:	8a 00                	mov    (%eax),%al
  800f70:	84 c0                	test   %al,%al
  800f72:	75 e4                	jne    800f58 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f74:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f77:	c9                   	leave  
  800f78:	c3                   	ret    

00800f79 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f79:	55                   	push   %ebp
  800f7a:	89 e5                	mov    %esp,%ebp
  800f7c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f82:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f85:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f8c:	eb 1f                	jmp    800fad <strncpy+0x34>
		*dst++ = *src;
  800f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f91:	8d 50 01             	lea    0x1(%eax),%edx
  800f94:	89 55 08             	mov    %edx,0x8(%ebp)
  800f97:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f9a:	8a 12                	mov    (%edx),%dl
  800f9c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa1:	8a 00                	mov    (%eax),%al
  800fa3:	84 c0                	test   %al,%al
  800fa5:	74 03                	je     800faa <strncpy+0x31>
			src++;
  800fa7:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800faa:	ff 45 fc             	incl   -0x4(%ebp)
  800fad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb0:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fb3:	72 d9                	jb     800f8e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fb5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fb8:	c9                   	leave  
  800fb9:	c3                   	ret    

00800fba <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fba:	55                   	push   %ebp
  800fbb:	89 e5                	mov    %esp,%ebp
  800fbd:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fc6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fca:	74 30                	je     800ffc <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fcc:	eb 16                	jmp    800fe4 <strlcpy+0x2a>
			*dst++ = *src++;
  800fce:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd1:	8d 50 01             	lea    0x1(%eax),%edx
  800fd4:	89 55 08             	mov    %edx,0x8(%ebp)
  800fd7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fda:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fdd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fe0:	8a 12                	mov    (%edx),%dl
  800fe2:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fe4:	ff 4d 10             	decl   0x10(%ebp)
  800fe7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800feb:	74 09                	je     800ff6 <strlcpy+0x3c>
  800fed:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff0:	8a 00                	mov    (%eax),%al
  800ff2:	84 c0                	test   %al,%al
  800ff4:	75 d8                	jne    800fce <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ff6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff9:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ffc:	8b 55 08             	mov    0x8(%ebp),%edx
  800fff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801002:	29 c2                	sub    %eax,%edx
  801004:	89 d0                	mov    %edx,%eax
}
  801006:	c9                   	leave  
  801007:	c3                   	ret    

00801008 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801008:	55                   	push   %ebp
  801009:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80100b:	eb 06                	jmp    801013 <strcmp+0xb>
		p++, q++;
  80100d:	ff 45 08             	incl   0x8(%ebp)
  801010:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	8a 00                	mov    (%eax),%al
  801018:	84 c0                	test   %al,%al
  80101a:	74 0e                	je     80102a <strcmp+0x22>
  80101c:	8b 45 08             	mov    0x8(%ebp),%eax
  80101f:	8a 10                	mov    (%eax),%dl
  801021:	8b 45 0c             	mov    0xc(%ebp),%eax
  801024:	8a 00                	mov    (%eax),%al
  801026:	38 c2                	cmp    %al,%dl
  801028:	74 e3                	je     80100d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80102a:	8b 45 08             	mov    0x8(%ebp),%eax
  80102d:	8a 00                	mov    (%eax),%al
  80102f:	0f b6 d0             	movzbl %al,%edx
  801032:	8b 45 0c             	mov    0xc(%ebp),%eax
  801035:	8a 00                	mov    (%eax),%al
  801037:	0f b6 c0             	movzbl %al,%eax
  80103a:	29 c2                	sub    %eax,%edx
  80103c:	89 d0                	mov    %edx,%eax
}
  80103e:	5d                   	pop    %ebp
  80103f:	c3                   	ret    

00801040 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801040:	55                   	push   %ebp
  801041:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801043:	eb 09                	jmp    80104e <strncmp+0xe>
		n--, p++, q++;
  801045:	ff 4d 10             	decl   0x10(%ebp)
  801048:	ff 45 08             	incl   0x8(%ebp)
  80104b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80104e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801052:	74 17                	je     80106b <strncmp+0x2b>
  801054:	8b 45 08             	mov    0x8(%ebp),%eax
  801057:	8a 00                	mov    (%eax),%al
  801059:	84 c0                	test   %al,%al
  80105b:	74 0e                	je     80106b <strncmp+0x2b>
  80105d:	8b 45 08             	mov    0x8(%ebp),%eax
  801060:	8a 10                	mov    (%eax),%dl
  801062:	8b 45 0c             	mov    0xc(%ebp),%eax
  801065:	8a 00                	mov    (%eax),%al
  801067:	38 c2                	cmp    %al,%dl
  801069:	74 da                	je     801045 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80106b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80106f:	75 07                	jne    801078 <strncmp+0x38>
		return 0;
  801071:	b8 00 00 00 00       	mov    $0x0,%eax
  801076:	eb 14                	jmp    80108c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	8a 00                	mov    (%eax),%al
  80107d:	0f b6 d0             	movzbl %al,%edx
  801080:	8b 45 0c             	mov    0xc(%ebp),%eax
  801083:	8a 00                	mov    (%eax),%al
  801085:	0f b6 c0             	movzbl %al,%eax
  801088:	29 c2                	sub    %eax,%edx
  80108a:	89 d0                	mov    %edx,%eax
}
  80108c:	5d                   	pop    %ebp
  80108d:	c3                   	ret    

0080108e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80108e:	55                   	push   %ebp
  80108f:	89 e5                	mov    %esp,%ebp
  801091:	83 ec 04             	sub    $0x4,%esp
  801094:	8b 45 0c             	mov    0xc(%ebp),%eax
  801097:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80109a:	eb 12                	jmp    8010ae <strchr+0x20>
		if (*s == c)
  80109c:	8b 45 08             	mov    0x8(%ebp),%eax
  80109f:	8a 00                	mov    (%eax),%al
  8010a1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010a4:	75 05                	jne    8010ab <strchr+0x1d>
			return (char *) s;
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	eb 11                	jmp    8010bc <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8010ab:	ff 45 08             	incl   0x8(%ebp)
  8010ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b1:	8a 00                	mov    (%eax),%al
  8010b3:	84 c0                	test   %al,%al
  8010b5:	75 e5                	jne    80109c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010b7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010bc:	c9                   	leave  
  8010bd:	c3                   	ret    

008010be <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010be:	55                   	push   %ebp
  8010bf:	89 e5                	mov    %esp,%ebp
  8010c1:	83 ec 04             	sub    $0x4,%esp
  8010c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010ca:	eb 0d                	jmp    8010d9 <strfind+0x1b>
		if (*s == c)
  8010cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cf:	8a 00                	mov    (%eax),%al
  8010d1:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010d4:	74 0e                	je     8010e4 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010d6:	ff 45 08             	incl   0x8(%ebp)
  8010d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dc:	8a 00                	mov    (%eax),%al
  8010de:	84 c0                	test   %al,%al
  8010e0:	75 ea                	jne    8010cc <strfind+0xe>
  8010e2:	eb 01                	jmp    8010e5 <strfind+0x27>
		if (*s == c)
			break;
  8010e4:	90                   	nop
	return (char *) s;
  8010e5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e8:	c9                   	leave  
  8010e9:	c3                   	ret    

008010ea <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010ea:	55                   	push   %ebp
  8010eb:	89 e5                	mov    %esp,%ebp
  8010ed:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010f6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010fa:	76 63                	jbe    80115f <memset+0x75>
		uint64 data_block = c;
  8010fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ff:	99                   	cltd   
  801100:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801103:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801106:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801109:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801110:	c1 e0 08             	shl    $0x8,%eax
  801113:	09 45 f0             	or     %eax,-0x10(%ebp)
  801116:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801119:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111f:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801123:	c1 e0 10             	shl    $0x10,%eax
  801126:	09 45 f0             	or     %eax,-0x10(%ebp)
  801129:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80112c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80112f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801132:	89 c2                	mov    %eax,%edx
  801134:	b8 00 00 00 00       	mov    $0x0,%eax
  801139:	09 45 f0             	or     %eax,-0x10(%ebp)
  80113c:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80113f:	eb 18                	jmp    801159 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801141:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801144:	8d 41 08             	lea    0x8(%ecx),%eax
  801147:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80114a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801150:	89 01                	mov    %eax,(%ecx)
  801152:	89 51 04             	mov    %edx,0x4(%ecx)
  801155:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801159:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80115d:	77 e2                	ja     801141 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80115f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801163:	74 23                	je     801188 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801165:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801168:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80116b:	eb 0e                	jmp    80117b <memset+0x91>
			*p8++ = (uint8)c;
  80116d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801170:	8d 50 01             	lea    0x1(%eax),%edx
  801173:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801176:	8b 55 0c             	mov    0xc(%ebp),%edx
  801179:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80117b:	8b 45 10             	mov    0x10(%ebp),%eax
  80117e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801181:	89 55 10             	mov    %edx,0x10(%ebp)
  801184:	85 c0                	test   %eax,%eax
  801186:	75 e5                	jne    80116d <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80118b:	c9                   	leave  
  80118c:	c3                   	ret    

0080118d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80118d:	55                   	push   %ebp
  80118e:	89 e5                	mov    %esp,%ebp
  801190:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801193:	8b 45 0c             	mov    0xc(%ebp),%eax
  801196:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
  80119c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80119f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011a3:	76 24                	jbe    8011c9 <memcpy+0x3c>
		while(n >= 8){
  8011a5:	eb 1c                	jmp    8011c3 <memcpy+0x36>
			*d64 = *s64;
  8011a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011aa:	8b 50 04             	mov    0x4(%eax),%edx
  8011ad:	8b 00                	mov    (%eax),%eax
  8011af:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011b2:	89 01                	mov    %eax,(%ecx)
  8011b4:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011b7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011bb:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011bf:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011c3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011c7:	77 de                	ja     8011a7 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011c9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011cd:	74 31                	je     801200 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011db:	eb 16                	jmp    8011f3 <memcpy+0x66>
			*d8++ = *s8++;
  8011dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011e9:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011ec:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011ef:	8a 12                	mov    (%edx),%dl
  8011f1:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8011fc:	85 c0                	test   %eax,%eax
  8011fe:	75 dd                	jne    8011dd <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801203:	c9                   	leave  
  801204:	c3                   	ret    

00801205 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801205:	55                   	push   %ebp
  801206:	89 e5                	mov    %esp,%ebp
  801208:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80120b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801217:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80121a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80121d:	73 50                	jae    80126f <memmove+0x6a>
  80121f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801222:	8b 45 10             	mov    0x10(%ebp),%eax
  801225:	01 d0                	add    %edx,%eax
  801227:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80122a:	76 43                	jbe    80126f <memmove+0x6a>
		s += n;
  80122c:	8b 45 10             	mov    0x10(%ebp),%eax
  80122f:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801232:	8b 45 10             	mov    0x10(%ebp),%eax
  801235:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801238:	eb 10                	jmp    80124a <memmove+0x45>
			*--d = *--s;
  80123a:	ff 4d f8             	decl   -0x8(%ebp)
  80123d:	ff 4d fc             	decl   -0x4(%ebp)
  801240:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801243:	8a 10                	mov    (%eax),%dl
  801245:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801248:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80124a:	8b 45 10             	mov    0x10(%ebp),%eax
  80124d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801250:	89 55 10             	mov    %edx,0x10(%ebp)
  801253:	85 c0                	test   %eax,%eax
  801255:	75 e3                	jne    80123a <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801257:	eb 23                	jmp    80127c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801259:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125c:	8d 50 01             	lea    0x1(%eax),%edx
  80125f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801262:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801265:	8d 4a 01             	lea    0x1(%edx),%ecx
  801268:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80126b:	8a 12                	mov    (%edx),%dl
  80126d:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80126f:	8b 45 10             	mov    0x10(%ebp),%eax
  801272:	8d 50 ff             	lea    -0x1(%eax),%edx
  801275:	89 55 10             	mov    %edx,0x10(%ebp)
  801278:	85 c0                	test   %eax,%eax
  80127a:	75 dd                	jne    801259 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80127c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80127f:	c9                   	leave  
  801280:	c3                   	ret    

00801281 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801281:	55                   	push   %ebp
  801282:	89 e5                	mov    %esp,%ebp
  801284:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80128d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801290:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801293:	eb 2a                	jmp    8012bf <memcmp+0x3e>
		if (*s1 != *s2)
  801295:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801298:	8a 10                	mov    (%eax),%dl
  80129a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129d:	8a 00                	mov    (%eax),%al
  80129f:	38 c2                	cmp    %al,%dl
  8012a1:	74 16                	je     8012b9 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8012a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a6:	8a 00                	mov    (%eax),%al
  8012a8:	0f b6 d0             	movzbl %al,%edx
  8012ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ae:	8a 00                	mov    (%eax),%al
  8012b0:	0f b6 c0             	movzbl %al,%eax
  8012b3:	29 c2                	sub    %eax,%edx
  8012b5:	89 d0                	mov    %edx,%eax
  8012b7:	eb 18                	jmp    8012d1 <memcmp+0x50>
		s1++, s2++;
  8012b9:	ff 45 fc             	incl   -0x4(%ebp)
  8012bc:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012c5:	89 55 10             	mov    %edx,0x10(%ebp)
  8012c8:	85 c0                	test   %eax,%eax
  8012ca:	75 c9                	jne    801295 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012cc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012d1:	c9                   	leave  
  8012d2:	c3                   	ret    

008012d3 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012d3:	55                   	push   %ebp
  8012d4:	89 e5                	mov    %esp,%ebp
  8012d6:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8012dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8012df:	01 d0                	add    %edx,%eax
  8012e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012e4:	eb 15                	jmp    8012fb <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e9:	8a 00                	mov    (%eax),%al
  8012eb:	0f b6 d0             	movzbl %al,%edx
  8012ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f1:	0f b6 c0             	movzbl %al,%eax
  8012f4:	39 c2                	cmp    %eax,%edx
  8012f6:	74 0d                	je     801305 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012f8:	ff 45 08             	incl   0x8(%ebp)
  8012fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fe:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801301:	72 e3                	jb     8012e6 <memfind+0x13>
  801303:	eb 01                	jmp    801306 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801305:	90                   	nop
	return (void *) s;
  801306:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801309:	c9                   	leave  
  80130a:	c3                   	ret    

0080130b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80130b:	55                   	push   %ebp
  80130c:	89 e5                	mov    %esp,%ebp
  80130e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801311:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801318:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80131f:	eb 03                	jmp    801324 <strtol+0x19>
		s++;
  801321:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801324:	8b 45 08             	mov    0x8(%ebp),%eax
  801327:	8a 00                	mov    (%eax),%al
  801329:	3c 20                	cmp    $0x20,%al
  80132b:	74 f4                	je     801321 <strtol+0x16>
  80132d:	8b 45 08             	mov    0x8(%ebp),%eax
  801330:	8a 00                	mov    (%eax),%al
  801332:	3c 09                	cmp    $0x9,%al
  801334:	74 eb                	je     801321 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801336:	8b 45 08             	mov    0x8(%ebp),%eax
  801339:	8a 00                	mov    (%eax),%al
  80133b:	3c 2b                	cmp    $0x2b,%al
  80133d:	75 05                	jne    801344 <strtol+0x39>
		s++;
  80133f:	ff 45 08             	incl   0x8(%ebp)
  801342:	eb 13                	jmp    801357 <strtol+0x4c>
	else if (*s == '-')
  801344:	8b 45 08             	mov    0x8(%ebp),%eax
  801347:	8a 00                	mov    (%eax),%al
  801349:	3c 2d                	cmp    $0x2d,%al
  80134b:	75 0a                	jne    801357 <strtol+0x4c>
		s++, neg = 1;
  80134d:	ff 45 08             	incl   0x8(%ebp)
  801350:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801357:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80135b:	74 06                	je     801363 <strtol+0x58>
  80135d:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801361:	75 20                	jne    801383 <strtol+0x78>
  801363:	8b 45 08             	mov    0x8(%ebp),%eax
  801366:	8a 00                	mov    (%eax),%al
  801368:	3c 30                	cmp    $0x30,%al
  80136a:	75 17                	jne    801383 <strtol+0x78>
  80136c:	8b 45 08             	mov    0x8(%ebp),%eax
  80136f:	40                   	inc    %eax
  801370:	8a 00                	mov    (%eax),%al
  801372:	3c 78                	cmp    $0x78,%al
  801374:	75 0d                	jne    801383 <strtol+0x78>
		s += 2, base = 16;
  801376:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80137a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801381:	eb 28                	jmp    8013ab <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801383:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801387:	75 15                	jne    80139e <strtol+0x93>
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	8a 00                	mov    (%eax),%al
  80138e:	3c 30                	cmp    $0x30,%al
  801390:	75 0c                	jne    80139e <strtol+0x93>
		s++, base = 8;
  801392:	ff 45 08             	incl   0x8(%ebp)
  801395:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80139c:	eb 0d                	jmp    8013ab <strtol+0xa0>
	else if (base == 0)
  80139e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013a2:	75 07                	jne    8013ab <strtol+0xa0>
		base = 10;
  8013a4:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8013ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ae:	8a 00                	mov    (%eax),%al
  8013b0:	3c 2f                	cmp    $0x2f,%al
  8013b2:	7e 19                	jle    8013cd <strtol+0xc2>
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	8a 00                	mov    (%eax),%al
  8013b9:	3c 39                	cmp    $0x39,%al
  8013bb:	7f 10                	jg     8013cd <strtol+0xc2>
			dig = *s - '0';
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	8a 00                	mov    (%eax),%al
  8013c2:	0f be c0             	movsbl %al,%eax
  8013c5:	83 e8 30             	sub    $0x30,%eax
  8013c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013cb:	eb 42                	jmp    80140f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	3c 60                	cmp    $0x60,%al
  8013d4:	7e 19                	jle    8013ef <strtol+0xe4>
  8013d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d9:	8a 00                	mov    (%eax),%al
  8013db:	3c 7a                	cmp    $0x7a,%al
  8013dd:	7f 10                	jg     8013ef <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013df:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e2:	8a 00                	mov    (%eax),%al
  8013e4:	0f be c0             	movsbl %al,%eax
  8013e7:	83 e8 57             	sub    $0x57,%eax
  8013ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013ed:	eb 20                	jmp    80140f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f2:	8a 00                	mov    (%eax),%al
  8013f4:	3c 40                	cmp    $0x40,%al
  8013f6:	7e 39                	jle    801431 <strtol+0x126>
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fb:	8a 00                	mov    (%eax),%al
  8013fd:	3c 5a                	cmp    $0x5a,%al
  8013ff:	7f 30                	jg     801431 <strtol+0x126>
			dig = *s - 'A' + 10;
  801401:	8b 45 08             	mov    0x8(%ebp),%eax
  801404:	8a 00                	mov    (%eax),%al
  801406:	0f be c0             	movsbl %al,%eax
  801409:	83 e8 37             	sub    $0x37,%eax
  80140c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80140f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801412:	3b 45 10             	cmp    0x10(%ebp),%eax
  801415:	7d 19                	jge    801430 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801417:	ff 45 08             	incl   0x8(%ebp)
  80141a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80141d:	0f af 45 10          	imul   0x10(%ebp),%eax
  801421:	89 c2                	mov    %eax,%edx
  801423:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801426:	01 d0                	add    %edx,%eax
  801428:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80142b:	e9 7b ff ff ff       	jmp    8013ab <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801430:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801431:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801435:	74 08                	je     80143f <strtol+0x134>
		*endptr = (char *) s;
  801437:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143a:	8b 55 08             	mov    0x8(%ebp),%edx
  80143d:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80143f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801443:	74 07                	je     80144c <strtol+0x141>
  801445:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801448:	f7 d8                	neg    %eax
  80144a:	eb 03                	jmp    80144f <strtol+0x144>
  80144c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80144f:	c9                   	leave  
  801450:	c3                   	ret    

00801451 <ltostr>:

void
ltostr(long value, char *str)
{
  801451:	55                   	push   %ebp
  801452:	89 e5                	mov    %esp,%ebp
  801454:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801457:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80145e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801465:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801469:	79 13                	jns    80147e <ltostr+0x2d>
	{
		neg = 1;
  80146b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801472:	8b 45 0c             	mov    0xc(%ebp),%eax
  801475:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801478:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80147b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801486:	99                   	cltd   
  801487:	f7 f9                	idiv   %ecx
  801489:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80148c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80148f:	8d 50 01             	lea    0x1(%eax),%edx
  801492:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801495:	89 c2                	mov    %eax,%edx
  801497:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149a:	01 d0                	add    %edx,%eax
  80149c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80149f:	83 c2 30             	add    $0x30,%edx
  8014a2:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8014a4:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8014a7:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8014ac:	f7 e9                	imul   %ecx
  8014ae:	c1 fa 02             	sar    $0x2,%edx
  8014b1:	89 c8                	mov    %ecx,%eax
  8014b3:	c1 f8 1f             	sar    $0x1f,%eax
  8014b6:	29 c2                	sub    %eax,%edx
  8014b8:	89 d0                	mov    %edx,%eax
  8014ba:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014c1:	75 bb                	jne    80147e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014c3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014ca:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014cd:	48                   	dec    %eax
  8014ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014d1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014d5:	74 3d                	je     801514 <ltostr+0xc3>
		start = 1 ;
  8014d7:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014de:	eb 34                	jmp    801514 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e6:	01 d0                	add    %edx,%eax
  8014e8:	8a 00                	mov    (%eax),%al
  8014ea:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f3:	01 c2                	add    %eax,%edx
  8014f5:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fb:	01 c8                	add    %ecx,%eax
  8014fd:	8a 00                	mov    (%eax),%al
  8014ff:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801501:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801504:	8b 45 0c             	mov    0xc(%ebp),%eax
  801507:	01 c2                	add    %eax,%edx
  801509:	8a 45 eb             	mov    -0x15(%ebp),%al
  80150c:	88 02                	mov    %al,(%edx)
		start++ ;
  80150e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801511:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801514:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801517:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80151a:	7c c4                	jl     8014e0 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80151c:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80151f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801522:	01 d0                	add    %edx,%eax
  801524:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801527:	90                   	nop
  801528:	c9                   	leave  
  801529:	c3                   	ret    

0080152a <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80152a:	55                   	push   %ebp
  80152b:	89 e5                	mov    %esp,%ebp
  80152d:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801530:	ff 75 08             	pushl  0x8(%ebp)
  801533:	e8 c4 f9 ff ff       	call   800efc <strlen>
  801538:	83 c4 04             	add    $0x4,%esp
  80153b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80153e:	ff 75 0c             	pushl  0xc(%ebp)
  801541:	e8 b6 f9 ff ff       	call   800efc <strlen>
  801546:	83 c4 04             	add    $0x4,%esp
  801549:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80154c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801553:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155a:	eb 17                	jmp    801573 <strcconcat+0x49>
		final[s] = str1[s] ;
  80155c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155f:	8b 45 10             	mov    0x10(%ebp),%eax
  801562:	01 c2                	add    %eax,%edx
  801564:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
  80156a:	01 c8                	add    %ecx,%eax
  80156c:	8a 00                	mov    (%eax),%al
  80156e:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801570:	ff 45 fc             	incl   -0x4(%ebp)
  801573:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801576:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801579:	7c e1                	jl     80155c <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80157b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801582:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801589:	eb 1f                	jmp    8015aa <strcconcat+0x80>
		final[s++] = str2[i] ;
  80158b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80158e:	8d 50 01             	lea    0x1(%eax),%edx
  801591:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801594:	89 c2                	mov    %eax,%edx
  801596:	8b 45 10             	mov    0x10(%ebp),%eax
  801599:	01 c2                	add    %eax,%edx
  80159b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80159e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a1:	01 c8                	add    %ecx,%eax
  8015a3:	8a 00                	mov    (%eax),%al
  8015a5:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8015a7:	ff 45 f8             	incl   -0x8(%ebp)
  8015aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ad:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015b0:	7c d9                	jl     80158b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b8:	01 d0                	add    %edx,%eax
  8015ba:	c6 00 00             	movb   $0x0,(%eax)
}
  8015bd:	90                   	nop
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8015c6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8015cf:	8b 00                	mov    (%eax),%eax
  8015d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8015db:	01 d0                	add    %edx,%eax
  8015dd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015e3:	eb 0c                	jmp    8015f1 <strsplit+0x31>
			*string++ = 0;
  8015e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e8:	8d 50 01             	lea    0x1(%eax),%edx
  8015eb:	89 55 08             	mov    %edx,0x8(%ebp)
  8015ee:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	8a 00                	mov    (%eax),%al
  8015f6:	84 c0                	test   %al,%al
  8015f8:	74 18                	je     801612 <strsplit+0x52>
  8015fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fd:	8a 00                	mov    (%eax),%al
  8015ff:	0f be c0             	movsbl %al,%eax
  801602:	50                   	push   %eax
  801603:	ff 75 0c             	pushl  0xc(%ebp)
  801606:	e8 83 fa ff ff       	call   80108e <strchr>
  80160b:	83 c4 08             	add    $0x8,%esp
  80160e:	85 c0                	test   %eax,%eax
  801610:	75 d3                	jne    8015e5 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801612:	8b 45 08             	mov    0x8(%ebp),%eax
  801615:	8a 00                	mov    (%eax),%al
  801617:	84 c0                	test   %al,%al
  801619:	74 5a                	je     801675 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80161b:	8b 45 14             	mov    0x14(%ebp),%eax
  80161e:	8b 00                	mov    (%eax),%eax
  801620:	83 f8 0f             	cmp    $0xf,%eax
  801623:	75 07                	jne    80162c <strsplit+0x6c>
		{
			return 0;
  801625:	b8 00 00 00 00       	mov    $0x0,%eax
  80162a:	eb 66                	jmp    801692 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80162c:	8b 45 14             	mov    0x14(%ebp),%eax
  80162f:	8b 00                	mov    (%eax),%eax
  801631:	8d 48 01             	lea    0x1(%eax),%ecx
  801634:	8b 55 14             	mov    0x14(%ebp),%edx
  801637:	89 0a                	mov    %ecx,(%edx)
  801639:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801640:	8b 45 10             	mov    0x10(%ebp),%eax
  801643:	01 c2                	add    %eax,%edx
  801645:	8b 45 08             	mov    0x8(%ebp),%eax
  801648:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80164a:	eb 03                	jmp    80164f <strsplit+0x8f>
			string++;
  80164c:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80164f:	8b 45 08             	mov    0x8(%ebp),%eax
  801652:	8a 00                	mov    (%eax),%al
  801654:	84 c0                	test   %al,%al
  801656:	74 8b                	je     8015e3 <strsplit+0x23>
  801658:	8b 45 08             	mov    0x8(%ebp),%eax
  80165b:	8a 00                	mov    (%eax),%al
  80165d:	0f be c0             	movsbl %al,%eax
  801660:	50                   	push   %eax
  801661:	ff 75 0c             	pushl  0xc(%ebp)
  801664:	e8 25 fa ff ff       	call   80108e <strchr>
  801669:	83 c4 08             	add    $0x8,%esp
  80166c:	85 c0                	test   %eax,%eax
  80166e:	74 dc                	je     80164c <strsplit+0x8c>
			string++;
	}
  801670:	e9 6e ff ff ff       	jmp    8015e3 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801675:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801676:	8b 45 14             	mov    0x14(%ebp),%eax
  801679:	8b 00                	mov    (%eax),%eax
  80167b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801682:	8b 45 10             	mov    0x10(%ebp),%eax
  801685:	01 d0                	add    %edx,%eax
  801687:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80168d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801692:	c9                   	leave  
  801693:	c3                   	ret    

00801694 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801694:	55                   	push   %ebp
  801695:	89 e5                	mov    %esp,%ebp
  801697:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80169a:	8b 45 08             	mov    0x8(%ebp),%eax
  80169d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016a7:	eb 4a                	jmp    8016f3 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8016a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	01 c2                	add    %eax,%edx
  8016b1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b7:	01 c8                	add    %ecx,%eax
  8016b9:	8a 00                	mov    (%eax),%al
  8016bb:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c3:	01 d0                	add    %edx,%eax
  8016c5:	8a 00                	mov    (%eax),%al
  8016c7:	3c 40                	cmp    $0x40,%al
  8016c9:	7e 25                	jle    8016f0 <str2lower+0x5c>
  8016cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d1:	01 d0                	add    %edx,%eax
  8016d3:	8a 00                	mov    (%eax),%al
  8016d5:	3c 5a                	cmp    $0x5a,%al
  8016d7:	7f 17                	jg     8016f0 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016df:	01 d0                	add    %edx,%eax
  8016e1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8016e7:	01 ca                	add    %ecx,%edx
  8016e9:	8a 12                	mov    (%edx),%dl
  8016eb:	83 c2 20             	add    $0x20,%edx
  8016ee:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016f0:	ff 45 fc             	incl   -0x4(%ebp)
  8016f3:	ff 75 0c             	pushl  0xc(%ebp)
  8016f6:	e8 01 f8 ff ff       	call   800efc <strlen>
  8016fb:	83 c4 04             	add    $0x4,%esp
  8016fe:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801701:	7f a6                	jg     8016a9 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801703:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801706:	c9                   	leave  
  801707:	c3                   	ret    

00801708 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801708:	55                   	push   %ebp
  801709:	89 e5                	mov    %esp,%ebp
  80170b:	57                   	push   %edi
  80170c:	56                   	push   %esi
  80170d:	53                   	push   %ebx
  80170e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801711:	8b 45 08             	mov    0x8(%ebp),%eax
  801714:	8b 55 0c             	mov    0xc(%ebp),%edx
  801717:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80171a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80171d:	8b 7d 18             	mov    0x18(%ebp),%edi
  801720:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801723:	cd 30                	int    $0x30
  801725:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801728:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80172b:	83 c4 10             	add    $0x10,%esp
  80172e:	5b                   	pop    %ebx
  80172f:	5e                   	pop    %esi
  801730:	5f                   	pop    %edi
  801731:	5d                   	pop    %ebp
  801732:	c3                   	ret    

00801733 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801733:	55                   	push   %ebp
  801734:	89 e5                	mov    %esp,%ebp
  801736:	83 ec 04             	sub    $0x4,%esp
  801739:	8b 45 10             	mov    0x10(%ebp),%eax
  80173c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80173f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801742:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801746:	8b 45 08             	mov    0x8(%ebp),%eax
  801749:	6a 00                	push   $0x0
  80174b:	51                   	push   %ecx
  80174c:	52                   	push   %edx
  80174d:	ff 75 0c             	pushl  0xc(%ebp)
  801750:	50                   	push   %eax
  801751:	6a 00                	push   $0x0
  801753:	e8 b0 ff ff ff       	call   801708 <syscall>
  801758:	83 c4 18             	add    $0x18,%esp
}
  80175b:	90                   	nop
  80175c:	c9                   	leave  
  80175d:	c3                   	ret    

0080175e <sys_cgetc>:

int
sys_cgetc(void)
{
  80175e:	55                   	push   %ebp
  80175f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801761:	6a 00                	push   $0x0
  801763:	6a 00                	push   $0x0
  801765:	6a 00                	push   $0x0
  801767:	6a 00                	push   $0x0
  801769:	6a 00                	push   $0x0
  80176b:	6a 02                	push   $0x2
  80176d:	e8 96 ff ff ff       	call   801708 <syscall>
  801772:	83 c4 18             	add    $0x18,%esp
}
  801775:	c9                   	leave  
  801776:	c3                   	ret    

00801777 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801777:	55                   	push   %ebp
  801778:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80177a:	6a 00                	push   $0x0
  80177c:	6a 00                	push   $0x0
  80177e:	6a 00                	push   $0x0
  801780:	6a 00                	push   $0x0
  801782:	6a 00                	push   $0x0
  801784:	6a 03                	push   $0x3
  801786:	e8 7d ff ff ff       	call   801708 <syscall>
  80178b:	83 c4 18             	add    $0x18,%esp
}
  80178e:	90                   	nop
  80178f:	c9                   	leave  
  801790:	c3                   	ret    

00801791 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801791:	55                   	push   %ebp
  801792:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801794:	6a 00                	push   $0x0
  801796:	6a 00                	push   $0x0
  801798:	6a 00                	push   $0x0
  80179a:	6a 00                	push   $0x0
  80179c:	6a 00                	push   $0x0
  80179e:	6a 04                	push   $0x4
  8017a0:	e8 63 ff ff ff       	call   801708 <syscall>
  8017a5:	83 c4 18             	add    $0x18,%esp
}
  8017a8:	90                   	nop
  8017a9:	c9                   	leave  
  8017aa:	c3                   	ret    

008017ab <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017ab:	55                   	push   %ebp
  8017ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	52                   	push   %edx
  8017bb:	50                   	push   %eax
  8017bc:	6a 08                	push   $0x8
  8017be:	e8 45 ff ff ff       	call   801708 <syscall>
  8017c3:	83 c4 18             	add    $0x18,%esp
}
  8017c6:	c9                   	leave  
  8017c7:	c3                   	ret    

008017c8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017c8:	55                   	push   %ebp
  8017c9:	89 e5                	mov    %esp,%ebp
  8017cb:	56                   	push   %esi
  8017cc:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017cd:	8b 75 18             	mov    0x18(%ebp),%esi
  8017d0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017d3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dc:	56                   	push   %esi
  8017dd:	53                   	push   %ebx
  8017de:	51                   	push   %ecx
  8017df:	52                   	push   %edx
  8017e0:	50                   	push   %eax
  8017e1:	6a 09                	push   $0x9
  8017e3:	e8 20 ff ff ff       	call   801708 <syscall>
  8017e8:	83 c4 18             	add    $0x18,%esp
}
  8017eb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017ee:	5b                   	pop    %ebx
  8017ef:	5e                   	pop    %esi
  8017f0:	5d                   	pop    %ebp
  8017f1:	c3                   	ret    

008017f2 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	ff 75 08             	pushl  0x8(%ebp)
  801800:	6a 0a                	push   $0xa
  801802:	e8 01 ff ff ff       	call   801708 <syscall>
  801807:	83 c4 18             	add    $0x18,%esp
}
  80180a:	c9                   	leave  
  80180b:	c3                   	ret    

0080180c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80180c:	55                   	push   %ebp
  80180d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	ff 75 0c             	pushl  0xc(%ebp)
  801818:	ff 75 08             	pushl  0x8(%ebp)
  80181b:	6a 0b                	push   $0xb
  80181d:	e8 e6 fe ff ff       	call   801708 <syscall>
  801822:	83 c4 18             	add    $0x18,%esp
}
  801825:	c9                   	leave  
  801826:	c3                   	ret    

00801827 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801827:	55                   	push   %ebp
  801828:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 0c                	push   $0xc
  801836:	e8 cd fe ff ff       	call   801708 <syscall>
  80183b:	83 c4 18             	add    $0x18,%esp
}
  80183e:	c9                   	leave  
  80183f:	c3                   	ret    

00801840 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801840:	55                   	push   %ebp
  801841:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 0d                	push   $0xd
  80184f:	e8 b4 fe ff ff       	call   801708 <syscall>
  801854:	83 c4 18             	add    $0x18,%esp
}
  801857:	c9                   	leave  
  801858:	c3                   	ret    

00801859 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801859:	55                   	push   %ebp
  80185a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 0e                	push   $0xe
  801868:	e8 9b fe ff ff       	call   801708 <syscall>
  80186d:	83 c4 18             	add    $0x18,%esp
}
  801870:	c9                   	leave  
  801871:	c3                   	ret    

00801872 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801872:	55                   	push   %ebp
  801873:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801875:	6a 00                	push   $0x0
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 0f                	push   $0xf
  801881:	e8 82 fe ff ff       	call   801708 <syscall>
  801886:	83 c4 18             	add    $0x18,%esp
}
  801889:	c9                   	leave  
  80188a:	c3                   	ret    

0080188b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80188b:	55                   	push   %ebp
  80188c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	6a 00                	push   $0x0
  801896:	ff 75 08             	pushl  0x8(%ebp)
  801899:	6a 10                	push   $0x10
  80189b:	e8 68 fe ff ff       	call   801708 <syscall>
  8018a0:	83 c4 18             	add    $0x18,%esp
}
  8018a3:	c9                   	leave  
  8018a4:	c3                   	ret    

008018a5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018a5:	55                   	push   %ebp
  8018a6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 00                	push   $0x0
  8018b2:	6a 11                	push   $0x11
  8018b4:	e8 4f fe ff ff       	call   801708 <syscall>
  8018b9:	83 c4 18             	add    $0x18,%esp
}
  8018bc:	90                   	nop
  8018bd:	c9                   	leave  
  8018be:	c3                   	ret    

008018bf <sys_cputc>:

void
sys_cputc(const char c)
{
  8018bf:	55                   	push   %ebp
  8018c0:	89 e5                	mov    %esp,%ebp
  8018c2:	83 ec 04             	sub    $0x4,%esp
  8018c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018cb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	6a 00                	push   $0x0
  8018d5:	6a 00                	push   $0x0
  8018d7:	50                   	push   %eax
  8018d8:	6a 01                	push   $0x1
  8018da:	e8 29 fe ff ff       	call   801708 <syscall>
  8018df:	83 c4 18             	add    $0x18,%esp
}
  8018e2:	90                   	nop
  8018e3:	c9                   	leave  
  8018e4:	c3                   	ret    

008018e5 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018e5:	55                   	push   %ebp
  8018e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018e8:	6a 00                	push   $0x0
  8018ea:	6a 00                	push   $0x0
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 00                	push   $0x0
  8018f2:	6a 14                	push   $0x14
  8018f4:	e8 0f fe ff ff       	call   801708 <syscall>
  8018f9:	83 c4 18             	add    $0x18,%esp
}
  8018fc:	90                   	nop
  8018fd:	c9                   	leave  
  8018fe:	c3                   	ret    

008018ff <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018ff:	55                   	push   %ebp
  801900:	89 e5                	mov    %esp,%ebp
  801902:	83 ec 04             	sub    $0x4,%esp
  801905:	8b 45 10             	mov    0x10(%ebp),%eax
  801908:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80190b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80190e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801912:	8b 45 08             	mov    0x8(%ebp),%eax
  801915:	6a 00                	push   $0x0
  801917:	51                   	push   %ecx
  801918:	52                   	push   %edx
  801919:	ff 75 0c             	pushl  0xc(%ebp)
  80191c:	50                   	push   %eax
  80191d:	6a 15                	push   $0x15
  80191f:	e8 e4 fd ff ff       	call   801708 <syscall>
  801924:	83 c4 18             	add    $0x18,%esp
}
  801927:	c9                   	leave  
  801928:	c3                   	ret    

00801929 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801929:	55                   	push   %ebp
  80192a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80192c:	8b 55 10             	mov    0x10(%ebp),%edx
  80192f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	52                   	push   %edx
  801937:	50                   	push   %eax
  801938:	ff 75 08             	pushl  0x8(%ebp)
  80193b:	6a 16                	push   $0x16
  80193d:	e8 c6 fd ff ff       	call   801708 <syscall>
  801942:	83 c4 18             	add    $0x18,%esp
}
  801945:	c9                   	leave  
  801946:	c3                   	ret    

00801947 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801947:	55                   	push   %ebp
  801948:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80194a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80194d:	8b 45 08             	mov    0x8(%ebp),%eax
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	6a 00                	push   $0x0
  801956:	52                   	push   %edx
  801957:	50                   	push   %eax
  801958:	6a 17                	push   $0x17
  80195a:	e8 a9 fd ff ff       	call   801708 <syscall>
  80195f:	83 c4 18             	add    $0x18,%esp
}
  801962:	c9                   	leave  
  801963:	c3                   	ret    

00801964 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801964:	55                   	push   %ebp
  801965:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801967:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196a:	8b 45 08             	mov    0x8(%ebp),%eax
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	52                   	push   %edx
  801974:	50                   	push   %eax
  801975:	6a 18                	push   $0x18
  801977:	e8 8c fd ff ff       	call   801708 <syscall>
  80197c:	83 c4 18             	add    $0x18,%esp
}
  80197f:	c9                   	leave  
  801980:	c3                   	ret    

00801981 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801981:	55                   	push   %ebp
  801982:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801984:	8b 45 08             	mov    0x8(%ebp),%eax
  801987:	6a 00                	push   $0x0
  801989:	ff 75 14             	pushl  0x14(%ebp)
  80198c:	ff 75 10             	pushl  0x10(%ebp)
  80198f:	ff 75 0c             	pushl  0xc(%ebp)
  801992:	50                   	push   %eax
  801993:	6a 19                	push   $0x19
  801995:	e8 6e fd ff ff       	call   801708 <syscall>
  80199a:	83 c4 18             	add    $0x18,%esp
}
  80199d:	c9                   	leave  
  80199e:	c3                   	ret    

0080199f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80199f:	55                   	push   %ebp
  8019a0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	50                   	push   %eax
  8019ae:	6a 1a                	push   $0x1a
  8019b0:	e8 53 fd ff ff       	call   801708 <syscall>
  8019b5:	83 c4 18             	add    $0x18,%esp
}
  8019b8:	90                   	nop
  8019b9:	c9                   	leave  
  8019ba:	c3                   	ret    

008019bb <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019bb:	55                   	push   %ebp
  8019bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019be:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	50                   	push   %eax
  8019ca:	6a 1b                	push   $0x1b
  8019cc:	e8 37 fd ff ff       	call   801708 <syscall>
  8019d1:	83 c4 18             	add    $0x18,%esp
}
  8019d4:	c9                   	leave  
  8019d5:	c3                   	ret    

008019d6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019d9:	6a 00                	push   $0x0
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 05                	push   $0x5
  8019e5:	e8 1e fd ff ff       	call   801708 <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
}
  8019ed:	c9                   	leave  
  8019ee:	c3                   	ret    

008019ef <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019ef:	55                   	push   %ebp
  8019f0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019f2:	6a 00                	push   $0x0
  8019f4:	6a 00                	push   $0x0
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 06                	push   $0x6
  8019fe:	e8 05 fd ff ff       	call   801708 <syscall>
  801a03:	83 c4 18             	add    $0x18,%esp
}
  801a06:	c9                   	leave  
  801a07:	c3                   	ret    

00801a08 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a08:	55                   	push   %ebp
  801a09:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a0b:	6a 00                	push   $0x0
  801a0d:	6a 00                	push   $0x0
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 07                	push   $0x7
  801a17:	e8 ec fc ff ff       	call   801708 <syscall>
  801a1c:	83 c4 18             	add    $0x18,%esp
}
  801a1f:	c9                   	leave  
  801a20:	c3                   	ret    

00801a21 <sys_exit_env>:


void sys_exit_env(void)
{
  801a21:	55                   	push   %ebp
  801a22:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a24:	6a 00                	push   $0x0
  801a26:	6a 00                	push   $0x0
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 1c                	push   $0x1c
  801a30:	e8 d3 fc ff ff       	call   801708 <syscall>
  801a35:	83 c4 18             	add    $0x18,%esp
}
  801a38:	90                   	nop
  801a39:	c9                   	leave  
  801a3a:	c3                   	ret    

00801a3b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a3b:	55                   	push   %ebp
  801a3c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	ff 75 10             	pushl  0x10(%ebp)
  801a45:	ff 75 0c             	pushl  0xc(%ebp)
  801a48:	ff 75 08             	pushl  0x8(%ebp)
  801a4b:	6a 13                	push   $0x13
  801a4d:	e8 b6 fc ff ff       	call   801708 <syscall>
  801a52:	83 c4 18             	add    $0x18,%esp
	return ;
  801a55:	90                   	nop
}
  801a56:	c9                   	leave  
  801a57:	c3                   	ret    

00801a58 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a58:	55                   	push   %ebp
  801a59:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	6a 1e                	push   $0x1e
  801a67:	e8 9c fc ff ff       	call   801708 <syscall>
  801a6c:	83 c4 18             	add    $0x18,%esp
}
  801a6f:	c9                   	leave  
  801a70:	c3                   	ret    

00801a71 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a71:	55                   	push   %ebp
  801a72:	89 e5                	mov    %esp,%ebp
  801a74:	83 ec 04             	sub    $0x4,%esp
  801a77:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a7d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a81:	6a 00                	push   $0x0
  801a83:	6a 00                	push   $0x0
  801a85:	6a 00                	push   $0x0
  801a87:	6a 00                	push   $0x0
  801a89:	50                   	push   %eax
  801a8a:	6a 1f                	push   $0x1f
  801a8c:	e8 77 fc ff ff       	call   801708 <syscall>
  801a91:	83 c4 18             	add    $0x18,%esp
	return ;
  801a94:	90                   	nop
}
  801a95:	c9                   	leave  
  801a96:	c3                   	ret    

00801a97 <rsttst>:
void rsttst()
{
  801a97:	55                   	push   %ebp
  801a98:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	6a 00                	push   $0x0
  801aa0:	6a 00                	push   $0x0
  801aa2:	6a 00                	push   $0x0
  801aa4:	6a 21                	push   $0x21
  801aa6:	e8 5d fc ff ff       	call   801708 <syscall>
  801aab:	83 c4 18             	add    $0x18,%esp
	return ;
  801aae:	90                   	nop
}
  801aaf:	c9                   	leave  
  801ab0:	c3                   	ret    

00801ab1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ab1:	55                   	push   %ebp
  801ab2:	89 e5                	mov    %esp,%ebp
  801ab4:	83 ec 04             	sub    $0x4,%esp
  801ab7:	8b 45 14             	mov    0x14(%ebp),%eax
  801aba:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801abd:	8b 55 18             	mov    0x18(%ebp),%edx
  801ac0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ac4:	52                   	push   %edx
  801ac5:	50                   	push   %eax
  801ac6:	ff 75 10             	pushl  0x10(%ebp)
  801ac9:	ff 75 0c             	pushl  0xc(%ebp)
  801acc:	ff 75 08             	pushl  0x8(%ebp)
  801acf:	6a 20                	push   $0x20
  801ad1:	e8 32 fc ff ff       	call   801708 <syscall>
  801ad6:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad9:	90                   	nop
}
  801ada:	c9                   	leave  
  801adb:	c3                   	ret    

00801adc <chktst>:
void chktst(uint32 n)
{
  801adc:	55                   	push   %ebp
  801add:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801adf:	6a 00                	push   $0x0
  801ae1:	6a 00                	push   $0x0
  801ae3:	6a 00                	push   $0x0
  801ae5:	6a 00                	push   $0x0
  801ae7:	ff 75 08             	pushl  0x8(%ebp)
  801aea:	6a 22                	push   $0x22
  801aec:	e8 17 fc ff ff       	call   801708 <syscall>
  801af1:	83 c4 18             	add    $0x18,%esp
	return ;
  801af4:	90                   	nop
}
  801af5:	c9                   	leave  
  801af6:	c3                   	ret    

00801af7 <inctst>:

void inctst()
{
  801af7:	55                   	push   %ebp
  801af8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801afa:	6a 00                	push   $0x0
  801afc:	6a 00                	push   $0x0
  801afe:	6a 00                	push   $0x0
  801b00:	6a 00                	push   $0x0
  801b02:	6a 00                	push   $0x0
  801b04:	6a 23                	push   $0x23
  801b06:	e8 fd fb ff ff       	call   801708 <syscall>
  801b0b:	83 c4 18             	add    $0x18,%esp
	return ;
  801b0e:	90                   	nop
}
  801b0f:	c9                   	leave  
  801b10:	c3                   	ret    

00801b11 <gettst>:
uint32 gettst()
{
  801b11:	55                   	push   %ebp
  801b12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b14:	6a 00                	push   $0x0
  801b16:	6a 00                	push   $0x0
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 24                	push   $0x24
  801b20:	e8 e3 fb ff ff       	call   801708 <syscall>
  801b25:	83 c4 18             	add    $0x18,%esp
}
  801b28:	c9                   	leave  
  801b29:	c3                   	ret    

00801b2a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b2a:	55                   	push   %ebp
  801b2b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b2d:	6a 00                	push   $0x0
  801b2f:	6a 00                	push   $0x0
  801b31:	6a 00                	push   $0x0
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 25                	push   $0x25
  801b39:	e8 ca fb ff ff       	call   801708 <syscall>
  801b3e:	83 c4 18             	add    $0x18,%esp
  801b41:	a3 84 00 81 00       	mov    %eax,0x810084
	return uheapPlaceStrategy ;
  801b46:	a1 84 00 81 00       	mov    0x810084,%eax
}
  801b4b:	c9                   	leave  
  801b4c:	c3                   	ret    

00801b4d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b4d:	55                   	push   %ebp
  801b4e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b50:	8b 45 08             	mov    0x8(%ebp),%eax
  801b53:	a3 84 00 81 00       	mov    %eax,0x810084
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b58:	6a 00                	push   $0x0
  801b5a:	6a 00                	push   $0x0
  801b5c:	6a 00                	push   $0x0
  801b5e:	6a 00                	push   $0x0
  801b60:	ff 75 08             	pushl  0x8(%ebp)
  801b63:	6a 26                	push   $0x26
  801b65:	e8 9e fb ff ff       	call   801708 <syscall>
  801b6a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b6d:	90                   	nop
}
  801b6e:	c9                   	leave  
  801b6f:	c3                   	ret    

00801b70 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b70:	55                   	push   %ebp
  801b71:	89 e5                	mov    %esp,%ebp
  801b73:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b74:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b77:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b80:	6a 00                	push   $0x0
  801b82:	53                   	push   %ebx
  801b83:	51                   	push   %ecx
  801b84:	52                   	push   %edx
  801b85:	50                   	push   %eax
  801b86:	6a 27                	push   $0x27
  801b88:	e8 7b fb ff ff       	call   801708 <syscall>
  801b8d:	83 c4 18             	add    $0x18,%esp
}
  801b90:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b93:	c9                   	leave  
  801b94:	c3                   	ret    

00801b95 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b95:	55                   	push   %ebp
  801b96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9e:	6a 00                	push   $0x0
  801ba0:	6a 00                	push   $0x0
  801ba2:	6a 00                	push   $0x0
  801ba4:	52                   	push   %edx
  801ba5:	50                   	push   %eax
  801ba6:	6a 28                	push   $0x28
  801ba8:	e8 5b fb ff ff       	call   801708 <syscall>
  801bad:	83 c4 18             	add    $0x18,%esp
}
  801bb0:	c9                   	leave  
  801bb1:	c3                   	ret    

00801bb2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bb5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bb8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801bbe:	6a 00                	push   $0x0
  801bc0:	51                   	push   %ecx
  801bc1:	ff 75 10             	pushl  0x10(%ebp)
  801bc4:	52                   	push   %edx
  801bc5:	50                   	push   %eax
  801bc6:	6a 29                	push   $0x29
  801bc8:	e8 3b fb ff ff       	call   801708 <syscall>
  801bcd:	83 c4 18             	add    $0x18,%esp
}
  801bd0:	c9                   	leave  
  801bd1:	c3                   	ret    

00801bd2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bd2:	55                   	push   %ebp
  801bd3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bd5:	6a 00                	push   $0x0
  801bd7:	6a 00                	push   $0x0
  801bd9:	ff 75 10             	pushl  0x10(%ebp)
  801bdc:	ff 75 0c             	pushl  0xc(%ebp)
  801bdf:	ff 75 08             	pushl  0x8(%ebp)
  801be2:	6a 12                	push   $0x12
  801be4:	e8 1f fb ff ff       	call   801708 <syscall>
  801be9:	83 c4 18             	add    $0x18,%esp
	return ;
  801bec:	90                   	nop
}
  801bed:	c9                   	leave  
  801bee:	c3                   	ret    

00801bef <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bef:	55                   	push   %ebp
  801bf0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bf2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf5:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf8:	6a 00                	push   $0x0
  801bfa:	6a 00                	push   $0x0
  801bfc:	6a 00                	push   $0x0
  801bfe:	52                   	push   %edx
  801bff:	50                   	push   %eax
  801c00:	6a 2a                	push   $0x2a
  801c02:	e8 01 fb ff ff       	call   801708 <syscall>
  801c07:	83 c4 18             	add    $0x18,%esp
	return;
  801c0a:	90                   	nop
}
  801c0b:	c9                   	leave  
  801c0c:	c3                   	ret    

00801c0d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c0d:	55                   	push   %ebp
  801c0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c10:	6a 00                	push   $0x0
  801c12:	6a 00                	push   $0x0
  801c14:	6a 00                	push   $0x0
  801c16:	6a 00                	push   $0x0
  801c18:	6a 00                	push   $0x0
  801c1a:	6a 2b                	push   $0x2b
  801c1c:	e8 e7 fa ff ff       	call   801708 <syscall>
  801c21:	83 c4 18             	add    $0x18,%esp
}
  801c24:	c9                   	leave  
  801c25:	c3                   	ret    

00801c26 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c26:	55                   	push   %ebp
  801c27:	89 e5                	mov    %esp,%ebp
  801c29:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c2c:	83 ec 04             	sub    $0x4,%esp
  801c2f:	68 c8 27 80 00       	push   $0x8027c8
  801c34:	68 0a 01 00 00       	push   $0x10a
  801c39:	68 d8 27 80 00       	push   $0x8027d8
  801c3e:	e8 12 e9 ff ff       	call   800555 <_panic>

00801c43 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c43:	55                   	push   %ebp
  801c44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c46:	6a 00                	push   $0x0
  801c48:	6a 00                	push   $0x0
  801c4a:	6a 00                	push   $0x0
  801c4c:	ff 75 0c             	pushl  0xc(%ebp)
  801c4f:	ff 75 08             	pushl  0x8(%ebp)
  801c52:	6a 33                	push   $0x33
  801c54:	e8 af fa ff ff       	call   801708 <syscall>
  801c59:	83 c4 18             	add    $0x18,%esp
	return;
  801c5c:	90                   	nop
}
  801c5d:	c9                   	leave  
  801c5e:	c3                   	ret    

00801c5f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c5f:	55                   	push   %ebp
  801c60:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c62:	6a 00                	push   $0x0
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	ff 75 0c             	pushl  0xc(%ebp)
  801c6b:	ff 75 08             	pushl  0x8(%ebp)
  801c6e:	6a 34                	push   $0x34
  801c70:	e8 93 fa ff ff       	call   801708 <syscall>
  801c75:	83 c4 18             	add    $0x18,%esp
	return ;
  801c78:	90                   	nop
}
  801c79:	c9                   	leave  
  801c7a:	c3                   	ret    
  801c7b:	90                   	nop

00801c7c <__udivdi3>:
  801c7c:	55                   	push   %ebp
  801c7d:	57                   	push   %edi
  801c7e:	56                   	push   %esi
  801c7f:	53                   	push   %ebx
  801c80:	83 ec 1c             	sub    $0x1c,%esp
  801c83:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c87:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c8f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c93:	89 ca                	mov    %ecx,%edx
  801c95:	89 f8                	mov    %edi,%eax
  801c97:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c9b:	85 f6                	test   %esi,%esi
  801c9d:	75 2d                	jne    801ccc <__udivdi3+0x50>
  801c9f:	39 cf                	cmp    %ecx,%edi
  801ca1:	77 65                	ja     801d08 <__udivdi3+0x8c>
  801ca3:	89 fd                	mov    %edi,%ebp
  801ca5:	85 ff                	test   %edi,%edi
  801ca7:	75 0b                	jne    801cb4 <__udivdi3+0x38>
  801ca9:	b8 01 00 00 00       	mov    $0x1,%eax
  801cae:	31 d2                	xor    %edx,%edx
  801cb0:	f7 f7                	div    %edi
  801cb2:	89 c5                	mov    %eax,%ebp
  801cb4:	31 d2                	xor    %edx,%edx
  801cb6:	89 c8                	mov    %ecx,%eax
  801cb8:	f7 f5                	div    %ebp
  801cba:	89 c1                	mov    %eax,%ecx
  801cbc:	89 d8                	mov    %ebx,%eax
  801cbe:	f7 f5                	div    %ebp
  801cc0:	89 cf                	mov    %ecx,%edi
  801cc2:	89 fa                	mov    %edi,%edx
  801cc4:	83 c4 1c             	add    $0x1c,%esp
  801cc7:	5b                   	pop    %ebx
  801cc8:	5e                   	pop    %esi
  801cc9:	5f                   	pop    %edi
  801cca:	5d                   	pop    %ebp
  801ccb:	c3                   	ret    
  801ccc:	39 ce                	cmp    %ecx,%esi
  801cce:	77 28                	ja     801cf8 <__udivdi3+0x7c>
  801cd0:	0f bd fe             	bsr    %esi,%edi
  801cd3:	83 f7 1f             	xor    $0x1f,%edi
  801cd6:	75 40                	jne    801d18 <__udivdi3+0x9c>
  801cd8:	39 ce                	cmp    %ecx,%esi
  801cda:	72 0a                	jb     801ce6 <__udivdi3+0x6a>
  801cdc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ce0:	0f 87 9e 00 00 00    	ja     801d84 <__udivdi3+0x108>
  801ce6:	b8 01 00 00 00       	mov    $0x1,%eax
  801ceb:	89 fa                	mov    %edi,%edx
  801ced:	83 c4 1c             	add    $0x1c,%esp
  801cf0:	5b                   	pop    %ebx
  801cf1:	5e                   	pop    %esi
  801cf2:	5f                   	pop    %edi
  801cf3:	5d                   	pop    %ebp
  801cf4:	c3                   	ret    
  801cf5:	8d 76 00             	lea    0x0(%esi),%esi
  801cf8:	31 ff                	xor    %edi,%edi
  801cfa:	31 c0                	xor    %eax,%eax
  801cfc:	89 fa                	mov    %edi,%edx
  801cfe:	83 c4 1c             	add    $0x1c,%esp
  801d01:	5b                   	pop    %ebx
  801d02:	5e                   	pop    %esi
  801d03:	5f                   	pop    %edi
  801d04:	5d                   	pop    %ebp
  801d05:	c3                   	ret    
  801d06:	66 90                	xchg   %ax,%ax
  801d08:	89 d8                	mov    %ebx,%eax
  801d0a:	f7 f7                	div    %edi
  801d0c:	31 ff                	xor    %edi,%edi
  801d0e:	89 fa                	mov    %edi,%edx
  801d10:	83 c4 1c             	add    $0x1c,%esp
  801d13:	5b                   	pop    %ebx
  801d14:	5e                   	pop    %esi
  801d15:	5f                   	pop    %edi
  801d16:	5d                   	pop    %ebp
  801d17:	c3                   	ret    
  801d18:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d1d:	89 eb                	mov    %ebp,%ebx
  801d1f:	29 fb                	sub    %edi,%ebx
  801d21:	89 f9                	mov    %edi,%ecx
  801d23:	d3 e6                	shl    %cl,%esi
  801d25:	89 c5                	mov    %eax,%ebp
  801d27:	88 d9                	mov    %bl,%cl
  801d29:	d3 ed                	shr    %cl,%ebp
  801d2b:	89 e9                	mov    %ebp,%ecx
  801d2d:	09 f1                	or     %esi,%ecx
  801d2f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d33:	89 f9                	mov    %edi,%ecx
  801d35:	d3 e0                	shl    %cl,%eax
  801d37:	89 c5                	mov    %eax,%ebp
  801d39:	89 d6                	mov    %edx,%esi
  801d3b:	88 d9                	mov    %bl,%cl
  801d3d:	d3 ee                	shr    %cl,%esi
  801d3f:	89 f9                	mov    %edi,%ecx
  801d41:	d3 e2                	shl    %cl,%edx
  801d43:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d47:	88 d9                	mov    %bl,%cl
  801d49:	d3 e8                	shr    %cl,%eax
  801d4b:	09 c2                	or     %eax,%edx
  801d4d:	89 d0                	mov    %edx,%eax
  801d4f:	89 f2                	mov    %esi,%edx
  801d51:	f7 74 24 0c          	divl   0xc(%esp)
  801d55:	89 d6                	mov    %edx,%esi
  801d57:	89 c3                	mov    %eax,%ebx
  801d59:	f7 e5                	mul    %ebp
  801d5b:	39 d6                	cmp    %edx,%esi
  801d5d:	72 19                	jb     801d78 <__udivdi3+0xfc>
  801d5f:	74 0b                	je     801d6c <__udivdi3+0xf0>
  801d61:	89 d8                	mov    %ebx,%eax
  801d63:	31 ff                	xor    %edi,%edi
  801d65:	e9 58 ff ff ff       	jmp    801cc2 <__udivdi3+0x46>
  801d6a:	66 90                	xchg   %ax,%ax
  801d6c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d70:	89 f9                	mov    %edi,%ecx
  801d72:	d3 e2                	shl    %cl,%edx
  801d74:	39 c2                	cmp    %eax,%edx
  801d76:	73 e9                	jae    801d61 <__udivdi3+0xe5>
  801d78:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d7b:	31 ff                	xor    %edi,%edi
  801d7d:	e9 40 ff ff ff       	jmp    801cc2 <__udivdi3+0x46>
  801d82:	66 90                	xchg   %ax,%ax
  801d84:	31 c0                	xor    %eax,%eax
  801d86:	e9 37 ff ff ff       	jmp    801cc2 <__udivdi3+0x46>
  801d8b:	90                   	nop

00801d8c <__umoddi3>:
  801d8c:	55                   	push   %ebp
  801d8d:	57                   	push   %edi
  801d8e:	56                   	push   %esi
  801d8f:	53                   	push   %ebx
  801d90:	83 ec 1c             	sub    $0x1c,%esp
  801d93:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d97:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d9b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d9f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801da3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801da7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801dab:	89 f3                	mov    %esi,%ebx
  801dad:	89 fa                	mov    %edi,%edx
  801daf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801db3:	89 34 24             	mov    %esi,(%esp)
  801db6:	85 c0                	test   %eax,%eax
  801db8:	75 1a                	jne    801dd4 <__umoddi3+0x48>
  801dba:	39 f7                	cmp    %esi,%edi
  801dbc:	0f 86 a2 00 00 00    	jbe    801e64 <__umoddi3+0xd8>
  801dc2:	89 c8                	mov    %ecx,%eax
  801dc4:	89 f2                	mov    %esi,%edx
  801dc6:	f7 f7                	div    %edi
  801dc8:	89 d0                	mov    %edx,%eax
  801dca:	31 d2                	xor    %edx,%edx
  801dcc:	83 c4 1c             	add    $0x1c,%esp
  801dcf:	5b                   	pop    %ebx
  801dd0:	5e                   	pop    %esi
  801dd1:	5f                   	pop    %edi
  801dd2:	5d                   	pop    %ebp
  801dd3:	c3                   	ret    
  801dd4:	39 f0                	cmp    %esi,%eax
  801dd6:	0f 87 ac 00 00 00    	ja     801e88 <__umoddi3+0xfc>
  801ddc:	0f bd e8             	bsr    %eax,%ebp
  801ddf:	83 f5 1f             	xor    $0x1f,%ebp
  801de2:	0f 84 ac 00 00 00    	je     801e94 <__umoddi3+0x108>
  801de8:	bf 20 00 00 00       	mov    $0x20,%edi
  801ded:	29 ef                	sub    %ebp,%edi
  801def:	89 fe                	mov    %edi,%esi
  801df1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801df5:	89 e9                	mov    %ebp,%ecx
  801df7:	d3 e0                	shl    %cl,%eax
  801df9:	89 d7                	mov    %edx,%edi
  801dfb:	89 f1                	mov    %esi,%ecx
  801dfd:	d3 ef                	shr    %cl,%edi
  801dff:	09 c7                	or     %eax,%edi
  801e01:	89 e9                	mov    %ebp,%ecx
  801e03:	d3 e2                	shl    %cl,%edx
  801e05:	89 14 24             	mov    %edx,(%esp)
  801e08:	89 d8                	mov    %ebx,%eax
  801e0a:	d3 e0                	shl    %cl,%eax
  801e0c:	89 c2                	mov    %eax,%edx
  801e0e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e12:	d3 e0                	shl    %cl,%eax
  801e14:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e18:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e1c:	89 f1                	mov    %esi,%ecx
  801e1e:	d3 e8                	shr    %cl,%eax
  801e20:	09 d0                	or     %edx,%eax
  801e22:	d3 eb                	shr    %cl,%ebx
  801e24:	89 da                	mov    %ebx,%edx
  801e26:	f7 f7                	div    %edi
  801e28:	89 d3                	mov    %edx,%ebx
  801e2a:	f7 24 24             	mull   (%esp)
  801e2d:	89 c6                	mov    %eax,%esi
  801e2f:	89 d1                	mov    %edx,%ecx
  801e31:	39 d3                	cmp    %edx,%ebx
  801e33:	0f 82 87 00 00 00    	jb     801ec0 <__umoddi3+0x134>
  801e39:	0f 84 91 00 00 00    	je     801ed0 <__umoddi3+0x144>
  801e3f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e43:	29 f2                	sub    %esi,%edx
  801e45:	19 cb                	sbb    %ecx,%ebx
  801e47:	89 d8                	mov    %ebx,%eax
  801e49:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e4d:	d3 e0                	shl    %cl,%eax
  801e4f:	89 e9                	mov    %ebp,%ecx
  801e51:	d3 ea                	shr    %cl,%edx
  801e53:	09 d0                	or     %edx,%eax
  801e55:	89 e9                	mov    %ebp,%ecx
  801e57:	d3 eb                	shr    %cl,%ebx
  801e59:	89 da                	mov    %ebx,%edx
  801e5b:	83 c4 1c             	add    $0x1c,%esp
  801e5e:	5b                   	pop    %ebx
  801e5f:	5e                   	pop    %esi
  801e60:	5f                   	pop    %edi
  801e61:	5d                   	pop    %ebp
  801e62:	c3                   	ret    
  801e63:	90                   	nop
  801e64:	89 fd                	mov    %edi,%ebp
  801e66:	85 ff                	test   %edi,%edi
  801e68:	75 0b                	jne    801e75 <__umoddi3+0xe9>
  801e6a:	b8 01 00 00 00       	mov    $0x1,%eax
  801e6f:	31 d2                	xor    %edx,%edx
  801e71:	f7 f7                	div    %edi
  801e73:	89 c5                	mov    %eax,%ebp
  801e75:	89 f0                	mov    %esi,%eax
  801e77:	31 d2                	xor    %edx,%edx
  801e79:	f7 f5                	div    %ebp
  801e7b:	89 c8                	mov    %ecx,%eax
  801e7d:	f7 f5                	div    %ebp
  801e7f:	89 d0                	mov    %edx,%eax
  801e81:	e9 44 ff ff ff       	jmp    801dca <__umoddi3+0x3e>
  801e86:	66 90                	xchg   %ax,%ax
  801e88:	89 c8                	mov    %ecx,%eax
  801e8a:	89 f2                	mov    %esi,%edx
  801e8c:	83 c4 1c             	add    $0x1c,%esp
  801e8f:	5b                   	pop    %ebx
  801e90:	5e                   	pop    %esi
  801e91:	5f                   	pop    %edi
  801e92:	5d                   	pop    %ebp
  801e93:	c3                   	ret    
  801e94:	3b 04 24             	cmp    (%esp),%eax
  801e97:	72 06                	jb     801e9f <__umoddi3+0x113>
  801e99:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e9d:	77 0f                	ja     801eae <__umoddi3+0x122>
  801e9f:	89 f2                	mov    %esi,%edx
  801ea1:	29 f9                	sub    %edi,%ecx
  801ea3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ea7:	89 14 24             	mov    %edx,(%esp)
  801eaa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801eae:	8b 44 24 04          	mov    0x4(%esp),%eax
  801eb2:	8b 14 24             	mov    (%esp),%edx
  801eb5:	83 c4 1c             	add    $0x1c,%esp
  801eb8:	5b                   	pop    %ebx
  801eb9:	5e                   	pop    %esi
  801eba:	5f                   	pop    %edi
  801ebb:	5d                   	pop    %ebp
  801ebc:	c3                   	ret    
  801ebd:	8d 76 00             	lea    0x0(%esi),%esi
  801ec0:	2b 04 24             	sub    (%esp),%eax
  801ec3:	19 fa                	sbb    %edi,%edx
  801ec5:	89 d1                	mov    %edx,%ecx
  801ec7:	89 c6                	mov    %eax,%esi
  801ec9:	e9 71 ff ff ff       	jmp    801e3f <__umoddi3+0xb3>
  801ece:	66 90                	xchg   %ax,%ax
  801ed0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ed4:	72 ea                	jb     801ec0 <__umoddi3+0x134>
  801ed6:	89 d9                	mov    %ebx,%ecx
  801ed8:	e9 62 ff ff ff       	jmp    801e3f <__umoddi3+0xb3>
