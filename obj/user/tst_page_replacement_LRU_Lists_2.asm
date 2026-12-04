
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
  80005d:	e8 2b 1b 00 00       	call   801b8d <sys_check_LRU_lists>
  800062:	83 c4 10             	add    $0x10,%esp
  800065:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if(check == 0)
  800068:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80006c:	75 14                	jne    800082 <_main+0x4a>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  80006e:	83 ec 04             	sub    $0x4,%esp
  800071:	68 00 1f 80 00       	push   $0x801f00
  800076:	6a 19                	push   $0x19
  800078:	68 84 1f 80 00       	push   $0x801f84
  80007d:	e8 f0 04 00 00       	call   800572 <_panic>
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
  800155:	e8 33 1a 00 00       	call   801b8d <sys_check_LRU_lists>
  80015a:	83 c4 10             	add    $0x10,%esp
  80015d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if(check == 0)
  800160:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800164:	75 1b                	jne    800181 <_main+0x149>
		{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when new PAGE FAULTs occurred..!!\n"); }
  800166:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80016d:	83 ec 04             	sub    $0x4,%esp
  800170:	68 ac 1f 80 00       	push   $0x801fac
  800175:	6a 49                	push   $0x49
  800177:	68 84 1f 80 00       	push   $0x801f84
  80017c:	e8 f1 03 00 00       	call   800572 <_panic>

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
  80021d:	e8 6b 19 00 00       	call   801b8d <sys_check_LRU_lists>
  800222:	83 c4 10             	add    $0x10,%esp
  800225:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(check == 0)
  800228:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80022c:	75 1b                	jne    800249 <_main+0x211>
			{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when a new PAGE ACCESS from the SECOND LIST is occurred..!!\n"); }
  80022e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800235:	83 ec 04             	sub    $0x4,%esp
  800238:	68 f4 1f 80 00       	push   $0x801ff4
  80023d:	6a 67                	push   $0x67
  80023f:	68 84 1f 80 00       	push   $0x801f84
  800244:	e8 29 03 00 00       	call   800572 <_panic>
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
  8002b1:	e8 d7 18 00 00       	call   801b8d <sys_check_LRU_lists>
  8002b6:	83 c4 10             	add    $0x10,%esp
  8002b9:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(check == 0)
  8002bc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8002c0:	75 1e                	jne    8002e0 <_main+0x2a8>
			{ is_correct = 0; panic("PAGE LRU Lists entry checking failed when a new PAGE FAULT occurred..!!\n"); }
  8002c2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8002c9:	83 ec 04             	sub    $0x4,%esp
  8002cc:	68 58 20 80 00       	push   $0x802058
  8002d1:	68 81 00 00 00       	push   $0x81
  8002d6:	68 84 1f 80 00       	push   $0x801f84
  8002db:	e8 92 02 00 00       	call   800572 <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~Congratulations... test PAGE replacement [LRU Alg. on the 2nd chance list] is completed successfully\n");
  8002e0:	83 ec 08             	sub    $0x8,%esp
  8002e3:	68 a4 20 80 00       	push   $0x8020a4
  8002e8:	6a 0a                	push   $0xa
  8002ea:	e8 7e 05 00 00       	call   80086d <cprintf_colored>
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
  800301:	e8 06 17 00 00       	call   801a0c <sys_getenvindex>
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
  800366:	0f 84 d4 01 00 00    	je     800540 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80036c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800372:	bb 87 22 80 00       	mov    $0x802287,%ebx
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
  8003aa:	e8 5d 18 00 00       	call   801c0c <sys_utilities>
  8003af:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003b2:	e8 dd 13 00 00       	call   801794 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003b7:	83 ec 0c             	sub    $0xc,%esp
  8003ba:	68 24 21 80 00       	push   $0x802124
  8003bf:	e8 7c 04 00 00       	call   800840 <cprintf>
  8003c4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003c7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003ca:	85 c0                	test   %eax,%eax
  8003cc:	74 58                	je     800426 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ce:	e8 57 18 00 00       	call   801c2a <sys_get_optimal_num_faults>
  8003d3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003d6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003dc:	bb eb 22 80 00       	mov    $0x8022eb,%ebx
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
  800409:	e8 fe 17 00 00       	call   801c0c <sys_utilities>
  80040e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	ff 75 dc             	pushl  -0x24(%ebp)
  800417:	68 4c 21 80 00       	push   $0x80214c
  80041c:	e8 1f 04 00 00       	call   800840 <cprintf>
  800421:	83 c4 10             	add    $0x10,%esp
  800424:	eb 59                	jmp    80047f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800426:	a1 40 30 80 00       	mov    0x803040,%eax
  80042b:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800431:	a1 40 30 80 00       	mov    0x803040,%eax
  800436:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80043c:	83 ec 04             	sub    $0x4,%esp
  80043f:	52                   	push   %edx
  800440:	50                   	push   %eax
  800441:	68 70 21 80 00       	push   $0x802170
  800446:	e8 f5 03 00 00       	call   800840 <cprintf>
  80044b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80044e:	a1 40 30 80 00       	mov    0x803040,%eax
  800453:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800459:	a1 40 30 80 00       	mov    0x803040,%eax
  80045e:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800464:	a1 40 30 80 00       	mov    0x803040,%eax
  800469:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80046f:	51                   	push   %ecx
  800470:	52                   	push   %edx
  800471:	50                   	push   %eax
  800472:	68 9c 21 80 00       	push   $0x80219c
  800477:	e8 c4 03 00 00       	call   800840 <cprintf>
  80047c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80047f:	a1 40 30 80 00       	mov    0x803040,%eax
  800484:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80048a:	83 ec 08             	sub    $0x8,%esp
  80048d:	50                   	push   %eax
  80048e:	68 f9 21 80 00       	push   $0x8021f9
  800493:	e8 a8 03 00 00       	call   800840 <cprintf>
  800498:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80049b:	83 ec 0c             	sub    $0xc,%esp
  80049e:	68 12 22 80 00       	push   $0x802212
  8004a3:	e8 98 03 00 00       	call   800840 <cprintf>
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
  8004cd:	68 2e 22 80 00       	push   $0x80222e
  8004d2:	e8 69 03 00 00       	call   800840 <cprintf>
  8004d7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004da:	ff 45 e4             	incl   -0x1c(%ebp)
  8004dd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004e1:	7e d1                	jle    8004b4 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004e3:	83 ec 0c             	sub    $0xc,%esp
  8004e6:	68 3d 22 80 00       	push   $0x80223d
  8004eb:	e8 50 03 00 00       	call   800840 <cprintf>
  8004f0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004f3:	a1 40 30 80 00       	mov    0x803040,%eax
  8004f8:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004fe:	83 ec 08             	sub    $0x8,%esp
  800501:	50                   	push   %eax
  800502:	68 44 22 80 00       	push   $0x802244
  800507:	e8 34 03 00 00       	call   800840 <cprintf>
  80050c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80050f:	a1 40 30 80 00       	mov    0x803040,%eax
  800514:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80051a:	83 ec 08             	sub    $0x8,%esp
  80051d:	50                   	push   %eax
  80051e:	68 64 22 80 00       	push   $0x802264
  800523:	e8 18 03 00 00       	call   800840 <cprintf>
  800528:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80052b:	83 ec 0c             	sub    $0xc,%esp
  80052e:	68 24 21 80 00       	push   $0x802124
  800533:	e8 08 03 00 00       	call   800840 <cprintf>
  800538:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80053b:	e8 6e 12 00 00       	call   8017ae <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800540:	e8 1f 00 00 00       	call   800564 <exit>
}
  800545:	90                   	nop
  800546:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800549:	5b                   	pop    %ebx
  80054a:	5e                   	pop    %esi
  80054b:	5f                   	pop    %edi
  80054c:	5d                   	pop    %ebp
  80054d:	c3                   	ret    

0080054e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80054e:	55                   	push   %ebp
  80054f:	89 e5                	mov    %esp,%ebp
  800551:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800554:	83 ec 0c             	sub    $0xc,%esp
  800557:	6a 00                	push   $0x0
  800559:	e8 7a 14 00 00       	call   8019d8 <sys_destroy_env>
  80055e:	83 c4 10             	add    $0x10,%esp
}
  800561:	90                   	nop
  800562:	c9                   	leave  
  800563:	c3                   	ret    

00800564 <exit>:

void
exit(void)
{
  800564:	55                   	push   %ebp
  800565:	89 e5                	mov    %esp,%ebp
  800567:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80056a:	e8 cf 14 00 00       	call   801a3e <sys_exit_env>
}
  80056f:	90                   	nop
  800570:	c9                   	leave  
  800571:	c3                   	ret    

00800572 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800572:	55                   	push   %ebp
  800573:	89 e5                	mov    %esp,%ebp
  800575:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800578:	8d 45 10             	lea    0x10(%ebp),%eax
  80057b:	83 c0 04             	add    $0x4,%eax
  80057e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800581:	a1 68 01 81 00       	mov    0x810168,%eax
  800586:	85 c0                	test   %eax,%eax
  800588:	74 16                	je     8005a0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80058a:	a1 68 01 81 00       	mov    0x810168,%eax
  80058f:	83 ec 08             	sub    $0x8,%esp
  800592:	50                   	push   %eax
  800593:	68 50 23 80 00       	push   $0x802350
  800598:	e8 a3 02 00 00       	call   800840 <cprintf>
  80059d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8005a0:	a1 3c 30 80 00       	mov    0x80303c,%eax
  8005a5:	83 ec 0c             	sub    $0xc,%esp
  8005a8:	ff 75 0c             	pushl  0xc(%ebp)
  8005ab:	ff 75 08             	pushl  0x8(%ebp)
  8005ae:	50                   	push   %eax
  8005af:	68 58 23 80 00       	push   $0x802358
  8005b4:	6a 74                	push   $0x74
  8005b6:	e8 b2 02 00 00       	call   80086d <cprintf_colored>
  8005bb:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8005be:	8b 45 10             	mov    0x10(%ebp),%eax
  8005c1:	83 ec 08             	sub    $0x8,%esp
  8005c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8005c7:	50                   	push   %eax
  8005c8:	e8 04 02 00 00       	call   8007d1 <vcprintf>
  8005cd:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005d0:	83 ec 08             	sub    $0x8,%esp
  8005d3:	6a 00                	push   $0x0
  8005d5:	68 80 23 80 00       	push   $0x802380
  8005da:	e8 f2 01 00 00       	call   8007d1 <vcprintf>
  8005df:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005e2:	e8 7d ff ff ff       	call   800564 <exit>

	// should not return here
	while (1) ;
  8005e7:	eb fe                	jmp    8005e7 <_panic+0x75>

008005e9 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005e9:	55                   	push   %ebp
  8005ea:	89 e5                	mov    %esp,%ebp
  8005ec:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005ef:	a1 40 30 80 00       	mov    0x803040,%eax
  8005f4:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fd:	39 c2                	cmp    %eax,%edx
  8005ff:	74 14                	je     800615 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800601:	83 ec 04             	sub    $0x4,%esp
  800604:	68 84 23 80 00       	push   $0x802384
  800609:	6a 26                	push   $0x26
  80060b:	68 d0 23 80 00       	push   $0x8023d0
  800610:	e8 5d ff ff ff       	call   800572 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800615:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80061c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800623:	e9 c5 00 00 00       	jmp    8006ed <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800628:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80062b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800632:	8b 45 08             	mov    0x8(%ebp),%eax
  800635:	01 d0                	add    %edx,%eax
  800637:	8b 00                	mov    (%eax),%eax
  800639:	85 c0                	test   %eax,%eax
  80063b:	75 08                	jne    800645 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80063d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800640:	e9 a5 00 00 00       	jmp    8006ea <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800645:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80064c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800653:	eb 69                	jmp    8006be <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800655:	a1 40 30 80 00       	mov    0x803040,%eax
  80065a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800660:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800663:	89 d0                	mov    %edx,%eax
  800665:	01 c0                	add    %eax,%eax
  800667:	01 d0                	add    %edx,%eax
  800669:	c1 e0 03             	shl    $0x3,%eax
  80066c:	01 c8                	add    %ecx,%eax
  80066e:	8a 40 04             	mov    0x4(%eax),%al
  800671:	84 c0                	test   %al,%al
  800673:	75 46                	jne    8006bb <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800675:	a1 40 30 80 00       	mov    0x803040,%eax
  80067a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800680:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800683:	89 d0                	mov    %edx,%eax
  800685:	01 c0                	add    %eax,%eax
  800687:	01 d0                	add    %edx,%eax
  800689:	c1 e0 03             	shl    $0x3,%eax
  80068c:	01 c8                	add    %ecx,%eax
  80068e:	8b 00                	mov    (%eax),%eax
  800690:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800693:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800696:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80069b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80069d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006a0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8006a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006aa:	01 c8                	add    %ecx,%eax
  8006ac:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8006ae:	39 c2                	cmp    %eax,%edx
  8006b0:	75 09                	jne    8006bb <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8006b2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8006b9:	eb 15                	jmp    8006d0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006bb:	ff 45 e8             	incl   -0x18(%ebp)
  8006be:	a1 40 30 80 00       	mov    0x803040,%eax
  8006c3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8006cc:	39 c2                	cmp    %eax,%edx
  8006ce:	77 85                	ja     800655 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006d0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006d4:	75 14                	jne    8006ea <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006d6:	83 ec 04             	sub    $0x4,%esp
  8006d9:	68 dc 23 80 00       	push   $0x8023dc
  8006de:	6a 3a                	push   $0x3a
  8006e0:	68 d0 23 80 00       	push   $0x8023d0
  8006e5:	e8 88 fe ff ff       	call   800572 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006ea:	ff 45 f0             	incl   -0x10(%ebp)
  8006ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006f0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006f3:	0f 8c 2f ff ff ff    	jl     800628 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006f9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800700:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800707:	eb 26                	jmp    80072f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800709:	a1 40 30 80 00       	mov    0x803040,%eax
  80070e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800714:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800717:	89 d0                	mov    %edx,%eax
  800719:	01 c0                	add    %eax,%eax
  80071b:	01 d0                	add    %edx,%eax
  80071d:	c1 e0 03             	shl    $0x3,%eax
  800720:	01 c8                	add    %ecx,%eax
  800722:	8a 40 04             	mov    0x4(%eax),%al
  800725:	3c 01                	cmp    $0x1,%al
  800727:	75 03                	jne    80072c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800729:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80072c:	ff 45 e0             	incl   -0x20(%ebp)
  80072f:	a1 40 30 80 00       	mov    0x803040,%eax
  800734:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80073a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073d:	39 c2                	cmp    %eax,%edx
  80073f:	77 c8                	ja     800709 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800741:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800744:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800747:	74 14                	je     80075d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800749:	83 ec 04             	sub    $0x4,%esp
  80074c:	68 30 24 80 00       	push   $0x802430
  800751:	6a 44                	push   $0x44
  800753:	68 d0 23 80 00       	push   $0x8023d0
  800758:	e8 15 fe ff ff       	call   800572 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80075d:	90                   	nop
  80075e:	c9                   	leave  
  80075f:	c3                   	ret    

