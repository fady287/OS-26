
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
  80005d:	e8 0f 1b 00 00       	call   801b71 <sys_check_LRU_lists>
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
  80007d:	e8 d4 04 00 00       	call   800556 <_panic>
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
  800155:	e8 17 1a 00 00       	call   801b71 <sys_check_LRU_lists>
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
  80017c:	e8 d5 03 00 00       	call   800556 <_panic>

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
  80021d:	e8 4f 19 00 00       	call   801b71 <sys_check_LRU_lists>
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
  800244:	e8 0d 03 00 00       	call   800556 <_panic>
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
  8002b1:	e8 bb 18 00 00       	call   801b71 <sys_check_LRU_lists>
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
  8002db:	e8 76 02 00 00       	call   800556 <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~Congratulations... test PAGE replacement [LRU Alg. on the 2nd chance list] is completed successfully\n");
  8002e0:	83 ec 08             	sub    $0x8,%esp
  8002e3:	68 84 20 80 00       	push   $0x802084
  8002e8:	6a 0a                	push   $0xa
  8002ea:	e8 62 05 00 00       	call   800851 <cprintf_colored>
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
  800301:	e8 ea 16 00 00       	call   8019f0 <sys_getenvindex>
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800309:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80030c:	89 d0                	mov    %edx,%eax
  80030e:	c1 e0 03             	shl    $0x3,%eax
  800311:	01 d0                	add    %edx,%eax
  800313:	c1 e0 07             	shl    $0x7,%eax
  800316:	01 d0                	add    %edx,%eax
  800318:	c1 e0 02             	shl    $0x2,%eax
  80031b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800320:	a3 40 30 80 00       	mov    %eax,0x803040

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800325:	a1 40 30 80 00       	mov    0x803040,%eax
  80032a:	8a 40 18             	mov    0x18(%eax),%al
  80032d:	84 c0                	test   %al,%al
  80032f:	74 0d                	je     80033e <libmain+0x49>
		binaryname = myEnv->prog_name;
  800331:	a1 40 30 80 00       	mov    0x803040,%eax
  800336:	83 c0 18             	add    $0x18,%eax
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
  800366:	0f 84 b8 01 00 00    	je     800524 <libmain+0x22f>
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
  8003aa:	e8 41 18 00 00       	call   801bf0 <sys_utilities>
  8003af:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003b2:	e8 c1 13 00 00       	call   801778 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003b7:	83 ec 0c             	sub    $0xc,%esp
  8003ba:	68 04 21 80 00       	push   $0x802104
  8003bf:	e8 60 04 00 00       	call   800824 <cprintf>
  8003c4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003c7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003ca:	85 c0                	test   %eax,%eax
  8003cc:	74 58                	je     800426 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ce:	e8 3b 18 00 00       	call   801c0e <sys_get_optimal_num_faults>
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
  800409:	e8 e2 17 00 00       	call   801bf0 <sys_utilities>
  80040e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	ff 75 dc             	pushl  -0x24(%ebp)
  800417:	68 2c 21 80 00       	push   $0x80212c
  80041c:	e8 03 04 00 00       	call   800824 <cprintf>
  800421:	83 c4 10             	add    $0x10,%esp
  800424:	eb 59                	jmp    80047f <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800426:	a1 40 30 80 00       	mov    0x803040,%eax
  80042b:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800431:	a1 40 30 80 00       	mov    0x803040,%eax
  800436:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80043c:	83 ec 04             	sub    $0x4,%esp
  80043f:	52                   	push   %edx
  800440:	50                   	push   %eax
  800441:	68 50 21 80 00       	push   $0x802150
  800446:	e8 d9 03 00 00       	call   800824 <cprintf>
  80044b:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80044e:	a1 40 30 80 00       	mov    0x803040,%eax
  800453:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800459:	a1 40 30 80 00       	mov    0x803040,%eax
  80045e:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800464:	a1 40 30 80 00       	mov    0x803040,%eax
  800469:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80046f:	51                   	push   %ecx
  800470:	52                   	push   %edx
  800471:	50                   	push   %eax
  800472:	68 78 21 80 00       	push   $0x802178
  800477:	e8 a8 03 00 00       	call   800824 <cprintf>
  80047c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80047f:	a1 40 30 80 00       	mov    0x803040,%eax
  800484:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80048a:	83 ec 08             	sub    $0x8,%esp
  80048d:	50                   	push   %eax
  80048e:	68 d0 21 80 00       	push   $0x8021d0
  800493:	e8 8c 03 00 00       	call   800824 <cprintf>
  800498:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80049b:	83 ec 0c             	sub    $0xc,%esp
  80049e:	68 e4 21 80 00       	push   $0x8021e4
  8004a3:	e8 7c 03 00 00       	call   800824 <cprintf>
  8004a8:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ab:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004b2:	eb 29                	jmp    8004dd <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004b4:	a1 40 30 80 00       	mov    0x803040,%eax
  8004b9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004bc:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004c2:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8004c6:	83 ec 04             	sub    $0x4,%esp
  8004c9:	50                   	push   %eax
  8004ca:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004cd:	68 fb 21 80 00       	push   $0x8021fb
  8004d2:	e8 4d 03 00 00       	call   800824 <cprintf>
  8004d7:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004da:	ff 45 e4             	incl   -0x1c(%ebp)
  8004dd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004e1:	7e d1                	jle    8004b4 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004e3:	83 ec 0c             	sub    $0xc,%esp
  8004e6:	68 0a 22 80 00       	push   $0x80220a
  8004eb:	e8 34 03 00 00       	call   800824 <cprintf>
  8004f0:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004f3:	a1 40 30 80 00       	mov    0x803040,%eax
  8004f8:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004fe:	83 ec 08             	sub    $0x8,%esp
  800501:	50                   	push   %eax
  800502:	68 0e 22 80 00       	push   $0x80220e
  800507:	e8 18 03 00 00       	call   800824 <cprintf>
  80050c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80050f:	83 ec 0c             	sub    $0xc,%esp
  800512:	68 04 21 80 00       	push   $0x802104
  800517:	e8 08 03 00 00       	call   800824 <cprintf>
  80051c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80051f:	e8 6e 12 00 00       	call   801792 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800524:	e8 1f 00 00 00       	call   800548 <exit>
}
  800529:	90                   	nop
  80052a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80052d:	5b                   	pop    %ebx
  80052e:	5e                   	pop    %esi
  80052f:	5f                   	pop    %edi
  800530:	5d                   	pop    %ebp
  800531:	c3                   	ret    

00800532 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800532:	55                   	push   %ebp
  800533:	89 e5                	mov    %esp,%ebp
  800535:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800538:	83 ec 0c             	sub    $0xc,%esp
  80053b:	6a 00                	push   $0x0
  80053d:	e8 7a 14 00 00       	call   8019bc <sys_destroy_env>
  800542:	83 c4 10             	add    $0x10,%esp
}
  800545:	90                   	nop
  800546:	c9                   	leave  
  800547:	c3                   	ret    

00800548 <exit>:

void
exit(void)
{
  800548:	55                   	push   %ebp
  800549:	89 e5                	mov    %esp,%ebp
  80054b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80054e:	e8 cf 14 00 00       	call   801a22 <sys_exit_env>
}
  800553:	90                   	nop
  800554:	c9                   	leave  
  800555:	c3                   	ret    

00800556 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800556:	55                   	push   %ebp
  800557:	89 e5                	mov    %esp,%ebp
  800559:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80055c:	8d 45 10             	lea    0x10(%ebp),%eax
  80055f:	83 c0 04             	add    $0x4,%eax
  800562:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800565:	a1 c8 01 a1 00       	mov    0xa101c8,%eax
  80056a:	85 c0                	test   %eax,%eax
  80056c:	74 16                	je     800584 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80056e:	a1 c8 01 a1 00       	mov    0xa101c8,%eax
  800573:	83 ec 08             	sub    $0x8,%esp
  800576:	50                   	push   %eax
  800577:	68 f0 22 80 00       	push   $0x8022f0
  80057c:	e8 a3 02 00 00       	call   800824 <cprintf>
  800581:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800584:	a1 3c 30 80 00       	mov    0x80303c,%eax
  800589:	83 ec 0c             	sub    $0xc,%esp
  80058c:	ff 75 0c             	pushl  0xc(%ebp)
  80058f:	ff 75 08             	pushl  0x8(%ebp)
  800592:	50                   	push   %eax
  800593:	68 f8 22 80 00       	push   $0x8022f8
  800598:	6a 74                	push   $0x74
  80059a:	e8 b2 02 00 00       	call   800851 <cprintf_colored>
  80059f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8005a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8005a5:	83 ec 08             	sub    $0x8,%esp
  8005a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8005ab:	50                   	push   %eax
  8005ac:	e8 04 02 00 00       	call   8007b5 <vcprintf>
  8005b1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005b4:	83 ec 08             	sub    $0x8,%esp
  8005b7:	6a 00                	push   $0x0
  8005b9:	68 20 23 80 00       	push   $0x802320
  8005be:	e8 f2 01 00 00       	call   8007b5 <vcprintf>
  8005c3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005c6:	e8 7d ff ff ff       	call   800548 <exit>

	// should not return here
	while (1) ;
  8005cb:	eb fe                	jmp    8005cb <_panic+0x75>

008005cd <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005cd:	55                   	push   %ebp
  8005ce:	89 e5                	mov    %esp,%ebp
  8005d0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005d3:	a1 40 30 80 00       	mov    0x803040,%eax
  8005d8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e1:	39 c2                	cmp    %eax,%edx
  8005e3:	74 14                	je     8005f9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005e5:	83 ec 04             	sub    $0x4,%esp
  8005e8:	68 24 23 80 00       	push   $0x802324
  8005ed:	6a 26                	push   $0x26
  8005ef:	68 70 23 80 00       	push   $0x802370
  8005f4:	e8 5d ff ff ff       	call   800556 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005f9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800600:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800607:	e9 c5 00 00 00       	jmp    8006d1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80060c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800616:	8b 45 08             	mov    0x8(%ebp),%eax
  800619:	01 d0                	add    %edx,%eax
  80061b:	8b 00                	mov    (%eax),%eax
  80061d:	85 c0                	test   %eax,%eax
  80061f:	75 08                	jne    800629 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800621:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800624:	e9 a5 00 00 00       	jmp    8006ce <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800629:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800630:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800637:	eb 69                	jmp    8006a2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800639:	a1 40 30 80 00       	mov    0x803040,%eax
  80063e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800644:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800647:	89 d0                	mov    %edx,%eax
  800649:	01 c0                	add    %eax,%eax
  80064b:	01 d0                	add    %edx,%eax
  80064d:	c1 e0 03             	shl    $0x3,%eax
  800650:	01 c8                	add    %ecx,%eax
  800652:	8a 40 04             	mov    0x4(%eax),%al
  800655:	84 c0                	test   %al,%al
  800657:	75 46                	jne    80069f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800659:	a1 40 30 80 00       	mov    0x803040,%eax
  80065e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800664:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800667:	89 d0                	mov    %edx,%eax
  800669:	01 c0                	add    %eax,%eax
  80066b:	01 d0                	add    %edx,%eax
  80066d:	c1 e0 03             	shl    $0x3,%eax
  800670:	01 c8                	add    %ecx,%eax
  800672:	8b 00                	mov    (%eax),%eax
  800674:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800677:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80067a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80067f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800681:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800684:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80068b:	8b 45 08             	mov    0x8(%ebp),%eax
  80068e:	01 c8                	add    %ecx,%eax
  800690:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800692:	39 c2                	cmp    %eax,%edx
  800694:	75 09                	jne    80069f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800696:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80069d:	eb 15                	jmp    8006b4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80069f:	ff 45 e8             	incl   -0x18(%ebp)
  8006a2:	a1 40 30 80 00       	mov    0x803040,%eax
  8006a7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006ad:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006b0:	39 c2                	cmp    %eax,%edx
  8006b2:	77 85                	ja     800639 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006b4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006b8:	75 14                	jne    8006ce <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006ba:	83 ec 04             	sub    $0x4,%esp
  8006bd:	68 7c 23 80 00       	push   $0x80237c
  8006c2:	6a 3a                	push   $0x3a
  8006c4:	68 70 23 80 00       	push   $0x802370
  8006c9:	e8 88 fe ff ff       	call   800556 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006ce:	ff 45 f0             	incl   -0x10(%ebp)
  8006d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006d7:	0f 8c 2f ff ff ff    	jl     80060c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006dd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006e4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006eb:	eb 26                	jmp    800713 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006ed:	a1 40 30 80 00       	mov    0x803040,%eax
  8006f2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006f8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006fb:	89 d0                	mov    %edx,%eax
  8006fd:	01 c0                	add    %eax,%eax
  8006ff:	01 d0                	add    %edx,%eax
  800701:	c1 e0 03             	shl    $0x3,%eax
  800704:	01 c8                	add    %ecx,%eax
  800706:	8a 40 04             	mov    0x4(%eax),%al
  800709:	3c 01                	cmp    $0x1,%al
  80070b:	75 03                	jne    800710 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80070d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800710:	ff 45 e0             	incl   -0x20(%ebp)
  800713:	a1 40 30 80 00       	mov    0x803040,%eax
  800718:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80071e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800721:	39 c2                	cmp    %eax,%edx
  800723:	77 c8                	ja     8006ed <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800725:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800728:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80072b:	74 14                	je     800741 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80072d:	83 ec 04             	sub    $0x4,%esp
  800730:	68 d0 23 80 00       	push   $0x8023d0
  800735:	6a 44                	push   $0x44
  800737:	68 70 23 80 00       	push   $0x802370
  80073c:	e8 15 fe ff ff       	call   800556 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800741:	90                   	nop
  800742:	c9                   	leave  
  800743:	c3                   	ret    

