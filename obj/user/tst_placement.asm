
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
  80004f:	68 20 22 80 00       	push   $0x802220
  800054:	6a 03                	push   $0x3
  800056:	e8 32 0b 00 00       	call   800b8d <cprintf_colored>
  80005b:	83 c4 10             	add    $0x10,%esp
	{
		found = sys_check_WS_list(expectedInitialVAs, 15, 0, 1);
  80005e:	6a 01                	push   $0x1
  800060:	6a 00                	push   $0x0
  800062:	6a 0f                	push   $0xf
  800064:	68 00 30 80 00       	push   $0x803000
  800069:	e8 81 1e 00 00       	call   801eef <sys_check_WS_list>
  80006e:	83 c4 10             	add    $0x10,%esp
  800071:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if (found != 1) panic("InitialWSError2: INITIAL PAGE WS entry checking failed! Review size of the WS..!!");
  800074:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  800078:	74 14                	je     80008e <_main+0x56>
  80007a:	83 ec 04             	sub    $0x4,%esp
  80007d:	68 4c 22 80 00       	push   $0x80224c
  800082:	6a 19                	push   $0x19
  800084:	68 9e 22 80 00       	push   $0x80229e
  800089:	e8 04 08 00 00       	call   800892 <_panic>

		/*NO NEED FOR THIS IF REPL IS "LRU"*/
		if( myEnv->page_last_WS_element !=  NULL)
  80008e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800093:	8b 80 b4 00 00 00    	mov    0xb4(%eax),%eax
  800099:	85 c0                	test   %eax,%eax
  80009b:	74 14                	je     8000b1 <_main+0x79>
			panic("INITIAL PAGE last WS checking failed! Review size of the WS..!!");
  80009d:	83 ec 04             	sub    $0x4,%esp
  8000a0:	68 b4 22 80 00       	push   $0x8022b4
  8000a5:	6a 1d                	push   $0x1d
  8000a7:	68 9e 22 80 00       	push   $0x80229e
  8000ac:	e8 e1 07 00 00       	call   800892 <_panic>
		/*====================================*/
	}
	int eval = 0;
  8000b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8000b8:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_cyan,"\nSTEP 1: checking USER KERNEL STACK... [20%]\n");
  8000bf:	83 ec 08             	sub    $0x8,%esp
  8000c2:	68 f4 22 80 00       	push   $0x8022f4
  8000c7:	6a 03                	push   $0x3
  8000c9:	e8 bf 0a 00 00       	call   800b8d <cprintf_colored>
  8000ce:	83 c4 10             	add    $0x10,%esp
	{
		uint32 stackIsCorrect;
		sys_utilities("__CheckUserKernStack__", (uint32)(&stackIsCorrect));
  8000d1:	8d 85 d8 ff ff fe    	lea    -0x1000028(%ebp),%eax
  8000d7:	83 ec 08             	sub    $0x8,%esp
  8000da:	50                   	push   %eax
  8000db:	68 22 23 80 00       	push   $0x802322
  8000e0:	e8 47 1e 00 00       	call   801f2c <sys_utilities>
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
  8000fc:	68 3c 23 80 00       	push   $0x80233c
  800101:	6a 0c                	push   $0xc
  800103:	e8 85 0a 00 00       	call   800b8d <cprintf_colored>
  800108:	83 c4 10             	add    $0x10,%esp
		}
	}
	if (is_correct) eval += 20;
  80010b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80010f:	74 04                	je     800115 <_main+0xdd>
  800111:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan,"\nSTEP 2: checking PLACEMENT...\n");
  800115:	83 ec 08             	sub    $0x8,%esp
  800118:	68 64 23 80 00       	push   $0x802364
  80011d:	6a 03                	push   $0x3
  80011f:	e8 69 0a 00 00       	call   800b8d <cprintf_colored>
  800124:	83 c4 10             	add    $0x10,%esp
	{
		int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800127:	e8 83 1a 00 00       	call   801baf <sys_pf_calculate_allocated_pages>
  80012c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		int freePages = sys_calculate_free_frames();
  80012f:	e8 30 1a 00 00       	call   801b64 <sys_calculate_free_frames>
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
  8001aa:	68 84 23 80 00       	push   $0x802384
  8001af:	6a 03                	push   $0x3
  8001b1:	e8 d7 09 00 00       	call   800b8d <cprintf_colored>
  8001b6:	83 c4 10             	add    $0x10,%esp
		{
			if( arr[PAGE_SIZE*1024] !=  1)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001b9:	8a 85 dc ff 3f ff    	mov    -0xc00024(%ebp),%al
  8001bf:	3c 01                	cmp    $0x1,%al
  8001c1:	74 19                	je     8001dc <_main+0x1a4>
  8001c3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001ca:	83 ec 08             	sub    $0x8,%esp
  8001cd:	68 bc 23 80 00       	push   $0x8023bc
  8001d2:	6a 0c                	push   $0xc
  8001d4:	e8 b4 09 00 00       	call   800b8d <cprintf_colored>
  8001d9:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1025] !=  1)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001dc:	8a 85 dc 0f 40 ff    	mov    -0xbff024(%ebp),%al
  8001e2:	3c 01                	cmp    $0x1,%al
  8001e4:	74 19                	je     8001ff <_main+0x1c7>
  8001e6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8001ed:	83 ec 08             	sub    $0x8,%esp
  8001f0:	68 bc 23 80 00       	push   $0x8023bc
  8001f5:	6a 0c                	push   $0xc
  8001f7:	e8 91 09 00 00       	call   800b8d <cprintf_colored>
  8001fc:	83 c4 10             	add    $0x10,%esp

			if( arr[PAGE_SIZE*1024*2] !=  2)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  8001ff:	8a 85 dc ff 7f ff    	mov    -0x800024(%ebp),%al
  800205:	3c 02                	cmp    $0x2,%al
  800207:	74 19                	je     800222 <_main+0x1ea>
  800209:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	68 bc 23 80 00       	push   $0x8023bc
  800218:	6a 0c                	push   $0xc
  80021a:	e8 6e 09 00 00       	call   800b8d <cprintf_colored>
  80021f:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1024*2 + PAGE_SIZE] !=  2)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800222:	8a 85 dc 0f 80 ff    	mov    -0x7ff024(%ebp),%al
  800228:	3c 02                	cmp    $0x2,%al
  80022a:	74 19                	je     800245 <_main+0x20d>
  80022c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800233:	83 ec 08             	sub    $0x8,%esp
  800236:	68 bc 23 80 00       	push   $0x8023bc
  80023b:	6a 0c                	push   $0xc
  80023d:	e8 4b 09 00 00       	call   800b8d <cprintf_colored>
  800242:	83 c4 10             	add    $0x10,%esp

			if( arr[PAGE_SIZE*1024*3] !=  3)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800245:	8a 85 dc ff bf ff    	mov    -0x400024(%ebp),%al
  80024b:	3c 03                	cmp    $0x3,%al
  80024d:	74 19                	je     800268 <_main+0x230>
  80024f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800256:	83 ec 08             	sub    $0x8,%esp
  800259:	68 bc 23 80 00       	push   $0x8023bc
  80025e:	6a 0c                	push   $0xc
  800260:	e8 28 09 00 00       	call   800b8d <cprintf_colored>
  800265:	83 c4 10             	add    $0x10,%esp
			if( arr[PAGE_SIZE*1024*3 + PAGE_SIZE] !=  3)  { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PLACEMENT of stack page failed\n");}
  800268:	8a 85 dc 0f c0 ff    	mov    -0x3ff024(%ebp),%al
  80026e:	3c 03                	cmp    $0x3,%al
  800270:	74 19                	je     80028b <_main+0x253>
  800272:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800279:	83 ec 08             	sub    $0x8,%esp
  80027c:	68 bc 23 80 00       	push   $0x8023bc
  800281:	6a 0c                	push   $0xc
  800283:	e8 05 09 00 00       	call   800b8d <cprintf_colored>
  800288:	83 c4 10             	add    $0x10,%esp

			if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; cprintf_colored(TEXT_cyan,"new stack pages should NOT be written to Page File until evicted as victim\n");}
  80028b:	e8 1f 19 00 00       	call   801baf <sys_pf_calculate_allocated_pages>
  800290:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800293:	74 19                	je     8002ae <_main+0x276>
  800295:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80029c:	83 ec 08             	sub    $0x8,%esp
  80029f:	68 dc 23 80 00       	push   $0x8023dc
  8002a4:	6a 03                	push   $0x3
  8002a6:	e8 e2 08 00 00       	call   800b8d <cprintf_colored>
  8002ab:	83 c4 10             	add    $0x10,%esp

			int expected = 6 /*pages*/ + 3 /*tables*/;
  8002ae:	c7 45 dc 09 00 00 00 	movl   $0x9,-0x24(%ebp)
			if( (freePages - sys_calculate_free_frames() ) != expected )
  8002b5:	8b 5d e0             	mov    -0x20(%ebp),%ebx
  8002b8:	e8 a7 18 00 00       	call   801b64 <sys_calculate_free_frames>
  8002bd:	29 c3                	sub    %eax,%ebx
  8002bf:	89 da                	mov    %ebx,%edx
  8002c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8002c4:	39 c2                	cmp    %eax,%edx
  8002c6:	74 26                	je     8002ee <_main+0x2b6>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"allocated memory size incorrect. Expected Difference = %d, Actual = %d\n", expected, (freePages - sys_calculate_free_frames() ));}
  8002c8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8002cf:	8b 5d e0             	mov    -0x20(%ebp),%ebx
  8002d2:	e8 8d 18 00 00       	call   801b64 <sys_calculate_free_frames>
  8002d7:	29 c3                	sub    %eax,%ebx
  8002d9:	89 d8                	mov    %ebx,%eax
  8002db:	50                   	push   %eax
  8002dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8002df:	68 28 24 80 00       	push   $0x802428
  8002e4:	6a 0c                	push   $0xc
  8002e6:	e8 a2 08 00 00       	call   800b8d <cprintf_colored>
  8002eb:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan,"	STEP A finished: PLACEMENT fault handling !\n\n\n");
  8002ee:	83 ec 08             	sub    $0x8,%esp
  8002f1:	68 70 24 80 00       	push   $0x802470
  8002f6:	6a 03                	push   $0x3
  8002f8:	e8 90 08 00 00       	call   800b8d <cprintf_colored>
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
  800314:	68 a0 24 80 00       	push   $0x8024a0
  800319:	6a 03                	push   $0x3
  80031b:	e8 6d 08 00 00       	call   800b8d <cprintf_colored>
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
  800402:	e8 e8 1a 00 00       	call   801eef <sys_check_WS_list>
  800407:	83 c4 10             	add    $0x10,%esp
  80040a:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (found != 1)
  80040d:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  800411:	74 19                	je     80042c <_main+0x3f4>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PAGE WS entry checking failed... trace it by printing page WS before & after fault\n");}
  800413:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	68 c8 24 80 00       	push   $0x8024c8
  800422:	6a 0c                	push   $0xc
  800424:	e8 64 07 00 00       	call   800b8d <cprintf_colored>
  800429:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan,"	STEP B finished: WS entries test \n\n\n");
  80042c:	83 ec 08             	sub    $0x8,%esp
  80042f:	68 1c 25 80 00       	push   $0x80251c
  800434:	6a 03                	push   $0x3
  800436:	e8 52 07 00 00       	call   800b8d <cprintf_colored>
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
  800452:	68 44 25 80 00       	push   $0x802544
  800457:	6a 03                	push   $0x3
  800459:	e8 2f 07 00 00       	call   800b8d <cprintf_colored>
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
  80047a:	68 80 25 80 00       	push   $0x802580
  80047f:	6a 0c                	push   $0xc
  800481:	e8 07 07 00 00       	call   800b8d <cprintf_colored>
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
  8004b9:	68 bc 23 80 00       	push   $0x8023bc
  8004be:	6a 0c                	push   $0xc
  8004c0:	e8 c8 06 00 00       	call   800b8d <cprintf_colored>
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
  8005b4:	e8 36 19 00 00       	call   801eef <sys_check_WS_list>
  8005b9:	83 c4 10             	add    $0x10,%esp
  8005bc:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (found != 1)
  8005bf:	83 7d e8 01          	cmpl   $0x1,-0x18(%ebp)
  8005c3:	74 19                	je     8005de <_main+0x5a6>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"PAGE WS entry checking failed... trace it by printing page WS before & after fault\n");}
  8005c5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005cc:	83 ec 08             	sub    $0x8,%esp
  8005cf:	68 c8 24 80 00       	push   $0x8024c8
  8005d4:	6a 0c                	push   $0xc
  8005d6:	e8 b2 05 00 00       	call   800b8d <cprintf_colored>
  8005db:	83 c4 10             	add    $0x10,%esp
		}
		cprintf_colored(TEXT_cyan, "	STEP C finished: WS is FULL now\n\n\n");
  8005de:	83 ec 08             	sub    $0x8,%esp
  8005e1:	68 d8 25 80 00       	push   $0x8025d8
  8005e6:	6a 03                	push   $0x3
  8005e8:	e8 a0 05 00 00       	call   800b8d <cprintf_colored>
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
  800600:	68 fc 25 80 00       	push   $0x8025fc
  800605:	6a 0a                	push   $0xa
  800607:	e8 81 05 00 00       	call   800b8d <cprintf_colored>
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
  800621:	e8 06 17 00 00       	call   801d2c <sys_getenvindex>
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
  800686:	0f 84 d4 01 00 00    	je     800860 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80068c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800692:	bb bb 27 80 00       	mov    $0x8027bb,%ebx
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
  8006ca:	e8 5d 18 00 00       	call   801f2c <sys_utilities>
  8006cf:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006d2:	e8 dd 13 00 00       	call   801ab4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d7:	83 ec 0c             	sub    $0xc,%esp
  8006da:	68 58 26 80 00       	push   $0x802658
  8006df:	e8 7c 04 00 00       	call   800b60 <cprintf>
  8006e4:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006ea:	85 c0                	test   %eax,%eax
  8006ec:	74 58                	je     800746 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006ee:	e8 57 18 00 00       	call   801f4a <sys_get_optimal_num_faults>
  8006f3:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006fc:	bb 1f 28 80 00       	mov    $0x80281f,%ebx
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
  800729:	e8 fe 17 00 00       	call   801f2c <sys_utilities>
  80072e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800731:	83 ec 08             	sub    $0x8,%esp
  800734:	ff 75 dc             	pushl  -0x24(%ebp)
  800737:	68 80 26 80 00       	push   $0x802680
  80073c:	e8 1f 04 00 00       	call   800b60 <cprintf>
  800741:	83 c4 10             	add    $0x10,%esp
  800744:	eb 59                	jmp    80079f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800746:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80074b:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800751:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800756:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80075c:	83 ec 04             	sub    $0x4,%esp
  80075f:	52                   	push   %edx
  800760:	50                   	push   %eax
  800761:	68 a4 26 80 00       	push   $0x8026a4
  800766:	e8 f5 03 00 00       	call   800b60 <cprintf>
  80076b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076e:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800773:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800779:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80077e:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800784:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800789:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80078f:	51                   	push   %ecx
  800790:	52                   	push   %edx
  800791:	50                   	push   %eax
  800792:	68 d0 26 80 00       	push   $0x8026d0
  800797:	e8 c4 03 00 00       	call   800b60 <cprintf>
  80079c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80079f:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8007a4:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8007aa:	83 ec 08             	sub    $0x8,%esp
  8007ad:	50                   	push   %eax
  8007ae:	68 2d 27 80 00       	push   $0x80272d
  8007b3:	e8 a8 03 00 00       	call   800b60 <cprintf>
  8007b8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007bb:	83 ec 0c             	sub    $0xc,%esp
  8007be:	68 46 27 80 00       	push   $0x802746
  8007c3:	e8 98 03 00 00       	call   800b60 <cprintf>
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
  8007ed:	68 62 27 80 00       	push   $0x802762
  8007f2:	e8 69 03 00 00       	call   800b60 <cprintf>
  8007f7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007fa:	ff 45 e4             	incl   -0x1c(%ebp)
  8007fd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800801:	7e d1                	jle    8007d4 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800803:	83 ec 0c             	sub    $0xc,%esp
  800806:	68 71 27 80 00       	push   $0x802771
  80080b:	e8 50 03 00 00       	call   800b60 <cprintf>
  800810:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800813:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800818:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	50                   	push   %eax
  800822:	68 78 27 80 00       	push   $0x802778
  800827:	e8 34 03 00 00       	call   800b60 <cprintf>
  80082c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80082f:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800834:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	50                   	push   %eax
  80083e:	68 98 27 80 00       	push   $0x802798
  800843:	e8 18 03 00 00       	call   800b60 <cprintf>
  800848:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80084b:	83 ec 0c             	sub    $0xc,%esp
  80084e:	68 58 26 80 00       	push   $0x802658
  800853:	e8 08 03 00 00       	call   800b60 <cprintf>
  800858:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80085b:	e8 6e 12 00 00       	call   801ace <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800860:	e8 1f 00 00 00       	call   800884 <exit>
}
  800865:	90                   	nop
  800866:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800869:	5b                   	pop    %ebx
  80086a:	5e                   	pop    %esi
  80086b:	5f                   	pop    %edi
  80086c:	5d                   	pop    %ebp
  80086d:	c3                   	ret    