00800760 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800760:	55                   	push   %ebp
  800761:	89 e5                	mov    %esp,%ebp
  800763:	53                   	push   %ebx
  800764:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800767:	8b 45 0c             	mov    0xc(%ebp),%eax
  80076a:	8b 00                	mov    (%eax),%eax
  80076c:	8d 48 01             	lea    0x1(%eax),%ecx
  80076f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800772:	89 0a                	mov    %ecx,(%edx)
  800774:	8b 55 08             	mov    0x8(%ebp),%edx
  800777:	88 d1                	mov    %dl,%cl
  800779:	8b 55 0c             	mov    0xc(%ebp),%edx
  80077c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800780:	8b 45 0c             	mov    0xc(%ebp),%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	3d ff 00 00 00       	cmp    $0xff,%eax
  80078a:	75 30                	jne    8007bc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80078c:	8b 15 6c 01 81 00    	mov    0x81016c,%edx
  800792:	a0 60 30 80 00       	mov    0x803060,%al
  800797:	0f b6 c0             	movzbl %al,%eax
  80079a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80079d:	8b 09                	mov    (%ecx),%ecx
  80079f:	89 cb                	mov    %ecx,%ebx
  8007a1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8007a4:	83 c1 08             	add    $0x8,%ecx
  8007a7:	52                   	push   %edx
  8007a8:	50                   	push   %eax
  8007a9:	53                   	push   %ebx
  8007aa:	51                   	push   %ecx
  8007ab:	e8 a0 0f 00 00       	call   801750 <sys_cputs>
  8007b0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8007b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007b6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8007bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007bf:	8b 40 04             	mov    0x4(%eax),%eax
  8007c2:	8d 50 01             	lea    0x1(%eax),%edx
  8007c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007c8:	89 50 04             	mov    %edx,0x4(%eax)
}
  8007cb:	90                   	nop
  8007cc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007cf:	c9                   	leave  
  8007d0:	c3                   	ret    

008007d1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007d1:	55                   	push   %ebp
  8007d2:	89 e5                	mov    %esp,%ebp
  8007d4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007da:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007e1:	00 00 00 
	b.cnt = 0;
  8007e4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007eb:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007ee:	ff 75 0c             	pushl  0xc(%ebp)
  8007f1:	ff 75 08             	pushl  0x8(%ebp)
  8007f4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007fa:	50                   	push   %eax
  8007fb:	68 60 07 80 00       	push   $0x800760
  800800:	e8 5a 02 00 00       	call   800a5f <vprintfmt>
  800805:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800808:	8b 15 6c 01 81 00    	mov    0x81016c,%edx
  80080e:	a0 60 30 80 00       	mov    0x803060,%al
  800813:	0f b6 c0             	movzbl %al,%eax
  800816:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80081c:	52                   	push   %edx
  80081d:	50                   	push   %eax
  80081e:	51                   	push   %ecx
  80081f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800825:	83 c0 08             	add    $0x8,%eax
  800828:	50                   	push   %eax
  800829:	e8 22 0f 00 00       	call   801750 <sys_cputs>
  80082e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800831:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
	return b.cnt;
  800838:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80083e:	c9                   	leave  
  80083f:	c3                   	ret    

00800840 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800840:	55                   	push   %ebp
  800841:	89 e5                	mov    %esp,%ebp
  800843:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800846:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	va_start(ap, fmt);
  80084d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800850:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	83 ec 08             	sub    $0x8,%esp
  800859:	ff 75 f4             	pushl  -0xc(%ebp)
  80085c:	50                   	push   %eax
  80085d:	e8 6f ff ff ff       	call   8007d1 <vcprintf>
  800862:	83 c4 10             	add    $0x10,%esp
  800865:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800868:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80086b:	c9                   	leave  
  80086c:	c3                   	ret    

0080086d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80086d:	55                   	push   %ebp
  80086e:	89 e5                	mov    %esp,%ebp
  800870:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800873:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
	curTextClr = (textClr << 8) ; //set text color by the given value
  80087a:	8b 45 08             	mov    0x8(%ebp),%eax
  80087d:	c1 e0 08             	shl    $0x8,%eax
  800880:	a3 6c 01 81 00       	mov    %eax,0x81016c
	va_start(ap, fmt);
  800885:	8d 45 0c             	lea    0xc(%ebp),%eax
  800888:	83 c0 04             	add    $0x4,%eax
  80088b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80088e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800891:	83 ec 08             	sub    $0x8,%esp
  800894:	ff 75 f4             	pushl  -0xc(%ebp)
  800897:	50                   	push   %eax
  800898:	e8 34 ff ff ff       	call   8007d1 <vcprintf>
  80089d:	83 c4 10             	add    $0x10,%esp
  8008a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8008a3:	c7 05 6c 01 81 00 00 	movl   $0x700,0x81016c
  8008aa:	07 00 00 

	return cnt;
  8008ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008b0:	c9                   	leave  
  8008b1:	c3                   	ret    

008008b2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8008b2:	55                   	push   %ebp
  8008b3:	89 e5                	mov    %esp,%ebp
  8008b5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8008b8:	e8 d7 0e 00 00       	call   801794 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8008bd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8008c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8008c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8008cc:	50                   	push   %eax
  8008cd:	e8 ff fe ff ff       	call   8007d1 <vcprintf>
  8008d2:	83 c4 10             	add    $0x10,%esp
  8008d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008d8:	e8 d1 0e 00 00       	call   8017ae <sys_unlock_cons>
	return cnt;
  8008dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008e0:	c9                   	leave  
  8008e1:	c3                   	ret    

008008e2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008e2:	55                   	push   %ebp
  8008e3:	89 e5                	mov    %esp,%ebp
  8008e5:	53                   	push   %ebx
  8008e6:	83 ec 14             	sub    $0x14,%esp
  8008e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008f5:	8b 45 18             	mov    0x18(%ebp),%eax
  8008f8:	ba 00 00 00 00       	mov    $0x0,%edx
  8008fd:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800900:	77 55                	ja     800957 <printnum+0x75>
  800902:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800905:	72 05                	jb     80090c <printnum+0x2a>
  800907:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80090a:	77 4b                	ja     800957 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80090c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80090f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800912:	8b 45 18             	mov    0x18(%ebp),%eax
  800915:	ba 00 00 00 00       	mov    $0x0,%edx
  80091a:	52                   	push   %edx
  80091b:	50                   	push   %eax
  80091c:	ff 75 f4             	pushl  -0xc(%ebp)
  80091f:	ff 75 f0             	pushl  -0x10(%ebp)
  800922:	e8 71 13 00 00       	call   801c98 <__udivdi3>
  800927:	83 c4 10             	add    $0x10,%esp
  80092a:	83 ec 04             	sub    $0x4,%esp
  80092d:	ff 75 20             	pushl  0x20(%ebp)
  800930:	53                   	push   %ebx
  800931:	ff 75 18             	pushl  0x18(%ebp)
  800934:	52                   	push   %edx
  800935:	50                   	push   %eax
  800936:	ff 75 0c             	pushl  0xc(%ebp)
  800939:	ff 75 08             	pushl  0x8(%ebp)
  80093c:	e8 a1 ff ff ff       	call   8008e2 <printnum>
  800941:	83 c4 20             	add    $0x20,%esp
  800944:	eb 1a                	jmp    800960 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800946:	83 ec 08             	sub    $0x8,%esp
  800949:	ff 75 0c             	pushl  0xc(%ebp)
  80094c:	ff 75 20             	pushl  0x20(%ebp)
  80094f:	8b 45 08             	mov    0x8(%ebp),%eax
  800952:	ff d0                	call   *%eax
  800954:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800957:	ff 4d 1c             	decl   0x1c(%ebp)
  80095a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80095e:	7f e6                	jg     800946 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800960:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800963:	bb 00 00 00 00       	mov    $0x0,%ebx
  800968:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80096b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80096e:	53                   	push   %ebx
  80096f:	51                   	push   %ecx
  800970:	52                   	push   %edx
  800971:	50                   	push   %eax
  800972:	e8 31 14 00 00       	call   801da8 <__umoddi3>
  800977:	83 c4 10             	add    $0x10,%esp
  80097a:	05 94 26 80 00       	add    $0x802694,%eax
  80097f:	8a 00                	mov    (%eax),%al
  800981:	0f be c0             	movsbl %al,%eax
  800984:	83 ec 08             	sub    $0x8,%esp
  800987:	ff 75 0c             	pushl  0xc(%ebp)
  80098a:	50                   	push   %eax
  80098b:	8b 45 08             	mov    0x8(%ebp),%eax
  80098e:	ff d0                	call   *%eax
  800990:	83 c4 10             	add    $0x10,%esp
}
  800993:	90                   	nop
  800994:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800997:	c9                   	leave  
  800998:	c3                   	ret    

00800999 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800999:	55                   	push   %ebp
  80099a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80099c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009a0:	7e 1c                	jle    8009be <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8009a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a5:	8b 00                	mov    (%eax),%eax
  8009a7:	8d 50 08             	lea    0x8(%eax),%edx
  8009aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ad:	89 10                	mov    %edx,(%eax)
  8009af:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b2:	8b 00                	mov    (%eax),%eax
  8009b4:	83 e8 08             	sub    $0x8,%eax
  8009b7:	8b 50 04             	mov    0x4(%eax),%edx
  8009ba:	8b 00                	mov    (%eax),%eax
  8009bc:	eb 40                	jmp    8009fe <getuint+0x65>
	else if (lflag)
  8009be:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009c2:	74 1e                	je     8009e2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8009c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c7:	8b 00                	mov    (%eax),%eax
  8009c9:	8d 50 04             	lea    0x4(%eax),%edx
  8009cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cf:	89 10                	mov    %edx,(%eax)
  8009d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d4:	8b 00                	mov    (%eax),%eax
  8009d6:	83 e8 04             	sub    $0x4,%eax
  8009d9:	8b 00                	mov    (%eax),%eax
  8009db:	ba 00 00 00 00       	mov    $0x0,%edx
  8009e0:	eb 1c                	jmp    8009fe <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e5:	8b 00                	mov    (%eax),%eax
  8009e7:	8d 50 04             	lea    0x4(%eax),%edx
  8009ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ed:	89 10                	mov    %edx,(%eax)
  8009ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f2:	8b 00                	mov    (%eax),%eax
  8009f4:	83 e8 04             	sub    $0x4,%eax
  8009f7:	8b 00                	mov    (%eax),%eax
  8009f9:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009fe:	5d                   	pop    %ebp
  8009ff:	c3                   	ret    

00800a00 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800a00:	55                   	push   %ebp
  800a01:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a03:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a07:	7e 1c                	jle    800a25 <getint+0x25>
		return va_arg(*ap, long long);
  800a09:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0c:	8b 00                	mov    (%eax),%eax
  800a0e:	8d 50 08             	lea    0x8(%eax),%edx
  800a11:	8b 45 08             	mov    0x8(%ebp),%eax
  800a14:	89 10                	mov    %edx,(%eax)
  800a16:	8b 45 08             	mov    0x8(%ebp),%eax
  800a19:	8b 00                	mov    (%eax),%eax
  800a1b:	83 e8 08             	sub    $0x8,%eax
  800a1e:	8b 50 04             	mov    0x4(%eax),%edx
  800a21:	8b 00                	mov    (%eax),%eax
  800a23:	eb 38                	jmp    800a5d <getint+0x5d>
	else if (lflag)
  800a25:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a29:	74 1a                	je     800a45 <getint+0x45>
		return va_arg(*ap, long);
  800a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2e:	8b 00                	mov    (%eax),%eax
  800a30:	8d 50 04             	lea    0x4(%eax),%edx
  800a33:	8b 45 08             	mov    0x8(%ebp),%eax
  800a36:	89 10                	mov    %edx,(%eax)
  800a38:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3b:	8b 00                	mov    (%eax),%eax
  800a3d:	83 e8 04             	sub    $0x4,%eax
  800a40:	8b 00                	mov    (%eax),%eax
  800a42:	99                   	cltd   
  800a43:	eb 18                	jmp    800a5d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a45:	8b 45 08             	mov    0x8(%ebp),%eax
  800a48:	8b 00                	mov    (%eax),%eax
  800a4a:	8d 50 04             	lea    0x4(%eax),%edx
  800a4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a50:	89 10                	mov    %edx,(%eax)
  800a52:	8b 45 08             	mov    0x8(%ebp),%eax
  800a55:	8b 00                	mov    (%eax),%eax
  800a57:	83 e8 04             	sub    $0x4,%eax
  800a5a:	8b 00                	mov    (%eax),%eax
  800a5c:	99                   	cltd   
}
  800a5d:	5d                   	pop    %ebp
  800a5e:	c3                   	ret    

