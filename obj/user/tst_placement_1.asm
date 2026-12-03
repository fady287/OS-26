
obj/user/tst_placement_1:     file format elf32-i386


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
  800031:	e8 94 03 00 00       	call   8003ca <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
uint8 __tmpArr__[PAGE_SIZE * 6] = {0};
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 74 00 00 01    	sub    $0x1000074,%esp
	printStats = 0;
  800042:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800049:	00 00 00 

	int freePages = sys_calculate_free_frames();
  80004c:	e8 c8 18 00 00       	call   801919 <sys_calculate_free_frames>
  800051:	89 45 ec             	mov    %eax,-0x14(%ebp)
	//	panic("envID = %d\n",envID);
	char arr[PAGE_SIZE*1024*4];

	uint32 actual_active_list[17] ;
	{
		actual_active_list[0] = 0xedbfd000;
  800054:	c7 85 90 ff ff fe 00 	movl   $0xedbfd000,-0x1000070(%ebp)
  80005b:	d0 bf ed 
		actual_active_list[1] = 0xeebfd000;
  80005e:	c7 85 94 ff ff fe 00 	movl   $0xeebfd000,-0x100006c(%ebp)
  800065:	d0 bf ee 
		actual_active_list[2] = 0x809000;
  800068:	c7 85 98 ff ff fe 00 	movl   $0x809000,-0x1000068(%ebp)
  80006f:	90 80 00 
		actual_active_list[3] = 0x808000;
  800072:	c7 85 9c ff ff fe 00 	movl   $0x808000,-0x1000064(%ebp)
  800079:	80 80 00 
		actual_active_list[4] = 0x807000;
  80007c:	c7 85 a0 ff ff fe 00 	movl   $0x807000,-0x1000060(%ebp)
  800083:	70 80 00 
		actual_active_list[5] = 0x806000;
  800086:	c7 85 a4 ff ff fe 00 	movl   $0x806000,-0x100005c(%ebp)
  80008d:	60 80 00 
		actual_active_list[6] = 0x805000;
  800090:	c7 85 a8 ff ff fe 00 	movl   $0x805000,-0x1000058(%ebp)
  800097:	50 80 00 
		actual_active_list[7] = 0x804000;
  80009a:	c7 85 ac ff ff fe 00 	movl   $0x804000,-0x1000054(%ebp)
  8000a1:	40 80 00 
		actual_active_list[8] = 0x803000;
  8000a4:	c7 85 b0 ff ff fe 00 	movl   $0x803000,-0x1000050(%ebp)
  8000ab:	30 80 00 
		actual_active_list[9] = 0x802000;
  8000ae:	c7 85 b4 ff ff fe 00 	movl   $0x802000,-0x100004c(%ebp)
  8000b5:	20 80 00 
		actual_active_list[10] = 0x801000;
  8000b8:	c7 85 b8 ff ff fe 00 	movl   $0x801000,-0x1000048(%ebp)
  8000bf:	10 80 00 
		actual_active_list[11] = 0x800000;
  8000c2:	c7 85 bc ff ff fe 00 	movl   $0x800000,-0x1000044(%ebp)
  8000c9:	00 80 00 
	}
	uint32 actual_second_list[2] = {};
  8000cc:	c7 85 88 ff ff fe 00 	movl   $0x0,-0x1000078(%ebp)
  8000d3:	00 00 00 
  8000d6:	c7 85 8c ff ff fe 00 	movl   $0x0,-0x1000074(%ebp)
  8000dd:	00 00 00 

	("STEP 0: checking Initial LRU lists entries ...\n");
	{
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 12, 0);
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 0c                	push   $0xc
  8000e4:	8d 85 88 ff ff fe    	lea    -0x1000078(%ebp),%eax
  8000ea:	50                   	push   %eax
  8000eb:	8d 85 90 ff ff fe    	lea    -0x1000070(%ebp),%eax
  8000f1:	50                   	push   %eax
  8000f2:	e8 6b 1b 00 00       	call   801c62 <sys_check_LRU_lists>
  8000f7:	83 c4 10             	add    $0x10,%esp
  8000fa:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if(check == 0)
  8000fd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800101:	75 14                	jne    800117 <_main+0xdf>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800103:	83 ec 04             	sub    $0x4,%esp
  800106:	68 e0 1f 80 00       	push   $0x801fe0
  80010b:	6a 29                	push   $0x29
  80010d:	68 62 20 80 00       	push   $0x802062
  800112:	e8 30 05 00 00       	call   800647 <_panic>
	}

	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800117:	e8 48 18 00 00       	call   801964 <sys_pf_calculate_allocated_pages>
  80011c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int i=0;
  80011f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for(;i<=PAGE_SIZE;i++)
  800126:	eb 11                	jmp    800139 <_main+0x101>
	{
		arr[i] = 'A';
  800128:	8d 95 d4 ff ff fe    	lea    -0x100002c(%ebp),%edx
  80012e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800131:	01 d0                	add    %edx,%eax
  800133:	c6 00 41             	movb   $0x41,(%eax)
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
	}

	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
	int i=0;
	for(;i<=PAGE_SIZE;i++)
  800136:	ff 45 f4             	incl   -0xc(%ebp)
  800139:	81 7d f4 00 10 00 00 	cmpl   $0x1000,-0xc(%ebp)
  800140:	7e e6                	jle    800128 <_main+0xf0>
	{
		arr[i] = 'A';
	}
//	panic("1. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024;
  800142:	c7 45 f4 00 00 40 00 	movl   $0x400000,-0xc(%ebp)
	for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  800149:	eb 11                	jmp    80015c <_main+0x124>
	{
		arr[i] = 'A';
  80014b:	8d 95 d4 ff ff fe    	lea    -0x100002c(%ebp),%edx
  800151:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800154:	01 d0                	add    %edx,%eax
  800156:	c6 00 41             	movb   $0x41,(%eax)
		arr[i] = 'A';
	}