0080086e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80086e:	55                   	push   %ebp
  80086f:	89 e5                	mov    %esp,%ebp
  800871:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800874:	83 ec 0c             	sub    $0xc,%esp
  800877:	6a 00                	push   $0x0
  800879:	e8 7a 14 00 00       	call   801cf8 <sys_destroy_env>
  80087e:	83 c4 10             	add    $0x10,%esp
}
  800881:	90                   	nop
  800882:	c9                   	leave  
  800883:	c3                   	ret    

00800884 <exit>:

void
exit(void)
{
  800884:	55                   	push   %ebp
  800885:	89 e5                	mov    %esp,%ebp
  800887:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80088a:	e8 cf 14 00 00       	call   801d5e <sys_exit_env>
}
  80088f:	90                   	nop
  800890:	c9                   	leave  
  800891:	c3                   	ret    

00800892 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800892:	55                   	push   %ebp
  800893:	89 e5                	mov    %esp,%ebp
  800895:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800898:	8d 45 10             	lea    0x10(%ebp),%eax
  80089b:	83 c0 04             	add    $0x4,%eax
  80089e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8008a1:	a1 68 b1 81 00       	mov    0x81b168,%eax
  8008a6:	85 c0                	test   %eax,%eax
  8008a8:	74 16                	je     8008c0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8008aa:	a1 68 b1 81 00       	mov    0x81b168,%eax
  8008af:	83 ec 08             	sub    $0x8,%esp
  8008b2:	50                   	push   %eax
  8008b3:	68 84 28 80 00       	push   $0x802884
  8008b8:	e8 a3 02 00 00       	call   800b60 <cprintf>
  8008bd:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008c0:	a1 40 30 80 00       	mov    0x803040,%eax
  8008c5:	83 ec 0c             	sub    $0xc,%esp
  8008c8:	ff 75 0c             	pushl  0xc(%ebp)
  8008cb:	ff 75 08             	pushl  0x8(%ebp)
  8008ce:	50                   	push   %eax
  8008cf:	68 8c 28 80 00       	push   $0x80288c
  8008d4:	6a 74                	push   $0x74
  8008d6:	e8 b2 02 00 00       	call   800b8d <cprintf_colored>
  8008db:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008de:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e1:	83 ec 08             	sub    $0x8,%esp
  8008e4:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e7:	50                   	push   %eax
  8008e8:	e8 04 02 00 00       	call   800af1 <vcprintf>
  8008ed:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	6a 00                	push   $0x0
  8008f5:	68 b4 28 80 00       	push   $0x8028b4
  8008fa:	e8 f2 01 00 00       	call   800af1 <vcprintf>
  8008ff:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800902:	e8 7d ff ff ff       	call   800884 <exit>

	// should not return here
	while (1) ;
  800907:	eb fe                	jmp    800907 <_panic+0x75>

00800909 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800909:	55                   	push   %ebp
  80090a:	89 e5                	mov    %esp,%ebp
  80090c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80090f:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800914:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80091a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80091d:	39 c2                	cmp    %eax,%edx
  80091f:	74 14                	je     800935 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800921:	83 ec 04             	sub    $0x4,%esp
  800924:	68 b8 28 80 00       	push   $0x8028b8
  800929:	6a 26                	push   $0x26
  80092b:	68 04 29 80 00       	push   $0x802904
  800930:	e8 5d ff ff ff       	call   800892 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800935:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80093c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800943:	e9 c5 00 00 00       	jmp    800a0d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800948:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80094b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800952:	8b 45 08             	mov    0x8(%ebp),%eax
  800955:	01 d0                	add    %edx,%eax
  800957:	8b 00                	mov    (%eax),%eax
  800959:	85 c0                	test   %eax,%eax
  80095b:	75 08                	jne    800965 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80095d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800960:	e9 a5 00 00 00       	jmp    800a0a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800965:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80096c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800973:	eb 69                	jmp    8009de <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800975:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80097a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800980:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800983:	89 d0                	mov    %edx,%eax
  800985:	01 c0                	add    %eax,%eax
  800987:	01 d0                	add    %edx,%eax
  800989:	c1 e0 03             	shl    $0x3,%eax
  80098c:	01 c8                	add    %ecx,%eax
  80098e:	8a 40 04             	mov    0x4(%eax),%al
  800991:	84 c0                	test   %al,%al
  800993:	75 46                	jne    8009db <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800995:	a1 60 b0 81 00       	mov    0x81b060,%eax
  80099a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8009a0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8009a3:	89 d0                	mov    %edx,%eax
  8009a5:	01 c0                	add    %eax,%eax
  8009a7:	01 d0                	add    %edx,%eax
  8009a9:	c1 e0 03             	shl    $0x3,%eax
  8009ac:	01 c8                	add    %ecx,%eax
  8009ae:	8b 00                	mov    (%eax),%eax
  8009b0:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009b3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009b6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009bb:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009c0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ca:	01 c8                	add    %ecx,%eax
  8009cc:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009ce:	39 c2                	cmp    %eax,%edx
  8009d0:	75 09                	jne    8009db <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009d2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009d9:	eb 15                	jmp    8009f0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009db:	ff 45 e8             	incl   -0x18(%ebp)
  8009de:	a1 60 b0 81 00       	mov    0x81b060,%eax
  8009e3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009ec:	39 c2                	cmp    %eax,%edx
  8009ee:	77 85                	ja     800975 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009f0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009f4:	75 14                	jne    800a0a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009f6:	83 ec 04             	sub    $0x4,%esp
  8009f9:	68 10 29 80 00       	push   $0x802910
  8009fe:	6a 3a                	push   $0x3a
  800a00:	68 04 29 80 00       	push   $0x802904
  800a05:	e8 88 fe ff ff       	call   800892 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800a0a:	ff 45 f0             	incl   -0x10(%ebp)
  800a0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a10:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a13:	0f 8c 2f ff ff ff    	jl     800948 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a19:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a20:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a27:	eb 26                	jmp    800a4f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a29:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800a2e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a34:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a37:	89 d0                	mov    %edx,%eax
  800a39:	01 c0                	add    %eax,%eax
  800a3b:	01 d0                	add    %edx,%eax
  800a3d:	c1 e0 03             	shl    $0x3,%eax
  800a40:	01 c8                	add    %ecx,%eax
  800a42:	8a 40 04             	mov    0x4(%eax),%al
  800a45:	3c 01                	cmp    $0x1,%al
  800a47:	75 03                	jne    800a4c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a49:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a4c:	ff 45 e0             	incl   -0x20(%ebp)
  800a4f:	a1 60 b0 81 00       	mov    0x81b060,%eax
  800a54:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a5d:	39 c2                	cmp    %eax,%edx
  800a5f:	77 c8                	ja     800a29 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a64:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a67:	74 14                	je     800a7d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a69:	83 ec 04             	sub    $0x4,%esp
  800a6c:	68 64 29 80 00       	push   $0x802964
  800a71:	6a 44                	push   $0x44
  800a73:	68 04 29 80 00       	push   $0x802904
  800a78:	e8 15 fe ff ff       	call   800892 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a7d:	90                   	nop
  800a7e:	c9                   	leave  
  800a7f:	c3                   	ret    

00800a80 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a80:	55                   	push   %ebp
  800a81:	89 e5                	mov    %esp,%ebp
  800a83:	53                   	push   %ebx
  800a84:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8a:	8b 00                	mov    (%eax),%eax
  800a8c:	8d 48 01             	lea    0x1(%eax),%ecx
  800a8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a92:	89 0a                	mov    %ecx,(%edx)
  800a94:	8b 55 08             	mov    0x8(%ebp),%edx
  800a97:	88 d1                	mov    %dl,%cl
  800a99:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a9c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800aa0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa3:	8b 00                	mov    (%eax),%eax
  800aa5:	3d ff 00 00 00       	cmp    $0xff,%eax
  800aaa:	75 30                	jne    800adc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800aac:	8b 15 6c b1 81 00    	mov    0x81b16c,%edx
  800ab2:	a0 80 b0 81 00       	mov    0x81b080,%al
  800ab7:	0f b6 c0             	movzbl %al,%eax
  800aba:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800abd:	8b 09                	mov    (%ecx),%ecx
  800abf:	89 cb                	mov    %ecx,%ebx
  800ac1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ac4:	83 c1 08             	add    $0x8,%ecx
  800ac7:	52                   	push   %edx
  800ac8:	50                   	push   %eax
  800ac9:	53                   	push   %ebx
  800aca:	51                   	push   %ecx
  800acb:	e8 a0 0f 00 00       	call   801a70 <sys_cputs>
  800ad0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ad3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800adc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800adf:	8b 40 04             	mov    0x4(%eax),%eax
  800ae2:	8d 50 01             	lea    0x1(%eax),%edx
  800ae5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae8:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aeb:	90                   	nop
  800aec:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aef:	c9                   	leave  
  800af0:	c3                   	ret    

00800af1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800af1:	55                   	push   %ebp
  800af2:	89 e5                	mov    %esp,%ebp
  800af4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800afa:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800b01:	00 00 00 
	b.cnt = 0;
  800b04:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800b0b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800b0e:	ff 75 0c             	pushl  0xc(%ebp)
  800b11:	ff 75 08             	pushl  0x8(%ebp)
  800b14:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b1a:	50                   	push   %eax
  800b1b:	68 80 0a 80 00       	push   $0x800a80
  800b20:	e8 5a 02 00 00       	call   800d7f <vprintfmt>
  800b25:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b28:	8b 15 6c b1 81 00    	mov    0x81b16c,%edx
  800b2e:	a0 80 b0 81 00       	mov    0x81b080,%al
  800b33:	0f b6 c0             	movzbl %al,%eax
  800b36:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b3c:	52                   	push   %edx
  800b3d:	50                   	push   %eax
  800b3e:	51                   	push   %ecx
  800b3f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b45:	83 c0 08             	add    $0x8,%eax
  800b48:	50                   	push   %eax
  800b49:	e8 22 0f 00 00       	call   801a70 <sys_cputs>
  800b4e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b51:	c6 05 80 b0 81 00 00 	movb   $0x0,0x81b080
	return b.cnt;
  800b58:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b5e:	c9                   	leave  
  800b5f:	c3                   	ret    

00800b60 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b60:	55                   	push   %ebp
  800b61:	89 e5                	mov    %esp,%ebp
  800b63:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b66:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
	va_start(ap, fmt);
  800b6d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b70:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b73:	8b 45 08             	mov    0x8(%ebp),%eax
  800b76:	83 ec 08             	sub    $0x8,%esp
  800b79:	ff 75 f4             	pushl  -0xc(%ebp)
  800b7c:	50                   	push   %eax
  800b7d:	e8 6f ff ff ff       	call   800af1 <vcprintf>
  800b82:	83 c4 10             	add    $0x10,%esp
  800b85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b88:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b8b:	c9                   	leave  
  800b8c:	c3                   	ret    

00800b8d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b8d:	55                   	push   %ebp
  800b8e:	89 e5                	mov    %esp,%ebp
  800b90:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b93:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9d:	c1 e0 08             	shl    $0x8,%eax
  800ba0:	a3 6c b1 81 00       	mov    %eax,0x81b16c
	va_start(ap, fmt);
  800ba5:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba8:	83 c0 04             	add    $0x4,%eax
  800bab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800bae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb1:	83 ec 08             	sub    $0x8,%esp
  800bb4:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb7:	50                   	push   %eax
  800bb8:	e8 34 ff ff ff       	call   800af1 <vcprintf>
  800bbd:	83 c4 10             	add    $0x10,%esp
  800bc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bc3:	c7 05 6c b1 81 00 00 	movl   $0x700,0x81b16c
  800bca:	07 00 00 

	return cnt;
  800bcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bd0:	c9                   	leave  
  800bd1:	c3                   	ret    

00800bd2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bd2:	55                   	push   %ebp
  800bd3:	89 e5                	mov    %esp,%ebp
  800bd5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bd8:	e8 d7 0e 00 00       	call   801ab4 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bdd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800be0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800be3:	8b 45 08             	mov    0x8(%ebp),%eax
  800be6:	83 ec 08             	sub    $0x8,%esp
  800be9:	ff 75 f4             	pushl  -0xc(%ebp)
  800bec:	50                   	push   %eax
  800bed:	e8 ff fe ff ff       	call   800af1 <vcprintf>
  800bf2:	83 c4 10             	add    $0x10,%esp
  800bf5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bf8:	e8 d1 0e 00 00       	call   801ace <sys_unlock_cons>
	return cnt;
  800bfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c00:	c9                   	leave  
  800c01:	c3                   	ret    

00800c02 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800c02:	55                   	push   %ebp
  800c03:	89 e5                	mov    %esp,%ebp
  800c05:	53                   	push   %ebx
  800c06:	83 ec 14             	sub    $0x14,%esp
  800c09:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800c12:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c15:	8b 45 18             	mov    0x18(%ebp),%eax
  800c18:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c20:	77 55                	ja     800c77 <printnum+0x75>
  800c22:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c25:	72 05                	jb     800c2c <printnum+0x2a>
  800c27:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c2a:	77 4b                	ja     800c77 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c2c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c2f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c32:	8b 45 18             	mov    0x18(%ebp),%eax
  800c35:	ba 00 00 00 00       	mov    $0x0,%edx
  800c3a:	52                   	push   %edx
  800c3b:	50                   	push   %eax
  800c3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3f:	ff 75 f0             	pushl  -0x10(%ebp)
  800c42:	e8 71 13 00 00       	call   801fb8 <__udivdi3>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	83 ec 04             	sub    $0x4,%esp
  800c4d:	ff 75 20             	pushl  0x20(%ebp)
  800c50:	53                   	push   %ebx
  800c51:	ff 75 18             	pushl  0x18(%ebp)
  800c54:	52                   	push   %edx
  800c55:	50                   	push   %eax
  800c56:	ff 75 0c             	pushl  0xc(%ebp)
  800c59:	ff 75 08             	pushl  0x8(%ebp)
  800c5c:	e8 a1 ff ff ff       	call   800c02 <printnum>
  800c61:	83 c4 20             	add    $0x20,%esp
  800c64:	eb 1a                	jmp    800c80 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c66:	83 ec 08             	sub    $0x8,%esp
  800c69:	ff 75 0c             	pushl  0xc(%ebp)
  800c6c:	ff 75 20             	pushl  0x20(%ebp)
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	ff d0                	call   *%eax
  800c74:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c77:	ff 4d 1c             	decl   0x1c(%ebp)
  800c7a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c7e:	7f e6                	jg     800c66 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c80:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c83:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c8b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c8e:	53                   	push   %ebx
  800c8f:	51                   	push   %ecx
  800c90:	52                   	push   %edx
  800c91:	50                   	push   %eax
  800c92:	e8 31 14 00 00       	call   8020c8 <__umoddi3>
  800c97:	83 c4 10             	add    $0x10,%esp
  800c9a:	05 d4 2b 80 00       	add    $0x802bd4,%eax
  800c9f:	8a 00                	mov    (%eax),%al
  800ca1:	0f be c0             	movsbl %al,%eax
  800ca4:	83 ec 08             	sub    $0x8,%esp
  800ca7:	ff 75 0c             	pushl  0xc(%ebp)
  800caa:	50                   	push   %eax
  800cab:	8b 45 08             	mov    0x8(%ebp),%eax
  800cae:	ff d0                	call   *%eax
  800cb0:	83 c4 10             	add    $0x10,%esp
}
  800cb3:	90                   	nop
  800cb4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cb7:	c9                   	leave  
  800cb8:	c3                   	ret    