00800a5f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a5f:	55                   	push   %ebp
  800a60:	89 e5                	mov    %esp,%ebp
  800a62:	56                   	push   %esi
  800a63:	53                   	push   %ebx
  800a64:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a67:	eb 17                	jmp    800a80 <vprintfmt+0x21>
			if (ch == '\0')
  800a69:	85 db                	test   %ebx,%ebx
  800a6b:	0f 84 c1 03 00 00    	je     800e32 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a71:	83 ec 08             	sub    $0x8,%esp
  800a74:	ff 75 0c             	pushl  0xc(%ebp)
  800a77:	53                   	push   %ebx
  800a78:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7b:	ff d0                	call   *%eax
  800a7d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a80:	8b 45 10             	mov    0x10(%ebp),%eax
  800a83:	8d 50 01             	lea    0x1(%eax),%edx
  800a86:	89 55 10             	mov    %edx,0x10(%ebp)
  800a89:	8a 00                	mov    (%eax),%al
  800a8b:	0f b6 d8             	movzbl %al,%ebx
  800a8e:	83 fb 25             	cmp    $0x25,%ebx
  800a91:	75 d6                	jne    800a69 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a93:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a97:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a9e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800aa5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800aac:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ab3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab6:	8d 50 01             	lea    0x1(%eax),%edx
  800ab9:	89 55 10             	mov    %edx,0x10(%ebp)
  800abc:	8a 00                	mov    (%eax),%al
  800abe:	0f b6 d8             	movzbl %al,%ebx
  800ac1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ac4:	83 f8 5b             	cmp    $0x5b,%eax
  800ac7:	0f 87 3d 03 00 00    	ja     800e0a <vprintfmt+0x3ab>
  800acd:	8b 04 85 b8 26 80 00 	mov    0x8026b8(,%eax,4),%eax
  800ad4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ad6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ada:	eb d7                	jmp    800ab3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800adc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ae0:	eb d1                	jmp    800ab3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ae2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ae9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800aec:	89 d0                	mov    %edx,%eax
  800aee:	c1 e0 02             	shl    $0x2,%eax
  800af1:	01 d0                	add    %edx,%eax
  800af3:	01 c0                	add    %eax,%eax
  800af5:	01 d8                	add    %ebx,%eax
  800af7:	83 e8 30             	sub    $0x30,%eax
  800afa:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800afd:	8b 45 10             	mov    0x10(%ebp),%eax
  800b00:	8a 00                	mov    (%eax),%al
  800b02:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800b05:	83 fb 2f             	cmp    $0x2f,%ebx
  800b08:	7e 3e                	jle    800b48 <vprintfmt+0xe9>
  800b0a:	83 fb 39             	cmp    $0x39,%ebx
  800b0d:	7f 39                	jg     800b48 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b0f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800b12:	eb d5                	jmp    800ae9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800b14:	8b 45 14             	mov    0x14(%ebp),%eax
  800b17:	83 c0 04             	add    $0x4,%eax
  800b1a:	89 45 14             	mov    %eax,0x14(%ebp)
  800b1d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b20:	83 e8 04             	sub    $0x4,%eax
  800b23:	8b 00                	mov    (%eax),%eax
  800b25:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800b28:	eb 1f                	jmp    800b49 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800b2a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b2e:	79 83                	jns    800ab3 <vprintfmt+0x54>
				width = 0;
  800b30:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b37:	e9 77 ff ff ff       	jmp    800ab3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b3c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b43:	e9 6b ff ff ff       	jmp    800ab3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b48:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b49:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b4d:	0f 89 60 ff ff ff    	jns    800ab3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b56:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b59:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b60:	e9 4e ff ff ff       	jmp    800ab3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b65:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b68:	e9 46 ff ff ff       	jmp    800ab3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b6d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b70:	83 c0 04             	add    $0x4,%eax
  800b73:	89 45 14             	mov    %eax,0x14(%ebp)
  800b76:	8b 45 14             	mov    0x14(%ebp),%eax
  800b79:	83 e8 04             	sub    $0x4,%eax
  800b7c:	8b 00                	mov    (%eax),%eax
  800b7e:	83 ec 08             	sub    $0x8,%esp
  800b81:	ff 75 0c             	pushl  0xc(%ebp)
  800b84:	50                   	push   %eax
  800b85:	8b 45 08             	mov    0x8(%ebp),%eax
  800b88:	ff d0                	call   *%eax
  800b8a:	83 c4 10             	add    $0x10,%esp
			break;
  800b8d:	e9 9b 02 00 00       	jmp    800e2d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b92:	8b 45 14             	mov    0x14(%ebp),%eax
  800b95:	83 c0 04             	add    $0x4,%eax
  800b98:	89 45 14             	mov    %eax,0x14(%ebp)
  800b9b:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9e:	83 e8 04             	sub    $0x4,%eax
  800ba1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ba3:	85 db                	test   %ebx,%ebx
  800ba5:	79 02                	jns    800ba9 <vprintfmt+0x14a>
				err = -err;
  800ba7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ba9:	83 fb 64             	cmp    $0x64,%ebx
  800bac:	7f 0b                	jg     800bb9 <vprintfmt+0x15a>
  800bae:	8b 34 9d 00 25 80 00 	mov    0x802500(,%ebx,4),%esi
  800bb5:	85 f6                	test   %esi,%esi
  800bb7:	75 19                	jne    800bd2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800bb9:	53                   	push   %ebx
  800bba:	68 a5 26 80 00       	push   $0x8026a5
  800bbf:	ff 75 0c             	pushl  0xc(%ebp)
  800bc2:	ff 75 08             	pushl  0x8(%ebp)
  800bc5:	e8 70 02 00 00       	call   800e3a <printfmt>
  800bca:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800bcd:	e9 5b 02 00 00       	jmp    800e2d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800bd2:	56                   	push   %esi
  800bd3:	68 ae 26 80 00       	push   $0x8026ae
  800bd8:	ff 75 0c             	pushl  0xc(%ebp)
  800bdb:	ff 75 08             	pushl  0x8(%ebp)
  800bde:	e8 57 02 00 00       	call   800e3a <printfmt>
  800be3:	83 c4 10             	add    $0x10,%esp
			break;
  800be6:	e9 42 02 00 00       	jmp    800e2d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800beb:	8b 45 14             	mov    0x14(%ebp),%eax
  800bee:	83 c0 04             	add    $0x4,%eax
  800bf1:	89 45 14             	mov    %eax,0x14(%ebp)
  800bf4:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf7:	83 e8 04             	sub    $0x4,%eax
  800bfa:	8b 30                	mov    (%eax),%esi
  800bfc:	85 f6                	test   %esi,%esi
  800bfe:	75 05                	jne    800c05 <vprintfmt+0x1a6>
				p = "(null)";
  800c00:	be b1 26 80 00       	mov    $0x8026b1,%esi
			if (width > 0 && padc != '-')
  800c05:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c09:	7e 6d                	jle    800c78 <vprintfmt+0x219>
  800c0b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800c0f:	74 67                	je     800c78 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800c11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c14:	83 ec 08             	sub    $0x8,%esp
  800c17:	50                   	push   %eax
  800c18:	56                   	push   %esi
  800c19:	e8 1e 03 00 00       	call   800f3c <strnlen>
  800c1e:	83 c4 10             	add    $0x10,%esp
  800c21:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800c24:	eb 16                	jmp    800c3c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800c26:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800c2a:	83 ec 08             	sub    $0x8,%esp
  800c2d:	ff 75 0c             	pushl  0xc(%ebp)
  800c30:	50                   	push   %eax
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	ff d0                	call   *%eax
  800c36:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c39:	ff 4d e4             	decl   -0x1c(%ebp)
  800c3c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c40:	7f e4                	jg     800c26 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c42:	eb 34                	jmp    800c78 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c44:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c48:	74 1c                	je     800c66 <vprintfmt+0x207>
  800c4a:	83 fb 1f             	cmp    $0x1f,%ebx
  800c4d:	7e 05                	jle    800c54 <vprintfmt+0x1f5>
  800c4f:	83 fb 7e             	cmp    $0x7e,%ebx
  800c52:	7e 12                	jle    800c66 <vprintfmt+0x207>
					putch('?', putdat);
  800c54:	83 ec 08             	sub    $0x8,%esp
  800c57:	ff 75 0c             	pushl  0xc(%ebp)
  800c5a:	6a 3f                	push   $0x3f
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	ff d0                	call   *%eax
  800c61:	83 c4 10             	add    $0x10,%esp
  800c64:	eb 0f                	jmp    800c75 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c66:	83 ec 08             	sub    $0x8,%esp
  800c69:	ff 75 0c             	pushl  0xc(%ebp)
  800c6c:	53                   	push   %ebx
  800c6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c70:	ff d0                	call   *%eax
  800c72:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c75:	ff 4d e4             	decl   -0x1c(%ebp)
  800c78:	89 f0                	mov    %esi,%eax
  800c7a:	8d 70 01             	lea    0x1(%eax),%esi
  800c7d:	8a 00                	mov    (%eax),%al
  800c7f:	0f be d8             	movsbl %al,%ebx
  800c82:	85 db                	test   %ebx,%ebx
  800c84:	74 24                	je     800caa <vprintfmt+0x24b>
  800c86:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c8a:	78 b8                	js     800c44 <vprintfmt+0x1e5>
  800c8c:	ff 4d e0             	decl   -0x20(%ebp)
  800c8f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c93:	79 af                	jns    800c44 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c95:	eb 13                	jmp    800caa <vprintfmt+0x24b>
				putch(' ', putdat);
  800c97:	83 ec 08             	sub    $0x8,%esp
  800c9a:	ff 75 0c             	pushl  0xc(%ebp)
  800c9d:	6a 20                	push   $0x20
  800c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca2:	ff d0                	call   *%eax
  800ca4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ca7:	ff 4d e4             	decl   -0x1c(%ebp)
  800caa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cae:	7f e7                	jg     800c97 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800cb0:	e9 78 01 00 00       	jmp    800e2d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800cb5:	83 ec 08             	sub    $0x8,%esp
  800cb8:	ff 75 e8             	pushl  -0x18(%ebp)
  800cbb:	8d 45 14             	lea    0x14(%ebp),%eax
  800cbe:	50                   	push   %eax
  800cbf:	e8 3c fd ff ff       	call   800a00 <getint>
  800cc4:	83 c4 10             	add    $0x10,%esp
  800cc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cca:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ccd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd3:	85 d2                	test   %edx,%edx
  800cd5:	79 23                	jns    800cfa <vprintfmt+0x29b>
				putch('-', putdat);
  800cd7:	83 ec 08             	sub    $0x8,%esp
  800cda:	ff 75 0c             	pushl  0xc(%ebp)
  800cdd:	6a 2d                	push   $0x2d
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	ff d0                	call   *%eax
  800ce4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ce7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ced:	f7 d8                	neg    %eax
  800cef:	83 d2 00             	adc    $0x0,%edx
  800cf2:	f7 da                	neg    %edx
  800cf4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cf7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cfa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d01:	e9 bc 00 00 00       	jmp    800dc2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800d06:	83 ec 08             	sub    $0x8,%esp
  800d09:	ff 75 e8             	pushl  -0x18(%ebp)
  800d0c:	8d 45 14             	lea    0x14(%ebp),%eax
  800d0f:	50                   	push   %eax
  800d10:	e8 84 fc ff ff       	call   800999 <getuint>
  800d15:	83 c4 10             	add    $0x10,%esp
  800d18:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d1b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800d1e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800d25:	e9 98 00 00 00       	jmp    800dc2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800d2a:	83 ec 08             	sub    $0x8,%esp
  800d2d:	ff 75 0c             	pushl  0xc(%ebp)
  800d30:	6a 58                	push   $0x58
  800d32:	8b 45 08             	mov    0x8(%ebp),%eax
  800d35:	ff d0                	call   *%eax
  800d37:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d3a:	83 ec 08             	sub    $0x8,%esp
  800d3d:	ff 75 0c             	pushl  0xc(%ebp)
  800d40:	6a 58                	push   $0x58
  800d42:	8b 45 08             	mov    0x8(%ebp),%eax
  800d45:	ff d0                	call   *%eax
  800d47:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d4a:	83 ec 08             	sub    $0x8,%esp
  800d4d:	ff 75 0c             	pushl  0xc(%ebp)
  800d50:	6a 58                	push   $0x58
  800d52:	8b 45 08             	mov    0x8(%ebp),%eax
  800d55:	ff d0                	call   *%eax
  800d57:	83 c4 10             	add    $0x10,%esp
			break;
  800d5a:	e9 ce 00 00 00       	jmp    800e2d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d5f:	83 ec 08             	sub    $0x8,%esp
  800d62:	ff 75 0c             	pushl  0xc(%ebp)
  800d65:	6a 30                	push   $0x30
  800d67:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6a:	ff d0                	call   *%eax
  800d6c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d6f:	83 ec 08             	sub    $0x8,%esp
  800d72:	ff 75 0c             	pushl  0xc(%ebp)
  800d75:	6a 78                	push   $0x78
  800d77:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7a:	ff d0                	call   *%eax
  800d7c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d7f:	8b 45 14             	mov    0x14(%ebp),%eax
  800d82:	83 c0 04             	add    $0x4,%eax
  800d85:	89 45 14             	mov    %eax,0x14(%ebp)
  800d88:	8b 45 14             	mov    0x14(%ebp),%eax
  800d8b:	83 e8 04             	sub    $0x4,%eax
  800d8e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d90:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d93:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d9a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800da1:	eb 1f                	jmp    800dc2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800da3:	83 ec 08             	sub    $0x8,%esp
  800da6:	ff 75 e8             	pushl  -0x18(%ebp)
  800da9:	8d 45 14             	lea    0x14(%ebp),%eax
  800dac:	50                   	push   %eax
  800dad:	e8 e7 fb ff ff       	call   800999 <getuint>
  800db2:	83 c4 10             	add    $0x10,%esp
  800db5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800db8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800dbb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800dc2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800dc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800dc9:	83 ec 04             	sub    $0x4,%esp
  800dcc:	52                   	push   %edx
  800dcd:	ff 75 e4             	pushl  -0x1c(%ebp)
  800dd0:	50                   	push   %eax
  800dd1:	ff 75 f4             	pushl  -0xc(%ebp)
  800dd4:	ff 75 f0             	pushl  -0x10(%ebp)
  800dd7:	ff 75 0c             	pushl  0xc(%ebp)
  800dda:	ff 75 08             	pushl  0x8(%ebp)
  800ddd:	e8 00 fb ff ff       	call   8008e2 <printnum>
  800de2:	83 c4 20             	add    $0x20,%esp
			break;
  800de5:	eb 46                	jmp    800e2d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800de7:	83 ec 08             	sub    $0x8,%esp
  800dea:	ff 75 0c             	pushl  0xc(%ebp)
  800ded:	53                   	push   %ebx
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	ff d0                	call   *%eax
  800df3:	83 c4 10             	add    $0x10,%esp
			break;
  800df6:	eb 35                	jmp    800e2d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800df8:	c6 05 60 30 80 00 00 	movb   $0x0,0x803060
			break;
  800dff:	eb 2c                	jmp    800e2d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800e01:	c6 05 60 30 80 00 01 	movb   $0x1,0x803060
			break;
  800e08:	eb 23                	jmp    800e2d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800e0a:	83 ec 08             	sub    $0x8,%esp
  800e0d:	ff 75 0c             	pushl  0xc(%ebp)
  800e10:	6a 25                	push   $0x25
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	ff d0                	call   *%eax
  800e17:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800e1a:	ff 4d 10             	decl   0x10(%ebp)
  800e1d:	eb 03                	jmp    800e22 <vprintfmt+0x3c3>
  800e1f:	ff 4d 10             	decl   0x10(%ebp)
  800e22:	8b 45 10             	mov    0x10(%ebp),%eax
  800e25:	48                   	dec    %eax
  800e26:	8a 00                	mov    (%eax),%al
  800e28:	3c 25                	cmp    $0x25,%al
  800e2a:	75 f3                	jne    800e1f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800e2c:	90                   	nop
		}
	}
  800e2d:	e9 35 fc ff ff       	jmp    800a67 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e32:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e33:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e36:	5b                   	pop    %ebx
  800e37:	5e                   	pop    %esi
  800e38:	5d                   	pop    %ebp
  800e39:	c3                   	ret    