//	panic("1. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024;
	for(;i<=(PAGE_SIZE*1024 + PAGE_SIZE);i++)
  800159:	ff 45 f4             	incl   -0xc(%ebp)
  80015c:	81 7d f4 00 10 40 00 	cmpl   $0x401000,-0xc(%ebp)
  800163:	7e e6                	jle    80014b <_main+0x113>
	{
		arr[i] = 'A';
	}
	//panic("2. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024*2;
  800165:	c7 45 f4 00 00 80 00 	movl   $0x800000,-0xc(%ebp)
	for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  80016c:	eb 11                	jmp    80017f <_main+0x147>
	{
		arr[i] = 'A';
  80016e:	8d 95 d4 ff ff fe    	lea    -0x100002c(%ebp),%edx
  800174:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800177:	01 d0                	add    %edx,%eax
  800179:	c6 00 41             	movb   $0x41,(%eax)
		arr[i] = 'A';
	}
	//panic("2. free frames = %d\n", sys_calculate_free_frames());

	i=PAGE_SIZE*1024*2;
	for(;i<=(PAGE_SIZE*1024*2 + PAGE_SIZE);i++)
  80017c:	ff 45 f4             	incl   -0xc(%ebp)
  80017f:	81 7d f4 00 10 80 00 	cmpl   $0x801000,-0xc(%ebp)
  800186:	7e e6                	jle    80016e <_main+0x136>
		arr[i] = 'A';
	}
	//panic("3. free frames = %d\n", sys_calculate_free_frames());


	bool is_correct = 1;
  800188:	c7 45 e0 01 00 00 00 	movl   $0x1,-0x20(%ebp)
	uint32 expected, actual ;
	cprintf_colored(TEXT_light_cyan, "%~STEP A: checking PLACEMENT fault handling ... \n");
  80018f:	83 ec 08             	sub    $0x8,%esp
  800192:	68 7c 20 80 00       	push   $0x80207c
  800197:	6a 0b                	push   $0xb
  800199:	e8 a4 07 00 00       	call   800942 <cprintf_colored>
  80019e:	83 c4 10             	add    $0x10,%esp
	{
		if( arr[0] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n");}
  8001a1:	8a 85 d4 ff ff fe    	mov    -0x100002c(%ebp),%al
  8001a7:	3c 41                	cmp    $0x41,%al
  8001a9:	74 1b                	je     8001c6 <_main+0x18e>
  8001ab:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001b2:	83 ec 04             	sub    $0x4,%esp
  8001b5:	68 b0 20 80 00       	push   $0x8020b0
  8001ba:	6a 47                	push   $0x47
  8001bc:	68 62 20 80 00       	push   $0x802062
  8001c1:	e8 81 04 00 00       	call   800647 <_panic>
		if( arr[PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n");}
  8001c6:	8a 85 d4 0f 00 ff    	mov    -0xfff02c(%ebp),%al
  8001cc:	3c 41                	cmp    $0x41,%al
  8001ce:	74 1b                	je     8001eb <_main+0x1b3>
  8001d0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001d7:	83 ec 04             	sub    $0x4,%esp
  8001da:	68 b0 20 80 00       	push   $0x8020b0
  8001df:	6a 48                	push   $0x48
  8001e1:	68 62 20 80 00       	push   $0x802062
  8001e6:	e8 5c 04 00 00       	call   800647 <_panic>

		if( arr[PAGE_SIZE*1024] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  8001eb:	8a 85 d4 ff 3f ff    	mov    -0xc0002c(%ebp),%al
  8001f1:	3c 41                	cmp    $0x41,%al
  8001f3:	74 1b                	je     800210 <_main+0x1d8>
  8001f5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001fc:	83 ec 04             	sub    $0x4,%esp
  8001ff:	68 b0 20 80 00       	push   $0x8020b0
  800204:	6a 4a                	push   $0x4a
  800206:	68 62 20 80 00       	push   $0x802062
  80020b:	e8 37 04 00 00       	call   800647 <_panic>
		if( arr[PAGE_SIZE*1025] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800210:	8a 85 d4 0f 40 ff    	mov    -0xbff02c(%ebp),%al
  800216:	3c 41                	cmp    $0x41,%al
  800218:	74 1b                	je     800235 <_main+0x1fd>
  80021a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800221:	83 ec 04             	sub    $0x4,%esp
  800224:	68 b0 20 80 00       	push   $0x8020b0
  800229:	6a 4b                	push   $0x4b
  80022b:	68 62 20 80 00       	push   $0x802062
  800230:	e8 12 04 00 00       	call   800647 <_panic>

		if( arr[PAGE_SIZE*1024*2] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800235:	8a 85 d4 ff 7f ff    	mov    -0x80002c(%ebp),%al
  80023b:	3c 41                	cmp    $0x41,%al
  80023d:	74 1b                	je     80025a <_main+0x222>
  80023f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800246:	83 ec 04             	sub    $0x4,%esp
  800249:	68 b0 20 80 00       	push   $0x8020b0
  80024e:	6a 4d                	push   $0x4d
  800250:	68 62 20 80 00       	push   $0x802062
  800255:	e8 ed 03 00 00       	call   800647 <_panic>
		if( arr[PAGE_SIZE*1024*2 + PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  80025a:	8a 85 d4 0f 80 ff    	mov    -0x7ff02c(%ebp),%al
  800260:	3c 41                	cmp    $0x41,%al
  800262:	74 1b                	je     80027f <_main+0x247>
  800264:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80026b:	83 ec 04             	sub    $0x4,%esp
  80026e:	68 b0 20 80 00       	push   $0x8020b0
  800273:	6a 4e                	push   $0x4e
  800275:	68 62 20 80 00       	push   $0x802062
  80027a:	e8 c8 03 00 00       	call   800647 <_panic>

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("new stack pages should NOT written to Page File until it's replaced\n"); }
  80027f:	e8 e0 16 00 00       	call   801964 <sys_pf_calculate_allocated_pages>
  800284:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800287:	74 1b                	je     8002a4 <_main+0x26c>
  800289:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800290:	83 ec 04             	sub    $0x4,%esp
  800293:	68 d0 20 80 00       	push   $0x8020d0
  800298:	6a 50                	push   $0x50
  80029a:	68 62 20 80 00       	push   $0x802062
  80029f:	e8 a3 03 00 00       	call   800647 <_panic>

		expected = 6 /*pages*/ + 3 /*tables*/ - 2 /*table + page due to a fault in the 1st call of sys_calculate_free_frames*/;
  8002a4:	c7 45 dc 07 00 00 00 	movl   $0x7,-0x24(%ebp)
		actual = (freePages - sys_calculate_free_frames()) ;
  8002ab:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8002ae:	e8 66 16 00 00       	call   801919 <sys_calculate_free_frames>
  8002b3:	29 c3                	sub    %eax,%ebx
  8002b5:	89 d8                	mov    %ebx,%eax
  8002b7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		//actual = (initFreeFrames - sys_calculate_free_frames()) ;

		if(actual != expected) { is_correct = 0; panic("allocated memory size incorrect. Expected = %d, Actual = %d\n", expected, actual); }
  8002ba:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8002bd:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8002c0:	74 21                	je     8002e3 <_main+0x2ab>
  8002c2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8002c9:	83 ec 0c             	sub    $0xc,%esp
  8002cc:	ff 75 d8             	pushl  -0x28(%ebp)
  8002cf:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d2:	68 18 21 80 00       	push   $0x802118
  8002d7:	6a 56                	push   $0x56
  8002d9:	68 62 20 80 00       	push   $0x802062
  8002de:	e8 64 03 00 00       	call   800647 <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP A passed: PLACEMENT fault handling works!\n\n");
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	68 58 21 80 00       	push   $0x802158
  8002eb:	6a 0b                	push   $0xb
  8002ed:	e8 50 06 00 00       	call   800942 <cprintf_colored>
  8002f2:	83 c4 10             	add    $0x10,%esp

	for (int i=16;i>4;i--)
  8002f5:	c7 45 f0 10 00 00 00 	movl   $0x10,-0x10(%ebp)
  8002fc:	eb 1a                	jmp    800318 <_main+0x2e0>
		actual_active_list[i]=actual_active_list[i-5];
  8002fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800301:	83 e8 05             	sub    $0x5,%eax
  800304:	8b 94 85 90 ff ff fe 	mov    -0x1000070(%ebp,%eax,4),%edx
  80030b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80030e:	89 94 85 90 ff ff fe 	mov    %edx,-0x1000070(%ebp,%eax,4)

		if(actual != expected) { is_correct = 0; panic("allocated memory size incorrect. Expected = %d, Actual = %d\n", expected, actual); }
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP A passed: PLACEMENT fault handling works!\n\n");

	for (int i=16;i>4;i--)
  800315:	ff 4d f0             	decl   -0x10(%ebp)
  800318:	83 7d f0 04          	cmpl   $0x4,-0x10(%ebp)
  80031c:	7f e0                	jg     8002fe <_main+0x2c6>
		actual_active_list[i]=actual_active_list[i-5];

	actual_active_list[0]=0xee3fe000;
  80031e:	c7 85 90 ff ff fe 00 	movl   $0xee3fe000,-0x1000070(%ebp)
  800325:	e0 3f ee 
	actual_active_list[1]=0xee3fd000;
  800328:	c7 85 94 ff ff fe 00 	movl   $0xee3fd000,-0x100006c(%ebp)
  80032f:	d0 3f ee 
	actual_active_list[2]=0xedffe000;
  800332:	c7 85 98 ff ff fe 00 	movl   $0xedffe000,-0x1000068(%ebp)
  800339:	e0 ff ed 
	actual_active_list[3]=0xedffd000;
  80033c:	c7 85 9c ff ff fe 00 	movl   $0xedffd000,-0x1000064(%ebp)
  800343:	d0 ff ed 
	actual_active_list[4]=0xedbfe000;
  800346:	c7 85 a0 ff ff fe 00 	movl   $0xedbfe000,-0x1000060(%ebp)
  80034d:	e0 bf ed 

	cprintf_colored(TEXT_light_cyan, "%~STEP B: checking LRU lists entries ...\n");
  800350:	83 ec 08             	sub    $0x8,%esp
  800353:	68 8c 21 80 00       	push   $0x80218c
  800358:	6a 0b                	push   $0xb
  80035a:	e8 e3 05 00 00       	call   800942 <cprintf_colored>
  80035f:	83 c4 10             	add    $0x10,%esp
	{
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 17, 0);
  800362:	6a 00                	push   $0x0
  800364:	6a 11                	push   $0x11
  800366:	8d 85 88 ff ff fe    	lea    -0x1000078(%ebp),%eax
  80036c:	50                   	push   %eax
  80036d:	8d 85 90 ff ff fe    	lea    -0x1000070(%ebp),%eax
  800373:	50                   	push   %eax
  800374:	e8 e9 18 00 00       	call   801c62 <sys_check_LRU_lists>
  800379:	83 c4 10             	add    $0x10,%esp
  80037c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			if(check == 0)
  80037f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  800383:	75 1b                	jne    8003a0 <_main+0x368>
				{ is_correct = 0; panic("LRU lists entries are not correct, check your logic again!!\n"); }
  800385:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80038c:	83 ec 04             	sub    $0x4,%esp
  80038f:	68 b8 21 80 00       	push   $0x8021b8
  800394:	6a 67                	push   $0x67
  800396:	68 62 20 80 00       	push   $0x802062
  80039b:	e8 a7 02 00 00       	call   800647 <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP B passed: LRU lists entries test are correct\n\n");
  8003a0:	83 ec 08             	sub    $0x8,%esp
  8003a3:	68 f8 21 80 00       	push   $0x8021f8
  8003a8:	6a 0b                	push   $0xb
  8003aa:	e8 93 05 00 00       	call   800942 <cprintf_colored>
  8003af:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! Test of PAGE PLACEMENT FIRST SCENARIO completed successfully\n");
  8003b2:	83 ec 08             	sub    $0x8,%esp
  8003b5:	68 30 22 80 00       	push   $0x802230
  8003ba:	6a 0a                	push   $0xa
  8003bc:	e8 81 05 00 00       	call   800942 <cprintf_colored>
  8003c1:	83 c4 10             	add    $0x10,%esp

	return;
  8003c4:	90                   	nop
}
  8003c5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003c8:	c9                   	leave  
  8003c9:	c3                   	ret    

008003ca <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8003ca:	55                   	push   %ebp
  8003cb:	89 e5                	mov    %esp,%ebp
  8003cd:	57                   	push   %edi
  8003ce:	56                   	push   %esi
  8003cf:	53                   	push   %ebx
  8003d0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8003d6:	e8 06 17 00 00       	call   801ae1 <sys_getenvindex>
  8003db:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8003de:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003e1:	89 d0                	mov    %edx,%eax
  8003e3:	c1 e0 03             	shl    $0x3,%eax
  8003e6:	01 d0                	add    %edx,%eax
  8003e8:	c1 e0 05             	shl    $0x5,%eax
  8003eb:	01 d0                	add    %edx,%eax
  8003ed:	c1 e0 04             	shl    $0x4,%eax
  8003f0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8003f5:	a3 20 90 80 00       	mov    %eax,0x809020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8003fa:	a1 20 90 80 00       	mov    0x809020,%eax
  8003ff:	8a 40 18             	mov    0x18(%eax),%al
  800402:	84 c0                	test   %al,%al
  800404:	74 0d                	je     800413 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800406:	a1 20 90 80 00       	mov    0x809020,%eax
  80040b:	83 c0 18             	add    $0x18,%eax
  80040e:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800413:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800417:	7e 0a                	jle    800423 <libmain+0x59>
		binaryname = argv[0];
  800419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041c:	8b 00                	mov    (%eax),%eax
  80041e:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800423:	83 ec 08             	sub    $0x8,%esp
  800426:	ff 75 0c             	pushl  0xc(%ebp)
  800429:	ff 75 08             	pushl  0x8(%ebp)
  80042c:	e8 07 fc ff ff       	call   800038 <_main>
  800431:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800434:	a1 00 30 80 00       	mov    0x803000,%eax
  800439:	85 c0                	test   %eax,%eax
  80043b:	0f 84 d4 01 00 00    	je     800615 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800441:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800447:	bb ff 23 80 00       	mov    $0x8023ff,%ebx
  80044c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800451:	89 c7                	mov    %eax,%edi
  800453:	89 de                	mov    %ebx,%esi
  800455:	89 d1                	mov    %edx,%ecx
  800457:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800459:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80045f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800464:	b0 00                	mov    $0x0,%al
  800466:	89 d7                	mov    %edx,%edi
  800468:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80046a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800471:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800474:	83 ec 08             	sub    $0x8,%esp
  800477:	50                   	push   %eax
  800478:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80047e:	50                   	push   %eax
  80047f:	e8 5d 18 00 00       	call   801ce1 <sys_utilities>
  800484:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800487:	e8 dd 13 00 00       	call   801869 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80048c:	83 ec 0c             	sub    $0xc,%esp
  80048f:	68 9c 22 80 00       	push   $0x80229c
  800494:	e8 7c 04 00 00       	call   800915 <cprintf>
  800499:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80049c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80049f:	85 c0                	test   %eax,%eax
  8004a1:	74 58                	je     8004fb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8004a3:	e8 57 18 00 00       	call   801cff <sys_get_optimal_num_faults>
  8004a8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8004ab:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8004b1:	bb 63 24 80 00       	mov    $0x802463,%ebx
  8004b6:	ba 11 00 00 00       	mov    $0x11,%edx
  8004bb:	89 c7                	mov    %eax,%edi
  8004bd:	89 de                	mov    %ebx,%esi
  8004bf:	89 d1                	mov    %edx,%ecx
  8004c1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8004c3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8004c6:	b9 53 00 00 00       	mov    $0x53,%ecx
  8004cb:	b0 00                	mov    $0x0,%al
  8004cd:	89 d7                	mov    %edx,%edi
  8004cf:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8004d1:	83 ec 08             	sub    $0x8,%esp
  8004d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8004d7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8004dd:	50                   	push   %eax
  8004de:	e8 fe 17 00 00       	call   801ce1 <sys_utilities>
  8004e3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8004e6:	83 ec 08             	sub    $0x8,%esp
  8004e9:	ff 75 dc             	pushl  -0x24(%ebp)
  8004ec:	68 c4 22 80 00       	push   $0x8022c4
  8004f1:	e8 1f 04 00 00       	call   800915 <cprintf>
  8004f6:	83 c4 10             	add    $0x10,%esp
  8004f9:	eb 59                	jmp    800554 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8004fb:	a1 20 90 80 00       	mov    0x809020,%eax
  800500:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800506:	a1 20 90 80 00       	mov    0x809020,%eax
  80050b:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800511:	83 ec 04             	sub    $0x4,%esp
  800514:	52                   	push   %edx
  800515:	50                   	push   %eax
  800516:	68 e8 22 80 00       	push   $0x8022e8
  80051b:	e8 f5 03 00 00       	call   800915 <cprintf>
  800520:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800523:	a1 20 90 80 00       	mov    0x809020,%eax
  800528:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  80052e:	a1 20 90 80 00       	mov    0x809020,%eax
  800533:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800539:	a1 20 90 80 00       	mov    0x809020,%eax
  80053e:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800544:	51                   	push   %ecx
  800545:	52                   	push   %edx
  800546:	50                   	push   %eax
  800547:	68 14 23 80 00       	push   $0x802314
  80054c:	e8 c4 03 00 00       	call   800915 <cprintf>
  800551:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800554:	a1 20 90 80 00       	mov    0x809020,%eax
  800559:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80055f:	83 ec 08             	sub    $0x8,%esp
  800562:	50                   	push   %eax
  800563:	68 71 23 80 00       	push   $0x802371
  800568:	e8 a8 03 00 00       	call   800915 <cprintf>
  80056d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800570:	83 ec 0c             	sub    $0xc,%esp
  800573:	68 8a 23 80 00       	push   $0x80238a
  800578:	e8 98 03 00 00       	call   800915 <cprintf>
  80057d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800580:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800587:	eb 29                	jmp    8005b2 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800589:	a1 20 90 80 00       	mov    0x809020,%eax
  80058e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800591:	81 c2 74 04 00 00    	add    $0x474,%edx
  800597:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80059b:	83 ec 04             	sub    $0x4,%esp
  80059e:	50                   	push   %eax
  80059f:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005a2:	68 a6 23 80 00       	push   $0x8023a6
  8005a7:	e8 69 03 00 00       	call   800915 <cprintf>
  8005ac:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8005af:	ff 45 e4             	incl   -0x1c(%ebp)
  8005b2:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8005b6:	7e d1                	jle    800589 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8005b8:	83 ec 0c             	sub    $0xc,%esp
  8005bb:	68 b5 23 80 00       	push   $0x8023b5
  8005c0:	e8 50 03 00 00       	call   800915 <cprintf>
  8005c5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8005c8:	a1 20 90 80 00       	mov    0x809020,%eax
  8005cd:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8005d3:	83 ec 08             	sub    $0x8,%esp
  8005d6:	50                   	push   %eax
  8005d7:	68 bc 23 80 00       	push   $0x8023bc
  8005dc:	e8 34 03 00 00       	call   800915 <cprintf>
  8005e1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8005e4:	a1 20 90 80 00       	mov    0x809020,%eax
  8005e9:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8005ef:	83 ec 08             	sub    $0x8,%esp
  8005f2:	50                   	push   %eax
  8005f3:	68 dc 23 80 00       	push   $0x8023dc
  8005f8:	e8 18 03 00 00       	call   800915 <cprintf>
  8005fd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800600:	83 ec 0c             	sub    $0xc,%esp
  800603:	68 9c 22 80 00       	push   $0x80229c
  800608:	e8 08 03 00 00       	call   800915 <cprintf>
  80060d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800610:	e8 6e 12 00 00       	call   801883 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800615:	e8 1f 00 00 00       	call   800639 <exit>
}
  80061a:	90                   	nop
  80061b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80061e:	5b                   	pop    %ebx
  80061f:	5e                   	pop    %esi
  800620:	5f                   	pop    %edi
  800621:	5d                   	pop    %ebp
  800622:	c3                   	ret    

00800623 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800623:	55                   	push   %ebp
  800624:	89 e5                	mov    %esp,%ebp
  800626:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800629:	83 ec 0c             	sub    $0xc,%esp
  80062c:	6a 00                	push   $0x0
  80062e:	e8 7a 14 00 00       	call   801aad <sys_destroy_env>
  800633:	83 c4 10             	add    $0x10,%esp
}
  800636:	90                   	nop
  800637:	c9                   	leave  
  800638:	c3                   	ret    

00800639 <exit>:

void
exit(void)
{
  800639:	55                   	push   %ebp
  80063a:	89 e5                	mov    %esp,%ebp
  80063c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80063f:	e8 cf 14 00 00       	call   801b13 <sys_exit_env>
}
  800644:	90                   	nop
  800645:	c9                   	leave  
  800646:	c3                   	ret    

00800647 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800647:	55                   	push   %ebp
  800648:	89 e5                	mov    %esp,%ebp
  80064a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80064d:	8d 45 10             	lea    0x10(%ebp),%eax
  800650:	83 c0 04             	add    $0x4,%eax
  800653:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800656:	a1 28 91 80 00       	mov    0x809128,%eax
  80065b:	85 c0                	test   %eax,%eax
  80065d:	74 16                	je     800675 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80065f:	a1 28 91 80 00       	mov    0x809128,%eax
  800664:	83 ec 08             	sub    $0x8,%esp
  800667:	50                   	push   %eax
  800668:	68 c8 24 80 00       	push   $0x8024c8
  80066d:	e8 a3 02 00 00       	call   800915 <cprintf>
  800672:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800675:	a1 04 30 80 00       	mov    0x803004,%eax
  80067a:	83 ec 0c             	sub    $0xc,%esp
  80067d:	ff 75 0c             	pushl  0xc(%ebp)
  800680:	ff 75 08             	pushl  0x8(%ebp)
  800683:	50                   	push   %eax
  800684:	68 d0 24 80 00       	push   $0x8024d0
  800689:	6a 74                	push   $0x74
  80068b:	e8 b2 02 00 00       	call   800942 <cprintf_colored>
  800690:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800693:	8b 45 10             	mov    0x10(%ebp),%eax
  800696:	83 ec 08             	sub    $0x8,%esp
  800699:	ff 75 f4             	pushl  -0xc(%ebp)
  80069c:	50                   	push   %eax
  80069d:	e8 04 02 00 00       	call   8008a6 <vcprintf>
  8006a2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8006a5:	83 ec 08             	sub    $0x8,%esp
  8006a8:	6a 00                	push   $0x0
  8006aa:	68 f8 24 80 00       	push   $0x8024f8
  8006af:	e8 f2 01 00 00       	call   8008a6 <vcprintf>
  8006b4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8006b7:	e8 7d ff ff ff       	call   800639 <exit>

	// should not return here
	while (1) ;
  8006bc:	eb fe                	jmp    8006bc <_panic+0x75>

008006be <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8006be:	55                   	push   %ebp
  8006bf:	89 e5                	mov    %esp,%ebp
  8006c1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8006c4:	a1 20 90 80 00       	mov    0x809020,%eax
  8006c9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d2:	39 c2                	cmp    %eax,%edx
  8006d4:	74 14                	je     8006ea <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8006d6:	83 ec 04             	sub    $0x4,%esp
  8006d9:	68 fc 24 80 00       	push   $0x8024fc
  8006de:	6a 26                	push   $0x26
  8006e0:	68 48 25 80 00       	push   $0x802548
  8006e5:	e8 5d ff ff ff       	call   800647 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8006ea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8006f1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006f8:	e9 c5 00 00 00       	jmp    8007c2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8006fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800700:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800707:	8b 45 08             	mov    0x8(%ebp),%eax
  80070a:	01 d0                	add    %edx,%eax
  80070c:	8b 00                	mov    (%eax),%eax
  80070e:	85 c0                	test   %eax,%eax
  800710:	75 08                	jne    80071a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800712:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800715:	e9 a5 00 00 00       	jmp    8007bf <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80071a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800721:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800728:	eb 69                	jmp    800793 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80072a:	a1 20 90 80 00       	mov    0x809020,%eax
  80072f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800735:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800738:	89 d0                	mov    %edx,%eax
  80073a:	01 c0                	add    %eax,%eax
  80073c:	01 d0                	add    %edx,%eax
  80073e:	c1 e0 03             	shl    $0x3,%eax
  800741:	01 c8                	add    %ecx,%eax
  800743:	8a 40 04             	mov    0x4(%eax),%al
  800746:	84 c0                	test   %al,%al
  800748:	75 46                	jne    800790 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80074a:	a1 20 90 80 00       	mov    0x809020,%eax
  80074f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800755:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800758:	89 d0                	mov    %edx,%eax
  80075a:	01 c0                	add    %eax,%eax
  80075c:	01 d0                	add    %edx,%eax
  80075e:	c1 e0 03             	shl    $0x3,%eax
  800761:	01 c8                	add    %ecx,%eax
  800763:	8b 00                	mov    (%eax),%eax
  800765:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800768:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80076b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800770:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800772:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800775:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80077c:	8b 45 08             	mov    0x8(%ebp),%eax
  80077f:	01 c8                	add    %ecx,%eax
  800781:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800783:	39 c2                	cmp    %eax,%edx
  800785:	75 09                	jne    800790 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800787:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80078e:	eb 15                	jmp    8007a5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800790:	ff 45 e8             	incl   -0x18(%ebp)
  800793:	a1 20 90 80 00       	mov    0x809020,%eax
  800798:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80079e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8007a1:	39 c2                	cmp    %eax,%edx
  8007a3:	77 85                	ja     80072a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8007a5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8007a9:	75 14                	jne    8007bf <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8007ab:	83 ec 04             	sub    $0x4,%esp
  8007ae:	68 54 25 80 00       	push   $0x802554
  8007b3:	6a 3a                	push   $0x3a
  8007b5:	68 48 25 80 00       	push   $0x802548
  8007ba:	e8 88 fe ff ff       	call   800647 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8007bf:	ff 45 f0             	incl   -0x10(%ebp)
  8007c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007c5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8007c8:	0f 8c 2f ff ff ff    	jl     8006fd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8007ce:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8007d5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8007dc:	eb 26                	jmp    800804 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8007de:	a1 20 90 80 00       	mov    0x809020,%eax
  8007e3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8007e9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007ec:	89 d0                	mov    %edx,%eax
  8007ee:	01 c0                	add    %eax,%eax
  8007f0:	01 d0                	add    %edx,%eax
  8007f2:	c1 e0 03             	shl    $0x3,%eax
  8007f5:	01 c8                	add    %ecx,%eax
  8007f7:	8a 40 04             	mov    0x4(%eax),%al
  8007fa:	3c 01                	cmp    $0x1,%al
  8007fc:	75 03                	jne    800801 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8007fe:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800801:	ff 45 e0             	incl   -0x20(%ebp)
  800804:	a1 20 90 80 00       	mov    0x809020,%eax
  800809:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80080f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800812:	39 c2                	cmp    %eax,%edx
  800814:	77 c8                	ja     8007de <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800816:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800819:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80081c:	74 14                	je     800832 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80081e:	83 ec 04             	sub    $0x4,%esp
  800821:	68 a8 25 80 00       	push   $0x8025a8
  800826:	6a 44                	push   $0x44
  800828:	68 48 25 80 00       	push   $0x802548
  80082d:	e8 15 fe ff ff       	call   800647 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800832:	90                   	nop
  800833:	c9                   	leave  
  800834:	c3                   	ret    

00800835 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800835:	55                   	push   %ebp
  800836:	89 e5                	mov    %esp,%ebp
  800838:	53                   	push   %ebx
  800839:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80083c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	8d 48 01             	lea    0x1(%eax),%ecx
  800844:	8b 55 0c             	mov    0xc(%ebp),%edx
  800847:	89 0a                	mov    %ecx,(%edx)
  800849:	8b 55 08             	mov    0x8(%ebp),%edx
  80084c:	88 d1                	mov    %dl,%cl
  80084e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800851:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800855:	8b 45 0c             	mov    0xc(%ebp),%eax
  800858:	8b 00                	mov    (%eax),%eax
  80085a:	3d ff 00 00 00       	cmp    $0xff,%eax
  80085f:	75 30                	jne    800891 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800861:	8b 15 2c 91 80 00    	mov    0x80912c,%edx
  800867:	a0 40 90 80 00       	mov    0x809040,%al
  80086c:	0f b6 c0             	movzbl %al,%eax
  80086f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800872:	8b 09                	mov    (%ecx),%ecx
  800874:	89 cb                	mov    %ecx,%ebx
  800876:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800879:	83 c1 08             	add    $0x8,%ecx
  80087c:	52                   	push   %edx
  80087d:	50                   	push   %eax
  80087e:	53                   	push   %ebx
  80087f:	51                   	push   %ecx
  800880:	e8 a0 0f 00 00       	call   801825 <sys_cputs>
  800885:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800888:	8b 45 0c             	mov    0xc(%ebp),%eax
  80088b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800891:	8b 45 0c             	mov    0xc(%ebp),%eax
  800894:	8b 40 04             	mov    0x4(%eax),%eax
  800897:	8d 50 01             	lea    0x1(%eax),%edx
  80089a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80089d:	89 50 04             	mov    %edx,0x4(%eax)
}
  8008a0:	90                   	nop
  8008a1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8008a4:	c9                   	leave  
  8008a5:	c3                   	ret    

008008a6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8008a6:	55                   	push   %ebp
  8008a7:	89 e5                	mov    %esp,%ebp
  8008a9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8008af:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8008b6:	00 00 00 
	b.cnt = 0;
  8008b9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8008c0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8008c3:	ff 75 0c             	pushl  0xc(%ebp)
  8008c6:	ff 75 08             	pushl  0x8(%ebp)
  8008c9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008cf:	50                   	push   %eax
  8008d0:	68 35 08 80 00       	push   $0x800835
  8008d5:	e8 5a 02 00 00       	call   800b34 <vprintfmt>
  8008da:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8008dd:	8b 15 2c 91 80 00    	mov    0x80912c,%edx
  8008e3:	a0 40 90 80 00       	mov    0x809040,%al
  8008e8:	0f b6 c0             	movzbl %al,%eax
  8008eb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8008f1:	52                   	push   %edx
  8008f2:	50                   	push   %eax
  8008f3:	51                   	push   %ecx
  8008f4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008fa:	83 c0 08             	add    $0x8,%eax
  8008fd:	50                   	push   %eax
  8008fe:	e8 22 0f 00 00       	call   801825 <sys_cputs>
  800903:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800906:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
	return b.cnt;
  80090d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800913:	c9                   	leave  
  800914:	c3                   	ret    

00800915 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800915:	55                   	push   %ebp
  800916:	89 e5                	mov    %esp,%ebp
  800918:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80091b:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	va_start(ap, fmt);
  800922:	8d 45 0c             	lea    0xc(%ebp),%eax
  800925:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800928:	8b 45 08             	mov    0x8(%ebp),%eax
  80092b:	83 ec 08             	sub    $0x8,%esp
  80092e:	ff 75 f4             	pushl  -0xc(%ebp)
  800931:	50                   	push   %eax
  800932:	e8 6f ff ff ff       	call   8008a6 <vcprintf>
  800937:	83 c4 10             	add    $0x10,%esp
  80093a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80093d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800940:	c9                   	leave  
  800941:	c3                   	ret    

00800942 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800942:	55                   	push   %ebp
  800943:	89 e5                	mov    %esp,%ebp
  800945:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800948:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80094f:	8b 45 08             	mov    0x8(%ebp),%eax
  800952:	c1 e0 08             	shl    $0x8,%eax
  800955:	a3 2c 91 80 00       	mov    %eax,0x80912c
	va_start(ap, fmt);
  80095a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80095d:	83 c0 04             	add    $0x4,%eax
  800960:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800963:	8b 45 0c             	mov    0xc(%ebp),%eax
  800966:	83 ec 08             	sub    $0x8,%esp
  800969:	ff 75 f4             	pushl  -0xc(%ebp)
  80096c:	50                   	push   %eax
  80096d:	e8 34 ff ff ff       	call   8008a6 <vcprintf>
  800972:	83 c4 10             	add    $0x10,%esp
  800975:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800978:	c7 05 2c 91 80 00 00 	movl   $0x700,0x80912c
  80097f:	07 00 00 

	return cnt;
  800982:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800985:	c9                   	leave  
  800986:	c3                   	ret    

00800987 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800987:	55                   	push   %ebp
  800988:	89 e5                	mov    %esp,%ebp
  80098a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80098d:	e8 d7 0e 00 00       	call   801869 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800992:	8d 45 0c             	lea    0xc(%ebp),%eax
  800995:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	83 ec 08             	sub    $0x8,%esp
  80099e:	ff 75 f4             	pushl  -0xc(%ebp)
  8009a1:	50                   	push   %eax
  8009a2:	e8 ff fe ff ff       	call   8008a6 <vcprintf>
  8009a7:	83 c4 10             	add    $0x10,%esp
  8009aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8009ad:	e8 d1 0e 00 00       	call   801883 <sys_unlock_cons>
	return cnt;
  8009b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8009b5:	c9                   	leave  
  8009b6:	c3                   	ret    

008009b7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8009b7:	55                   	push   %ebp
  8009b8:	89 e5                	mov    %esp,%ebp
  8009ba:	53                   	push   %ebx
  8009bb:	83 ec 14             	sub    $0x14,%esp
  8009be:	8b 45 10             	mov    0x10(%ebp),%eax
  8009c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8009ca:	8b 45 18             	mov    0x18(%ebp),%eax
  8009cd:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009d5:	77 55                	ja     800a2c <printnum+0x75>
  8009d7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009da:	72 05                	jb     8009e1 <printnum+0x2a>
  8009dc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8009df:	77 4b                	ja     800a2c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8009e1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8009e4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8009e7:	8b 45 18             	mov    0x18(%ebp),%eax
  8009ea:	ba 00 00 00 00       	mov    $0x0,%edx
  8009ef:	52                   	push   %edx
  8009f0:	50                   	push   %eax
  8009f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8009f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8009f7:	e8 74 13 00 00       	call   801d70 <__udivdi3>
  8009fc:	83 c4 10             	add    $0x10,%esp
  8009ff:	83 ec 04             	sub    $0x4,%esp
  800a02:	ff 75 20             	pushl  0x20(%ebp)
  800a05:	53                   	push   %ebx
  800a06:	ff 75 18             	pushl  0x18(%ebp)
  800a09:	52                   	push   %edx
  800a0a:	50                   	push   %eax
  800a0b:	ff 75 0c             	pushl  0xc(%ebp)
  800a0e:	ff 75 08             	pushl  0x8(%ebp)
  800a11:	e8 a1 ff ff ff       	call   8009b7 <printnum>
  800a16:	83 c4 20             	add    $0x20,%esp
  800a19:	eb 1a                	jmp    800a35 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800a1b:	83 ec 08             	sub    $0x8,%esp
  800a1e:	ff 75 0c             	pushl  0xc(%ebp)
  800a21:	ff 75 20             	pushl  0x20(%ebp)
  800a24:	8b 45 08             	mov    0x8(%ebp),%eax
  800a27:	ff d0                	call   *%eax
  800a29:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800a2c:	ff 4d 1c             	decl   0x1c(%ebp)
  800a2f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800a33:	7f e6                	jg     800a1b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800a35:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800a38:	bb 00 00 00 00       	mov    $0x0,%ebx
  800a3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a40:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a43:	53                   	push   %ebx
  800a44:	51                   	push   %ecx
  800a45:	52                   	push   %edx
  800a46:	50                   	push   %eax
  800a47:	e8 34 14 00 00       	call   801e80 <__umoddi3>
  800a4c:	83 c4 10             	add    $0x10,%esp
  800a4f:	05 14 28 80 00       	add    $0x802814,%eax
  800a54:	8a 00                	mov    (%eax),%al
  800a56:	0f be c0             	movsbl %al,%eax
  800a59:	83 ec 08             	sub    $0x8,%esp
  800a5c:	ff 75 0c             	pushl  0xc(%ebp)
  800a5f:	50                   	push   %eax
  800a60:	8b 45 08             	mov    0x8(%ebp),%eax
  800a63:	ff d0                	call   *%eax
  800a65:	83 c4 10             	add    $0x10,%esp
}
  800a68:	90                   	nop
  800a69:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a6c:	c9                   	leave  
  800a6d:	c3                   	ret    

00800a6e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800a6e:	55                   	push   %ebp
  800a6f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a71:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a75:	7e 1c                	jle    800a93 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800a77:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7a:	8b 00                	mov    (%eax),%eax
  800a7c:	8d 50 08             	lea    0x8(%eax),%edx
  800a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a82:	89 10                	mov    %edx,(%eax)
  800a84:	8b 45 08             	mov    0x8(%ebp),%eax
  800a87:	8b 00                	mov    (%eax),%eax
  800a89:	83 e8 08             	sub    $0x8,%eax
  800a8c:	8b 50 04             	mov    0x4(%eax),%edx
  800a8f:	8b 00                	mov    (%eax),%eax
  800a91:	eb 40                	jmp    800ad3 <getuint+0x65>
	else if (lflag)
  800a93:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a97:	74 1e                	je     800ab7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800a99:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9c:	8b 00                	mov    (%eax),%eax
  800a9e:	8d 50 04             	lea    0x4(%eax),%edx
  800aa1:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa4:	89 10                	mov    %edx,(%eax)
  800aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa9:	8b 00                	mov    (%eax),%eax
  800aab:	83 e8 04             	sub    $0x4,%eax
  800aae:	8b 00                	mov    (%eax),%eax
  800ab0:	ba 00 00 00 00       	mov    $0x0,%edx
  800ab5:	eb 1c                	jmp    800ad3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aba:	8b 00                	mov    (%eax),%eax
  800abc:	8d 50 04             	lea    0x4(%eax),%edx
  800abf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac2:	89 10                	mov    %edx,(%eax)
  800ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac7:	8b 00                	mov    (%eax),%eax
  800ac9:	83 e8 04             	sub    $0x4,%eax
  800acc:	8b 00                	mov    (%eax),%eax
  800ace:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ad3:	5d                   	pop    %ebp
  800ad4:	c3                   	ret    

00800ad5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ad5:	55                   	push   %ebp
  800ad6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ad8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800adc:	7e 1c                	jle    800afa <getint+0x25>
		return va_arg(*ap, long long);
  800ade:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae1:	8b 00                	mov    (%eax),%eax
  800ae3:	8d 50 08             	lea    0x8(%eax),%edx
  800ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae9:	89 10                	mov    %edx,(%eax)
  800aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800aee:	8b 00                	mov    (%eax),%eax
  800af0:	83 e8 08             	sub    $0x8,%eax
  800af3:	8b 50 04             	mov    0x4(%eax),%edx
  800af6:	8b 00                	mov    (%eax),%eax
  800af8:	eb 38                	jmp    800b32 <getint+0x5d>
	else if (lflag)
  800afa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800afe:	74 1a                	je     800b1a <getint+0x45>
		return va_arg(*ap, long);
  800b00:	8b 45 08             	mov    0x8(%ebp),%eax
  800b03:	8b 00                	mov    (%eax),%eax
  800b05:	8d 50 04             	lea    0x4(%eax),%edx
  800b08:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0b:	89 10                	mov    %edx,(%eax)
  800b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b10:	8b 00                	mov    (%eax),%eax
  800b12:	83 e8 04             	sub    $0x4,%eax
  800b15:	8b 00                	mov    (%eax),%eax
  800b17:	99                   	cltd   
  800b18:	eb 18                	jmp    800b32 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1d:	8b 00                	mov    (%eax),%eax
  800b1f:	8d 50 04             	lea    0x4(%eax),%edx
  800b22:	8b 45 08             	mov    0x8(%ebp),%eax
  800b25:	89 10                	mov    %edx,(%eax)
  800b27:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2a:	8b 00                	mov    (%eax),%eax
  800b2c:	83 e8 04             	sub    $0x4,%eax
  800b2f:	8b 00                	mov    (%eax),%eax
  800b31:	99                   	cltd   
}
  800b32:	5d                   	pop    %ebp
  800b33:	c3                   	ret    

00800b34 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800b34:	55                   	push   %ebp
  800b35:	89 e5                	mov    %esp,%ebp
  800b37:	56                   	push   %esi
  800b38:	53                   	push   %ebx
  800b39:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b3c:	eb 17                	jmp    800b55 <vprintfmt+0x21>
			if (ch == '\0')
  800b3e:	85 db                	test   %ebx,%ebx
  800b40:	0f 84 c1 03 00 00    	je     800f07 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800b46:	83 ec 08             	sub    $0x8,%esp
  800b49:	ff 75 0c             	pushl  0xc(%ebp)
  800b4c:	53                   	push   %ebx
  800b4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b50:	ff d0                	call   *%eax
  800b52:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b55:	8b 45 10             	mov    0x10(%ebp),%eax
  800b58:	8d 50 01             	lea    0x1(%eax),%edx
  800b5b:	89 55 10             	mov    %edx,0x10(%ebp)
  800b5e:	8a 00                	mov    (%eax),%al
  800b60:	0f b6 d8             	movzbl %al,%ebx
  800b63:	83 fb 25             	cmp    $0x25,%ebx
  800b66:	75 d6                	jne    800b3e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800b68:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800b6c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800b73:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800b7a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800b81:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800b88:	8b 45 10             	mov    0x10(%ebp),%eax
  800b8b:	8d 50 01             	lea    0x1(%eax),%edx
  800b8e:	89 55 10             	mov    %edx,0x10(%ebp)
  800b91:	8a 00                	mov    (%eax),%al
  800b93:	0f b6 d8             	movzbl %al,%ebx
  800b96:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800b99:	83 f8 5b             	cmp    $0x5b,%eax
  800b9c:	0f 87 3d 03 00 00    	ja     800edf <vprintfmt+0x3ab>
  800ba2:	8b 04 85 38 28 80 00 	mov    0x802838(,%eax,4),%eax
  800ba9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800bab:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800baf:	eb d7                	jmp    800b88 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800bb1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800bb5:	eb d1                	jmp    800b88 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800bb7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800bbe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800bc1:	89 d0                	mov    %edx,%eax
  800bc3:	c1 e0 02             	shl    $0x2,%eax
  800bc6:	01 d0                	add    %edx,%eax
  800bc8:	01 c0                	add    %eax,%eax
  800bca:	01 d8                	add    %ebx,%eax
  800bcc:	83 e8 30             	sub    $0x30,%eax
  800bcf:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800bd2:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd5:	8a 00                	mov    (%eax),%al
  800bd7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800bda:	83 fb 2f             	cmp    $0x2f,%ebx
  800bdd:	7e 3e                	jle    800c1d <vprintfmt+0xe9>
  800bdf:	83 fb 39             	cmp    $0x39,%ebx
  800be2:	7f 39                	jg     800c1d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800be4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800be7:	eb d5                	jmp    800bbe <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800be9:	8b 45 14             	mov    0x14(%ebp),%eax
  800bec:	83 c0 04             	add    $0x4,%eax
  800bef:	89 45 14             	mov    %eax,0x14(%ebp)
  800bf2:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf5:	83 e8 04             	sub    $0x4,%eax
  800bf8:	8b 00                	mov    (%eax),%eax
  800bfa:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800bfd:	eb 1f                	jmp    800c1e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800bff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c03:	79 83                	jns    800b88 <vprintfmt+0x54>
				width = 0;
  800c05:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800c0c:	e9 77 ff ff ff       	jmp    800b88 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800c11:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800c18:	e9 6b ff ff ff       	jmp    800b88 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800c1d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800c1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c22:	0f 89 60 ff ff ff    	jns    800b88 <vprintfmt+0x54>
				width = precision, precision = -1;
  800c28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c2b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800c2e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800c35:	e9 4e ff ff ff       	jmp    800b88 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800c3a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800c3d:	e9 46 ff ff ff       	jmp    800b88 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800c42:	8b 45 14             	mov    0x14(%ebp),%eax
  800c45:	83 c0 04             	add    $0x4,%eax
  800c48:	89 45 14             	mov    %eax,0x14(%ebp)
  800c4b:	8b 45 14             	mov    0x14(%ebp),%eax
  800c4e:	83 e8 04             	sub    $0x4,%eax
  800c51:	8b 00                	mov    (%eax),%eax
  800c53:	83 ec 08             	sub    $0x8,%esp
  800c56:	ff 75 0c             	pushl  0xc(%ebp)
  800c59:	50                   	push   %eax
  800c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5d:	ff d0                	call   *%eax
  800c5f:	83 c4 10             	add    $0x10,%esp
			break;
  800c62:	e9 9b 02 00 00       	jmp    800f02 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800c67:	8b 45 14             	mov    0x14(%ebp),%eax
  800c6a:	83 c0 04             	add    $0x4,%eax
  800c6d:	89 45 14             	mov    %eax,0x14(%ebp)
  800c70:	8b 45 14             	mov    0x14(%ebp),%eax
  800c73:	83 e8 04             	sub    $0x4,%eax
  800c76:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800c78:	85 db                	test   %ebx,%ebx
  800c7a:	79 02                	jns    800c7e <vprintfmt+0x14a>
				err = -err;
  800c7c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800c7e:	83 fb 64             	cmp    $0x64,%ebx
  800c81:	7f 0b                	jg     800c8e <vprintfmt+0x15a>
  800c83:	8b 34 9d 80 26 80 00 	mov    0x802680(,%ebx,4),%esi
  800c8a:	85 f6                	test   %esi,%esi
  800c8c:	75 19                	jne    800ca7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800c8e:	53                   	push   %ebx
  800c8f:	68 25 28 80 00       	push   $0x802825
  800c94:	ff 75 0c             	pushl  0xc(%ebp)
  800c97:	ff 75 08             	pushl  0x8(%ebp)
  800c9a:	e8 70 02 00 00       	call   800f0f <printfmt>
  800c9f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ca2:	e9 5b 02 00 00       	jmp    800f02 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ca7:	56                   	push   %esi
  800ca8:	68 2e 28 80 00       	push   $0x80282e
  800cad:	ff 75 0c             	pushl  0xc(%ebp)
  800cb0:	ff 75 08             	pushl  0x8(%ebp)
  800cb3:	e8 57 02 00 00       	call   800f0f <printfmt>
  800cb8:	83 c4 10             	add    $0x10,%esp
			break;
  800cbb:	e9 42 02 00 00       	jmp    800f02 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800cc0:	8b 45 14             	mov    0x14(%ebp),%eax
  800cc3:	83 c0 04             	add    $0x4,%eax
  800cc6:	89 45 14             	mov    %eax,0x14(%ebp)
  800cc9:	8b 45 14             	mov    0x14(%ebp),%eax
  800ccc:	83 e8 04             	sub    $0x4,%eax
  800ccf:	8b 30                	mov    (%eax),%esi
  800cd1:	85 f6                	test   %esi,%esi
  800cd3:	75 05                	jne    800cda <vprintfmt+0x1a6>
				p = "(null)";
  800cd5:	be 31 28 80 00       	mov    $0x802831,%esi
			if (width > 0 && padc != '-')
  800cda:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cde:	7e 6d                	jle    800d4d <vprintfmt+0x219>
  800ce0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ce4:	74 67                	je     800d4d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ce6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ce9:	83 ec 08             	sub    $0x8,%esp
  800cec:	50                   	push   %eax
  800ced:	56                   	push   %esi
  800cee:	e8 1e 03 00 00       	call   801011 <strnlen>
  800cf3:	83 c4 10             	add    $0x10,%esp
  800cf6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800cf9:	eb 16                	jmp    800d11 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800cfb:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800cff:	83 ec 08             	sub    $0x8,%esp
  800d02:	ff 75 0c             	pushl  0xc(%ebp)
  800d05:	50                   	push   %eax
  800d06:	8b 45 08             	mov    0x8(%ebp),%eax
  800d09:	ff d0                	call   *%eax
  800d0b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800d0e:	ff 4d e4             	decl   -0x1c(%ebp)
  800d11:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800d15:	7f e4                	jg     800cfb <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800d17:	eb 34                	jmp    800d4d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800d19:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800d1d:	74 1c                	je     800d3b <vprintfmt+0x207>
  800d1f:	83 fb 1f             	cmp    $0x1f,%ebx
  800d22:	7e 05                	jle    800d29 <vprintfmt+0x1f5>
  800d24:	83 fb 7e             	cmp    $0x7e,%ebx
  800d27:	7e 12                	jle    800d3b <vprintfmt+0x207>
					putch('?', putdat);
  800d29:	83 ec 08             	sub    $0x8,%esp
  800d2c:	ff 75 0c             	pushl  0xc(%ebp)
  800d2f:	6a 3f                	push   $0x3f
  800d31:	8b 45 08             	mov    0x8(%ebp),%eax
  800d34:	ff d0                	call   *%eax
  800d36:	83 c4 10             	add    $0x10,%esp
  800d39:	eb 0f                	jmp    800d4a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800d3b:	83 ec 08             	sub    $0x8,%esp
  800d3e:	ff 75 0c             	pushl  0xc(%ebp)
  800d41:	53                   	push   %ebx
  800d42:	8b 45 08             	mov    0x8(%ebp),%eax
  800d45:	ff d0                	call   *%eax
  800d47:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800d4a:	ff 4d e4             	decl   -0x1c(%ebp)
  800d4d:	89 f0                	mov    %esi,%eax
  800d4f:	8d 70 01             	lea    0x1(%eax),%esi
  800d52:	8a 00                	mov    (%eax),%al
  800d54:	0f be d8             	movsbl %al,%ebx
  800d57:	85 db                	test   %ebx,%ebx
  800d59:	74 24                	je     800d7f <vprintfmt+0x24b>
  800d5b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d5f:	78 b8                	js     800d19 <vprintfmt+0x1e5>
  800d61:	ff 4d e0             	decl   -0x20(%ebp)
  800d64:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d68:	79 af                	jns    800d19 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d6a:	eb 13                	jmp    800d7f <vprintfmt+0x24b>
				putch(' ', putdat);
  800d6c:	83 ec 08             	sub    $0x8,%esp
  800d6f:	ff 75 0c             	pushl  0xc(%ebp)
  800d72:	6a 20                	push   $0x20
  800d74:	8b 45 08             	mov    0x8(%ebp),%eax
  800d77:	ff d0                	call   *%eax
  800d79:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d7c:	ff 4d e4             	decl   -0x1c(%ebp)
  800d7f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800d83:	7f e7                	jg     800d6c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800d85:	e9 78 01 00 00       	jmp    800f02 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800d8a:	83 ec 08             	sub    $0x8,%esp
  800d8d:	ff 75 e8             	pushl  -0x18(%ebp)
  800d90:	8d 45 14             	lea    0x14(%ebp),%eax
  800d93:	50                   	push   %eax
  800d94:	e8 3c fd ff ff       	call   800ad5 <getint>
  800d99:	83 c4 10             	add    $0x10,%esp
  800d9c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d9f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800da2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da8:	85 d2                	test   %edx,%edx
  800daa:	79 23                	jns    800dcf <vprintfmt+0x29b>
				putch('-', putdat);
  800dac:	83 ec 08             	sub    $0x8,%esp
  800daf:	ff 75 0c             	pushl  0xc(%ebp)
  800db2:	6a 2d                	push   $0x2d
  800db4:	8b 45 08             	mov    0x8(%ebp),%eax
  800db7:	ff d0                	call   *%eax
  800db9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800dbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dbf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dc2:	f7 d8                	neg    %eax
  800dc4:	83 d2 00             	adc    $0x0,%edx
  800dc7:	f7 da                	neg    %edx
  800dc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dcc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800dcf:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800dd6:	e9 bc 00 00 00       	jmp    800e97 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ddb:	83 ec 08             	sub    $0x8,%esp
  800dde:	ff 75 e8             	pushl  -0x18(%ebp)
  800de1:	8d 45 14             	lea    0x14(%ebp),%eax
  800de4:	50                   	push   %eax
  800de5:	e8 84 fc ff ff       	call   800a6e <getuint>
  800dea:	83 c4 10             	add    $0x10,%esp
  800ded:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800df0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800df3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800dfa:	e9 98 00 00 00       	jmp    800e97 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800dff:	83 ec 08             	sub    $0x8,%esp
  800e02:	ff 75 0c             	pushl  0xc(%ebp)
  800e05:	6a 58                	push   $0x58
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	ff d0                	call   *%eax
  800e0c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800e0f:	83 ec 08             	sub    $0x8,%esp
  800e12:	ff 75 0c             	pushl  0xc(%ebp)
  800e15:	6a 58                	push   $0x58
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	ff d0                	call   *%eax
  800e1c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800e1f:	83 ec 08             	sub    $0x8,%esp
  800e22:	ff 75 0c             	pushl  0xc(%ebp)
  800e25:	6a 58                	push   $0x58
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	ff d0                	call   *%eax
  800e2c:	83 c4 10             	add    $0x10,%esp
			break;
  800e2f:	e9 ce 00 00 00       	jmp    800f02 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800e34:	83 ec 08             	sub    $0x8,%esp
  800e37:	ff 75 0c             	pushl  0xc(%ebp)
  800e3a:	6a 30                	push   $0x30
  800e3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3f:	ff d0                	call   *%eax
  800e41:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800e44:	83 ec 08             	sub    $0x8,%esp
  800e47:	ff 75 0c             	pushl  0xc(%ebp)
  800e4a:	6a 78                	push   $0x78
  800e4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4f:	ff d0                	call   *%eax
  800e51:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800e54:	8b 45 14             	mov    0x14(%ebp),%eax
  800e57:	83 c0 04             	add    $0x4,%eax
  800e5a:	89 45 14             	mov    %eax,0x14(%ebp)
  800e5d:	8b 45 14             	mov    0x14(%ebp),%eax
  800e60:	83 e8 04             	sub    $0x4,%eax
  800e63:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800e65:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e68:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800e6f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800e76:	eb 1f                	jmp    800e97 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800e78:	83 ec 08             	sub    $0x8,%esp
  800e7b:	ff 75 e8             	pushl  -0x18(%ebp)
  800e7e:	8d 45 14             	lea    0x14(%ebp),%eax
  800e81:	50                   	push   %eax
  800e82:	e8 e7 fb ff ff       	call   800a6e <getuint>
  800e87:	83 c4 10             	add    $0x10,%esp
  800e8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e8d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800e90:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800e97:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800e9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e9e:	83 ec 04             	sub    $0x4,%esp
  800ea1:	52                   	push   %edx
  800ea2:	ff 75 e4             	pushl  -0x1c(%ebp)
  800ea5:	50                   	push   %eax
  800ea6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ea9:	ff 75 f0             	pushl  -0x10(%ebp)
  800eac:	ff 75 0c             	pushl  0xc(%ebp)
  800eaf:	ff 75 08             	pushl  0x8(%ebp)
  800eb2:	e8 00 fb ff ff       	call   8009b7 <printnum>
  800eb7:	83 c4 20             	add    $0x20,%esp
			break;
  800eba:	eb 46                	jmp    800f02 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ebc:	83 ec 08             	sub    $0x8,%esp
  800ebf:	ff 75 0c             	pushl  0xc(%ebp)
  800ec2:	53                   	push   %ebx
  800ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec6:	ff d0                	call   *%eax
  800ec8:	83 c4 10             	add    $0x10,%esp
			break;
  800ecb:	eb 35                	jmp    800f02 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ecd:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
			break;
  800ed4:	eb 2c                	jmp    800f02 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ed6:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
			break;
  800edd:	eb 23                	jmp    800f02 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800edf:	83 ec 08             	sub    $0x8,%esp
  800ee2:	ff 75 0c             	pushl  0xc(%ebp)
  800ee5:	6a 25                	push   $0x25
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	ff d0                	call   *%eax
  800eec:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800eef:	ff 4d 10             	decl   0x10(%ebp)
  800ef2:	eb 03                	jmp    800ef7 <vprintfmt+0x3c3>
  800ef4:	ff 4d 10             	decl   0x10(%ebp)
  800ef7:	8b 45 10             	mov    0x10(%ebp),%eax
  800efa:	48                   	dec    %eax
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	3c 25                	cmp    $0x25,%al
  800eff:	75 f3                	jne    800ef4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800f01:	90                   	nop
		}
	}
  800f02:	e9 35 fc ff ff       	jmp    800b3c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800f07:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800f08:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800f0b:	5b                   	pop    %ebx
  800f0c:	5e                   	pop    %esi
  800f0d:	5d                   	pop    %ebp
  800f0e:	c3                   	ret    