00800cb9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800cb9:	55                   	push   %ebp
  800cba:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cbc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cc0:	7e 1c                	jle    800cde <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc5:	8b 00                	mov    (%eax),%eax
  800cc7:	8d 50 08             	lea    0x8(%eax),%edx
  800cca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccd:	89 10                	mov    %edx,(%eax)
  800ccf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd2:	8b 00                	mov    (%eax),%eax
  800cd4:	83 e8 08             	sub    $0x8,%eax
  800cd7:	8b 50 04             	mov    0x4(%eax),%edx
  800cda:	8b 00                	mov    (%eax),%eax
  800cdc:	eb 40                	jmp    800d1e <getuint+0x65>
	else if (lflag)
  800cde:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ce2:	74 1e                	je     800d02 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce7:	8b 00                	mov    (%eax),%eax
  800ce9:	8d 50 04             	lea    0x4(%eax),%edx
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	89 10                	mov    %edx,(%eax)
  800cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf4:	8b 00                	mov    (%eax),%eax
  800cf6:	83 e8 04             	sub    $0x4,%eax
  800cf9:	8b 00                	mov    (%eax),%eax
  800cfb:	ba 00 00 00 00       	mov    $0x0,%edx
  800d00:	eb 1c                	jmp    800d1e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800d02:	8b 45 08             	mov    0x8(%ebp),%eax
  800d05:	8b 00                	mov    (%eax),%eax
  800d07:	8d 50 04             	lea    0x4(%eax),%edx
  800d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0d:	89 10                	mov    %edx,(%eax)
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	8b 00                	mov    (%eax),%eax
  800d14:	83 e8 04             	sub    $0x4,%eax
  800d17:	8b 00                	mov    (%eax),%eax
  800d19:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d1e:	5d                   	pop    %ebp
  800d1f:	c3                   	ret    

00800d20 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d20:	55                   	push   %ebp
  800d21:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d23:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d27:	7e 1c                	jle    800d45 <getint+0x25>
		return va_arg(*ap, long long);
  800d29:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2c:	8b 00                	mov    (%eax),%eax
  800d2e:	8d 50 08             	lea    0x8(%eax),%edx
  800d31:	8b 45 08             	mov    0x8(%ebp),%eax
  800d34:	89 10                	mov    %edx,(%eax)
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	8b 00                	mov    (%eax),%eax
  800d3b:	83 e8 08             	sub    $0x8,%eax
  800d3e:	8b 50 04             	mov    0x4(%eax),%edx
  800d41:	8b 00                	mov    (%eax),%eax
  800d43:	eb 38                	jmp    800d7d <getint+0x5d>
	else if (lflag)
  800d45:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d49:	74 1a                	je     800d65 <getint+0x45>
		return va_arg(*ap, long);
  800d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4e:	8b 00                	mov    (%eax),%eax
  800d50:	8d 50 04             	lea    0x4(%eax),%edx
  800d53:	8b 45 08             	mov    0x8(%ebp),%eax
  800d56:	89 10                	mov    %edx,(%eax)
  800d58:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5b:	8b 00                	mov    (%eax),%eax
  800d5d:	83 e8 04             	sub    $0x4,%eax
  800d60:	8b 00                	mov    (%eax),%eax
  800d62:	99                   	cltd   
  800d63:	eb 18                	jmp    800d7d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d65:	8b 45 08             	mov    0x8(%ebp),%eax
  800d68:	8b 00                	mov    (%eax),%eax
  800d6a:	8d 50 04             	lea    0x4(%eax),%edx
  800d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d70:	89 10                	mov    %edx,(%eax)
  800d72:	8b 45 08             	mov    0x8(%ebp),%eax
  800d75:	8b 00                	mov    (%eax),%eax
  800d77:	83 e8 04             	sub    $0x4,%eax
  800d7a:	8b 00                	mov    (%eax),%eax
  800d7c:	99                   	cltd   
}
  800d7d:	5d                   	pop    %ebp
  800d7e:	c3                   	ret    

00800d7f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d7f:	55                   	push   %ebp
  800d80:	89 e5                	mov    %esp,%ebp
  800d82:	56                   	push   %esi
  800d83:	53                   	push   %ebx
  800d84:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d87:	eb 17                	jmp    800da0 <vprintfmt+0x21>
			if (ch == '\0')
  800d89:	85 db                	test   %ebx,%ebx
  800d8b:	0f 84 c1 03 00 00    	je     801152 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d91:	83 ec 08             	sub    $0x8,%esp
  800d94:	ff 75 0c             	pushl  0xc(%ebp)
  800d97:	53                   	push   %ebx
  800d98:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9b:	ff d0                	call   *%eax
  800d9d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800da0:	8b 45 10             	mov    0x10(%ebp),%eax
  800da3:	8d 50 01             	lea    0x1(%eax),%edx
  800da6:	89 55 10             	mov    %edx,0x10(%ebp)
  800da9:	8a 00                	mov    (%eax),%al
  800dab:	0f b6 d8             	movzbl %al,%ebx
  800dae:	83 fb 25             	cmp    $0x25,%ebx
  800db1:	75 d6                	jne    800d89 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800db3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800db7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dbe:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800dc5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dcc:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dd3:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd6:	8d 50 01             	lea    0x1(%eax),%edx
  800dd9:	89 55 10             	mov    %edx,0x10(%ebp)
  800ddc:	8a 00                	mov    (%eax),%al
  800dde:	0f b6 d8             	movzbl %al,%ebx
  800de1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800de4:	83 f8 5b             	cmp    $0x5b,%eax
  800de7:	0f 87 3d 03 00 00    	ja     80112a <vprintfmt+0x3ab>
  800ded:	8b 04 85 f8 2b 80 00 	mov    0x802bf8(,%eax,4),%eax
  800df4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800df6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dfa:	eb d7                	jmp    800dd3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dfc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800e00:	eb d1                	jmp    800dd3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e02:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800e09:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e0c:	89 d0                	mov    %edx,%eax
  800e0e:	c1 e0 02             	shl    $0x2,%eax
  800e11:	01 d0                	add    %edx,%eax
  800e13:	01 c0                	add    %eax,%eax
  800e15:	01 d8                	add    %ebx,%eax
  800e17:	83 e8 30             	sub    $0x30,%eax
  800e1a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e1d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e20:	8a 00                	mov    (%eax),%al
  800e22:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e25:	83 fb 2f             	cmp    $0x2f,%ebx
  800e28:	7e 3e                	jle    800e68 <vprintfmt+0xe9>
  800e2a:	83 fb 39             	cmp    $0x39,%ebx
  800e2d:	7f 39                	jg     800e68 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e2f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e32:	eb d5                	jmp    800e09 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e34:	8b 45 14             	mov    0x14(%ebp),%eax
  800e37:	83 c0 04             	add    $0x4,%eax
  800e3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800e3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800e40:	83 e8 04             	sub    $0x4,%eax
  800e43:	8b 00                	mov    (%eax),%eax
  800e45:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e48:	eb 1f                	jmp    800e69 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e4a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e4e:	79 83                	jns    800dd3 <vprintfmt+0x54>
				width = 0;
  800e50:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e57:	e9 77 ff ff ff       	jmp    800dd3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e5c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e63:	e9 6b ff ff ff       	jmp    800dd3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e68:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e6d:	0f 89 60 ff ff ff    	jns    800dd3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e76:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e79:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e80:	e9 4e ff ff ff       	jmp    800dd3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e85:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e88:	e9 46 ff ff ff       	jmp    800dd3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e8d:	8b 45 14             	mov    0x14(%ebp),%eax
  800e90:	83 c0 04             	add    $0x4,%eax
  800e93:	89 45 14             	mov    %eax,0x14(%ebp)
  800e96:	8b 45 14             	mov    0x14(%ebp),%eax
  800e99:	83 e8 04             	sub    $0x4,%eax
  800e9c:	8b 00                	mov    (%eax),%eax
  800e9e:	83 ec 08             	sub    $0x8,%esp
  800ea1:	ff 75 0c             	pushl  0xc(%ebp)
  800ea4:	50                   	push   %eax
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	ff d0                	call   *%eax
  800eaa:	83 c4 10             	add    $0x10,%esp
			break;
  800ead:	e9 9b 02 00 00       	jmp    80114d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800eb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb5:	83 c0 04             	add    $0x4,%eax
  800eb8:	89 45 14             	mov    %eax,0x14(%ebp)
  800ebb:	8b 45 14             	mov    0x14(%ebp),%eax
  800ebe:	83 e8 04             	sub    $0x4,%eax
  800ec1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ec3:	85 db                	test   %ebx,%ebx
  800ec5:	79 02                	jns    800ec9 <vprintfmt+0x14a>
				err = -err;
  800ec7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ec9:	83 fb 64             	cmp    $0x64,%ebx
  800ecc:	7f 0b                	jg     800ed9 <vprintfmt+0x15a>
  800ece:	8b 34 9d 40 2a 80 00 	mov    0x802a40(,%ebx,4),%esi
  800ed5:	85 f6                	test   %esi,%esi
  800ed7:	75 19                	jne    800ef2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ed9:	53                   	push   %ebx
  800eda:	68 e5 2b 80 00       	push   $0x802be5
  800edf:	ff 75 0c             	pushl  0xc(%ebp)
  800ee2:	ff 75 08             	pushl  0x8(%ebp)
  800ee5:	e8 70 02 00 00       	call   80115a <printfmt>
  800eea:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800eed:	e9 5b 02 00 00       	jmp    80114d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ef2:	56                   	push   %esi
  800ef3:	68 ee 2b 80 00       	push   $0x802bee
  800ef8:	ff 75 0c             	pushl  0xc(%ebp)
  800efb:	ff 75 08             	pushl  0x8(%ebp)
  800efe:	e8 57 02 00 00       	call   80115a <printfmt>
  800f03:	83 c4 10             	add    $0x10,%esp
			break;
  800f06:	e9 42 02 00 00       	jmp    80114d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800f0b:	8b 45 14             	mov    0x14(%ebp),%eax
  800f0e:	83 c0 04             	add    $0x4,%eax
  800f11:	89 45 14             	mov    %eax,0x14(%ebp)
  800f14:	8b 45 14             	mov    0x14(%ebp),%eax
  800f17:	83 e8 04             	sub    $0x4,%eax
  800f1a:	8b 30                	mov    (%eax),%esi
  800f1c:	85 f6                	test   %esi,%esi
  800f1e:	75 05                	jne    800f25 <vprintfmt+0x1a6>
				p = "(null)";
  800f20:	be f1 2b 80 00       	mov    $0x802bf1,%esi
			if (width > 0 && padc != '-')
  800f25:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f29:	7e 6d                	jle    800f98 <vprintfmt+0x219>
  800f2b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f2f:	74 67                	je     800f98 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f34:	83 ec 08             	sub    $0x8,%esp
  800f37:	50                   	push   %eax
  800f38:	56                   	push   %esi
  800f39:	e8 1e 03 00 00       	call   80125c <strnlen>
  800f3e:	83 c4 10             	add    $0x10,%esp
  800f41:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f44:	eb 16                	jmp    800f5c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f46:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f4a:	83 ec 08             	sub    $0x8,%esp
  800f4d:	ff 75 0c             	pushl  0xc(%ebp)
  800f50:	50                   	push   %eax
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	ff d0                	call   *%eax
  800f56:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f59:	ff 4d e4             	decl   -0x1c(%ebp)
  800f5c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f60:	7f e4                	jg     800f46 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f62:	eb 34                	jmp    800f98 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f64:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f68:	74 1c                	je     800f86 <vprintfmt+0x207>
  800f6a:	83 fb 1f             	cmp    $0x1f,%ebx
  800f6d:	7e 05                	jle    800f74 <vprintfmt+0x1f5>
  800f6f:	83 fb 7e             	cmp    $0x7e,%ebx
  800f72:	7e 12                	jle    800f86 <vprintfmt+0x207>
					putch('?', putdat);
  800f74:	83 ec 08             	sub    $0x8,%esp
  800f77:	ff 75 0c             	pushl  0xc(%ebp)
  800f7a:	6a 3f                	push   $0x3f
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	ff d0                	call   *%eax
  800f81:	83 c4 10             	add    $0x10,%esp
  800f84:	eb 0f                	jmp    800f95 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f86:	83 ec 08             	sub    $0x8,%esp
  800f89:	ff 75 0c             	pushl  0xc(%ebp)
  800f8c:	53                   	push   %ebx
  800f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f90:	ff d0                	call   *%eax
  800f92:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f95:	ff 4d e4             	decl   -0x1c(%ebp)
  800f98:	89 f0                	mov    %esi,%eax
  800f9a:	8d 70 01             	lea    0x1(%eax),%esi
  800f9d:	8a 00                	mov    (%eax),%al
  800f9f:	0f be d8             	movsbl %al,%ebx
  800fa2:	85 db                	test   %ebx,%ebx
  800fa4:	74 24                	je     800fca <vprintfmt+0x24b>
  800fa6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800faa:	78 b8                	js     800f64 <vprintfmt+0x1e5>
  800fac:	ff 4d e0             	decl   -0x20(%ebp)
  800faf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fb3:	79 af                	jns    800f64 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb5:	eb 13                	jmp    800fca <vprintfmt+0x24b>
				putch(' ', putdat);
  800fb7:	83 ec 08             	sub    $0x8,%esp
  800fba:	ff 75 0c             	pushl  0xc(%ebp)
  800fbd:	6a 20                	push   $0x20
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc2:	ff d0                	call   *%eax
  800fc4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fc7:	ff 4d e4             	decl   -0x1c(%ebp)
  800fca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fce:	7f e7                	jg     800fb7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fd0:	e9 78 01 00 00       	jmp    80114d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fd5:	83 ec 08             	sub    $0x8,%esp
  800fd8:	ff 75 e8             	pushl  -0x18(%ebp)
  800fdb:	8d 45 14             	lea    0x14(%ebp),%eax
  800fde:	50                   	push   %eax
  800fdf:	e8 3c fd ff ff       	call   800d20 <getint>
  800fe4:	83 c4 10             	add    $0x10,%esp
  800fe7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fea:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff3:	85 d2                	test   %edx,%edx
  800ff5:	79 23                	jns    80101a <vprintfmt+0x29b>
				putch('-', putdat);
  800ff7:	83 ec 08             	sub    $0x8,%esp
  800ffa:	ff 75 0c             	pushl  0xc(%ebp)
  800ffd:	6a 2d                	push   $0x2d
  800fff:	8b 45 08             	mov    0x8(%ebp),%eax
  801002:	ff d0                	call   *%eax
  801004:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801007:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80100a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80100d:	f7 d8                	neg    %eax
  80100f:	83 d2 00             	adc    $0x0,%edx
  801012:	f7 da                	neg    %edx
  801014:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801017:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80101a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801021:	e9 bc 00 00 00       	jmp    8010e2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801026:	83 ec 08             	sub    $0x8,%esp
  801029:	ff 75 e8             	pushl  -0x18(%ebp)
  80102c:	8d 45 14             	lea    0x14(%ebp),%eax
  80102f:	50                   	push   %eax
  801030:	e8 84 fc ff ff       	call   800cb9 <getuint>
  801035:	83 c4 10             	add    $0x10,%esp
  801038:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80103b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80103e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801045:	e9 98 00 00 00       	jmp    8010e2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80104a:	83 ec 08             	sub    $0x8,%esp
  80104d:	ff 75 0c             	pushl  0xc(%ebp)
  801050:	6a 58                	push   $0x58
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	ff d0                	call   *%eax
  801057:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80105a:	83 ec 08             	sub    $0x8,%esp
  80105d:	ff 75 0c             	pushl  0xc(%ebp)
  801060:	6a 58                	push   $0x58
  801062:	8b 45 08             	mov    0x8(%ebp),%eax
  801065:	ff d0                	call   *%eax
  801067:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80106a:	83 ec 08             	sub    $0x8,%esp
  80106d:	ff 75 0c             	pushl  0xc(%ebp)
  801070:	6a 58                	push   $0x58
  801072:	8b 45 08             	mov    0x8(%ebp),%eax
  801075:	ff d0                	call   *%eax
  801077:	83 c4 10             	add    $0x10,%esp
			break;
  80107a:	e9 ce 00 00 00       	jmp    80114d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80107f:	83 ec 08             	sub    $0x8,%esp
  801082:	ff 75 0c             	pushl  0xc(%ebp)
  801085:	6a 30                	push   $0x30
  801087:	8b 45 08             	mov    0x8(%ebp),%eax
  80108a:	ff d0                	call   *%eax
  80108c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80108f:	83 ec 08             	sub    $0x8,%esp
  801092:	ff 75 0c             	pushl  0xc(%ebp)
  801095:	6a 78                	push   $0x78
  801097:	8b 45 08             	mov    0x8(%ebp),%eax
  80109a:	ff d0                	call   *%eax
  80109c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80109f:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a2:	83 c0 04             	add    $0x4,%eax
  8010a5:	89 45 14             	mov    %eax,0x14(%ebp)
  8010a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8010ab:	83 e8 04             	sub    $0x4,%eax
  8010ae:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8010b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010ba:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010c1:	eb 1f                	jmp    8010e2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010c3:	83 ec 08             	sub    $0x8,%esp
  8010c6:	ff 75 e8             	pushl  -0x18(%ebp)
  8010c9:	8d 45 14             	lea    0x14(%ebp),%eax
  8010cc:	50                   	push   %eax
  8010cd:	e8 e7 fb ff ff       	call   800cb9 <getuint>
  8010d2:	83 c4 10             	add    $0x10,%esp
  8010d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010d8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010db:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010e2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010e9:	83 ec 04             	sub    $0x4,%esp
  8010ec:	52                   	push   %edx
  8010ed:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010f0:	50                   	push   %eax
  8010f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8010f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8010f7:	ff 75 0c             	pushl  0xc(%ebp)
  8010fa:	ff 75 08             	pushl  0x8(%ebp)
  8010fd:	e8 00 fb ff ff       	call   800c02 <printnum>
  801102:	83 c4 20             	add    $0x20,%esp
			break;
  801105:	eb 46                	jmp    80114d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801107:	83 ec 08             	sub    $0x8,%esp
  80110a:	ff 75 0c             	pushl  0xc(%ebp)
  80110d:	53                   	push   %ebx
  80110e:	8b 45 08             	mov    0x8(%ebp),%eax
  801111:	ff d0                	call   *%eax
  801113:	83 c4 10             	add    $0x10,%esp
			break;
  801116:	eb 35                	jmp    80114d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801118:	c6 05 80 b0 81 00 00 	movb   $0x0,0x81b080
			break;
  80111f:	eb 2c                	jmp    80114d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801121:	c6 05 80 b0 81 00 01 	movb   $0x1,0x81b080
			break;
  801128:	eb 23                	jmp    80114d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80112a:	83 ec 08             	sub    $0x8,%esp
  80112d:	ff 75 0c             	pushl  0xc(%ebp)
  801130:	6a 25                	push   $0x25
  801132:	8b 45 08             	mov    0x8(%ebp),%eax
  801135:	ff d0                	call   *%eax
  801137:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80113a:	ff 4d 10             	decl   0x10(%ebp)
  80113d:	eb 03                	jmp    801142 <vprintfmt+0x3c3>
  80113f:	ff 4d 10             	decl   0x10(%ebp)
  801142:	8b 45 10             	mov    0x10(%ebp),%eax
  801145:	48                   	dec    %eax
  801146:	8a 00                	mov    (%eax),%al
  801148:	3c 25                	cmp    $0x25,%al
  80114a:	75 f3                	jne    80113f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80114c:	90                   	nop
		}
	}
  80114d:	e9 35 fc ff ff       	jmp    800d87 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801152:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801153:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801156:	5b                   	pop    %ebx
  801157:	5e                   	pop    %esi
  801158:	5d                   	pop    %ebp
  801159:	c3                   	ret    