00800e3a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e3a:	55                   	push   %ebp
  800e3b:	89 e5                	mov    %esp,%ebp
  800e3d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e40:	8d 45 10             	lea    0x10(%ebp),%eax
  800e43:	83 c0 04             	add    $0x4,%eax
  800e46:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e49:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4c:	ff 75 f4             	pushl  -0xc(%ebp)
  800e4f:	50                   	push   %eax
  800e50:	ff 75 0c             	pushl  0xc(%ebp)
  800e53:	ff 75 08             	pushl  0x8(%ebp)
  800e56:	e8 04 fc ff ff       	call   800a5f <vprintfmt>
  800e5b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e5e:	90                   	nop
  800e5f:	c9                   	leave  
  800e60:	c3                   	ret    

00800e61 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e61:	55                   	push   %ebp
  800e62:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e67:	8b 40 08             	mov    0x8(%eax),%eax
  800e6a:	8d 50 01             	lea    0x1(%eax),%edx
  800e6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e70:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e76:	8b 10                	mov    (%eax),%edx
  800e78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7b:	8b 40 04             	mov    0x4(%eax),%eax
  800e7e:	39 c2                	cmp    %eax,%edx
  800e80:	73 12                	jae    800e94 <sprintputch+0x33>
		*b->buf++ = ch;
  800e82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e85:	8b 00                	mov    (%eax),%eax
  800e87:	8d 48 01             	lea    0x1(%eax),%ecx
  800e8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e8d:	89 0a                	mov    %ecx,(%edx)
  800e8f:	8b 55 08             	mov    0x8(%ebp),%edx
  800e92:	88 10                	mov    %dl,(%eax)
}
  800e94:	90                   	nop
  800e95:	5d                   	pop    %ebp
  800e96:	c3                   	ret    

00800e97 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e97:	55                   	push   %ebp
  800e98:	89 e5                	mov    %esp,%ebp
  800e9a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ea3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eac:	01 d0                	add    %edx,%eax
  800eae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800eb1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800eb8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ebc:	74 06                	je     800ec4 <vsnprintf+0x2d>
  800ebe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ec2:	7f 07                	jg     800ecb <vsnprintf+0x34>
		return -E_INVAL;
  800ec4:	b8 03 00 00 00       	mov    $0x3,%eax
  800ec9:	eb 20                	jmp    800eeb <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ecb:	ff 75 14             	pushl  0x14(%ebp)
  800ece:	ff 75 10             	pushl  0x10(%ebp)
  800ed1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ed4:	50                   	push   %eax
  800ed5:	68 61 0e 80 00       	push   $0x800e61
  800eda:	e8 80 fb ff ff       	call   800a5f <vprintfmt>
  800edf:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ee2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ee5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ee8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800eeb:	c9                   	leave  
  800eec:	c3                   	ret    

00800eed <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800eed:	55                   	push   %ebp
  800eee:	89 e5                	mov    %esp,%ebp
  800ef0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ef3:	8d 45 10             	lea    0x10(%ebp),%eax
  800ef6:	83 c0 04             	add    $0x4,%eax
  800ef9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800efc:	8b 45 10             	mov    0x10(%ebp),%eax
  800eff:	ff 75 f4             	pushl  -0xc(%ebp)
  800f02:	50                   	push   %eax
  800f03:	ff 75 0c             	pushl  0xc(%ebp)
  800f06:	ff 75 08             	pushl  0x8(%ebp)
  800f09:	e8 89 ff ff ff       	call   800e97 <vsnprintf>
  800f0e:	83 c4 10             	add    $0x10,%esp
  800f11:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800f14:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800f17:	c9                   	leave  
  800f18:	c3                   	ret    

00800f19 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800f19:	55                   	push   %ebp
  800f1a:	89 e5                	mov    %esp,%ebp
  800f1c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800f1f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f26:	eb 06                	jmp    800f2e <strlen+0x15>
		n++;
  800f28:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800f2b:	ff 45 08             	incl   0x8(%ebp)
  800f2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f31:	8a 00                	mov    (%eax),%al
  800f33:	84 c0                	test   %al,%al
  800f35:	75 f1                	jne    800f28 <strlen+0xf>
		n++;
	return n;
  800f37:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f3a:	c9                   	leave  
  800f3b:	c3                   	ret    

00800f3c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f3c:	55                   	push   %ebp
  800f3d:	89 e5                	mov    %esp,%ebp
  800f3f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f42:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f49:	eb 09                	jmp    800f54 <strnlen+0x18>
		n++;
  800f4b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f4e:	ff 45 08             	incl   0x8(%ebp)
  800f51:	ff 4d 0c             	decl   0xc(%ebp)
  800f54:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f58:	74 09                	je     800f63 <strnlen+0x27>
  800f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5d:	8a 00                	mov    (%eax),%al
  800f5f:	84 c0                	test   %al,%al
  800f61:	75 e8                	jne    800f4b <strnlen+0xf>
		n++;
	return n;
  800f63:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f66:	c9                   	leave  
  800f67:	c3                   	ret    

00800f68 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f68:	55                   	push   %ebp
  800f69:	89 e5                	mov    %esp,%ebp
  800f6b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f74:	90                   	nop
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	8d 50 01             	lea    0x1(%eax),%edx
  800f7b:	89 55 08             	mov    %edx,0x8(%ebp)
  800f7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f81:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f84:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f87:	8a 12                	mov    (%edx),%dl
  800f89:	88 10                	mov    %dl,(%eax)
  800f8b:	8a 00                	mov    (%eax),%al
  800f8d:	84 c0                	test   %al,%al
  800f8f:	75 e4                	jne    800f75 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f91:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f94:	c9                   	leave  
  800f95:	c3                   	ret    

00800f96 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f96:	55                   	push   %ebp
  800f97:	89 e5                	mov    %esp,%ebp
  800f99:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800fa2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800fa9:	eb 1f                	jmp    800fca <strncpy+0x34>
		*dst++ = *src;
  800fab:	8b 45 08             	mov    0x8(%ebp),%eax
  800fae:	8d 50 01             	lea    0x1(%eax),%edx
  800fb1:	89 55 08             	mov    %edx,0x8(%ebp)
  800fb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fb7:	8a 12                	mov    (%edx),%dl
  800fb9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800fbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbe:	8a 00                	mov    (%eax),%al
  800fc0:	84 c0                	test   %al,%al
  800fc2:	74 03                	je     800fc7 <strncpy+0x31>
			src++;
  800fc4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800fc7:	ff 45 fc             	incl   -0x4(%ebp)
  800fca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fcd:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fd0:	72 d9                	jb     800fab <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fd5:	c9                   	leave  
  800fd6:	c3                   	ret    

00800fd7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fd7:	55                   	push   %ebp
  800fd8:	89 e5                	mov    %esp,%ebp
  800fda:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fe3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe7:	74 30                	je     801019 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fe9:	eb 16                	jmp    801001 <strlcpy+0x2a>
			*dst++ = *src++;
  800feb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fee:	8d 50 01             	lea    0x1(%eax),%edx
  800ff1:	89 55 08             	mov    %edx,0x8(%ebp)
  800ff4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ff7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ffa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ffd:	8a 12                	mov    (%edx),%dl
  800fff:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801001:	ff 4d 10             	decl   0x10(%ebp)
  801004:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801008:	74 09                	je     801013 <strlcpy+0x3c>
  80100a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100d:	8a 00                	mov    (%eax),%al
  80100f:	84 c0                	test   %al,%al
  801011:	75 d8                	jne    800feb <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801019:	8b 55 08             	mov    0x8(%ebp),%edx
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	29 c2                	sub    %eax,%edx
  801021:	89 d0                	mov    %edx,%eax
}
  801023:	c9                   	leave  
  801024:	c3                   	ret    

00801025 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801025:	55                   	push   %ebp
  801026:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801028:	eb 06                	jmp    801030 <strcmp+0xb>
		p++, q++;
  80102a:	ff 45 08             	incl   0x8(%ebp)
  80102d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801030:	8b 45 08             	mov    0x8(%ebp),%eax
  801033:	8a 00                	mov    (%eax),%al
  801035:	84 c0                	test   %al,%al
  801037:	74 0e                	je     801047 <strcmp+0x22>
  801039:	8b 45 08             	mov    0x8(%ebp),%eax
  80103c:	8a 10                	mov    (%eax),%dl
  80103e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801041:	8a 00                	mov    (%eax),%al
  801043:	38 c2                	cmp    %al,%dl
  801045:	74 e3                	je     80102a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801047:	8b 45 08             	mov    0x8(%ebp),%eax
  80104a:	8a 00                	mov    (%eax),%al
  80104c:	0f b6 d0             	movzbl %al,%edx
  80104f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801052:	8a 00                	mov    (%eax),%al
  801054:	0f b6 c0             	movzbl %al,%eax
  801057:	29 c2                	sub    %eax,%edx
  801059:	89 d0                	mov    %edx,%eax
}
  80105b:	5d                   	pop    %ebp
  80105c:	c3                   	ret    

0080105d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80105d:	55                   	push   %ebp
  80105e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801060:	eb 09                	jmp    80106b <strncmp+0xe>
		n--, p++, q++;
  801062:	ff 4d 10             	decl   0x10(%ebp)
  801065:	ff 45 08             	incl   0x8(%ebp)
  801068:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80106b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80106f:	74 17                	je     801088 <strncmp+0x2b>
  801071:	8b 45 08             	mov    0x8(%ebp),%eax
  801074:	8a 00                	mov    (%eax),%al
  801076:	84 c0                	test   %al,%al
  801078:	74 0e                	je     801088 <strncmp+0x2b>
  80107a:	8b 45 08             	mov    0x8(%ebp),%eax
  80107d:	8a 10                	mov    (%eax),%dl
  80107f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801082:	8a 00                	mov    (%eax),%al
  801084:	38 c2                	cmp    %al,%dl
  801086:	74 da                	je     801062 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801088:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80108c:	75 07                	jne    801095 <strncmp+0x38>
		return 0;
  80108e:	b8 00 00 00 00       	mov    $0x0,%eax
  801093:	eb 14                	jmp    8010a9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
  801098:	8a 00                	mov    (%eax),%al
  80109a:	0f b6 d0             	movzbl %al,%edx
  80109d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a0:	8a 00                	mov    (%eax),%al
  8010a2:	0f b6 c0             	movzbl %al,%eax
  8010a5:	29 c2                	sub    %eax,%edx
  8010a7:	89 d0                	mov    %edx,%eax
}
  8010a9:	5d                   	pop    %ebp
  8010aa:	c3                   	ret    

008010ab <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8010ab:	55                   	push   %ebp
  8010ac:	89 e5                	mov    %esp,%ebp
  8010ae:	83 ec 04             	sub    $0x4,%esp
  8010b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010b7:	eb 12                	jmp    8010cb <strchr+0x20>
		if (*s == c)
  8010b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bc:	8a 00                	mov    (%eax),%al
  8010be:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010c1:	75 05                	jne    8010c8 <strchr+0x1d>
			return (char *) s;
  8010c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c6:	eb 11                	jmp    8010d9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8010c8:	ff 45 08             	incl   0x8(%ebp)
  8010cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ce:	8a 00                	mov    (%eax),%al
  8010d0:	84 c0                	test   %al,%al
  8010d2:	75 e5                	jne    8010b9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010d4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010d9:	c9                   	leave  
  8010da:	c3                   	ret    

008010db <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010db:	55                   	push   %ebp
  8010dc:	89 e5                	mov    %esp,%ebp
  8010de:	83 ec 04             	sub    $0x4,%esp
  8010e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010e7:	eb 0d                	jmp    8010f6 <strfind+0x1b>
		if (*s == c)
  8010e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ec:	8a 00                	mov    (%eax),%al
  8010ee:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010f1:	74 0e                	je     801101 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010f3:	ff 45 08             	incl   0x8(%ebp)
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f9:	8a 00                	mov    (%eax),%al
  8010fb:	84 c0                	test   %al,%al
  8010fd:	75 ea                	jne    8010e9 <strfind+0xe>
  8010ff:	eb 01                	jmp    801102 <strfind+0x27>
		if (*s == c)
			break;
  801101:	90                   	nop
	return (char *) s;
  801102:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801105:	c9                   	leave  
  801106:	c3                   	ret    

00801107 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801107:	55                   	push   %ebp
  801108:	89 e5                	mov    %esp,%ebp
  80110a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
  801110:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801113:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801117:	76 63                	jbe    80117c <memset+0x75>
		uint64 data_block = c;
  801119:	8b 45 0c             	mov    0xc(%ebp),%eax
  80111c:	99                   	cltd   
  80111d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801120:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801123:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801126:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801129:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80112d:	c1 e0 08             	shl    $0x8,%eax
  801130:	09 45 f0             	or     %eax,-0x10(%ebp)
  801133:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801136:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801139:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80113c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801140:	c1 e0 10             	shl    $0x10,%eax
  801143:	09 45 f0             	or     %eax,-0x10(%ebp)
  801146:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801149:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80114f:	89 c2                	mov    %eax,%edx
  801151:	b8 00 00 00 00       	mov    $0x0,%eax
  801156:	09 45 f0             	or     %eax,-0x10(%ebp)
  801159:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80115c:	eb 18                	jmp    801176 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80115e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801161:	8d 41 08             	lea    0x8(%ecx),%eax
  801164:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801167:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80116a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80116d:	89 01                	mov    %eax,(%ecx)
  80116f:	89 51 04             	mov    %edx,0x4(%ecx)
  801172:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801176:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80117a:	77 e2                	ja     80115e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80117c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801180:	74 23                	je     8011a5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801182:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801185:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801188:	eb 0e                	jmp    801198 <memset+0x91>
			*p8++ = (uint8)c;
  80118a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80118d:	8d 50 01             	lea    0x1(%eax),%edx
  801190:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801193:	8b 55 0c             	mov    0xc(%ebp),%edx
  801196:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801198:	8b 45 10             	mov    0x10(%ebp),%eax
  80119b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80119e:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a1:	85 c0                	test   %eax,%eax
  8011a3:	75 e5                	jne    80118a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8011a5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011a8:	c9                   	leave  
  8011a9:	c3                   	ret    