00800f0f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800f0f:	55                   	push   %ebp
  800f10:	89 e5                	mov    %esp,%ebp
  800f12:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800f15:	8d 45 10             	lea    0x10(%ebp),%eax
  800f18:	83 c0 04             	add    $0x4,%eax
  800f1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800f1e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f21:	ff 75 f4             	pushl  -0xc(%ebp)
  800f24:	50                   	push   %eax
  800f25:	ff 75 0c             	pushl  0xc(%ebp)
  800f28:	ff 75 08             	pushl  0x8(%ebp)
  800f2b:	e8 04 fc ff ff       	call   800b34 <vprintfmt>
  800f30:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800f33:	90                   	nop
  800f34:	c9                   	leave  
  800f35:	c3                   	ret    

00800f36 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800f36:	55                   	push   %ebp
  800f37:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800f39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3c:	8b 40 08             	mov    0x8(%eax),%eax
  800f3f:	8d 50 01             	lea    0x1(%eax),%edx
  800f42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f45:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800f48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4b:	8b 10                	mov    (%eax),%edx
  800f4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f50:	8b 40 04             	mov    0x4(%eax),%eax
  800f53:	39 c2                	cmp    %eax,%edx
  800f55:	73 12                	jae    800f69 <sprintputch+0x33>
		*b->buf++ = ch;
  800f57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5a:	8b 00                	mov    (%eax),%eax
  800f5c:	8d 48 01             	lea    0x1(%eax),%ecx
  800f5f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f62:	89 0a                	mov    %ecx,(%edx)
  800f64:	8b 55 08             	mov    0x8(%ebp),%edx
  800f67:	88 10                	mov    %dl,(%eax)
}
  800f69:	90                   	nop
  800f6a:	5d                   	pop    %ebp
  800f6b:	c3                   	ret    