00800744 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800744:	55                   	push   %ebp
  800745:	89 e5                	mov    %esp,%ebp
  800747:	53                   	push   %ebx
  800748:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80074b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074e:	8b 00                	mov    (%eax),%eax
  800750:	8d 48 01             	lea    0x1(%eax),%ecx
  800753:	8b 55 0c             	mov    0xc(%ebp),%edx
  800756:	89 0a                	mov    %ecx,(%edx)
  800758:	8b 55 08             	mov    0x8(%ebp),%edx
  80075b:	88 d1                	mov    %dl,%cl
  80075d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800760:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800764:	8b 45 0c             	mov    0xc(%ebp),%eax
  800767:	8b 00                	mov    (%eax),%eax
  800769:	3d ff 00 00 00       	cmp    $0xff,%eax
  80076e:	75 30                	jne    8007a0 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800770:	8b 15 cc 01 a1 00    	mov    0xa101cc,%edx
  800776:	a0 60 30 80 00       	mov    0x803060,%al
  80077b:	0f b6 c0             	movzbl %al,%eax
  80077e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800781:	8b 09                	mov    (%ecx),%ecx
  800783:	89 cb                	mov    %ecx,%ebx
  800785:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800788:	83 c1 08             	add    $0x8,%ecx
  80078b:	52                   	push   %edx
  80078c:	50                   	push   %eax
  80078d:	53                   	push   %ebx
  80078e:	51                   	push   %ecx
  80078f:	e8 a0 0f 00 00       	call   801734 <sys_cputs>
  800794:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800797:	8b 45 0c             	mov    0xc(%ebp),%eax
  80079a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8007a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007a3:	8b 40 04             	mov    0x4(%eax),%eax
  8007a6:	8d 50 01             	lea    0x1(%eax),%edx
  8007a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ac:	89 50 04             	mov    %edx,0x4(%eax)
}
  8007af:	90                   	nop
  8007b0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007b3:	c9                   	leave  
  8007b4:	c3                   	ret    

008007b5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007b5:	55                   	push   %ebp
  8007b6:	89 e5                	mov    %esp,%ebp
  8007b8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007be:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007c5:	00 00 00 
	b.cnt = 0;
  8007c8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007cf:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007d2:	ff 75 0c             	pushl  0xc(%ebp)
  8007d5:	ff 75 08             	pushl  0x8(%ebp)
  8007d8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007de:	50                   	push   %eax
  8007df:	68 44 07 80 00       	push   $0x800744
  8007e4:	e8 5a 02 00 00       	call   800a43 <vprintfmt>
  8007e9:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007ec:	8b 15 cc 01 a1 00    	mov    0xa101cc,%edx
  8007f2:	a0 60 30 80 00       	mov    0x803060,%al
  8007f7:	0f b6 c0             	movzbl %al,%eax
  8007fa:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800800:	52                   	push   %edx
  800801:	50                   	push   %eax
  800802:	51                   	push   %ecx
  800803:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800809:	83 c0 08             	add    $0x8,%eax
  80080c:	50                   	push   %eax
  80080d:	e8 22 0f 00 00       	call   801734 <sys_cputs>
  800812:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800815:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
	return b.cnt;
  80081c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800822:	c9                   	leave  
  800823:	c3                   	ret    

00800824 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800824:	55                   	push   %ebp
  800825:	89 e5                	mov    %esp,%ebp
  800827:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80082a:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	va_start(ap, fmt);
  800831:	8d 45 0c             	lea    0xc(%ebp),%eax
  800834:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	ff 75 f4             	pushl  -0xc(%ebp)
  800840:	50                   	push   %eax
  800841:	e8 6f ff ff ff       	call   8007b5 <vcprintf>
  800846:	83 c4 10             	add    $0x10,%esp
  800849:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80084c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80084f:	c9                   	leave  
  800850:	c3                   	ret    

00800851 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800851:	55                   	push   %ebp
  800852:	89 e5                	mov    %esp,%ebp
  800854:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800857:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	curTextClr = (textClr << 8) ; //set text color by the given value
  80085e:	8b 45 08             	mov    0x8(%ebp),%eax
  800861:	c1 e0 08             	shl    $0x8,%eax
  800864:	a3 cc 01 a1 00       	mov    %eax,0xa101cc
	va_start(ap, fmt);
  800869:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086c:	83 c0 04             	add    $0x4,%eax
  80086f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800872:	8b 45 0c             	mov    0xc(%ebp),%eax
  800875:	83 ec 08             	sub    $0x8,%esp
  800878:	ff 75 f4             	pushl  -0xc(%ebp)
  80087b:	50                   	push   %eax
  80087c:	e8 34 ff ff ff       	call   8007b5 <vcprintf>
  800881:	83 c4 10             	add    $0x10,%esp
  800884:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800887:	c7 05 cc 01 a1 00 00 	movl   $0x700,0xa101cc
  80088e:	07 00 00 

	return cnt;
  800891:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800894:	c9                   	leave  
  800895:	c3                   	ret    

00800896 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800896:	55                   	push   %ebp
  800897:	89 e5                	mov    %esp,%ebp
  800899:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80089c:	e8 d7 0e 00 00       	call   801778 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008a1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8008a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008aa:	83 ec 08             	sub    $0x8,%esp
  8008ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b0:	50                   	push   %eax
  8008b1:	e8 ff fe ff ff       	call   8007b5 <vcprintf>
  8008b6:	83 c4 10             	add    $0x10,%esp
  8008b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008bc:	e8 d1 0e 00 00       	call   801792 <sys_unlock_cons>
	return cnt;
  8008c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008c4:	c9                   	leave  
  8008c5:	c3                   	ret    

008008c6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008c6:	55                   	push   %ebp
  8008c7:	89 e5                	mov    %esp,%ebp
  8008c9:	53                   	push   %ebx
  8008ca:	83 ec 14             	sub    $0x14,%esp
  8008cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8008d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008d9:	8b 45 18             	mov    0x18(%ebp),%eax
  8008dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8008e1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008e4:	77 55                	ja     80093b <printnum+0x75>
  8008e6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008e9:	72 05                	jb     8008f0 <printnum+0x2a>
  8008eb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008ee:	77 4b                	ja     80093b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008f0:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008f3:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008f6:	8b 45 18             	mov    0x18(%ebp),%eax
  8008f9:	ba 00 00 00 00       	mov    $0x0,%edx
  8008fe:	52                   	push   %edx
  8008ff:	50                   	push   %eax
  800900:	ff 75 f4             	pushl  -0xc(%ebp)
  800903:	ff 75 f0             	pushl  -0x10(%ebp)
  800906:	e8 71 13 00 00       	call   801c7c <__udivdi3>
  80090b:	83 c4 10             	add    $0x10,%esp
  80090e:	83 ec 04             	sub    $0x4,%esp
  800911:	ff 75 20             	pushl  0x20(%ebp)
  800914:	53                   	push   %ebx
  800915:	ff 75 18             	pushl  0x18(%ebp)
  800918:	52                   	push   %edx
  800919:	50                   	push   %eax
  80091a:	ff 75 0c             	pushl  0xc(%ebp)
  80091d:	ff 75 08             	pushl  0x8(%ebp)
  800920:	e8 a1 ff ff ff       	call   8008c6 <printnum>
  800925:	83 c4 20             	add    $0x20,%esp
  800928:	eb 1a                	jmp    800944 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80092a:	83 ec 08             	sub    $0x8,%esp
  80092d:	ff 75 0c             	pushl  0xc(%ebp)
  800930:	ff 75 20             	pushl  0x20(%ebp)
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	ff d0                	call   *%eax
  800938:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80093b:	ff 4d 1c             	decl   0x1c(%ebp)
  80093e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800942:	7f e6                	jg     80092a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800944:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800947:	bb 00 00 00 00       	mov    $0x0,%ebx
  80094c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80094f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800952:	53                   	push   %ebx
  800953:	51                   	push   %ecx
  800954:	52                   	push   %edx
  800955:	50                   	push   %eax
  800956:	e8 31 14 00 00       	call   801d8c <__umoddi3>
  80095b:	83 c4 10             	add    $0x10,%esp
  80095e:	05 34 26 80 00       	add    $0x802634,%eax
  800963:	8a 00                	mov    (%eax),%al
  800965:	0f be c0             	movsbl %al,%eax
  800968:	83 ec 08             	sub    $0x8,%esp
  80096b:	ff 75 0c             	pushl  0xc(%ebp)
  80096e:	50                   	push   %eax
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	ff d0                	call   *%eax
  800974:	83 c4 10             	add    $0x10,%esp
}
  800977:	90                   	nop
  800978:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80097b:	c9                   	leave  
  80097c:	c3                   	ret    

0080097d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80097d:	55                   	push   %ebp
  80097e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800980:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800984:	7e 1c                	jle    8009a2 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800986:	8b 45 08             	mov    0x8(%ebp),%eax
  800989:	8b 00                	mov    (%eax),%eax
  80098b:	8d 50 08             	lea    0x8(%eax),%edx
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	89 10                	mov    %edx,(%eax)
  800993:	8b 45 08             	mov    0x8(%ebp),%eax
  800996:	8b 00                	mov    (%eax),%eax
  800998:	83 e8 08             	sub    $0x8,%eax
  80099b:	8b 50 04             	mov    0x4(%eax),%edx
  80099e:	8b 00                	mov    (%eax),%eax
  8009a0:	eb 40                	jmp    8009e2 <getuint+0x65>
	else if (lflag)
  8009a2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a6:	74 1e                	je     8009c6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8009a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ab:	8b 00                	mov    (%eax),%eax
  8009ad:	8d 50 04             	lea    0x4(%eax),%edx
  8009b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b3:	89 10                	mov    %edx,(%eax)
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	8b 00                	mov    (%eax),%eax
  8009ba:	83 e8 04             	sub    $0x4,%eax
  8009bd:	8b 00                	mov    (%eax),%eax
  8009bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8009c4:	eb 1c                	jmp    8009e2 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c9:	8b 00                	mov    (%eax),%eax
  8009cb:	8d 50 04             	lea    0x4(%eax),%edx
  8009ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d1:	89 10                	mov    %edx,(%eax)
  8009d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d6:	8b 00                	mov    (%eax),%eax
  8009d8:	83 e8 04             	sub    $0x4,%eax
  8009db:	8b 00                	mov    (%eax),%eax
  8009dd:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009e2:	5d                   	pop    %ebp
  8009e3:	c3                   	ret    

008009e4 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009e4:	55                   	push   %ebp
  8009e5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009e7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009eb:	7e 1c                	jle    800a09 <getint+0x25>
		return va_arg(*ap, long long);
  8009ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f0:	8b 00                	mov    (%eax),%eax
  8009f2:	8d 50 08             	lea    0x8(%eax),%edx
  8009f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f8:	89 10                	mov    %edx,(%eax)
  8009fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fd:	8b 00                	mov    (%eax),%eax
  8009ff:	83 e8 08             	sub    $0x8,%eax
  800a02:	8b 50 04             	mov    0x4(%eax),%edx
  800a05:	8b 00                	mov    (%eax),%eax
  800a07:	eb 38                	jmp    800a41 <getint+0x5d>
	else if (lflag)
  800a09:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a0d:	74 1a                	je     800a29 <getint+0x45>
		return va_arg(*ap, long);
  800a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a12:	8b 00                	mov    (%eax),%eax
  800a14:	8d 50 04             	lea    0x4(%eax),%edx
  800a17:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1a:	89 10                	mov    %edx,(%eax)
  800a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1f:	8b 00                	mov    (%eax),%eax
  800a21:	83 e8 04             	sub    $0x4,%eax
  800a24:	8b 00                	mov    (%eax),%eax
  800a26:	99                   	cltd   
  800a27:	eb 18                	jmp    800a41 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a29:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2c:	8b 00                	mov    (%eax),%eax
  800a2e:	8d 50 04             	lea    0x4(%eax),%edx
  800a31:	8b 45 08             	mov    0x8(%ebp),%eax
  800a34:	89 10                	mov    %edx,(%eax)
  800a36:	8b 45 08             	mov    0x8(%ebp),%eax
  800a39:	8b 00                	mov    (%eax),%eax
  800a3b:	83 e8 04             	sub    $0x4,%eax
  800a3e:	8b 00                	mov    (%eax),%eax
  800a40:	99                   	cltd   
}
  800a41:	5d                   	pop    %ebp
  800a42:	c3                   	ret    

