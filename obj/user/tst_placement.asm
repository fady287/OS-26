
obj/user/tst_placement:     file format elf32-i386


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
  800031:	e8 df 05 00 00       	call   800615 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
		} ;

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 84 00 00 01    	sub    $0x1000084,%esp
#if USE_KHEAP
	//	cprintf_colored(TEXT_cyan,"envID = %d\n",envID);
	printStats = 0;
  800042:	c7 05 3c 30 80 00 00 	movl   $0x0,0x80303c
  800049:	00 00 00 

	char arr[PAGE_SIZE*1024*4];
	bool found ;
	cprintf_colored(TEXT_cyan,"STEP 0: checking Initial WS entries ...\n");
  80004c:	83 ec 08             	sub    $0x8,%esp
  80004f:	68 00 22 80 00       	push   $0x802200
  800054:	6a 03                	push   $0x3
  800056:	e8 16 0b 00 00       	call   800b71 <cprintf_colored>
  80005b:	83 c4 10             	add    $0x10,%esp
	{
		found = sys_check_WS_list(expectedInitialVAs, 15, 0, 1);
  80005e:	6a 01                	push   $0x1
  800060:	6a 00                	push   $0x0
  800062:	6a 0f                	push   $0xf
  800064:	68 00 30 80 00       	push   $0x803000
  800069:	e8 65 1e 00 00       	call   801ed3 <sys_check_WS_list>
  80006e:	83 c4 10             	add    $0x10,%esp
  800071:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (found != 1) panic("InitialWSError2: INITIAL PAGE WS entry checking failed! Review size of the WS..!!");
  800074:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  800078:	74 14                	je     80008e <_main+0x56>
  80007a:	83 ec 04             	sub    $0x4,%esp
  80007d:	68 2c 22 80 00       	push   $0x80222c
  800082:	6a 19                	push   $0x19
  800084:	68 7e 22 80 00       	push   $0x80227e
  800089:	e8 e8 07 00 00       	call   800876 <_panic>

		/*NO NEED FOR THIS IF REPL IS "LRU"*/
		if( myEnv->page_last_WS_element !=  NULL)
  80008e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800093:	8b 80 b4 00 00 00    	mov    0xb4(%eax),%eax
  800099:	85 c0                	test   %eax,%eax
  80009b:	74 14                	je     8000b1 <_main+0x79>
			panic("INITIAL PAGE last WS checking failed! Review size of the WS..!!");
  80009d:	83 ec 04             	sub    $0x4,%esp
  8000a0:	68 94 22 80 00       	push   $0x802294
  8000a5:	6a 1d                	push   $0x1d
  8000a7:	68 7e 22 80 00       	push   $0x80227e
  8000ac:	e8 c5 07 00 00       	call   800876 <_panic>
		/*====================================*/
	}
	int eval = 0;
  8000b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8000b8:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_cyan,"\nSTEP 1: checking USER KERNEL STACK... [20%]\n");
  8000bf:	83 ec 08             	sub    $0x8,%esp
  8000c2:	68 d4 22 80 00       	push   $0x8022d4
  8000c7:	6a 03                	push   $0x3
  8000c9:	e8 a3 0a 00 00       	call   800b71 <cprintf_colored>
  8000ce:	83 c4 10             	add    $0x10,%esp
	{
		uint32 stackIsCorrect;
		sys_utilities("__CheckUserKernStack__", (uint32)(&stackIsCorrect));
  8000d1:	8d 85 d8 ff ff fe    	lea    -0x1000028(%ebp),%eax
  8000d7:	83 ec 08             	sub    $0x8,%esp
  8000da:	50                   	push   %eax
  8000db:	68 02 23 80 00       	push   $0x802302
  8000e0:	e8 2b 1e 00 00       	call   801f10 <sys_utilities>
  8000e5:	83 c4 10             	add    $0x10,%esp
		if (!stackIsCorrect)
  8000e8:	8b 85 d8 ff ff fe    	mov    -0x1000028(%ebp),%eax
  8000ee:	85 c0                	test   %eax,%eax
  8000f0:	75 19                	jne    80010b <_main+0xd3>
		{
			is_correct = 0;
  8000f2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR,"User Kernel Stack is not set correctly\n");
  8000f9:	83 ec 08             	sub    $0x8,%esp
  8000fc:	68 1c 23 80 00       	push   $0x80231c
  800101:	6a 0c                	push   $0xc
  800103:	e8 69 0a 00 00       	call   800b71 <cprintf_colored>
  800108:	83 c4 10             	add    $0x10,%esp
		}
	}
	if (is_correct) eval += 20;
  80010b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80010f:	74 04                	je     800115 <_main+0xdd>
  800111:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan,"\nSTEP 2: checking PLACEMENT...\n");
  800115:	83 ec 08             	sub    $0x8,%esp
  800118:	68 44 23 80 00       	push   $0x802344
  80011d:	6a 03                	push   $0x3
  80011f:	e8 4d 0a 00 00       	call   800b71 <cprintf_colored>
  800124:	83 c4 10             	add    $0x10,%esp
	{
		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800127:	e8 67 1a 00 00       	call   801b93 <sys_pf_calculate_allocated_pages>
  80012c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		int freePages = sys_calculate_free_frames();
  80012f:	e8 14 1a 00 00       	call   801b48 <sys_calculate_free_frames>
  800134:	89 45 e0             	mov    %eax,-0x20(%ebp)
		//2 stack pages & page table
		int i=PAGE_SIZE*1024;
  800137:	c7 45 ec 00 00 40 00 	movl   $0x400000,-0x14(%ebp)
		for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  80013e:	eb 11                	jmp    800151 <_main+0x119>
		{
			arr[i] = 1;
  800140:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  800146:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800149:	01 d0                	add    %edx,%eax
  80014b:	c6 00 01             	movb   $0x1,(%eax)
	{
		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
		int freePages = sys_calculate_free_frames();
		//2 stack pages & page table
		int i=PAGE_SIZE*1024;
		for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  80014e:	ff 45 ec             	incl   -0x14(%ebp)
  800151:	81 7d ec 00 10 40 00 	cmpl   $0x401000,-0x14(%ebp)
  800158:	7e e6                	jle    800140 <_main+0x108>
		{
			arr[i] = 1;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*2;
  80015a:	c7 45 ec 00 00 80 00 	movl   $0x800000,-0x14(%ebp)
		for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  800161:	eb 11                	jmp    800174 <_main+0x13c>
		{
			arr[i] = 2;
  800163:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  800169:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80016c:	01 d0                	add    %edx,%eax
  80016e:	c6 00 02             	movb   $0x2,(%eax)
			arr[i] = 1;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*2;
		for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  800171:	ff 45 ec             	incl   -0x14(%ebp)
  800174:	81 7d ec 00 10 80 00 	cmpl   $0x801000,-0x14(%ebp)
  80017b:	7e e6                	jle    800163 <_main+0x12b>
		{
			arr[i] = 2;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*3;
  80017d:	c7 45 ec 00 00 c0 00 	movl   $0xc00000,-0x14(%ebp)
		for(;i<=(PAGE_SIZE*1024*3 + PAGE_SIZE);i++)
  800184:	eb 11                	jmp    800197 <_main+0x15f>
		{
			arr[i] = 3;
  800186:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  80018c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80018f:	01 d0                	add    %edx,%eax
  800191:	c6 00 03             	movb   $0x3,(%eax)
			arr[i] = 2;
		}

		//2 stack pages & page table
		i=PAGE_SIZE*1024*3;
		for(;i<=(PAGE_SIZE*1024*3 + PAGE_SIZE);i++)
  800194:	ff 45 ec             	incl   -0x14(%ebp)
  800197:	81 7d ec 00 10 c0 00 	cmpl   $0xc01000,-0x14(%ebp)
  80019e:	7e e6                	jle    800186 <_main+0x14e>
		{
			arr[i] = 3;
		}

		is_correct = 1;
  8001a0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		cprintf_colored(TEXT_cyan,"	STEP A: checking PLACEMENT fault handling... [30%] \n");
  8001a7:	83 ec 08             	sub    $0x8,%esp
  8001aa:	68 64 23 80 00       	push   $0x802364
  8001af:	6a 03                	push   $0x3
  8001b1:	e8 bb 09 00 00       	call   800b71 <cprintf_colored>
  8001b6:	83 c4 10             	add    $0x10,%esp
		{
			if( arr[PAGE_SIZE*1024] !=  1)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001b9:	8a 85 dc ff 3f ff    	mov    -0xc00024(%ebp),%al
  8001bf:	3c 01                	cmp    $0x1,%al
  8001c1:	74 19                	je     8001dc <_main+0x1a4>
  8001c3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001ca:	83 ec 08             	sub    $0x8,%esp
  8001cd:	68 9c 23 80 00       	push   $0x80239c
  8001d2:	6a 0c                	push   $0xc
  8001d4:	e8 98 09 00 00       	call   800b71 <cprintf_colored>
  8001d9:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1025] !=  1)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001dc:	8a 85 dc 0f 40 ff    	mov    -0xbff024(%ebp),%al
  8001e2:	3c 01                	cmp    $0x1,%al
  8001e4:	74 19                	je     8001ff <_main+0x1c7>
  8001e6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001ed:	83 ec 08             	sub    $0x8,%esp
  8001f0:	68 9c 23 80 00       	push   $0x80239c
  8001f5:	6a 0c                	push   $0xc
  8001f7:	e8 75 09 00 00       	call   800b71 <cprintf_colored>
  8001fc:	83 c4 10             	add    $0x10,%esp

			if( arr[PAGE_SIZE*1024*2] !=  2)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001ff:	8a 85 dc ff 7f ff    	mov    -0x800024(%ebp),%al
  800205:	3c 02                	cmp    $0x2,%al
  800207:	74 19                	je     800222 <_main+0x1ea>
  800209:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	68 9c 23 80 00       	push   $0x80239c
  800218:	6a 0c                	push   $0xc
  80021a:	e8 52 09 00 00       	call   800b71 <cprintf_colored>
  80021f:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1024*2 + PAGE_SIZE] !=  2)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800222:	8a 85 dc 0f 80 ff    	mov    -0x7ff024(%ebp),%al
  800228:	3c 02                	cmp    $0x2,%al
  80022a:	74 19                	je     800245 <_main+0x20d>
  80022c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800233:	83 ec 08             	sub    $0x8,%esp
  800236:	68 9c 23 80 00       	push   $0x80239c
  80023b:	6a 0c                	push   $0xc
  80023d:	e8 2f 09 00 00       	call   800b71 <cprintf_colored>
  800242:	83 c4 10             	add    $0x10,%esp

			if( arr[PAGE_SIZE*1024*3] !=  3)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800245:	8a 85 dc ff bf ff    	mov    -0x400024(%ebp),%al
  80024b:	3c 03                	cmp    $0x3,%al
  80024d:	74 19                	je     800268 <_main+0x230>
  80024f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800256:	83 ec 08             	sub    $0x8,%esp
  800259:	68 9c 23 80 00       	push   $0x80239c
  80025e:	6a 0c                	push   $0xc
  800260:	e8 0c 09 00 00       	call   800b71 <cprintf_colored>
  800265:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1024*3 + PAGE_SIZE] !=  3)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800268:	8a 85 dc 0f c0 ff    	mov    -0x3ff024(%ebp),%al
  80026e:	3c 03                	cmp    $0x3,%al
  800270:	74 19                	je     80028b <_main+0x253>
  800272:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800279:	83 ec 08             	sub    $0x8,%esp
  80027c:	68 9c 23 80 00       	push   $0x80239c
  800281:	6a 0c                	push   $0xc
  800283:	e8 e9 08 00 00       	call   800b71 <cprintf_colored>
  800288:	83 c4 10             	add    $0x10,%esp

			if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; cprintf_colored(TEXT_cyan,"new stack pages should NOT be written to Page File until evicted as victim\n");}
  80028b:	e8 03 19 00 00       	call   801b93 <sys_pf_calculate_allocated_pages>
  800290:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800293:	74 19                	je     8002ae <_main+0x276>
  800295:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80029c:	83 ec 08             	sub    $0x8,%esp
  80029f:	68 bc 23 80 00       	push   $0x8023bc
  8002a4:	6a 03                	push   $0x3
  8002a6:	e8 c6 08 00 00       	call   800b71 <cprintf_colored>
  8002ab:	83 c4 10             	add    $0x10,%esp

			int expected = 6 /*pages*/ + 3 /*tables*/;
  8002ae:	c7 45 dc 09 00 00 00 	movl   $0x9,-0x24(%ebp)
			if( (freePages - sys_calculate_free_frames() ) != expected )
  8002b5:	8b 5d e0             	mov    -0x20(%ebp),%ebx
  8002b8:	e8 8b 18 00 00       	call   801b48 <sys_calculate_free_frames>
  8002bd:	29 c3                	sub    %eax,%ebx
  8002bf:	89 da                	mov    %ebx,%edx
  8002c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8002c4:	39 c2                	cmp    %eax,%edx
  8002c6:	74 26                	je     8002ee <_main+0x2b6>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"allocated memory size incorrect. Expected Difference = %d, Actual = %d\n", expected, (freePages - sys_calculate_free_frames() ));}
  8002c8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8002cf:	8b 5d e0             	mov    -0x20(%ebp),%ebx
  8002d2:	e8 71 18 00 00       	call   801b48 <sys_calculate_free_frames>
  8002d7:	29 c3                	sub    %eax,%ebx
  8002d9:	89 d8                	mov    %ebx,%eax
  8002db:	50                   	push   %eax
  8002dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8002df:	68 08 24 80 00       	push   $0x802408
  8002e4:	6a 0c                	push   $0xc
  8002e6:	e8 86 08 00 00       	call   800b71 <cprintf_colored>
  8002eb:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan,"	STEP A finished: PLACEMENT fault handling !\n\n\n");
  8002ee:	83 ec 08             	sub    $0x8,%esp
  8002f1:	68 50 24 80 00       	push   $0x802450
  8002f6:	6a 03                	push   $0x3
  8002f8:	e8 74 08 00 00       	call   800b71 <cprintf_colored>
  8002fd:	83 c4 10             	add    $0x10,%esp

		if (is_correct)
  800300:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800304:	74 04                	je     80030a <_main+0x2d2>
		{
			eval += 30;
  800306:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)
		}
		is_correct = 1;
  80030a:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		cprintf_colored(TEXT_cyan,"	STEP B: checking WS entries... [30%]\n");
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	68 80 24 80 00       	push   $0x802480
  800319:	6a 03                	push   $0x3
  80031b:	e8 51 08 00 00       	call   800b71 <cprintf_colored>
  800320:	83 c4 10             	add    $0x10,%esp
		{
			uint32 expectedPages[21] ;
			{
				expectedPages[0] = 0x800000 ;
  800323:	c7 85 80 ff ff fe 00 	movl   $0x800000,-0x1000080(%ebp)
  80032a:	00 80 00 
				expectedPages[1] = 0x801000 ;
  80032d:	c7 85 84 ff ff fe 00 	movl   $0x801000,-0x100007c(%ebp)
  800334:	10 80 00 
				expectedPages[2] = 0x802000 ;
  800337:	c7 85 88 ff ff fe 00 	movl   $0x802000,-0x1000078(%ebp)
  80033e:	20 80 00 
				expectedPages[3] = 0x803000 ;
  800341:	c7 85 8c ff ff fe 00 	movl   $0x803000,-0x1000074(%ebp)
  800348:	30 80 00 
				expectedPages[4] = 0x804000 ;
  80034b:	c7 85 90 ff ff fe 00 	movl   $0x804000,-0x1000070(%ebp)
  800352:	40 80 00 
				expectedPages[5] = 0x805000 ;
  800355:	c7 85 94 ff ff fe 00 	movl   $0x805000,-0x100006c(%ebp)
  80035c:	50 80 00 
				expectedPages[6] = 0x806000 ;
  80035f:	c7 85 98 ff ff fe 00 	movl   $0x806000,-0x1000068(%ebp)
  800366:	60 80 00 
				expectedPages[7] = 0x807000 ;
  800369:	c7 85 9c ff ff fe 00 	movl   $0x807000,-0x1000064(%ebp)
  800370:	70 80 00 
				expectedPages[8] = 0x808000 ;
  800373:	c7 85 a0 ff ff fe 00 	movl   $0x808000,-0x1000060(%ebp)
  80037a:	80 80 00 
				expectedPages[9] = 0x809000 ;
  80037d:	c7 85 a4 ff ff fe 00 	movl   $0x809000,-0x100005c(%ebp)
  800384:	90 80 00 
				expectedPages[10] = 0x80a000 ;
  800387:	c7 85 a8 ff ff fe 00 	movl   $0x80a000,-0x1000058(%ebp)
  80038e:	a0 80 00 
				expectedPages[11] = 0x80b000 ;
  800391:	c7 85 ac ff ff fe 00 	movl   $0x80b000,-0x1000054(%ebp)
  800398:	b0 80 00 
				expectedPages[12] = 0xeebfd000 ;
  80039b:	c7 85 b0 ff ff fe 00 	movl   $0xeebfd000,-0x1000050(%ebp)
  8003a2:	d0 bf ee 
				expectedPages[13] = 0x81b000;
  8003a5:	c7 85 b4 ff ff fe 00 	movl   $0x81b000,-0x100004c(%ebp)
  8003ac:	b0 81 00 
				expectedPages[14] = 0xedbfd000 ;
  8003af:	c7 85 b8 ff ff fe 00 	movl   $0xedbfd000,-0x1000048(%ebp)
  8003b6:	d0 bf ed 
				expectedPages[15] = 0xedffd000 ;
  8003b9:	c7 85 bc ff ff fe 00 	movl   $0xedffd000,-0x1000044(%ebp)
  8003c0:	d0 ff ed 
				expectedPages[16] = 0xedffe000 ;
  8003c3:	c7 85 c0 ff ff fe 00 	movl   $0xedffe000,-0x1000040(%ebp)
  8003ca:	e0 ff ed 
				expectedPages[17] = 0xee3fd000 ;
  8003cd:	c7 85 c4 ff ff fe 00 	movl   $0xee3fd000,-0x100003c(%ebp)
  8003d4:	d0 3f ee 
				expectedPages[18] = 0xee3fe000 ;
  8003d7:	c7 85 c8 ff ff fe 00 	movl   $0xee3fe000,-0x1000038(%ebp)
  8003de:	e0 3f ee 
				expectedPages[19] = 0xee7fd000 ;
  8003e1:	c7 85 cc ff ff fe 00 	movl   $0xee7fd000,-0x1000034(%ebp)
  8003e8:	d0 7f ee 
				expectedPages[20] = 0xee7fe000 ;
  8003eb:	c7 85 d0 ff ff fe 00 	movl   $0xee7fe000,-0x1000030(%ebp)
  8003f2:	e0 7f ee 
			}
			found = sys_check_WS_list(expectedPages, 21, 0, 1);
  8003f5:	6a 01                	push   $0x1
  8003f7:	6a 00                	push   $0x0
  8003f9:	6a 15                	push   $0x15
  8003fb:	8d 85 80 ff ff fe    	lea    -0x1000080(%ebp),%eax
  800401:	50                   	push   %eax
  800402:	e8 cc 1a 00 00       	call   801ed3 <sys_check_WS_list>
  800407:	83 c4 10             	add    $0x10,%esp
  80040a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (found != 1)
  80040d:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  800411:	74 19                	je     80042c <_main+0x3f4>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PAGE WS entry checking failed... trace it by printing page WS before & after fault\n");}
  800413:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	68 a8 24 80 00       	push   $0x8024a8
  800422:	6a 0c                	push   $0xc
  800424:	e8 48 07 00 00       	call   800b71 <cprintf_colored>
  800429:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan,"	STEP B finished: WS entries test \n\n\n");
  80042c:	83 ec 08             	sub    $0x8,%esp
  80042f:	68 fc 24 80 00       	push   $0x8024fc
  800434:	6a 03                	push   $0x3
  800436:	e8 36 07 00 00       	call   800b71 <cprintf_colored>
  80043b:	83 c4 10             	add    $0x10,%esp
		if (is_correct)
  80043e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800442:	74 04                	je     800448 <_main+0x410>
		{
			eval += 30;
  800444:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)
		}
		is_correct = 1;
  800448:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		cprintf_colored(TEXT_cyan,"	STEP C: checking working sets WHEN BECOMES FULL... [20%]\n");
  80044f:	83 ec 08             	sub    $0x8,%esp
  800452:	68 24 25 80 00       	push   $0x802524
  800457:	6a 03                	push   $0x3
  800459:	e8 13 07 00 00       	call   800b71 <cprintf_colored>
  80045e:	83 c4 10             	add    $0x10,%esp
		{
			/*NO NEED FOR THIS IF REPL IS "LRU"*/
			if(myEnv->page_last_WS_element != NULL)
  800461:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800466:	8b 80 b4 00 00 00    	mov    0xb4(%eax),%eax
  80046c:	85 c0                	test   %eax,%eax
  80046e:	74 19                	je     800489 <_main+0x451>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"wrong PAGE WS pointer location... trace it by printing page WS before & after fault\n");}
  800470:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800477:	83 ec 08             	sub    $0x8,%esp
  80047a:	68 60 25 80 00       	push   $0x802560
  80047f:	6a 0c                	push   $0xc
  800481:	e8 eb 06 00 00       	call   800b71 <cprintf_colored>
  800486:	83 c4 10             	add    $0x10,%esp

			//1 stack page
			i=PAGE_SIZE*1024*3 + 2*PAGE_SIZE;
  800489:	c7 45 ec 00 20 c0 00 	movl   $0xc02000,-0x14(%ebp)
			arr[i] = 4;
  800490:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  800496:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800499:	01 d0                	add    %edx,%eax
  80049b:	c6 00 04             	movb   $0x4,(%eax)

			if( arr[i] != 4)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  80049e:	8d 95 dc ff ff fe    	lea    -0x1000024(%ebp),%edx
  8004a4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8004a7:	01 d0                	add    %edx,%eax
  8004a9:	8a 00                	mov    (%eax),%al
  8004ab:	3c 04                	cmp    $0x4,%al
  8004ad:	74 19                	je     8004c8 <_main+0x490>
  8004af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004b6:	83 ec 08             	sub    $0x8,%esp
  8004b9:	68 9c 23 80 00       	push   $0x80239c
  8004be:	6a 0c                	push   $0xc
  8004c0:	e8 ac 06 00 00       	call   800b71 <cprintf_colored>
  8004c5:	83 c4 10             	add    $0x10,%esp
			//				0x200000,0x201000,0x202000,0x203000,0x204000,0x205000,0x206000,0x207000,
			//				0x800000,0x801000,0x802000,0x803000,
			//				0xeebfd000,0xedbfd000,0xedbfe000,0xedffd000,0xedffe000,0xee3fd000,0xee3fe000,0xee7fd000};
			uint32 expectedPages[22] ;
			{
				expectedPages[0] = 0x800000 ;
  8004c8:	c7 85 80 ff ff fe 00 	movl   $0x800000,-0x1000080(%ebp)
  8004cf:	00 80 00 
				expectedPages[1] = 0x801000 ;
  8004d2:	c7 85 84 ff ff fe 00 	movl   $0x801000,-0x100007c(%ebp)
  8004d9:	10 80 00 
				expectedPages[2] = 0x802000 ;
  8004dc:	c7 85 88 ff ff fe 00 	movl   $0x802000,-0x1000078(%ebp)
  8004e3:	20 80 00 
				expectedPages[3] = 0x803000 ;
  8004e6:	c7 85 8c ff ff fe 00 	movl   $0x803000,-0x1000074(%ebp)
  8004ed:	30 80 00 
				expectedPages[4] = 0x804000 ;
  8004f0:	c7 85 90 ff ff fe 00 	movl   $0x804000,-0x1000070(%ebp)
  8004f7:	40 80 00 
				expectedPages[5] = 0x805000 ;
  8004fa:	c7 85 94 ff ff fe 00 	movl   $0x805000,-0x100006c(%ebp)
  800501:	50 80 00 
				expectedPages[6] = 0x806000 ;
  800504:	c7 85 98 ff ff fe 00 	movl   $0x806000,-0x1000068(%ebp)
  80050b:	60 80 00 
				expectedPages[7] = 0x807000 ;
  80050e:	c7 85 9c ff ff fe 00 	movl   $0x807000,-0x1000064(%ebp)
  800515:	70 80 00 
				expectedPages[8] = 0x808000 ;
  800518:	c7 85 a0 ff ff fe 00 	movl   $0x808000,-0x1000060(%ebp)
  80051f:	80 80 00 
				expectedPages[9] = 0x809000 ;
  800522:	c7 85 a4 ff ff fe 00 	movl   $0x809000,-0x100005c(%ebp)
  800529:	90 80 00 
				expectedPages[10] = 0x80a000 ;
  80052c:	c7 85 a8 ff ff fe 00 	movl   $0x80a000,-0x1000058(%ebp)
  800533:	a0 80 00 
				expectedPages[11] = 0x80b000 ;
  800536:	c7 85 ac ff ff fe 00 	movl   $0x80b000,-0x1000054(%ebp)
  80053d:	b0 80 00 
				expectedPages[12] = 0xeebfd000 ;
  800540:	c7 85 b0 ff ff fe 00 	movl   $0xeebfd000,-0x1000050(%ebp)
  800547:	d0 bf ee 
				expectedPages[13] = 0x81b000;
  80054a:	c7 85 b4 ff ff fe 00 	movl   $0x81b000,-0x100004c(%ebp)
  800551:	b0 81 00 
				expectedPages[14] = 0xedbfd000 ;
  800554:	c7 85 b8 ff ff fe 00 	movl   $0xedbfd000,-0x1000048(%ebp)
  80055b:	d0 bf ed 
				expectedPages[15] = 0xedffd000 ;
  80055e:	c7 85 bc ff ff fe 00 	movl   $0xedffd000,-0x1000044(%ebp)
  800565:	d0 ff ed 
				expectedPages[16] = 0xedffe000 ;
  800568:	c7 85 c0 ff ff fe 00 	movl   $0xedffe000,-0x1000040(%ebp)
  80056f:	e0 ff ed 
				expectedPages[17] = 0xee3fd000 ;
  800572:	c7 85 c4 ff ff fe 00 	movl   $0xee3fd000,-0x100003c(%ebp)
  800579:	d0 3f ee 
				expectedPages[18] = 0xee3fe000 ;
  80057c:	c7 85 c8 ff ff fe 00 	movl   $0xee3fe000,-0x1000038(%ebp)
  800583:	e0 3f ee 
				expectedPages[19] = 0xee7fd000 ;
  800586:	c7 85 cc ff ff fe 00 	movl   $0xee7fd000,-0x1000034(%ebp)
  80058d:	d0 7f ee 
				expectedPages[20] = 0xee7fe000 ;
  800590:	c7 85 d0 ff ff fe 00 	movl   $0xee7fe000,-0x1000030(%ebp)
  800597:	e0 7f ee 
				expectedPages[21] = 0xee7ff000 ;
  80059a:	c7 85 d4 ff ff fe 00 	movl   $0xee7ff000,-0x100002c(%ebp)
  8005a1:	f0 7f ee 
			}
			found = sys_check_WS_list(expectedPages, 22, 0x800000, 1);
  8005a4:	6a 01                	push   $0x1
  8005a6:	68 00 00 80 00       	push   $0x800000
  8005ab:	6a 16                	push   $0x16
  8005ad:	8d 85 80 ff ff fe    	lea    -0x1000080(%ebp),%eax
  8005b3:	50                   	push   %eax
  8005b4:	e8 1a 19 00 00       	call   801ed3 <sys_check_WS_list>
  8005b9:	83 c4 10             	add    $0x10,%esp
  8005bc:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (found != 1)
  8005bf:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  8005c3:	74 19                	je     8005de <_main+0x5a6>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PAGE WS entry checking failed... trace it by printing page WS before & after fault\n");}
  8005c5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005cc:	83 ec 08             	sub    $0x8,%esp
  8005cf:	68 a8 24 80 00       	push   $0x8024a8
  8005d4:	6a 0c                	push   $0xc
  8005d6:	e8 96 05 00 00       	call   800b71 <cprintf_colored>
  8005db:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan, "	STEP C finished: WS is FULL now\n\n\n");
  8005de:	83 ec 08             	sub    $0x8,%esp
  8005e1:	68 b8 25 80 00       	push   $0x8025b8
  8005e6:	6a 03                	push   $0x3
  8005e8:	e8 84 05 00 00       	call   800b71 <cprintf_colored>
  8005ed:	83 c4 10             	add    $0x10,%esp
		if (is_correct)
  8005f0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8005f4:	74 04                	je     8005fa <_main+0x5c2>
		{
			eval += 20;
  8005f6:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
		}
	}
	cprintf_colored(TEXT_light_green, "%~\nTest of KERNEL STACK & PAGE PLACEMENT completed. Eval = %d%\n\n", eval);
  8005fa:	83 ec 04             	sub    $0x4,%esp
  8005fd:	ff 75 f4             	pushl  -0xc(%ebp)
  800600:	68 dc 25 80 00       	push   $0x8025dc
  800605:	6a 0a                	push   $0xa
  800607:	e8 65 05 00 00       	call   800b71 <cprintf_colored>
  80060c:	83 c4 10             	add    $0x10,%esp

	return;
  80060f:	90                   	nop