00800f6c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800f6c:	55                   	push   %ebp
  800f6d:	89 e5                	mov    %esp,%ebp
  800f6f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800f78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f81:	01 d0                	add    %edx,%eax
  800f83:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f86:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800f8d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800f91:	74 06                	je     800f99 <vsnprintf+0x2d>
  800f93:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f97:	7f 07                	jg     800fa0 <vsnprintf+0x34>
		return -E_INVAL;
  800f99:	b8 03 00 00 00       	mov    $0x3,%eax
  800f9e:	eb 20                	jmp    800fc0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800fa0:	ff 75 14             	pushl  0x14(%ebp)
  800fa3:	ff 75 10             	pushl  0x10(%ebp)
  800fa6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800fa9:	50                   	push   %eax
  800faa:	68 36 0f 80 00       	push   $0x800f36
  800faf:	e8 80 fb ff ff       	call   800b34 <vprintfmt>
  800fb4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800fb7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800fba:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800fbd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800fc0:	c9                   	leave  
  800fc1:	c3                   	ret    

00800fc2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800fc2:	55                   	push   %ebp
  800fc3:	89 e5                	mov    %esp,%ebp
  800fc5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800fc8:	8d 45 10             	lea    0x10(%ebp),%eax
  800fcb:	83 c0 04             	add    $0x4,%eax
  800fce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800fd1:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd4:	ff 75 f4             	pushl  -0xc(%ebp)
  800fd7:	50                   	push   %eax
  800fd8:	ff 75 0c             	pushl  0xc(%ebp)
  800fdb:	ff 75 08             	pushl  0x8(%ebp)
  800fde:	e8 89 ff ff ff       	call   800f6c <vsnprintf>
  800fe3:	83 c4 10             	add    $0x10,%esp
  800fe6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800fe9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fec:	c9                   	leave  
  800fed:	c3                   	ret    

00800fee <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800fee:	55                   	push   %ebp
  800fef:	89 e5                	mov    %esp,%ebp
  800ff1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ff4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ffb:	eb 06                	jmp    801003 <strlen+0x15>
		n++;
  800ffd:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801000:	ff 45 08             	incl   0x8(%ebp)
  801003:	8b 45 08             	mov    0x8(%ebp),%eax
  801006:	8a 00                	mov    (%eax),%al
  801008:	84 c0                	test   %al,%al
  80100a:	75 f1                	jne    800ffd <strlen+0xf>
		n++;
	return n;
  80100c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80100f:	c9                   	leave  
  801010:	c3                   	ret    

00801011 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801011:	55                   	push   %ebp
  801012:	89 e5                	mov    %esp,%ebp
  801014:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801017:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80101e:	eb 09                	jmp    801029 <strnlen+0x18>
		n++;
  801020:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801023:	ff 45 08             	incl   0x8(%ebp)
  801026:	ff 4d 0c             	decl   0xc(%ebp)
  801029:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80102d:	74 09                	je     801038 <strnlen+0x27>
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
  801032:	8a 00                	mov    (%eax),%al
  801034:	84 c0                	test   %al,%al
  801036:	75 e8                	jne    801020 <strnlen+0xf>
		n++;
	return n;
  801038:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80103b:	c9                   	leave  
  80103c:	c3                   	ret    

0080103d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80103d:	55                   	push   %ebp
  80103e:	89 e5                	mov    %esp,%ebp
  801040:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801043:	8b 45 08             	mov    0x8(%ebp),%eax
  801046:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801049:	90                   	nop
  80104a:	8b 45 08             	mov    0x8(%ebp),%eax
  80104d:	8d 50 01             	lea    0x1(%eax),%edx
  801050:	89 55 08             	mov    %edx,0x8(%ebp)
  801053:	8b 55 0c             	mov    0xc(%ebp),%edx
  801056:	8d 4a 01             	lea    0x1(%edx),%ecx
  801059:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80105c:	8a 12                	mov    (%edx),%dl
  80105e:	88 10                	mov    %dl,(%eax)
  801060:	8a 00                	mov    (%eax),%al
  801062:	84 c0                	test   %al,%al
  801064:	75 e4                	jne    80104a <strcpy+0xd>
		/* do nothing */;
	return ret;
  801066:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801069:	c9                   	leave  
  80106a:	c3                   	ret    

0080106b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80106b:	55                   	push   %ebp
  80106c:	89 e5                	mov    %esp,%ebp
  80106e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801071:	8b 45 08             	mov    0x8(%ebp),%eax
  801074:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801077:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80107e:	eb 1f                	jmp    80109f <strncpy+0x34>
		*dst++ = *src;
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
  801083:	8d 50 01             	lea    0x1(%eax),%edx
  801086:	89 55 08             	mov    %edx,0x8(%ebp)
  801089:	8b 55 0c             	mov    0xc(%ebp),%edx
  80108c:	8a 12                	mov    (%edx),%dl
  80108e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801090:	8b 45 0c             	mov    0xc(%ebp),%eax
  801093:	8a 00                	mov    (%eax),%al
  801095:	84 c0                	test   %al,%al
  801097:	74 03                	je     80109c <strncpy+0x31>
			src++;
  801099:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80109c:	ff 45 fc             	incl   -0x4(%ebp)
  80109f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8010a5:	72 d9                	jb     801080 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8010a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8010aa:	c9                   	leave  
  8010ab:	c3                   	ret    