00800a43 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a43:	55                   	push   %ebp
  800a44:	89 e5                	mov    %esp,%ebp
  800a46:	56                   	push   %esi
  800a47:	53                   	push   %ebx
  800a48:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a4b:	eb 17                	jmp    800a64 <vprintfmt+0x21>
			if (ch == '\0')
  800a4d:	85 db                	test   %ebx,%ebx
  800a4f:	0f 84 c1 03 00 00    	je     800e16 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a55:	83 ec 08             	sub    $0x8,%esp
  800a58:	ff 75 0c             	pushl  0xc(%ebp)
  800a5b:	53                   	push   %ebx
  800a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5f:	ff d0                	call   *%eax
  800a61:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a64:	8b 45 10             	mov    0x10(%ebp),%eax
  800a67:	8d 50 01             	lea    0x1(%eax),%edx
  800a6a:	89 55 10             	mov    %edx,0x10(%ebp)
  800a6d:	8a 00                	mov    (%eax),%al
  800a6f:	0f b6 d8             	movzbl %al,%ebx
  800a72:	83 fb 25             	cmp    $0x25,%ebx
  800a75:	75 d6                	jne    800a4d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a77:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a7b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a82:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a89:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a90:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a97:	8b 45 10             	mov    0x10(%ebp),%eax
  800a9a:	8d 50 01             	lea    0x1(%eax),%edx
  800a9d:	89 55 10             	mov    %edx,0x10(%ebp)
  800aa0:	8a 00                	mov    (%eax),%al
  800aa2:	0f b6 d8             	movzbl %al,%ebx
  800aa5:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800aa8:	83 f8 5b             	cmp    $0x5b,%eax
  800aab:	0f 87 3d 03 00 00    	ja     800dee <vprintfmt+0x3ab>
  800ab1:	8b 04 85 58 26 80 00 	mov    0x802658(,%eax,4),%eax
  800ab8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800aba:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800abe:	eb d7                	jmp    800a97 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ac0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ac4:	eb d1                	jmp    800a97 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ac6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800acd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ad0:	89 d0                	mov    %edx,%eax
  800ad2:	c1 e0 02             	shl    $0x2,%eax
  800ad5:	01 d0                	add    %edx,%eax
  800ad7:	01 c0                	add    %eax,%eax
  800ad9:	01 d8                	add    %ebx,%eax
  800adb:	83 e8 30             	sub    $0x30,%eax
  800ade:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ae1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae4:	8a 00                	mov    (%eax),%al
  800ae6:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ae9:	83 fb 2f             	cmp    $0x2f,%ebx
  800aec:	7e 3e                	jle    800b2c <vprintfmt+0xe9>
  800aee:	83 fb 39             	cmp    $0x39,%ebx
  800af1:	7f 39                	jg     800b2c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800af3:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800af6:	eb d5                	jmp    800acd <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800af8:	8b 45 14             	mov    0x14(%ebp),%eax
  800afb:	83 c0 04             	add    $0x4,%eax
  800afe:	89 45 14             	mov    %eax,0x14(%ebp)
  800b01:	8b 45 14             	mov    0x14(%ebp),%eax
  800b04:	83 e8 04             	sub    $0x4,%eax
  800b07:	8b 00                	mov    (%eax),%eax
  800b09:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b0c:	eb 1f                	jmp    800b2d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b0e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b12:	79 83                	jns    800a97 <vprintfmt+0x54>
				width = 0;
  800b14:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b1b:	e9 77 ff ff ff       	jmp    800a97 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b20:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b27:	e9 6b ff ff ff       	jmp    800a97 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b2c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b2d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b31:	0f 89 60 ff ff ff    	jns    800a97 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b3a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b3d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b44:	e9 4e ff ff ff       	jmp    800a97 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b49:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b4c:	e9 46 ff ff ff       	jmp    800a97 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b51:	8b 45 14             	mov    0x14(%ebp),%eax
  800b54:	83 c0 04             	add    $0x4,%eax
  800b57:	89 45 14             	mov    %eax,0x14(%ebp)
  800b5a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b5d:	83 e8 04             	sub    $0x4,%eax
  800b60:	8b 00                	mov    (%eax),%eax
  800b62:	83 ec 08             	sub    $0x8,%esp
  800b65:	ff 75 0c             	pushl  0xc(%ebp)
  800b68:	50                   	push   %eax
  800b69:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6c:	ff d0                	call   *%eax
  800b6e:	83 c4 10             	add    $0x10,%esp
			break;
  800b71:	e9 9b 02 00 00       	jmp    800e11 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b76:	8b 45 14             	mov    0x14(%ebp),%eax
  800b79:	83 c0 04             	add    $0x4,%eax
  800b7c:	89 45 14             	mov    %eax,0x14(%ebp)
  800b7f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b82:	83 e8 04             	sub    $0x4,%eax
  800b85:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b87:	85 db                	test   %ebx,%ebx
  800b89:	79 02                	jns    800b8d <vprintfmt+0x14a>
				err = -err;
  800b8b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b8d:	83 fb 64             	cmp    $0x64,%ebx
  800b90:	7f 0b                	jg     800b9d <vprintfmt+0x15a>
  800b92:	8b 34 9d a0 24 80 00 	mov    0x8024a0(,%ebx,4),%esi
  800b99:	85 f6                	test   %esi,%esi
  800b9b:	75 19                	jne    800bb6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b9d:	53                   	push   %ebx
  800b9e:	68 45 26 80 00       	push   $0x802645
  800ba3:	ff 75 0c             	pushl  0xc(%ebp)
  800ba6:	ff 75 08             	pushl  0x8(%ebp)
  800ba9:	e8 70 02 00 00       	call   800e1e <printfmt>
  800bae:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800bb1:	e9 5b 02 00 00       	jmp    800e11 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800bb6:	56                   	push   %esi
  800bb7:	68 4e 26 80 00       	push   $0x80264e
  800bbc:	ff 75 0c             	pushl  0xc(%ebp)
  800bbf:	ff 75 08             	pushl  0x8(%ebp)
  800bc2:	e8 57 02 00 00       	call   800e1e <printfmt>
  800bc7:	83 c4 10             	add    $0x10,%esp
			break;
  800bca:	e9 42 02 00 00       	jmp    800e11 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bcf:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd2:	83 c0 04             	add    $0x4,%eax
  800bd5:	89 45 14             	mov    %eax,0x14(%ebp)
  800bd8:	8b 45 14             	mov    0x14(%ebp),%eax
  800bdb:	83 e8 04             	sub    $0x4,%eax
  800bde:	8b 30                	mov    (%eax),%esi
  800be0:	85 f6                	test   %esi,%esi
  800be2:	75 05                	jne    800be9 <vprintfmt+0x1a6>
				p = "(null)";
  800be4:	be 51 26 80 00       	mov    $0x802651,%esi
			if (width > 0 && padc != '-')
  800be9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bed:	7e 6d                	jle    800c5c <vprintfmt+0x219>
  800bef:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bf3:	74 67                	je     800c5c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bf5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bf8:	83 ec 08             	sub    $0x8,%esp
  800bfb:	50                   	push   %eax
  800bfc:	56                   	push   %esi
  800bfd:	e8 1e 03 00 00       	call   800f20 <strnlen>
  800c02:	83 c4 10             	add    $0x10,%esp
  800c05:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c08:	eb 16                	jmp    800c20 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c0a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c0e:	83 ec 08             	sub    $0x8,%esp
  800c11:	ff 75 0c             	pushl  0xc(%ebp)
  800c14:	50                   	push   %eax
  800c15:	8b 45 08             	mov    0x8(%ebp),%eax
  800c18:	ff d0                	call   *%eax
  800c1a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c1d:	ff 4d e4             	decl   -0x1c(%ebp)
  800c20:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c24:	7f e4                	jg     800c0a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c26:	eb 34                	jmp    800c5c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c28:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c2c:	74 1c                	je     800c4a <vprintfmt+0x207>
  800c2e:	83 fb 1f             	cmp    $0x1f,%ebx
  800c31:	7e 05                	jle    800c38 <vprintfmt+0x1f5>
  800c33:	83 fb 7e             	cmp    $0x7e,%ebx
  800c36:	7e 12                	jle    800c4a <vprintfmt+0x207>
					putch('?', putdat);
  800c38:	83 ec 08             	sub    $0x8,%esp
  800c3b:	ff 75 0c             	pushl  0xc(%ebp)
  800c3e:	6a 3f                	push   $0x3f
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	ff d0                	call   *%eax
  800c45:	83 c4 10             	add    $0x10,%esp
  800c48:	eb 0f                	jmp    800c59 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c4a:	83 ec 08             	sub    $0x8,%esp
  800c4d:	ff 75 0c             	pushl  0xc(%ebp)
  800c50:	53                   	push   %ebx
  800c51:	8b 45 08             	mov    0x8(%ebp),%eax
  800c54:	ff d0                	call   *%eax
  800c56:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c59:	ff 4d e4             	decl   -0x1c(%ebp)
  800c5c:	89 f0                	mov    %esi,%eax
  800c5e:	8d 70 01             	lea    0x1(%eax),%esi
  800c61:	8a 00                	mov    (%eax),%al
  800c63:	0f be d8             	movsbl %al,%ebx
  800c66:	85 db                	test   %ebx,%ebx
  800c68:	74 24                	je     800c8e <vprintfmt+0x24b>
  800c6a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c6e:	78 b8                	js     800c28 <vprintfmt+0x1e5>
  800c70:	ff 4d e0             	decl   -0x20(%ebp)
  800c73:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c77:	79 af                	jns    800c28 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c79:	eb 13                	jmp    800c8e <vprintfmt+0x24b>
				putch(' ', putdat);
  800c7b:	83 ec 08             	sub    $0x8,%esp
  800c7e:	ff 75 0c             	pushl  0xc(%ebp)
  800c81:	6a 20                	push   $0x20
  800c83:	8b 45 08             	mov    0x8(%ebp),%eax
  800c86:	ff d0                	call   *%eax
  800c88:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c8b:	ff 4d e4             	decl   -0x1c(%ebp)
  800c8e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c92:	7f e7                	jg     800c7b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c94:	e9 78 01 00 00       	jmp    800e11 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c99:	83 ec 08             	sub    $0x8,%esp
  800c9c:	ff 75 e8             	pushl  -0x18(%ebp)
  800c9f:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca2:	50                   	push   %eax
  800ca3:	e8 3c fd ff ff       	call   8009e4 <getint>
  800ca8:	83 c4 10             	add    $0x10,%esp
  800cab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800cb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cb4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb7:	85 d2                	test   %edx,%edx
  800cb9:	79 23                	jns    800cde <vprintfmt+0x29b>
				putch('-', putdat);
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 0c             	pushl  0xc(%ebp)
  800cc1:	6a 2d                	push   $0x2d
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	ff d0                	call   *%eax
  800cc8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ccb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd1:	f7 d8                	neg    %eax
  800cd3:	83 d2 00             	adc    $0x0,%edx
  800cd6:	f7 da                	neg    %edx
  800cd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cdb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cde:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ce5:	e9 bc 00 00 00       	jmp    800da6 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cea:	83 ec 08             	sub    $0x8,%esp
  800ced:	ff 75 e8             	pushl  -0x18(%ebp)
  800cf0:	8d 45 14             	lea    0x14(%ebp),%eax
  800cf3:	50                   	push   %eax
  800cf4:	e8 84 fc ff ff       	call   80097d <getuint>
  800cf9:	83 c4 10             	add    $0x10,%esp
  800cfc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cff:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d02:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d09:	e9 98 00 00 00       	jmp    800da6 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d0e:	83 ec 08             	sub    $0x8,%esp
  800d11:	ff 75 0c             	pushl  0xc(%ebp)
  800d14:	6a 58                	push   $0x58
  800d16:	8b 45 08             	mov    0x8(%ebp),%eax
  800d19:	ff d0                	call   *%eax
  800d1b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d1e:	83 ec 08             	sub    $0x8,%esp
  800d21:	ff 75 0c             	pushl  0xc(%ebp)
  800d24:	6a 58                	push   $0x58
  800d26:	8b 45 08             	mov    0x8(%ebp),%eax
  800d29:	ff d0                	call   *%eax
  800d2b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d2e:	83 ec 08             	sub    $0x8,%esp
  800d31:	ff 75 0c             	pushl  0xc(%ebp)
  800d34:	6a 58                	push   $0x58
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	ff d0                	call   *%eax
  800d3b:	83 c4 10             	add    $0x10,%esp
			break;
  800d3e:	e9 ce 00 00 00       	jmp    800e11 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d43:	83 ec 08             	sub    $0x8,%esp
  800d46:	ff 75 0c             	pushl  0xc(%ebp)
  800d49:	6a 30                	push   $0x30
  800d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4e:	ff d0                	call   *%eax
  800d50:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d53:	83 ec 08             	sub    $0x8,%esp
  800d56:	ff 75 0c             	pushl  0xc(%ebp)
  800d59:	6a 78                	push   $0x78
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	ff d0                	call   *%eax
  800d60:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d63:	8b 45 14             	mov    0x14(%ebp),%eax
  800d66:	83 c0 04             	add    $0x4,%eax
  800d69:	89 45 14             	mov    %eax,0x14(%ebp)
  800d6c:	8b 45 14             	mov    0x14(%ebp),%eax
  800d6f:	83 e8 04             	sub    $0x4,%eax
  800d72:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d77:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d7e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d85:	eb 1f                	jmp    800da6 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d87:	83 ec 08             	sub    $0x8,%esp
  800d8a:	ff 75 e8             	pushl  -0x18(%ebp)
  800d8d:	8d 45 14             	lea    0x14(%ebp),%eax
  800d90:	50                   	push   %eax
  800d91:	e8 e7 fb ff ff       	call   80097d <getuint>
  800d96:	83 c4 10             	add    $0x10,%esp
  800d99:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d9c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d9f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800da6:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800daa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800dad:	83 ec 04             	sub    $0x4,%esp
  800db0:	52                   	push   %edx
  800db1:	ff 75 e4             	pushl  -0x1c(%ebp)
  800db4:	50                   	push   %eax
  800db5:	ff 75 f4             	pushl  -0xc(%ebp)
  800db8:	ff 75 f0             	pushl  -0x10(%ebp)
  800dbb:	ff 75 0c             	pushl  0xc(%ebp)
  800dbe:	ff 75 08             	pushl  0x8(%ebp)
  800dc1:	e8 00 fb ff ff       	call   8008c6 <printnum>
  800dc6:	83 c4 20             	add    $0x20,%esp
			break;
  800dc9:	eb 46                	jmp    800e11 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800dcb:	83 ec 08             	sub    $0x8,%esp
  800dce:	ff 75 0c             	pushl  0xc(%ebp)
  800dd1:	53                   	push   %ebx
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	ff d0                	call   *%eax
  800dd7:	83 c4 10             	add    $0x10,%esp
			break;
  800dda:	eb 35                	jmp    800e11 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ddc:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
			break;
  800de3:	eb 2c                	jmp    800e11 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800de5:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
			break;
  800dec:	eb 23                	jmp    800e11 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800dee:	83 ec 08             	sub    $0x8,%esp
  800df1:	ff 75 0c             	pushl  0xc(%ebp)
  800df4:	6a 25                	push   $0x25
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	ff d0                	call   *%eax
  800dfb:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dfe:	ff 4d 10             	decl   0x10(%ebp)
  800e01:	eb 03                	jmp    800e06 <vprintfmt+0x3c3>
  800e03:	ff 4d 10             	decl   0x10(%ebp)
  800e06:	8b 45 10             	mov    0x10(%ebp),%eax
  800e09:	48                   	dec    %eax
  800e0a:	8a 00                	mov    (%eax),%al
  800e0c:	3c 25                	cmp    $0x25,%al
  800e0e:	75 f3                	jne    800e03 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e10:	90                   	nop
		}
	}
  800e11:	e9 35 fc ff ff       	jmp    800a4b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e16:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e17:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e1a:	5b                   	pop    %ebx
  800e1b:	5e                   	pop    %esi
  800e1c:	5d                   	pop    %ebp
  800e1d:	c3                   	ret    