#endif
}
  800610:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800613:	c9                   	leave  
  800614:	c3                   	ret    

00800615 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800615:	55                   	push   %ebp
  800616:	89 e5                	mov    %esp,%ebp
  800618:	57                   	push   %edi
  800619:	56                   	push   %esi
  80061a:	53                   	push   %ebx
  80061b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800621:	e8 ea 16 00 00       	call   801d10 <sys_getenvindex>
  800626:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800629:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80062c:	89 d0                	mov    %edx,%eax
  80062e:	c1 e0 03             	shl    $0x3,%eax
  800631:	01 d0                	add    %edx,%eax
  800633:	c1 e0 07             	shl    $0x7,%eax
  800636:	01 d0                	add    %edx,%eax
  800638:	c1 e0 02             	shl    $0x2,%eax
  80063b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800640:	a3 60 b0 81 00       	mov    %eax,0x81b060

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800645:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80064a:	8a 40 18             	mov    0x18(%eax),%al
  80064d:	84 c0                	test   %al,%al
  80064f:	74 0d                	je     80065e <libmain+0x49>
		binaryname = myEnv->prog_name;
  800651:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800656:	83 c0 18             	add    $0x18,%eax
  800659:	a3 40 30 80 00       	mov    %eax,0x803040

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80065e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800662:	7e 0a                	jle    80066e <libmain+0x59>
		binaryname = argv[0];
  800664:	8b 45 0c             	mov    0xc(%ebp),%eax
  800667:	8b 00                	mov    (%eax),%eax
  800669:	a3 40 30 80 00       	mov    %eax,0x803040

	// call user main routine
	_main(argc, argv);
  80066e:	83 ec 08             	sub    $0x8,%esp
  800671:	ff 75 0c             	pushl  0xc(%ebp)
  800674:	ff 75 08             	pushl  0x8(%ebp)
  800677:	e8 bc f9 ff ff       	call   800038 <_main>
  80067c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80067f:	a1 3c 30 80 00       	mov    0x80303c,%eax
  800684:	85 c0                	test   %eax,%eax
  800686:	0f 84 b8 01 00 00    	je     800844 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80068c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800692:	bb 5c 27 80 00       	mov    $0x80275c,%ebx
  800697:	ba 0e 00 00 00       	mov    $0xe,%edx
  80069c:	89 c7                	mov    %eax,%edi
  80069e:	89 de                	mov    %ebx,%esi
  8006a0:	89 d1                	mov    %edx,%ecx
  8006a2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006a4:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8006aa:	b9 56 00 00 00       	mov    $0x56,%ecx
  8006af:	b0 00                	mov    $0x0,%al
  8006b1:	89 d7                	mov    %edx,%edi
  8006b3:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006b5:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006bc:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006bf:	83 ec 08             	sub    $0x8,%esp
  8006c2:	50                   	push   %eax
  8006c3:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006c9:	50                   	push   %eax
  8006ca:	e8 41 18 00 00       	call   801f10 <sys_utilities>
  8006cf:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006d2:	e8 c1 13 00 00       	call   801a98 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d7:	83 ec 0c             	sub    $0xc,%esp
  8006da:	68 38 26 80 00       	push   $0x802638
  8006df:	e8 60 04 00 00       	call   800b44 <cprintf>
  8006e4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ea:	85 c0                	test   %eax,%eax
  8006ec:	74 58                	je     800746 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006ee:	e8 3b 18 00 00       	call   801f2e <sys_get_optimal_num_faults>
  8006f3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006fc:	bb c0 27 80 00       	mov    $0x8027c0,%ebx
  800701:	ba 11 00 00 00       	mov    $0x11,%edx
  800706:	89 c7                	mov    %eax,%edi
  800708:	89 de                	mov    %ebx,%esi
  80070a:	89 d1                	mov    %edx,%ecx
  80070c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80070e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800711:	b9 53 00 00 00       	mov    $0x53,%ecx
  800716:	b0 00                	mov    $0x0,%al
  800718:	89 d7                	mov    %edx,%edi
  80071a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80071c:	83 ec 08             	sub    $0x8,%esp
  80071f:	ff 75 dc             	pushl  -0x24(%ebp)
  800722:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800728:	50                   	push   %eax
  800729:	e8 e2 17 00 00       	call   801f10 <sys_utilities>
  80072e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800731:	83 ec 08             	sub    $0x8,%esp
  800734:	ff 75 dc             	pushl  -0x24(%ebp)
  800737:	68 60 26 80 00       	push   $0x802660
  80073c:	e8 03 04 00 00       	call   800b44 <cprintf>
  800741:	83 c4 10             	add    $0x10,%esp
  800744:	eb 59                	jmp    80079f <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800746:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80074b:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800751:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800756:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80075c:	83 ec 04             	sub    $0x4,%esp
  80075f:	52                   	push   %edx
  800760:	50                   	push   %eax
  800761:	68 84 26 80 00       	push   $0x802684
  800766:	e8 d9 03 00 00       	call   800b44 <cprintf>
  80076b:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800773:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800779:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80077e:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800784:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800789:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80078f:	51                   	push   %ecx
  800790:	52                   	push   %edx
  800791:	50                   	push   %eax
  800792:	68 ac 26 80 00       	push   $0x8026ac
  800797:	e8 a8 03 00 00       	call   800b44 <cprintf>
  80079c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80079f:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8007a4:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8007aa:	83 ec 08             	sub    $0x8,%esp
  8007ad:	50                   	push   %eax
  8007ae:	68 04 27 80 00       	push   $0x802704
  8007b3:	e8 8c 03 00 00       	call   800b44 <cprintf>
  8007b8:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8007bb:	83 ec 0c             	sub    $0xc,%esp
  8007be:	68 18 27 80 00       	push   $0x802718
  8007c3:	e8 7c 03 00 00       	call   800b44 <cprintf>
  8007c8:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007cb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007d2:	eb 29                	jmp    8007fd <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007d4:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8007d9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007dc:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007e2:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8007e6:	83 ec 04             	sub    $0x4,%esp
  8007e9:	50                   	push   %eax
  8007ea:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007ed:	68 2f 27 80 00       	push   $0x80272f
  8007f2:	e8 4d 03 00 00       	call   800b44 <cprintf>
  8007f7:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007fa:	ff 45 e4             	incl   -0x1c(%ebp)
  8007fd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800801:	7e d1                	jle    8007d4 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800803:	83 ec 0c             	sub    $0xc,%esp
  800806:	68 3e 27 80 00       	push   $0x80273e
  80080b:	e8 34 03 00 00       	call   800b44 <cprintf>
  800810:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800813:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800818:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	50                   	push   %eax
  800822:	68 42 27 80 00       	push   $0x802742
  800827:	e8 18 03 00 00       	call   800b44 <cprintf>
  80082c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80082f:	83 ec 0c             	sub    $0xc,%esp
  800832:	68 38 26 80 00       	push   $0x802638
  800837:	e8 08 03 00 00       	call   800b44 <cprintf>
  80083c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80083f:	e8 6e 12 00 00       	call   801ab2 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800844:	e8 1f 00 00 00       	call   800868 <exit>
}
  800849:	90                   	nop
  80084a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80084d:	5b                   	pop    %ebx
  80084e:	5e                   	pop    %esi
  80084f:	5f                   	pop    %edi
  800850:	5d                   	pop    %ebp
  800851:	c3                   	ret    

00800852 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800852:	55                   	push   %ebp
  800853:	89 e5                	mov    %esp,%ebp
  800855:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800858:	83 ec 0c             	sub    $0xc,%esp
  80085b:	6a 00                	push   $0x0
  80085d:	e8 7a 14 00 00       	call   801cdc <sys_destroy_env>
  800862:	83 c4 10             	add    $0x10,%esp
}
  800865:	90                   	nop
  800866:	c9                   	leave  
  800867:	c3                   	ret    

00800868 <exit>:

void
exit(void)
{
  800868:	55                   	push   %ebp
  800869:	89 e5                	mov    %esp,%ebp
  80086b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80086e:	e8 cf 14 00 00       	call   801d42 <sys_exit_env>
}
  800873:	90                   	nop
  800874:	c9                   	leave  
  800875:	c3                   	ret    