008010ac <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8010ac:	55                   	push   %ebp
  8010ad:	89 e5                	mov    %esp,%ebp
  8010af:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8010b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8010b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010bc:	74 30                	je     8010ee <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8010be:	eb 16                	jmp    8010d6 <strlcpy+0x2a>
			*dst++ = *src++;
  8010c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c3:	8d 50 01             	lea    0x1(%eax),%edx
  8010c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8010c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010cc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010cf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8010d2:	8a 12                	mov    (%edx),%dl
  8010d4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8010d6:	ff 4d 10             	decl   0x10(%ebp)
  8010d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010dd:	74 09                	je     8010e8 <strlcpy+0x3c>
  8010df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e2:	8a 00                	mov    (%eax),%al
  8010e4:	84 c0                	test   %al,%al
  8010e6:	75 d8                	jne    8010c0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8010ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8010f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f4:	29 c2                	sub    %eax,%edx
  8010f6:	89 d0                	mov    %edx,%eax
}
  8010f8:	c9                   	leave  
  8010f9:	c3                   	ret    

008010fa <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8010fa:	55                   	push   %ebp
  8010fb:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8010fd:	eb 06                	jmp    801105 <strcmp+0xb>
		p++, q++;
  8010ff:	ff 45 08             	incl   0x8(%ebp)
  801102:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	8a 00                	mov    (%eax),%al
  80110a:	84 c0                	test   %al,%al
  80110c:	74 0e                	je     80111c <strcmp+0x22>
  80110e:	8b 45 08             	mov    0x8(%ebp),%eax
  801111:	8a 10                	mov    (%eax),%dl
  801113:	8b 45 0c             	mov    0xc(%ebp),%eax
  801116:	8a 00                	mov    (%eax),%al
  801118:	38 c2                	cmp    %al,%dl
  80111a:	74 e3                	je     8010ff <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80111c:	8b 45 08             	mov    0x8(%ebp),%eax
  80111f:	8a 00                	mov    (%eax),%al
  801121:	0f b6 d0             	movzbl %al,%edx
  801124:	8b 45 0c             	mov    0xc(%ebp),%eax
  801127:	8a 00                	mov    (%eax),%al
  801129:	0f b6 c0             	movzbl %al,%eax
  80112c:	29 c2                	sub    %eax,%edx
  80112e:	89 d0                	mov    %edx,%eax
}
  801130:	5d                   	pop    %ebp
  801131:	c3                   	ret    

00801132 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801132:	55                   	push   %ebp
  801133:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801135:	eb 09                	jmp    801140 <strncmp+0xe>
		n--, p++, q++;
  801137:	ff 4d 10             	decl   0x10(%ebp)
  80113a:	ff 45 08             	incl   0x8(%ebp)
  80113d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801140:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801144:	74 17                	je     80115d <strncmp+0x2b>
  801146:	8b 45 08             	mov    0x8(%ebp),%eax
  801149:	8a 00                	mov    (%eax),%al
  80114b:	84 c0                	test   %al,%al
  80114d:	74 0e                	je     80115d <strncmp+0x2b>
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
  801152:	8a 10                	mov    (%eax),%dl
  801154:	8b 45 0c             	mov    0xc(%ebp),%eax
  801157:	8a 00                	mov    (%eax),%al
  801159:	38 c2                	cmp    %al,%dl
  80115b:	74 da                	je     801137 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80115d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801161:	75 07                	jne    80116a <strncmp+0x38>
		return 0;
  801163:	b8 00 00 00 00       	mov    $0x0,%eax
  801168:	eb 14                	jmp    80117e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80116a:	8b 45 08             	mov    0x8(%ebp),%eax
  80116d:	8a 00                	mov    (%eax),%al
  80116f:	0f b6 d0             	movzbl %al,%edx
  801172:	8b 45 0c             	mov    0xc(%ebp),%eax
  801175:	8a 00                	mov    (%eax),%al
  801177:	0f b6 c0             	movzbl %al,%eax
  80117a:	29 c2                	sub    %eax,%edx
  80117c:	89 d0                	mov    %edx,%eax
}
  80117e:	5d                   	pop    %ebp
  80117f:	c3                   	ret    

00801180 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801180:	55                   	push   %ebp
  801181:	89 e5                	mov    %esp,%ebp
  801183:	83 ec 04             	sub    $0x4,%esp
  801186:	8b 45 0c             	mov    0xc(%ebp),%eax
  801189:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80118c:	eb 12                	jmp    8011a0 <strchr+0x20>
		if (*s == c)
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	8a 00                	mov    (%eax),%al
  801193:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801196:	75 05                	jne    80119d <strchr+0x1d>
			return (char *) s;
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	eb 11                	jmp    8011ae <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80119d:	ff 45 08             	incl   0x8(%ebp)
  8011a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a3:	8a 00                	mov    (%eax),%al
  8011a5:	84 c0                	test   %al,%al
  8011a7:	75 e5                	jne    80118e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8011a9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011ae:	c9                   	leave  
  8011af:	c3                   	ret    

008011b0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8011b0:	55                   	push   %ebp
  8011b1:	89 e5                	mov    %esp,%ebp
  8011b3:	83 ec 04             	sub    $0x4,%esp
  8011b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8011bc:	eb 0d                	jmp    8011cb <strfind+0x1b>
		if (*s == c)
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8011c6:	74 0e                	je     8011d6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8011c8:	ff 45 08             	incl   0x8(%ebp)
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	84 c0                	test   %al,%al
  8011d2:	75 ea                	jne    8011be <strfind+0xe>
  8011d4:	eb 01                	jmp    8011d7 <strfind+0x27>
		if (*s == c)
			break;
  8011d6:	90                   	nop
	return (char *) s;
  8011d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011da:	c9                   	leave  
  8011db:	c3                   	ret    

008011dc <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8011dc:	55                   	push   %ebp
  8011dd:	89 e5                	mov    %esp,%ebp
  8011df:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8011e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8011e8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011ec:	76 63                	jbe    801251 <memset+0x75>
		uint64 data_block = c;
  8011ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f1:	99                   	cltd   
  8011f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f5:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8011f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011fe:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801202:	c1 e0 08             	shl    $0x8,%eax
  801205:	09 45 f0             	or     %eax,-0x10(%ebp)
  801208:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80120b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80120e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801211:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801215:	c1 e0 10             	shl    $0x10,%eax
  801218:	09 45 f0             	or     %eax,-0x10(%ebp)
  80121b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80121e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801221:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801224:	89 c2                	mov    %eax,%edx
  801226:	b8 00 00 00 00       	mov    $0x0,%eax
  80122b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80122e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801231:	eb 18                	jmp    80124b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801233:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801236:	8d 41 08             	lea    0x8(%ecx),%eax
  801239:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80123c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80123f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801242:	89 01                	mov    %eax,(%ecx)
  801244:	89 51 04             	mov    %edx,0x4(%ecx)
  801247:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80124b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80124f:	77 e2                	ja     801233 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801251:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801255:	74 23                	je     80127a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801257:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80125a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80125d:	eb 0e                	jmp    80126d <memset+0x91>
			*p8++ = (uint8)c;
  80125f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801262:	8d 50 01             	lea    0x1(%eax),%edx
  801265:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801268:	8b 55 0c             	mov    0xc(%ebp),%edx
  80126b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80126d:	8b 45 10             	mov    0x10(%ebp),%eax
  801270:	8d 50 ff             	lea    -0x1(%eax),%edx
  801273:	89 55 10             	mov    %edx,0x10(%ebp)
  801276:	85 c0                	test   %eax,%eax
  801278:	75 e5                	jne    80125f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80127a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80127d:	c9                   	leave  
  80127e:	c3                   	ret    