008011aa <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8011aa:	55                   	push   %ebp
  8011ab:	89 e5                	mov    %esp,%ebp
  8011ad:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8011b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8011b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8011bc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011c0:	76 24                	jbe    8011e6 <memcpy+0x3c>
		while(n >= 8){
  8011c2:	eb 1c                	jmp    8011e0 <memcpy+0x36>
			*d64 = *s64;
  8011c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c7:	8b 50 04             	mov    0x4(%eax),%edx
  8011ca:	8b 00                	mov    (%eax),%eax
  8011cc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011cf:	89 01                	mov    %eax,(%ecx)
  8011d1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011d4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011d8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011dc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011e0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011e4:	77 de                	ja     8011c4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011e6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ea:	74 31                	je     80121d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ef:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011f8:	eb 16                	jmp    801210 <memcpy+0x66>
			*d8++ = *s8++;
  8011fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011fd:	8d 50 01             	lea    0x1(%eax),%edx
  801200:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801203:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801206:	8d 4a 01             	lea    0x1(%edx),%ecx
  801209:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80120c:	8a 12                	mov    (%edx),%dl
  80120e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801210:	8b 45 10             	mov    0x10(%ebp),%eax
  801213:	8d 50 ff             	lea    -0x1(%eax),%edx
  801216:	89 55 10             	mov    %edx,0x10(%ebp)
  801219:	85 c0                	test   %eax,%eax
  80121b:	75 dd                	jne    8011fa <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80121d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801220:	c9                   	leave  
  801221:	c3                   	ret    

00801222 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801222:	55                   	push   %ebp
  801223:	89 e5                	mov    %esp,%ebp
  801225:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801228:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80122e:	8b 45 08             	mov    0x8(%ebp),%eax
  801231:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801234:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801237:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80123a:	73 50                	jae    80128c <memmove+0x6a>
  80123c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123f:	8b 45 10             	mov    0x10(%ebp),%eax
  801242:	01 d0                	add    %edx,%eax
  801244:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801247:	76 43                	jbe    80128c <memmove+0x6a>
		s += n;
  801249:	8b 45 10             	mov    0x10(%ebp),%eax
  80124c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80124f:	8b 45 10             	mov    0x10(%ebp),%eax
  801252:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801255:	eb 10                	jmp    801267 <memmove+0x45>
			*--d = *--s;
  801257:	ff 4d f8             	decl   -0x8(%ebp)
  80125a:	ff 4d fc             	decl   -0x4(%ebp)
  80125d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801260:	8a 10                	mov    (%eax),%dl
  801262:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801265:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801267:	8b 45 10             	mov    0x10(%ebp),%eax
  80126a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80126d:	89 55 10             	mov    %edx,0x10(%ebp)
  801270:	85 c0                	test   %eax,%eax
  801272:	75 e3                	jne    801257 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801274:	eb 23                	jmp    801299 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801276:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801279:	8d 50 01             	lea    0x1(%eax),%edx
  80127c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80127f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801282:	8d 4a 01             	lea    0x1(%edx),%ecx
  801285:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801288:	8a 12                	mov    (%edx),%dl
  80128a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80128c:	8b 45 10             	mov    0x10(%ebp),%eax
  80128f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801292:	89 55 10             	mov    %edx,0x10(%ebp)
  801295:	85 c0                	test   %eax,%eax
  801297:	75 dd                	jne    801276 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801299:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80129c:	c9                   	leave  
  80129d:	c3                   	ret    

0080129e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80129e:	55                   	push   %ebp
  80129f:	89 e5                	mov    %esp,%ebp
  8012a1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8012a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8012aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ad:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8012b0:	eb 2a                	jmp    8012dc <memcmp+0x3e>
		if (*s1 != *s2)
  8012b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012b5:	8a 10                	mov    (%eax),%dl
  8012b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ba:	8a 00                	mov    (%eax),%al
  8012bc:	38 c2                	cmp    %al,%dl
  8012be:	74 16                	je     8012d6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8012c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	0f b6 d0             	movzbl %al,%edx
  8012c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012cb:	8a 00                	mov    (%eax),%al
  8012cd:	0f b6 c0             	movzbl %al,%eax
  8012d0:	29 c2                	sub    %eax,%edx
  8012d2:	89 d0                	mov    %edx,%eax
  8012d4:	eb 18                	jmp    8012ee <memcmp+0x50>
		s1++, s2++;
  8012d6:	ff 45 fc             	incl   -0x4(%ebp)
  8012d9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8012df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8012e5:	85 c0                	test   %eax,%eax
  8012e7:	75 c9                	jne    8012b2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012e9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012ee:	c9                   	leave  
  8012ef:	c3                   	ret    

008012f0 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012f0:	55                   	push   %ebp
  8012f1:	89 e5                	mov    %esp,%ebp
  8012f3:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012f6:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012fc:	01 d0                	add    %edx,%eax
  8012fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801301:	eb 15                	jmp    801318 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	8a 00                	mov    (%eax),%al
  801308:	0f b6 d0             	movzbl %al,%edx
  80130b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130e:	0f b6 c0             	movzbl %al,%eax
  801311:	39 c2                	cmp    %eax,%edx
  801313:	74 0d                	je     801322 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801315:	ff 45 08             	incl   0x8(%ebp)
  801318:	8b 45 08             	mov    0x8(%ebp),%eax
  80131b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80131e:	72 e3                	jb     801303 <memfind+0x13>
  801320:	eb 01                	jmp    801323 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801322:	90                   	nop
	return (void *) s;
  801323:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801326:	c9                   	leave  
  801327:	c3                   	ret    

00801328 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801328:	55                   	push   %ebp
  801329:	89 e5                	mov    %esp,%ebp
  80132b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80132e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801335:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80133c:	eb 03                	jmp    801341 <strtol+0x19>
		s++;
  80133e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801341:	8b 45 08             	mov    0x8(%ebp),%eax
  801344:	8a 00                	mov    (%eax),%al
  801346:	3c 20                	cmp    $0x20,%al
  801348:	74 f4                	je     80133e <strtol+0x16>
  80134a:	8b 45 08             	mov    0x8(%ebp),%eax
  80134d:	8a 00                	mov    (%eax),%al
  80134f:	3c 09                	cmp    $0x9,%al
  801351:	74 eb                	je     80133e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801353:	8b 45 08             	mov    0x8(%ebp),%eax
  801356:	8a 00                	mov    (%eax),%al
  801358:	3c 2b                	cmp    $0x2b,%al
  80135a:	75 05                	jne    801361 <strtol+0x39>
		s++;
  80135c:	ff 45 08             	incl   0x8(%ebp)
  80135f:	eb 13                	jmp    801374 <strtol+0x4c>
	else if (*s == '-')
  801361:	8b 45 08             	mov    0x8(%ebp),%eax
  801364:	8a 00                	mov    (%eax),%al
  801366:	3c 2d                	cmp    $0x2d,%al
  801368:	75 0a                	jne    801374 <strtol+0x4c>
		s++, neg = 1;
  80136a:	ff 45 08             	incl   0x8(%ebp)
  80136d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801374:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801378:	74 06                	je     801380 <strtol+0x58>
  80137a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80137e:	75 20                	jne    8013a0 <strtol+0x78>
  801380:	8b 45 08             	mov    0x8(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	3c 30                	cmp    $0x30,%al
  801387:	75 17                	jne    8013a0 <strtol+0x78>
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	40                   	inc    %eax
  80138d:	8a 00                	mov    (%eax),%al
  80138f:	3c 78                	cmp    $0x78,%al
  801391:	75 0d                	jne    8013a0 <strtol+0x78>
		s += 2, base = 16;
  801393:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801397:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80139e:	eb 28                	jmp    8013c8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8013a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013a4:	75 15                	jne    8013bb <strtol+0x93>
  8013a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a9:	8a 00                	mov    (%eax),%al
  8013ab:	3c 30                	cmp    $0x30,%al
  8013ad:	75 0c                	jne    8013bb <strtol+0x93>
		s++, base = 8;
  8013af:	ff 45 08             	incl   0x8(%ebp)
  8013b2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8013b9:	eb 0d                	jmp    8013c8 <strtol+0xa0>
	else if (base == 0)
  8013bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013bf:	75 07                	jne    8013c8 <strtol+0xa0>
		base = 10;
  8013c1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8013c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cb:	8a 00                	mov    (%eax),%al
  8013cd:	3c 2f                	cmp    $0x2f,%al
  8013cf:	7e 19                	jle    8013ea <strtol+0xc2>
  8013d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d4:	8a 00                	mov    (%eax),%al
  8013d6:	3c 39                	cmp    $0x39,%al
  8013d8:	7f 10                	jg     8013ea <strtol+0xc2>
			dig = *s - '0';
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	8a 00                	mov    (%eax),%al
  8013df:	0f be c0             	movsbl %al,%eax
  8013e2:	83 e8 30             	sub    $0x30,%eax
  8013e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013e8:	eb 42                	jmp    80142c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ed:	8a 00                	mov    (%eax),%al
  8013ef:	3c 60                	cmp    $0x60,%al
  8013f1:	7e 19                	jle    80140c <strtol+0xe4>
  8013f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f6:	8a 00                	mov    (%eax),%al
  8013f8:	3c 7a                	cmp    $0x7a,%al
  8013fa:	7f 10                	jg     80140c <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	8a 00                	mov    (%eax),%al
  801401:	0f be c0             	movsbl %al,%eax
  801404:	83 e8 57             	sub    $0x57,%eax
  801407:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80140a:	eb 20                	jmp    80142c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80140c:	8b 45 08             	mov    0x8(%ebp),%eax
  80140f:	8a 00                	mov    (%eax),%al
  801411:	3c 40                	cmp    $0x40,%al
  801413:	7e 39                	jle    80144e <strtol+0x126>
  801415:	8b 45 08             	mov    0x8(%ebp),%eax
  801418:	8a 00                	mov    (%eax),%al
  80141a:	3c 5a                	cmp    $0x5a,%al
  80141c:	7f 30                	jg     80144e <strtol+0x126>
			dig = *s - 'A' + 10;
  80141e:	8b 45 08             	mov    0x8(%ebp),%eax
  801421:	8a 00                	mov    (%eax),%al
  801423:	0f be c0             	movsbl %al,%eax
  801426:	83 e8 37             	sub    $0x37,%eax
  801429:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80142c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80142f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801432:	7d 19                	jge    80144d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801434:	ff 45 08             	incl   0x8(%ebp)
  801437:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80143e:	89 c2                	mov    %eax,%edx
  801440:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801443:	01 d0                	add    %edx,%eax
  801445:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801448:	e9 7b ff ff ff       	jmp    8013c8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80144d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80144e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801452:	74 08                	je     80145c <strtol+0x134>
		*endptr = (char *) s;
  801454:	8b 45 0c             	mov    0xc(%ebp),%eax
  801457:	8b 55 08             	mov    0x8(%ebp),%edx
  80145a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80145c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801460:	74 07                	je     801469 <strtol+0x141>
  801462:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801465:	f7 d8                	neg    %eax
  801467:	eb 03                	jmp    80146c <strtol+0x144>
  801469:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80146c:	c9                   	leave  
  80146d:	c3                   	ret    

0080146e <ltostr>:

void
ltostr(long value, char *str)
{
  80146e:	55                   	push   %ebp
  80146f:	89 e5                	mov    %esp,%ebp
  801471:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801474:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80147b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801482:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801486:	79 13                	jns    80149b <ltostr+0x2d>
	{
		neg = 1;
  801488:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80148f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801492:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801495:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801498:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80149b:	8b 45 08             	mov    0x8(%ebp),%eax
  80149e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8014a3:	99                   	cltd   
  8014a4:	f7 f9                	idiv   %ecx
  8014a6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8014a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ac:	8d 50 01             	lea    0x1(%eax),%edx
  8014af:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8014b2:	89 c2                	mov    %eax,%edx
  8014b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b7:	01 d0                	add    %edx,%eax
  8014b9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014bc:	83 c2 30             	add    $0x30,%edx
  8014bf:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8014c1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8014c4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8014c9:	f7 e9                	imul   %ecx
  8014cb:	c1 fa 02             	sar    $0x2,%edx
  8014ce:	89 c8                	mov    %ecx,%eax
  8014d0:	c1 f8 1f             	sar    $0x1f,%eax
  8014d3:	29 c2                	sub    %eax,%edx
  8014d5:	89 d0                	mov    %edx,%eax
  8014d7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014da:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014de:	75 bb                	jne    80149b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014e0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ea:	48                   	dec    %eax
  8014eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014ee:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014f2:	74 3d                	je     801531 <ltostr+0xc3>
		start = 1 ;
  8014f4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014fb:	eb 34                	jmp    801531 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014fd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801500:	8b 45 0c             	mov    0xc(%ebp),%eax
  801503:	01 d0                	add    %edx,%eax
  801505:	8a 00                	mov    (%eax),%al
  801507:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80150a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	01 c2                	add    %eax,%edx
  801512:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801515:	8b 45 0c             	mov    0xc(%ebp),%eax
  801518:	01 c8                	add    %ecx,%eax
  80151a:	8a 00                	mov    (%eax),%al
  80151c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80151e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801521:	8b 45 0c             	mov    0xc(%ebp),%eax
  801524:	01 c2                	add    %eax,%edx
  801526:	8a 45 eb             	mov    -0x15(%ebp),%al
  801529:	88 02                	mov    %al,(%edx)
		start++ ;
  80152b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80152e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801531:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801534:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801537:	7c c4                	jl     8014fd <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801539:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80153c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153f:	01 d0                	add    %edx,%eax
  801541:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801544:	90                   	nop
  801545:	c9                   	leave  
  801546:	c3                   	ret    

00801547 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801547:	55                   	push   %ebp
  801548:	89 e5                	mov    %esp,%ebp
  80154a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80154d:	ff 75 08             	pushl  0x8(%ebp)
  801550:	e8 c4 f9 ff ff       	call   800f19 <strlen>
  801555:	83 c4 04             	add    $0x4,%esp
  801558:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80155b:	ff 75 0c             	pushl  0xc(%ebp)
  80155e:	e8 b6 f9 ff ff       	call   800f19 <strlen>
  801563:	83 c4 04             	add    $0x4,%esp
  801566:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801569:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801570:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801577:	eb 17                	jmp    801590 <strcconcat+0x49>
		final[s] = str1[s] ;
  801579:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157c:	8b 45 10             	mov    0x10(%ebp),%eax
  80157f:	01 c2                	add    %eax,%edx
  801581:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	01 c8                	add    %ecx,%eax
  801589:	8a 00                	mov    (%eax),%al
  80158b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80158d:	ff 45 fc             	incl   -0x4(%ebp)
  801590:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801593:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801596:	7c e1                	jl     801579 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801598:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80159f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8015a6:	eb 1f                	jmp    8015c7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8015a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ab:	8d 50 01             	lea    0x1(%eax),%edx
  8015ae:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8015b1:	89 c2                	mov    %eax,%edx
  8015b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b6:	01 c2                	add    %eax,%edx
  8015b8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015be:	01 c8                	add    %ecx,%eax
  8015c0:	8a 00                	mov    (%eax),%al
  8015c2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8015c4:	ff 45 f8             	incl   -0x8(%ebp)
  8015c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ca:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015cd:	7c d9                	jl     8015a8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8015cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d5:	01 d0                	add    %edx,%eax
  8015d7:	c6 00 00             	movb   $0x0,(%eax)
}
  8015da:	90                   	nop
  8015db:	c9                   	leave  
  8015dc:	c3                   	ret    

008015dd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015dd:	55                   	push   %ebp
  8015de:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8015ec:	8b 00                	mov    (%eax),%eax
  8015ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f8:	01 d0                	add    %edx,%eax
  8015fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801600:	eb 0c                	jmp    80160e <strsplit+0x31>
			*string++ = 0;
  801602:	8b 45 08             	mov    0x8(%ebp),%eax
  801605:	8d 50 01             	lea    0x1(%eax),%edx
  801608:	89 55 08             	mov    %edx,0x8(%ebp)
  80160b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80160e:	8b 45 08             	mov    0x8(%ebp),%eax
  801611:	8a 00                	mov    (%eax),%al
  801613:	84 c0                	test   %al,%al
  801615:	74 18                	je     80162f <strsplit+0x52>
  801617:	8b 45 08             	mov    0x8(%ebp),%eax
  80161a:	8a 00                	mov    (%eax),%al
  80161c:	0f be c0             	movsbl %al,%eax
  80161f:	50                   	push   %eax
  801620:	ff 75 0c             	pushl  0xc(%ebp)
  801623:	e8 83 fa ff ff       	call   8010ab <strchr>
  801628:	83 c4 08             	add    $0x8,%esp
  80162b:	85 c0                	test   %eax,%eax
  80162d:	75 d3                	jne    801602 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80162f:	8b 45 08             	mov    0x8(%ebp),%eax
  801632:	8a 00                	mov    (%eax),%al
  801634:	84 c0                	test   %al,%al
  801636:	74 5a                	je     801692 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801638:	8b 45 14             	mov    0x14(%ebp),%eax
  80163b:	8b 00                	mov    (%eax),%eax
  80163d:	83 f8 0f             	cmp    $0xf,%eax
  801640:	75 07                	jne    801649 <strsplit+0x6c>
		{
			return 0;
  801642:	b8 00 00 00 00       	mov    $0x0,%eax
  801647:	eb 66                	jmp    8016af <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801649:	8b 45 14             	mov    0x14(%ebp),%eax
  80164c:	8b 00                	mov    (%eax),%eax
  80164e:	8d 48 01             	lea    0x1(%eax),%ecx
  801651:	8b 55 14             	mov    0x14(%ebp),%edx
  801654:	89 0a                	mov    %ecx,(%edx)
  801656:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80165d:	8b 45 10             	mov    0x10(%ebp),%eax
  801660:	01 c2                	add    %eax,%edx
  801662:	8b 45 08             	mov    0x8(%ebp),%eax
  801665:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801667:	eb 03                	jmp    80166c <strsplit+0x8f>
			string++;
  801669:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80166c:	8b 45 08             	mov    0x8(%ebp),%eax
  80166f:	8a 00                	mov    (%eax),%al
  801671:	84 c0                	test   %al,%al
  801673:	74 8b                	je     801600 <strsplit+0x23>
  801675:	8b 45 08             	mov    0x8(%ebp),%eax
  801678:	8a 00                	mov    (%eax),%al
  80167a:	0f be c0             	movsbl %al,%eax
  80167d:	50                   	push   %eax
  80167e:	ff 75 0c             	pushl  0xc(%ebp)
  801681:	e8 25 fa ff ff       	call   8010ab <strchr>
  801686:	83 c4 08             	add    $0x8,%esp
  801689:	85 c0                	test   %eax,%eax
  80168b:	74 dc                	je     801669 <strsplit+0x8c>
			string++;
	}
  80168d:	e9 6e ff ff ff       	jmp    801600 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801692:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801693:	8b 45 14             	mov    0x14(%ebp),%eax
  801696:	8b 00                	mov    (%eax),%eax
  801698:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80169f:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a2:	01 d0                	add    %edx,%eax
  8016a4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8016aa:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8016af:	c9                   	leave  
  8016b0:	c3                   	ret    

008016b1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8016b1:	55                   	push   %ebp
  8016b2:	89 e5                	mov    %esp,%ebp
  8016b4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8016b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8016bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016c4:	eb 4a                	jmp    801710 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8016c6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	01 c2                	add    %eax,%edx
  8016ce:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d4:	01 c8                	add    %ecx,%eax
  8016d6:	8a 00                	mov    (%eax),%al
  8016d8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e0:	01 d0                	add    %edx,%eax
  8016e2:	8a 00                	mov    (%eax),%al
  8016e4:	3c 40                	cmp    $0x40,%al
  8016e6:	7e 25                	jle    80170d <str2lower+0x5c>
  8016e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ee:	01 d0                	add    %edx,%eax
  8016f0:	8a 00                	mov    (%eax),%al
  8016f2:	3c 5a                	cmp    $0x5a,%al
  8016f4:	7f 17                	jg     80170d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fc:	01 d0                	add    %edx,%eax
  8016fe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801701:	8b 55 08             	mov    0x8(%ebp),%edx
  801704:	01 ca                	add    %ecx,%edx
  801706:	8a 12                	mov    (%edx),%dl
  801708:	83 c2 20             	add    $0x20,%edx
  80170b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80170d:	ff 45 fc             	incl   -0x4(%ebp)
  801710:	ff 75 0c             	pushl  0xc(%ebp)
  801713:	e8 01 f8 ff ff       	call   800f19 <strlen>
  801718:	83 c4 04             	add    $0x4,%esp
  80171b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80171e:	7f a6                	jg     8016c6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801720:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801723:	c9                   	leave  
  801724:	c3                   	ret    

00801725 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801725:	55                   	push   %ebp
  801726:	89 e5                	mov    %esp,%ebp
  801728:	57                   	push   %edi
  801729:	56                   	push   %esi
  80172a:	53                   	push   %ebx
  80172b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80172e:	8b 45 08             	mov    0x8(%ebp),%eax
  801731:	8b 55 0c             	mov    0xc(%ebp),%edx
  801734:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801737:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80173a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80173d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801740:	cd 30                	int    $0x30
  801742:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801745:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801748:	83 c4 10             	add    $0x10,%esp
  80174b:	5b                   	pop    %ebx
  80174c:	5e                   	pop    %esi
  80174d:	5f                   	pop    %edi
  80174e:	5d                   	pop    %ebp
  80174f:	c3                   	ret    

00801750 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801750:	55                   	push   %ebp
  801751:	89 e5                	mov    %esp,%ebp
  801753:	83 ec 04             	sub    $0x4,%esp
  801756:	8b 45 10             	mov    0x10(%ebp),%eax
  801759:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80175c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80175f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801763:	8b 45 08             	mov    0x8(%ebp),%eax
  801766:	6a 00                	push   $0x0
  801768:	51                   	push   %ecx
  801769:	52                   	push   %edx
  80176a:	ff 75 0c             	pushl  0xc(%ebp)
  80176d:	50                   	push   %eax
  80176e:	6a 00                	push   $0x0
  801770:	e8 b0 ff ff ff       	call   801725 <syscall>
  801775:	83 c4 18             	add    $0x18,%esp
}
  801778:	90                   	nop
  801779:	c9                   	leave  
  80177a:	c3                   	ret    

0080177b <sys_cgetc>:

int
sys_cgetc(void)
{
  80177b:	55                   	push   %ebp
  80177c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80177e:	6a 00                	push   $0x0
  801780:	6a 00                	push   $0x0
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 02                	push   $0x2
  80178a:	e8 96 ff ff ff       	call   801725 <syscall>
  80178f:	83 c4 18             	add    $0x18,%esp
}
  801792:	c9                   	leave  
  801793:	c3                   	ret    

00801794 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801794:	55                   	push   %ebp
  801795:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801797:	6a 00                	push   $0x0
  801799:	6a 00                	push   $0x0
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 03                	push   $0x3
  8017a3:	e8 7d ff ff ff       	call   801725 <syscall>
  8017a8:	83 c4 18             	add    $0x18,%esp
}
  8017ab:	90                   	nop
  8017ac:	c9                   	leave  
  8017ad:	c3                   	ret    

008017ae <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8017ae:	55                   	push   %ebp
  8017af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 00                	push   $0x0
  8017b5:	6a 00                	push   $0x0
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 04                	push   $0x4
  8017bd:	e8 63 ff ff ff       	call   801725 <syscall>
  8017c2:	83 c4 18             	add    $0x18,%esp
}
  8017c5:	90                   	nop
  8017c6:	c9                   	leave  
  8017c7:	c3                   	ret    