00800876 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800876:	55                   	push   %ebp
  800877:	89 e5                	mov    %esp,%ebp
  800879:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80087c:	8d 45 10             	lea    0x10(%ebp),%eax
  80087f:	83 c0 04             	add    $0x4,%eax
  800882:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800885:	a1 e8 b1 a1 00       	mov    0xa1b1e8,%eax
  80088a:	85 c0                	test   %eax,%eax
  80088c:	74 16                	je     8008a4 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80088e:	a1 e8 b1 a1 00       	mov    0xa1b1e8,%eax
  800893:	83 ec 08             	sub    $0x8,%esp
  800896:	50                   	push   %eax
  800897:	68 24 28 80 00       	push   $0x802824
  80089c:	e8 a3 02 00 00       	call   800b44 <cprintf>
  8008a1:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008a4:	a1 40 30 80 00       	mov    0x803040,%eax
  8008a9:	83 ec 0c             	sub    $0xc,%esp
  8008ac:	ff 75 0c             	pushl  0xc(%ebp)
  8008af:	ff 75 08             	pushl  0x8(%ebp)
  8008b2:	50                   	push   %eax
  8008b3:	68 2c 28 80 00       	push   $0x80282c
  8008b8:	6a 74                	push   $0x74
  8008ba:	e8 b2 02 00 00       	call   800b71 <cprintf_colored>
  8008bf:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c5:	83 ec 08             	sub    $0x8,%esp
  8008c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8008cb:	50                   	push   %eax
  8008cc:	e8 04 02 00 00       	call   800ad5 <vcprintf>
  8008d1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008d4:	83 ec 08             	sub    $0x8,%esp
  8008d7:	6a 00                	push   $0x0
  8008d9:	68 54 28 80 00       	push   $0x802854
  8008de:	e8 f2 01 00 00       	call   800ad5 <vcprintf>
  8008e3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008e6:	e8 7d ff ff ff       	call   800868 <exit>

	// should not return here
	while (1) ;
  8008eb:	eb fe                	jmp    8008eb <_panic+0x75>

008008ed <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008ed:	55                   	push   %ebp
  8008ee:	89 e5                	mov    %esp,%ebp
  8008f0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008f3:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8008f8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800901:	39 c2                	cmp    %eax,%edx
  800903:	74 14                	je     800919 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800905:	83 ec 04             	sub    $0x4,%esp
  800908:	68 58 28 80 00       	push   $0x802858
  80090d:	6a 26                	push   $0x26
  80090f:	68 a4 28 80 00       	push   $0x8028a4
  800914:	e8 5d ff ff ff       	call   800876 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800919:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800920:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800927:	e9 c5 00 00 00       	jmp    8009f1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80092c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80092f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800936:	8b 45 08             	mov    0x8(%ebp),%eax
  800939:	01 d0                	add    %edx,%eax
  80093b:	8b 00                	mov    (%eax),%eax
  80093d:	85 c0                	test   %eax,%eax
  80093f:	75 08                	jne    800949 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800941:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800944:	e9 a5 00 00 00       	jmp    8009ee <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800949:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800950:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800957:	eb 69                	jmp    8009c2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800959:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80095e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800964:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800967:	89 d0                	mov    %edx,%eax
  800969:	01 c0                	add    %eax,%eax
  80096b:	01 d0                	add    %edx,%eax
  80096d:	c1 e0 03             	shl    $0x3,%eax
  800970:	01 c8                	add    %ecx,%eax
  800972:	8a 40 04             	mov    0x4(%eax),%al
  800975:	84 c0                	test   %al,%al
  800977:	75 46                	jne    8009bf <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800979:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80097e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800984:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800987:	89 d0                	mov    %edx,%eax
  800989:	01 c0                	add    %eax,%eax
  80098b:	01 d0                	add    %edx,%eax
  80098d:	c1 e0 03             	shl    $0x3,%eax
  800990:	01 c8                	add    %ecx,%eax
  800992:	8b 00                	mov    (%eax),%eax
  800994:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800997:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80099a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80099f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009a4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ae:	01 c8                	add    %ecx,%eax
  8009b0:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009b2:	39 c2                	cmp    %eax,%edx
  8009b4:	75 09                	jne    8009bf <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009b6:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009bd:	eb 15                	jmp    8009d4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009bf:	ff 45 e8             	incl   -0x18(%ebp)
  8009c2:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8009c7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009d0:	39 c2                	cmp    %eax,%edx
  8009d2:	77 85                	ja     800959 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009d4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009d8:	75 14                	jne    8009ee <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009da:	83 ec 04             	sub    $0x4,%esp
  8009dd:	68 b0 28 80 00       	push   $0x8028b0
  8009e2:	6a 3a                	push   $0x3a
  8009e4:	68 a4 28 80 00       	push   $0x8028a4
  8009e9:	e8 88 fe ff ff       	call   800876 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009ee:	ff 45 f0             	incl   -0x10(%ebp)
  8009f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009f4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009f7:	0f 8c 2f ff ff ff    	jl     80092c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009fd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a04:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a0b:	eb 26                	jmp    800a33 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a0d:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800a12:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a18:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a1b:	89 d0                	mov    %edx,%eax
  800a1d:	01 c0                	add    %eax,%eax
  800a1f:	01 d0                	add    %edx,%eax
  800a21:	c1 e0 03             	shl    $0x3,%eax
  800a24:	01 c8                	add    %ecx,%eax
  800a26:	8a 40 04             	mov    0x4(%eax),%al
  800a29:	3c 01                	cmp    $0x1,%al
  800a2b:	75 03                	jne    800a30 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a2d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a30:	ff 45 e0             	incl   -0x20(%ebp)
  800a33:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800a38:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a3e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a41:	39 c2                	cmp    %eax,%edx
  800a43:	77 c8                	ja     800a0d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a48:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a4b:	74 14                	je     800a61 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a4d:	83 ec 04             	sub    $0x4,%esp
  800a50:	68 04 29 80 00       	push   $0x802904
  800a55:	6a 44                	push   $0x44
  800a57:	68 a4 28 80 00       	push   $0x8028a4
  800a5c:	e8 15 fe ff ff       	call   800876 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a61:	90                   	nop
  800a62:	c9                   	leave  
  800a63:	c3                   	ret    

00800a64 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a64:	55                   	push   %ebp
  800a65:	89 e5                	mov    %esp,%ebp
  800a67:	53                   	push   %ebx
  800a68:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6e:	8b 00                	mov    (%eax),%eax
  800a70:	8d 48 01             	lea    0x1(%eax),%ecx
  800a73:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a76:	89 0a                	mov    %ecx,(%edx)
  800a78:	8b 55 08             	mov    0x8(%ebp),%edx
  800a7b:	88 d1                	mov    %dl,%cl
  800a7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a80:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a87:	8b 00                	mov    (%eax),%eax
  800a89:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a8e:	75 30                	jne    800ac0 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a90:	8b 15 ec b1 a1 00    	mov    0xa1b1ec,%edx
  800a96:	a0 80 b0 81 00       	mov    0x81b080,%al
  800a9b:	0f b6 c0             	movzbl %al,%eax
  800a9e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aa1:	8b 09                	mov    (%ecx),%ecx
  800aa3:	89 cb                	mov    %ecx,%ebx
  800aa5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aa8:	83 c1 08             	add    $0x8,%ecx
  800aab:	52                   	push   %edx
  800aac:	50                   	push   %eax
  800aad:	53                   	push   %ebx
  800aae:	51                   	push   %ecx
  800aaf:	e8 a0 0f 00 00       	call   801a54 <sys_cputs>
  800ab4:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ab7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800ac0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac3:	8b 40 04             	mov    0x4(%eax),%eax
  800ac6:	8d 50 01             	lea    0x1(%eax),%edx
  800ac9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acc:	89 50 04             	mov    %edx,0x4(%eax)
}
  800acf:	90                   	nop
  800ad0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ad3:	c9                   	leave  
  800ad4:	c3                   	ret    

00800ad5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ad5:	55                   	push   %ebp
  800ad6:	89 e5                	mov    %esp,%ebp
  800ad8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ade:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ae5:	00 00 00 
	b.cnt = 0;
  800ae8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800aef:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800af2:	ff 75 0c             	pushl  0xc(%ebp)
  800af5:	ff 75 08             	pushl  0x8(%ebp)
  800af8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800afe:	50                   	push   %eax
  800aff:	68 64 0a 80 00       	push   $0x800a64
  800b04:	e8 5a 02 00 00       	call   800d63 <vprintfmt>
  800b09:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b0c:	8b 15 ec b1 a1 00    	mov    0xa1b1ec,%edx
  800b12:	a0 80 b0 81 00       	mov    0x81b080,%al
  800b17:	0f b6 c0             	movzbl %al,%eax
  800b1a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b20:	52                   	push   %edx
  800b21:	50                   	push   %eax
  800b22:	51                   	push   %ecx
  800b23:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b29:	83 c0 08             	add    $0x8,%eax
  800b2c:	50                   	push   %eax
  800b2d:	e8 22 0f 00 00       	call   801a54 <sys_cputs>
  800b32:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b35:	c6 05 80 b0 81 00 00 	movb   $0x0,0x81b080
	return b.cnt;
  800b3c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b42:	c9                   	leave  
  800b43:	c3                   	ret    

00800b44 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b44:	55                   	push   %ebp
  800b45:	89 e5                	mov    %esp,%ebp
  800b47:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b4a:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
	va_start(ap, fmt);
  800b51:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b54:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b57:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5a:	83 ec 08             	sub    $0x8,%esp
  800b5d:	ff 75 f4             	pushl  -0xc(%ebp)
  800b60:	50                   	push   %eax
  800b61:	e8 6f ff ff ff       	call   800ad5 <vcprintf>
  800b66:	83 c4 10             	add    $0x10,%esp
  800b69:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b6f:	c9                   	leave  
  800b70:	c3                   	ret    

00800b71 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b71:	55                   	push   %ebp
  800b72:	89 e5                	mov    %esp,%ebp
  800b74:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b77:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b81:	c1 e0 08             	shl    $0x8,%eax
  800b84:	a3 ec b1 a1 00       	mov    %eax,0xa1b1ec
	va_start(ap, fmt);
  800b89:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b8c:	83 c0 04             	add    $0x4,%eax
  800b8f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b95:	83 ec 08             	sub    $0x8,%esp
  800b98:	ff 75 f4             	pushl  -0xc(%ebp)
  800b9b:	50                   	push   %eax
  800b9c:	e8 34 ff ff ff       	call   800ad5 <vcprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
  800ba4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ba7:	c7 05 ec b1 a1 00 00 	movl   $0x700,0xa1b1ec
  800bae:	07 00 00 

	return cnt;
  800bb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bb4:	c9                   	leave  
  800bb5:	c3                   	ret    

00800bb6 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bb6:	55                   	push   %ebp
  800bb7:	89 e5                	mov    %esp,%ebp
  800bb9:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bbc:	e8 d7 0e 00 00       	call   801a98 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bc1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bc4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bca:	83 ec 08             	sub    $0x8,%esp
  800bcd:	ff 75 f4             	pushl  -0xc(%ebp)
  800bd0:	50                   	push   %eax
  800bd1:	e8 ff fe ff ff       	call   800ad5 <vcprintf>
  800bd6:	83 c4 10             	add    $0x10,%esp
  800bd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bdc:	e8 d1 0e 00 00       	call   801ab2 <sys_unlock_cons>
	return cnt;
  800be1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800be4:	c9                   	leave  
  800be5:	c3                   	ret    

00800be6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800be6:	55                   	push   %ebp
  800be7:	89 e5                	mov    %esp,%ebp
  800be9:	53                   	push   %ebx
  800bea:	83 ec 14             	sub    $0x14,%esp
  800bed:	8b 45 10             	mov    0x10(%ebp),%eax
  800bf0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf3:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bf9:	8b 45 18             	mov    0x18(%ebp),%eax
  800bfc:	ba 00 00 00 00       	mov    $0x0,%edx
  800c01:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c04:	77 55                	ja     800c5b <printnum+0x75>
  800c06:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c09:	72 05                	jb     800c10 <printnum+0x2a>
  800c0b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c0e:	77 4b                	ja     800c5b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c10:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c13:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c16:	8b 45 18             	mov    0x18(%ebp),%eax
  800c19:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1e:	52                   	push   %edx
  800c1f:	50                   	push   %eax
  800c20:	ff 75 f4             	pushl  -0xc(%ebp)
  800c23:	ff 75 f0             	pushl  -0x10(%ebp)
  800c26:	e8 71 13 00 00       	call   801f9c <__udivdi3>
  800c2b:	83 c4 10             	add    $0x10,%esp
  800c2e:	83 ec 04             	sub    $0x4,%esp
  800c31:	ff 75 20             	pushl  0x20(%ebp)
  800c34:	53                   	push   %ebx
  800c35:	ff 75 18             	pushl  0x18(%ebp)
  800c38:	52                   	push   %edx
  800c39:	50                   	push   %eax
  800c3a:	ff 75 0c             	pushl  0xc(%ebp)
  800c3d:	ff 75 08             	pushl  0x8(%ebp)
  800c40:	e8 a1 ff ff ff       	call   800be6 <printnum>
  800c45:	83 c4 20             	add    $0x20,%esp
  800c48:	eb 1a                	jmp    800c64 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c4a:	83 ec 08             	sub    $0x8,%esp
  800c4d:	ff 75 0c             	pushl  0xc(%ebp)
  800c50:	ff 75 20             	pushl  0x20(%ebp)
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	ff d0                	call   *%eax
  800c58:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c5b:	ff 4d 1c             	decl   0x1c(%ebp)
  800c5e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c62:	7f e6                	jg     800c4a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c64:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c67:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c6f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c72:	53                   	push   %ebx
  800c73:	51                   	push   %ecx
  800c74:	52                   	push   %edx
  800c75:	50                   	push   %eax
  800c76:	e8 31 14 00 00       	call   8020ac <__umoddi3>
  800c7b:	83 c4 10             	add    $0x10,%esp
  800c7e:	05 74 2b 80 00       	add    $0x802b74,%eax
  800c83:	8a 00                	mov    (%eax),%al
  800c85:	0f be c0             	movsbl %al,%eax
  800c88:	83 ec 08             	sub    $0x8,%esp
  800c8b:	ff 75 0c             	pushl  0xc(%ebp)
  800c8e:	50                   	push   %eax
  800c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c92:	ff d0                	call   *%eax
  800c94:	83 c4 10             	add    $0x10,%esp
}
  800c97:	90                   	nop
  800c98:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c9b:	c9                   	leave  
  800c9c:	c3                   	ret    

00800c9d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c9d:	55                   	push   %ebp
  800c9e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ca0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ca4:	7e 1c                	jle    800cc2 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	8b 00                	mov    (%eax),%eax
  800cab:	8d 50 08             	lea    0x8(%eax),%edx
  800cae:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb1:	89 10                	mov    %edx,(%eax)
  800cb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb6:	8b 00                	mov    (%eax),%eax
  800cb8:	83 e8 08             	sub    $0x8,%eax
  800cbb:	8b 50 04             	mov    0x4(%eax),%edx
  800cbe:	8b 00                	mov    (%eax),%eax
  800cc0:	eb 40                	jmp    800d02 <getuint+0x65>
	else if (lflag)
  800cc2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cc6:	74 1e                	je     800ce6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	8b 00                	mov    (%eax),%eax
  800ccd:	8d 50 04             	lea    0x4(%eax),%edx
  800cd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd3:	89 10                	mov    %edx,(%eax)
  800cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd8:	8b 00                	mov    (%eax),%eax
  800cda:	83 e8 04             	sub    $0x4,%eax
  800cdd:	8b 00                	mov    (%eax),%eax
  800cdf:	ba 00 00 00 00       	mov    $0x0,%edx
  800ce4:	eb 1c                	jmp    800d02 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800ce6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce9:	8b 00                	mov    (%eax),%eax
  800ceb:	8d 50 04             	lea    0x4(%eax),%edx
  800cee:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf1:	89 10                	mov    %edx,(%eax)
  800cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf6:	8b 00                	mov    (%eax),%eax
  800cf8:	83 e8 04             	sub    $0x4,%eax
  800cfb:	8b 00                	mov    (%eax),%eax
  800cfd:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d02:	5d                   	pop    %ebp
  800d03:	c3                   	ret    

00800d04 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d04:	55                   	push   %ebp
  800d05:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d07:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d0b:	7e 1c                	jle    800d29 <getint+0x25>
		return va_arg(*ap, long long);
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	8b 00                	mov    (%eax),%eax
  800d12:	8d 50 08             	lea    0x8(%eax),%edx
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	89 10                	mov    %edx,(%eax)
  800d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1d:	8b 00                	mov    (%eax),%eax
  800d1f:	83 e8 08             	sub    $0x8,%eax
  800d22:	8b 50 04             	mov    0x4(%eax),%edx
  800d25:	8b 00                	mov    (%eax),%eax
  800d27:	eb 38                	jmp    800d61 <getint+0x5d>
	else if (lflag)
  800d29:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d2d:	74 1a                	je     800d49 <getint+0x45>
		return va_arg(*ap, long);
  800d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d32:	8b 00                	mov    (%eax),%eax
  800d34:	8d 50 04             	lea    0x4(%eax),%edx
  800d37:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3a:	89 10                	mov    %edx,(%eax)
  800d3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3f:	8b 00                	mov    (%eax),%eax
  800d41:	83 e8 04             	sub    $0x4,%eax
  800d44:	8b 00                	mov    (%eax),%eax
  800d46:	99                   	cltd   
  800d47:	eb 18                	jmp    800d61 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d49:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4c:	8b 00                	mov    (%eax),%eax
  800d4e:	8d 50 04             	lea    0x4(%eax),%edx
  800d51:	8b 45 08             	mov    0x8(%ebp),%eax
  800d54:	89 10                	mov    %edx,(%eax)
  800d56:	8b 45 08             	mov    0x8(%ebp),%eax
  800d59:	8b 00                	mov    (%eax),%eax
  800d5b:	83 e8 04             	sub    $0x4,%eax
  800d5e:	8b 00                	mov    (%eax),%eax
  800d60:	99                   	cltd   
}
  800d61:	5d                   	pop    %ebp
  800d62:	c3                   	ret    