0080115a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80115a:	55                   	push   %ebp
  80115b:	89 e5                	mov    %esp,%ebp
  80115d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801160:	8d 45 10             	lea    0x10(%ebp),%eax
  801163:	83 c0 04             	add    $0x4,%eax
  801166:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801169:	8b 45 10             	mov    0x10(%ebp),%eax
  80116c:	ff 75 f4             	pushl  -0xc(%ebp)
  80116f:	50                   	push   %eax
  801170:	ff 75 0c             	pushl  0xc(%ebp)
  801173:	ff 75 08             	pushl  0x8(%ebp)
  801176:	e8 04 fc ff ff       	call   800d7f <vprintfmt>
  80117b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80117e:	90                   	nop
  80117f:	c9                   	leave  
  801180:	c3                   	ret    

00801181 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801181:	55                   	push   %ebp
  801182:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801184:	8b 45 0c             	mov    0xc(%ebp),%eax
  801187:	8b 40 08             	mov    0x8(%eax),%eax
  80118a:	8d 50 01             	lea    0x1(%eax),%edx
  80118d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801190:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801193:	8b 45 0c             	mov    0xc(%ebp),%eax
  801196:	8b 10                	mov    (%eax),%edx
  801198:	8b 45 0c             	mov    0xc(%ebp),%eax
  80119b:	8b 40 04             	mov    0x4(%eax),%eax
  80119e:	39 c2                	cmp    %eax,%edx
  8011a0:	73 12                	jae    8011b4 <sprintputch+0x33>
		*b->buf++ = ch;
  8011a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a5:	8b 00                	mov    (%eax),%eax
  8011a7:	8d 48 01             	lea    0x1(%eax),%ecx
  8011aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8011ad:	89 0a                	mov    %ecx,(%edx)
  8011af:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b2:	88 10                	mov    %dl,(%eax)
}
  8011b4:	90                   	nop
  8011b5:	5d                   	pop    %ebp
  8011b6:	c3                   	ret    

008011b7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011b7:	55                   	push   %ebp
  8011b8:	89 e5                	mov    %esp,%ebp
  8011ba:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cc:	01 d0                	add    %edx,%eax
  8011ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011d8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011dc:	74 06                	je     8011e4 <vsnprintf+0x2d>
  8011de:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011e2:	7f 07                	jg     8011eb <vsnprintf+0x34>
		return -E_INVAL;
  8011e4:	b8 03 00 00 00       	mov    $0x3,%eax
  8011e9:	eb 20                	jmp    80120b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011eb:	ff 75 14             	pushl  0x14(%ebp)
  8011ee:	ff 75 10             	pushl  0x10(%ebp)
  8011f1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011f4:	50                   	push   %eax
  8011f5:	68 81 11 80 00       	push   $0x801181
  8011fa:	e8 80 fb ff ff       	call   800d7f <vprintfmt>
  8011ff:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801202:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801205:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801208:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80120b:	c9                   	leave  
  80120c:	c3                   	ret    

0080120d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80120d:	55                   	push   %ebp
  80120e:	89 e5                	mov    %esp,%ebp
  801210:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801213:	8d 45 10             	lea    0x10(%ebp),%eax
  801216:	83 c0 04             	add    $0x4,%eax
  801219:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80121c:	8b 45 10             	mov    0x10(%ebp),%eax
  80121f:	ff 75 f4             	pushl  -0xc(%ebp)
  801222:	50                   	push   %eax
  801223:	ff 75 0c             	pushl  0xc(%ebp)
  801226:	ff 75 08             	pushl  0x8(%ebp)
  801229:	e8 89 ff ff ff       	call   8011b7 <vsnprintf>
  80122e:	83 c4 10             	add    $0x10,%esp
  801231:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801234:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801237:	c9                   	leave  
  801238:	c3                   	ret    

00801239 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801239:	55                   	push   %ebp
  80123a:	89 e5                	mov    %esp,%ebp
  80123c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80123f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801246:	eb 06                	jmp    80124e <strlen+0x15>
		n++;
  801248:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80124b:	ff 45 08             	incl   0x8(%ebp)
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	8a 00                	mov    (%eax),%al
  801253:	84 c0                	test   %al,%al
  801255:	75 f1                	jne    801248 <strlen+0xf>
		n++;
	return n;
  801257:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80125a:	c9                   	leave  
  80125b:	c3                   	ret    

0080125c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80125c:	55                   	push   %ebp
  80125d:	89 e5                	mov    %esp,%ebp
  80125f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801262:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801269:	eb 09                	jmp    801274 <strnlen+0x18>
		n++;
  80126b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80126e:	ff 45 08             	incl   0x8(%ebp)
  801271:	ff 4d 0c             	decl   0xc(%ebp)
  801274:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801278:	74 09                	je     801283 <strnlen+0x27>
  80127a:	8b 45 08             	mov    0x8(%ebp),%eax
  80127d:	8a 00                	mov    (%eax),%al
  80127f:	84 c0                	test   %al,%al
  801281:	75 e8                	jne    80126b <strnlen+0xf>
		n++;
	return n;
  801283:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801286:	c9                   	leave  
  801287:	c3                   	ret    

00801288 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801288:	55                   	push   %ebp
  801289:	89 e5                	mov    %esp,%ebp
  80128b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801294:	90                   	nop
  801295:	8b 45 08             	mov    0x8(%ebp),%eax
  801298:	8d 50 01             	lea    0x1(%eax),%edx
  80129b:	89 55 08             	mov    %edx,0x8(%ebp)
  80129e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012a4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012a7:	8a 12                	mov    (%edx),%dl
  8012a9:	88 10                	mov    %dl,(%eax)
  8012ab:	8a 00                	mov    (%eax),%al
  8012ad:	84 c0                	test   %al,%al
  8012af:	75 e4                	jne    801295 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8012b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8012b4:	c9                   	leave  
  8012b5:	c3                   	ret    

008012b6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8012b6:	55                   	push   %ebp
  8012b7:	89 e5                	mov    %esp,%ebp
  8012b9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8012bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8012c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012c9:	eb 1f                	jmp    8012ea <strncpy+0x34>
		*dst++ = *src;
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	8d 50 01             	lea    0x1(%eax),%edx
  8012d1:	89 55 08             	mov    %edx,0x8(%ebp)
  8012d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d7:	8a 12                	mov    (%edx),%dl
  8012d9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8012db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012de:	8a 00                	mov    (%eax),%al
  8012e0:	84 c0                	test   %al,%al
  8012e2:	74 03                	je     8012e7 <strncpy+0x31>
			src++;
  8012e4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8012e7:	ff 45 fc             	incl   -0x4(%ebp)
  8012ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012ed:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012f0:	72 d9                	jb     8012cb <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012f5:	c9                   	leave  
  8012f6:	c3                   	ret    

008012f7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012f7:	55                   	push   %ebp
  8012f8:	89 e5                	mov    %esp,%ebp
  8012fa:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801300:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801303:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801307:	74 30                	je     801339 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801309:	eb 16                	jmp    801321 <strlcpy+0x2a>
			*dst++ = *src++;
  80130b:	8b 45 08             	mov    0x8(%ebp),%eax
  80130e:	8d 50 01             	lea    0x1(%eax),%edx
  801311:	89 55 08             	mov    %edx,0x8(%ebp)
  801314:	8b 55 0c             	mov    0xc(%ebp),%edx
  801317:	8d 4a 01             	lea    0x1(%edx),%ecx
  80131a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80131d:	8a 12                	mov    (%edx),%dl
  80131f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801321:	ff 4d 10             	decl   0x10(%ebp)
  801324:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801328:	74 09                	je     801333 <strlcpy+0x3c>
  80132a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132d:	8a 00                	mov    (%eax),%al
  80132f:	84 c0                	test   %al,%al
  801331:	75 d8                	jne    80130b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801333:	8b 45 08             	mov    0x8(%ebp),%eax
  801336:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801339:	8b 55 08             	mov    0x8(%ebp),%edx
  80133c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80133f:	29 c2                	sub    %eax,%edx
  801341:	89 d0                	mov    %edx,%eax
}
  801343:	c9                   	leave  
  801344:	c3                   	ret    

00801345 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801345:	55                   	push   %ebp
  801346:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801348:	eb 06                	jmp    801350 <strcmp+0xb>
		p++, q++;
  80134a:	ff 45 08             	incl   0x8(%ebp)
  80134d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801350:	8b 45 08             	mov    0x8(%ebp),%eax
  801353:	8a 00                	mov    (%eax),%al
  801355:	84 c0                	test   %al,%al
  801357:	74 0e                	je     801367 <strcmp+0x22>
  801359:	8b 45 08             	mov    0x8(%ebp),%eax
  80135c:	8a 10                	mov    (%eax),%dl
  80135e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801361:	8a 00                	mov    (%eax),%al
  801363:	38 c2                	cmp    %al,%dl
  801365:	74 e3                	je     80134a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801367:	8b 45 08             	mov    0x8(%ebp),%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	0f b6 d0             	movzbl %al,%edx
  80136f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801372:	8a 00                	mov    (%eax),%al
  801374:	0f b6 c0             	movzbl %al,%eax
  801377:	29 c2                	sub    %eax,%edx
  801379:	89 d0                	mov    %edx,%eax
}
  80137b:	5d                   	pop    %ebp
  80137c:	c3                   	ret    

0080137d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80137d:	55                   	push   %ebp
  80137e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801380:	eb 09                	jmp    80138b <strncmp+0xe>
		n--, p++, q++;
  801382:	ff 4d 10             	decl   0x10(%ebp)
  801385:	ff 45 08             	incl   0x8(%ebp)
  801388:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80138b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80138f:	74 17                	je     8013a8 <strncmp+0x2b>
  801391:	8b 45 08             	mov    0x8(%ebp),%eax
  801394:	8a 00                	mov    (%eax),%al
  801396:	84 c0                	test   %al,%al
  801398:	74 0e                	je     8013a8 <strncmp+0x2b>
  80139a:	8b 45 08             	mov    0x8(%ebp),%eax
  80139d:	8a 10                	mov    (%eax),%dl
  80139f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	38 c2                	cmp    %al,%dl
  8013a6:	74 da                	je     801382 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8013a8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013ac:	75 07                	jne    8013b5 <strncmp+0x38>
		return 0;
  8013ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8013b3:	eb 14                	jmp    8013c9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8013b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b8:	8a 00                	mov    (%eax),%al
  8013ba:	0f b6 d0             	movzbl %al,%edx
  8013bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c0:	8a 00                	mov    (%eax),%al
  8013c2:	0f b6 c0             	movzbl %al,%eax
  8013c5:	29 c2                	sub    %eax,%edx
  8013c7:	89 d0                	mov    %edx,%eax
}
  8013c9:	5d                   	pop    %ebp
  8013ca:	c3                   	ret    

008013cb <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8013cb:	55                   	push   %ebp
  8013cc:	89 e5                	mov    %esp,%ebp
  8013ce:	83 ec 04             	sub    $0x4,%esp
  8013d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013d7:	eb 12                	jmp    8013eb <strchr+0x20>
		if (*s == c)
  8013d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dc:	8a 00                	mov    (%eax),%al
  8013de:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013e1:	75 05                	jne    8013e8 <strchr+0x1d>
			return (char *) s;
  8013e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e6:	eb 11                	jmp    8013f9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8013e8:	ff 45 08             	incl   0x8(%ebp)
  8013eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ee:	8a 00                	mov    (%eax),%al
  8013f0:	84 c0                	test   %al,%al
  8013f2:	75 e5                	jne    8013d9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013f4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013f9:	c9                   	leave  
  8013fa:	c3                   	ret    

008013fb <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013fb:	55                   	push   %ebp
  8013fc:	89 e5                	mov    %esp,%ebp
  8013fe:	83 ec 04             	sub    $0x4,%esp
  801401:	8b 45 0c             	mov    0xc(%ebp),%eax
  801404:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801407:	eb 0d                	jmp    801416 <strfind+0x1b>
		if (*s == c)
  801409:	8b 45 08             	mov    0x8(%ebp),%eax
  80140c:	8a 00                	mov    (%eax),%al
  80140e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801411:	74 0e                	je     801421 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801413:	ff 45 08             	incl   0x8(%ebp)
  801416:	8b 45 08             	mov    0x8(%ebp),%eax
  801419:	8a 00                	mov    (%eax),%al
  80141b:	84 c0                	test   %al,%al
  80141d:	75 ea                	jne    801409 <strfind+0xe>
  80141f:	eb 01                	jmp    801422 <strfind+0x27>
		if (*s == c)
			break;
  801421:	90                   	nop
	return (char *) s;
  801422:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801425:	c9                   	leave  
  801426:	c3                   	ret    