008017c8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8017c8:	55                   	push   %ebp
  8017c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8017cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d1:	6a 00                	push   $0x0
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	52                   	push   %edx
  8017d8:	50                   	push   %eax
  8017d9:	6a 08                	push   $0x8
  8017db:	e8 45 ff ff ff       	call   801725 <syscall>
  8017e0:	83 c4 18             	add    $0x18,%esp
}
  8017e3:	c9                   	leave  
  8017e4:	c3                   	ret    

008017e5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017e5:	55                   	push   %ebp
  8017e6:	89 e5                	mov    %esp,%ebp
  8017e8:	56                   	push   %esi
  8017e9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017ea:	8b 75 18             	mov    0x18(%ebp),%esi
  8017ed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017f0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f9:	56                   	push   %esi
  8017fa:	53                   	push   %ebx
  8017fb:	51                   	push   %ecx
  8017fc:	52                   	push   %edx
  8017fd:	50                   	push   %eax
  8017fe:	6a 09                	push   $0x9
  801800:	e8 20 ff ff ff       	call   801725 <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
}
  801808:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80180b:	5b                   	pop    %ebx
  80180c:	5e                   	pop    %esi
  80180d:	5d                   	pop    %ebp
  80180e:	c3                   	ret    

0080180f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80180f:	55                   	push   %ebp
  801810:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	ff 75 08             	pushl  0x8(%ebp)
  80181d:	6a 0a                	push   $0xa
  80181f:	e8 01 ff ff ff       	call   801725 <syscall>
  801824:	83 c4 18             	add    $0x18,%esp
}
  801827:	c9                   	leave  
  801828:	c3                   	ret    

00801829 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801829:	55                   	push   %ebp
  80182a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	ff 75 0c             	pushl  0xc(%ebp)
  801835:	ff 75 08             	pushl  0x8(%ebp)
  801838:	6a 0b                	push   $0xb
  80183a:	e8 e6 fe ff ff       	call   801725 <syscall>
  80183f:	83 c4 18             	add    $0x18,%esp
}
  801842:	c9                   	leave  
  801843:	c3                   	ret    

00801844 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801844:	55                   	push   %ebp
  801845:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	6a 0c                	push   $0xc
  801853:	e8 cd fe ff ff       	call   801725 <syscall>
  801858:	83 c4 18             	add    $0x18,%esp
}
  80185b:	c9                   	leave  
  80185c:	c3                   	ret    

0080185d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80185d:	55                   	push   %ebp
  80185e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	6a 0d                	push   $0xd
  80186c:	e8 b4 fe ff ff       	call   801725 <syscall>
  801871:	83 c4 18             	add    $0x18,%esp
}
  801874:	c9                   	leave  
  801875:	c3                   	ret    

00801876 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801876:	55                   	push   %ebp
  801877:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 0e                	push   $0xe
  801885:	e8 9b fe ff ff       	call   801725 <syscall>
  80188a:	83 c4 18             	add    $0x18,%esp
}
  80188d:	c9                   	leave  
  80188e:	c3                   	ret    

0080188f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80188f:	55                   	push   %ebp
  801890:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801892:	6a 00                	push   $0x0
  801894:	6a 00                	push   $0x0
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 0f                	push   $0xf
  80189e:	e8 82 fe ff ff       	call   801725 <syscall>
  8018a3:	83 c4 18             	add    $0x18,%esp
}
  8018a6:	c9                   	leave  
  8018a7:	c3                   	ret    

008018a8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8018a8:	55                   	push   %ebp
  8018a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	ff 75 08             	pushl  0x8(%ebp)
  8018b6:	6a 10                	push   $0x10
  8018b8:	e8 68 fe ff ff       	call   801725 <syscall>
  8018bd:	83 c4 18             	add    $0x18,%esp
}
  8018c0:	c9                   	leave  
  8018c1:	c3                   	ret    

008018c2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8018c2:	55                   	push   %ebp
  8018c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8018c5:	6a 00                	push   $0x0
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 11                	push   $0x11
  8018d1:	e8 4f fe ff ff       	call   801725 <syscall>
  8018d6:	83 c4 18             	add    $0x18,%esp
}
  8018d9:	90                   	nop
  8018da:	c9                   	leave  
  8018db:	c3                   	ret    

008018dc <sys_cputc>:

void
sys_cputc(const char c)
{
  8018dc:	55                   	push   %ebp
  8018dd:	89 e5                	mov    %esp,%ebp
  8018df:	83 ec 04             	sub    $0x4,%esp
  8018e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018e8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 00                	push   $0x0
  8018f2:	6a 00                	push   $0x0
  8018f4:	50                   	push   %eax
  8018f5:	6a 01                	push   $0x1
  8018f7:	e8 29 fe ff ff       	call   801725 <syscall>
  8018fc:	83 c4 18             	add    $0x18,%esp
}
  8018ff:	90                   	nop
  801900:	c9                   	leave  
  801901:	c3                   	ret    

00801902 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801902:	55                   	push   %ebp
  801903:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	6a 00                	push   $0x0
  80190f:	6a 14                	push   $0x14
  801911:	e8 0f fe ff ff       	call   801725 <syscall>
  801916:	83 c4 18             	add    $0x18,%esp
}
  801919:	90                   	nop
  80191a:	c9                   	leave  
  80191b:	c3                   	ret    

0080191c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80191c:	55                   	push   %ebp
  80191d:	89 e5                	mov    %esp,%ebp
  80191f:	83 ec 04             	sub    $0x4,%esp
  801922:	8b 45 10             	mov    0x10(%ebp),%eax
  801925:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801928:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80192b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80192f:	8b 45 08             	mov    0x8(%ebp),%eax
  801932:	6a 00                	push   $0x0
  801934:	51                   	push   %ecx
  801935:	52                   	push   %edx
  801936:	ff 75 0c             	pushl  0xc(%ebp)
  801939:	50                   	push   %eax
  80193a:	6a 15                	push   $0x15
  80193c:	e8 e4 fd ff ff       	call   801725 <syscall>
  801941:	83 c4 18             	add    $0x18,%esp
}
  801944:	c9                   	leave  
  801945:	c3                   	ret    

00801946 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801946:	55                   	push   %ebp
  801947:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801949:	8b 55 10             	mov    0x10(%ebp),%edx
  80194c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	52                   	push   %edx
  801954:	50                   	push   %eax
  801955:	ff 75 08             	pushl  0x8(%ebp)
  801958:	6a 16                	push   $0x16
  80195a:	e8 c6 fd ff ff       	call   801725 <syscall>
  80195f:	83 c4 18             	add    $0x18,%esp
}
  801962:	c9                   	leave  
  801963:	c3                   	ret    