00800d63 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d63:	55                   	push   %ebp
  800d64:	89 e5                	mov    %esp,%ebp
  800d66:	56                   	push   %esi
  800d67:	53                   	push   %ebx
  800d68:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d6b:	eb 17                	jmp    800d84 <vprintfmt+0x21>
			if (ch == '\0')
  800d6d:	85 db                	test   %ebx,%ebx
  800d6f:	0f 84 c1 03 00 00    	je     801136 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d75:	83 ec 08             	sub    $0x8,%esp
  800d78:	ff 75 0c             	pushl  0xc(%ebp)
  800d7b:	53                   	push   %ebx
  800d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7f:	ff d0                	call   *%eax
  800d81:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d84:	8b 45 10             	mov    0x10(%ebp),%eax
  800d87:	8d 50 01             	lea    0x1(%eax),%edx
  800d8a:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8d:	8a 00                	mov    (%eax),%al
  800d8f:	0f b6 d8             	movzbl %al,%ebx
  800d92:	83 fb 25             	cmp    $0x25,%ebx
  800d95:	75 d6                	jne    800d6d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d97:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d9b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800da2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800da9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800db0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800db7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dba:	8d 50 01             	lea    0x1(%eax),%edx
  800dbd:	89 55 10             	mov    %edx,0x10(%ebp)
  800dc0:	8a 00                	mov    (%eax),%al
  800dc2:	0f b6 d8             	movzbl %al,%ebx
  800dc5:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800dc8:	83 f8 5b             	cmp    $0x5b,%eax
  800dcb:	0f 87 3d 03 00 00    	ja     80110e <vprintfmt+0x3ab>
  800dd1:	8b 04 85 98 2b 80 00 	mov    0x802b98(,%eax,4),%eax
  800dd8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dda:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dde:	eb d7                	jmp    800db7 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800de0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800de4:	eb d1                	jmp    800db7 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800de6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ded:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800df0:	89 d0                	mov    %edx,%eax
  800df2:	c1 e0 02             	shl    $0x2,%eax
  800df5:	01 d0                	add    %edx,%eax
  800df7:	01 c0                	add    %eax,%eax
  800df9:	01 d8                	add    %ebx,%eax
  800dfb:	83 e8 30             	sub    $0x30,%eax
  800dfe:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e01:	8b 45 10             	mov    0x10(%ebp),%eax
  800e04:	8a 00                	mov    (%eax),%al
  800e06:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e09:	83 fb 2f             	cmp    $0x2f,%ebx
  800e0c:	7e 3e                	jle    800e4c <vprintfmt+0xe9>
  800e0e:	83 fb 39             	cmp    $0x39,%ebx
  800e11:	7f 39                	jg     800e4c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e13:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e16:	eb d5                	jmp    800ded <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e18:	8b 45 14             	mov    0x14(%ebp),%eax
  800e1b:	83 c0 04             	add    $0x4,%eax
  800e1e:	89 45 14             	mov    %eax,0x14(%ebp)
  800e21:	8b 45 14             	mov    0x14(%ebp),%eax
  800e24:	83 e8 04             	sub    $0x4,%eax
  800e27:	8b 00                	mov    (%eax),%eax
  800e29:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e2c:	eb 1f                	jmp    800e4d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e2e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e32:	79 83                	jns    800db7 <vprintfmt+0x54>
				width = 0;
  800e34:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e3b:	e9 77 ff ff ff       	jmp    800db7 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e40:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e47:	e9 6b ff ff ff       	jmp    800db7 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e4c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e4d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e51:	0f 89 60 ff ff ff    	jns    800db7 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e57:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e5a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e5d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e64:	e9 4e ff ff ff       	jmp    800db7 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e69:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e6c:	e9 46 ff ff ff       	jmp    800db7 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e71:	8b 45 14             	mov    0x14(%ebp),%eax
  800e74:	83 c0 04             	add    $0x4,%eax
  800e77:	89 45 14             	mov    %eax,0x14(%ebp)
  800e7a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e7d:	83 e8 04             	sub    $0x4,%eax
  800e80:	8b 00                	mov    (%eax),%eax
  800e82:	83 ec 08             	sub    $0x8,%esp
  800e85:	ff 75 0c             	pushl  0xc(%ebp)
  800e88:	50                   	push   %eax
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	ff d0                	call   *%eax
  800e8e:	83 c4 10             	add    $0x10,%esp
			break;
  800e91:	e9 9b 02 00 00       	jmp    801131 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e96:	8b 45 14             	mov    0x14(%ebp),%eax
  800e99:	83 c0 04             	add    $0x4,%eax
  800e9c:	89 45 14             	mov    %eax,0x14(%ebp)
  800e9f:	8b 45 14             	mov    0x14(%ebp),%eax
  800ea2:	83 e8 04             	sub    $0x4,%eax
  800ea5:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ea7:	85 db                	test   %ebx,%ebx
  800ea9:	79 02                	jns    800ead <vprintfmt+0x14a>
				err = -err;
  800eab:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ead:	83 fb 64             	cmp    $0x64,%ebx
  800eb0:	7f 0b                	jg     800ebd <vprintfmt+0x15a>
  800eb2:	8b 34 9d e0 29 80 00 	mov    0x8029e0(,%ebx,4),%esi
  800eb9:	85 f6                	test   %esi,%esi
  800ebb:	75 19                	jne    800ed6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ebd:	53                   	push   %ebx
  800ebe:	68 85 2b 80 00       	push   $0x802b85
  800ec3:	ff 75 0c             	pushl  0xc(%ebp)
  800ec6:	ff 75 08             	pushl  0x8(%ebp)
  800ec9:	e8 70 02 00 00       	call   80113e <printfmt>
  800ece:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ed1:	e9 5b 02 00 00       	jmp    801131 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ed6:	56                   	push   %esi
  800ed7:	68 8e 2b 80 00       	push   $0x802b8e
  800edc:	ff 75 0c             	pushl  0xc(%ebp)
  800edf:	ff 75 08             	pushl  0x8(%ebp)
  800ee2:	e8 57 02 00 00       	call   80113e <printfmt>
  800ee7:	83 c4 10             	add    $0x10,%esp
			break;
  800eea:	e9 42 02 00 00       	jmp    801131 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800eef:	8b 45 14             	mov    0x14(%ebp),%eax
  800ef2:	83 c0 04             	add    $0x4,%eax
  800ef5:	89 45 14             	mov    %eax,0x14(%ebp)
  800ef8:	8b 45 14             	mov    0x14(%ebp),%eax
  800efb:	83 e8 04             	sub    $0x4,%eax
  800efe:	8b 30                	mov    (%eax),%esi
  800f00:	85 f6                	test   %esi,%esi
  800f02:	75 05                	jne    800f09 <vprintfmt+0x1a6>
				p = "(null)";
  800f04:	be 91 2b 80 00       	mov    $0x802b91,%esi
			if (width > 0 && padc != '-')
  800f09:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f0d:	7e 6d                	jle    800f7c <vprintfmt+0x219>
  800f0f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f13:	74 67                	je     800f7c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f15:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f18:	83 ec 08             	sub    $0x8,%esp
  800f1b:	50                   	push   %eax
  800f1c:	56                   	push   %esi
  800f1d:	e8 1e 03 00 00       	call   801240 <strnlen>
  800f22:	83 c4 10             	add    $0x10,%esp
  800f25:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f28:	eb 16                	jmp    800f40 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f2a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f2e:	83 ec 08             	sub    $0x8,%esp
  800f31:	ff 75 0c             	pushl  0xc(%ebp)
  800f34:	50                   	push   %eax
  800f35:	8b 45 08             	mov    0x8(%ebp),%eax
  800f38:	ff d0                	call   *%eax
  800f3a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f3d:	ff 4d e4             	decl   -0x1c(%ebp)
  800f40:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f44:	7f e4                	jg     800f2a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f46:	eb 34                	jmp    800f7c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f48:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f4c:	74 1c                	je     800f6a <vprintfmt+0x207>
  800f4e:	83 fb 1f             	cmp    $0x1f,%ebx
  800f51:	7e 05                	jle    800f58 <vprintfmt+0x1f5>
  800f53:	83 fb 7e             	cmp    $0x7e,%ebx
  800f56:	7e 12                	jle    800f6a <vprintfmt+0x207>
					putch('?', putdat);
  800f58:	83 ec 08             	sub    $0x8,%esp
  800f5b:	ff 75 0c             	pushl  0xc(%ebp)
  800f5e:	6a 3f                	push   $0x3f
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
  800f63:	ff d0                	call   *%eax
  800f65:	83 c4 10             	add    $0x10,%esp
  800f68:	eb 0f                	jmp    800f79 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f6a:	83 ec 08             	sub    $0x8,%esp
  800f6d:	ff 75 0c             	pushl  0xc(%ebp)
  800f70:	53                   	push   %ebx
  800f71:	8b 45 08             	mov    0x8(%ebp),%eax
  800f74:	ff d0                	call   *%eax
  800f76:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f79:	ff 4d e4             	decl   -0x1c(%ebp)
  800f7c:	89 f0                	mov    %esi,%eax
  800f7e:	8d 70 01             	lea    0x1(%eax),%esi
  800f81:	8a 00                	mov    (%eax),%al
  800f83:	0f be d8             	movsbl %al,%ebx
  800f86:	85 db                	test   %ebx,%ebx
  800f88:	74 24                	je     800fae <vprintfmt+0x24b>
  800f8a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f8e:	78 b8                	js     800f48 <vprintfmt+0x1e5>
  800f90:	ff 4d e0             	decl   -0x20(%ebp)
  800f93:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f97:	79 af                	jns    800f48 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f99:	eb 13                	jmp    800fae <vprintfmt+0x24b>
				putch(' ', putdat);
  800f9b:	83 ec 08             	sub    $0x8,%esp
  800f9e:	ff 75 0c             	pushl  0xc(%ebp)
  800fa1:	6a 20                	push   $0x20
  800fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa6:	ff d0                	call   *%eax
  800fa8:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fab:	ff 4d e4             	decl   -0x1c(%ebp)
  800fae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fb2:	7f e7                	jg     800f9b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fb4:	e9 78 01 00 00       	jmp    801131 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fb9:	83 ec 08             	sub    $0x8,%esp
  800fbc:	ff 75 e8             	pushl  -0x18(%ebp)
  800fbf:	8d 45 14             	lea    0x14(%ebp),%eax
  800fc2:	50                   	push   %eax
  800fc3:	e8 3c fd ff ff       	call   800d04 <getint>
  800fc8:	83 c4 10             	add    $0x10,%esp
  800fcb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fce:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd7:	85 d2                	test   %edx,%edx
  800fd9:	79 23                	jns    800ffe <vprintfmt+0x29b>
				putch('-', putdat);
  800fdb:	83 ec 08             	sub    $0x8,%esp
  800fde:	ff 75 0c             	pushl  0xc(%ebp)
  800fe1:	6a 2d                	push   $0x2d
  800fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe6:	ff d0                	call   *%eax
  800fe8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800feb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff1:	f7 d8                	neg    %eax
  800ff3:	83 d2 00             	adc    $0x0,%edx
  800ff6:	f7 da                	neg    %edx
  800ff8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ffb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ffe:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801005:	e9 bc 00 00 00       	jmp    8010c6 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80100a:	83 ec 08             	sub    $0x8,%esp
  80100d:	ff 75 e8             	pushl  -0x18(%ebp)
  801010:	8d 45 14             	lea    0x14(%ebp),%eax
  801013:	50                   	push   %eax
  801014:	e8 84 fc ff ff       	call   800c9d <getuint>
  801019:	83 c4 10             	add    $0x10,%esp
  80101c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80101f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801022:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801029:	e9 98 00 00 00       	jmp    8010c6 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80102e:	83 ec 08             	sub    $0x8,%esp
  801031:	ff 75 0c             	pushl  0xc(%ebp)
  801034:	6a 58                	push   $0x58
  801036:	8b 45 08             	mov    0x8(%ebp),%eax
  801039:	ff d0                	call   *%eax
  80103b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80103e:	83 ec 08             	sub    $0x8,%esp
  801041:	ff 75 0c             	pushl  0xc(%ebp)
  801044:	6a 58                	push   $0x58
  801046:	8b 45 08             	mov    0x8(%ebp),%eax
  801049:	ff d0                	call   *%eax
  80104b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80104e:	83 ec 08             	sub    $0x8,%esp
  801051:	ff 75 0c             	pushl  0xc(%ebp)
  801054:	6a 58                	push   $0x58
  801056:	8b 45 08             	mov    0x8(%ebp),%eax
  801059:	ff d0                	call   *%eax
  80105b:	83 c4 10             	add    $0x10,%esp
			break;
  80105e:	e9 ce 00 00 00       	jmp    801131 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801063:	83 ec 08             	sub    $0x8,%esp
  801066:	ff 75 0c             	pushl  0xc(%ebp)
  801069:	6a 30                	push   $0x30
  80106b:	8b 45 08             	mov    0x8(%ebp),%eax
  80106e:	ff d0                	call   *%eax
  801070:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801073:	83 ec 08             	sub    $0x8,%esp
  801076:	ff 75 0c             	pushl  0xc(%ebp)
  801079:	6a 78                	push   $0x78
  80107b:	8b 45 08             	mov    0x8(%ebp),%eax
  80107e:	ff d0                	call   *%eax
  801080:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801083:	8b 45 14             	mov    0x14(%ebp),%eax
  801086:	83 c0 04             	add    $0x4,%eax
  801089:	89 45 14             	mov    %eax,0x14(%ebp)
  80108c:	8b 45 14             	mov    0x14(%ebp),%eax
  80108f:	83 e8 04             	sub    $0x4,%eax
  801092:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801094:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801097:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80109e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010a5:	eb 1f                	jmp    8010c6 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010a7:	83 ec 08             	sub    $0x8,%esp
  8010aa:	ff 75 e8             	pushl  -0x18(%ebp)
  8010ad:	8d 45 14             	lea    0x14(%ebp),%eax
  8010b0:	50                   	push   %eax
  8010b1:	e8 e7 fb ff ff       	call   800c9d <getuint>
  8010b6:	83 c4 10             	add    $0x10,%esp
  8010b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010bc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010bf:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010c6:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010cd:	83 ec 04             	sub    $0x4,%esp
  8010d0:	52                   	push   %edx
  8010d1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010d4:	50                   	push   %eax
  8010d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8010d8:	ff 75 f0             	pushl  -0x10(%ebp)
  8010db:	ff 75 0c             	pushl  0xc(%ebp)
  8010de:	ff 75 08             	pushl  0x8(%ebp)
  8010e1:	e8 00 fb ff ff       	call   800be6 <printnum>
  8010e6:	83 c4 20             	add    $0x20,%esp
			break;
  8010e9:	eb 46                	jmp    801131 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010eb:	83 ec 08             	sub    $0x8,%esp
  8010ee:	ff 75 0c             	pushl  0xc(%ebp)
  8010f1:	53                   	push   %ebx
  8010f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f5:	ff d0                	call   *%eax
  8010f7:	83 c4 10             	add    $0x10,%esp
			break;
  8010fa:	eb 35                	jmp    801131 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010fc:	c6 05 80 b0 81 00 00 	movb   $0x0,0x81b080
			break;
  801103:	eb 2c                	jmp    801131 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801105:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
			break;
  80110c:	eb 23                	jmp    801131 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80110e:	83 ec 08             	sub    $0x8,%esp
  801111:	ff 75 0c             	pushl  0xc(%ebp)
  801114:	6a 25                	push   $0x25
  801116:	8b 45 08             	mov    0x8(%ebp),%eax
  801119:	ff d0                	call   *%eax
  80111b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80111e:	ff 4d 10             	decl   0x10(%ebp)
  801121:	eb 03                	jmp    801126 <vprintfmt+0x3c3>
  801123:	ff 4d 10             	decl   0x10(%ebp)
  801126:	8b 45 10             	mov    0x10(%ebp),%eax
  801129:	48                   	dec    %eax
  80112a:	8a 00                	mov    (%eax),%al
  80112c:	3c 25                	cmp    $0x25,%al
  80112e:	75 f3                	jne    801123 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801130:	90                   	nop
		}
	}
  801131:	e9 35 fc ff ff       	jmp    800d6b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801136:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801137:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80113a:	5b                   	pop    %ebx
  80113b:	5e                   	pop    %esi
  80113c:	5d                   	pop    %ebp
  80113d:	c3                   	ret    

0080113e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80113e:	55                   	push   %ebp
  80113f:	89 e5                	mov    %esp,%ebp
  801141:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801144:	8d 45 10             	lea    0x10(%ebp),%eax
  801147:	83 c0 04             	add    $0x4,%eax
  80114a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80114d:	8b 45 10             	mov    0x10(%ebp),%eax
  801150:	ff 75 f4             	pushl  -0xc(%ebp)
  801153:	50                   	push   %eax
  801154:	ff 75 0c             	pushl  0xc(%ebp)
  801157:	ff 75 08             	pushl  0x8(%ebp)
  80115a:	e8 04 fc ff ff       	call   800d63 <vprintfmt>
  80115f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801162:	90                   	nop
  801163:	c9                   	leave  
  801164:	c3                   	ret    

00801165 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801165:	55                   	push   %ebp
  801166:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801168:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116b:	8b 40 08             	mov    0x8(%eax),%eax
  80116e:	8d 50 01             	lea    0x1(%eax),%edx
  801171:	8b 45 0c             	mov    0xc(%ebp),%eax
  801174:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801177:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117a:	8b 10                	mov    (%eax),%edx
  80117c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117f:	8b 40 04             	mov    0x4(%eax),%eax
  801182:	39 c2                	cmp    %eax,%edx
  801184:	73 12                	jae    801198 <sprintputch+0x33>
		*b->buf++ = ch;
  801186:	8b 45 0c             	mov    0xc(%ebp),%eax
  801189:	8b 00                	mov    (%eax),%eax
  80118b:	8d 48 01             	lea    0x1(%eax),%ecx
  80118e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801191:	89 0a                	mov    %ecx,(%edx)
  801193:	8b 55 08             	mov    0x8(%ebp),%edx
  801196:	88 10                	mov    %dl,(%eax)
}
  801198:	90                   	nop
  801199:	5d                   	pop    %ebp
  80119a:	c3                   	ret    

0080119b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80119b:	55                   	push   %ebp
  80119c:	89 e5                	mov    %esp,%ebp
  80119e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011aa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b0:	01 d0                	add    %edx,%eax
  8011b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011bc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011c0:	74 06                	je     8011c8 <vsnprintf+0x2d>
  8011c2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011c6:	7f 07                	jg     8011cf <vsnprintf+0x34>
		return -E_INVAL;
  8011c8:	b8 03 00 00 00       	mov    $0x3,%eax
  8011cd:	eb 20                	jmp    8011ef <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011cf:	ff 75 14             	pushl  0x14(%ebp)
  8011d2:	ff 75 10             	pushl  0x10(%ebp)
  8011d5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011d8:	50                   	push   %eax
  8011d9:	68 65 11 80 00       	push   $0x801165
  8011de:	e8 80 fb ff ff       	call   800d63 <vprintfmt>
  8011e3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011e9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011ef:	c9                   	leave  
  8011f0:	c3                   	ret    