00801427 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801427:	55                   	push   %ebp
  801428:	89 e5                	mov    %esp,%ebp
  80142a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80142d:	8b 45 08             	mov    0x8(%ebp),%eax
  801430:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801433:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801437:	76 63                	jbe    80149c <memset+0x75>
		uint64 data_block = c;
  801439:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143c:	99                   	cltd   
  80143d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801440:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801443:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801446:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801449:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80144d:	c1 e0 08             	shl    $0x8,%eax
  801450:	09 45 f0             	or     %eax,-0x10(%ebp)
  801453:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801456:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801459:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801460:	c1 e0 10             	shl    $0x10,%eax
  801463:	09 45 f0             	or     %eax,-0x10(%ebp)
  801466:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801469:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80146c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80146f:	89 c2                	mov    %eax,%edx
  801471:	b8 00 00 00 00       	mov    $0x0,%eax
  801476:	09 45 f0             	or     %eax,-0x10(%ebp)
  801479:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80147c:	eb 18                	jmp    801496 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80147e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801481:	8d 41 08             	lea    0x8(%ecx),%eax
  801484:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801487:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80148a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80148d:	89 01                	mov    %eax,(%ecx)
  80148f:	89 51 04             	mov    %edx,0x4(%ecx)
  801492:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801496:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80149a:	77 e2                	ja     80147e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80149c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014a0:	74 23                	je     8014c5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8014a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014a5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8014a8:	eb 0e                	jmp    8014b8 <memset+0x91>
			*p8++ = (uint8)c;
  8014aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ad:	8d 50 01             	lea    0x1(%eax),%edx
  8014b0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8014b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8014b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014bb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014be:	89 55 10             	mov    %edx,0x10(%ebp)
  8014c1:	85 c0                	test   %eax,%eax
  8014c3:	75 e5                	jne    8014aa <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8014c5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014c8:	c9                   	leave  
  8014c9:	c3                   	ret    

008014ca <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8014ca:	55                   	push   %ebp
  8014cb:	89 e5                	mov    %esp,%ebp
  8014cd:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8014d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8014dc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014e0:	76 24                	jbe    801506 <memcpy+0x3c>
		while(n >= 8){
  8014e2:	eb 1c                	jmp    801500 <memcpy+0x36>
			*d64 = *s64;
  8014e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e7:	8b 50 04             	mov    0x4(%eax),%edx
  8014ea:	8b 00                	mov    (%eax),%eax
  8014ec:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014ef:	89 01                	mov    %eax,(%ecx)
  8014f1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014f4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014f8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014fc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801500:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801504:	77 de                	ja     8014e4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801506:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80150a:	74 31                	je     80153d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80150c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801512:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801515:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801518:	eb 16                	jmp    801530 <memcpy+0x66>
			*d8++ = *s8++;
  80151a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80151d:	8d 50 01             	lea    0x1(%eax),%edx
  801520:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801523:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801526:	8d 4a 01             	lea    0x1(%edx),%ecx
  801529:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80152c:	8a 12                	mov    (%edx),%dl
  80152e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801530:	8b 45 10             	mov    0x10(%ebp),%eax
  801533:	8d 50 ff             	lea    -0x1(%eax),%edx
  801536:	89 55 10             	mov    %edx,0x10(%ebp)
  801539:	85 c0                	test   %eax,%eax
  80153b:	75 dd                	jne    80151a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80153d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
  801545:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801554:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801557:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80155a:	73 50                	jae    8015ac <memmove+0x6a>
  80155c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155f:	8b 45 10             	mov    0x10(%ebp),%eax
  801562:	01 d0                	add    %edx,%eax
  801564:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801567:	76 43                	jbe    8015ac <memmove+0x6a>
		s += n;
  801569:	8b 45 10             	mov    0x10(%ebp),%eax
  80156c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80156f:	8b 45 10             	mov    0x10(%ebp),%eax
  801572:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801575:	eb 10                	jmp    801587 <memmove+0x45>
			*--d = *--s;
  801577:	ff 4d f8             	decl   -0x8(%ebp)
  80157a:	ff 4d fc             	decl   -0x4(%ebp)
  80157d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801580:	8a 10                	mov    (%eax),%dl
  801582:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801585:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801587:	8b 45 10             	mov    0x10(%ebp),%eax
  80158a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80158d:	89 55 10             	mov    %edx,0x10(%ebp)
  801590:	85 c0                	test   %eax,%eax
  801592:	75 e3                	jne    801577 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801594:	eb 23                	jmp    8015b9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801596:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801599:	8d 50 01             	lea    0x1(%eax),%edx
  80159c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80159f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8015a5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8015a8:	8a 12                	mov    (%edx),%dl
  8015aa:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8015ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8015af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8015b5:	85 c0                	test   %eax,%eax
  8015b7:	75 dd                	jne    801596 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8015b9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015bc:	c9                   	leave  
  8015bd:	c3                   	ret    

008015be <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8015be:	55                   	push   %ebp
  8015bf:	89 e5                	mov    %esp,%ebp
  8015c1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8015ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cd:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8015d0:	eb 2a                	jmp    8015fc <memcmp+0x3e>
		if (*s1 != *s2)
  8015d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015d5:	8a 10                	mov    (%eax),%dl
  8015d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015da:	8a 00                	mov    (%eax),%al
  8015dc:	38 c2                	cmp    %al,%dl
  8015de:	74 16                	je     8015f6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8015e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015e3:	8a 00                	mov    (%eax),%al
  8015e5:	0f b6 d0             	movzbl %al,%edx
  8015e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015eb:	8a 00                	mov    (%eax),%al
  8015ed:	0f b6 c0             	movzbl %al,%eax
  8015f0:	29 c2                	sub    %eax,%edx
  8015f2:	89 d0                	mov    %edx,%eax
  8015f4:	eb 18                	jmp    80160e <memcmp+0x50>
		s1++, s2++;
  8015f6:	ff 45 fc             	incl   -0x4(%ebp)
  8015f9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ff:	8d 50 ff             	lea    -0x1(%eax),%edx
  801602:	89 55 10             	mov    %edx,0x10(%ebp)
  801605:	85 c0                	test   %eax,%eax
  801607:	75 c9                	jne    8015d2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801609:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80160e:	c9                   	leave  
  80160f:	c3                   	ret    

00801610 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
  801613:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801616:	8b 55 08             	mov    0x8(%ebp),%edx
  801619:	8b 45 10             	mov    0x10(%ebp),%eax
  80161c:	01 d0                	add    %edx,%eax
  80161e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801621:	eb 15                	jmp    801638 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801623:	8b 45 08             	mov    0x8(%ebp),%eax
  801626:	8a 00                	mov    (%eax),%al
  801628:	0f b6 d0             	movzbl %al,%edx
  80162b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162e:	0f b6 c0             	movzbl %al,%eax
  801631:	39 c2                	cmp    %eax,%edx
  801633:	74 0d                	je     801642 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801635:	ff 45 08             	incl   0x8(%ebp)
  801638:	8b 45 08             	mov    0x8(%ebp),%eax
  80163b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80163e:	72 e3                	jb     801623 <memfind+0x13>
  801640:	eb 01                	jmp    801643 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801642:	90                   	nop
	return (void *) s;
  801643:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801646:	c9                   	leave  
  801647:	c3                   	ret    

00801648 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801648:	55                   	push   %ebp
  801649:	89 e5                	mov    %esp,%ebp
  80164b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80164e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801655:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80165c:	eb 03                	jmp    801661 <strtol+0x19>
		s++;
  80165e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801661:	8b 45 08             	mov    0x8(%ebp),%eax
  801664:	8a 00                	mov    (%eax),%al
  801666:	3c 20                	cmp    $0x20,%al
  801668:	74 f4                	je     80165e <strtol+0x16>
  80166a:	8b 45 08             	mov    0x8(%ebp),%eax
  80166d:	8a 00                	mov    (%eax),%al
  80166f:	3c 09                	cmp    $0x9,%al
  801671:	74 eb                	je     80165e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801673:	8b 45 08             	mov    0x8(%ebp),%eax
  801676:	8a 00                	mov    (%eax),%al
  801678:	3c 2b                	cmp    $0x2b,%al
  80167a:	75 05                	jne    801681 <strtol+0x39>
		s++;
  80167c:	ff 45 08             	incl   0x8(%ebp)
  80167f:	eb 13                	jmp    801694 <strtol+0x4c>
	else if (*s == '-')
  801681:	8b 45 08             	mov    0x8(%ebp),%eax
  801684:	8a 00                	mov    (%eax),%al
  801686:	3c 2d                	cmp    $0x2d,%al
  801688:	75 0a                	jne    801694 <strtol+0x4c>
		s++, neg = 1;
  80168a:	ff 45 08             	incl   0x8(%ebp)
  80168d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801694:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801698:	74 06                	je     8016a0 <strtol+0x58>
  80169a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80169e:	75 20                	jne    8016c0 <strtol+0x78>
  8016a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a3:	8a 00                	mov    (%eax),%al
  8016a5:	3c 30                	cmp    $0x30,%al
  8016a7:	75 17                	jne    8016c0 <strtol+0x78>
  8016a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ac:	40                   	inc    %eax
  8016ad:	8a 00                	mov    (%eax),%al
  8016af:	3c 78                	cmp    $0x78,%al
  8016b1:	75 0d                	jne    8016c0 <strtol+0x78>
		s += 2, base = 16;
  8016b3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8016b7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8016be:	eb 28                	jmp    8016e8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8016c0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016c4:	75 15                	jne    8016db <strtol+0x93>
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	8a 00                	mov    (%eax),%al
  8016cb:	3c 30                	cmp    $0x30,%al
  8016cd:	75 0c                	jne    8016db <strtol+0x93>
		s++, base = 8;
  8016cf:	ff 45 08             	incl   0x8(%ebp)
  8016d2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8016d9:	eb 0d                	jmp    8016e8 <strtol+0xa0>
	else if (base == 0)
  8016db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016df:	75 07                	jne    8016e8 <strtol+0xa0>
		base = 10;
  8016e1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8016e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016eb:	8a 00                	mov    (%eax),%al
  8016ed:	3c 2f                	cmp    $0x2f,%al
  8016ef:	7e 19                	jle    80170a <strtol+0xc2>
  8016f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f4:	8a 00                	mov    (%eax),%al
  8016f6:	3c 39                	cmp    $0x39,%al
  8016f8:	7f 10                	jg     80170a <strtol+0xc2>
			dig = *s - '0';
  8016fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fd:	8a 00                	mov    (%eax),%al
  8016ff:	0f be c0             	movsbl %al,%eax
  801702:	83 e8 30             	sub    $0x30,%eax
  801705:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801708:	eb 42                	jmp    80174c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80170a:	8b 45 08             	mov    0x8(%ebp),%eax
  80170d:	8a 00                	mov    (%eax),%al
  80170f:	3c 60                	cmp    $0x60,%al
  801711:	7e 19                	jle    80172c <strtol+0xe4>
  801713:	8b 45 08             	mov    0x8(%ebp),%eax
  801716:	8a 00                	mov    (%eax),%al
  801718:	3c 7a                	cmp    $0x7a,%al
  80171a:	7f 10                	jg     80172c <strtol+0xe4>
			dig = *s - 'a' + 10;
  80171c:	8b 45 08             	mov    0x8(%ebp),%eax
  80171f:	8a 00                	mov    (%eax),%al
  801721:	0f be c0             	movsbl %al,%eax
  801724:	83 e8 57             	sub    $0x57,%eax
  801727:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80172a:	eb 20                	jmp    80174c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80172c:	8b 45 08             	mov    0x8(%ebp),%eax
  80172f:	8a 00                	mov    (%eax),%al
  801731:	3c 40                	cmp    $0x40,%al
  801733:	7e 39                	jle    80176e <strtol+0x126>
  801735:	8b 45 08             	mov    0x8(%ebp),%eax
  801738:	8a 00                	mov    (%eax),%al
  80173a:	3c 5a                	cmp    $0x5a,%al
  80173c:	7f 30                	jg     80176e <strtol+0x126>
			dig = *s - 'A' + 10;
  80173e:	8b 45 08             	mov    0x8(%ebp),%eax
  801741:	8a 00                	mov    (%eax),%al
  801743:	0f be c0             	movsbl %al,%eax
  801746:	83 e8 37             	sub    $0x37,%eax
  801749:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80174c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80174f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801752:	7d 19                	jge    80176d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801754:	ff 45 08             	incl   0x8(%ebp)
  801757:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80175a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80175e:	89 c2                	mov    %eax,%edx
  801760:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801763:	01 d0                	add    %edx,%eax
  801765:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801768:	e9 7b ff ff ff       	jmp    8016e8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80176d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80176e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801772:	74 08                	je     80177c <strtol+0x134>
		*endptr = (char *) s;
  801774:	8b 45 0c             	mov    0xc(%ebp),%eax
  801777:	8b 55 08             	mov    0x8(%ebp),%edx
  80177a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80177c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801780:	74 07                	je     801789 <strtol+0x141>
  801782:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801785:	f7 d8                	neg    %eax
  801787:	eb 03                	jmp    80178c <strtol+0x144>
  801789:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80178c:	c9                   	leave  
  80178d:	c3                   	ret    

0080178e <ltostr>:

void
ltostr(long value, char *str)
{
  80178e:	55                   	push   %ebp
  80178f:	89 e5                	mov    %esp,%ebp
  801791:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801794:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80179b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8017a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017a6:	79 13                	jns    8017bb <ltostr+0x2d>
	{
		neg = 1;
  8017a8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8017af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8017b5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8017b8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8017c3:	99                   	cltd   
  8017c4:	f7 f9                	idiv   %ecx
  8017c6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8017c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017cc:	8d 50 01             	lea    0x1(%eax),%edx
  8017cf:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017d2:	89 c2                	mov    %eax,%edx
  8017d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d7:	01 d0                	add    %edx,%eax
  8017d9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017dc:	83 c2 30             	add    $0x30,%edx
  8017df:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8017e1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8017e4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8017e9:	f7 e9                	imul   %ecx
  8017eb:	c1 fa 02             	sar    $0x2,%edx
  8017ee:	89 c8                	mov    %ecx,%eax
  8017f0:	c1 f8 1f             	sar    $0x1f,%eax
  8017f3:	29 c2                	sub    %eax,%edx
  8017f5:	89 d0                	mov    %edx,%eax
  8017f7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017fa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017fe:	75 bb                	jne    8017bb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801800:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801807:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80180a:	48                   	dec    %eax
  80180b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80180e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801812:	74 3d                	je     801851 <ltostr+0xc3>
		start = 1 ;
  801814:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80181b:	eb 34                	jmp    801851 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80181d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801820:	8b 45 0c             	mov    0xc(%ebp),%eax
  801823:	01 d0                	add    %edx,%eax
  801825:	8a 00                	mov    (%eax),%al
  801827:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80182a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80182d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801830:	01 c2                	add    %eax,%edx
  801832:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801835:	8b 45 0c             	mov    0xc(%ebp),%eax
  801838:	01 c8                	add    %ecx,%eax
  80183a:	8a 00                	mov    (%eax),%al
  80183c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80183e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801841:	8b 45 0c             	mov    0xc(%ebp),%eax
  801844:	01 c2                	add    %eax,%edx
  801846:	8a 45 eb             	mov    -0x15(%ebp),%al
  801849:	88 02                	mov    %al,(%edx)
		start++ ;
  80184b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80184e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801851:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801854:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801857:	7c c4                	jl     80181d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801859:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80185c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80185f:	01 d0                	add    %edx,%eax
  801861:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801864:	90                   	nop
  801865:	c9                   	leave  
  801866:	c3                   	ret    

00801867 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801867:	55                   	push   %ebp
  801868:	89 e5                	mov    %esp,%ebp
  80186a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80186d:	ff 75 08             	pushl  0x8(%ebp)
  801870:	e8 c4 f9 ff ff       	call   801239 <strlen>
  801875:	83 c4 04             	add    $0x4,%esp
  801878:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80187b:	ff 75 0c             	pushl  0xc(%ebp)
  80187e:	e8 b6 f9 ff ff       	call   801239 <strlen>
  801883:	83 c4 04             	add    $0x4,%esp
  801886:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801889:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801890:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801897:	eb 17                	jmp    8018b0 <strcconcat+0x49>
		final[s] = str1[s] ;
  801899:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80189c:	8b 45 10             	mov    0x10(%ebp),%eax
  80189f:	01 c2                	add    %eax,%edx
  8018a1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8018a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a7:	01 c8                	add    %ecx,%eax
  8018a9:	8a 00                	mov    (%eax),%al
  8018ab:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8018ad:	ff 45 fc             	incl   -0x4(%ebp)
  8018b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018b3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8018b6:	7c e1                	jl     801899 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8018b8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8018bf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8018c6:	eb 1f                	jmp    8018e7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8018c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018cb:	8d 50 01             	lea    0x1(%eax),%edx
  8018ce:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8018d1:	89 c2                	mov    %eax,%edx
  8018d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d6:	01 c2                	add    %eax,%edx
  8018d8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018de:	01 c8                	add    %ecx,%eax
  8018e0:	8a 00                	mov    (%eax),%al
  8018e2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8018e4:	ff 45 f8             	incl   -0x8(%ebp)
  8018e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018ed:	7c d9                	jl     8018c8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8018f5:	01 d0                	add    %edx,%eax
  8018f7:	c6 00 00             	movb   $0x0,(%eax)
}
  8018fa:	90                   	nop
  8018fb:	c9                   	leave  
  8018fc:	c3                   	ret    

008018fd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018fd:	55                   	push   %ebp
  8018fe:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801900:	8b 45 14             	mov    0x14(%ebp),%eax
  801903:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801909:	8b 45 14             	mov    0x14(%ebp),%eax
  80190c:	8b 00                	mov    (%eax),%eax
  80190e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801915:	8b 45 10             	mov    0x10(%ebp),%eax
  801918:	01 d0                	add    %edx,%eax
  80191a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801920:	eb 0c                	jmp    80192e <strsplit+0x31>
			*string++ = 0;
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	8d 50 01             	lea    0x1(%eax),%edx
  801928:	89 55 08             	mov    %edx,0x8(%ebp)
  80192b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80192e:	8b 45 08             	mov    0x8(%ebp),%eax
  801931:	8a 00                	mov    (%eax),%al
  801933:	84 c0                	test   %al,%al
  801935:	74 18                	je     80194f <strsplit+0x52>
  801937:	8b 45 08             	mov    0x8(%ebp),%eax
  80193a:	8a 00                	mov    (%eax),%al
  80193c:	0f be c0             	movsbl %al,%eax
  80193f:	50                   	push   %eax
  801940:	ff 75 0c             	pushl  0xc(%ebp)
  801943:	e8 83 fa ff ff       	call   8013cb <strchr>
  801948:	83 c4 08             	add    $0x8,%esp
  80194b:	85 c0                	test   %eax,%eax
  80194d:	75 d3                	jne    801922 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80194f:	8b 45 08             	mov    0x8(%ebp),%eax
  801952:	8a 00                	mov    (%eax),%al
  801954:	84 c0                	test   %al,%al
  801956:	74 5a                	je     8019b2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801958:	8b 45 14             	mov    0x14(%ebp),%eax
  80195b:	8b 00                	mov    (%eax),%eax
  80195d:	83 f8 0f             	cmp    $0xf,%eax
  801960:	75 07                	jne    801969 <strsplit+0x6c>
		{
			return 0;
  801962:	b8 00 00 00 00       	mov    $0x0,%eax
  801967:	eb 66                	jmp    8019cf <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801969:	8b 45 14             	mov    0x14(%ebp),%eax
  80196c:	8b 00                	mov    (%eax),%eax
  80196e:	8d 48 01             	lea    0x1(%eax),%ecx
  801971:	8b 55 14             	mov    0x14(%ebp),%edx
  801974:	89 0a                	mov    %ecx,(%edx)
  801976:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80197d:	8b 45 10             	mov    0x10(%ebp),%eax
  801980:	01 c2                	add    %eax,%edx
  801982:	8b 45 08             	mov    0x8(%ebp),%eax
  801985:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801987:	eb 03                	jmp    80198c <strsplit+0x8f>
			string++;
  801989:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80198c:	8b 45 08             	mov    0x8(%ebp),%eax
  80198f:	8a 00                	mov    (%eax),%al
  801991:	84 c0                	test   %al,%al
  801993:	74 8b                	je     801920 <strsplit+0x23>
  801995:	8b 45 08             	mov    0x8(%ebp),%eax
  801998:	8a 00                	mov    (%eax),%al
  80199a:	0f be c0             	movsbl %al,%eax
  80199d:	50                   	push   %eax
  80199e:	ff 75 0c             	pushl  0xc(%ebp)
  8019a1:	e8 25 fa ff ff       	call   8013cb <strchr>
  8019a6:	83 c4 08             	add    $0x8,%esp
  8019a9:	85 c0                	test   %eax,%eax
  8019ab:	74 dc                	je     801989 <strsplit+0x8c>
			string++;
	}
  8019ad:	e9 6e ff ff ff       	jmp    801920 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8019b2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8019b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8019b6:	8b 00                	mov    (%eax),%eax
  8019b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8019bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8019c2:	01 d0                	add    %edx,%eax
  8019c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8019ca:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8019cf:	c9                   	leave  
  8019d0:	c3                   	ret    

008019d1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8019d1:	55                   	push   %ebp
  8019d2:	89 e5                	mov    %esp,%ebp
  8019d4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019da:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8019dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019e4:	eb 4a                	jmp    801a30 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8019e6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ec:	01 c2                	add    %eax,%edx
  8019ee:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f4:	01 c8                	add    %ecx,%eax
  8019f6:	8a 00                	mov    (%eax),%al
  8019f8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019fa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a00:	01 d0                	add    %edx,%eax
  801a02:	8a 00                	mov    (%eax),%al
  801a04:	3c 40                	cmp    $0x40,%al
  801a06:	7e 25                	jle    801a2d <str2lower+0x5c>
  801a08:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a0e:	01 d0                	add    %edx,%eax
  801a10:	8a 00                	mov    (%eax),%al
  801a12:	3c 5a                	cmp    $0x5a,%al
  801a14:	7f 17                	jg     801a2d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801a16:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a19:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1c:	01 d0                	add    %edx,%eax
  801a1e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a21:	8b 55 08             	mov    0x8(%ebp),%edx
  801a24:	01 ca                	add    %ecx,%edx
  801a26:	8a 12                	mov    (%edx),%dl
  801a28:	83 c2 20             	add    $0x20,%edx
  801a2b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801a2d:	ff 45 fc             	incl   -0x4(%ebp)
  801a30:	ff 75 0c             	pushl  0xc(%ebp)
  801a33:	e8 01 f8 ff ff       	call   801239 <strlen>
  801a38:	83 c4 04             	add    $0x4,%esp
  801a3b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a3e:	7f a6                	jg     8019e6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801a40:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801a43:	c9                   	leave  
  801a44:	c3                   	ret    

00801a45 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801a45:	55                   	push   %ebp
  801a46:	89 e5                	mov    %esp,%ebp
  801a48:	57                   	push   %edi
  801a49:	56                   	push   %esi
  801a4a:	53                   	push   %ebx
  801a4b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a51:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a54:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a57:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a5a:	8b 7d 18             	mov    0x18(%ebp),%edi
  801a5d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801a60:	cd 30                	int    $0x30
  801a62:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801a65:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801a68:	83 c4 10             	add    $0x10,%esp
  801a6b:	5b                   	pop    %ebx
  801a6c:	5e                   	pop    %esi
  801a6d:	5f                   	pop    %edi
  801a6e:	5d                   	pop    %ebp
  801a6f:	c3                   	ret    

00801a70 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801a70:	55                   	push   %ebp
  801a71:	89 e5                	mov    %esp,%ebp
  801a73:	83 ec 04             	sub    $0x4,%esp
  801a76:	8b 45 10             	mov    0x10(%ebp),%eax
  801a79:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801a7c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a7f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a83:	8b 45 08             	mov    0x8(%ebp),%eax
  801a86:	6a 00                	push   $0x0
  801a88:	51                   	push   %ecx
  801a89:	52                   	push   %edx
  801a8a:	ff 75 0c             	pushl  0xc(%ebp)
  801a8d:	50                   	push   %eax
  801a8e:	6a 00                	push   $0x0
  801a90:	e8 b0 ff ff ff       	call   801a45 <syscall>
  801a95:	83 c4 18             	add    $0x18,%esp
}
  801a98:	90                   	nop
  801a99:	c9                   	leave  
  801a9a:	c3                   	ret    

00801a9b <sys_cgetc>:

int
sys_cgetc(void)
{
  801a9b:	55                   	push   %ebp
  801a9c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801a9e:	6a 00                	push   $0x0
  801aa0:	6a 00                	push   $0x0
  801aa2:	6a 00                	push   $0x0
  801aa4:	6a 00                	push   $0x0
  801aa6:	6a 00                	push   $0x0
  801aa8:	6a 02                	push   $0x2
  801aaa:	e8 96 ff ff ff       	call   801a45 <syscall>
  801aaf:	83 c4 18             	add    $0x18,%esp
}
  801ab2:	c9                   	leave  
  801ab3:	c3                   	ret    

00801ab4 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ab4:	55                   	push   %ebp
  801ab5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 00                	push   $0x0
  801abb:	6a 00                	push   $0x0
  801abd:	6a 00                	push   $0x0
  801abf:	6a 00                	push   $0x0
  801ac1:	6a 03                	push   $0x3
  801ac3:	e8 7d ff ff ff       	call   801a45 <syscall>
  801ac8:	83 c4 18             	add    $0x18,%esp
}
  801acb:	90                   	nop
  801acc:	c9                   	leave  
  801acd:	c3                   	ret    