00801964 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801964:	55                   	push   %ebp
  801965:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801967:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196a:	8b 45 08             	mov    0x8(%ebp),%eax
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	52                   	push   %edx
  801974:	50                   	push   %eax
  801975:	6a 17                	push   $0x17
  801977:	e8 a9 fd ff ff       	call   801725 <syscall>
  80197c:	83 c4 18             	add    $0x18,%esp
}
  80197f:	c9                   	leave  
  801980:	c3                   	ret    

00801981 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801981:	55                   	push   %ebp
  801982:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801984:	8b 55 0c             	mov    0xc(%ebp),%edx
  801987:	8b 45 08             	mov    0x8(%ebp),%eax
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	52                   	push   %edx
  801991:	50                   	push   %eax
  801992:	6a 18                	push   $0x18
  801994:	e8 8c fd ff ff       	call   801725 <syscall>
  801999:	83 c4 18             	add    $0x18,%esp
}
  80199c:	c9                   	leave  
  80199d:	c3                   	ret    

0080199e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80199e:	55                   	push   %ebp
  80199f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8019a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a4:	6a 00                	push   $0x0
  8019a6:	ff 75 14             	pushl  0x14(%ebp)
  8019a9:	ff 75 10             	pushl  0x10(%ebp)
  8019ac:	ff 75 0c             	pushl  0xc(%ebp)
  8019af:	50                   	push   %eax
  8019b0:	6a 19                	push   $0x19
  8019b2:	e8 6e fd ff ff       	call   801725 <syscall>
  8019b7:	83 c4 18             	add    $0x18,%esp
}
  8019ba:	c9                   	leave  
  8019bb:	c3                   	ret    

008019bc <sys_run_env>:

void sys_run_env(int32 envId)
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8019bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 00                	push   $0x0
  8019ca:	50                   	push   %eax
  8019cb:	6a 1a                	push   $0x1a
  8019cd:	e8 53 fd ff ff       	call   801725 <syscall>
  8019d2:	83 c4 18             	add    $0x18,%esp
}
  8019d5:	90                   	nop
  8019d6:	c9                   	leave  
  8019d7:	c3                   	ret    

008019d8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019d8:	55                   	push   %ebp
  8019d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019db:	8b 45 08             	mov    0x8(%ebp),%eax
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	50                   	push   %eax
  8019e7:	6a 1b                	push   $0x1b
  8019e9:	e8 37 fd ff ff       	call   801725 <syscall>
  8019ee:	83 c4 18             	add    $0x18,%esp
}
  8019f1:	c9                   	leave  
  8019f2:	c3                   	ret    

008019f3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019f3:	55                   	push   %ebp
  8019f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 05                	push   $0x5
  801a02:	e8 1e fd ff ff       	call   801725 <syscall>
  801a07:	83 c4 18             	add    $0x18,%esp
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 06                	push   $0x6
  801a1b:	e8 05 fd ff ff       	call   801725 <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
}
  801a23:	c9                   	leave  
  801a24:	c3                   	ret    

00801a25 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801a25:	55                   	push   %ebp
  801a26:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	6a 00                	push   $0x0
  801a32:	6a 07                	push   $0x7
  801a34:	e8 ec fc ff ff       	call   801725 <syscall>
  801a39:	83 c4 18             	add    $0x18,%esp
}
  801a3c:	c9                   	leave  
  801a3d:	c3                   	ret    

00801a3e <sys_exit_env>:


void sys_exit_env(void)
{
  801a3e:	55                   	push   %ebp
  801a3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	6a 00                	push   $0x0
  801a4b:	6a 1c                	push   $0x1c
  801a4d:	e8 d3 fc ff ff       	call   801725 <syscall>
  801a52:	83 c4 18             	add    $0x18,%esp
}
  801a55:	90                   	nop
  801a56:	c9                   	leave  
  801a57:	c3                   	ret    

00801a58 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a58:	55                   	push   %ebp
  801a59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 00                	push   $0x0
  801a5f:	ff 75 10             	pushl  0x10(%ebp)
  801a62:	ff 75 0c             	pushl  0xc(%ebp)
  801a65:	ff 75 08             	pushl  0x8(%ebp)
  801a68:	6a 13                	push   $0x13
  801a6a:	e8 b6 fc ff ff       	call   801725 <syscall>
  801a6f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a72:	90                   	nop
}
  801a73:	c9                   	leave  
  801a74:	c3                   	ret    

00801a75 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a75:	55                   	push   %ebp
  801a76:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a78:	6a 00                	push   $0x0
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	6a 1e                	push   $0x1e
  801a84:	e8 9c fc ff ff       	call   801725 <syscall>
  801a89:	83 c4 18             	add    $0x18,%esp
}
  801a8c:	c9                   	leave  
  801a8d:	c3                   	ret    

00801a8e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a8e:	55                   	push   %ebp
  801a8f:	89 e5                	mov    %esp,%ebp
  801a91:	83 ec 04             	sub    $0x4,%esp
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a9a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a9e:	6a 00                	push   $0x0
  801aa0:	6a 00                	push   $0x0
  801aa2:	6a 00                	push   $0x0
  801aa4:	6a 00                	push   $0x0
  801aa6:	50                   	push   %eax
  801aa7:	6a 1f                	push   $0x1f
  801aa9:	e8 77 fc ff ff       	call   801725 <syscall>
  801aae:	83 c4 18             	add    $0x18,%esp
	return ;
  801ab1:	90                   	nop
}
  801ab2:	c9                   	leave  
  801ab3:	c3                   	ret    

00801ab4 <rsttst>:
void rsttst()
{
  801ab4:	55                   	push   %ebp
  801ab5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 00                	push   $0x0
  801abb:	6a 00                	push   $0x0
  801abd:	6a 00                	push   $0x0
  801abf:	6a 00                	push   $0x0
  801ac1:	6a 21                	push   $0x21
  801ac3:	e8 5d fc ff ff       	call   801725 <syscall>
  801ac8:	83 c4 18             	add    $0x18,%esp
	return ;
  801acb:	90                   	nop
}
  801acc:	c9                   	leave  
  801acd:	c3                   	ret    

00801ace <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ace:	55                   	push   %ebp
  801acf:	89 e5                	mov    %esp,%ebp
  801ad1:	83 ec 04             	sub    $0x4,%esp
  801ad4:	8b 45 14             	mov    0x14(%ebp),%eax
  801ad7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ada:	8b 55 18             	mov    0x18(%ebp),%edx
  801add:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ae1:	52                   	push   %edx
  801ae2:	50                   	push   %eax
  801ae3:	ff 75 10             	pushl  0x10(%ebp)
  801ae6:	ff 75 0c             	pushl  0xc(%ebp)
  801ae9:	ff 75 08             	pushl  0x8(%ebp)
  801aec:	6a 20                	push   $0x20
  801aee:	e8 32 fc ff ff       	call   801725 <syscall>
  801af3:	83 c4 18             	add    $0x18,%esp
	return ;
  801af6:	90                   	nop
}
  801af7:	c9                   	leave  
  801af8:	c3                   	ret    

00801af9 <chktst>:
void chktst(uint32 n)
{
  801af9:	55                   	push   %ebp
  801afa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801afc:	6a 00                	push   $0x0
  801afe:	6a 00                	push   $0x0
  801b00:	6a 00                	push   $0x0
  801b02:	6a 00                	push   $0x0
  801b04:	ff 75 08             	pushl  0x8(%ebp)
  801b07:	6a 22                	push   $0x22
  801b09:	e8 17 fc ff ff       	call   801725 <syscall>
  801b0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801b11:	90                   	nop
}
  801b12:	c9                   	leave  
  801b13:	c3                   	ret    

00801b14 <inctst>:

void inctst()
{
  801b14:	55                   	push   %ebp
  801b15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801b17:	6a 00                	push   $0x0
  801b19:	6a 00                	push   $0x0
  801b1b:	6a 00                	push   $0x0
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 00                	push   $0x0
  801b21:	6a 23                	push   $0x23
  801b23:	e8 fd fb ff ff       	call   801725 <syscall>
  801b28:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2b:	90                   	nop
}
  801b2c:	c9                   	leave  
  801b2d:	c3                   	ret    

00801b2e <gettst>:
uint32 gettst()
{
  801b2e:	55                   	push   %ebp
  801b2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b31:	6a 00                	push   $0x0
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 00                	push   $0x0
  801b39:	6a 00                	push   $0x0
  801b3b:	6a 24                	push   $0x24
  801b3d:	e8 e3 fb ff ff       	call   801725 <syscall>
  801b42:	83 c4 18             	add    $0x18,%esp
}
  801b45:	c9                   	leave  
  801b46:	c3                   	ret    

00801b47 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b47:	55                   	push   %ebp
  801b48:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	6a 00                	push   $0x0
  801b52:	6a 00                	push   $0x0
  801b54:	6a 25                	push   $0x25
  801b56:	e8 ca fb ff ff       	call   801725 <syscall>
  801b5b:	83 c4 18             	add    $0x18,%esp
  801b5e:	a3 84 00 81 00       	mov    %eax,0x810084
	return uheapPlaceStrategy ;
  801b63:	a1 84 00 81 00       	mov    0x810084,%eax
}
  801b68:	c9                   	leave  
  801b69:	c3                   	ret    

00801b6a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b6a:	55                   	push   %ebp
  801b6b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b70:	a3 84 00 81 00       	mov    %eax,0x810084
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b75:	6a 00                	push   $0x0
  801b77:	6a 00                	push   $0x0
  801b79:	6a 00                	push   $0x0
  801b7b:	6a 00                	push   $0x0
  801b7d:	ff 75 08             	pushl  0x8(%ebp)
  801b80:	6a 26                	push   $0x26
  801b82:	e8 9e fb ff ff       	call   801725 <syscall>
  801b87:	83 c4 18             	add    $0x18,%esp
	return ;
  801b8a:	90                   	nop
}
  801b8b:	c9                   	leave  
  801b8c:	c3                   	ret    

00801b8d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b8d:	55                   	push   %ebp
  801b8e:	89 e5                	mov    %esp,%ebp
  801b90:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b91:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b94:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b97:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9d:	6a 00                	push   $0x0
  801b9f:	53                   	push   %ebx
  801ba0:	51                   	push   %ecx
  801ba1:	52                   	push   %edx
  801ba2:	50                   	push   %eax
  801ba3:	6a 27                	push   $0x27
  801ba5:	e8 7b fb ff ff       	call   801725 <syscall>
  801baa:	83 c4 18             	add    $0x18,%esp
}
  801bad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801bb0:	c9                   	leave  
  801bb1:	c3                   	ret    

00801bb2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801bb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bbb:	6a 00                	push   $0x0
  801bbd:	6a 00                	push   $0x0
  801bbf:	6a 00                	push   $0x0
  801bc1:	52                   	push   %edx
  801bc2:	50                   	push   %eax
  801bc3:	6a 28                	push   $0x28
  801bc5:	e8 5b fb ff ff       	call   801725 <syscall>
  801bca:	83 c4 18             	add    $0x18,%esp
}
  801bcd:	c9                   	leave  
  801bce:	c3                   	ret    

00801bcf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801bcf:	55                   	push   %ebp
  801bd0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801bd2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801bd5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdb:	6a 00                	push   $0x0
  801bdd:	51                   	push   %ecx
  801bde:	ff 75 10             	pushl  0x10(%ebp)
  801be1:	52                   	push   %edx
  801be2:	50                   	push   %eax
  801be3:	6a 29                	push   $0x29
  801be5:	e8 3b fb ff ff       	call   801725 <syscall>
  801bea:	83 c4 18             	add    $0x18,%esp
}
  801bed:	c9                   	leave  
  801bee:	c3                   	ret    

00801bef <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bef:	55                   	push   %ebp
  801bf0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bf2:	6a 00                	push   $0x0
  801bf4:	6a 00                	push   $0x0
  801bf6:	ff 75 10             	pushl  0x10(%ebp)
  801bf9:	ff 75 0c             	pushl  0xc(%ebp)
  801bfc:	ff 75 08             	pushl  0x8(%ebp)
  801bff:	6a 12                	push   $0x12
  801c01:	e8 1f fb ff ff       	call   801725 <syscall>
  801c06:	83 c4 18             	add    $0x18,%esp
	return ;
  801c09:	90                   	nop
}
  801c0a:	c9                   	leave  
  801c0b:	c3                   	ret    

00801c0c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801c0c:	55                   	push   %ebp
  801c0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801c0f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c12:	8b 45 08             	mov    0x8(%ebp),%eax
  801c15:	6a 00                	push   $0x0
  801c17:	6a 00                	push   $0x0
  801c19:	6a 00                	push   $0x0
  801c1b:	52                   	push   %edx
  801c1c:	50                   	push   %eax
  801c1d:	6a 2a                	push   $0x2a
  801c1f:	e8 01 fb ff ff       	call   801725 <syscall>
  801c24:	83 c4 18             	add    $0x18,%esp
	return;
  801c27:	90                   	nop
}
  801c28:	c9                   	leave  
  801c29:	c3                   	ret    

00801c2a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801c2a:	55                   	push   %ebp
  801c2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801c2d:	6a 00                	push   $0x0
  801c2f:	6a 00                	push   $0x0
  801c31:	6a 00                	push   $0x0
  801c33:	6a 00                	push   $0x0
  801c35:	6a 00                	push   $0x0
  801c37:	6a 2b                	push   $0x2b
  801c39:	e8 e7 fa ff ff       	call   801725 <syscall>
  801c3e:	83 c4 18             	add    $0x18,%esp
}
  801c41:	c9                   	leave  
  801c42:	c3                   	ret    

00801c43 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c43:	55                   	push   %ebp
  801c44:	89 e5                	mov    %esp,%ebp
  801c46:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c49:	83 ec 04             	sub    $0x4,%esp
  801c4c:	68 28 28 80 00       	push   $0x802828
  801c51:	68 0a 01 00 00       	push   $0x10a
  801c56:	68 38 28 80 00       	push   $0x802838
  801c5b:	e8 12 e9 ff ff       	call   800572 <_panic>

00801c60 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c60:	55                   	push   %ebp
  801c61:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c63:	6a 00                	push   $0x0
  801c65:	6a 00                	push   $0x0
  801c67:	6a 00                	push   $0x0
  801c69:	ff 75 0c             	pushl  0xc(%ebp)
  801c6c:	ff 75 08             	pushl  0x8(%ebp)
  801c6f:	6a 33                	push   $0x33
  801c71:	e8 af fa ff ff       	call   801725 <syscall>
  801c76:	83 c4 18             	add    $0x18,%esp
	return;
  801c79:	90                   	nop
}
  801c7a:	c9                   	leave  
  801c7b:	c3                   	ret    