00800e1e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e1e:	55                   	push   %ebp
  800e1f:	89 e5                	mov    %esp,%ebp
  800e21:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e24:	8d 45 10             	lea    0x10(%ebp),%eax
  800e27:	83 c0 04             	add    $0x4,%eax
  800e2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e2d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e30:	ff 75 f4             	pushl  -0xc(%ebp)
  800e33:	50                   	push   %eax
  800e34:	ff 75 0c             	pushl  0xc(%ebp)
  800e37:	ff 75 08             	pushl  0x8(%ebp)
  800e3a:	e8 04 fc ff ff       	call   800a43 <vprintfmt>
  800e3f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e42:	90                   	nop
  800e43:	c9                   	leave  
  800e44:	c3                   	ret    

00800e45 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e45:	55                   	push   %ebp
  800e46:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4b:	8b 40 08             	mov    0x8(%eax),%eax
  800e4e:	8d 50 01             	lea    0x1(%eax),%edx
  800e51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e54:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5a:	8b 10                	mov    (%eax),%edx
  800e5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5f:	8b 40 04             	mov    0x4(%eax),%eax
  800e62:	39 c2                	cmp    %eax,%edx
  800e64:	73 12                	jae    800e78 <sprintputch+0x33>
		*b->buf++ = ch;
  800e66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e69:	8b 00                	mov    (%eax),%eax
  800e6b:	8d 48 01             	lea    0x1(%eax),%ecx
  800e6e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e71:	89 0a                	mov    %ecx,(%edx)
  800e73:	8b 55 08             	mov    0x8(%ebp),%edx
  800e76:	88 10                	mov    %dl,(%eax)
}
  800e78:	90                   	nop
  800e79:	5d                   	pop    %ebp
  800e7a:	c3                   	ret    

00800e7b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e7b:	55                   	push   %ebp
  800e7c:	89 e5                	mov    %esp,%ebp
  800e7e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	01 d0                	add    %edx,%eax
  800e92:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e95:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e9c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ea0:	74 06                	je     800ea8 <vsnprintf+0x2d>
  800ea2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ea6:	7f 07                	jg     800eaf <vsnprintf+0x34>
		return -E_INVAL;
  800ea8:	b8 03 00 00 00       	mov    $0x3,%eax
  800ead:	eb 20                	jmp    800ecf <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800eaf:	ff 75 14             	pushl  0x14(%ebp)
  800eb2:	ff 75 10             	pushl  0x10(%ebp)
  800eb5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800eb8:	50                   	push   %eax
  800eb9:	68 45 0e 80 00       	push   $0x800e45
  800ebe:	e8 80 fb ff ff       	call   800a43 <vprintfmt>
  800ec3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ec6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ec9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ecc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ecf:	c9                   	leave  
  800ed0:	c3                   	ret    

00800ed1 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ed1:	55                   	push   %ebp
  800ed2:	89 e5                	mov    %esp,%ebp
  800ed4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ed7:	8d 45 10             	lea    0x10(%ebp),%eax
  800eda:	83 c0 04             	add    $0x4,%eax
  800edd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ee0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ee6:	50                   	push   %eax
  800ee7:	ff 75 0c             	pushl  0xc(%ebp)
  800eea:	ff 75 08             	pushl  0x8(%ebp)
  800eed:	e8 89 ff ff ff       	call   800e7b <vsnprintf>
  800ef2:	83 c4 10             	add    $0x10,%esp
  800ef5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ef8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800efb:	c9                   	leave  
  800efc:	c3                   	ret    

00800efd <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800efd:	55                   	push   %ebp
  800efe:	89 e5                	mov    %esp,%ebp
  800f00:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f0a:	eb 06                	jmp    800f12 <strlen+0x15>
		n++;
  800f0c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f0f:	ff 45 08             	incl   0x8(%ebp)
  800f12:	8b 45 08             	mov    0x8(%ebp),%eax
  800f15:	8a 00                	mov    (%eax),%al
  800f17:	84 c0                	test   %al,%al
  800f19:	75 f1                	jne    800f0c <strlen+0xf>
		n++;
	return n;
  800f1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f1e:	c9                   	leave  
  800f1f:	c3                   	ret    

00800f20 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f20:	55                   	push   %ebp
  800f21:	89 e5                	mov    %esp,%ebp
  800f23:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f26:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f2d:	eb 09                	jmp    800f38 <strnlen+0x18>
		n++;
  800f2f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f32:	ff 45 08             	incl   0x8(%ebp)
  800f35:	ff 4d 0c             	decl   0xc(%ebp)
  800f38:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f3c:	74 09                	je     800f47 <strnlen+0x27>
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	8a 00                	mov    (%eax),%al
  800f43:	84 c0                	test   %al,%al
  800f45:	75 e8                	jne    800f2f <strnlen+0xf>
		n++;
	return n;
  800f47:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f4a:	c9                   	leave  
  800f4b:	c3                   	ret    

00800f4c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f4c:	55                   	push   %ebp
  800f4d:	89 e5                	mov    %esp,%ebp
  800f4f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f52:	8b 45 08             	mov    0x8(%ebp),%eax
  800f55:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f58:	90                   	nop
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	8d 50 01             	lea    0x1(%eax),%edx
  800f5f:	89 55 08             	mov    %edx,0x8(%ebp)
  800f62:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f65:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f68:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f6b:	8a 12                	mov    (%edx),%dl
  800f6d:	88 10                	mov    %dl,(%eax)
  800f6f:	8a 00                	mov    (%eax),%al
  800f71:	84 c0                	test   %al,%al
  800f73:	75 e4                	jne    800f59 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f75:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f78:	c9                   	leave  
  800f79:	c3                   	ret    

00800f7a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f7a:	55                   	push   %ebp
  800f7b:	89 e5                	mov    %esp,%ebp
  800f7d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f80:	8b 45 08             	mov    0x8(%ebp),%eax
  800f83:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f86:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f8d:	eb 1f                	jmp    800fae <strncpy+0x34>
		*dst++ = *src;
  800f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f92:	8d 50 01             	lea    0x1(%eax),%edx
  800f95:	89 55 08             	mov    %edx,0x8(%ebp)
  800f98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f9b:	8a 12                	mov    (%edx),%dl
  800f9d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa2:	8a 00                	mov    (%eax),%al
  800fa4:	84 c0                	test   %al,%al
  800fa6:	74 03                	je     800fab <strncpy+0x31>
			src++;
  800fa8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800fab:	ff 45 fc             	incl   -0x4(%ebp)
  800fae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb1:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fb4:	72 d9                	jb     800f8f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fb6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fb9:	c9                   	leave  
  800fba:	c3                   	ret    

00800fbb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fbb:	55                   	push   %ebp
  800fbc:	89 e5                	mov    %esp,%ebp
  800fbe:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fc7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcb:	74 30                	je     800ffd <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fcd:	eb 16                	jmp    800fe5 <strlcpy+0x2a>
			*dst++ = *src++;
  800fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd2:	8d 50 01             	lea    0x1(%eax),%edx
  800fd5:	89 55 08             	mov    %edx,0x8(%ebp)
  800fd8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fdb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fde:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fe1:	8a 12                	mov    (%edx),%dl
  800fe3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fe5:	ff 4d 10             	decl   0x10(%ebp)
  800fe8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fec:	74 09                	je     800ff7 <strlcpy+0x3c>
  800fee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff1:	8a 00                	mov    (%eax),%al
  800ff3:	84 c0                	test   %al,%al
  800ff5:	75 d8                	jne    800fcf <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ffd:	8b 55 08             	mov    0x8(%ebp),%edx
  801000:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801003:	29 c2                	sub    %eax,%edx
  801005:	89 d0                	mov    %edx,%eax
}
  801007:	c9                   	leave  
  801008:	c3                   	ret    

00801009 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801009:	55                   	push   %ebp
  80100a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80100c:	eb 06                	jmp    801014 <strcmp+0xb>
		p++, q++;
  80100e:	ff 45 08             	incl   0x8(%ebp)
  801011:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801014:	8b 45 08             	mov    0x8(%ebp),%eax
  801017:	8a 00                	mov    (%eax),%al
  801019:	84 c0                	test   %al,%al
  80101b:	74 0e                	je     80102b <strcmp+0x22>
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
  801020:	8a 10                	mov    (%eax),%dl
  801022:	8b 45 0c             	mov    0xc(%ebp),%eax
  801025:	8a 00                	mov    (%eax),%al
  801027:	38 c2                	cmp    %al,%dl
  801029:	74 e3                	je     80100e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80102b:	8b 45 08             	mov    0x8(%ebp),%eax
  80102e:	8a 00                	mov    (%eax),%al
  801030:	0f b6 d0             	movzbl %al,%edx
  801033:	8b 45 0c             	mov    0xc(%ebp),%eax
  801036:	8a 00                	mov    (%eax),%al
  801038:	0f b6 c0             	movzbl %al,%eax
  80103b:	29 c2                	sub    %eax,%edx
  80103d:	89 d0                	mov    %edx,%eax
}
  80103f:	5d                   	pop    %ebp
  801040:	c3                   	ret    