00801ace <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ace:	55                   	push   %ebp
  801acf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 00                	push   $0x0
  801ad7:	6a 00                	push   $0x0
  801ad9:	6a 00                	push   $0x0
  801adb:	6a 04                	push   $0x4
  801add:	e8 63 ff ff ff       	call   801a45 <syscall>
  801ae2:	83 c4 18             	add    $0x18,%esp
}
  801ae5:	90                   	nop
  801ae6:	c9                   	leave  
  801ae7:	c3                   	ret    

00801ae8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ae8:	55                   	push   %ebp
  801ae9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801aeb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aee:	8b 45 08             	mov    0x8(%ebp),%eax
  801af1:	6a 00                	push   $0x0
  801af3:	6a 00                	push   $0x0
  801af5:	6a 00                	push   $0x0
  801af7:	52                   	push   %edx
  801af8:	50                   	push   %eax
  801af9:	6a 08                	push   $0x8
  801afb:	e8 45 ff ff ff       	call   801a45 <syscall>
  801b00:	83 c4 18             	add    $0x18,%esp
}
  801b03:	c9                   	leave  
  801b04:	c3                   	ret    

00801b05 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801b05:	55                   	push   %ebp
  801b06:	89 e5                	mov    %esp,%ebp
  801b08:	56                   	push   %esi
  801b09:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801b0a:	8b 75 18             	mov    0x18(%ebp),%esi
  801b0d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b10:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b13:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b16:	8b 45 08             	mov    0x8(%ebp),%eax
  801b19:	56                   	push   %esi
  801b1a:	53                   	push   %ebx
  801b1b:	51                   	push   %ecx
  801b1c:	52                   	push   %edx
  801b1d:	50                   	push   %eax
  801b1e:	6a 09                	push   $0x9
  801b20:	e8 20 ff ff ff       	call   801a45 <syscall>
  801b25:	83 c4 18             	add    $0x18,%esp
}
  801b28:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801b2b:	5b                   	pop    %ebx
  801b2c:	5e                   	pop    %esi
  801b2d:	5d                   	pop    %ebp
  801b2e:	c3                   	ret    

00801b2f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801b2f:	55                   	push   %ebp
  801b30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	6a 00                	push   $0x0
  801b38:	6a 00                	push   $0x0
  801b3a:	ff 75 08             	pushl  0x8(%ebp)
  801b3d:	6a 0a                	push   $0xa
  801b3f:	e8 01 ff ff ff       	call   801a45 <syscall>
  801b44:	83 c4 18             	add    $0x18,%esp
}
  801b47:	c9                   	leave  
  801b48:	c3                   	ret    

00801b49 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801b49:	55                   	push   %ebp
  801b4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	6a 00                	push   $0x0
  801b52:	ff 75 0c             	pushl  0xc(%ebp)
  801b55:	ff 75 08             	pushl  0x8(%ebp)
  801b58:	6a 0b                	push   $0xb
  801b5a:	e8 e6 fe ff ff       	call   801a45 <syscall>
  801b5f:	83 c4 18             	add    $0x18,%esp
}
  801b62:	c9                   	leave  
  801b63:	c3                   	ret    

00801b64 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801b64:	55                   	push   %ebp
  801b65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801b67:	6a 00                	push   $0x0
  801b69:	6a 00                	push   $0x0
  801b6b:	6a 00                	push   $0x0
  801b6d:	6a 00                	push   $0x0
  801b6f:	6a 00                	push   $0x0
  801b71:	6a 0c                	push   $0xc
  801b73:	e8 cd fe ff ff       	call   801a45 <syscall>
  801b78:	83 c4 18             	add    $0x18,%esp
}
  801b7b:	c9                   	leave  
  801b7c:	c3                   	ret    

00801b7d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801b7d:	55                   	push   %ebp
  801b7e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801b80:	6a 00                	push   $0x0
  801b82:	6a 00                	push   $0x0
  801b84:	6a 00                	push   $0x0
  801b86:	6a 00                	push   $0x0
  801b88:	6a 00                	push   $0x0
  801b8a:	6a 0d                	push   $0xd
  801b8c:	e8 b4 fe ff ff       	call   801a45 <syscall>
  801b91:	83 c4 18             	add    $0x18,%esp
}
  801b94:	c9                   	leave  
  801b95:	c3                   	ret    

00801b96 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801b96:	55                   	push   %ebp
  801b97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801b99:	6a 00                	push   $0x0
  801b9b:	6a 00                	push   $0x0
  801b9d:	6a 00                	push   $0x0
  801b9f:	6a 00                	push   $0x0
  801ba1:	6a 00                	push   $0x0
  801ba3:	6a 0e                	push   $0xe
  801ba5:	e8 9b fe ff ff       	call   801a45 <syscall>
  801baa:	83 c4 18             	add    $0x18,%esp
}
  801bad:	c9                   	leave  
  801bae:	c3                   	ret    

00801baf <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801baf:	55                   	push   %ebp
  801bb0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801bb2:	6a 00                	push   $0x0
  801bb4:	6a 00                	push   $0x0
  801bb6:	6a 00                	push   $0x0
  801bb8:	6a 00                	push   $0x0
  801bba:	6a 00                	push   $0x0
  801bbc:	6a 0f                	push   $0xf
  801bbe:	e8 82 fe ff ff       	call   801a45 <syscall>
  801bc3:	83 c4 18             	add    $0x18,%esp
}
  801bc6:	c9                   	leave  
  801bc7:	c3                   	ret    

00801bc8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801bc8:	55                   	push   %ebp
  801bc9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801bcb:	6a 00                	push   $0x0
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	ff 75 08             	pushl  0x8(%ebp)
  801bd6:	6a 10                	push   $0x10
  801bd8:	e8 68 fe ff ff       	call   801a45 <syscall>
  801bdd:	83 c4 18             	add    $0x18,%esp
}
  801be0:	c9                   	leave  
  801be1:	c3                   	ret    

00801be2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801be2:	55                   	push   %ebp
  801be3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801be5:	6a 00                	push   $0x0
  801be7:	6a 00                	push   $0x0
  801be9:	6a 00                	push   $0x0
  801beb:	6a 00                	push   $0x0
  801bed:	6a 00                	push   $0x0
  801bef:	6a 11                	push   $0x11
  801bf1:	e8 4f fe ff ff       	call   801a45 <syscall>
  801bf6:	83 c4 18             	add    $0x18,%esp
}
  801bf9:	90                   	nop
  801bfa:	c9                   	leave  
  801bfb:	c3                   	ret    

00801bfc <sys_cputc>:

void
sys_cputc(const char c)
{
  801bfc:	55                   	push   %ebp
  801bfd:	89 e5                	mov    %esp,%ebp
  801bff:	83 ec 04             	sub    $0x4,%esp
  801c02:	8b 45 08             	mov    0x8(%ebp),%eax
  801c05:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801c08:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801c0c:	6a 00                	push   $0x0
  801c0e:	6a 00                	push   $0x0
  801c10:	6a 00                	push   $0x0
  801c12:	6a 00                	push   $0x0
  801c14:	50                   	push   %eax
  801c15:	6a 01                	push   $0x1
  801c17:	e8 29 fe ff ff       	call   801a45 <syscall>
  801c1c:	83 c4 18             	add    $0x18,%esp
}
  801c1f:	90                   	nop
  801c20:	c9                   	leave  
  801c21:	c3                   	ret    