008011f1 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011f1:	55                   	push   %ebp
  8011f2:	89 e5                	mov    %esp,%ebp
  8011f4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011f7:	8d 45 10             	lea    0x10(%ebp),%eax
  8011fa:	83 c0 04             	add    $0x4,%eax
  8011fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801200:	8b 45 10             	mov    0x10(%ebp),%eax
  801203:	ff 75 f4             	pushl  -0xc(%ebp)
  801206:	50                   	push   %eax
  801207:	ff 75 0c             	pushl  0xc(%ebp)
  80120a:	ff 75 08             	pushl  0x8(%ebp)
  80120d:	e8 89 ff ff ff       	call   80119b <vsnprintf>
  801212:	83 c4 10             	add    $0x10,%esp
  801215:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801218:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80121b:	c9                   	leave  
  80121c:	c3                   	ret    

0080121d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80121d:	55                   	push   %ebp
  80121e:	89 e5                	mov    %esp,%ebp
  801220:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801223:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80122a:	eb 06                	jmp    801232 <strlen+0x15>
		n++;
  80122c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80122f:	ff 45 08             	incl   0x8(%ebp)
  801232:	8b 45 08             	mov    0x8(%ebp),%eax
  801235:	8a 00                	mov    (%eax),%al
  801237:	84 c0                	test   %al,%al
  801239:	75 f1                	jne    80122c <strlen+0xf>
		n++;
	return n;
  80123b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80123e:	c9                   	leave  
  80123f:	c3                   	ret    

00801240 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801240:	55                   	push   %ebp
  801241:	89 e5                	mov    %esp,%ebp
  801243:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801246:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80124d:	eb 09                	jmp    801258 <strnlen+0x18>
		n++;
  80124f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801252:	ff 45 08             	incl   0x8(%ebp)
  801255:	ff 4d 0c             	decl   0xc(%ebp)
  801258:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80125c:	74 09                	je     801267 <strnlen+0x27>
  80125e:	8b 45 08             	mov    0x8(%ebp),%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	84 c0                	test   %al,%al
  801265:	75 e8                	jne    80124f <strnlen+0xf>
		n++;
	return n;
  801267:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80126a:	c9                   	leave  
  80126b:	c3                   	ret    

0080126c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80126c:	55                   	push   %ebp
  80126d:	89 e5                	mov    %esp,%ebp
  80126f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801278:	90                   	nop
  801279:	8b 45 08             	mov    0x8(%ebp),%eax
  80127c:	8d 50 01             	lea    0x1(%eax),%edx
  80127f:	89 55 08             	mov    %edx,0x8(%ebp)
  801282:	8b 55 0c             	mov    0xc(%ebp),%edx
  801285:	8d 4a 01             	lea    0x1(%edx),%ecx
  801288:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80128b:	8a 12                	mov    (%edx),%dl
  80128d:	88 10                	mov    %dl,(%eax)
  80128f:	8a 00                	mov    (%eax),%al
  801291:	84 c0                	test   %al,%al
  801293:	75 e4                	jne    801279 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801295:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801298:	c9                   	leave  
  801299:	c3                   	ret    

0080129a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80129a:	55                   	push   %ebp
  80129b:	89 e5                	mov    %esp,%ebp
  80129d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8012a6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012ad:	eb 1f                	jmp    8012ce <strncpy+0x34>
		*dst++ = *src;
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	8d 50 01             	lea    0x1(%eax),%edx
  8012b5:	89 55 08             	mov    %edx,0x8(%ebp)
  8012b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012bb:	8a 12                	mov    (%edx),%dl
  8012bd:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	8a 00                	mov    (%eax),%al
  8012c4:	84 c0                	test   %al,%al
  8012c6:	74 03                	je     8012cb <strncpy+0x31>
			src++;
  8012c8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012cb:	ff 45 fc             	incl   -0x4(%ebp)
  8012ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012d1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012d4:	72 d9                	jb     8012af <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012d9:	c9                   	leave  
  8012da:	c3                   	ret    

008012db <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012db:	55                   	push   %ebp
  8012dc:	89 e5                	mov    %esp,%ebp
  8012de:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012e7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012eb:	74 30                	je     80131d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012ed:	eb 16                	jmp    801305 <strlcpy+0x2a>
			*dst++ = *src++;
  8012ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f2:	8d 50 01             	lea    0x1(%eax),%edx
  8012f5:	89 55 08             	mov    %edx,0x8(%ebp)
  8012f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012fb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012fe:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801301:	8a 12                	mov    (%edx),%dl
  801303:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801305:	ff 4d 10             	decl   0x10(%ebp)
  801308:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80130c:	74 09                	je     801317 <strlcpy+0x3c>
  80130e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801311:	8a 00                	mov    (%eax),%al
  801313:	84 c0                	test   %al,%al
  801315:	75 d8                	jne    8012ef <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801317:	8b 45 08             	mov    0x8(%ebp),%eax
  80131a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80131d:	8b 55 08             	mov    0x8(%ebp),%edx
  801320:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801323:	29 c2                	sub    %eax,%edx
  801325:	89 d0                	mov    %edx,%eax
}
  801327:	c9                   	leave  
  801328:	c3                   	ret    

00801329 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801329:	55                   	push   %ebp
  80132a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80132c:	eb 06                	jmp    801334 <strcmp+0xb>
		p++, q++;
  80132e:	ff 45 08             	incl   0x8(%ebp)
  801331:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801334:	8b 45 08             	mov    0x8(%ebp),%eax
  801337:	8a 00                	mov    (%eax),%al
  801339:	84 c0                	test   %al,%al
  80133b:	74 0e                	je     80134b <strcmp+0x22>
  80133d:	8b 45 08             	mov    0x8(%ebp),%eax
  801340:	8a 10                	mov    (%eax),%dl
  801342:	8b 45 0c             	mov    0xc(%ebp),%eax
  801345:	8a 00                	mov    (%eax),%al
  801347:	38 c2                	cmp    %al,%dl
  801349:	74 e3                	je     80132e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80134b:	8b 45 08             	mov    0x8(%ebp),%eax
  80134e:	8a 00                	mov    (%eax),%al
  801350:	0f b6 d0             	movzbl %al,%edx
  801353:	8b 45 0c             	mov    0xc(%ebp),%eax
  801356:	8a 00                	mov    (%eax),%al
  801358:	0f b6 c0             	movzbl %al,%eax
  80135b:	29 c2                	sub    %eax,%edx
  80135d:	89 d0                	mov    %edx,%eax
}
  80135f:	5d                   	pop    %ebp
  801360:	c3                   	ret    

00801361 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801361:	55                   	push   %ebp
  801362:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801364:	eb 09                	jmp    80136f <strncmp+0xe>
		n--, p++, q++;
  801366:	ff 4d 10             	decl   0x10(%ebp)
  801369:	ff 45 08             	incl   0x8(%ebp)
  80136c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80136f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801373:	74 17                	je     80138c <strncmp+0x2b>
  801375:	8b 45 08             	mov    0x8(%ebp),%eax
  801378:	8a 00                	mov    (%eax),%al
  80137a:	84 c0                	test   %al,%al
  80137c:	74 0e                	je     80138c <strncmp+0x2b>
  80137e:	8b 45 08             	mov    0x8(%ebp),%eax
  801381:	8a 10                	mov    (%eax),%dl
  801383:	8b 45 0c             	mov    0xc(%ebp),%eax
  801386:	8a 00                	mov    (%eax),%al
  801388:	38 c2                	cmp    %al,%dl
  80138a:	74 da                	je     801366 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80138c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801390:	75 07                	jne    801399 <strncmp+0x38>
		return 0;
  801392:	b8 00 00 00 00       	mov    $0x0,%eax
  801397:	eb 14                	jmp    8013ad <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	8a 00                	mov    (%eax),%al
  80139e:	0f b6 d0             	movzbl %al,%edx
  8013a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	0f b6 c0             	movzbl %al,%eax
  8013a9:	29 c2                	sub    %eax,%edx
  8013ab:	89 d0                	mov    %edx,%eax
}
  8013ad:	5d                   	pop    %ebp
  8013ae:	c3                   	ret    

008013af <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8013af:	55                   	push   %ebp
  8013b0:	89 e5                	mov    %esp,%ebp
  8013b2:	83 ec 04             	sub    $0x4,%esp
  8013b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013bb:	eb 12                	jmp    8013cf <strchr+0x20>
		if (*s == c)
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	8a 00                	mov    (%eax),%al
  8013c2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013c5:	75 05                	jne    8013cc <strchr+0x1d>
			return (char *) s;
  8013c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ca:	eb 11                	jmp    8013dd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013cc:	ff 45 08             	incl   0x8(%ebp)
  8013cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d2:	8a 00                	mov    (%eax),%al
  8013d4:	84 c0                	test   %al,%al
  8013d6:	75 e5                	jne    8013bd <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013d8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013dd:	c9                   	leave  
  8013de:	c3                   	ret    

008013df <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013df:	55                   	push   %ebp
  8013e0:	89 e5                	mov    %esp,%ebp
  8013e2:	83 ec 04             	sub    $0x4,%esp
  8013e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013eb:	eb 0d                	jmp    8013fa <strfind+0x1b>
		if (*s == c)
  8013ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013f5:	74 0e                	je     801405 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013f7:	ff 45 08             	incl   0x8(%ebp)
  8013fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	84 c0                	test   %al,%al
  801401:	75 ea                	jne    8013ed <strfind+0xe>
  801403:	eb 01                	jmp    801406 <strfind+0x27>
		if (*s == c)
			break;
  801405:	90                   	nop
	return (char *) s;
  801406:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801409:	c9                   	leave  
  80140a:	c3                   	ret    

0080140b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80140b:	55                   	push   %ebp
  80140c:	89 e5                	mov    %esp,%ebp
  80140e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801411:	8b 45 08             	mov    0x8(%ebp),%eax
  801414:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801417:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80141b:	76 63                	jbe    801480 <memset+0x75>
		uint64 data_block = c;
  80141d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801420:	99                   	cltd   
  801421:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801424:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801427:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80142a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80142d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801431:	c1 e0 08             	shl    $0x8,%eax
  801434:	09 45 f0             	or     %eax,-0x10(%ebp)
  801437:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80143a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80143d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801440:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801444:	c1 e0 10             	shl    $0x10,%eax
  801447:	09 45 f0             	or     %eax,-0x10(%ebp)
  80144a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80144d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801450:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801453:	89 c2                	mov    %eax,%edx
  801455:	b8 00 00 00 00       	mov    $0x0,%eax
  80145a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80145d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801460:	eb 18                	jmp    80147a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801462:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801465:	8d 41 08             	lea    0x8(%ecx),%eax
  801468:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80146b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80146e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801471:	89 01                	mov    %eax,(%ecx)
  801473:	89 51 04             	mov    %edx,0x4(%ecx)
  801476:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80147a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80147e:	77 e2                	ja     801462 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801480:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801484:	74 23                	je     8014a9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801486:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801489:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80148c:	eb 0e                	jmp    80149c <memset+0x91>
			*p8++ = (uint8)c;
  80148e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801491:	8d 50 01             	lea    0x1(%eax),%edx
  801494:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801497:	8b 55 0c             	mov    0xc(%ebp),%edx
  80149a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80149c:	8b 45 10             	mov    0x10(%ebp),%eax
  80149f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8014a5:	85 c0                	test   %eax,%eax
  8014a7:	75 e5                	jne    80148e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014ac:	c9                   	leave  
  8014ad:	c3                   	ret    