00801c7c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c7c:	55                   	push   %ebp
  801c7d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c7f:	6a 00                	push   $0x0
  801c81:	6a 00                	push   $0x0
  801c83:	6a 00                	push   $0x0
  801c85:	ff 75 0c             	pushl  0xc(%ebp)
  801c88:	ff 75 08             	pushl  0x8(%ebp)
  801c8b:	6a 34                	push   $0x34
  801c8d:	e8 93 fa ff ff       	call   801725 <syscall>
  801c92:	83 c4 18             	add    $0x18,%esp
	return ;
  801c95:	90                   	nop
}
  801c96:	c9                   	leave  
  801c97:	c3                   	ret    

00801c98 <__udivdi3>:
  801c98:	55                   	push   %ebp
  801c99:	57                   	push   %edi
  801c9a:	56                   	push   %esi
  801c9b:	53                   	push   %ebx
  801c9c:	83 ec 1c             	sub    $0x1c,%esp
  801c9f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ca3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ca7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801caf:	89 ca                	mov    %ecx,%edx
  801cb1:	89 f8                	mov    %edi,%eax
  801cb3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cb7:	85 f6                	test   %esi,%esi
  801cb9:	75 2d                	jne    801ce8 <__udivdi3+0x50>
  801cbb:	39 cf                	cmp    %ecx,%edi
  801cbd:	77 65                	ja     801d24 <__udivdi3+0x8c>
  801cbf:	89 fd                	mov    %edi,%ebp
  801cc1:	85 ff                	test   %edi,%edi
  801cc3:	75 0b                	jne    801cd0 <__udivdi3+0x38>
  801cc5:	b8 01 00 00 00       	mov    $0x1,%eax
  801cca:	31 d2                	xor    %edx,%edx
  801ccc:	f7 f7                	div    %edi
  801cce:	89 c5                	mov    %eax,%ebp
  801cd0:	31 d2                	xor    %edx,%edx
  801cd2:	89 c8                	mov    %ecx,%eax
  801cd4:	f7 f5                	div    %ebp
  801cd6:	89 c1                	mov    %eax,%ecx
  801cd8:	89 d8                	mov    %ebx,%eax
  801cda:	f7 f5                	div    %ebp
  801cdc:	89 cf                	mov    %ecx,%edi
  801cde:	89 fa                	mov    %edi,%edx
  801ce0:	83 c4 1c             	add    $0x1c,%esp
  801ce3:	5b                   	pop    %ebx
  801ce4:	5e                   	pop    %esi
  801ce5:	5f                   	pop    %edi
  801ce6:	5d                   	pop    %ebp
  801ce7:	c3                   	ret    
  801ce8:	39 ce                	cmp    %ecx,%esi
  801cea:	77 28                	ja     801d14 <__udivdi3+0x7c>
  801cec:	0f bd fe             	bsr    %esi,%edi
  801cef:	83 f7 1f             	xor    $0x1f,%edi
  801cf2:	75 40                	jne    801d34 <__udivdi3+0x9c>
  801cf4:	39 ce                	cmp    %ecx,%esi
  801cf6:	72 0a                	jb     801d02 <__udivdi3+0x6a>
  801cf8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801cfc:	0f 87 9e 00 00 00    	ja     801da0 <__udivdi3+0x108>
  801d02:	b8 01 00 00 00       	mov    $0x1,%eax
  801d07:	89 fa                	mov    %edi,%edx
  801d09:	83 c4 1c             	add    $0x1c,%esp
  801d0c:	5b                   	pop    %ebx
  801d0d:	5e                   	pop    %esi
  801d0e:	5f                   	pop    %edi
  801d0f:	5d                   	pop    %ebp
  801d10:	c3                   	ret    
  801d11:	8d 76 00             	lea    0x0(%esi),%esi
  801d14:	31 ff                	xor    %edi,%edi
  801d16:	31 c0                	xor    %eax,%eax
  801d18:	89 fa                	mov    %edi,%edx
  801d1a:	83 c4 1c             	add    $0x1c,%esp
  801d1d:	5b                   	pop    %ebx
  801d1e:	5e                   	pop    %esi
  801d1f:	5f                   	pop    %edi
  801d20:	5d                   	pop    %ebp
  801d21:	c3                   	ret    
  801d22:	66 90                	xchg   %ax,%ax
  801d24:	89 d8                	mov    %ebx,%eax
  801d26:	f7 f7                	div    %edi
  801d28:	31 ff                	xor    %edi,%edi
  801d2a:	89 fa                	mov    %edi,%edx
  801d2c:	83 c4 1c             	add    $0x1c,%esp
  801d2f:	5b                   	pop    %ebx
  801d30:	5e                   	pop    %esi
  801d31:	5f                   	pop    %edi
  801d32:	5d                   	pop    %ebp
  801d33:	c3                   	ret    
  801d34:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d39:	89 eb                	mov    %ebp,%ebx
  801d3b:	29 fb                	sub    %edi,%ebx
  801d3d:	89 f9                	mov    %edi,%ecx
  801d3f:	d3 e6                	shl    %cl,%esi
  801d41:	89 c5                	mov    %eax,%ebp
  801d43:	88 d9                	mov    %bl,%cl
  801d45:	d3 ed                	shr    %cl,%ebp
  801d47:	89 e9                	mov    %ebp,%ecx
  801d49:	09 f1                	or     %esi,%ecx
  801d4b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d4f:	89 f9                	mov    %edi,%ecx
  801d51:	d3 e0                	shl    %cl,%eax
  801d53:	89 c5                	mov    %eax,%ebp
  801d55:	89 d6                	mov    %edx,%esi
  801d57:	88 d9                	mov    %bl,%cl
  801d59:	d3 ee                	shr    %cl,%esi
  801d5b:	89 f9                	mov    %edi,%ecx
  801d5d:	d3 e2                	shl    %cl,%edx
  801d5f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d63:	88 d9                	mov    %bl,%cl
  801d65:	d3 e8                	shr    %cl,%eax
  801d67:	09 c2                	or     %eax,%edx
  801d69:	89 d0                	mov    %edx,%eax
  801d6b:	89 f2                	mov    %esi,%edx
  801d6d:	f7 74 24 0c          	divl   0xc(%esp)
  801d71:	89 d6                	mov    %edx,%esi
  801d73:	89 c3                	mov    %eax,%ebx
  801d75:	f7 e5                	mul    %ebp
  801d77:	39 d6                	cmp    %edx,%esi
  801d79:	72 19                	jb     801d94 <__udivdi3+0xfc>
  801d7b:	74 0b                	je     801d88 <__udivdi3+0xf0>
  801d7d:	89 d8                	mov    %ebx,%eax
  801d7f:	31 ff                	xor    %edi,%edi
  801d81:	e9 58 ff ff ff       	jmp    801cde <__udivdi3+0x46>
  801d86:	66 90                	xchg   %ax,%ax
  801d88:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d8c:	89 f9                	mov    %edi,%ecx
  801d8e:	d3 e2                	shl    %cl,%edx
  801d90:	39 c2                	cmp    %eax,%edx
  801d92:	73 e9                	jae    801d7d <__udivdi3+0xe5>
  801d94:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d97:	31 ff                	xor    %edi,%edi
  801d99:	e9 40 ff ff ff       	jmp    801cde <__udivdi3+0x46>
  801d9e:	66 90                	xchg   %ax,%ax
  801da0:	31 c0                	xor    %eax,%eax
  801da2:	e9 37 ff ff ff       	jmp    801cde <__udivdi3+0x46>
  801da7:	90                   	nop

00801da8 <__umoddi3>:
  801da8:	55                   	push   %ebp
  801da9:	57                   	push   %edi
  801daa:	56                   	push   %esi
  801dab:	53                   	push   %ebx
  801dac:	83 ec 1c             	sub    $0x1c,%esp
  801daf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801db3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801db7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801dbb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801dbf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801dc3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801dc7:	89 f3                	mov    %esi,%ebx
  801dc9:	89 fa                	mov    %edi,%edx
  801dcb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801dcf:	89 34 24             	mov    %esi,(%esp)
  801dd2:	85 c0                	test   %eax,%eax
  801dd4:	75 1a                	jne    801df0 <__umoddi3+0x48>
  801dd6:	39 f7                	cmp    %esi,%edi
  801dd8:	0f 86 a2 00 00 00    	jbe    801e80 <__umoddi3+0xd8>
  801dde:	89 c8                	mov    %ecx,%eax
  801de0:	89 f2                	mov    %esi,%edx
  801de2:	f7 f7                	div    %edi
  801de4:	89 d0                	mov    %edx,%eax
  801de6:	31 d2                	xor    %edx,%edx
  801de8:	83 c4 1c             	add    $0x1c,%esp
  801deb:	5b                   	pop    %ebx
  801dec:	5e                   	pop    %esi
  801ded:	5f                   	pop    %edi
  801dee:	5d                   	pop    %ebp
  801def:	c3                   	ret    
  801df0:	39 f0                	cmp    %esi,%eax
  801df2:	0f 87 ac 00 00 00    	ja     801ea4 <__umoddi3+0xfc>
  801df8:	0f bd e8             	bsr    %eax,%ebp
  801dfb:	83 f5 1f             	xor    $0x1f,%ebp
  801dfe:	0f 84 ac 00 00 00    	je     801eb0 <__umoddi3+0x108>
  801e04:	bf 20 00 00 00       	mov    $0x20,%edi
  801e09:	29 ef                	sub    %ebp,%edi
  801e0b:	89 fe                	mov    %edi,%esi
  801e0d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e11:	89 e9                	mov    %ebp,%ecx
  801e13:	d3 e0                	shl    %cl,%eax
  801e15:	89 d7                	mov    %edx,%edi
  801e17:	89 f1                	mov    %esi,%ecx
  801e19:	d3 ef                	shr    %cl,%edi
  801e1b:	09 c7                	or     %eax,%edi
  801e1d:	89 e9                	mov    %ebp,%ecx
  801e1f:	d3 e2                	shl    %cl,%edx
  801e21:	89 14 24             	mov    %edx,(%esp)
  801e24:	89 d8                	mov    %ebx,%eax
  801e26:	d3 e0                	shl    %cl,%eax
  801e28:	89 c2                	mov    %eax,%edx
  801e2a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e2e:	d3 e0                	shl    %cl,%eax
  801e30:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e34:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e38:	89 f1                	mov    %esi,%ecx
  801e3a:	d3 e8                	shr    %cl,%eax
  801e3c:	09 d0                	or     %edx,%eax
  801e3e:	d3 eb                	shr    %cl,%ebx
  801e40:	89 da                	mov    %ebx,%edx
  801e42:	f7 f7                	div    %edi
  801e44:	89 d3                	mov    %edx,%ebx
  801e46:	f7 24 24             	mull   (%esp)
  801e49:	89 c6                	mov    %eax,%esi
  801e4b:	89 d1                	mov    %edx,%ecx
  801e4d:	39 d3                	cmp    %edx,%ebx
  801e4f:	0f 82 87 00 00 00    	jb     801edc <__umoddi3+0x134>
  801e55:	0f 84 91 00 00 00    	je     801eec <__umoddi3+0x144>
  801e5b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e5f:	29 f2                	sub    %esi,%edx
  801e61:	19 cb                	sbb    %ecx,%ebx
  801e63:	89 d8                	mov    %ebx,%eax
  801e65:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e69:	d3 e0                	shl    %cl,%eax
  801e6b:	89 e9                	mov    %ebp,%ecx
  801e6d:	d3 ea                	shr    %cl,%edx
  801e6f:	09 d0                	or     %edx,%eax
  801e71:	89 e9                	mov    %ebp,%ecx
  801e73:	d3 eb                	shr    %cl,%ebx
  801e75:	89 da                	mov    %ebx,%edx
  801e77:	83 c4 1c             	add    $0x1c,%esp
  801e7a:	5b                   	pop    %ebx
  801e7b:	5e                   	pop    %esi
  801e7c:	5f                   	pop    %edi
  801e7d:	5d                   	pop    %ebp
  801e7e:	c3                   	ret    
  801e7f:	90                   	nop
  801e80:	89 fd                	mov    %edi,%ebp
  801e82:	85 ff                	test   %edi,%edi
  801e84:	75 0b                	jne    801e91 <__umoddi3+0xe9>
  801e86:	b8 01 00 00 00       	mov    $0x1,%eax
  801e8b:	31 d2                	xor    %edx,%edx
  801e8d:	f7 f7                	div    %edi
  801e8f:	89 c5                	mov    %eax,%ebp
  801e91:	89 f0                	mov    %esi,%eax
  801e93:	31 d2                	xor    %edx,%edx
  801e95:	f7 f5                	div    %ebp
  801e97:	89 c8                	mov    %ecx,%eax
  801e99:	f7 f5                	div    %ebp
  801e9b:	89 d0                	mov    %edx,%eax
  801e9d:	e9 44 ff ff ff       	jmp    801de6 <__umoddi3+0x3e>
  801ea2:	66 90                	xchg   %ax,%ax
  801ea4:	89 c8                	mov    %ecx,%eax
  801ea6:	89 f2                	mov    %esi,%edx
  801ea8:	83 c4 1c             	add    $0x1c,%esp
  801eab:	5b                   	pop    %ebx
  801eac:	5e                   	pop    %esi
  801ead:	5f                   	pop    %edi
  801eae:	5d                   	pop    %ebp
  801eaf:	c3                   	ret    
  801eb0:	3b 04 24             	cmp    (%esp),%eax
  801eb3:	72 06                	jb     801ebb <__umoddi3+0x113>
  801eb5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801eb9:	77 0f                	ja     801eca <__umoddi3+0x122>
  801ebb:	89 f2                	mov    %esi,%edx
  801ebd:	29 f9                	sub    %edi,%ecx
  801ebf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ec3:	89 14 24             	mov    %edx,(%esp)
  801ec6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801eca:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ece:	8b 14 24             	mov    (%esp),%edx
  801ed1:	83 c4 1c             	add    $0x1c,%esp
  801ed4:	5b                   	pop    %ebx
  801ed5:	5e                   	pop    %esi
  801ed6:	5f                   	pop    %edi
  801ed7:	5d                   	pop    %ebp
  801ed8:	c3                   	ret    
  801ed9:	8d 76 00             	lea    0x0(%esi),%esi
  801edc:	2b 04 24             	sub    (%esp),%eax
  801edf:	19 fa                	sbb    %edi,%edx
  801ee1:	89 d1                	mov    %edx,%ecx
  801ee3:	89 c6                	mov    %eax,%esi
  801ee5:	e9 71 ff ff ff       	jmp    801e5b <__umoddi3+0xb3>
  801eea:	66 90                	xchg   %ax,%ax
  801eec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ef0:	72 ea                	jb     801edc <__umoddi3+0x134>
  801ef2:	89 d9                	mov    %ebx,%ecx
  801ef4:	e9 62 ff ff ff       	jmp    801e5b <__umoddi3+0xb3>