00801c22 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801c22:	55                   	push   %ebp
  801c23:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801c25:	6a 00                	push   $0x0
  801c27:	6a 00                	push   $0x0
  801c29:	6a 00                	push   $0x0
  801c2b:	6a 00                	push   $0x0
  801c2d:	6a 00                	push   $0x0
  801c2f:	6a 14                	push   $0x14
  801c31:	e8 0f fe ff ff       	call   801a45 <syscall>
  801c36:	83 c4 18             	add    $0x18,%esp
}
  801c39:	90                   	nop
  801c3a:	c9                   	leave  
  801c3b:	c3                   	ret    

00801c3c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801c3c:	55                   	push   %ebp
  801c3d:	89 e5                	mov    %esp,%ebp
  801c3f:	83 ec 04             	sub    $0x4,%esp
  801c42:	8b 45 10             	mov    0x10(%ebp),%eax
  801c45:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801c48:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c4b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801c4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c52:	6a 00                	push   $0x0
  801c54:	51                   	push   %ecx
  801c55:	52                   	push   %edx
  801c56:	ff 75 0c             	pushl  0xc(%ebp)
  801c59:	50                   	push   %eax
  801c5a:	6a 15                	push   $0x15
  801c5c:	e8 e4 fd ff ff       	call   801a45 <syscall>
  801c61:	83 c4 18             	add    $0x18,%esp
}
  801c64:	c9                   	leave  
  801c65:	c3                   	ret    

00801c66 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801c66:	55                   	push   %ebp
  801c67:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801c69:	8b 55 10             	mov    0x10(%ebp),%edx
  801c6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c6f:	6a 00                	push   $0x0
  801c71:	6a 00                	push   $0x0
  801c73:	52                   	push   %edx
  801c74:	50                   	push   %eax
  801c75:	ff 75 08             	pushl  0x8(%ebp)
  801c78:	6a 16                	push   $0x16
  801c7a:	e8 c6 fd ff ff       	call   801a45 <syscall>
  801c7f:	83 c4 18             	add    $0x18,%esp
}
  801c82:	c9                   	leave  
  801c83:	c3                   	ret    

00801c84 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801c84:	55                   	push   %ebp
  801c85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c87:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8d:	6a 00                	push   $0x0
  801c8f:	6a 00                	push   $0x0
  801c91:	6a 00                	push   $0x0
  801c93:	52                   	push   %edx
  801c94:	50                   	push   %eax
  801c95:	6a 17                	push   $0x17
  801c97:	e8 a9 fd ff ff       	call   801a45 <syscall>
  801c9c:	83 c4 18             	add    $0x18,%esp
}
  801c9f:	c9                   	leave  
  801ca0:	c3                   	ret    

00801ca1 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ca1:	55                   	push   %ebp
  801ca2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ca4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  801caa:	6a 00                	push   $0x0
  801cac:	6a 00                	push   $0x0
  801cae:	6a 00                	push   $0x0
  801cb0:	52                   	push   %edx
  801cb1:	50                   	push   %eax
  801cb2:	6a 18                	push   $0x18
  801cb4:	e8 8c fd ff ff       	call   801a45 <syscall>
  801cb9:	83 c4 18             	add    $0x18,%esp
}
  801cbc:	c9                   	leave  
  801cbd:	c3                   	ret    

00801cbe <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801cbe:	55                   	push   %ebp
  801cbf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc4:	6a 00                	push   $0x0
  801cc6:	ff 75 14             	pushl  0x14(%ebp)
  801cc9:	ff 75 10             	pushl  0x10(%ebp)
  801ccc:	ff 75 0c             	pushl  0xc(%ebp)
  801ccf:	50                   	push   %eax
  801cd0:	6a 19                	push   $0x19
  801cd2:	e8 6e fd ff ff       	call   801a45 <syscall>
  801cd7:	83 c4 18             	add    $0x18,%esp
}
  801cda:	c9                   	leave  
  801cdb:	c3                   	ret    

00801cdc <sys_run_env>:

void sys_run_env(int32 envId)
{
  801cdc:	55                   	push   %ebp
  801cdd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce2:	6a 00                	push   $0x0
  801ce4:	6a 00                	push   $0x0
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 00                	push   $0x0
  801cea:	50                   	push   %eax
  801ceb:	6a 1a                	push   $0x1a
  801ced:	e8 53 fd ff ff       	call   801a45 <syscall>
  801cf2:	83 c4 18             	add    $0x18,%esp
}
  801cf5:	90                   	nop
  801cf6:	c9                   	leave  
  801cf7:	c3                   	ret    

00801cf8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801cf8:	55                   	push   %ebp
  801cf9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 00                	push   $0x0
  801d06:	50                   	push   %eax
  801d07:	6a 1b                	push   $0x1b
  801d09:	e8 37 fd ff ff       	call   801a45 <syscall>
  801d0e:	83 c4 18             	add    $0x18,%esp
}
  801d11:	c9                   	leave  
  801d12:	c3                   	ret    

00801d13 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801d13:	55                   	push   %ebp
  801d14:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 05                	push   $0x5
  801d22:	e8 1e fd ff ff       	call   801a45 <syscall>
  801d27:	83 c4 18             	add    $0x18,%esp
}
  801d2a:	c9                   	leave  
  801d2b:	c3                   	ret    

00801d2c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801d2c:	55                   	push   %ebp
  801d2d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801d2f:	6a 00                	push   $0x0
  801d31:	6a 00                	push   $0x0
  801d33:	6a 00                	push   $0x0
  801d35:	6a 00                	push   $0x0
  801d37:	6a 00                	push   $0x0
  801d39:	6a 06                	push   $0x6
  801d3b:	e8 05 fd ff ff       	call   801a45 <syscall>
  801d40:	83 c4 18             	add    $0x18,%esp
}
  801d43:	c9                   	leave  
  801d44:	c3                   	ret    

00801d45 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801d45:	55                   	push   %ebp
  801d46:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801d48:	6a 00                	push   $0x0
  801d4a:	6a 00                	push   $0x0
  801d4c:	6a 00                	push   $0x0
  801d4e:	6a 00                	push   $0x0
  801d50:	6a 00                	push   $0x0
  801d52:	6a 07                	push   $0x7
  801d54:	e8 ec fc ff ff       	call   801a45 <syscall>
  801d59:	83 c4 18             	add    $0x18,%esp
}
  801d5c:	c9                   	leave  
  801d5d:	c3                   	ret    

00801d5e <sys_exit_env>:


void sys_exit_env(void)
{
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801d61:	6a 00                	push   $0x0
  801d63:	6a 00                	push   $0x0
  801d65:	6a 00                	push   $0x0
  801d67:	6a 00                	push   $0x0
  801d69:	6a 00                	push   $0x0
  801d6b:	6a 1c                	push   $0x1c
  801d6d:	e8 d3 fc ff ff       	call   801a45 <syscall>
  801d72:	83 c4 18             	add    $0x18,%esp
}
  801d75:	90                   	nop
  801d76:	c9                   	leave  
  801d77:	c3                   	ret    

00801d78 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801d78:	55                   	push   %ebp
  801d79:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801d7b:	6a 00                	push   $0x0
  801d7d:	6a 00                	push   $0x0
  801d7f:	ff 75 10             	pushl  0x10(%ebp)
  801d82:	ff 75 0c             	pushl  0xc(%ebp)
  801d85:	ff 75 08             	pushl  0x8(%ebp)
  801d88:	6a 13                	push   $0x13
  801d8a:	e8 b6 fc ff ff       	call   801a45 <syscall>
  801d8f:	83 c4 18             	add    $0x18,%esp
	return ;
  801d92:	90                   	nop
}
  801d93:	c9                   	leave  
  801d94:	c3                   	ret    

00801d95 <sys_rcr2>:
uint32 sys_rcr2()
{
  801d95:	55                   	push   %ebp
  801d96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801d98:	6a 00                	push   $0x0
  801d9a:	6a 00                	push   $0x0
  801d9c:	6a 00                	push   $0x0
  801d9e:	6a 00                	push   $0x0
  801da0:	6a 00                	push   $0x0
  801da2:	6a 1e                	push   $0x1e
  801da4:	e8 9c fc ff ff       	call   801a45 <syscall>
  801da9:	83 c4 18             	add    $0x18,%esp
}
  801dac:	c9                   	leave  
  801dad:	c3                   	ret    

00801dae <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801dae:	55                   	push   %ebp
  801daf:	89 e5                	mov    %esp,%ebp
  801db1:	83 ec 04             	sub    $0x4,%esp
  801db4:	8b 45 08             	mov    0x8(%ebp),%eax
  801db7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801dba:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801dbe:	6a 00                	push   $0x0
  801dc0:	6a 00                	push   $0x0
  801dc2:	6a 00                	push   $0x0
  801dc4:	6a 00                	push   $0x0
  801dc6:	50                   	push   %eax
  801dc7:	6a 1f                	push   $0x1f
  801dc9:	e8 77 fc ff ff       	call   801a45 <syscall>
  801dce:	83 c4 18             	add    $0x18,%esp
	return ;
  801dd1:	90                   	nop
}
  801dd2:	c9                   	leave  
  801dd3:	c3                   	ret    

00801dd4 <rsttst>:
void rsttst()
{
  801dd4:	55                   	push   %ebp
  801dd5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 21                	push   $0x21
  801de3:	e8 5d fc ff ff       	call   801a45 <syscall>
  801de8:	83 c4 18             	add    $0x18,%esp
	return ;
  801deb:	90                   	nop
}
  801dec:	c9                   	leave  
  801ded:	c3                   	ret    

00801dee <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801dee:	55                   	push   %ebp
  801def:	89 e5                	mov    %esp,%ebp
  801df1:	83 ec 04             	sub    $0x4,%esp
  801df4:	8b 45 14             	mov    0x14(%ebp),%eax
  801df7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801dfa:	8b 55 18             	mov    0x18(%ebp),%edx
  801dfd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e01:	52                   	push   %edx
  801e02:	50                   	push   %eax
  801e03:	ff 75 10             	pushl  0x10(%ebp)
  801e06:	ff 75 0c             	pushl  0xc(%ebp)
  801e09:	ff 75 08             	pushl  0x8(%ebp)
  801e0c:	6a 20                	push   $0x20
  801e0e:	e8 32 fc ff ff       	call   801a45 <syscall>
  801e13:	83 c4 18             	add    $0x18,%esp
	return ;
  801e16:	90                   	nop
}
  801e17:	c9                   	leave  
  801e18:	c3                   	ret    

00801e19 <chktst>:
void chktst(uint32 n)
{
  801e19:	55                   	push   %ebp
  801e1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801e1c:	6a 00                	push   $0x0
  801e1e:	6a 00                	push   $0x0
  801e20:	6a 00                	push   $0x0
  801e22:	6a 00                	push   $0x0
  801e24:	ff 75 08             	pushl  0x8(%ebp)
  801e27:	6a 22                	push   $0x22
  801e29:	e8 17 fc ff ff       	call   801a45 <syscall>
  801e2e:	83 c4 18             	add    $0x18,%esp
	return ;
  801e31:	90                   	nop
}
  801e32:	c9                   	leave  
  801e33:	c3                   	ret    

00801e34 <inctst>:

void inctst()
{
  801e34:	55                   	push   %ebp
  801e35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801e37:	6a 00                	push   $0x0
  801e39:	6a 00                	push   $0x0
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 00                	push   $0x0
  801e3f:	6a 00                	push   $0x0
  801e41:	6a 23                	push   $0x23
  801e43:	e8 fd fb ff ff       	call   801a45 <syscall>
  801e48:	83 c4 18             	add    $0x18,%esp
	return ;
  801e4b:	90                   	nop
}
  801e4c:	c9                   	leave  
  801e4d:	c3                   	ret    

00801e4e <gettst>:
uint32 gettst()
{
  801e4e:	55                   	push   %ebp
  801e4f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801e51:	6a 00                	push   $0x0
  801e53:	6a 00                	push   $0x0
  801e55:	6a 00                	push   $0x0
  801e57:	6a 00                	push   $0x0
  801e59:	6a 00                	push   $0x0
  801e5b:	6a 24                	push   $0x24
  801e5d:	e8 e3 fb ff ff       	call   801a45 <syscall>
  801e62:	83 c4 18             	add    $0x18,%esp
}
  801e65:	c9                   	leave  
  801e66:	c3                   	ret    

00801e67 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801e67:	55                   	push   %ebp
  801e68:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	6a 00                	push   $0x0
  801e72:	6a 00                	push   $0x0
  801e74:	6a 25                	push   $0x25
  801e76:	e8 ca fb ff ff       	call   801a45 <syscall>
  801e7b:	83 c4 18             	add    $0x18,%esp
  801e7e:	a3 88 b0 81 00       	mov    %eax,0x81b088
	return uheapPlaceStrategy ;
  801e83:	a1 88 b0 81 00       	mov    0x81b088,%eax
}
  801e88:	c9                   	leave  
  801e89:	c3                   	ret    

00801e8a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801e8a:	55                   	push   %ebp
  801e8b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e90:	a3 88 b0 81 00       	mov    %eax,0x81b088
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801e95:	6a 00                	push   $0x0
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	ff 75 08             	pushl  0x8(%ebp)
  801ea0:	6a 26                	push   $0x26
  801ea2:	e8 9e fb ff ff       	call   801a45 <syscall>
  801ea7:	83 c4 18             	add    $0x18,%esp
	return ;
  801eaa:	90                   	nop
}
  801eab:	c9                   	leave  
  801eac:	c3                   	ret    

00801ead <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801ead:	55                   	push   %ebp
  801eae:	89 e5                	mov    %esp,%ebp
  801eb0:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801eb1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801eb4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801eb7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eba:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebd:	6a 00                	push   $0x0
  801ebf:	53                   	push   %ebx
  801ec0:	51                   	push   %ecx
  801ec1:	52                   	push   %edx
  801ec2:	50                   	push   %eax
  801ec3:	6a 27                	push   $0x27
  801ec5:	e8 7b fb ff ff       	call   801a45 <syscall>
  801eca:	83 c4 18             	add    $0x18,%esp
}
  801ecd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ed0:	c9                   	leave  
  801ed1:	c3                   	ret    

00801ed2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801ed2:	55                   	push   %ebp
  801ed3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801ed5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	52                   	push   %edx
  801ee2:	50                   	push   %eax
  801ee3:	6a 28                	push   $0x28
  801ee5:	e8 5b fb ff ff       	call   801a45 <syscall>
  801eea:	83 c4 18             	add    $0x18,%esp
}
  801eed:	c9                   	leave  
  801eee:	c3                   	ret    

00801eef <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801eef:	55                   	push   %ebp
  801ef0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ef2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ef5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  801efb:	6a 00                	push   $0x0
  801efd:	51                   	push   %ecx
  801efe:	ff 75 10             	pushl  0x10(%ebp)
  801f01:	52                   	push   %edx
  801f02:	50                   	push   %eax
  801f03:	6a 29                	push   $0x29
  801f05:	e8 3b fb ff ff       	call   801a45 <syscall>
  801f0a:	83 c4 18             	add    $0x18,%esp
}
  801f0d:	c9                   	leave  
  801f0e:	c3                   	ret    

00801f0f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801f0f:	55                   	push   %ebp
  801f10:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801f12:	6a 00                	push   $0x0
  801f14:	6a 00                	push   $0x0
  801f16:	ff 75 10             	pushl  0x10(%ebp)
  801f19:	ff 75 0c             	pushl  0xc(%ebp)
  801f1c:	ff 75 08             	pushl  0x8(%ebp)
  801f1f:	6a 12                	push   $0x12
  801f21:	e8 1f fb ff ff       	call   801a45 <syscall>
  801f26:	83 c4 18             	add    $0x18,%esp
	return ;
  801f29:	90                   	nop
}
  801f2a:	c9                   	leave  
  801f2b:	c3                   	ret    

00801f2c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801f2c:	55                   	push   %ebp
  801f2d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801f2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f32:	8b 45 08             	mov    0x8(%ebp),%eax
  801f35:	6a 00                	push   $0x0
  801f37:	6a 00                	push   $0x0
  801f39:	6a 00                	push   $0x0
  801f3b:	52                   	push   %edx
  801f3c:	50                   	push   %eax
  801f3d:	6a 2a                	push   $0x2a
  801f3f:	e8 01 fb ff ff       	call   801a45 <syscall>
  801f44:	83 c4 18             	add    $0x18,%esp
	return;
  801f47:	90                   	nop
}
  801f48:	c9                   	leave  
  801f49:	c3                   	ret    