008014ae <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8014ae:	55                   	push   %ebp
  8014af:	89 e5                	mov    %esp,%ebp
  8014b1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8014b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8014ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8014c0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014c4:	76 24                	jbe    8014ea <memcpy+0x3c>
		while(n >= 8){
  8014c6:	eb 1c                	jmp    8014e4 <memcpy+0x36>
			*d64 = *s64;
  8014c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014cb:	8b 50 04             	mov    0x4(%eax),%edx
  8014ce:	8b 00                	mov    (%eax),%eax
  8014d0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014d3:	89 01                	mov    %eax,(%ecx)
  8014d5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014d8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014dc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014e0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014e4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014e8:	77 de                	ja     8014c8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014ea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014ee:	74 31                	je     801521 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014fc:	eb 16                	jmp    801514 <memcpy+0x66>
			*d8++ = *s8++;
  8014fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801501:	8d 50 01             	lea    0x1(%eax),%edx
  801504:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801507:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80150a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80150d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801510:	8a 12                	mov    (%edx),%dl
  801512:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801514:	8b 45 10             	mov    0x10(%ebp),%eax
  801517:	8d 50 ff             	lea    -0x1(%eax),%edx
  80151a:	89 55 10             	mov    %edx,0x10(%ebp)
  80151d:	85 c0                	test   %eax,%eax
  80151f:	75 dd                	jne    8014fe <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801521:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
  801529:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80152c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801532:	8b 45 08             	mov    0x8(%ebp),%eax
  801535:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801538:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80153e:	73 50                	jae    801590 <memmove+0x6a>
  801540:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801543:	8b 45 10             	mov    0x10(%ebp),%eax
  801546:	01 d0                	add    %edx,%eax
  801548:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80154b:	76 43                	jbe    801590 <memmove+0x6a>
		s += n;
  80154d:	8b 45 10             	mov    0x10(%ebp),%eax
  801550:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801553:	8b 45 10             	mov    0x10(%ebp),%eax
  801556:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801559:	eb 10                	jmp    80156b <memmove+0x45>
			*--d = *--s;
  80155b:	ff 4d f8             	decl   -0x8(%ebp)
  80155e:	ff 4d fc             	decl   -0x4(%ebp)
  801561:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801564:	8a 10                	mov    (%eax),%dl
  801566:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801569:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80156b:	8b 45 10             	mov    0x10(%ebp),%eax
  80156e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801571:	89 55 10             	mov    %edx,0x10(%ebp)
  801574:	85 c0                	test   %eax,%eax
  801576:	75 e3                	jne    80155b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801578:	eb 23                	jmp    80159d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80157a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80157d:	8d 50 01             	lea    0x1(%eax),%edx
  801580:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801583:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801586:	8d 4a 01             	lea    0x1(%edx),%ecx
  801589:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80158c:	8a 12                	mov    (%edx),%dl
  80158e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801590:	8b 45 10             	mov    0x10(%ebp),%eax
  801593:	8d 50 ff             	lea    -0x1(%eax),%edx
  801596:	89 55 10             	mov    %edx,0x10(%ebp)
  801599:	85 c0                	test   %eax,%eax
  80159b:	75 dd                	jne    80157a <memmove+0x54>
			*d++ = *s++;

	return dst;
  80159d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015a0:	c9                   	leave  
  8015a1:	c3                   	ret    

008015a2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8015a2:	55                   	push   %ebp
  8015a3:	89 e5                	mov    %esp,%ebp
  8015a5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8015a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8015ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8015b4:	eb 2a                	jmp    8015e0 <memcmp+0x3e>
		if (*s1 != *s2)
  8015b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015b9:	8a 10                	mov    (%eax),%dl
  8015bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015be:	8a 00                	mov    (%eax),%al
  8015c0:	38 c2                	cmp    %al,%dl
  8015c2:	74 16                	je     8015da <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015c7:	8a 00                	mov    (%eax),%al
  8015c9:	0f b6 d0             	movzbl %al,%edx
  8015cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015cf:	8a 00                	mov    (%eax),%al
  8015d1:	0f b6 c0             	movzbl %al,%eax
  8015d4:	29 c2                	sub    %eax,%edx
  8015d6:	89 d0                	mov    %edx,%eax
  8015d8:	eb 18                	jmp    8015f2 <memcmp+0x50>
		s1++, s2++;
  8015da:	ff 45 fc             	incl   -0x4(%ebp)
  8015dd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015e6:	89 55 10             	mov    %edx,0x10(%ebp)
  8015e9:	85 c0                	test   %eax,%eax
  8015eb:	75 c9                	jne    8015b6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015ed:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015f2:	c9                   	leave  
  8015f3:	c3                   	ret    

008015f4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015f4:	55                   	push   %ebp
  8015f5:	89 e5                	mov    %esp,%ebp
  8015f7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015fa:	8b 55 08             	mov    0x8(%ebp),%edx
  8015fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801600:	01 d0                	add    %edx,%eax
  801602:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801605:	eb 15                	jmp    80161c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801607:	8b 45 08             	mov    0x8(%ebp),%eax
  80160a:	8a 00                	mov    (%eax),%al
  80160c:	0f b6 d0             	movzbl %al,%edx
  80160f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801612:	0f b6 c0             	movzbl %al,%eax
  801615:	39 c2                	cmp    %eax,%edx
  801617:	74 0d                	je     801626 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801619:	ff 45 08             	incl   0x8(%ebp)
  80161c:	8b 45 08             	mov    0x8(%ebp),%eax
  80161f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801622:	72 e3                	jb     801607 <memfind+0x13>
  801624:	eb 01                	jmp    801627 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801626:	90                   	nop
	return (void *) s;
  801627:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80162a:	c9                   	leave  
  80162b:	c3                   	ret    

0080162c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80162c:	55                   	push   %ebp
  80162d:	89 e5                	mov    %esp,%ebp
  80162f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801632:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801639:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801640:	eb 03                	jmp    801645 <strtol+0x19>
		s++;
  801642:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801645:	8b 45 08             	mov    0x8(%ebp),%eax
  801648:	8a 00                	mov    (%eax),%al
  80164a:	3c 20                	cmp    $0x20,%al
  80164c:	74 f4                	je     801642 <strtol+0x16>
  80164e:	8b 45 08             	mov    0x8(%ebp),%eax
  801651:	8a 00                	mov    (%eax),%al
  801653:	3c 09                	cmp    $0x9,%al
  801655:	74 eb                	je     801642 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801657:	8b 45 08             	mov    0x8(%ebp),%eax
  80165a:	8a 00                	mov    (%eax),%al
  80165c:	3c 2b                	cmp    $0x2b,%al
  80165e:	75 05                	jne    801665 <strtol+0x39>
		s++;
  801660:	ff 45 08             	incl   0x8(%ebp)
  801663:	eb 13                	jmp    801678 <strtol+0x4c>
	else if (*s == '-')
  801665:	8b 45 08             	mov    0x8(%ebp),%eax
  801668:	8a 00                	mov    (%eax),%al
  80166a:	3c 2d                	cmp    $0x2d,%al
  80166c:	75 0a                	jne    801678 <strtol+0x4c>
		s++, neg = 1;
  80166e:	ff 45 08             	incl   0x8(%ebp)
  801671:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801678:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80167c:	74 06                	je     801684 <strtol+0x58>
  80167e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801682:	75 20                	jne    8016a4 <strtol+0x78>
  801684:	8b 45 08             	mov    0x8(%ebp),%eax
  801687:	8a 00                	mov    (%eax),%al
  801689:	3c 30                	cmp    $0x30,%al
  80168b:	75 17                	jne    8016a4 <strtol+0x78>
  80168d:	8b 45 08             	mov    0x8(%ebp),%eax
  801690:	40                   	inc    %eax
  801691:	8a 00                	mov    (%eax),%al
  801693:	3c 78                	cmp    $0x78,%al
  801695:	75 0d                	jne    8016a4 <strtol+0x78>
		s += 2, base = 16;
  801697:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80169b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8016a2:	eb 28                	jmp    8016cc <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8016a4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a8:	75 15                	jne    8016bf <strtol+0x93>
  8016aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ad:	8a 00                	mov    (%eax),%al
  8016af:	3c 30                	cmp    $0x30,%al
  8016b1:	75 0c                	jne    8016bf <strtol+0x93>
		s++, base = 8;
  8016b3:	ff 45 08             	incl   0x8(%ebp)
  8016b6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8016bd:	eb 0d                	jmp    8016cc <strtol+0xa0>
	else if (base == 0)
  8016bf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016c3:	75 07                	jne    8016cc <strtol+0xa0>
		base = 10;
  8016c5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cf:	8a 00                	mov    (%eax),%al
  8016d1:	3c 2f                	cmp    $0x2f,%al
  8016d3:	7e 19                	jle    8016ee <strtol+0xc2>
  8016d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d8:	8a 00                	mov    (%eax),%al
  8016da:	3c 39                	cmp    $0x39,%al
  8016dc:	7f 10                	jg     8016ee <strtol+0xc2>
			dig = *s - '0';
  8016de:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e1:	8a 00                	mov    (%eax),%al
  8016e3:	0f be c0             	movsbl %al,%eax
  8016e6:	83 e8 30             	sub    $0x30,%eax
  8016e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016ec:	eb 42                	jmp    801730 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f1:	8a 00                	mov    (%eax),%al
  8016f3:	3c 60                	cmp    $0x60,%al
  8016f5:	7e 19                	jle    801710 <strtol+0xe4>
  8016f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fa:	8a 00                	mov    (%eax),%al
  8016fc:	3c 7a                	cmp    $0x7a,%al
  8016fe:	7f 10                	jg     801710 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801700:	8b 45 08             	mov    0x8(%ebp),%eax
  801703:	8a 00                	mov    (%eax),%al
  801705:	0f be c0             	movsbl %al,%eax
  801708:	83 e8 57             	sub    $0x57,%eax
  80170b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80170e:	eb 20                	jmp    801730 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801710:	8b 45 08             	mov    0x8(%ebp),%eax
  801713:	8a 00                	mov    (%eax),%al
  801715:	3c 40                	cmp    $0x40,%al
  801717:	7e 39                	jle    801752 <strtol+0x126>
  801719:	8b 45 08             	mov    0x8(%ebp),%eax
  80171c:	8a 00                	mov    (%eax),%al
  80171e:	3c 5a                	cmp    $0x5a,%al
  801720:	7f 30                	jg     801752 <strtol+0x126>
			dig = *s - 'A' + 10;
  801722:	8b 45 08             	mov    0x8(%ebp),%eax
  801725:	8a 00                	mov    (%eax),%al
  801727:	0f be c0             	movsbl %al,%eax
  80172a:	83 e8 37             	sub    $0x37,%eax
  80172d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801730:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801733:	3b 45 10             	cmp    0x10(%ebp),%eax
  801736:	7d 19                	jge    801751 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801738:	ff 45 08             	incl   0x8(%ebp)
  80173b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80173e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801742:	89 c2                	mov    %eax,%edx
  801744:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801747:	01 d0                	add    %edx,%eax
  801749:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80174c:	e9 7b ff ff ff       	jmp    8016cc <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801751:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801752:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801756:	74 08                	je     801760 <strtol+0x134>
		*endptr = (char *) s;
  801758:	8b 45 0c             	mov    0xc(%ebp),%eax
  80175b:	8b 55 08             	mov    0x8(%ebp),%edx
  80175e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801760:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801764:	74 07                	je     80176d <strtol+0x141>
  801766:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801769:	f7 d8                	neg    %eax
  80176b:	eb 03                	jmp    801770 <strtol+0x144>
  80176d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <ltostr>:

void
ltostr(long value, char *str)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
  801775:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801778:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80177f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801786:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80178a:	79 13                	jns    80179f <ltostr+0x2d>
	{
		neg = 1;
  80178c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801793:	8b 45 0c             	mov    0xc(%ebp),%eax
  801796:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801799:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80179c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8017a7:	99                   	cltd   
  8017a8:	f7 f9                	idiv   %ecx
  8017aa:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8017ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017b0:	8d 50 01             	lea    0x1(%eax),%edx
  8017b3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017b6:	89 c2                	mov    %eax,%edx
  8017b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017bb:	01 d0                	add    %edx,%eax
  8017bd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017c0:	83 c2 30             	add    $0x30,%edx
  8017c3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017c5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017c8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017cd:	f7 e9                	imul   %ecx
  8017cf:	c1 fa 02             	sar    $0x2,%edx
  8017d2:	89 c8                	mov    %ecx,%eax
  8017d4:	c1 f8 1f             	sar    $0x1f,%eax
  8017d7:	29 c2                	sub    %eax,%edx
  8017d9:	89 d0                	mov    %edx,%eax
  8017db:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017de:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017e2:	75 bb                	jne    80179f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017e4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017ee:	48                   	dec    %eax
  8017ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017f2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017f6:	74 3d                	je     801835 <ltostr+0xc3>
		start = 1 ;
  8017f8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017ff:	eb 34                	jmp    801835 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801801:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801804:	8b 45 0c             	mov    0xc(%ebp),%eax
  801807:	01 d0                	add    %edx,%eax
  801809:	8a 00                	mov    (%eax),%al
  80180b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80180e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801811:	8b 45 0c             	mov    0xc(%ebp),%eax
  801814:	01 c2                	add    %eax,%edx
  801816:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801819:	8b 45 0c             	mov    0xc(%ebp),%eax
  80181c:	01 c8                	add    %ecx,%eax
  80181e:	8a 00                	mov    (%eax),%al
  801820:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801822:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801825:	8b 45 0c             	mov    0xc(%ebp),%eax
  801828:	01 c2                	add    %eax,%edx
  80182a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80182d:	88 02                	mov    %al,(%edx)
		start++ ;
  80182f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801832:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801835:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801838:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80183b:	7c c4                	jl     801801 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80183d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801840:	8b 45 0c             	mov    0xc(%ebp),%eax
  801843:	01 d0                	add    %edx,%eax
  801845:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801848:	90                   	nop
  801849:	c9                   	leave  
  80184a:	c3                   	ret    

0080184b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80184b:	55                   	push   %ebp
  80184c:	89 e5                	mov    %esp,%ebp
  80184e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801851:	ff 75 08             	pushl  0x8(%ebp)
  801854:	e8 c4 f9 ff ff       	call   80121d <strlen>
  801859:	83 c4 04             	add    $0x4,%esp
  80185c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80185f:	ff 75 0c             	pushl  0xc(%ebp)
  801862:	e8 b6 f9 ff ff       	call   80121d <strlen>
  801867:	83 c4 04             	add    $0x4,%esp
  80186a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80186d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801874:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80187b:	eb 17                	jmp    801894 <strcconcat+0x49>
		final[s] = str1[s] ;
  80187d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801880:	8b 45 10             	mov    0x10(%ebp),%eax
  801883:	01 c2                	add    %eax,%edx
  801885:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801888:	8b 45 08             	mov    0x8(%ebp),%eax
  80188b:	01 c8                	add    %ecx,%eax
  80188d:	8a 00                	mov    (%eax),%al
  80188f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801891:	ff 45 fc             	incl   -0x4(%ebp)
  801894:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801897:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80189a:	7c e1                	jl     80187d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80189c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8018a3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8018aa:	eb 1f                	jmp    8018cb <strcconcat+0x80>
		final[s++] = str2[i] ;
  8018ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018af:	8d 50 01             	lea    0x1(%eax),%edx
  8018b2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8018b5:	89 c2                	mov    %eax,%edx
  8018b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ba:	01 c2                	add    %eax,%edx
  8018bc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018c2:	01 c8                	add    %ecx,%eax
  8018c4:	8a 00                	mov    (%eax),%al
  8018c6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018c8:	ff 45 f8             	incl   -0x8(%ebp)
  8018cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ce:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018d1:	7c d9                	jl     8018ac <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018d3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d9:	01 d0                	add    %edx,%eax
  8018db:	c6 00 00             	movb   $0x0,(%eax)
}
  8018de:	90                   	nop
  8018df:	c9                   	leave  
  8018e0:	c3                   	ret    

008018e1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018e1:	55                   	push   %ebp
  8018e2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8018e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8018f0:	8b 00                	mov    (%eax),%eax
  8018f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8018fc:	01 d0                	add    %edx,%eax
  8018fe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801904:	eb 0c                	jmp    801912 <strsplit+0x31>
			*string++ = 0;
  801906:	8b 45 08             	mov    0x8(%ebp),%eax
  801909:	8d 50 01             	lea    0x1(%eax),%edx
  80190c:	89 55 08             	mov    %edx,0x8(%ebp)
  80190f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801912:	8b 45 08             	mov    0x8(%ebp),%eax
  801915:	8a 00                	mov    (%eax),%al
  801917:	84 c0                	test   %al,%al
  801919:	74 18                	je     801933 <strsplit+0x52>
  80191b:	8b 45 08             	mov    0x8(%ebp),%eax
  80191e:	8a 00                	mov    (%eax),%al
  801920:	0f be c0             	movsbl %al,%eax
  801923:	50                   	push   %eax
  801924:	ff 75 0c             	pushl  0xc(%ebp)
  801927:	e8 83 fa ff ff       	call   8013af <strchr>
  80192c:	83 c4 08             	add    $0x8,%esp
  80192f:	85 c0                	test   %eax,%eax
  801931:	75 d3                	jne    801906 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801933:	8b 45 08             	mov    0x8(%ebp),%eax
  801936:	8a 00                	mov    (%eax),%al
  801938:	84 c0                	test   %al,%al
  80193a:	74 5a                	je     801996 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80193c:	8b 45 14             	mov    0x14(%ebp),%eax
  80193f:	8b 00                	mov    (%eax),%eax
  801941:	83 f8 0f             	cmp    $0xf,%eax
  801944:	75 07                	jne    80194d <strsplit+0x6c>
		{
			return 0;
  801946:	b8 00 00 00 00       	mov    $0x0,%eax
  80194b:	eb 66                	jmp    8019b3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80194d:	8b 45 14             	mov    0x14(%ebp),%eax
  801950:	8b 00                	mov    (%eax),%eax
  801952:	8d 48 01             	lea    0x1(%eax),%ecx
  801955:	8b 55 14             	mov    0x14(%ebp),%edx
  801958:	89 0a                	mov    %ecx,(%edx)
  80195a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801961:	8b 45 10             	mov    0x10(%ebp),%eax
  801964:	01 c2                	add    %eax,%edx
  801966:	8b 45 08             	mov    0x8(%ebp),%eax
  801969:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80196b:	eb 03                	jmp    801970 <strsplit+0x8f>
			string++;
  80196d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801970:	8b 45 08             	mov    0x8(%ebp),%eax
  801973:	8a 00                	mov    (%eax),%al
  801975:	84 c0                	test   %al,%al
  801977:	74 8b                	je     801904 <strsplit+0x23>
  801979:	8b 45 08             	mov    0x8(%ebp),%eax
  80197c:	8a 00                	mov    (%eax),%al
  80197e:	0f be c0             	movsbl %al,%eax
  801981:	50                   	push   %eax
  801982:	ff 75 0c             	pushl  0xc(%ebp)
  801985:	e8 25 fa ff ff       	call   8013af <strchr>
  80198a:	83 c4 08             	add    $0x8,%esp
  80198d:	85 c0                	test   %eax,%eax
  80198f:	74 dc                	je     80196d <strsplit+0x8c>
			string++;
	}
  801991:	e9 6e ff ff ff       	jmp    801904 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801996:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801997:	8b 45 14             	mov    0x14(%ebp),%eax
  80199a:	8b 00                	mov    (%eax),%eax
  80199c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8019a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8019a6:	01 d0                	add    %edx,%eax
  8019a8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8019ae:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8019b3:	c9                   	leave  
  8019b4:	c3                   	ret    

008019b5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8019b5:	55                   	push   %ebp
  8019b6:	89 e5                	mov    %esp,%ebp
  8019b8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8019bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8019be:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019c1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019c8:	eb 4a                	jmp    801a14 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019ca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d0:	01 c2                	add    %eax,%edx
  8019d2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d8:	01 c8                	add    %ecx,%eax
  8019da:	8a 00                	mov    (%eax),%al
  8019dc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019de:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e4:	01 d0                	add    %edx,%eax
  8019e6:	8a 00                	mov    (%eax),%al
  8019e8:	3c 40                	cmp    $0x40,%al
  8019ea:	7e 25                	jle    801a11 <str2lower+0x5c>
  8019ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f2:	01 d0                	add    %edx,%eax
  8019f4:	8a 00                	mov    (%eax),%al
  8019f6:	3c 5a                	cmp    $0x5a,%al
  8019f8:	7f 17                	jg     801a11 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019fa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801a00:	01 d0                	add    %edx,%eax
  801a02:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a05:	8b 55 08             	mov    0x8(%ebp),%edx
  801a08:	01 ca                	add    %ecx,%edx
  801a0a:	8a 12                	mov    (%edx),%dl
  801a0c:	83 c2 20             	add    $0x20,%edx
  801a0f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801a11:	ff 45 fc             	incl   -0x4(%ebp)
  801a14:	ff 75 0c             	pushl  0xc(%ebp)
  801a17:	e8 01 f8 ff ff       	call   80121d <strlen>
  801a1c:	83 c4 04             	add    $0x4,%esp
  801a1f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a22:	7f a6                	jg     8019ca <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a24:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a27:	c9                   	leave  
  801a28:	c3                   	ret    

00801a29 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801a29:	55                   	push   %ebp
  801a2a:	89 e5                	mov    %esp,%ebp
  801a2c:	57                   	push   %edi
  801a2d:	56                   	push   %esi
  801a2e:	53                   	push   %ebx
  801a2f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801a32:	8b 45 08             	mov    0x8(%ebp),%eax
  801a35:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a38:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a3b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a3e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801a41:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801a44:	cd 30                	int    $0x30
  801a46:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801a49:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801a4c:	83 c4 10             	add    $0x10,%esp
  801a4f:	5b                   	pop    %ebx
  801a50:	5e                   	pop    %esi
  801a51:	5f                   	pop    %edi
  801a52:	5d                   	pop    %ebp
  801a53:	c3                   	ret    

00801a54 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801a54:	55                   	push   %ebp
  801a55:	89 e5                	mov    %esp,%ebp
  801a57:	83 ec 04             	sub    $0x4,%esp
  801a5a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a5d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801a60:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a63:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a67:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6a:	6a 00                	push   $0x0
  801a6c:	51                   	push   %ecx
  801a6d:	52                   	push   %edx
  801a6e:	ff 75 0c             	pushl  0xc(%ebp)
  801a71:	50                   	push   %eax
  801a72:	6a 00                	push   $0x0
  801a74:	e8 b0 ff ff ff       	call   801a29 <syscall>
  801a79:	83 c4 18             	add    $0x18,%esp
}
  801a7c:	90                   	nop
  801a7d:	c9                   	leave  
  801a7e:	c3                   	ret    

00801a7f <sys_cgetc>:

int
sys_cgetc(void)
{
  801a7f:	55                   	push   %ebp
  801a80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801a82:	6a 00                	push   $0x0
  801a84:	6a 00                	push   $0x0
  801a86:	6a 00                	push   $0x0
  801a88:	6a 00                	push   $0x0
  801a8a:	6a 00                	push   $0x0
  801a8c:	6a 02                	push   $0x2
  801a8e:	e8 96 ff ff ff       	call   801a29 <syscall>
  801a93:	83 c4 18             	add    $0x18,%esp
}
  801a96:	c9                   	leave  
  801a97:	c3                   	ret    

00801a98 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801a98:	55                   	push   %ebp
  801a99:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 00                	push   $0x0
  801a9f:	6a 00                	push   $0x0
  801aa1:	6a 00                	push   $0x0
  801aa3:	6a 00                	push   $0x0
  801aa5:	6a 03                	push   $0x3
  801aa7:	e8 7d ff ff ff       	call   801a29 <syscall>
  801aac:	83 c4 18             	add    $0x18,%esp
}
  801aaf:	90                   	nop
  801ab0:	c9                   	leave  
  801ab1:	c3                   	ret    

00801ab2 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ab2:	55                   	push   %ebp
  801ab3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 00                	push   $0x0
  801abb:	6a 00                	push   $0x0
  801abd:	6a 00                	push   $0x0
  801abf:	6a 04                	push   $0x4
  801ac1:	e8 63 ff ff ff       	call   801a29 <syscall>
  801ac6:	83 c4 18             	add    $0x18,%esp
}
  801ac9:	90                   	nop
  801aca:	c9                   	leave  
  801acb:	c3                   	ret    

00801acc <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801acc:	55                   	push   %ebp
  801acd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801acf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 00                	push   $0x0
  801ad9:	6a 00                	push   $0x0
  801adb:	52                   	push   %edx
  801adc:	50                   	push   %eax
  801add:	6a 08                	push   $0x8
  801adf:	e8 45 ff ff ff       	call   801a29 <syscall>
  801ae4:	83 c4 18             	add    $0x18,%esp
}
  801ae7:	c9                   	leave  
  801ae8:	c3                   	ret    

00801ae9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801ae9:	55                   	push   %ebp
  801aea:	89 e5                	mov    %esp,%ebp
  801aec:	56                   	push   %esi
  801aed:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801aee:	8b 75 18             	mov    0x18(%ebp),%esi
  801af1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801af4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801af7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801afa:	8b 45 08             	mov    0x8(%ebp),%eax
  801afd:	56                   	push   %esi
  801afe:	53                   	push   %ebx
  801aff:	51                   	push   %ecx
  801b00:	52                   	push   %edx
  801b01:	50                   	push   %eax
  801b02:	6a 09                	push   $0x9
  801b04:	e8 20 ff ff ff       	call   801a29 <syscall>
  801b09:	83 c4 18             	add    $0x18,%esp
}
  801b0c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801b0f:	5b                   	pop    %ebx
  801b10:	5e                   	pop    %esi
  801b11:	5d                   	pop    %ebp
  801b12:	c3                   	ret    