0080127f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80127f:	55                   	push   %ebp
  801280:	89 e5                	mov    %esp,%ebp
  801282:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801285:	8b 45 0c             	mov    0xc(%ebp),%eax
  801288:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80128b:	8b 45 08             	mov    0x8(%ebp),%eax
  80128e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801291:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801295:	76 24                	jbe    8012bb <memcpy+0x3c>
		while(n >= 8){
  801297:	eb 1c                	jmp    8012b5 <memcpy+0x36>
			*d64 = *s64;
  801299:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80129c:	8b 50 04             	mov    0x4(%eax),%edx
  80129f:	8b 00                	mov    (%eax),%eax
  8012a1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8012a4:	89 01                	mov    %eax,(%ecx)
  8012a6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8012a9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8012ad:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8012b1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8012b5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8012b9:	77 de                	ja     801299 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8012bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012bf:	74 31                	je     8012f2 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8012c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8012c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8012cd:	eb 16                	jmp    8012e5 <memcpy+0x66>
			*d8++ = *s8++;
  8012cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8012d2:	8d 50 01             	lea    0x1(%eax),%edx
  8012d5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8012d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012db:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012de:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8012e1:	8a 12                	mov    (%edx),%dl
  8012e3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8012e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8012e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012eb:	89 55 10             	mov    %edx,0x10(%ebp)
  8012ee:	85 c0                	test   %eax,%eax
  8012f0:	75 dd                	jne    8012cf <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8012f2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012f5:	c9                   	leave  
  8012f6:	c3                   	ret    

008012f7 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8012f7:	55                   	push   %ebp
  8012f8:	89 e5                	mov    %esp,%ebp
  8012fa:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8012fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801300:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801309:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80130c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80130f:	73 50                	jae    801361 <memmove+0x6a>
  801311:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801314:	8b 45 10             	mov    0x10(%ebp),%eax
  801317:	01 d0                	add    %edx,%eax
  801319:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80131c:	76 43                	jbe    801361 <memmove+0x6a>
		s += n;
  80131e:	8b 45 10             	mov    0x10(%ebp),%eax
  801321:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801324:	8b 45 10             	mov    0x10(%ebp),%eax
  801327:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80132a:	eb 10                	jmp    80133c <memmove+0x45>
			*--d = *--s;
  80132c:	ff 4d f8             	decl   -0x8(%ebp)
  80132f:	ff 4d fc             	decl   -0x4(%ebp)
  801332:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801335:	8a 10                	mov    (%eax),%dl
  801337:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80133a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80133c:	8b 45 10             	mov    0x10(%ebp),%eax
  80133f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801342:	89 55 10             	mov    %edx,0x10(%ebp)
  801345:	85 c0                	test   %eax,%eax
  801347:	75 e3                	jne    80132c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801349:	eb 23                	jmp    80136e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80134b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80134e:	8d 50 01             	lea    0x1(%eax),%edx
  801351:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801354:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801357:	8d 4a 01             	lea    0x1(%edx),%ecx
  80135a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80135d:	8a 12                	mov    (%edx),%dl
  80135f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801361:	8b 45 10             	mov    0x10(%ebp),%eax
  801364:	8d 50 ff             	lea    -0x1(%eax),%edx
  801367:	89 55 10             	mov    %edx,0x10(%ebp)
  80136a:	85 c0                	test   %eax,%eax
  80136c:	75 dd                	jne    80134b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80136e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801371:	c9                   	leave  
  801372:	c3                   	ret    

00801373 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801373:	55                   	push   %ebp
  801374:	89 e5                	mov    %esp,%ebp
  801376:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80137f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801382:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801385:	eb 2a                	jmp    8013b1 <memcmp+0x3e>
		if (*s1 != *s2)
  801387:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80138a:	8a 10                	mov    (%eax),%dl
  80138c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80138f:	8a 00                	mov    (%eax),%al
  801391:	38 c2                	cmp    %al,%dl
  801393:	74 16                	je     8013ab <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801395:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801398:	8a 00                	mov    (%eax),%al
  80139a:	0f b6 d0             	movzbl %al,%edx
  80139d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a0:	8a 00                	mov    (%eax),%al
  8013a2:	0f b6 c0             	movzbl %al,%eax
  8013a5:	29 c2                	sub    %eax,%edx
  8013a7:	89 d0                	mov    %edx,%eax
  8013a9:	eb 18                	jmp    8013c3 <memcmp+0x50>
		s1++, s2++;
  8013ab:	ff 45 fc             	incl   -0x4(%ebp)
  8013ae:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8013b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8013b7:	89 55 10             	mov    %edx,0x10(%ebp)
  8013ba:	85 c0                	test   %eax,%eax
  8013bc:	75 c9                	jne    801387 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8013be:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013c3:	c9                   	leave  
  8013c4:	c3                   	ret    

008013c5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8013c5:	55                   	push   %ebp
  8013c6:	89 e5                	mov    %esp,%ebp
  8013c8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8013cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8013ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d1:	01 d0                	add    %edx,%eax
  8013d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8013d6:	eb 15                	jmp    8013ed <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013db:	8a 00                	mov    (%eax),%al
  8013dd:	0f b6 d0             	movzbl %al,%edx
  8013e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e3:	0f b6 c0             	movzbl %al,%eax
  8013e6:	39 c2                	cmp    %eax,%edx
  8013e8:	74 0d                	je     8013f7 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8013ea:	ff 45 08             	incl   0x8(%ebp)
  8013ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8013f3:	72 e3                	jb     8013d8 <memfind+0x13>
  8013f5:	eb 01                	jmp    8013f8 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8013f7:	90                   	nop
	return (void *) s;
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013fb:	c9                   	leave  
  8013fc:	c3                   	ret    

008013fd <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8013fd:	55                   	push   %ebp
  8013fe:	89 e5                	mov    %esp,%ebp
  801400:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801403:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80140a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801411:	eb 03                	jmp    801416 <strtol+0x19>
		s++;
  801413:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801416:	8b 45 08             	mov    0x8(%ebp),%eax
  801419:	8a 00                	mov    (%eax),%al
  80141b:	3c 20                	cmp    $0x20,%al
  80141d:	74 f4                	je     801413 <strtol+0x16>
  80141f:	8b 45 08             	mov    0x8(%ebp),%eax
  801422:	8a 00                	mov    (%eax),%al
  801424:	3c 09                	cmp    $0x9,%al
  801426:	74 eb                	je     801413 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	8a 00                	mov    (%eax),%al
  80142d:	3c 2b                	cmp    $0x2b,%al
  80142f:	75 05                	jne    801436 <strtol+0x39>
		s++;
  801431:	ff 45 08             	incl   0x8(%ebp)
  801434:	eb 13                	jmp    801449 <strtol+0x4c>
	else if (*s == '-')
  801436:	8b 45 08             	mov    0x8(%ebp),%eax
  801439:	8a 00                	mov    (%eax),%al
  80143b:	3c 2d                	cmp    $0x2d,%al
  80143d:	75 0a                	jne    801449 <strtol+0x4c>
		s++, neg = 1;
  80143f:	ff 45 08             	incl   0x8(%ebp)
  801442:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801449:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144d:	74 06                	je     801455 <strtol+0x58>
  80144f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801453:	75 20                	jne    801475 <strtol+0x78>
  801455:	8b 45 08             	mov    0x8(%ebp),%eax
  801458:	8a 00                	mov    (%eax),%al
  80145a:	3c 30                	cmp    $0x30,%al
  80145c:	75 17                	jne    801475 <strtol+0x78>
  80145e:	8b 45 08             	mov    0x8(%ebp),%eax
  801461:	40                   	inc    %eax
  801462:	8a 00                	mov    (%eax),%al
  801464:	3c 78                	cmp    $0x78,%al
  801466:	75 0d                	jne    801475 <strtol+0x78>
		s += 2, base = 16;
  801468:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80146c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801473:	eb 28                	jmp    80149d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801475:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801479:	75 15                	jne    801490 <strtol+0x93>
  80147b:	8b 45 08             	mov    0x8(%ebp),%eax
  80147e:	8a 00                	mov    (%eax),%al
  801480:	3c 30                	cmp    $0x30,%al
  801482:	75 0c                	jne    801490 <strtol+0x93>
		s++, base = 8;
  801484:	ff 45 08             	incl   0x8(%ebp)
  801487:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80148e:	eb 0d                	jmp    80149d <strtol+0xa0>
	else if (base == 0)
  801490:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801494:	75 07                	jne    80149d <strtol+0xa0>
		base = 10;
  801496:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	8a 00                	mov    (%eax),%al
  8014a2:	3c 2f                	cmp    $0x2f,%al
  8014a4:	7e 19                	jle    8014bf <strtol+0xc2>
  8014a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a9:	8a 00                	mov    (%eax),%al
  8014ab:	3c 39                	cmp    $0x39,%al
  8014ad:	7f 10                	jg     8014bf <strtol+0xc2>
			dig = *s - '0';
  8014af:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b2:	8a 00                	mov    (%eax),%al
  8014b4:	0f be c0             	movsbl %al,%eax
  8014b7:	83 e8 30             	sub    $0x30,%eax
  8014ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014bd:	eb 42                	jmp    801501 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	8a 00                	mov    (%eax),%al
  8014c4:	3c 60                	cmp    $0x60,%al
  8014c6:	7e 19                	jle    8014e1 <strtol+0xe4>
  8014c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cb:	8a 00                	mov    (%eax),%al
  8014cd:	3c 7a                	cmp    $0x7a,%al
  8014cf:	7f 10                	jg     8014e1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8014d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d4:	8a 00                	mov    (%eax),%al
  8014d6:	0f be c0             	movsbl %al,%eax
  8014d9:	83 e8 57             	sub    $0x57,%eax
  8014dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014df:	eb 20                	jmp    801501 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8014e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e4:	8a 00                	mov    (%eax),%al
  8014e6:	3c 40                	cmp    $0x40,%al
  8014e8:	7e 39                	jle    801523 <strtol+0x126>
  8014ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ed:	8a 00                	mov    (%eax),%al
  8014ef:	3c 5a                	cmp    $0x5a,%al
  8014f1:	7f 30                	jg     801523 <strtol+0x126>
			dig = *s - 'A' + 10;
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	8a 00                	mov    (%eax),%al
  8014f8:	0f be c0             	movsbl %al,%eax
  8014fb:	83 e8 37             	sub    $0x37,%eax
  8014fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801501:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801504:	3b 45 10             	cmp    0x10(%ebp),%eax
  801507:	7d 19                	jge    801522 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801509:	ff 45 08             	incl   0x8(%ebp)
  80150c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80150f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801513:	89 c2                	mov    %eax,%edx
  801515:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801518:	01 d0                	add    %edx,%eax
  80151a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80151d:	e9 7b ff ff ff       	jmp    80149d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801522:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801523:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801527:	74 08                	je     801531 <strtol+0x134>
		*endptr = (char *) s;
  801529:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152c:	8b 55 08             	mov    0x8(%ebp),%edx
  80152f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801531:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801535:	74 07                	je     80153e <strtol+0x141>
  801537:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80153a:	f7 d8                	neg    %eax
  80153c:	eb 03                	jmp    801541 <strtol+0x144>
  80153e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801541:	c9                   	leave  
  801542:	c3                   	ret    

00801543 <ltostr>:

void
ltostr(long value, char *str)
{
  801543:	55                   	push   %ebp
  801544:	89 e5                	mov    %esp,%ebp
  801546:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801549:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801550:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801557:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80155b:	79 13                	jns    801570 <ltostr+0x2d>
	{
		neg = 1;
  80155d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801564:	8b 45 0c             	mov    0xc(%ebp),%eax
  801567:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80156a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80156d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801570:	8b 45 08             	mov    0x8(%ebp),%eax
  801573:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801578:	99                   	cltd   
  801579:	f7 f9                	idiv   %ecx
  80157b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80157e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801581:	8d 50 01             	lea    0x1(%eax),%edx
  801584:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801587:	89 c2                	mov    %eax,%edx
  801589:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158c:	01 d0                	add    %edx,%eax
  80158e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801591:	83 c2 30             	add    $0x30,%edx
  801594:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801596:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801599:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80159e:	f7 e9                	imul   %ecx
  8015a0:	c1 fa 02             	sar    $0x2,%edx
  8015a3:	89 c8                	mov    %ecx,%eax
  8015a5:	c1 f8 1f             	sar    $0x1f,%eax
  8015a8:	29 c2                	sub    %eax,%edx
  8015aa:	89 d0                	mov    %edx,%eax
  8015ac:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8015af:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015b3:	75 bb                	jne    801570 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8015b5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8015bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015bf:	48                   	dec    %eax
  8015c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8015c3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8015c7:	74 3d                	je     801606 <ltostr+0xc3>
		start = 1 ;
  8015c9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8015d0:	eb 34                	jmp    801606 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8015d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d8:	01 d0                	add    %edx,%eax
  8015da:	8a 00                	mov    (%eax),%al
  8015dc:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8015df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e5:	01 c2                	add    %eax,%edx
  8015e7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8015ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ed:	01 c8                	add    %ecx,%eax
  8015ef:	8a 00                	mov    (%eax),%al
  8015f1:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8015f3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8015f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f9:	01 c2                	add    %eax,%edx
  8015fb:	8a 45 eb             	mov    -0x15(%ebp),%al
  8015fe:	88 02                	mov    %al,(%edx)
		start++ ;
  801600:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801603:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801606:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801609:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80160c:	7c c4                	jl     8015d2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80160e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801611:	8b 45 0c             	mov    0xc(%ebp),%eax
  801614:	01 d0                	add    %edx,%eax
  801616:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801619:	90                   	nop
  80161a:	c9                   	leave  
  80161b:	c3                   	ret    

0080161c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80161c:	55                   	push   %ebp
  80161d:	89 e5                	mov    %esp,%ebp
  80161f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801622:	ff 75 08             	pushl  0x8(%ebp)
  801625:	e8 c4 f9 ff ff       	call   800fee <strlen>
  80162a:	83 c4 04             	add    $0x4,%esp
  80162d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801630:	ff 75 0c             	pushl  0xc(%ebp)
  801633:	e8 b6 f9 ff ff       	call   800fee <strlen>
  801638:	83 c4 04             	add    $0x4,%esp
  80163b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80163e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801645:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80164c:	eb 17                	jmp    801665 <strcconcat+0x49>
		final[s] = str1[s] ;
  80164e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801651:	8b 45 10             	mov    0x10(%ebp),%eax
  801654:	01 c2                	add    %eax,%edx
  801656:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801659:	8b 45 08             	mov    0x8(%ebp),%eax
  80165c:	01 c8                	add    %ecx,%eax
  80165e:	8a 00                	mov    (%eax),%al
  801660:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801662:	ff 45 fc             	incl   -0x4(%ebp)
  801665:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801668:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80166b:	7c e1                	jl     80164e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80166d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801674:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80167b:	eb 1f                	jmp    80169c <strcconcat+0x80>
		final[s++] = str2[i] ;
  80167d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801680:	8d 50 01             	lea    0x1(%eax),%edx
  801683:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801686:	89 c2                	mov    %eax,%edx
  801688:	8b 45 10             	mov    0x10(%ebp),%eax
  80168b:	01 c2                	add    %eax,%edx
  80168d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801690:	8b 45 0c             	mov    0xc(%ebp),%eax
  801693:	01 c8                	add    %ecx,%eax
  801695:	8a 00                	mov    (%eax),%al
  801697:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801699:	ff 45 f8             	incl   -0x8(%ebp)
  80169c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80169f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8016a2:	7c d9                	jl     80167d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8016a4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8016aa:	01 d0                	add    %edx,%eax
  8016ac:	c6 00 00             	movb   $0x0,(%eax)
}
  8016af:	90                   	nop
  8016b0:	c9                   	leave  
  8016b1:	c3                   	ret    

008016b2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8016b2:	55                   	push   %ebp
  8016b3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8016b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8016b8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8016be:	8b 45 14             	mov    0x14(%ebp),%eax
  8016c1:	8b 00                	mov    (%eax),%eax
  8016c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8016cd:	01 d0                	add    %edx,%eax
  8016cf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016d5:	eb 0c                	jmp    8016e3 <strsplit+0x31>
			*string++ = 0;
  8016d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016da:	8d 50 01             	lea    0x1(%eax),%edx
  8016dd:	89 55 08             	mov    %edx,0x8(%ebp)
  8016e0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e6:	8a 00                	mov    (%eax),%al
  8016e8:	84 c0                	test   %al,%al
  8016ea:	74 18                	je     801704 <strsplit+0x52>
  8016ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ef:	8a 00                	mov    (%eax),%al
  8016f1:	0f be c0             	movsbl %al,%eax
  8016f4:	50                   	push   %eax
  8016f5:	ff 75 0c             	pushl  0xc(%ebp)
  8016f8:	e8 83 fa ff ff       	call   801180 <strchr>
  8016fd:	83 c4 08             	add    $0x8,%esp
  801700:	85 c0                	test   %eax,%eax
  801702:	75 d3                	jne    8016d7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801704:	8b 45 08             	mov    0x8(%ebp),%eax
  801707:	8a 00                	mov    (%eax),%al
  801709:	84 c0                	test   %al,%al
  80170b:	74 5a                	je     801767 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80170d:	8b 45 14             	mov    0x14(%ebp),%eax
  801710:	8b 00                	mov    (%eax),%eax
  801712:	83 f8 0f             	cmp    $0xf,%eax
  801715:	75 07                	jne    80171e <strsplit+0x6c>
		{
			return 0;
  801717:	b8 00 00 00 00       	mov    $0x0,%eax
  80171c:	eb 66                	jmp    801784 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80171e:	8b 45 14             	mov    0x14(%ebp),%eax
  801721:	8b 00                	mov    (%eax),%eax
  801723:	8d 48 01             	lea    0x1(%eax),%ecx
  801726:	8b 55 14             	mov    0x14(%ebp),%edx
  801729:	89 0a                	mov    %ecx,(%edx)
  80172b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801732:	8b 45 10             	mov    0x10(%ebp),%eax
  801735:	01 c2                	add    %eax,%edx
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80173c:	eb 03                	jmp    801741 <strsplit+0x8f>
			string++;
  80173e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	8a 00                	mov    (%eax),%al
  801746:	84 c0                	test   %al,%al
  801748:	74 8b                	je     8016d5 <strsplit+0x23>
  80174a:	8b 45 08             	mov    0x8(%ebp),%eax
  80174d:	8a 00                	mov    (%eax),%al
  80174f:	0f be c0             	movsbl %al,%eax
  801752:	50                   	push   %eax
  801753:	ff 75 0c             	pushl  0xc(%ebp)
  801756:	e8 25 fa ff ff       	call   801180 <strchr>
  80175b:	83 c4 08             	add    $0x8,%esp
  80175e:	85 c0                	test   %eax,%eax
  801760:	74 dc                	je     80173e <strsplit+0x8c>
			string++;
	}
  801762:	e9 6e ff ff ff       	jmp    8016d5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801767:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801768:	8b 45 14             	mov    0x14(%ebp),%eax
  80176b:	8b 00                	mov    (%eax),%eax
  80176d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801774:	8b 45 10             	mov    0x10(%ebp),%eax
  801777:	01 d0                	add    %edx,%eax
  801779:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80177f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801784:	c9                   	leave  
  801785:	c3                   	ret    

00801786 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801786:	55                   	push   %ebp
  801787:	89 e5                	mov    %esp,%ebp
  801789:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80178c:	8b 45 08             	mov    0x8(%ebp),%eax
  80178f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801792:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801799:	eb 4a                	jmp    8017e5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80179b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80179e:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a1:	01 c2                	add    %eax,%edx
  8017a3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a9:	01 c8                	add    %ecx,%eax
  8017ab:	8a 00                	mov    (%eax),%al
  8017ad:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8017af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017b5:	01 d0                	add    %edx,%eax
  8017b7:	8a 00                	mov    (%eax),%al
  8017b9:	3c 40                	cmp    $0x40,%al
  8017bb:	7e 25                	jle    8017e2 <str2lower+0x5c>
  8017bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c3:	01 d0                	add    %edx,%eax
  8017c5:	8a 00                	mov    (%eax),%al
  8017c7:	3c 5a                	cmp    $0x5a,%al
  8017c9:	7f 17                	jg     8017e2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8017cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d1:	01 d0                	add    %edx,%eax
  8017d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017d6:	8b 55 08             	mov    0x8(%ebp),%edx
  8017d9:	01 ca                	add    %ecx,%edx
  8017db:	8a 12                	mov    (%edx),%dl
  8017dd:	83 c2 20             	add    $0x20,%edx
  8017e0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8017e2:	ff 45 fc             	incl   -0x4(%ebp)
  8017e5:	ff 75 0c             	pushl  0xc(%ebp)
  8017e8:	e8 01 f8 ff ff       	call   800fee <strlen>
  8017ed:	83 c4 04             	add    $0x4,%esp
  8017f0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017f3:	7f a6                	jg     80179b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8017f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
  8017fd:	57                   	push   %edi
  8017fe:	56                   	push   %esi
  8017ff:	53                   	push   %ebx
  801800:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801803:	8b 45 08             	mov    0x8(%ebp),%eax
  801806:	8b 55 0c             	mov    0xc(%ebp),%edx
  801809:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80180c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80180f:	8b 7d 18             	mov    0x18(%ebp),%edi
  801812:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801815:	cd 30                	int    $0x30
  801817:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80181a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80181d:	83 c4 10             	add    $0x10,%esp
  801820:	5b                   	pop    %ebx
  801821:	5e                   	pop    %esi
  801822:	5f                   	pop    %edi
  801823:	5d                   	pop    %ebp
  801824:	c3                   	ret    

00801825 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801825:	55                   	push   %ebp
  801826:	89 e5                	mov    %esp,%ebp
  801828:	83 ec 04             	sub    $0x4,%esp
  80182b:	8b 45 10             	mov    0x10(%ebp),%eax
  80182e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801831:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801834:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	6a 00                	push   $0x0
  80183d:	51                   	push   %ecx
  80183e:	52                   	push   %edx
  80183f:	ff 75 0c             	pushl  0xc(%ebp)
  801842:	50                   	push   %eax
  801843:	6a 00                	push   $0x0
  801845:	e8 b0 ff ff ff       	call   8017fa <syscall>
  80184a:	83 c4 18             	add    $0x18,%esp
}
  80184d:	90                   	nop
  80184e:	c9                   	leave  
  80184f:	c3                   	ret    

00801850 <sys_cgetc>:

int
sys_cgetc(void)
{
  801850:	55                   	push   %ebp
  801851:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 02                	push   $0x2
  80185f:	e8 96 ff ff ff       	call   8017fa <syscall>
  801864:	83 c4 18             	add    $0x18,%esp
}
  801867:	c9                   	leave  
  801868:	c3                   	ret    

00801869 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801869:	55                   	push   %ebp
  80186a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	6a 03                	push   $0x3
  801878:	e8 7d ff ff ff       	call   8017fa <syscall>
  80187d:	83 c4 18             	add    $0x18,%esp
}
  801880:	90                   	nop
  801881:	c9                   	leave  
  801882:	c3                   	ret    

00801883 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801883:	55                   	push   %ebp
  801884:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 04                	push   $0x4
  801892:	e8 63 ff ff ff       	call   8017fa <syscall>
  801897:	83 c4 18             	add    $0x18,%esp
}
  80189a:	90                   	nop
  80189b:	c9                   	leave  
  80189c:	c3                   	ret    

0080189d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80189d:	55                   	push   %ebp
  80189e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8018a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 00                	push   $0x0
  8018ac:	52                   	push   %edx
  8018ad:	50                   	push   %eax
  8018ae:	6a 08                	push   $0x8
  8018b0:	e8 45 ff ff ff       	call   8017fa <syscall>
  8018b5:	83 c4 18             	add    $0x18,%esp
}
  8018b8:	c9                   	leave  
  8018b9:	c3                   	ret    

008018ba <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8018ba:	55                   	push   %ebp
  8018bb:	89 e5                	mov    %esp,%ebp
  8018bd:	56                   	push   %esi
  8018be:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8018bf:	8b 75 18             	mov    0x18(%ebp),%esi
  8018c2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018c5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ce:	56                   	push   %esi
  8018cf:	53                   	push   %ebx
  8018d0:	51                   	push   %ecx
  8018d1:	52                   	push   %edx
  8018d2:	50                   	push   %eax
  8018d3:	6a 09                	push   $0x9
  8018d5:	e8 20 ff ff ff       	call   8017fa <syscall>
  8018da:	83 c4 18             	add    $0x18,%esp
}
  8018dd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8018e0:	5b                   	pop    %ebx
  8018e1:	5e                   	pop    %esi
  8018e2:	5d                   	pop    %ebp
  8018e3:	c3                   	ret    

008018e4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8018e4:	55                   	push   %ebp
  8018e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	ff 75 08             	pushl  0x8(%ebp)
  8018f2:	6a 0a                	push   $0xa
  8018f4:	e8 01 ff ff ff       	call   8017fa <syscall>
  8018f9:	83 c4 18             	add    $0x18,%esp
}
  8018fc:	c9                   	leave  
  8018fd:	c3                   	ret    

008018fe <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8018fe:	55                   	push   %ebp
  8018ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801901:	6a 00                	push   $0x0
  801903:	6a 00                	push   $0x0
  801905:	6a 00                	push   $0x0
  801907:	ff 75 0c             	pushl  0xc(%ebp)
  80190a:	ff 75 08             	pushl  0x8(%ebp)
  80190d:	6a 0b                	push   $0xb
  80190f:	e8 e6 fe ff ff       	call   8017fa <syscall>
  801914:	83 c4 18             	add    $0x18,%esp
}
  801917:	c9                   	leave  
  801918:	c3                   	ret    

00801919 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801919:	55                   	push   %ebp
  80191a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80191c:	6a 00                	push   $0x0
  80191e:	6a 00                	push   $0x0
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 0c                	push   $0xc
  801928:	e8 cd fe ff ff       	call   8017fa <syscall>
  80192d:	83 c4 18             	add    $0x18,%esp
}
  801930:	c9                   	leave  
  801931:	c3                   	ret    