00801041 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801041:	55                   	push   %ebp
  801042:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801044:	eb 09                	jmp    80104f <strncmp+0xe>
		n--, p++, q++;
  801046:	ff 4d 10             	decl   0x10(%ebp)
  801049:	ff 45 08             	incl   0x8(%ebp)
  80104c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80104f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801053:	74 17                	je     80106c <strncmp+0x2b>
  801055:	8b 45 08             	mov    0x8(%ebp),%eax
  801058:	8a 00                	mov    (%eax),%al
  80105a:	84 c0                	test   %al,%al
  80105c:	74 0e                	je     80106c <strncmp+0x2b>
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
  801061:	8a 10                	mov    (%eax),%dl
  801063:	8b 45 0c             	mov    0xc(%ebp),%eax
  801066:	8a 00                	mov    (%eax),%al
  801068:	38 c2                	cmp    %al,%dl
  80106a:	74 da                	je     801046 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80106c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801070:	75 07                	jne    801079 <strncmp+0x38>
		return 0;
  801072:	b8 00 00 00 00       	mov    $0x0,%eax
  801077:	eb 14                	jmp    80108d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801079:	8b 45 08             	mov    0x8(%ebp),%eax
  80107c:	8a 00                	mov    (%eax),%al
  80107e:	0f b6 d0             	movzbl %al,%edx
  801081:	8b 45 0c             	mov    0xc(%ebp),%eax
  801084:	8a 00                	mov    (%eax),%al
  801086:	0f b6 c0             	movzbl %al,%eax
  801089:	29 c2                	sub    %eax,%edx
  80108b:	89 d0                	mov    %edx,%eax
}
  80108d:	5d                   	pop    %ebp
  80108e:	c3                   	ret    

0080108f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80108f:	55                   	push   %ebp
  801090:	89 e5                	mov    %esp,%ebp
  801092:	83 ec 04             	sub    $0x4,%esp
  801095:	8b 45 0c             	mov    0xc(%ebp),%eax
  801098:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80109b:	eb 12                	jmp    8010af <strchr+0x20>
		if (*s == c)
  80109d:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a0:	8a 00                	mov    (%eax),%al
  8010a2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010a5:	75 05                	jne    8010ac <strchr+0x1d>
			return (char *) s;
  8010a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010aa:	eb 11                	jmp    8010bd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8010ac:	ff 45 08             	incl   0x8(%ebp)
  8010af:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b2:	8a 00                	mov    (%eax),%al
  8010b4:	84 c0                	test   %al,%al
  8010b6:	75 e5                	jne    80109d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010b8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010bd:	c9                   	leave  
  8010be:	c3                   	ret    

008010bf <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010bf:	55                   	push   %ebp
  8010c0:	89 e5                	mov    %esp,%ebp
  8010c2:	83 ec 04             	sub    $0x4,%esp
  8010c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010cb:	eb 0d                	jmp    8010da <strfind+0x1b>
		if (*s == c)
  8010cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d0:	8a 00                	mov    (%eax),%al
  8010d2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010d5:	74 0e                	je     8010e5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010d7:	ff 45 08             	incl   0x8(%ebp)
  8010da:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dd:	8a 00                	mov    (%eax),%al
  8010df:	84 c0                	test   %al,%al
  8010e1:	75 ea                	jne    8010cd <strfind+0xe>
  8010e3:	eb 01                	jmp    8010e6 <strfind+0x27>
		if (*s == c)
			break;
  8010e5:	90                   	nop
	return (char *) s;
  8010e6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e9:	c9                   	leave  
  8010ea:	c3                   	ret    

008010eb <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010eb:	55                   	push   %ebp
  8010ec:	89 e5                	mov    %esp,%ebp
  8010ee:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010f7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010fb:	76 63                	jbe    801160 <memset+0x75>
		uint64 data_block = c;
  8010fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801100:	99                   	cltd   
  801101:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801104:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801107:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801111:	c1 e0 08             	shl    $0x8,%eax
  801114:	09 45 f0             	or     %eax,-0x10(%ebp)
  801117:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80111a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801120:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801124:	c1 e0 10             	shl    $0x10,%eax
  801127:	09 45 f0             	or     %eax,-0x10(%ebp)
  80112a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80112d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801130:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801133:	89 c2                	mov    %eax,%edx
  801135:	b8 00 00 00 00       	mov    $0x0,%eax
  80113a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80113d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801140:	eb 18                	jmp    80115a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801142:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801145:	8d 41 08             	lea    0x8(%ecx),%eax
  801148:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80114b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801151:	89 01                	mov    %eax,(%ecx)
  801153:	89 51 04             	mov    %edx,0x4(%ecx)
  801156:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80115a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80115e:	77 e2                	ja     801142 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801160:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801164:	74 23                	je     801189 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801166:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801169:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80116c:	eb 0e                	jmp    80117c <memset+0x91>
			*p8++ = (uint8)c;
  80116e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801171:	8d 50 01             	lea    0x1(%eax),%edx
  801174:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801177:	8b 55 0c             	mov    0xc(%ebp),%edx
  80117a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80117c:	8b 45 10             	mov    0x10(%ebp),%eax
  80117f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801182:	89 55 10             	mov    %edx,0x10(%ebp)
  801185:	85 c0                	test   %eax,%eax
  801187:	75 e5                	jne    80116e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80118c:	c9                   	leave  
  80118d:	c3                   	ret    