00801f4a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801f4a:	55                   	push   %ebp
  801f4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 00                	push   $0x0
  801f53:	6a 00                	push   $0x0
  801f55:	6a 00                	push   $0x0
  801f57:	6a 2b                	push   $0x2b
  801f59:	e8 e7 fa ff ff       	call   801a45 <syscall>
  801f5e:	83 c4 18             	add    $0x18,%esp
}
  801f61:	c9                   	leave  
  801f62:	c3                   	ret    

00801f63 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801f63:	55                   	push   %ebp
  801f64:	89 e5                	mov    %esp,%ebp
  801f66:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801f69:	83 ec 04             	sub    $0x4,%esp
  801f6c:	68 68 2d 80 00       	push   $0x802d68
  801f71:	68 0a 01 00 00       	push   $0x10a
  801f76:	68 78 2d 80 00       	push   $0x802d78
  801f7b:	e8 12 e9 ff ff       	call   800892 <_panic>

00801f80 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801f80:	55                   	push   %ebp
  801f81:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801f83:	6a 00                	push   $0x0
  801f85:	6a 00                	push   $0x0
  801f87:	6a 00                	push   $0x0
  801f89:	ff 75 0c             	pushl  0xc(%ebp)
  801f8c:	ff 75 08             	pushl  0x8(%ebp)
  801f8f:	6a 33                	push   $0x33
  801f91:	e8 af fa ff ff       	call   801a45 <syscall>
  801f96:	83 c4 18             	add    $0x18,%esp
	return;
  801f99:	90                   	nop
}
  801f9a:	c9                   	leave  
  801f9b:	c3                   	ret    

00801f9c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801f9c:	55                   	push   %ebp
  801f9d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	ff 75 0c             	pushl  0xc(%ebp)
  801fa8:	ff 75 08             	pushl  0x8(%ebp)
  801fab:	6a 34                	push   $0x34
  801fad:	e8 93 fa ff ff       	call   801a45 <syscall>
  801fb2:	83 c4 18             	add    $0x18,%esp
	return ;
  801fb5:	90                   	nop
}
  801fb6:	c9                   	leave  
  801fb7:	c3                   	ret    

00801fb8 <__udivdi3>:
  801fb8:	55                   	push   %ebp
  801fb9:	57                   	push   %edi
  801fba:	56                   	push   %esi
  801fbb:	53                   	push   %ebx
  801fbc:	83 ec 1c             	sub    $0x1c,%esp
  801fbf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801fc3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801fc7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801fcb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801fcf:	89 ca                	mov    %ecx,%edx
  801fd1:	89 f8                	mov    %edi,%eax
  801fd3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801fd7:	85 f6                	test   %esi,%esi
  801fd9:	75 2d                	jne    802008 <__udivdi3+0x50>
  801fdb:	39 cf                	cmp    %ecx,%edi
  801fdd:	77 65                	ja     802044 <__udivdi3+0x8c>
  801fdf:	89 fd                	mov    %edi,%ebp
  801fe1:	85 ff                	test   %edi,%edi
  801fe3:	75 0b                	jne    801ff0 <__udivdi3+0x38>
  801fe5:	b8 01 00 00 00       	mov    $0x1,%eax
  801fea:	31 d2                	xor    %edx,%edx
  801fec:	f7 f7                	div    %edi
  801fee:	89 c5                	mov    %eax,%ebp
  801ff0:	31 d2                	xor    %edx,%edx
  801ff2:	89 c8                	mov    %ecx,%eax
  801ff4:	f7 f5                	div    %ebp
  801ff6:	89 c1                	mov    %eax,%ecx
  801ff8:	89 d8                	mov    %ebx,%eax
  801ffa:	f7 f5                	div    %ebp
  801ffc:	89 cf                	mov    %ecx,%edi
  801ffe:	89 fa                	mov    %edi,%edx
  802000:	83 c4 1c             	add    $0x1c,%esp
  802003:	5b                   	pop    %ebx
  802004:	5e                   	pop    %esi
  802005:	5f                   	pop    %edi
  802006:	5d                   	pop    %ebp
  802007:	c3                   	ret    
  802008:	39 ce                	cmp    %ecx,%esi
  80200a:	77 28                	ja     802034 <__udivdi3+0x7c>
  80200c:	0f bd fe             	bsr    %esi,%edi
  80200f:	83 f7 1f             	xor    $0x1f,%edi
  802012:	75 40                	jne    802054 <__udivdi3+0x9c>
  802014:	39 ce                	cmp    %ecx,%esi
  802016:	72 0a                	jb     802022 <__udivdi3+0x6a>
  802018:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80201c:	0f 87 9e 00 00 00    	ja     8020c0 <__udivdi3+0x108>
  802022:	b8 01 00 00 00       	mov    $0x1,%eax
  802027:	89 fa                	mov    %edi,%edx
  802029:	83 c4 1c             	add    $0x1c,%esp
  80202c:	5b                   	pop    %ebx
  80202d:	5e                   	pop    %esi
  80202e:	5f                   	pop    %edi
  80202f:	5d                   	pop    %ebp
  802030:	c3                   	ret    
  802031:	8d 76 00             	lea    0x0(%esi),%esi
  802034:	31 ff                	xor    %edi,%edi
  802036:	31 c0                	xor    %eax,%eax
  802038:	89 fa                	mov    %edi,%edx
  80203a:	83 c4 1c             	add    $0x1c,%esp
  80203d:	5b                   	pop    %ebx
  80203e:	5e                   	pop    %esi
  80203f:	5f                   	pop    %edi
  802040:	5d                   	pop    %ebp
  802041:	c3                   	ret    
  802042:	66 90                	xchg   %ax,%ax
  802044:	89 d8                	mov    %ebx,%eax
  802046:	f7 f7                	div    %edi
  802048:	31 ff                	xor    %edi,%edi
  80204a:	89 fa                	mov    %edi,%edx
  80204c:	83 c4 1c             	add    $0x1c,%esp
  80204f:	5b                   	pop    %ebx
  802050:	5e                   	pop    %esi
  802051:	5f                   	pop    %edi
  802052:	5d                   	pop    %ebp
  802053:	c3                   	ret    
  802054:	bd 20 00 00 00       	mov    $0x20,%ebp
  802059:	89 eb                	mov    %ebp,%ebx
  80205b:	29 fb                	sub    %edi,%ebx
  80205d:	89 f9                	mov    %edi,%ecx
  80205f:	d3 e6                	shl    %cl,%esi
  802061:	89 c5                	mov    %eax,%ebp
  802063:	88 d9                	mov    %bl,%cl
  802065:	d3 ed                	shr    %cl,%ebp
  802067:	89 e9                	mov    %ebp,%ecx
  802069:	09 f1                	or     %esi,%ecx
  80206b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80206f:	89 f9                	mov    %edi,%ecx
  802071:	d3 e0                	shl    %cl,%eax
  802073:	89 c5                	mov    %eax,%ebp
  802075:	89 d6                	mov    %edx,%esi
  802077:	88 d9                	mov    %bl,%cl
  802079:	d3 ee                	shr    %cl,%esi
  80207b:	89 f9                	mov    %edi,%ecx
  80207d:	d3 e2                	shl    %cl,%edx
  80207f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802083:	88 d9                	mov    %bl,%cl
  802085:	d3 e8                	shr    %cl,%eax
  802087:	09 c2                	or     %eax,%edx
  802089:	89 d0                	mov    %edx,%eax
  80208b:	89 f2                	mov    %esi,%edx
  80208d:	f7 74 24 0c          	divl   0xc(%esp)
  802091:	89 d6                	mov    %edx,%esi
  802093:	89 c3                	mov    %eax,%ebx
  802095:	f7 e5                	mul    %ebp
  802097:	39 d6                	cmp    %edx,%esi
  802099:	72 19                	jb     8020b4 <__udivdi3+0xfc>
  80209b:	74 0b                	je     8020a8 <__udivdi3+0xf0>
  80209d:	89 d8                	mov    %ebx,%eax
  80209f:	31 ff                	xor    %edi,%edi
  8020a1:	e9 58 ff ff ff       	jmp    801ffe <__udivdi3+0x46>
  8020a6:	66 90                	xchg   %ax,%ax
  8020a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8020ac:	89 f9                	mov    %edi,%ecx
  8020ae:	d3 e2                	shl    %cl,%edx
  8020b0:	39 c2                	cmp    %eax,%edx
  8020b2:	73 e9                	jae    80209d <__udivdi3+0xe5>
  8020b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8020b7:	31 ff                	xor    %edi,%edi
  8020b9:	e9 40 ff ff ff       	jmp    801ffe <__udivdi3+0x46>
  8020be:	66 90                	xchg   %ax,%ax
  8020c0:	31 c0                	xor    %eax,%eax
  8020c2:	e9 37 ff ff ff       	jmp    801ffe <__udivdi3+0x46>
  8020c7:	90                   	nop

008020c8 <__umoddi3>:
  8020c8:	55                   	push   %ebp
  8020c9:	57                   	push   %edi
  8020ca:	56                   	push   %esi
  8020cb:	53                   	push   %ebx
  8020cc:	83 ec 1c             	sub    $0x1c,%esp
  8020cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8020d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8020d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8020df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8020e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8020e7:	89 f3                	mov    %esi,%ebx
  8020e9:	89 fa                	mov    %edi,%edx
  8020eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8020ef:	89 34 24             	mov    %esi,(%esp)
  8020f2:	85 c0                	test   %eax,%eax
  8020f4:	75 1a                	jne    802110 <__umoddi3+0x48>
  8020f6:	39 f7                	cmp    %esi,%edi
  8020f8:	0f 86 a2 00 00 00    	jbe    8021a0 <__umoddi3+0xd8>
  8020fe:	89 c8                	mov    %ecx,%eax
  802100:	89 f2                	mov    %esi,%edx
  802102:	f7 f7                	div    %edi
  802104:	89 d0                	mov    %edx,%eax
  802106:	31 d2                	xor    %edx,%edx
  802108:	83 c4 1c             	add    $0x1c,%esp
  80210b:	5b                   	pop    %ebx
  80210c:	5e                   	pop    %esi
  80210d:	5f                   	pop    %edi
  80210e:	5d                   	pop    %ebp
  80210f:	c3                   	ret    
  802110:	39 f0                	cmp    %esi,%eax
  802112:	0f 87 ac 00 00 00    	ja     8021c4 <__umoddi3+0xfc>
  802118:	0f bd e8             	bsr    %eax,%ebp
  80211b:	83 f5 1f             	xor    $0x1f,%ebp
  80211e:	0f 84 ac 00 00 00    	je     8021d0 <__umoddi3+0x108>
  802124:	bf 20 00 00 00       	mov    $0x20,%edi
  802129:	29 ef                	sub    %ebp,%edi
  80212b:	89 fe                	mov    %edi,%esi
  80212d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802131:	89 e9                	mov    %ebp,%ecx
  802133:	d3 e0                	shl    %cl,%eax
  802135:	89 d7                	mov    %edx,%edi
  802137:	89 f1                	mov    %esi,%ecx
  802139:	d3 ef                	shr    %cl,%edi
  80213b:	09 c7                	or     %eax,%edi
  80213d:	89 e9                	mov    %ebp,%ecx
  80213f:	d3 e2                	shl    %cl,%edx
  802141:	89 14 24             	mov    %edx,(%esp)
  802144:	89 d8                	mov    %ebx,%eax
  802146:	d3 e0                	shl    %cl,%eax
  802148:	89 c2                	mov    %eax,%edx
  80214a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80214e:	d3 e0                	shl    %cl,%eax
  802150:	89 44 24 04          	mov    %eax,0x4(%esp)
  802154:	8b 44 24 08          	mov    0x8(%esp),%eax
  802158:	89 f1                	mov    %esi,%ecx
  80215a:	d3 e8                	shr    %cl,%eax
  80215c:	09 d0                	or     %edx,%eax
  80215e:	d3 eb                	shr    %cl,%ebx
  802160:	89 da                	mov    %ebx,%edx
  802162:	f7 f7                	div    %edi
  802164:	89 d3                	mov    %edx,%ebx
  802166:	f7 24 24             	mull   (%esp)
  802169:	89 c6                	mov    %eax,%esi
  80216b:	89 d1                	mov    %edx,%ecx
  80216d:	39 d3                	cmp    %edx,%ebx
  80216f:	0f 82 87 00 00 00    	jb     8021fc <__umoddi3+0x134>
  802175:	0f 84 91 00 00 00    	je     80220c <__umoddi3+0x144>
  80217b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80217f:	29 f2                	sub    %esi,%edx
  802181:	19 cb                	sbb    %ecx,%ebx
  802183:	89 d8                	mov    %ebx,%eax
  802185:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802189:	d3 e0                	shl    %cl,%eax
  80218b:	89 e9                	mov    %ebp,%ecx
  80218d:	d3 ea                	shr    %cl,%edx
  80218f:	09 d0                	or     %edx,%eax
  802191:	89 e9                	mov    %ebp,%ecx
  802193:	d3 eb                	shr    %cl,%ebx
  802195:	89 da                	mov    %ebx,%edx
  802197:	83 c4 1c             	add    $0x1c,%esp
  80219a:	5b                   	pop    %ebx
  80219b:	5e                   	pop    %esi
  80219c:	5f                   	pop    %edi
  80219d:	5d                   	pop    %ebp
  80219e:	c3                   	ret    
  80219f:	90                   	nop
  8021a0:	89 fd                	mov    %edi,%ebp
  8021a2:	85 ff                	test   %edi,%edi
  8021a4:	75 0b                	jne    8021b1 <__umoddi3+0xe9>
  8021a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8021ab:	31 d2                	xor    %edx,%edx
  8021ad:	f7 f7                	div    %edi
  8021af:	89 c5                	mov    %eax,%ebp
  8021b1:	89 f0                	mov    %esi,%eax
  8021b3:	31 d2                	xor    %edx,%edx
  8021b5:	f7 f5                	div    %ebp
  8021b7:	89 c8                	mov    %ecx,%eax
  8021b9:	f7 f5                	div    %ebp
  8021bb:	89 d0                	mov    %edx,%eax
  8021bd:	e9 44 ff ff ff       	jmp    802106 <__umoddi3+0x3e>
  8021c2:	66 90                	xchg   %ax,%ax
  8021c4:	89 c8                	mov    %ecx,%eax
  8021c6:	89 f2                	mov    %esi,%edx
  8021c8:	83 c4 1c             	add    $0x1c,%esp
  8021cb:	5b                   	pop    %ebx
  8021cc:	5e                   	pop    %esi
  8021cd:	5f                   	pop    %edi
  8021ce:	5d                   	pop    %ebp
  8021cf:	c3                   	ret    
  8021d0:	3b 04 24             	cmp    (%esp),%eax
  8021d3:	72 06                	jb     8021db <__umoddi3+0x113>
  8021d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8021d9:	77 0f                	ja     8021ea <__umoddi3+0x122>
  8021db:	89 f2                	mov    %esi,%edx
  8021dd:	29 f9                	sub    %edi,%ecx
  8021df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8021e3:	89 14 24             	mov    %edx,(%esp)
  8021e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8021ee:	8b 14 24             	mov    (%esp),%edx
  8021f1:	83 c4 1c             	add    $0x1c,%esp
  8021f4:	5b                   	pop    %ebx
  8021f5:	5e                   	pop    %esi
  8021f6:	5f                   	pop    %edi
  8021f7:	5d                   	pop    %ebp
  8021f8:	c3                   	ret    
  8021f9:	8d 76 00             	lea    0x0(%esi),%esi
  8021fc:	2b 04 24             	sub    (%esp),%eax
  8021ff:	19 fa                	sbb    %edi,%edx
  802201:	89 d1                	mov    %edx,%ecx
  802203:	89 c6                	mov    %eax,%esi
  802205:	e9 71 ff ff ff       	jmp    80217b <__umoddi3+0xb3>
  80220a:	66 90                	xchg   %ax,%ax
  80220c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802210:	72 ea                	jb     8021fc <__umoddi3+0x134>
  802212:	89 d9                	mov    %ebx,%ecx
  802214:	e9 62 ff ff ff       	jmp    80217b <__umoddi3+0xb3>