00801932 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801932:	55                   	push   %ebp
  801933:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801935:	6a 00                	push   $0x0
  801937:	6a 00                	push   $0x0
  801939:	6a 00                	push   $0x0
  80193b:	6a 00                	push   $0x0
  80193d:	6a 00                	push   $0x0
  80193f:	6a 0d                	push   $0xd
  801941:	e8 b4 fe ff ff       	call   8017fa <syscall>
  801946:	83 c4 18             	add    $0x18,%esp
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	6a 00                	push   $0x0
  801956:	6a 00                	push   $0x0
  801958:	6a 0e                	push   $0xe
  80195a:	e8 9b fe ff ff       	call   8017fa <syscall>
  80195f:	83 c4 18             	add    $0x18,%esp
}
  801962:	c9                   	leave  
  801963:	c3                   	ret    

00801964 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801964:	55                   	push   %ebp
  801965:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 0f                	push   $0xf
  801973:	e8 82 fe ff ff       	call   8017fa <syscall>
  801978:	83 c4 18             	add    $0x18,%esp
}
  80197b:	c9                   	leave  
  80197c:	c3                   	ret    

0080197d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80197d:	55                   	push   %ebp
  80197e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	ff 75 08             	pushl  0x8(%ebp)
  80198b:	6a 10                	push   $0x10
  80198d:	e8 68 fe ff ff       	call   8017fa <syscall>
  801992:	83 c4 18             	add    $0x18,%esp
}
  801995:	c9                   	leave  
  801996:	c3                   	ret    

00801997 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801997:	55                   	push   %ebp
  801998:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80199a:	6a 00                	push   $0x0
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 11                	push   $0x11
  8019a6:	e8 4f fe ff ff       	call   8017fa <syscall>
  8019ab:	83 c4 18             	add    $0x18,%esp
}
  8019ae:	90                   	nop
  8019af:	c9                   	leave  
  8019b0:	c3                   	ret    

008019b1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8019b1:	55                   	push   %ebp
  8019b2:	89 e5                	mov    %esp,%ebp
  8019b4:	83 ec 04             	sub    $0x4,%esp
  8019b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ba:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8019bd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	50                   	push   %eax
  8019ca:	6a 01                	push   $0x1
  8019cc:	e8 29 fe ff ff       	call   8017fa <syscall>
  8019d1:	83 c4 18             	add    $0x18,%esp
}
  8019d4:	90                   	nop
  8019d5:	c9                   	leave  
  8019d6:	c3                   	ret    

008019d7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8019d7:	55                   	push   %ebp
  8019d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 14                	push   $0x14
  8019e6:	e8 0f fe ff ff       	call   8017fa <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
}
  8019ee:	90                   	nop
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
  8019f4:	83 ec 04             	sub    $0x4,%esp
  8019f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8019fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8019fd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a00:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a04:	8b 45 08             	mov    0x8(%ebp),%eax
  801a07:	6a 00                	push   $0x0
  801a09:	51                   	push   %ecx
  801a0a:	52                   	push   %edx
  801a0b:	ff 75 0c             	pushl  0xc(%ebp)
  801a0e:	50                   	push   %eax
  801a0f:	6a 15                	push   $0x15
  801a11:	e8 e4 fd ff ff       	call   8017fa <syscall>
  801a16:	83 c4 18             	add    $0x18,%esp
}
  801a19:	c9                   	leave  
  801a1a:	c3                   	ret    

00801a1b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801a1b:	55                   	push   %ebp
  801a1c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801a1e:	8b 55 10             	mov    0x10(%ebp),%edx
  801a21:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a24:	6a 00                	push   $0x0
  801a26:	6a 00                	push   $0x0
  801a28:	52                   	push   %edx
  801a29:	50                   	push   %eax
  801a2a:	ff 75 08             	pushl  0x8(%ebp)
  801a2d:	6a 16                	push   $0x16
  801a2f:	e8 c6 fd ff ff       	call   8017fa <syscall>
  801a34:	83 c4 18             	add    $0x18,%esp
}
  801a37:	c9                   	leave  
  801a38:	c3                   	ret    

00801a39 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801a39:	55                   	push   %ebp
  801a3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	52                   	push   %edx
  801a49:	50                   	push   %eax
  801a4a:	6a 17                	push   $0x17
  801a4c:	e8 a9 fd ff ff       	call   8017fa <syscall>
  801a51:	83 c4 18             	add    $0x18,%esp
}
  801a54:	c9                   	leave  
  801a55:	c3                   	ret    

00801a56 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a59:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	6a 00                	push   $0x0
  801a61:	6a 00                	push   $0x0
  801a63:	6a 00                	push   $0x0
  801a65:	52                   	push   %edx
  801a66:	50                   	push   %eax
  801a67:	6a 18                	push   $0x18
  801a69:	e8 8c fd ff ff       	call   8017fa <syscall>
  801a6e:	83 c4 18             	add    $0x18,%esp
}
  801a71:	c9                   	leave  
  801a72:	c3                   	ret    

00801a73 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801a73:	55                   	push   %ebp
  801a74:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801a76:	8b 45 08             	mov    0x8(%ebp),%eax
  801a79:	6a 00                	push   $0x0
  801a7b:	ff 75 14             	pushl  0x14(%ebp)
  801a7e:	ff 75 10             	pushl  0x10(%ebp)
  801a81:	ff 75 0c             	pushl  0xc(%ebp)
  801a84:	50                   	push   %eax
  801a85:	6a 19                	push   $0x19
  801a87:	e8 6e fd ff ff       	call   8017fa <syscall>
  801a8c:	83 c4 18             	add    $0x18,%esp
}
  801a8f:	c9                   	leave  
  801a90:	c3                   	ret    

00801a91 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801a91:	55                   	push   %ebp
  801a92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 00                	push   $0x0
  801a9f:	50                   	push   %eax
  801aa0:	6a 1a                	push   $0x1a
  801aa2:	e8 53 fd ff ff       	call   8017fa <syscall>
  801aa7:	83 c4 18             	add    $0x18,%esp
}
  801aaa:	90                   	nop
  801aab:	c9                   	leave  
  801aac:	c3                   	ret    

00801aad <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801aad:	55                   	push   %ebp
  801aae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 00                	push   $0x0
  801abb:	50                   	push   %eax
  801abc:	6a 1b                	push   $0x1b
  801abe:	e8 37 fd ff ff       	call   8017fa <syscall>
  801ac3:	83 c4 18             	add    $0x18,%esp
}
  801ac6:	c9                   	leave  
  801ac7:	c3                   	ret    

00801ac8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801ac8:	55                   	push   %ebp
  801ac9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801acb:	6a 00                	push   $0x0
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 00                	push   $0x0
  801ad5:	6a 05                	push   $0x5
  801ad7:	e8 1e fd ff ff       	call   8017fa <syscall>
  801adc:	83 c4 18             	add    $0x18,%esp
}
  801adf:	c9                   	leave  
  801ae0:	c3                   	ret    

00801ae1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801ae1:	55                   	push   %ebp
  801ae2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 06                	push   $0x6
  801af0:	e8 05 fd ff ff       	call   8017fa <syscall>
  801af5:	83 c4 18             	add    $0x18,%esp
}
  801af8:	c9                   	leave  
  801af9:	c3                   	ret    

00801afa <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801afa:	55                   	push   %ebp
  801afb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	6a 00                	push   $0x0
  801b07:	6a 07                	push   $0x7
  801b09:	e8 ec fc ff ff       	call   8017fa <syscall>
  801b0e:	83 c4 18             	add    $0x18,%esp
}
  801b11:	c9                   	leave  
  801b12:	c3                   	ret    

00801b13 <sys_exit_env>:


void sys_exit_env(void)
{
  801b13:	55                   	push   %ebp
  801b14:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801b16:	6a 00                	push   $0x0
  801b18:	6a 00                	push   $0x0
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	6a 1c                	push   $0x1c
  801b22:	e8 d3 fc ff ff       	call   8017fa <syscall>
  801b27:	83 c4 18             	add    $0x18,%esp
}
  801b2a:	90                   	nop
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801b30:	6a 00                	push   $0x0
  801b32:	6a 00                	push   $0x0
  801b34:	ff 75 10             	pushl  0x10(%ebp)
  801b37:	ff 75 0c             	pushl  0xc(%ebp)
  801b3a:	ff 75 08             	pushl  0x8(%ebp)
  801b3d:	6a 13                	push   $0x13
  801b3f:	e8 b6 fc ff ff       	call   8017fa <syscall>
  801b44:	83 c4 18             	add    $0x18,%esp
	return ;
  801b47:	90                   	nop
}
  801b48:	c9                   	leave  
  801b49:	c3                   	ret    

00801b4a <sys_rcr2>:
uint32 sys_rcr2()
{
  801b4a:	55                   	push   %ebp
  801b4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801b4d:	6a 00                	push   $0x0
  801b4f:	6a 00                	push   $0x0
  801b51:	6a 00                	push   $0x0
  801b53:	6a 00                	push   $0x0
  801b55:	6a 00                	push   $0x0
  801b57:	6a 1e                	push   $0x1e
  801b59:	e8 9c fc ff ff       	call   8017fa <syscall>
  801b5e:	83 c4 18             	add    $0x18,%esp
}
  801b61:	c9                   	leave  
  801b62:	c3                   	ret    

00801b63 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801b63:	55                   	push   %ebp
  801b64:	89 e5                	mov    %esp,%ebp
  801b66:	83 ec 04             	sub    $0x4,%esp
  801b69:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801b6f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801b73:	6a 00                	push   $0x0
  801b75:	6a 00                	push   $0x0
  801b77:	6a 00                	push   $0x0
  801b79:	6a 00                	push   $0x0
  801b7b:	50                   	push   %eax
  801b7c:	6a 1f                	push   $0x1f
  801b7e:	e8 77 fc ff ff       	call   8017fa <syscall>
  801b83:	83 c4 18             	add    $0x18,%esp
	return ;
  801b86:	90                   	nop
}
  801b87:	c9                   	leave  
  801b88:	c3                   	ret    

00801b89 <rsttst>:
void rsttst()
{
  801b89:	55                   	push   %ebp
  801b8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801b8c:	6a 00                	push   $0x0
  801b8e:	6a 00                	push   $0x0
  801b90:	6a 00                	push   $0x0
  801b92:	6a 00                	push   $0x0
  801b94:	6a 00                	push   $0x0
  801b96:	6a 21                	push   $0x21
  801b98:	e8 5d fc ff ff       	call   8017fa <syscall>
  801b9d:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba0:	90                   	nop
}
  801ba1:	c9                   	leave  
  801ba2:	c3                   	ret    

00801ba3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ba3:	55                   	push   %ebp
  801ba4:	89 e5                	mov    %esp,%ebp
  801ba6:	83 ec 04             	sub    $0x4,%esp
  801ba9:	8b 45 14             	mov    0x14(%ebp),%eax
  801bac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801baf:	8b 55 18             	mov    0x18(%ebp),%edx
  801bb2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801bb6:	52                   	push   %edx
  801bb7:	50                   	push   %eax
  801bb8:	ff 75 10             	pushl  0x10(%ebp)
  801bbb:	ff 75 0c             	pushl  0xc(%ebp)
  801bbe:	ff 75 08             	pushl  0x8(%ebp)
  801bc1:	6a 20                	push   $0x20
  801bc3:	e8 32 fc ff ff       	call   8017fa <syscall>
  801bc8:	83 c4 18             	add    $0x18,%esp
	return ;
  801bcb:	90                   	nop
}
  801bcc:	c9                   	leave  
  801bcd:	c3                   	ret    

00801bce <chktst>:
void chktst(uint32 n)
{
  801bce:	55                   	push   %ebp
  801bcf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 00                	push   $0x0
  801bd5:	6a 00                	push   $0x0
  801bd7:	6a 00                	push   $0x0
  801bd9:	ff 75 08             	pushl  0x8(%ebp)
  801bdc:	6a 22                	push   $0x22
  801bde:	e8 17 fc ff ff       	call   8017fa <syscall>
  801be3:	83 c4 18             	add    $0x18,%esp
	return ;
  801be6:	90                   	nop
}
  801be7:	c9                   	leave  
  801be8:	c3                   	ret    

00801be9 <inctst>:

void inctst()
{
  801be9:	55                   	push   %ebp
  801bea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801bec:	6a 00                	push   $0x0
  801bee:	6a 00                	push   $0x0
  801bf0:	6a 00                	push   $0x0
  801bf2:	6a 00                	push   $0x0
  801bf4:	6a 00                	push   $0x0
  801bf6:	6a 23                	push   $0x23
  801bf8:	e8 fd fb ff ff       	call   8017fa <syscall>
  801bfd:	83 c4 18             	add    $0x18,%esp
	return ;
  801c00:	90                   	nop
}
  801c01:	c9                   	leave  
  801c02:	c3                   	ret    

00801c03 <gettst>:
uint32 gettst()
{
  801c03:	55                   	push   %ebp
  801c04:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801c06:	6a 00                	push   $0x0
  801c08:	6a 00                	push   $0x0
  801c0a:	6a 00                	push   $0x0
  801c0c:	6a 00                	push   $0x0
  801c0e:	6a 00                	push   $0x0
  801c10:	6a 24                	push   $0x24
  801c12:	e8 e3 fb ff ff       	call   8017fa <syscall>
  801c17:	83 c4 18             	add    $0x18,%esp
}
  801c1a:	c9                   	leave  
  801c1b:	c3                   	ret    

00801c1c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801c1c:	55                   	push   %ebp
  801c1d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801c1f:	6a 00                	push   $0x0
  801c21:	6a 00                	push   $0x0
  801c23:	6a 00                	push   $0x0
  801c25:	6a 00                	push   $0x0
  801c27:	6a 00                	push   $0x0
  801c29:	6a 25                	push   $0x25
  801c2b:	e8 ca fb ff ff       	call   8017fa <syscall>
  801c30:	83 c4 18             	add    $0x18,%esp
  801c33:	a3 48 90 80 00       	mov    %eax,0x809048
	return uheapPlaceStrategy ;
  801c38:	a1 48 90 80 00       	mov    0x809048,%eax
}
  801c3d:	c9                   	leave  
  801c3e:	c3                   	ret    

00801c3f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801c3f:	55                   	push   %ebp
  801c40:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801c42:	8b 45 08             	mov    0x8(%ebp),%eax
  801c45:	a3 48 90 80 00       	mov    %eax,0x809048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801c4a:	6a 00                	push   $0x0
  801c4c:	6a 00                	push   $0x0
  801c4e:	6a 00                	push   $0x0
  801c50:	6a 00                	push   $0x0
  801c52:	ff 75 08             	pushl  0x8(%ebp)
  801c55:	6a 26                	push   $0x26
  801c57:	e8 9e fb ff ff       	call   8017fa <syscall>
  801c5c:	83 c4 18             	add    $0x18,%esp
	return ;
  801c5f:	90                   	nop
}
  801c60:	c9                   	leave  
  801c61:	c3                   	ret    

00801c62 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801c62:	55                   	push   %ebp
  801c63:	89 e5                	mov    %esp,%ebp
  801c65:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801c66:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c69:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c72:	6a 00                	push   $0x0
  801c74:	53                   	push   %ebx
  801c75:	51                   	push   %ecx
  801c76:	52                   	push   %edx
  801c77:	50                   	push   %eax
  801c78:	6a 27                	push   $0x27
  801c7a:	e8 7b fb ff ff       	call   8017fa <syscall>
  801c7f:	83 c4 18             	add    $0x18,%esp
}
  801c82:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801c85:	c9                   	leave  
  801c86:	c3                   	ret    

00801c87 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801c87:	55                   	push   %ebp
  801c88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801c8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c90:	6a 00                	push   $0x0
  801c92:	6a 00                	push   $0x0
  801c94:	6a 00                	push   $0x0
  801c96:	52                   	push   %edx
  801c97:	50                   	push   %eax
  801c98:	6a 28                	push   $0x28
  801c9a:	e8 5b fb ff ff       	call   8017fa <syscall>
  801c9f:	83 c4 18             	add    $0x18,%esp
}
  801ca2:	c9                   	leave  
  801ca3:	c3                   	ret    

00801ca4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ca4:	55                   	push   %ebp
  801ca5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ca7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801caa:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cad:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb0:	6a 00                	push   $0x0
  801cb2:	51                   	push   %ecx
  801cb3:	ff 75 10             	pushl  0x10(%ebp)
  801cb6:	52                   	push   %edx
  801cb7:	50                   	push   %eax
  801cb8:	6a 29                	push   $0x29
  801cba:	e8 3b fb ff ff       	call   8017fa <syscall>
  801cbf:	83 c4 18             	add    $0x18,%esp
}
  801cc2:	c9                   	leave  
  801cc3:	c3                   	ret    

00801cc4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801cc4:	55                   	push   %ebp
  801cc5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801cc7:	6a 00                	push   $0x0
  801cc9:	6a 00                	push   $0x0
  801ccb:	ff 75 10             	pushl  0x10(%ebp)
  801cce:	ff 75 0c             	pushl  0xc(%ebp)
  801cd1:	ff 75 08             	pushl  0x8(%ebp)
  801cd4:	6a 12                	push   $0x12
  801cd6:	e8 1f fb ff ff       	call   8017fa <syscall>
  801cdb:	83 c4 18             	add    $0x18,%esp
	return ;
  801cde:	90                   	nop
}
  801cdf:	c9                   	leave  
  801ce0:	c3                   	ret    