00801b13 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801b13:	55                   	push   %ebp
  801b14:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801b16:	6a 00                	push   $0x0
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	ff 75 08             	pushl  0x8(%ebp)
  801b21:	6a 0a                	push   $0xa
  801b23:	e8 01 ff ff ff       	call   801a29 <syscall>
  801b28:	83 c4 18             	add    $0x18,%esp
}
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801b30:	6a 00                	push   $0x0
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	ff 75 0c             	pushl  0xc(%ebp)
  801b39:	ff 75 08             	pushl  0x8(%ebp)
  801b3c:	6a 0b                	push   $0xb
  801b3e:	e8 e6 fe ff ff       	call   801a29 <syscall>
  801b43:	83 c4 18             	add    $0x18,%esp
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801b4b:	6a 00                	push   $0x0
  801b4d:	6a 00                	push   $0x0
  801b4f:	6a 00                	push   $0x0
  801b51:	6a 00                	push   $0x0
  801b53:	6a 00                	push   $0x0
  801b55:	6a 0c                	push   $0xc
  801b57:	e8 cd fe ff ff       	call   801a29 <syscall>
  801b5c:	83 c4 18             	add    $0x18,%esp
}
  801b5f:	c9                   	leave  
  801b60:	c3                   	ret    

00801b61 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801b61:	55                   	push   %ebp
  801b62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801b64:	6a 00                	push   $0x0
  801b66:	6a 00                	push   $0x0
  801b68:	6a 00                	push   $0x0
  801b6a:	6a 00                	push   $0x0
  801b6c:	6a 00                	push   $0x0
  801b6e:	6a 0d                	push   $0xd
  801b70:	e8 b4 fe ff ff       	call   801a29 <syscall>
  801b75:	83 c4 18             	add    $0x18,%esp
}
  801b78:	c9                   	leave  
  801b79:	c3                   	ret    

00801b7a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801b7a:	55                   	push   %ebp
  801b7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801b7d:	6a 00                	push   $0x0
  801b7f:	6a 00                	push   $0x0
  801b81:	6a 00                	push   $0x0
  801b83:	6a 00                	push   $0x0
  801b85:	6a 00                	push   $0x0
  801b87:	6a 0e                	push   $0xe
  801b89:	e8 9b fe ff ff       	call   801a29 <syscall>
  801b8e:	83 c4 18             	add    $0x18,%esp
}
  801b91:	c9                   	leave  
  801b92:	c3                   	ret    

00801b93 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801b93:	55                   	push   %ebp
  801b94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801b96:	6a 00                	push   $0x0
  801b98:	6a 00                	push   $0x0
  801b9a:	6a 00                	push   $0x0
  801b9c:	6a 00                	push   $0x0
  801b9e:	6a 00                	push   $0x0
  801ba0:	6a 0f                	push   $0xf
  801ba2:	e8 82 fe ff ff       	call   801a29 <syscall>
  801ba7:	83 c4 18             	add    $0x18,%esp
}
  801baa:	c9                   	leave  
  801bab:	c3                   	ret    

00801bac <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801bac:	55                   	push   %ebp
  801bad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801baf:	6a 00                	push   $0x0
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 00                	push   $0x0
  801bb5:	6a 00                	push   $0x0
  801bb7:	ff 75 08             	pushl  0x8(%ebp)
  801bba:	6a 10                	push   $0x10
  801bbc:	e8 68 fe ff ff       	call   801a29 <syscall>
  801bc1:	83 c4 18             	add    $0x18,%esp
}
  801bc4:	c9                   	leave  
  801bc5:	c3                   	ret    

00801bc6 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801bc6:	55                   	push   %ebp
  801bc7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801bc9:	6a 00                	push   $0x0
  801bcb:	6a 00                	push   $0x0
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 11                	push   $0x11
  801bd5:	e8 4f fe ff ff       	call   801a29 <syscall>
  801bda:	83 c4 18             	add    $0x18,%esp
}
  801bdd:	90                   	nop
  801bde:	c9                   	leave  
  801bdf:	c3                   	ret    

00801be0 <sys_cputc>:

void
sys_cputc(const char c)
{
  801be0:	55                   	push   %ebp
  801be1:	89 e5                	mov    %esp,%ebp
  801be3:	83 ec 04             	sub    $0x4,%esp
  801be6:	8b 45 08             	mov    0x8(%ebp),%eax
  801be9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801bec:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801bf0:	6a 00                	push   $0x0
  801bf2:	6a 00                	push   $0x0
  801bf4:	6a 00                	push   $0x0
  801bf6:	6a 00                	push   $0x0
  801bf8:	50                   	push   %eax
  801bf9:	6a 01                	push   $0x1
  801bfb:	e8 29 fe ff ff       	call   801a29 <syscall>
  801c00:	83 c4 18             	add    $0x18,%esp
}
  801c03:	90                   	nop
  801c04:	c9                   	leave  
  801c05:	c3                   	ret    

00801c06 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801c06:	55                   	push   %ebp
  801c07:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801c09:	6a 00                	push   $0x0
  801c0b:	6a 00                	push   $0x0
  801c0d:	6a 00                	push   $0x0
  801c0f:	6a 00                	push   $0x0
  801c11:	6a 00                	push   $0x0
  801c13:	6a 14                	push   $0x14
  801c15:	e8 0f fe ff ff       	call   801a29 <syscall>
  801c1a:	83 c4 18             	add    $0x18,%esp
}
  801c1d:	90                   	nop
  801c1e:	c9                   	leave  
  801c1f:	c3                   	ret    

00801c20 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801c20:	55                   	push   %ebp
  801c21:	89 e5                	mov    %esp,%ebp
  801c23:	83 ec 04             	sub    $0x4,%esp
  801c26:	8b 45 10             	mov    0x10(%ebp),%eax
  801c29:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801c2c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c2f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801c33:	8b 45 08             	mov    0x8(%ebp),%eax
  801c36:	6a 00                	push   $0x0
  801c38:	51                   	push   %ecx
  801c39:	52                   	push   %edx
  801c3a:	ff 75 0c             	pushl  0xc(%ebp)
  801c3d:	50                   	push   %eax
  801c3e:	6a 15                	push   $0x15
  801c40:	e8 e4 fd ff ff       	call   801a29 <syscall>
  801c45:	83 c4 18             	add    $0x18,%esp
}
  801c48:	c9                   	leave  
  801c49:	c3                   	ret    

00801c4a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801c4a:	55                   	push   %ebp
  801c4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801c4d:	8b 55 10             	mov    0x10(%ebp),%edx
  801c50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c53:	6a 00                	push   $0x0
  801c55:	6a 00                	push   $0x0
  801c57:	52                   	push   %edx
  801c58:	50                   	push   %eax
  801c59:	ff 75 08             	pushl  0x8(%ebp)
  801c5c:	6a 16                	push   $0x16
  801c5e:	e8 c6 fd ff ff       	call   801a29 <syscall>
  801c63:	83 c4 18             	add    $0x18,%esp
}
  801c66:	c9                   	leave  
  801c67:	c3                   	ret    

00801c68 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801c68:	55                   	push   %ebp
  801c69:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c71:	6a 00                	push   $0x0
  801c73:	6a 00                	push   $0x0
  801c75:	6a 00                	push   $0x0
  801c77:	52                   	push   %edx
  801c78:	50                   	push   %eax
  801c79:	6a 17                	push   $0x17
  801c7b:	e8 a9 fd ff ff       	call   801a29 <syscall>
  801c80:	83 c4 18             	add    $0x18,%esp
}
  801c83:	c9                   	leave  
  801c84:	c3                   	ret    

00801c85 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801c85:	55                   	push   %ebp
  801c86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c88:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8e:	6a 00                	push   $0x0
  801c90:	6a 00                	push   $0x0
  801c92:	6a 00                	push   $0x0
  801c94:	52                   	push   %edx
  801c95:	50                   	push   %eax
  801c96:	6a 18                	push   $0x18
  801c98:	e8 8c fd ff ff       	call   801a29 <syscall>
  801c9d:	83 c4 18             	add    $0x18,%esp
}
  801ca0:	c9                   	leave  
  801ca1:	c3                   	ret    

00801ca2 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ca5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca8:	6a 00                	push   $0x0
  801caa:	ff 75 14             	pushl  0x14(%ebp)
  801cad:	ff 75 10             	pushl  0x10(%ebp)
  801cb0:	ff 75 0c             	pushl  0xc(%ebp)
  801cb3:	50                   	push   %eax
  801cb4:	6a 19                	push   $0x19
  801cb6:	e8 6e fd ff ff       	call   801a29 <syscall>
  801cbb:	83 c4 18             	add    $0x18,%esp
}
  801cbe:	c9                   	leave  
  801cbf:	c3                   	ret    

00801cc0 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801cc0:	55                   	push   %ebp
  801cc1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc6:	6a 00                	push   $0x0
  801cc8:	6a 00                	push   $0x0
  801cca:	6a 00                	push   $0x0
  801ccc:	6a 00                	push   $0x0
  801cce:	50                   	push   %eax
  801ccf:	6a 1a                	push   $0x1a
  801cd1:	e8 53 fd ff ff       	call   801a29 <syscall>
  801cd6:	83 c4 18             	add    $0x18,%esp
}
  801cd9:	90                   	nop
  801cda:	c9                   	leave  
  801cdb:	c3                   	ret    

00801cdc <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801cdc:	55                   	push   %ebp
  801cdd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce2:	6a 00                	push   $0x0
  801ce4:	6a 00                	push   $0x0
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 00                	push   $0x0
  801cea:	50                   	push   %eax
  801ceb:	6a 1b                	push   $0x1b
  801ced:	e8 37 fd ff ff       	call   801a29 <syscall>
  801cf2:	83 c4 18             	add    $0x18,%esp
}
  801cf5:	c9                   	leave  
  801cf6:	c3                   	ret    

00801cf7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801cf7:	55                   	push   %ebp
  801cf8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801cfa:	6a 00                	push   $0x0
  801cfc:	6a 00                	push   $0x0
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 05                	push   $0x5
  801d06:	e8 1e fd ff ff       	call   801a29 <syscall>
  801d0b:	83 c4 18             	add    $0x18,%esp
}
  801d0e:	c9                   	leave  
  801d0f:	c3                   	ret    

00801d10 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801d10:	55                   	push   %ebp
  801d11:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801d13:	6a 00                	push   $0x0
  801d15:	6a 00                	push   $0x0
  801d17:	6a 00                	push   $0x0
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 06                	push   $0x6
  801d1f:	e8 05 fd ff ff       	call   801a29 <syscall>
  801d24:	83 c4 18             	add    $0x18,%esp
}
  801d27:	c9                   	leave  
  801d28:	c3                   	ret    

00801d29 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801d29:	55                   	push   %ebp
  801d2a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801d2c:	6a 00                	push   $0x0
  801d2e:	6a 00                	push   $0x0
  801d30:	6a 00                	push   $0x0
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 07                	push   $0x7
  801d38:	e8 ec fc ff ff       	call   801a29 <syscall>
  801d3d:	83 c4 18             	add    $0x18,%esp
}
  801d40:	c9                   	leave  
  801d41:	c3                   	ret    

00801d42 <sys_exit_env>:


void sys_exit_env(void)
{
  801d42:	55                   	push   %ebp
  801d43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801d45:	6a 00                	push   $0x0
  801d47:	6a 00                	push   $0x0
  801d49:	6a 00                	push   $0x0
  801d4b:	6a 00                	push   $0x0
  801d4d:	6a 00                	push   $0x0
  801d4f:	6a 1c                	push   $0x1c
  801d51:	e8 d3 fc ff ff       	call   801a29 <syscall>
  801d56:	83 c4 18             	add    $0x18,%esp
}
  801d59:	90                   	nop
  801d5a:	c9                   	leave  
  801d5b:	c3                   	ret    

00801d5c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801d5c:	55                   	push   %ebp
  801d5d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801d5f:	6a 00                	push   $0x0
  801d61:	6a 00                	push   $0x0
  801d63:	ff 75 10             	pushl  0x10(%ebp)
  801d66:	ff 75 0c             	pushl  0xc(%ebp)
  801d69:	ff 75 08             	pushl  0x8(%ebp)
  801d6c:	6a 13                	push   $0x13
  801d6e:	e8 b6 fc ff ff       	call   801a29 <syscall>
  801d73:	83 c4 18             	add    $0x18,%esp
	return ;
  801d76:	90                   	nop
}
  801d77:	c9                   	leave  
  801d78:	c3                   	ret    

00801d79 <sys_rcr2>:
uint32 sys_rcr2()
{
  801d79:	55                   	push   %ebp
  801d7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801d7c:	6a 00                	push   $0x0
  801d7e:	6a 00                	push   $0x0
  801d80:	6a 00                	push   $0x0
  801d82:	6a 00                	push   $0x0
  801d84:	6a 00                	push   $0x0
  801d86:	6a 1e                	push   $0x1e
  801d88:	e8 9c fc ff ff       	call   801a29 <syscall>
  801d8d:	83 c4 18             	add    $0x18,%esp
}
  801d90:	c9                   	leave  
  801d91:	c3                   	ret    

00801d92 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801d92:	55                   	push   %ebp
  801d93:	89 e5                	mov    %esp,%ebp
  801d95:	83 ec 04             	sub    $0x4,%esp
  801d98:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801d9e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801da2:	6a 00                	push   $0x0
  801da4:	6a 00                	push   $0x0
  801da6:	6a 00                	push   $0x0
  801da8:	6a 00                	push   $0x0
  801daa:	50                   	push   %eax
  801dab:	6a 1f                	push   $0x1f
  801dad:	e8 77 fc ff ff       	call   801a29 <syscall>
  801db2:	83 c4 18             	add    $0x18,%esp
	return ;
  801db5:	90                   	nop
}
  801db6:	c9                   	leave  
  801db7:	c3                   	ret    

00801db8 <rsttst>:
void rsttst()
{
  801db8:	55                   	push   %ebp
  801db9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801dbb:	6a 00                	push   $0x0
  801dbd:	6a 00                	push   $0x0
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 21                	push   $0x21
  801dc7:	e8 5d fc ff ff       	call   801a29 <syscall>
  801dcc:	83 c4 18             	add    $0x18,%esp
	return ;
  801dcf:	90                   	nop
}
  801dd0:	c9                   	leave  
  801dd1:	c3                   	ret    

00801dd2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801dd2:	55                   	push   %ebp
  801dd3:	89 e5                	mov    %esp,%ebp
  801dd5:	83 ec 04             	sub    $0x4,%esp
  801dd8:	8b 45 14             	mov    0x14(%ebp),%eax
  801ddb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801dde:	8b 55 18             	mov    0x18(%ebp),%edx
  801de1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801de5:	52                   	push   %edx
  801de6:	50                   	push   %eax
  801de7:	ff 75 10             	pushl  0x10(%ebp)
  801dea:	ff 75 0c             	pushl  0xc(%ebp)
  801ded:	ff 75 08             	pushl  0x8(%ebp)
  801df0:	6a 20                	push   $0x20
  801df2:	e8 32 fc ff ff       	call   801a29 <syscall>
  801df7:	83 c4 18             	add    $0x18,%esp
	return ;
  801dfa:	90                   	nop
}
  801dfb:	c9                   	leave  
  801dfc:	c3                   	ret    

00801dfd <chktst>:
void chktst(uint32 n)
{
  801dfd:	55                   	push   %ebp
  801dfe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801e00:	6a 00                	push   $0x0
  801e02:	6a 00                	push   $0x0
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	ff 75 08             	pushl  0x8(%ebp)
  801e0b:	6a 22                	push   $0x22
  801e0d:	e8 17 fc ff ff       	call   801a29 <syscall>
  801e12:	83 c4 18             	add    $0x18,%esp
	return ;
  801e15:	90                   	nop
}
  801e16:	c9                   	leave  
  801e17:	c3                   	ret    

00801e18 <inctst>:

void inctst()
{
  801e18:	55                   	push   %ebp
  801e19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801e1b:	6a 00                	push   $0x0
  801e1d:	6a 00                	push   $0x0
  801e1f:	6a 00                	push   $0x0
  801e21:	6a 00                	push   $0x0
  801e23:	6a 00                	push   $0x0
  801e25:	6a 23                	push   $0x23
  801e27:	e8 fd fb ff ff       	call   801a29 <syscall>
  801e2c:	83 c4 18             	add    $0x18,%esp
	return ;
  801e2f:	90                   	nop
}
  801e30:	c9                   	leave  
  801e31:	c3                   	ret    

00801e32 <gettst>:
uint32 gettst()
{
  801e32:	55                   	push   %ebp
  801e33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	6a 00                	push   $0x0
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 00                	push   $0x0
  801e3f:	6a 24                	push   $0x24
  801e41:	e8 e3 fb ff ff       	call   801a29 <syscall>
  801e46:	83 c4 18             	add    $0x18,%esp
}
  801e49:	c9                   	leave  
  801e4a:	c3                   	ret    

00801e4b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801e4b:	55                   	push   %ebp
  801e4c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 00                	push   $0x0
  801e58:	6a 25                	push   $0x25
  801e5a:	e8 ca fb ff ff       	call   801a29 <syscall>
  801e5f:	83 c4 18             	add    $0x18,%esp
  801e62:	a3 f8 b0 99 00       	mov    %eax,0x99b0f8
	return uheapPlaceStrategy ;
  801e67:	a1 f8 b0 99 00       	mov    0x99b0f8,%eax
}
  801e6c:	c9                   	leave  
  801e6d:	c3                   	ret    

00801e6e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801e6e:	55                   	push   %ebp
  801e6f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801e71:	8b 45 08             	mov    0x8(%ebp),%eax
  801e74:	a3 f8 b0 99 00       	mov    %eax,0x99b0f8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801e79:	6a 00                	push   $0x0
  801e7b:	6a 00                	push   $0x0
  801e7d:	6a 00                	push   $0x0
  801e7f:	6a 00                	push   $0x0
  801e81:	ff 75 08             	pushl  0x8(%ebp)
  801e84:	6a 26                	push   $0x26
  801e86:	e8 9e fb ff ff       	call   801a29 <syscall>
  801e8b:	83 c4 18             	add    $0x18,%esp
	return ;
  801e8e:	90                   	nop
}
  801e8f:	c9                   	leave  
  801e90:	c3                   	ret    

00801e91 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801e91:	55                   	push   %ebp
  801e92:	89 e5                	mov    %esp,%ebp
  801e94:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801e95:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e98:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e9b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea1:	6a 00                	push   $0x0
  801ea3:	53                   	push   %ebx
  801ea4:	51                   	push   %ecx
  801ea5:	52                   	push   %edx
  801ea6:	50                   	push   %eax
  801ea7:	6a 27                	push   $0x27
  801ea9:	e8 7b fb ff ff       	call   801a29 <syscall>
  801eae:	83 c4 18             	add    $0x18,%esp
}
  801eb1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801eb4:	c9                   	leave  
  801eb5:	c3                   	ret    