0080118e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80118e:	55                   	push   %ebp
  80118f:	89 e5                	mov    %esp,%ebp
  801191:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801194:	8b 45 0c             	mov    0xc(%ebp),%eax
  801197:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80119a:	8b 45 08             	mov    0x8(%ebp),%eax
  80119d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8011a0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011a4:	76 24                	jbe    8011ca <memcpy+0x3c>
		while(n >= 8){
  8011a6:	eb 1c                	jmp    8011c4 <memcpy+0x36>
			*d64 = *s64;
  8011a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ab:	8b 50 04             	mov    0x4(%eax),%edx
  8011ae:	8b 00                	mov    (%eax),%eax
  8011b0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011b3:	89 01                	mov    %eax,(%ecx)
  8011b5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011b8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011bc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011c0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011c4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011c8:	77 de                	ja     8011a8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011ca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ce:	74 31                	je     801201 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011d3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011dc:	eb 16                	jmp    8011f4 <memcpy+0x66>
			*d8++ = *s8++;
  8011de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011e1:	8d 50 01             	lea    0x1(%eax),%edx
  8011e4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011ea:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011ed:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011f0:	8a 12                	mov    (%edx),%dl
  8011f2:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8011fd:	85 c0                	test   %eax,%eax
  8011ff:	75 dd                	jne    8011de <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801204:	c9                   	leave  
  801205:	c3                   	ret    

00801206 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801206:	55                   	push   %ebp
  801207:	89 e5                	mov    %esp,%ebp
  801209:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80120c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801212:	8b 45 08             	mov    0x8(%ebp),%eax
  801215:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801218:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80121b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80121e:	73 50                	jae    801270 <memmove+0x6a>
  801220:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801223:	8b 45 10             	mov    0x10(%ebp),%eax
  801226:	01 d0                	add    %edx,%eax
  801228:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80122b:	76 43                	jbe    801270 <memmove+0x6a>
		s += n;
  80122d:	8b 45 10             	mov    0x10(%ebp),%eax
  801230:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801233:	8b 45 10             	mov    0x10(%ebp),%eax
  801236:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801239:	eb 10                	jmp    80124b <memmove+0x45>
			*--d = *--s;
  80123b:	ff 4d f8             	decl   -0x8(%ebp)
  80123e:	ff 4d fc             	decl   -0x4(%ebp)
  801241:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801244:	8a 10                	mov    (%eax),%dl
  801246:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801249:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80124b:	8b 45 10             	mov    0x10(%ebp),%eax
  80124e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801251:	89 55 10             	mov    %edx,0x10(%ebp)
  801254:	85 c0                	test   %eax,%eax
  801256:	75 e3                	jne    80123b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801258:	eb 23                	jmp    80127d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80125a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125d:	8d 50 01             	lea    0x1(%eax),%edx
  801260:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801263:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801266:	8d 4a 01             	lea    0x1(%edx),%ecx
  801269:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80126c:	8a 12                	mov    (%edx),%dl
  80126e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801270:	8b 45 10             	mov    0x10(%ebp),%eax
  801273:	8d 50 ff             	lea    -0x1(%eax),%edx
  801276:	89 55 10             	mov    %edx,0x10(%ebp)
  801279:	85 c0                	test   %eax,%eax
  80127b:	75 dd                	jne    80125a <memmove+0x54>
			*d++ = *s++;

	return dst;
  80127d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801280:	c9                   	leave  
  801281:	c3                   	ret    

00801282 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801282:	55                   	push   %ebp
  801283:	89 e5                	mov    %esp,%ebp
  801285:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801288:	8b 45 08             	mov    0x8(%ebp),%eax
  80128b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80128e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801291:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801294:	eb 2a                	jmp    8012c0 <memcmp+0x3e>
		if (*s1 != *s2)
  801296:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801299:	8a 10                	mov    (%eax),%dl
  80129b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129e:	8a 00                	mov    (%eax),%al
  8012a0:	38 c2                	cmp    %al,%dl
  8012a2:	74 16                	je     8012ba <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8012a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a7:	8a 00                	mov    (%eax),%al
  8012a9:	0f b6 d0             	movzbl %al,%edx
  8012ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012af:	8a 00                	mov    (%eax),%al
  8012b1:	0f b6 c0             	movzbl %al,%eax
  8012b4:	29 c2                	sub    %eax,%edx
  8012b6:	89 d0                	mov    %edx,%eax
  8012b8:	eb 18                	jmp    8012d2 <memcmp+0x50>
		s1++, s2++;
  8012ba:	ff 45 fc             	incl   -0x4(%ebp)
  8012bd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012c6:	89 55 10             	mov    %edx,0x10(%ebp)
  8012c9:	85 c0                	test   %eax,%eax
  8012cb:	75 c9                	jne    801296 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012cd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012d2:	c9                   	leave  
  8012d3:	c3                   	ret    

008012d4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012d4:	55                   	push   %ebp
  8012d5:	89 e5                	mov    %esp,%ebp
  8012d7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012da:	8b 55 08             	mov    0x8(%ebp),%edx
  8012dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8012e0:	01 d0                	add    %edx,%eax
  8012e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012e5:	eb 15                	jmp    8012fc <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ea:	8a 00                	mov    (%eax),%al
  8012ec:	0f b6 d0             	movzbl %al,%edx
  8012ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f2:	0f b6 c0             	movzbl %al,%eax
  8012f5:	39 c2                	cmp    %eax,%edx
  8012f7:	74 0d                	je     801306 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012f9:	ff 45 08             	incl   0x8(%ebp)
  8012fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801302:	72 e3                	jb     8012e7 <memfind+0x13>
  801304:	eb 01                	jmp    801307 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801306:	90                   	nop
	return (void *) s;
  801307:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80130a:	c9                   	leave  
  80130b:	c3                   	ret    

0080130c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80130c:	55                   	push   %ebp
  80130d:	89 e5                	mov    %esp,%ebp
  80130f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801312:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801319:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801320:	eb 03                	jmp    801325 <strtol+0x19>
		s++;
  801322:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801325:	8b 45 08             	mov    0x8(%ebp),%eax
  801328:	8a 00                	mov    (%eax),%al
  80132a:	3c 20                	cmp    $0x20,%al
  80132c:	74 f4                	je     801322 <strtol+0x16>
  80132e:	8b 45 08             	mov    0x8(%ebp),%eax
  801331:	8a 00                	mov    (%eax),%al
  801333:	3c 09                	cmp    $0x9,%al
  801335:	74 eb                	je     801322 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801337:	8b 45 08             	mov    0x8(%ebp),%eax
  80133a:	8a 00                	mov    (%eax),%al
  80133c:	3c 2b                	cmp    $0x2b,%al
  80133e:	75 05                	jne    801345 <strtol+0x39>
		s++;
  801340:	ff 45 08             	incl   0x8(%ebp)
  801343:	eb 13                	jmp    801358 <strtol+0x4c>
	else if (*s == '-')
  801345:	8b 45 08             	mov    0x8(%ebp),%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	3c 2d                	cmp    $0x2d,%al
  80134c:	75 0a                	jne    801358 <strtol+0x4c>
		s++, neg = 1;
  80134e:	ff 45 08             	incl   0x8(%ebp)
  801351:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801358:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80135c:	74 06                	je     801364 <strtol+0x58>
  80135e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801362:	75 20                	jne    801384 <strtol+0x78>
  801364:	8b 45 08             	mov    0x8(%ebp),%eax
  801367:	8a 00                	mov    (%eax),%al
  801369:	3c 30                	cmp    $0x30,%al
  80136b:	75 17                	jne    801384 <strtol+0x78>
  80136d:	8b 45 08             	mov    0x8(%ebp),%eax
  801370:	40                   	inc    %eax
  801371:	8a 00                	mov    (%eax),%al
  801373:	3c 78                	cmp    $0x78,%al
  801375:	75 0d                	jne    801384 <strtol+0x78>
		s += 2, base = 16;
  801377:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80137b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801382:	eb 28                	jmp    8013ac <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801384:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801388:	75 15                	jne    80139f <strtol+0x93>
  80138a:	8b 45 08             	mov    0x8(%ebp),%eax
  80138d:	8a 00                	mov    (%eax),%al
  80138f:	3c 30                	cmp    $0x30,%al
  801391:	75 0c                	jne    80139f <strtol+0x93>
		s++, base = 8;
  801393:	ff 45 08             	incl   0x8(%ebp)
  801396:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80139d:	eb 0d                	jmp    8013ac <strtol+0xa0>
	else if (base == 0)
  80139f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013a3:	75 07                	jne    8013ac <strtol+0xa0>
		base = 10;
  8013a5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8013ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8013af:	8a 00                	mov    (%eax),%al
  8013b1:	3c 2f                	cmp    $0x2f,%al
  8013b3:	7e 19                	jle    8013ce <strtol+0xc2>
  8013b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b8:	8a 00                	mov    (%eax),%al
  8013ba:	3c 39                	cmp    $0x39,%al
  8013bc:	7f 10                	jg     8013ce <strtol+0xc2>
			dig = *s - '0';
  8013be:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c1:	8a 00                	mov    (%eax),%al
  8013c3:	0f be c0             	movsbl %al,%eax
  8013c6:	83 e8 30             	sub    $0x30,%eax
  8013c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013cc:	eb 42                	jmp    801410 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d1:	8a 00                	mov    (%eax),%al
  8013d3:	3c 60                	cmp    $0x60,%al
  8013d5:	7e 19                	jle    8013f0 <strtol+0xe4>
  8013d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013da:	8a 00                	mov    (%eax),%al
  8013dc:	3c 7a                	cmp    $0x7a,%al
  8013de:	7f 10                	jg     8013f0 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e3:	8a 00                	mov    (%eax),%al
  8013e5:	0f be c0             	movsbl %al,%eax
  8013e8:	83 e8 57             	sub    $0x57,%eax
  8013eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013ee:	eb 20                	jmp    801410 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f3:	8a 00                	mov    (%eax),%al
  8013f5:	3c 40                	cmp    $0x40,%al
  8013f7:	7e 39                	jle    801432 <strtol+0x126>
  8013f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fc:	8a 00                	mov    (%eax),%al
  8013fe:	3c 5a                	cmp    $0x5a,%al
  801400:	7f 30                	jg     801432 <strtol+0x126>
			dig = *s - 'A' + 10;
  801402:	8b 45 08             	mov    0x8(%ebp),%eax
  801405:	8a 00                	mov    (%eax),%al
  801407:	0f be c0             	movsbl %al,%eax
  80140a:	83 e8 37             	sub    $0x37,%eax
  80140d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801410:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801413:	3b 45 10             	cmp    0x10(%ebp),%eax
  801416:	7d 19                	jge    801431 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801418:	ff 45 08             	incl   0x8(%ebp)
  80141b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80141e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801422:	89 c2                	mov    %eax,%edx
  801424:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801427:	01 d0                	add    %edx,%eax
  801429:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80142c:	e9 7b ff ff ff       	jmp    8013ac <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801431:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801432:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801436:	74 08                	je     801440 <strtol+0x134>
		*endptr = (char *) s;
  801438:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143b:	8b 55 08             	mov    0x8(%ebp),%edx
  80143e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801440:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801444:	74 07                	je     80144d <strtol+0x141>
  801446:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801449:	f7 d8                	neg    %eax
  80144b:	eb 03                	jmp    801450 <strtol+0x144>
  80144d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801450:	c9                   	leave  
  801451:	c3                   	ret    

00801452 <ltostr>:

void
ltostr(long value, char *str)
{
  801452:	55                   	push   %ebp
  801453:	89 e5                	mov    %esp,%ebp
  801455:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801458:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80145f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801466:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146a:	79 13                	jns    80147f <ltostr+0x2d>
	{
		neg = 1;
  80146c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801473:	8b 45 0c             	mov    0xc(%ebp),%eax
  801476:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801479:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80147c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80147f:	8b 45 08             	mov    0x8(%ebp),%eax
  801482:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801487:	99                   	cltd   
  801488:	f7 f9                	idiv   %ecx
  80148a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80148d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801490:	8d 50 01             	lea    0x1(%eax),%edx
  801493:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801496:	89 c2                	mov    %eax,%edx
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	01 d0                	add    %edx,%eax
  80149d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014a0:	83 c2 30             	add    $0x30,%edx
  8014a3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8014a5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8014a8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8014ad:	f7 e9                	imul   %ecx
  8014af:	c1 fa 02             	sar    $0x2,%edx
  8014b2:	89 c8                	mov    %ecx,%eax
  8014b4:	c1 f8 1f             	sar    $0x1f,%eax
  8014b7:	29 c2                	sub    %eax,%edx
  8014b9:	89 d0                	mov    %edx,%eax
  8014bb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014be:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014c2:	75 bb                	jne    80147f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014c4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ce:	48                   	dec    %eax
  8014cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014d2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014d6:	74 3d                	je     801515 <ltostr+0xc3>
		start = 1 ;
  8014d8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014df:	eb 34                	jmp    801515 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e7:	01 d0                	add    %edx,%eax
  8014e9:	8a 00                	mov    (%eax),%al
  8014eb:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f4:	01 c2                	add    %eax,%edx
  8014f6:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fc:	01 c8                	add    %ecx,%eax
  8014fe:	8a 00                	mov    (%eax),%al
  801500:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801502:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801505:	8b 45 0c             	mov    0xc(%ebp),%eax
  801508:	01 c2                	add    %eax,%edx
  80150a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80150d:	88 02                	mov    %al,(%edx)
		start++ ;
  80150f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801512:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801515:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801518:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80151b:	7c c4                	jl     8014e1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80151d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801520:	8b 45 0c             	mov    0xc(%ebp),%eax
  801523:	01 d0                	add    %edx,%eax
  801525:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801528:	90                   	nop
  801529:	c9                   	leave  
  80152a:	c3                   	ret    

0080152b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80152b:	55                   	push   %ebp
  80152c:	89 e5                	mov    %esp,%ebp
  80152e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801531:	ff 75 08             	pushl  0x8(%ebp)
  801534:	e8 c4 f9 ff ff       	call   800efd <strlen>
  801539:	83 c4 04             	add    $0x4,%esp
  80153c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80153f:	ff 75 0c             	pushl  0xc(%ebp)
  801542:	e8 b6 f9 ff ff       	call   800efd <strlen>
  801547:	83 c4 04             	add    $0x4,%esp
  80154a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80154d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801554:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155b:	eb 17                	jmp    801574 <strcconcat+0x49>
		final[s] = str1[s] ;
  80155d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801560:	8b 45 10             	mov    0x10(%ebp),%eax
  801563:	01 c2                	add    %eax,%edx
  801565:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801568:	8b 45 08             	mov    0x8(%ebp),%eax
  80156b:	01 c8                	add    %ecx,%eax
  80156d:	8a 00                	mov    (%eax),%al
  80156f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801571:	ff 45 fc             	incl   -0x4(%ebp)
  801574:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801577:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80157a:	7c e1                	jl     80155d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80157c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801583:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80158a:	eb 1f                	jmp    8015ab <strcconcat+0x80>
		final[s++] = str2[i] ;
  80158c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80158f:	8d 50 01             	lea    0x1(%eax),%edx
  801592:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801595:	89 c2                	mov    %eax,%edx
  801597:	8b 45 10             	mov    0x10(%ebp),%eax
  80159a:	01 c2                	add    %eax,%edx
  80159c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80159f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a2:	01 c8                	add    %ecx,%eax
  8015a4:	8a 00                	mov    (%eax),%al
  8015a6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8015a8:	ff 45 f8             	incl   -0x8(%ebp)
  8015ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ae:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015b1:	7c d9                	jl     80158c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	c6 00 00             	movb   $0x0,(%eax)
}
  8015be:	90                   	nop
  8015bf:	c9                   	leave  
  8015c0:	c3                   	ret    

008015c1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8015c7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8015d0:	8b 00                	mov    (%eax),%eax
  8015d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8015dc:	01 d0                	add    %edx,%eax
  8015de:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015e4:	eb 0c                	jmp    8015f2 <strsplit+0x31>
			*string++ = 0;
  8015e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e9:	8d 50 01             	lea    0x1(%eax),%edx
  8015ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8015ef:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f5:	8a 00                	mov    (%eax),%al
  8015f7:	84 c0                	test   %al,%al
  8015f9:	74 18                	je     801613 <strsplit+0x52>
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	8a 00                	mov    (%eax),%al
  801600:	0f be c0             	movsbl %al,%eax
  801603:	50                   	push   %eax
  801604:	ff 75 0c             	pushl  0xc(%ebp)
  801607:	e8 83 fa ff ff       	call   80108f <strchr>
  80160c:	83 c4 08             	add    $0x8,%esp
  80160f:	85 c0                	test   %eax,%eax
  801611:	75 d3                	jne    8015e6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801613:	8b 45 08             	mov    0x8(%ebp),%eax
  801616:	8a 00                	mov    (%eax),%al
  801618:	84 c0                	test   %al,%al
  80161a:	74 5a                	je     801676 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80161c:	8b 45 14             	mov    0x14(%ebp),%eax
  80161f:	8b 00                	mov    (%eax),%eax
  801621:	83 f8 0f             	cmp    $0xf,%eax
  801624:	75 07                	jne    80162d <strsplit+0x6c>
		{
			return 0;
  801626:	b8 00 00 00 00       	mov    $0x0,%eax
  80162b:	eb 66                	jmp    801693 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80162d:	8b 45 14             	mov    0x14(%ebp),%eax
  801630:	8b 00                	mov    (%eax),%eax
  801632:	8d 48 01             	lea    0x1(%eax),%ecx
  801635:	8b 55 14             	mov    0x14(%ebp),%edx
  801638:	89 0a                	mov    %ecx,(%edx)
  80163a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801641:	8b 45 10             	mov    0x10(%ebp),%eax
  801644:	01 c2                	add    %eax,%edx
  801646:	8b 45 08             	mov    0x8(%ebp),%eax
  801649:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80164b:	eb 03                	jmp    801650 <strsplit+0x8f>
			string++;
  80164d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801650:	8b 45 08             	mov    0x8(%ebp),%eax
  801653:	8a 00                	mov    (%eax),%al
  801655:	84 c0                	test   %al,%al
  801657:	74 8b                	je     8015e4 <strsplit+0x23>
  801659:	8b 45 08             	mov    0x8(%ebp),%eax
  80165c:	8a 00                	mov    (%eax),%al
  80165e:	0f be c0             	movsbl %al,%eax
  801661:	50                   	push   %eax
  801662:	ff 75 0c             	pushl  0xc(%ebp)
  801665:	e8 25 fa ff ff       	call   80108f <strchr>
  80166a:	83 c4 08             	add    $0x8,%esp
  80166d:	85 c0                	test   %eax,%eax
  80166f:	74 dc                	je     80164d <strsplit+0x8c>
			string++;
	}
  801671:	e9 6e ff ff ff       	jmp    8015e4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801676:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801677:	8b 45 14             	mov    0x14(%ebp),%eax
  80167a:	8b 00                	mov    (%eax),%eax
  80167c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801683:	8b 45 10             	mov    0x10(%ebp),%eax
  801686:	01 d0                	add    %edx,%eax
  801688:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80168e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801693:	c9                   	leave  
  801694:	c3                   	ret    

00801695 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801695:	55                   	push   %ebp
  801696:	89 e5                	mov    %esp,%ebp
  801698:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80169b:	8b 45 08             	mov    0x8(%ebp),%eax
  80169e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016a8:	eb 4a                	jmp    8016f4 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8016aa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b0:	01 c2                	add    %eax,%edx
  8016b2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b8:	01 c8                	add    %ecx,%eax
  8016ba:	8a 00                	mov    (%eax),%al
  8016bc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c4:	01 d0                	add    %edx,%eax
  8016c6:	8a 00                	mov    (%eax),%al
  8016c8:	3c 40                	cmp    $0x40,%al
  8016ca:	7e 25                	jle    8016f1 <str2lower+0x5c>
  8016cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d2:	01 d0                	add    %edx,%eax
  8016d4:	8a 00                	mov    (%eax),%al
  8016d6:	3c 5a                	cmp    $0x5a,%al
  8016d8:	7f 17                	jg     8016f1 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e0:	01 d0                	add    %edx,%eax
  8016e2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8016e8:	01 ca                	add    %ecx,%edx
  8016ea:	8a 12                	mov    (%edx),%dl
  8016ec:	83 c2 20             	add    $0x20,%edx
  8016ef:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016f1:	ff 45 fc             	incl   -0x4(%ebp)
  8016f4:	ff 75 0c             	pushl  0xc(%ebp)
  8016f7:	e8 01 f8 ff ff       	call   800efd <strlen>
  8016fc:	83 c4 04             	add    $0x4,%esp
  8016ff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801702:	7f a6                	jg     8016aa <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801704:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801707:	c9                   	leave  
  801708:	c3                   	ret    

00801709 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801709:	55                   	push   %ebp
  80170a:	89 e5                	mov    %esp,%ebp
  80170c:	57                   	push   %edi
  80170d:	56                   	push   %esi
  80170e:	53                   	push   %ebx
  80170f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	8b 55 0c             	mov    0xc(%ebp),%edx
  801718:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80171b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80171e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801721:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801724:	cd 30                	int    $0x30
  801726:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801729:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80172c:	83 c4 10             	add    $0x10,%esp
  80172f:	5b                   	pop    %ebx
  801730:	5e                   	pop    %esi
  801731:	5f                   	pop    %edi
  801732:	5d                   	pop    %ebp
  801733:	c3                   	ret    

00801734 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801734:	55                   	push   %ebp
  801735:	89 e5                	mov    %esp,%ebp
  801737:	83 ec 04             	sub    $0x4,%esp
  80173a:	8b 45 10             	mov    0x10(%ebp),%eax
  80173d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801740:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801743:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801747:	8b 45 08             	mov    0x8(%ebp),%eax
  80174a:	6a 00                	push   $0x0
  80174c:	51                   	push   %ecx
  80174d:	52                   	push   %edx
  80174e:	ff 75 0c             	pushl  0xc(%ebp)
  801751:	50                   	push   %eax
  801752:	6a 00                	push   $0x0
  801754:	e8 b0 ff ff ff       	call   801709 <syscall>
  801759:	83 c4 18             	add    $0x18,%esp
}
  80175c:	90                   	nop
  80175d:	c9                   	leave  
  80175e:	c3                   	ret    

0080175f <sys_cgetc>:

int
sys_cgetc(void)
{
  80175f:	55                   	push   %ebp
  801760:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	6a 00                	push   $0x0
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	6a 02                	push   $0x2
  80176e:	e8 96 ff ff ff       	call   801709 <syscall>
  801773:	83 c4 18             	add    $0x18,%esp
}
  801776:	c9                   	leave  
  801777:	c3                   	ret    

00801778 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801778:	55                   	push   %ebp
  801779:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80177b:	6a 00                	push   $0x0
  80177d:	6a 00                	push   $0x0
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 03                	push   $0x3
  801787:	e8 7d ff ff ff       	call   801709 <syscall>
  80178c:	83 c4 18             	add    $0x18,%esp
}
  80178f:	90                   	nop
  801790:	c9                   	leave  
  801791:	c3                   	ret    