00801ce1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ce1:	55                   	push   %ebp
  801ce2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801ce4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cea:	6a 00                	push   $0x0
  801cec:	6a 00                	push   $0x0
  801cee:	6a 00                	push   $0x0
  801cf0:	52                   	push   %edx
  801cf1:	50                   	push   %eax
  801cf2:	6a 2a                	push   $0x2a
  801cf4:	e8 01 fb ff ff       	call   8017fa <syscall>
  801cf9:	83 c4 18             	add    $0x18,%esp
	return;
  801cfc:	90                   	nop
}
  801cfd:	c9                   	leave  
  801cfe:	c3                   	ret    

00801cff <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801cff:	55                   	push   %ebp
  801d00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801d02:	6a 00                	push   $0x0
  801d04:	6a 00                	push   $0x0
  801d06:	6a 00                	push   $0x0
  801d08:	6a 00                	push   $0x0
  801d0a:	6a 00                	push   $0x0
  801d0c:	6a 2b                	push   $0x2b
  801d0e:	e8 e7 fa ff ff       	call   8017fa <syscall>
  801d13:	83 c4 18             	add    $0x18,%esp
}
  801d16:	c9                   	leave  
  801d17:	c3                   	ret    

00801d18 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801d18:	55                   	push   %ebp
  801d19:	89 e5                	mov    %esp,%ebp
  801d1b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801d1e:	83 ec 04             	sub    $0x4,%esp
  801d21:	68 a8 29 80 00       	push   $0x8029a8
  801d26:	68 0a 01 00 00       	push   $0x10a
  801d2b:	68 b8 29 80 00       	push   $0x8029b8
  801d30:	e8 12 e9 ff ff       	call   800647 <_panic>

00801d35 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801d35:	55                   	push   %ebp
  801d36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801d38:	6a 00                	push   $0x0
  801d3a:	6a 00                	push   $0x0
  801d3c:	6a 00                	push   $0x0
  801d3e:	ff 75 0c             	pushl  0xc(%ebp)
  801d41:	ff 75 08             	pushl  0x8(%ebp)
  801d44:	6a 33                	push   $0x33
  801d46:	e8 af fa ff ff       	call   8017fa <syscall>
  801d4b:	83 c4 18             	add    $0x18,%esp
	return;
  801d4e:	90                   	nop
}
  801d4f:	c9                   	leave  
  801d50:	c3                   	ret    

00801d51 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801d51:	55                   	push   %ebp
  801d52:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801d54:	6a 00                	push   $0x0
  801d56:	6a 00                	push   $0x0
  801d58:	6a 00                	push   $0x0
  801d5a:	ff 75 0c             	pushl  0xc(%ebp)
  801d5d:	ff 75 08             	pushl  0x8(%ebp)
  801d60:	6a 34                	push   $0x34
  801d62:	e8 93 fa ff ff       	call   8017fa <syscall>
  801d67:	83 c4 18             	add    $0x18,%esp
	return ;
  801d6a:	90                   	nop
}
  801d6b:	c9                   	leave  
  801d6c:	c3                   	ret    
  801d6d:	66 90                	xchg   %ax,%ax
  801d6f:	90                   	nop

00801d70 <__udivdi3>:
  801d70:	55                   	push   %ebp
  801d71:	57                   	push   %edi
  801d72:	56                   	push   %esi
  801d73:	53                   	push   %ebx
  801d74:	83 ec 1c             	sub    $0x1c,%esp
  801d77:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d7b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d7f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d83:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d87:	89 ca                	mov    %ecx,%edx
  801d89:	89 f8                	mov    %edi,%eax
  801d8b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d8f:	85 f6                	test   %esi,%esi
  801d91:	75 2d                	jne    801dc0 <__udivdi3+0x50>
  801d93:	39 cf                	cmp    %ecx,%edi
  801d95:	77 65                	ja     801dfc <__udivdi3+0x8c>
  801d97:	89 fd                	mov    %edi,%ebp
  801d99:	85 ff                	test   %edi,%edi
  801d9b:	75 0b                	jne    801da8 <__udivdi3+0x38>
  801d9d:	b8 01 00 00 00       	mov    $0x1,%eax
  801da2:	31 d2                	xor    %edx,%edx
  801da4:	f7 f7                	div    %edi
  801da6:	89 c5                	mov    %eax,%ebp
  801da8:	31 d2                	xor    %edx,%edx
  801daa:	89 c8                	mov    %ecx,%eax
  801dac:	f7 f5                	div    %ebp
  801dae:	89 c1                	mov    %eax,%ecx
  801db0:	89 d8                	mov    %ebx,%eax
  801db2:	f7 f5                	div    %ebp
  801db4:	89 cf                	mov    %ecx,%edi
  801db6:	89 fa                	mov    %edi,%edx
  801db8:	83 c4 1c             	add    $0x1c,%esp
  801dbb:	5b                   	pop    %ebx
  801dbc:	5e                   	pop    %esi
  801dbd:	5f                   	pop    %edi
  801dbe:	5d                   	pop    %ebp
  801dbf:	c3                   	ret    
  801dc0:	39 ce                	cmp    %ecx,%esi
  801dc2:	77 28                	ja     801dec <__udivdi3+0x7c>
  801dc4:	0f bd fe             	bsr    %esi,%edi
  801dc7:	83 f7 1f             	xor    $0x1f,%edi
  801dca:	75 40                	jne    801e0c <__udivdi3+0x9c>
  801dcc:	39 ce                	cmp    %ecx,%esi
  801dce:	72 0a                	jb     801dda <__udivdi3+0x6a>
  801dd0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801dd4:	0f 87 9e 00 00 00    	ja     801e78 <__udivdi3+0x108>
  801dda:	b8 01 00 00 00       	mov    $0x1,%eax
  801ddf:	89 fa                	mov    %edi,%edx
  801de1:	83 c4 1c             	add    $0x1c,%esp
  801de4:	5b                   	pop    %ebx
  801de5:	5e                   	pop    %esi
  801de6:	5f                   	pop    %edi
  801de7:	5d                   	pop    %ebp
  801de8:	c3                   	ret    
  801de9:	8d 76 00             	lea    0x0(%esi),%esi
  801dec:	31 ff                	xor    %edi,%edi
  801dee:	31 c0                	xor    %eax,%eax
  801df0:	89 fa                	mov    %edi,%edx
  801df2:	83 c4 1c             	add    $0x1c,%esp
  801df5:	5b                   	pop    %ebx
  801df6:	5e                   	pop    %esi
  801df7:	5f                   	pop    %edi
  801df8:	5d                   	pop    %ebp
  801df9:	c3                   	ret    
  801dfa:	66 90                	xchg   %ax,%ax
  801dfc:	89 d8                	mov    %ebx,%eax
  801dfe:	f7 f7                	div    %edi
  801e00:	31 ff                	xor    %edi,%edi
  801e02:	89 fa                	mov    %edi,%edx
  801e04:	83 c4 1c             	add    $0x1c,%esp
  801e07:	5b                   	pop    %ebx
  801e08:	5e                   	pop    %esi
  801e09:	5f                   	pop    %edi
  801e0a:	5d                   	pop    %ebp
  801e0b:	c3                   	ret    
  801e0c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801e11:	89 eb                	mov    %ebp,%ebx
  801e13:	29 fb                	sub    %edi,%ebx
  801e15:	89 f9                	mov    %edi,%ecx
  801e17:	d3 e6                	shl    %cl,%esi
  801e19:	89 c5                	mov    %eax,%ebp
  801e1b:	88 d9                	mov    %bl,%cl
  801e1d:	d3 ed                	shr    %cl,%ebp
  801e1f:	89 e9                	mov    %ebp,%ecx
  801e21:	09 f1                	or     %esi,%ecx
  801e23:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801e27:	89 f9                	mov    %edi,%ecx
  801e29:	d3 e0                	shl    %cl,%eax
  801e2b:	89 c5                	mov    %eax,%ebp
  801e2d:	89 d6                	mov    %edx,%esi
  801e2f:	88 d9                	mov    %bl,%cl
  801e31:	d3 ee                	shr    %cl,%esi
  801e33:	89 f9                	mov    %edi,%ecx
  801e35:	d3 e2                	shl    %cl,%edx
  801e37:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e3b:	88 d9                	mov    %bl,%cl
  801e3d:	d3 e8                	shr    %cl,%eax
  801e3f:	09 c2                	or     %eax,%edx
  801e41:	89 d0                	mov    %edx,%eax
  801e43:	89 f2                	mov    %esi,%edx
  801e45:	f7 74 24 0c          	divl   0xc(%esp)
  801e49:	89 d6                	mov    %edx,%esi
  801e4b:	89 c3                	mov    %eax,%ebx
  801e4d:	f7 e5                	mul    %ebp
  801e4f:	39 d6                	cmp    %edx,%esi
  801e51:	72 19                	jb     801e6c <__udivdi3+0xfc>
  801e53:	74 0b                	je     801e60 <__udivdi3+0xf0>
  801e55:	89 d8                	mov    %ebx,%eax
  801e57:	31 ff                	xor    %edi,%edi
  801e59:	e9 58 ff ff ff       	jmp    801db6 <__udivdi3+0x46>
  801e5e:	66 90                	xchg   %ax,%ax
  801e60:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e64:	89 f9                	mov    %edi,%ecx
  801e66:	d3 e2                	shl    %cl,%edx
  801e68:	39 c2                	cmp    %eax,%edx
  801e6a:	73 e9                	jae    801e55 <__udivdi3+0xe5>
  801e6c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e6f:	31 ff                	xor    %edi,%edi
  801e71:	e9 40 ff ff ff       	jmp    801db6 <__udivdi3+0x46>
  801e76:	66 90                	xchg   %ax,%ax
  801e78:	31 c0                	xor    %eax,%eax
  801e7a:	e9 37 ff ff ff       	jmp    801db6 <__udivdi3+0x46>
  801e7f:	90                   	nop

00801e80 <__umoddi3>:
  801e80:	55                   	push   %ebp
  801e81:	57                   	push   %edi
  801e82:	56                   	push   %esi
  801e83:	53                   	push   %ebx
  801e84:	83 ec 1c             	sub    $0x1c,%esp
  801e87:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e8b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e8f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e93:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e97:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e9b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e9f:	89 f3                	mov    %esi,%ebx
  801ea1:	89 fa                	mov    %edi,%edx
  801ea3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ea7:	89 34 24             	mov    %esi,(%esp)
  801eaa:	85 c0                	test   %eax,%eax
  801eac:	75 1a                	jne    801ec8 <__umoddi3+0x48>
  801eae:	39 f7                	cmp    %esi,%edi
  801eb0:	0f 86 a2 00 00 00    	jbe    801f58 <__umoddi3+0xd8>
  801eb6:	89 c8                	mov    %ecx,%eax
  801eb8:	89 f2                	mov    %esi,%edx
  801eba:	f7 f7                	div    %edi
  801ebc:	89 d0                	mov    %edx,%eax
  801ebe:	31 d2                	xor    %edx,%edx
  801ec0:	83 c4 1c             	add    $0x1c,%esp
  801ec3:	5b                   	pop    %ebx
  801ec4:	5e                   	pop    %esi
  801ec5:	5f                   	pop    %edi
  801ec6:	5d                   	pop    %ebp
  801ec7:	c3                   	ret    
  801ec8:	39 f0                	cmp    %esi,%eax
  801eca:	0f 87 ac 00 00 00    	ja     801f7c <__umoddi3+0xfc>
  801ed0:	0f bd e8             	bsr    %eax,%ebp
  801ed3:	83 f5 1f             	xor    $0x1f,%ebp
  801ed6:	0f 84 ac 00 00 00    	je     801f88 <__umoddi3+0x108>
  801edc:	bf 20 00 00 00       	mov    $0x20,%edi
  801ee1:	29 ef                	sub    %ebp,%edi
  801ee3:	89 fe                	mov    %edi,%esi
  801ee5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ee9:	89 e9                	mov    %ebp,%ecx
  801eeb:	d3 e0                	shl    %cl,%eax
  801eed:	89 d7                	mov    %edx,%edi
  801eef:	89 f1                	mov    %esi,%ecx
  801ef1:	d3 ef                	shr    %cl,%edi
  801ef3:	09 c7                	or     %eax,%edi
  801ef5:	89 e9                	mov    %ebp,%ecx
  801ef7:	d3 e2                	shl    %cl,%edx
  801ef9:	89 14 24             	mov    %edx,(%esp)
  801efc:	89 d8                	mov    %ebx,%eax
  801efe:	d3 e0                	shl    %cl,%eax
  801f00:	89 c2                	mov    %eax,%edx
  801f02:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f06:	d3 e0                	shl    %cl,%eax
  801f08:	89 44 24 04          	mov    %eax,0x4(%esp)
  801f0c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f10:	89 f1                	mov    %esi,%ecx
  801f12:	d3 e8                	shr    %cl,%eax
  801f14:	09 d0                	or     %edx,%eax
  801f16:	d3 eb                	shr    %cl,%ebx
  801f18:	89 da                	mov    %ebx,%edx
  801f1a:	f7 f7                	div    %edi
  801f1c:	89 d3                	mov    %edx,%ebx
  801f1e:	f7 24 24             	mull   (%esp)
  801f21:	89 c6                	mov    %eax,%esi
  801f23:	89 d1                	mov    %edx,%ecx
  801f25:	39 d3                	cmp    %edx,%ebx
  801f27:	0f 82 87 00 00 00    	jb     801fb4 <__umoddi3+0x134>
  801f2d:	0f 84 91 00 00 00    	je     801fc4 <__umoddi3+0x144>
  801f33:	8b 54 24 04          	mov    0x4(%esp),%edx
  801f37:	29 f2                	sub    %esi,%edx
  801f39:	19 cb                	sbb    %ecx,%ebx
  801f3b:	89 d8                	mov    %ebx,%eax
  801f3d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801f41:	d3 e0                	shl    %cl,%eax
  801f43:	89 e9                	mov    %ebp,%ecx
  801f45:	d3 ea                	shr    %cl,%edx
  801f47:	09 d0                	or     %edx,%eax
  801f49:	89 e9                	mov    %ebp,%ecx
  801f4b:	d3 eb                	shr    %cl,%ebx
  801f4d:	89 da                	mov    %ebx,%edx
  801f4f:	83 c4 1c             	add    $0x1c,%esp
  801f52:	5b                   	pop    %ebx
  801f53:	5e                   	pop    %esi
  801f54:	5f                   	pop    %edi
  801f55:	5d                   	pop    %ebp
  801f56:	c3                   	ret    
  801f57:	90                   	nop
  801f58:	89 fd                	mov    %edi,%ebp
  801f5a:	85 ff                	test   %edi,%edi
  801f5c:	75 0b                	jne    801f69 <__umoddi3+0xe9>
  801f5e:	b8 01 00 00 00       	mov    $0x1,%eax
  801f63:	31 d2                	xor    %edx,%edx
  801f65:	f7 f7                	div    %edi
  801f67:	89 c5                	mov    %eax,%ebp
  801f69:	89 f0                	mov    %esi,%eax
  801f6b:	31 d2                	xor    %edx,%edx
  801f6d:	f7 f5                	div    %ebp
  801f6f:	89 c8                	mov    %ecx,%eax
  801f71:	f7 f5                	div    %ebp
  801f73:	89 d0                	mov    %edx,%eax
  801f75:	e9 44 ff ff ff       	jmp    801ebe <__umoddi3+0x3e>
  801f7a:	66 90                	xchg   %ax,%ax
  801f7c:	89 c8                	mov    %ecx,%eax
  801f7e:	89 f2                	mov    %esi,%edx
  801f80:	83 c4 1c             	add    $0x1c,%esp
  801f83:	5b                   	pop    %ebx
  801f84:	5e                   	pop    %esi
  801f85:	5f                   	pop    %edi
  801f86:	5d                   	pop    %ebp
  801f87:	c3                   	ret    
  801f88:	3b 04 24             	cmp    (%esp),%eax
  801f8b:	72 06                	jb     801f93 <__umoddi3+0x113>
  801f8d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f91:	77 0f                	ja     801fa2 <__umoddi3+0x122>
  801f93:	89 f2                	mov    %esi,%edx
  801f95:	29 f9                	sub    %edi,%ecx
  801f97:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f9b:	89 14 24             	mov    %edx,(%esp)
  801f9e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801fa2:	8b 44 24 04          	mov    0x4(%esp),%eax
  801fa6:	8b 14 24             	mov    (%esp),%edx
  801fa9:	83 c4 1c             	add    $0x1c,%esp
  801fac:	5b                   	pop    %ebx
  801fad:	5e                   	pop    %esi
  801fae:	5f                   	pop    %edi
  801faf:	5d                   	pop    %ebp
  801fb0:	c3                   	ret    
  801fb1:	8d 76 00             	lea    0x0(%esi),%esi
  801fb4:	2b 04 24             	sub    (%esp),%eax
  801fb7:	19 fa                	sbb    %edi,%edx
  801fb9:	89 d1                	mov    %edx,%ecx
  801fbb:	89 c6                	mov    %eax,%esi
  801fbd:	e9 71 ff ff ff       	jmp    801f33 <__umoddi3+0xb3>
  801fc2:	66 90                	xchg   %ax,%ax
  801fc4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801fc8:	72 ea                	jb     801fb4 <__umoddi3+0x134>
  801fca:	89 d9                	mov    %ebx,%ecx
  801fcc:	e9 62 ff ff ff       	jmp    801f33 <__umoddi3+0xb3>