00801eb6 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801eb6:	55                   	push   %ebp
  801eb7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801eb9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	52                   	push   %edx
  801ec6:	50                   	push   %eax
  801ec7:	6a 28                	push   $0x28
  801ec9:	e8 5b fb ff ff       	call   801a29 <syscall>
  801ece:	83 c4 18             	add    $0x18,%esp
}
  801ed1:	c9                   	leave  
  801ed2:	c3                   	ret    

00801ed3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ed3:	55                   	push   %ebp
  801ed4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ed6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ed9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801edc:	8b 45 08             	mov    0x8(%ebp),%eax
  801edf:	6a 00                	push   $0x0
  801ee1:	51                   	push   %ecx
  801ee2:	ff 75 10             	pushl  0x10(%ebp)
  801ee5:	52                   	push   %edx
  801ee6:	50                   	push   %eax
  801ee7:	6a 29                	push   $0x29
  801ee9:	e8 3b fb ff ff       	call   801a29 <syscall>
  801eee:	83 c4 18             	add    $0x18,%esp
}
  801ef1:	c9                   	leave  
  801ef2:	c3                   	ret    

00801ef3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ef3:	55                   	push   %ebp
  801ef4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	ff 75 10             	pushl  0x10(%ebp)
  801efd:	ff 75 0c             	pushl  0xc(%ebp)
  801f00:	ff 75 08             	pushl  0x8(%ebp)
  801f03:	6a 12                	push   $0x12
  801f05:	e8 1f fb ff ff       	call   801a29 <syscall>
  801f0a:	83 c4 18             	add    $0x18,%esp
	return ;
  801f0d:	90                   	nop
}
  801f0e:	c9                   	leave  
  801f0f:	c3                   	ret    

00801f10 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801f10:	55                   	push   %ebp
  801f11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801f13:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f16:	8b 45 08             	mov    0x8(%ebp),%eax
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	52                   	push   %edx
  801f20:	50                   	push   %eax
  801f21:	6a 2a                	push   $0x2a
  801f23:	e8 01 fb ff ff       	call   801a29 <syscall>
  801f28:	83 c4 18             	add    $0x18,%esp
	return;
  801f2b:	90                   	nop
}
  801f2c:	c9                   	leave  
  801f2d:	c3                   	ret    

00801f2e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801f2e:	55                   	push   %ebp
  801f2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801f31:	6a 00                	push   $0x0
  801f33:	6a 00                	push   $0x0
  801f35:	6a 00                	push   $0x0
  801f37:	6a 00                	push   $0x0
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 2b                	push   $0x2b
  801f3d:	e8 e7 fa ff ff       	call   801a29 <syscall>
  801f42:	83 c4 18             	add    $0x18,%esp
}
  801f45:	c9                   	leave  
  801f46:	c3                   	ret    

00801f47 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801f47:	55                   	push   %ebp
  801f48:	89 e5                	mov    %esp,%ebp
  801f4a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801f4d:	83 ec 04             	sub    $0x4,%esp
  801f50:	68 08 2d 80 00       	push   $0x802d08
  801f55:	68 0a 01 00 00       	push   $0x10a
  801f5a:	68 18 2d 80 00       	push   $0x802d18
  801f5f:	e8 12 e9 ff ff       	call   800876 <_panic>

00801f64 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801f64:	55                   	push   %ebp
  801f65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	ff 75 0c             	pushl  0xc(%ebp)
  801f70:	ff 75 08             	pushl  0x8(%ebp)
  801f73:	6a 33                	push   $0x33
  801f75:	e8 af fa ff ff       	call   801a29 <syscall>
  801f7a:	83 c4 18             	add    $0x18,%esp
	return;
  801f7d:	90                   	nop
}
  801f7e:	c9                   	leave  
  801f7f:	c3                   	ret    

00801f80 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801f80:	55                   	push   %ebp
  801f81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801f83:	6a 00                	push   $0x0
  801f85:	6a 00                	push   $0x0
  801f87:	6a 00                	push   $0x0
  801f89:	ff 75 0c             	pushl  0xc(%ebp)
  801f8c:	ff 75 08             	pushl  0x8(%ebp)
  801f8f:	6a 34                	push   $0x34
  801f91:	e8 93 fa ff ff       	call   801a29 <syscall>
  801f96:	83 c4 18             	add    $0x18,%esp
	return ;
  801f99:	90                   	nop
}
  801f9a:	c9                   	leave  
  801f9b:	c3                   	ret    

00801f9c <__udivdi3>:
  801f9c:	55                   	push   %ebp
  801f9d:	57                   	push   %edi
  801f9e:	56                   	push   %esi
  801f9f:	53                   	push   %ebx
  801fa0:	83 ec 1c             	sub    $0x1c,%esp
  801fa3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801fa7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801fab:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801faf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801fb3:	89 ca                	mov    %ecx,%edx
  801fb5:	89 f8                	mov    %edi,%eax
  801fb7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801fbb:	85 f6                	test   %esi,%esi
  801fbd:	75 2d                	jne    801fec <__udivdi3+0x50>
  801fbf:	39 cf                	cmp    %ecx,%edi
  801fc1:	77 65                	ja     802028 <__udivdi3+0x8c>
  801fc3:	89 fd                	mov    %edi,%ebp
  801fc5:	85 ff                	test   %edi,%edi
  801fc7:	75 0b                	jne    801fd4 <__udivdi3+0x38>
  801fc9:	b8 01 00 00 00       	mov    $0x1,%eax
  801fce:	31 d2                	xor    %edx,%edx
  801fd0:	f7 f7                	div    %edi
  801fd2:	89 c5                	mov    %eax,%ebp
  801fd4:	31 d2                	xor    %edx,%edx
  801fd6:	89 c8                	mov    %ecx,%eax
  801fd8:	f7 f5                	div    %ebp
  801fda:	89 c1                	mov    %eax,%ecx
  801fdc:	89 d8                	mov    %ebx,%eax
  801fde:	f7 f5                	div    %ebp
  801fe0:	89 cf                	mov    %ecx,%edi
  801fe2:	89 fa                	mov    %edi,%edx
  801fe4:	83 c4 1c             	add    $0x1c,%esp
  801fe7:	5b                   	pop    %ebx
  801fe8:	5e                   	pop    %esi
  801fe9:	5f                   	pop    %edi
  801fea:	5d                   	pop    %ebp
  801feb:	c3                   	ret    
  801fec:	39 ce                	cmp    %ecx,%esi
  801fee:	77 28                	ja     802018 <__udivdi3+0x7c>
  801ff0:	0f bd fe             	bsr    %esi,%edi
  801ff3:	83 f7 1f             	xor    $0x1f,%edi
  801ff6:	75 40                	jne    802038 <__udivdi3+0x9c>
  801ff8:	39 ce                	cmp    %ecx,%esi
  801ffa:	72 0a                	jb     802006 <__udivdi3+0x6a>
  801ffc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802000:	0f 87 9e 00 00 00    	ja     8020a4 <__udivdi3+0x108>
  802006:	b8 01 00 00 00       	mov    $0x1,%eax
  80200b:	89 fa                	mov    %edi,%edx
  80200d:	83 c4 1c             	add    $0x1c,%esp
  802010:	5b                   	pop    %ebx
  802011:	5e                   	pop    %esi
  802012:	5f                   	pop    %edi
  802013:	5d                   	pop    %ebp
  802014:	c3                   	ret    
  802015:	8d 76 00             	lea    0x0(%esi),%esi
  802018:	31 ff                	xor    %edi,%edi
  80201a:	31 c0                	xor    %eax,%eax
  80201c:	89 fa                	mov    %edi,%edx
  80201e:	83 c4 1c             	add    $0x1c,%esp
  802021:	5b                   	pop    %ebx
  802022:	5e                   	pop    %esi
  802023:	5f                   	pop    %edi
  802024:	5d                   	pop    %ebp
  802025:	c3                   	ret    
  802026:	66 90                	xchg   %ax,%ax
  802028:	89 d8                	mov    %ebx,%eax
  80202a:	f7 f7                	div    %edi
  80202c:	31 ff                	xor    %edi,%edi
  80202e:	89 fa                	mov    %edi,%edx
  802030:	83 c4 1c             	add    $0x1c,%esp
  802033:	5b                   	pop    %ebx
  802034:	5e                   	pop    %esi
  802035:	5f                   	pop    %edi
  802036:	5d                   	pop    %ebp
  802037:	c3                   	ret    
  802038:	bd 20 00 00 00       	mov    $0x20,%ebp
  80203d:	89 eb                	mov    %ebp,%ebx
  80203f:	29 fb                	sub    %edi,%ebx
  802041:	89 f9                	mov    %edi,%ecx
  802043:	d3 e6                	shl    %cl,%esi
  802045:	89 c5                	mov    %eax,%ebp
  802047:	88 d9                	mov    %bl,%cl
  802049:	d3 ed                	shr    %cl,%ebp
  80204b:	89 e9                	mov    %ebp,%ecx
  80204d:	09 f1                	or     %esi,%ecx
  80204f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802053:	89 f9                	mov    %edi,%ecx
  802055:	d3 e0                	shl    %cl,%eax
  802057:	89 c5                	mov    %eax,%ebp
  802059:	89 d6                	mov    %edx,%esi
  80205b:	88 d9                	mov    %bl,%cl
  80205d:	d3 ee                	shr    %cl,%esi
  80205f:	89 f9                	mov    %edi,%ecx
  802061:	d3 e2                	shl    %cl,%edx
  802063:	8b 44 24 08          	mov    0x8(%esp),%eax
  802067:	88 d9                	mov    %bl,%cl
  802069:	d3 e8                	shr    %cl,%eax
  80206b:	09 c2                	or     %eax,%edx
  80206d:	89 d0                	mov    %edx,%eax
  80206f:	89 f2                	mov    %esi,%edx
  802071:	f7 74 24 0c          	divl   0xc(%esp)
  802075:	89 d6                	mov    %edx,%esi
  802077:	89 c3                	mov    %eax,%ebx
  802079:	f7 e5                	mul    %ebp
  80207b:	39 d6                	cmp    %edx,%esi
  80207d:	72 19                	jb     802098 <__udivdi3+0xfc>
  80207f:	74 0b                	je     80208c <__udivdi3+0xf0>
  802081:	89 d8                	mov    %ebx,%eax
  802083:	31 ff                	xor    %edi,%edi
  802085:	e9 58 ff ff ff       	jmp    801fe2 <__udivdi3+0x46>
  80208a:	66 90                	xchg   %ax,%ax
  80208c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802090:	89 f9                	mov    %edi,%ecx
  802092:	d3 e2                	shl    %cl,%edx
  802094:	39 c2                	cmp    %eax,%edx
  802096:	73 e9                	jae    802081 <__udivdi3+0xe5>
  802098:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80209b:	31 ff                	xor    %edi,%edi
  80209d:	e9 40 ff ff ff       	jmp    801fe2 <__udivdi3+0x46>
  8020a2:	66 90                	xchg   %ax,%ax
  8020a4:	31 c0                	xor    %eax,%eax
  8020a6:	e9 37 ff ff ff       	jmp    801fe2 <__udivdi3+0x46>
  8020ab:	90                   	nop

008020ac <__umoddi3>:
  8020ac:	55                   	push   %ebp
  8020ad:	57                   	push   %edi
  8020ae:	56                   	push   %esi
  8020af:	53                   	push   %ebx
  8020b0:	83 ec 1c             	sub    $0x1c,%esp
  8020b3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8020b7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8020bb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020bf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8020c3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8020c7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8020cb:	89 f3                	mov    %esi,%ebx
  8020cd:	89 fa                	mov    %edi,%edx
  8020cf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8020d3:	89 34 24             	mov    %esi,(%esp)
  8020d6:	85 c0                	test   %eax,%eax
  8020d8:	75 1a                	jne    8020f4 <__umoddi3+0x48>
  8020da:	39 f7                	cmp    %esi,%edi
  8020dc:	0f 86 a2 00 00 00    	jbe    802184 <__umoddi3+0xd8>
  8020e2:	89 c8                	mov    %ecx,%eax
  8020e4:	89 f2                	mov    %esi,%edx
  8020e6:	f7 f7                	div    %edi
  8020e8:	89 d0                	mov    %edx,%eax
  8020ea:	31 d2                	xor    %edx,%edx
  8020ec:	83 c4 1c             	add    $0x1c,%esp
  8020ef:	5b                   	pop    %ebx
  8020f0:	5e                   	pop    %esi
  8020f1:	5f                   	pop    %edi
  8020f2:	5d                   	pop    %ebp
  8020f3:	c3                   	ret    
  8020f4:	39 f0                	cmp    %esi,%eax
  8020f6:	0f 87 ac 00 00 00    	ja     8021a8 <__umoddi3+0xfc>
  8020fc:	0f bd e8             	bsr    %eax,%ebp
  8020ff:	83 f5 1f             	xor    $0x1f,%ebp
  802102:	0f 84 ac 00 00 00    	je     8021b4 <__umoddi3+0x108>
  802108:	bf 20 00 00 00       	mov    $0x20,%edi
  80210d:	29 ef                	sub    %ebp,%edi
  80210f:	89 fe                	mov    %edi,%esi
  802111:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802115:	89 e9                	mov    %ebp,%ecx
  802117:	d3 e0                	shl    %cl,%eax
  802119:	89 d7                	mov    %edx,%edi
  80211b:	89 f1                	mov    %esi,%ecx
  80211d:	d3 ef                	shr    %cl,%edi
  80211f:	09 c7                	or     %eax,%edi
  802121:	89 e9                	mov    %ebp,%ecx
  802123:	d3 e2                	shl    %cl,%edx
  802125:	89 14 24             	mov    %edx,(%esp)
  802128:	89 d8                	mov    %ebx,%eax
  80212a:	d3 e0                	shl    %cl,%eax
  80212c:	89 c2                	mov    %eax,%edx
  80212e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802132:	d3 e0                	shl    %cl,%eax
  802134:	89 44 24 04          	mov    %eax,0x4(%esp)
  802138:	8b 44 24 08          	mov    0x8(%esp),%eax
  80213c:	89 f1                	mov    %esi,%ecx
  80213e:	d3 e8                	shr    %cl,%eax
  802140:	09 d0                	or     %edx,%eax
  802142:	d3 eb                	shr    %cl,%ebx
  802144:	89 da                	mov    %ebx,%edx
  802146:	f7 f7                	div    %edi
  802148:	89 d3                	mov    %edx,%ebx
  80214a:	f7 24 24             	mull   (%esp)
  80214d:	89 c6                	mov    %eax,%esi
  80214f:	89 d1                	mov    %edx,%ecx
  802151:	39 d3                	cmp    %edx,%ebx
  802153:	0f 82 87 00 00 00    	jb     8021e0 <__umoddi3+0x134>
  802159:	0f 84 91 00 00 00    	je     8021f0 <__umoddi3+0x144>
  80215f:	8b 54 24 04          	mov    0x4(%esp),%edx
  802163:	29 f2                	sub    %esi,%edx
  802165:	19 cb                	sbb    %ecx,%ebx
  802167:	89 d8                	mov    %ebx,%eax
  802169:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80216d:	d3 e0                	shl    %cl,%eax
  80216f:	89 e9                	mov    %ebp,%ecx
  802171:	d3 ea                	shr    %cl,%edx
  802173:	09 d0                	or     %edx,%eax
  802175:	89 e9                	mov    %ebp,%ecx
  802177:	d3 eb                	shr    %cl,%ebx
  802179:	89 da                	mov    %ebx,%edx
  80217b:	83 c4 1c             	add    $0x1c,%esp
  80217e:	5b                   	pop    %ebx
  80217f:	5e                   	pop    %esi
  802180:	5f                   	pop    %edi
  802181:	5d                   	pop    %ebp
  802182:	c3                   	ret    
  802183:	90                   	nop
  802184:	89 fd                	mov    %edi,%ebp
  802186:	85 ff                	test   %edi,%edi
  802188:	75 0b                	jne    802195 <__umoddi3+0xe9>
  80218a:	b8 01 00 00 00       	mov    $0x1,%eax
  80218f:	31 d2                	xor    %edx,%edx
  802191:	f7 f7                	div    %edi
  802193:	89 c5                	mov    %eax,%ebp
  802195:	89 f0                	mov    %esi,%eax
  802197:	31 d2                	xor    %edx,%edx
  802199:	f7 f5                	div    %ebp
  80219b:	89 c8                	mov    %ecx,%eax
  80219d:	f7 f5                	div    %ebp
  80219f:	89 d0                	mov    %edx,%eax
  8021a1:	e9 44 ff ff ff       	jmp    8020ea <__umoddi3+0x3e>
  8021a6:	66 90                	xchg   %ax,%ax
  8021a8:	89 c8                	mov    %ecx,%eax
  8021aa:	89 f2                	mov    %esi,%edx
  8021ac:	83 c4 1c             	add    $0x1c,%esp
  8021af:	5b                   	pop    %ebx
  8021b0:	5e                   	pop    %esi
  8021b1:	5f                   	pop    %edi
  8021b2:	5d                   	pop    %ebp
  8021b3:	c3                   	ret    
  8021b4:	3b 04 24             	cmp    (%esp),%eax
  8021b7:	72 06                	jb     8021bf <__umoddi3+0x113>
  8021b9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8021bd:	77 0f                	ja     8021ce <__umoddi3+0x122>
  8021bf:	89 f2                	mov    %esi,%edx
  8021c1:	29 f9                	sub    %edi,%ecx
  8021c3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8021c7:	89 14 24             	mov    %edx,(%esp)
  8021ca:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021ce:	8b 44 24 04          	mov    0x4(%esp),%eax
  8021d2:	8b 14 24             	mov    (%esp),%edx
  8021d5:	83 c4 1c             	add    $0x1c,%esp
  8021d8:	5b                   	pop    %ebx
  8021d9:	5e                   	pop    %esi
  8021da:	5f                   	pop    %edi
  8021db:	5d                   	pop    %ebp
  8021dc:	c3                   	ret    
  8021dd:	8d 76 00             	lea    0x0(%esi),%esi
  8021e0:	2b 04 24             	sub    (%esp),%eax
  8021e3:	19 fa                	sbb    %edi,%edx
  8021e5:	89 d1                	mov    %edx,%ecx
  8021e7:	89 c6                	mov    %eax,%esi
  8021e9:	e9 71 ff ff ff       	jmp    80215f <__umoddi3+0xb3>
  8021ee:	66 90                	xchg   %ax,%ax
  8021f0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8021f4:	72 ea                	jb     8021e0 <__umoddi3+0x134>
  8021f6:	89 d9                	mov    %ebx,%ecx
  8021f8:	e9 62 ff ff ff       	jmp    80215f <__umoddi3+0xb3>