00801792 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801792:	55                   	push   %ebp
  801793:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801795:	6a 00                	push   $0x0
  801797:	6a 00                	push   $0x0
  801799:	6a 00                	push   $0x0
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	6a 04                	push   $0x4
  8017a1:	e8 63 ff ff ff       	call   801709 <syscall>
  8017a6:	83 c4 18             	add    $0x18,%esp
}
  8017a9:	90                   	nop
  8017aa:	c9                   	leave  
  8017ab:	c3                   	ret    

008017ac <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017ac:	55                   	push   %ebp
  8017ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b5:	6a 00                	push   $0x0
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	52                   	push   %edx
  8017bc:	50                   	push   %eax
  8017bd:	6a 08                	push   $0x8
  8017bf:	e8 45 ff ff ff       	call   801709 <syscall>
  8017c4:	83 c4 18             	add    $0x18,%esp
}
  8017c7:	c9                   	leave  
  8017c8:	c3                   	ret    

008017c9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017c9:	55                   	push   %ebp
  8017ca:	89 e5                	mov    %esp,%ebp
  8017cc:	56                   	push   %esi
  8017cd:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017ce:	8b 75 18             	mov    0x18(%ebp),%esi
  8017d1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017d4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017da:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dd:	56                   	push   %esi
  8017de:	53                   	push   %ebx
  8017df:	51                   	push   %ecx
  8017e0:	52                   	push   %edx
  8017e1:	50                   	push   %eax
  8017e2:	6a 09                	push   $0x9
  8017e4:	e8 20 ff ff ff       	call   801709 <syscall>
  8017e9:	83 c4 18             	add    $0x18,%esp
}
  8017ec:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017ef:	5b                   	pop    %ebx
  8017f0:	5e                   	pop    %esi
  8017f1:	5d                   	pop    %ebp
  8017f2:	c3                   	ret    

008017f3 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017f3:	55                   	push   %ebp
  8017f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	ff 75 08             	pushl  0x8(%ebp)
  801801:	6a 0a                	push   $0xa
  801803:	e8 01 ff ff ff       	call   801709 <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
}
  80180b:	c9                   	leave  
  80180c:	c3                   	ret    

0080180d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80180d:	55                   	push   %ebp
  80180e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	ff 75 0c             	pushl  0xc(%ebp)
  801819:	ff 75 08             	pushl  0x8(%ebp)
  80181c:	6a 0b                	push   $0xb
  80181e:	e8 e6 fe ff ff       	call   801709 <syscall>
  801823:	83 c4 18             	add    $0x18,%esp
}
  801826:	c9                   	leave  
  801827:	c3                   	ret    

00801828 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801828:	55                   	push   %ebp
  801829:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 0c                	push   $0xc
  801837:	e8 cd fe ff ff       	call   801709 <syscall>
  80183c:	83 c4 18             	add    $0x18,%esp
}
  80183f:	c9                   	leave  
  801840:	c3                   	ret    

00801841 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801841:	55                   	push   %ebp
  801842:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	6a 0d                	push   $0xd
  801850:	e8 b4 fe ff ff       	call   801709 <syscall>
  801855:	83 c4 18             	add    $0x18,%esp
}
  801858:	c9                   	leave  
  801859:	c3                   	ret    

0080185a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80185a:	55                   	push   %ebp
  80185b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 0e                	push   $0xe
  801869:	e8 9b fe ff ff       	call   801709 <syscall>
  80186e:	83 c4 18             	add    $0x18,%esp
}
  801871:	c9                   	leave  
  801872:	c3                   	ret    

00801873 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801873:	55                   	push   %ebp
  801874:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 0f                	push   $0xf
  801882:	e8 82 fe ff ff       	call   801709 <syscall>
  801887:	83 c4 18             	add    $0x18,%esp
}
  80188a:	c9                   	leave  
  80188b:	c3                   	ret    

0080188c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80188c:	55                   	push   %ebp
  80188d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	ff 75 08             	pushl  0x8(%ebp)
  80189a:	6a 10                	push   $0x10
  80189c:	e8 68 fe ff ff       	call   801709 <syscall>
  8018a1:	83 c4 18             	add    $0x18,%esp
}
  8018a4:	c9                   	leave  
  8018a5:	c3                   	ret    

008018a6 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018a6:	55                   	push   %ebp
  8018a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 11                	push   $0x11
  8018b5:	e8 4f fe ff ff       	call   801709 <syscall>
  8018ba:	83 c4 18             	add    $0x18,%esp
}
  8018bd:	90                   	nop
  8018be:	c9                   	leave  
  8018bf:	c3                   	ret    

008018c0 <sys_cputc>:

void
sys_cputc(const char c)
{
  8018c0:	55                   	push   %ebp
  8018c1:	89 e5                	mov    %esp,%ebp
  8018c3:	83 ec 04             	sub    $0x4,%esp
  8018c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018cc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018d0:	6a 00                	push   $0x0
  8018d2:	6a 00                	push   $0x0
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	50                   	push   %eax
  8018d9:	6a 01                	push   $0x1
  8018db:	e8 29 fe ff ff       	call   801709 <syscall>
  8018e0:	83 c4 18             	add    $0x18,%esp
}
  8018e3:	90                   	nop
  8018e4:	c9                   	leave  
  8018e5:	c3                   	ret    

008018e6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018e6:	55                   	push   %ebp
  8018e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 14                	push   $0x14
  8018f5:	e8 0f fe ff ff       	call   801709 <syscall>
  8018fa:	83 c4 18             	add    $0x18,%esp
}
  8018fd:	90                   	nop
  8018fe:	c9                   	leave  
  8018ff:	c3                   	ret    

00801900 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801900:	55                   	push   %ebp
  801901:	89 e5                	mov    %esp,%ebp
  801903:	83 ec 04             	sub    $0x4,%esp
  801906:	8b 45 10             	mov    0x10(%ebp),%eax
  801909:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80190c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80190f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801913:	8b 45 08             	mov    0x8(%ebp),%eax
  801916:	6a 00                	push   $0x0
  801918:	51                   	push   %ecx
  801919:	52                   	push   %edx
  80191a:	ff 75 0c             	pushl  0xc(%ebp)
  80191d:	50                   	push   %eax
  80191e:	6a 15                	push   $0x15
  801920:	e8 e4 fd ff ff       	call   801709 <syscall>
  801925:	83 c4 18             	add    $0x18,%esp
}
  801928:	c9                   	leave  
  801929:	c3                   	ret    

0080192a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80192a:	55                   	push   %ebp
  80192b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80192d:	8b 55 10             	mov    0x10(%ebp),%edx
  801930:	8b 45 0c             	mov    0xc(%ebp),%eax
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	52                   	push   %edx
  801938:	50                   	push   %eax
  801939:	ff 75 08             	pushl  0x8(%ebp)
  80193c:	6a 16                	push   $0x16
  80193e:	e8 c6 fd ff ff       	call   801709 <syscall>
  801943:	83 c4 18             	add    $0x18,%esp
}
  801946:	c9                   	leave  
  801947:	c3                   	ret    

00801948 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801948:	55                   	push   %ebp
  801949:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80194b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80194e:	8b 45 08             	mov    0x8(%ebp),%eax
  801951:	6a 00                	push   $0x0
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	52                   	push   %edx
  801958:	50                   	push   %eax
  801959:	6a 17                	push   $0x17
  80195b:	e8 a9 fd ff ff       	call   801709 <syscall>
  801960:	83 c4 18             	add    $0x18,%esp
}
  801963:	c9                   	leave  
  801964:	c3                   	ret    

00801965 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801965:	55                   	push   %ebp
  801966:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801968:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196b:	8b 45 08             	mov    0x8(%ebp),%eax
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	52                   	push   %edx
  801975:	50                   	push   %eax
  801976:	6a 18                	push   $0x18
  801978:	e8 8c fd ff ff       	call   801709 <syscall>
  80197d:	83 c4 18             	add    $0x18,%esp
}
  801980:	c9                   	leave  
  801981:	c3                   	ret    

00801982 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801982:	55                   	push   %ebp
  801983:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801985:	8b 45 08             	mov    0x8(%ebp),%eax
  801988:	6a 00                	push   $0x0
  80198a:	ff 75 14             	pushl  0x14(%ebp)
  80198d:	ff 75 10             	pushl  0x10(%ebp)
  801990:	ff 75 0c             	pushl  0xc(%ebp)
  801993:	50                   	push   %eax
  801994:	6a 19                	push   $0x19
  801996:	e8 6e fd ff ff       	call   801709 <syscall>
  80199b:	83 c4 18             	add    $0x18,%esp
}
  80199e:	c9                   	leave  
  80199f:	c3                   	ret    

008019a0 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019a0:	55                   	push   %ebp
  8019a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 00                	push   $0x0
  8019ae:	50                   	push   %eax
  8019af:	6a 1a                	push   $0x1a
  8019b1:	e8 53 fd ff ff       	call   801709 <syscall>
  8019b6:	83 c4 18             	add    $0x18,%esp
}
  8019b9:	90                   	nop
  8019ba:	c9                   	leave  
  8019bb:	c3                   	ret    

008019bc <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 00                	push   $0x0
  8019ca:	50                   	push   %eax
  8019cb:	6a 1b                	push   $0x1b
  8019cd:	e8 37 fd ff ff       	call   801709 <syscall>
  8019d2:	83 c4 18             	add    $0x18,%esp
}
  8019d5:	c9                   	leave  
  8019d6:	c3                   	ret    

008019d7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019d7:	55                   	push   %ebp
  8019d8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 05                	push   $0x5
  8019e6:	e8 1e fd ff ff       	call   801709 <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
}
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 06                	push   $0x6
  8019ff:	e8 05 fd ff ff       	call   801709 <syscall>
  801a04:	83 c4 18             	add    $0x18,%esp
}
  801a07:	c9                   	leave  
  801a08:	c3                   	ret    

00801a09 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a09:	55                   	push   %ebp
  801a0a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a0c:	6a 00                	push   $0x0
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 07                	push   $0x7
  801a18:	e8 ec fc ff ff       	call   801709 <syscall>
  801a1d:	83 c4 18             	add    $0x18,%esp
}
  801a20:	c9                   	leave  
  801a21:	c3                   	ret    

00801a22 <sys_exit_env>:


void sys_exit_env(void)
{
  801a22:	55                   	push   %ebp
  801a23:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a25:	6a 00                	push   $0x0
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 1c                	push   $0x1c
  801a31:	e8 d3 fc ff ff       	call   801709 <syscall>
  801a36:	83 c4 18             	add    $0x18,%esp
}
  801a39:	90                   	nop
  801a3a:	c9                   	leave  
  801a3b:	c3                   	ret    

00801a3c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a3c:	55                   	push   %ebp
  801a3d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a3f:	6a 00                	push   $0x0
  801a41:	6a 00                	push   $0x0
  801a43:	ff 75 10             	pushl  0x10(%ebp)
  801a46:	ff 75 0c             	pushl  0xc(%ebp)
  801a49:	ff 75 08             	pushl  0x8(%ebp)
  801a4c:	6a 13                	push   $0x13
  801a4e:	e8 b6 fc ff ff       	call   801709 <syscall>
  801a53:	83 c4 18             	add    $0x18,%esp
	return ;
  801a56:	90                   	nop
}
  801a57:	c9                   	leave  
  801a58:	c3                   	ret    

00801a59 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a59:	55                   	push   %ebp
  801a5a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 00                	push   $0x0
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	6a 1e                	push   $0x1e
  801a68:	e8 9c fc ff ff       	call   801709 <syscall>
  801a6d:	83 c4 18             	add    $0x18,%esp
}
  801a70:	c9                   	leave  
  801a71:	c3                   	ret    

00801a72 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a72:	55                   	push   %ebp
  801a73:	89 e5                	mov    %esp,%ebp
  801a75:	83 ec 04             	sub    $0x4,%esp
  801a78:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a7e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a82:	6a 00                	push   $0x0
  801a84:	6a 00                	push   $0x0
  801a86:	6a 00                	push   $0x0
  801a88:	6a 00                	push   $0x0
  801a8a:	50                   	push   %eax
  801a8b:	6a 1f                	push   $0x1f
  801a8d:	e8 77 fc ff ff       	call   801709 <syscall>
  801a92:	83 c4 18             	add    $0x18,%esp
	return ;
  801a95:	90                   	nop
}
  801a96:	c9                   	leave  
  801a97:	c3                   	ret    

00801a98 <rsttst>:
void rsttst()
{
  801a98:	55                   	push   %ebp
  801a99:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 00                	push   $0x0
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 21                	push   $0x21
  801aa7:	e8 5d fc ff ff       	call   801709 <syscall>
  801aac:	83 c4 18             	add    $0x18,%esp
	return ;
  801aaf:	90                   	nop
}
  801ab0:	c9                   	leave  
  801ab1:	c3                   	ret    

00801ab2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ab2:	55                   	push   %ebp
  801ab3:	89 e5                	mov    %esp,%ebp
  801ab5:	83 ec 04             	sub    $0x4,%esp
  801ab8:	8b 45 14             	mov    0x14(%ebp),%eax
  801abb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801abe:	8b 55 18             	mov    0x18(%ebp),%edx
  801ac1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ac5:	52                   	push   %edx
  801ac6:	50                   	push   %eax
  801ac7:	ff 75 10             	pushl  0x10(%ebp)
  801aca:	ff 75 0c             	pushl  0xc(%ebp)
  801acd:	ff 75 08             	pushl  0x8(%ebp)
  801ad0:	6a 20                	push   $0x20
  801ad2:	e8 32 fc ff ff       	call   801709 <syscall>
  801ad7:	83 c4 18             	add    $0x18,%esp
	return ;
  801ada:	90                   	nop
}
  801adb:	c9                   	leave  
  801adc:	c3                   	ret    

00801add <chktst>:
void chktst(uint32 n)
{
  801add:	55                   	push   %ebp
  801ade:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801ae0:	6a 00                	push   $0x0
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	ff 75 08             	pushl  0x8(%ebp)
  801aeb:	6a 22                	push   $0x22
  801aed:	e8 17 fc ff ff       	call   801709 <syscall>
  801af2:	83 c4 18             	add    $0x18,%esp
	return ;
  801af5:	90                   	nop
}
  801af6:	c9                   	leave  
  801af7:	c3                   	ret    

00801af8 <inctst>:

void inctst()
{
  801af8:	55                   	push   %ebp
  801af9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801afb:	6a 00                	push   $0x0
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	6a 23                	push   $0x23
  801b07:	e8 fd fb ff ff       	call   801709 <syscall>
  801b0c:	83 c4 18             	add    $0x18,%esp
	return ;
  801b0f:	90                   	nop
}
  801b10:	c9                   	leave  
  801b11:	c3                   	ret    

00801b12 <gettst>:
uint32 gettst()
{
  801b12:	55                   	push   %ebp
  801b13:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b15:	6a 00                	push   $0x0
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 24                	push   $0x24
  801b21:	e8 e3 fb ff ff       	call   801709 <syscall>
  801b26:	83 c4 18             	add    $0x18,%esp
}
  801b29:	c9                   	leave  
  801b2a:	c3                   	ret    

00801b2b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b2b:	55                   	push   %ebp
  801b2c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b2e:	6a 00                	push   $0x0
  801b30:	6a 00                	push   $0x0
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	6a 00                	push   $0x0
  801b38:	6a 25                	push   $0x25
  801b3a:	e8 ca fb ff ff       	call   801709 <syscall>
  801b3f:	83 c4 18             	add    $0x18,%esp
  801b42:	a3 d8 00 99 00       	mov    %eax,0x9900d8
	return uheapPlaceStrategy ;
  801b47:	a1 d8 00 99 00       	mov    0x9900d8,%eax
}
  801b4c:	c9                   	leave  
  801b4d:	c3                   	ret    

00801b4e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b4e:	55                   	push   %ebp
  801b4f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b51:	8b 45 08             	mov    0x8(%ebp),%eax
  801b54:	a3 d8 00 99 00       	mov    %eax,0x9900d8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b59:	6a 00                	push   $0x0
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	6a 00                	push   $0x0
  801b61:	ff 75 08             	pushl  0x8(%ebp)
  801b64:	6a 26                	push   $0x26
  801b66:	e8 9e fb ff ff       	call   801709 <syscall>
  801b6b:	83 c4 18             	add    $0x18,%esp
	return ;
  801b6e:	90                   	nop
}
  801b6f:	c9                   	leave  
  801b70:	c3                   	ret    

00801b71 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b71:	55                   	push   %ebp
  801b72:	89 e5                	mov    %esp,%ebp
  801b74:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b75:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b78:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b81:	6a 00                	push   $0x0
  801b83:	53                   	push   %ebx
  801b84:	51                   	push   %ecx
  801b85:	52                   	push   %edx
  801b86:	50                   	push   %eax
  801b87:	6a 27                	push   $0x27
  801b89:	e8 7b fb ff ff       	call   801709 <syscall>
  801b8e:	83 c4 18             	add    $0x18,%esp
}
  801b91:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b94:	c9                   	leave  
  801b95:	c3                   	ret    

00801b96 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b96:	55                   	push   %ebp
  801b97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b99:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9f:	6a 00                	push   $0x0
  801ba1:	6a 00                	push   $0x0
  801ba3:	6a 00                	push   $0x0
  801ba5:	52                   	push   %edx
  801ba6:	50                   	push   %eax
  801ba7:	6a 28                	push   $0x28
  801ba9:	e8 5b fb ff ff       	call   801709 <syscall>
  801bae:	83 c4 18             	add    $0x18,%esp
}
  801bb1:	c9                   	leave  
  801bb2:	c3                   	ret    

00801bb3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bb3:	55                   	push   %ebp
  801bb4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bb6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bb9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bbf:	6a 00                	push   $0x0
  801bc1:	51                   	push   %ecx
  801bc2:	ff 75 10             	pushl  0x10(%ebp)
  801bc5:	52                   	push   %edx
  801bc6:	50                   	push   %eax
  801bc7:	6a 29                	push   $0x29
  801bc9:	e8 3b fb ff ff       	call   801709 <syscall>
  801bce:	83 c4 18             	add    $0x18,%esp
}
  801bd1:	c9                   	leave  
  801bd2:	c3                   	ret    

00801bd3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bd3:	55                   	push   %ebp
  801bd4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bd6:	6a 00                	push   $0x0
  801bd8:	6a 00                	push   $0x0
  801bda:	ff 75 10             	pushl  0x10(%ebp)
  801bdd:	ff 75 0c             	pushl  0xc(%ebp)
  801be0:	ff 75 08             	pushl  0x8(%ebp)
  801be3:	6a 12                	push   $0x12
  801be5:	e8 1f fb ff ff       	call   801709 <syscall>
  801bea:	83 c4 18             	add    $0x18,%esp
	return ;
  801bed:	90                   	nop
}
  801bee:	c9                   	leave  
  801bef:	c3                   	ret    

00801bf0 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bf0:	55                   	push   %ebp
  801bf1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bf3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf6:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf9:	6a 00                	push   $0x0
  801bfb:	6a 00                	push   $0x0
  801bfd:	6a 00                	push   $0x0
  801bff:	52                   	push   %edx
  801c00:	50                   	push   %eax
  801c01:	6a 2a                	push   $0x2a
  801c03:	e8 01 fb ff ff       	call   801709 <syscall>
  801c08:	83 c4 18             	add    $0x18,%esp
	return;
  801c0b:	90                   	nop
}
  801c0c:	c9                   	leave  
  801c0d:	c3                   	ret    

00801c0e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c0e:	55                   	push   %ebp
  801c0f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c11:	6a 00                	push   $0x0
  801c13:	6a 00                	push   $0x0
  801c15:	6a 00                	push   $0x0
  801c17:	6a 00                	push   $0x0
  801c19:	6a 00                	push   $0x0
  801c1b:	6a 2b                	push   $0x2b
  801c1d:	e8 e7 fa ff ff       	call   801709 <syscall>
  801c22:	83 c4 18             	add    $0x18,%esp
}
  801c25:	c9                   	leave  
  801c26:	c3                   	ret    

00801c27 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c27:	55                   	push   %ebp
  801c28:	89 e5                	mov    %esp,%ebp
  801c2a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c2d:	83 ec 04             	sub    $0x4,%esp
  801c30:	68 c8 27 80 00       	push   $0x8027c8
  801c35:	68 0a 01 00 00       	push   $0x10a
  801c3a:	68 d8 27 80 00       	push   $0x8027d8
  801c3f:	e8 12 e9 ff ff       	call   800556 <_panic>

00801c44 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c44:	55                   	push   %ebp
  801c45:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c47:	6a 00                	push   $0x0
  801c49:	6a 00                	push   $0x0
  801c4b:	6a 00                	push   $0x0
  801c4d:	ff 75 0c             	pushl  0xc(%ebp)
  801c50:	ff 75 08             	pushl  0x8(%ebp)
  801c53:	6a 33                	push   $0x33
  801c55:	e8 af fa ff ff       	call   801709 <syscall>
  801c5a:	83 c4 18             	add    $0x18,%esp
	return;
  801c5d:	90                   	nop
}
  801c5e:	c9                   	leave  
  801c5f:	c3                   	ret    

00801c60 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c60:	55                   	push   %ebp
  801c61:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c63:	6a 00                	push   $0x0
  801c65:	6a 00                	push   $0x0
  801c67:	6a 00                	push   $0x0
  801c69:	ff 75 0c             	pushl  0xc(%ebp)
  801c6c:	ff 75 08             	pushl  0x8(%ebp)
  801c6f:	6a 34                	push   $0x34
  801c71:	e8 93 fa ff ff       	call   801709 <syscall>
  801c76:	83 c4 18             	add    $0x18,%esp
	return ;
  801c79:	90                   	nop
}
  801c7a:	c9                   	leave  
  801c7b:	c3                   	ret    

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
