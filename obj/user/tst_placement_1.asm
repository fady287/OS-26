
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
  80004c:	e8 ac 18 00 00       	call   8018fd <sys_calculate_free_frames>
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
  8000f2:	e8 4f 1b 00 00       	call   801c46 <sys_check_LRU_lists>
  8000f7:	83 c4 10             	add    $0x10,%esp
  8000fa:	89 45 e8             	mov    %eax,-0x18(%ebp)
		if(check == 0)
  8000fd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800101:	75 14                	jne    800117 <_main+0xdf>
			panic("INITIAL PAGE LRU LISTs entry checking failed! Review size of the LRU lists!!\n*****IF CORRECT, CHECK THE ISSUE WITH THE STAFF*****");
  800103:	83 ec 04             	sub    $0x4,%esp
  800106:	68 c0 1f 80 00       	push   $0x801fc0
  80010b:	6a 29                	push   $0x29
  80010d:	68 42 20 80 00       	push   $0x802042
  800112:	e8 14 05 00 00       	call   80062b <_panic>
	}

	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800117:	e8 2c 18 00 00       	call   801948 <sys_pf_calculate_allocated_pages>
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
  800192:	68 5c 20 80 00       	push   $0x80205c
  800197:	6a 0b                	push   $0xb
  800199:	e8 88 07 00 00       	call   800926 <cprintf_colored>
  80019e:	83 c4 10             	add    $0x10,%esp
	{
		if( arr[0] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n");}
  8001a1:	8a 85 d4 ff ff fe    	mov    -0x100002c(%ebp),%al
  8001a7:	3c 41                	cmp    $0x41,%al
  8001a9:	74 1b                	je     8001c6 <_main+0x18e>
  8001ab:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001b2:	83 ec 04             	sub    $0x4,%esp
  8001b5:	68 90 20 80 00       	push   $0x802090
  8001ba:	6a 47                	push   $0x47
  8001bc:	68 42 20 80 00       	push   $0x802042
  8001c1:	e8 65 04 00 00       	call   80062b <_panic>
		if( arr[PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n");}
  8001c6:	8a 85 d4 0f 00 ff    	mov    -0xfff02c(%ebp),%al
  8001cc:	3c 41                	cmp    $0x41,%al
  8001ce:	74 1b                	je     8001eb <_main+0x1b3>
  8001d0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001d7:	83 ec 04             	sub    $0x4,%esp
  8001da:	68 90 20 80 00       	push   $0x802090
  8001df:	6a 48                	push   $0x48
  8001e1:	68 42 20 80 00       	push   $0x802042
  8001e6:	e8 40 04 00 00       	call   80062b <_panic>

		if( arr[PAGE_SIZE*1024] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  8001eb:	8a 85 d4 ff 3f ff    	mov    -0xc0002c(%ebp),%al
  8001f1:	3c 41                	cmp    $0x41,%al
  8001f3:	74 1b                	je     800210 <_main+0x1d8>
  8001f5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001fc:	83 ec 04             	sub    $0x4,%esp
  8001ff:	68 90 20 80 00       	push   $0x802090
  800204:	6a 4a                	push   $0x4a
  800206:	68 42 20 80 00       	push   $0x802042
  80020b:	e8 1b 04 00 00       	call   80062b <_panic>
		if( arr[PAGE_SIZE*1025] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800210:	8a 85 d4 0f 40 ff    	mov    -0xbff02c(%ebp),%al
  800216:	3c 41                	cmp    $0x41,%al
  800218:	74 1b                	je     800235 <_main+0x1fd>
  80021a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800221:	83 ec 04             	sub    $0x4,%esp
  800224:	68 90 20 80 00       	push   $0x802090
  800229:	6a 4b                	push   $0x4b
  80022b:	68 42 20 80 00       	push   $0x802042
  800230:	e8 f6 03 00 00       	call   80062b <_panic>

		if( arr[PAGE_SIZE*1024*2] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800235:	8a 85 d4 ff 7f ff    	mov    -0x80002c(%ebp),%al
  80023b:	3c 41                	cmp    $0x41,%al
  80023d:	74 1b                	je     80025a <_main+0x222>
  80023f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800246:	83 ec 04             	sub    $0x4,%esp
  800249:	68 90 20 80 00       	push   $0x802090
  80024e:	6a 4d                	push   $0x4d
  800250:	68 42 20 80 00       	push   $0x802042
  800255:	e8 d1 03 00 00       	call   80062b <_panic>
		if( arr[PAGE_SIZE*1024*2 + PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  80025a:	8a 85 d4 0f 80 ff    	mov    -0x7ff02c(%ebp),%al
  800260:	3c 41                	cmp    $0x41,%al
  800262:	74 1b                	je     80027f <_main+0x247>
  800264:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80026b:	83 ec 04             	sub    $0x4,%esp
  80026e:	68 90 20 80 00       	push   $0x802090
  800273:	6a 4e                	push   $0x4e
  800275:	68 42 20 80 00       	push   $0x802042
  80027a:	e8 ac 03 00 00       	call   80062b <_panic>

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("new stack pages should NOT written to Page File until it's replaced\n"); }
  80027f:	e8 c4 16 00 00       	call   801948 <sys_pf_calculate_allocated_pages>
  800284:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800287:	74 1b                	je     8002a4 <_main+0x26c>
  800289:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800290:	83 ec 04             	sub    $0x4,%esp
  800293:	68 b0 20 80 00       	push   $0x8020b0
  800298:	6a 50                	push   $0x50
  80029a:	68 42 20 80 00       	push   $0x802042
  80029f:	e8 87 03 00 00       	call   80062b <_panic>

		expected = 6 /*pages*/ + 3 /*tables*/ - 2 /*table + page due to a fault in the 1st call of sys_calculate_free_frames*/;
  8002a4:	c7 45 dc 07 00 00 00 	movl   $0x7,-0x24(%ebp)
		actual = (freePages - sys_calculate_free_frames()) ;
  8002ab:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8002ae:	e8 4a 16 00 00       	call   8018fd <sys_calculate_free_frames>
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
  8002d2:	68 f8 20 80 00       	push   $0x8020f8
  8002d7:	6a 56                	push   $0x56
  8002d9:	68 42 20 80 00       	push   $0x802042
  8002de:	e8 48 03 00 00       	call   80062b <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP A passed: PLACEMENT fault handling works!\n\n");
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	68 38 21 80 00       	push   $0x802138
  8002eb:	6a 0b                	push   $0xb
  8002ed:	e8 34 06 00 00       	call   800926 <cprintf_colored>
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
  800353:	68 6c 21 80 00       	push   $0x80216c
  800358:	6a 0b                	push   $0xb
  80035a:	e8 c7 05 00 00       	call   800926 <cprintf_colored>
  80035f:	83 c4 10             	add    $0x10,%esp
	{
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 17, 0);
  800362:	6a 00                	push   $0x0
  800364:	6a 11                	push   $0x11
  800366:	8d 85 88 ff ff fe    	lea    -0x1000078(%ebp),%eax
  80036c:	50                   	push   %eax
  80036d:	8d 85 90 ff ff fe    	lea    -0x1000070(%ebp),%eax
  800373:	50                   	push   %eax
  800374:	e8 cd 18 00 00       	call   801c46 <sys_check_LRU_lists>
  800379:	83 c4 10             	add    $0x10,%esp
  80037c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			if(check == 0)
  80037f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  800383:	75 1b                	jne    8003a0 <_main+0x368>
				{ is_correct = 0; panic("LRU lists entries are not correct, check your logic again!!\n"); }
  800385:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80038c:	83 ec 04             	sub    $0x4,%esp
  80038f:	68 98 21 80 00       	push   $0x802198
  800394:	6a 67                	push   $0x67
  800396:	68 42 20 80 00       	push   $0x802042
  80039b:	e8 8b 02 00 00       	call   80062b <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP B passed: LRU lists entries test are correct\n\n");
  8003a0:	83 ec 08             	sub    $0x8,%esp
  8003a3:	68 d8 21 80 00       	push   $0x8021d8
  8003a8:	6a 0b                	push   $0xb
  8003aa:	e8 77 05 00 00       	call   800926 <cprintf_colored>
  8003af:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! Test of PAGE PLACEMENT FIRST SCENARIO completed successfully\n");
  8003b2:	83 ec 08             	sub    $0x8,%esp
  8003b5:	68 10 22 80 00       	push   $0x802210
  8003ba:	6a 0a                	push   $0xa
  8003bc:	e8 65 05 00 00       	call   800926 <cprintf_colored>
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
  8003d6:	e8 ea 16 00 00       	call   801ac5 <sys_getenvindex>
  8003db:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8003de:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003e1:	89 d0                	mov    %edx,%eax
  8003e3:	c1 e0 03             	shl    $0x3,%eax
  8003e6:	01 d0                	add    %edx,%eax
  8003e8:	c1 e0 07             	shl    $0x7,%eax
  8003eb:	01 d0                	add    %edx,%eax
  8003ed:	c1 e0 02             	shl    $0x2,%eax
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
  80043b:	0f 84 b8 01 00 00    	je     8005f9 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800441:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800447:	bb a0 23 80 00       	mov    $0x8023a0,%ebx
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
  80047f:	e8 41 18 00 00       	call   801cc5 <sys_utilities>
  800484:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800487:	e8 c1 13 00 00       	call   80184d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80048c:	83 ec 0c             	sub    $0xc,%esp
  80048f:	68 7c 22 80 00       	push   $0x80227c
  800494:	e8 60 04 00 00       	call   8008f9 <cprintf>
  800499:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80049c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80049f:	85 c0                	test   %eax,%eax
  8004a1:	74 58                	je     8004fb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8004a3:	e8 3b 18 00 00       	call   801ce3 <sys_get_optimal_num_faults>
  8004a8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8004ab:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8004b1:	bb 04 24 80 00       	mov    $0x802404,%ebx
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
  8004de:	e8 e2 17 00 00       	call   801cc5 <sys_utilities>
  8004e3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8004e6:	83 ec 08             	sub    $0x8,%esp
  8004e9:	ff 75 dc             	pushl  -0x24(%ebp)
  8004ec:	68 a4 22 80 00       	push   $0x8022a4
  8004f1:	e8 03 04 00 00       	call   8008f9 <cprintf>
  8004f6:	83 c4 10             	add    $0x10,%esp
  8004f9:	eb 59                	jmp    800554 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8004fb:	a1 20 90 80 00       	mov    0x809020,%eax
  800500:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800506:	a1 20 90 80 00       	mov    0x809020,%eax
  80050b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800511:	83 ec 04             	sub    $0x4,%esp
  800514:	52                   	push   %edx
  800515:	50                   	push   %eax
  800516:	68 c8 22 80 00       	push   $0x8022c8
  80051b:	e8 d9 03 00 00       	call   8008f9 <cprintf>
  800520:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800523:	a1 20 90 80 00       	mov    0x809020,%eax
  800528:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80052e:	a1 20 90 80 00       	mov    0x809020,%eax
  800533:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800539:	a1 20 90 80 00       	mov    0x809020,%eax
  80053e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800544:	51                   	push   %ecx
  800545:	52                   	push   %edx
  800546:	50                   	push   %eax
  800547:	68 f0 22 80 00       	push   $0x8022f0
  80054c:	e8 a8 03 00 00       	call   8008f9 <cprintf>
  800551:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800554:	a1 20 90 80 00       	mov    0x809020,%eax
  800559:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80055f:	83 ec 08             	sub    $0x8,%esp
  800562:	50                   	push   %eax
  800563:	68 48 23 80 00       	push   $0x802348
  800568:	e8 8c 03 00 00       	call   8008f9 <cprintf>
  80056d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800570:	83 ec 0c             	sub    $0xc,%esp
  800573:	68 5c 23 80 00       	push   $0x80235c
  800578:	e8 7c 03 00 00       	call   8008f9 <cprintf>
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
  8005a2:	68 73 23 80 00       	push   $0x802373
  8005a7:	e8 4d 03 00 00       	call   8008f9 <cprintf>
  8005ac:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8005af:	ff 45 e4             	incl   -0x1c(%ebp)
  8005b2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8005b6:	7e d1                	jle    800589 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8005b8:	83 ec 0c             	sub    $0xc,%esp
  8005bb:	68 82 23 80 00       	push   $0x802382
  8005c0:	e8 34 03 00 00       	call   8008f9 <cprintf>
  8005c5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8005c8:	a1 20 90 80 00       	mov    0x809020,%eax
  8005cd:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8005d3:	83 ec 08             	sub    $0x8,%esp
  8005d6:	50                   	push   %eax
  8005d7:	68 86 23 80 00       	push   $0x802386
  8005dc:	e8 18 03 00 00       	call   8008f9 <cprintf>
  8005e1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8005e4:	83 ec 0c             	sub    $0xc,%esp
  8005e7:	68 7c 22 80 00       	push   $0x80227c
  8005ec:	e8 08 03 00 00       	call   8008f9 <cprintf>
  8005f1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8005f4:	e8 6e 12 00 00       	call   801867 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8005f9:	e8 1f 00 00 00       	call   80061d <exit>
}
  8005fe:	90                   	nop
  8005ff:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800602:	5b                   	pop    %ebx
  800603:	5e                   	pop    %esi
  800604:	5f                   	pop    %edi
  800605:	5d                   	pop    %ebp
  800606:	c3                   	ret    

00800607 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800607:	55                   	push   %ebp
  800608:	89 e5                	mov    %esp,%ebp
  80060a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80060d:	83 ec 0c             	sub    $0xc,%esp
  800610:	6a 00                	push   $0x0
  800612:	e8 7a 14 00 00       	call   801a91 <sys_destroy_env>
  800617:	83 c4 10             	add    $0x10,%esp
}
  80061a:	90                   	nop
  80061b:	c9                   	leave  
  80061c:	c3                   	ret    

0080061d <exit>:

void
exit(void)
{
  80061d:	55                   	push   %ebp
  80061e:	89 e5                	mov    %esp,%ebp
  800620:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800623:	e8 cf 14 00 00       	call   801af7 <sys_exit_env>
}
  800628:	90                   	nop
  800629:	c9                   	leave  
  80062a:	c3                   	ret    

0080062b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80062b:	55                   	push   %ebp
  80062c:	89 e5                	mov    %esp,%ebp
  80062e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800631:	8d 45 10             	lea    0x10(%ebp),%eax
  800634:	83 c0 04             	add    $0x4,%eax
  800637:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80063a:	a1 a8 91 a0 00       	mov    0xa091a8,%eax
  80063f:	85 c0                	test   %eax,%eax
  800641:	74 16                	je     800659 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800643:	a1 a8 91 a0 00       	mov    0xa091a8,%eax
  800648:	83 ec 08             	sub    $0x8,%esp
  80064b:	50                   	push   %eax
  80064c:	68 68 24 80 00       	push   $0x802468
  800651:	e8 a3 02 00 00       	call   8008f9 <cprintf>
  800656:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800659:	a1 04 30 80 00       	mov    0x803004,%eax
  80065e:	83 ec 0c             	sub    $0xc,%esp
  800661:	ff 75 0c             	pushl  0xc(%ebp)
  800664:	ff 75 08             	pushl  0x8(%ebp)
  800667:	50                   	push   %eax
  800668:	68 70 24 80 00       	push   $0x802470
  80066d:	6a 74                	push   $0x74
  80066f:	e8 b2 02 00 00       	call   800926 <cprintf_colored>
  800674:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800677:	8b 45 10             	mov    0x10(%ebp),%eax
  80067a:	83 ec 08             	sub    $0x8,%esp
  80067d:	ff 75 f4             	pushl  -0xc(%ebp)
  800680:	50                   	push   %eax
  800681:	e8 04 02 00 00       	call   80088a <vcprintf>
  800686:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800689:	83 ec 08             	sub    $0x8,%esp
  80068c:	6a 00                	push   $0x0
  80068e:	68 98 24 80 00       	push   $0x802498
  800693:	e8 f2 01 00 00       	call   80088a <vcprintf>
  800698:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80069b:	e8 7d ff ff ff       	call   80061d <exit>

	// should not return here
	while (1) ;
  8006a0:	eb fe                	jmp    8006a0 <_panic+0x75>

008006a2 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8006a2:	55                   	push   %ebp
  8006a3:	89 e5                	mov    %esp,%ebp
  8006a5:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8006a8:	a1 20 90 80 00       	mov    0x809020,%eax
  8006ad:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006b6:	39 c2                	cmp    %eax,%edx
  8006b8:	74 14                	je     8006ce <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8006ba:	83 ec 04             	sub    $0x4,%esp
  8006bd:	68 9c 24 80 00       	push   $0x80249c
  8006c2:	6a 26                	push   $0x26
  8006c4:	68 e8 24 80 00       	push   $0x8024e8
  8006c9:	e8 5d ff ff ff       	call   80062b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8006ce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8006d5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dc:	e9 c5 00 00 00       	jmp    8007a6 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8006e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ee:	01 d0                	add    %edx,%eax
  8006f0:	8b 00                	mov    (%eax),%eax
  8006f2:	85 c0                	test   %eax,%eax
  8006f4:	75 08                	jne    8006fe <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8006f6:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8006f9:	e9 a5 00 00 00       	jmp    8007a3 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8006fe:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800705:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80070c:	eb 69                	jmp    800777 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80070e:	a1 20 90 80 00       	mov    0x809020,%eax
  800713:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800719:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80071c:	89 d0                	mov    %edx,%eax
  80071e:	01 c0                	add    %eax,%eax
  800720:	01 d0                	add    %edx,%eax
  800722:	c1 e0 03             	shl    $0x3,%eax
  800725:	01 c8                	add    %ecx,%eax
  800727:	8a 40 04             	mov    0x4(%eax),%al
  80072a:	84 c0                	test   %al,%al
  80072c:	75 46                	jne    800774 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80072e:	a1 20 90 80 00       	mov    0x809020,%eax
  800733:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800739:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80073c:	89 d0                	mov    %edx,%eax
  80073e:	01 c0                	add    %eax,%eax
  800740:	01 d0                	add    %edx,%eax
  800742:	c1 e0 03             	shl    $0x3,%eax
  800745:	01 c8                	add    %ecx,%eax
  800747:	8b 00                	mov    (%eax),%eax
  800749:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80074c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80074f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800754:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800756:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800759:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800760:	8b 45 08             	mov    0x8(%ebp),%eax
  800763:	01 c8                	add    %ecx,%eax
  800765:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800767:	39 c2                	cmp    %eax,%edx
  800769:	75 09                	jne    800774 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80076b:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800772:	eb 15                	jmp    800789 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800774:	ff 45 e8             	incl   -0x18(%ebp)
  800777:	a1 20 90 80 00       	mov    0x809020,%eax
  80077c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800782:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800785:	39 c2                	cmp    %eax,%edx
  800787:	77 85                	ja     80070e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800789:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80078d:	75 14                	jne    8007a3 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80078f:	83 ec 04             	sub    $0x4,%esp
  800792:	68 f4 24 80 00       	push   $0x8024f4
  800797:	6a 3a                	push   $0x3a
  800799:	68 e8 24 80 00       	push   $0x8024e8
  80079e:	e8 88 fe ff ff       	call   80062b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8007a3:	ff 45 f0             	incl   -0x10(%ebp)
  8007a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8007ac:	0f 8c 2f ff ff ff    	jl     8006e1 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8007b2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8007b9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8007c0:	eb 26                	jmp    8007e8 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8007c2:	a1 20 90 80 00       	mov    0x809020,%eax
  8007c7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8007cd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007d0:	89 d0                	mov    %edx,%eax
  8007d2:	01 c0                	add    %eax,%eax
  8007d4:	01 d0                	add    %edx,%eax
  8007d6:	c1 e0 03             	shl    $0x3,%eax
  8007d9:	01 c8                	add    %ecx,%eax
  8007db:	8a 40 04             	mov    0x4(%eax),%al
  8007de:	3c 01                	cmp    $0x1,%al
  8007e0:	75 03                	jne    8007e5 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8007e2:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8007e5:	ff 45 e0             	incl   -0x20(%ebp)
  8007e8:	a1 20 90 80 00       	mov    0x809020,%eax
  8007ed:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8007f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007f6:	39 c2                	cmp    %eax,%edx
  8007f8:	77 c8                	ja     8007c2 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8007fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8007fd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800800:	74 14                	je     800816 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800802:	83 ec 04             	sub    $0x4,%esp
  800805:	68 48 25 80 00       	push   $0x802548
  80080a:	6a 44                	push   $0x44
  80080c:	68 e8 24 80 00       	push   $0x8024e8
  800811:	e8 15 fe ff ff       	call   80062b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800816:	90                   	nop
  800817:	c9                   	leave  
  800818:	c3                   	ret    

00800819 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800819:	55                   	push   %ebp
  80081a:	89 e5                	mov    %esp,%ebp
  80081c:	53                   	push   %ebx
  80081d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800820:	8b 45 0c             	mov    0xc(%ebp),%eax
  800823:	8b 00                	mov    (%eax),%eax
  800825:	8d 48 01             	lea    0x1(%eax),%ecx
  800828:	8b 55 0c             	mov    0xc(%ebp),%edx
  80082b:	89 0a                	mov    %ecx,(%edx)
  80082d:	8b 55 08             	mov    0x8(%ebp),%edx
  800830:	88 d1                	mov    %dl,%cl
  800832:	8b 55 0c             	mov    0xc(%ebp),%edx
  800835:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800839:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083c:	8b 00                	mov    (%eax),%eax
  80083e:	3d ff 00 00 00       	cmp    $0xff,%eax
  800843:	75 30                	jne    800875 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800845:	8b 15 ac 91 a0 00    	mov    0xa091ac,%edx
  80084b:	a0 40 90 80 00       	mov    0x809040,%al
  800850:	0f b6 c0             	movzbl %al,%eax
  800853:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800856:	8b 09                	mov    (%ecx),%ecx
  800858:	89 cb                	mov    %ecx,%ebx
  80085a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80085d:	83 c1 08             	add    $0x8,%ecx
  800860:	52                   	push   %edx
  800861:	50                   	push   %eax
  800862:	53                   	push   %ebx
  800863:	51                   	push   %ecx
  800864:	e8 a0 0f 00 00       	call   801809 <sys_cputs>
  800869:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80086c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80086f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800875:	8b 45 0c             	mov    0xc(%ebp),%eax
  800878:	8b 40 04             	mov    0x4(%eax),%eax
  80087b:	8d 50 01             	lea    0x1(%eax),%edx
  80087e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800881:	89 50 04             	mov    %edx,0x4(%eax)
}
  800884:	90                   	nop
  800885:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800888:	c9                   	leave  
  800889:	c3                   	ret    

0080088a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80088a:	55                   	push   %ebp
  80088b:	89 e5                	mov    %esp,%ebp
  80088d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800893:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80089a:	00 00 00 
	b.cnt = 0;
  80089d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8008a4:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8008a7:	ff 75 0c             	pushl  0xc(%ebp)
  8008aa:	ff 75 08             	pushl  0x8(%ebp)
  8008ad:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008b3:	50                   	push   %eax
  8008b4:	68 19 08 80 00       	push   $0x800819
  8008b9:	e8 5a 02 00 00       	call   800b18 <vprintfmt>
  8008be:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8008c1:	8b 15 ac 91 a0 00    	mov    0xa091ac,%edx
  8008c7:	a0 40 90 80 00       	mov    0x809040,%al
  8008cc:	0f b6 c0             	movzbl %al,%eax
  8008cf:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8008d5:	52                   	push   %edx
  8008d6:	50                   	push   %eax
  8008d7:	51                   	push   %ecx
  8008d8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008de:	83 c0 08             	add    $0x8,%eax
  8008e1:	50                   	push   %eax
  8008e2:	e8 22 0f 00 00       	call   801809 <sys_cputs>
  8008e7:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8008ea:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
	return b.cnt;
  8008f1:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8008f7:	c9                   	leave  
  8008f8:	c3                   	ret    

008008f9 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8008f9:	55                   	push   %ebp
  8008fa:	89 e5                	mov    %esp,%ebp
  8008fc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8008ff:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	va_start(ap, fmt);
  800906:	8d 45 0c             	lea    0xc(%ebp),%eax
  800909:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80090c:	8b 45 08             	mov    0x8(%ebp),%eax
  80090f:	83 ec 08             	sub    $0x8,%esp
  800912:	ff 75 f4             	pushl  -0xc(%ebp)
  800915:	50                   	push   %eax
  800916:	e8 6f ff ff ff       	call   80088a <vcprintf>
  80091b:	83 c4 10             	add    $0x10,%esp
  80091e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800921:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800924:	c9                   	leave  
  800925:	c3                   	ret    

00800926 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800926:	55                   	push   %ebp
  800927:	89 e5                	mov    %esp,%ebp
  800929:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80092c:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	c1 e0 08             	shl    $0x8,%eax
  800939:	a3 ac 91 a0 00       	mov    %eax,0xa091ac
	va_start(ap, fmt);
  80093e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800941:	83 c0 04             	add    $0x4,%eax
  800944:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800947:	8b 45 0c             	mov    0xc(%ebp),%eax
  80094a:	83 ec 08             	sub    $0x8,%esp
  80094d:	ff 75 f4             	pushl  -0xc(%ebp)
  800950:	50                   	push   %eax
  800951:	e8 34 ff ff ff       	call   80088a <vcprintf>
  800956:	83 c4 10             	add    $0x10,%esp
  800959:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80095c:	c7 05 ac 91 a0 00 00 	movl   $0x700,0xa091ac
  800963:	07 00 00 

	return cnt;
  800966:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800969:	c9                   	leave  
  80096a:	c3                   	ret    

0080096b <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80096b:	55                   	push   %ebp
  80096c:	89 e5                	mov    %esp,%ebp
  80096e:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800971:	e8 d7 0e 00 00       	call   80184d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800976:	8d 45 0c             	lea    0xc(%ebp),%eax
  800979:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80097c:	8b 45 08             	mov    0x8(%ebp),%eax
  80097f:	83 ec 08             	sub    $0x8,%esp
  800982:	ff 75 f4             	pushl  -0xc(%ebp)
  800985:	50                   	push   %eax
  800986:	e8 ff fe ff ff       	call   80088a <vcprintf>
  80098b:	83 c4 10             	add    $0x10,%esp
  80098e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800991:	e8 d1 0e 00 00       	call   801867 <sys_unlock_cons>
	return cnt;
  800996:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800999:	c9                   	leave  
  80099a:	c3                   	ret    

0080099b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80099b:	55                   	push   %ebp
  80099c:	89 e5                	mov    %esp,%ebp
  80099e:	53                   	push   %ebx
  80099f:	83 ec 14             	sub    $0x14,%esp
  8009a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8009a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8009ae:	8b 45 18             	mov    0x18(%ebp),%eax
  8009b1:	ba 00 00 00 00       	mov    $0x0,%edx
  8009b6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009b9:	77 55                	ja     800a10 <printnum+0x75>
  8009bb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009be:	72 05                	jb     8009c5 <printnum+0x2a>
  8009c0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8009c3:	77 4b                	ja     800a10 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8009c5:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8009c8:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8009cb:	8b 45 18             	mov    0x18(%ebp),%eax
  8009ce:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d3:	52                   	push   %edx
  8009d4:	50                   	push   %eax
  8009d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8009d8:	ff 75 f0             	pushl  -0x10(%ebp)
  8009db:	e8 74 13 00 00       	call   801d54 <__udivdi3>
  8009e0:	83 c4 10             	add    $0x10,%esp
  8009e3:	83 ec 04             	sub    $0x4,%esp
  8009e6:	ff 75 20             	pushl  0x20(%ebp)
  8009e9:	53                   	push   %ebx
  8009ea:	ff 75 18             	pushl  0x18(%ebp)
  8009ed:	52                   	push   %edx
  8009ee:	50                   	push   %eax
  8009ef:	ff 75 0c             	pushl  0xc(%ebp)
  8009f2:	ff 75 08             	pushl  0x8(%ebp)
  8009f5:	e8 a1 ff ff ff       	call   80099b <printnum>
  8009fa:	83 c4 20             	add    $0x20,%esp
  8009fd:	eb 1a                	jmp    800a19 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8009ff:	83 ec 08             	sub    $0x8,%esp
  800a02:	ff 75 0c             	pushl  0xc(%ebp)
  800a05:	ff 75 20             	pushl  0x20(%ebp)
  800a08:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0b:	ff d0                	call   *%eax
  800a0d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800a10:	ff 4d 1c             	decl   0x1c(%ebp)
  800a13:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800a17:	7f e6                	jg     8009ff <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800a19:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800a1c:	bb 00 00 00 00       	mov    $0x0,%ebx
  800a21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a24:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a27:	53                   	push   %ebx
  800a28:	51                   	push   %ecx
  800a29:	52                   	push   %edx
  800a2a:	50                   	push   %eax
  800a2b:	e8 34 14 00 00       	call   801e64 <__umoddi3>
  800a30:	83 c4 10             	add    $0x10,%esp
  800a33:	05 b4 27 80 00       	add    $0x8027b4,%eax
  800a38:	8a 00                	mov    (%eax),%al
  800a3a:	0f be c0             	movsbl %al,%eax
  800a3d:	83 ec 08             	sub    $0x8,%esp
  800a40:	ff 75 0c             	pushl  0xc(%ebp)
  800a43:	50                   	push   %eax
  800a44:	8b 45 08             	mov    0x8(%ebp),%eax
  800a47:	ff d0                	call   *%eax
  800a49:	83 c4 10             	add    $0x10,%esp
}
  800a4c:	90                   	nop
  800a4d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a50:	c9                   	leave  
  800a51:	c3                   	ret    

00800a52 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800a52:	55                   	push   %ebp
  800a53:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a55:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a59:	7e 1c                	jle    800a77 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5e:	8b 00                	mov    (%eax),%eax
  800a60:	8d 50 08             	lea    0x8(%eax),%edx
  800a63:	8b 45 08             	mov    0x8(%ebp),%eax
  800a66:	89 10                	mov    %edx,(%eax)
  800a68:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6b:	8b 00                	mov    (%eax),%eax
  800a6d:	83 e8 08             	sub    $0x8,%eax
  800a70:	8b 50 04             	mov    0x4(%eax),%edx
  800a73:	8b 00                	mov    (%eax),%eax
  800a75:	eb 40                	jmp    800ab7 <getuint+0x65>
	else if (lflag)
  800a77:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a7b:	74 1e                	je     800a9b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a80:	8b 00                	mov    (%eax),%eax
  800a82:	8d 50 04             	lea    0x4(%eax),%edx
  800a85:	8b 45 08             	mov    0x8(%ebp),%eax
  800a88:	89 10                	mov    %edx,(%eax)
  800a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8d:	8b 00                	mov    (%eax),%eax
  800a8f:	83 e8 04             	sub    $0x4,%eax
  800a92:	8b 00                	mov    (%eax),%eax
  800a94:	ba 00 00 00 00       	mov    $0x0,%edx
  800a99:	eb 1c                	jmp    800ab7 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800a9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9e:	8b 00                	mov    (%eax),%eax
  800aa0:	8d 50 04             	lea    0x4(%eax),%edx
  800aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa6:	89 10                	mov    %edx,(%eax)
  800aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aab:	8b 00                	mov    (%eax),%eax
  800aad:	83 e8 04             	sub    $0x4,%eax
  800ab0:	8b 00                	mov    (%eax),%eax
  800ab2:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ab7:	5d                   	pop    %ebp
  800ab8:	c3                   	ret    

00800ab9 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ab9:	55                   	push   %ebp
  800aba:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800abc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ac0:	7e 1c                	jle    800ade <getint+0x25>
		return va_arg(*ap, long long);
  800ac2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac5:	8b 00                	mov    (%eax),%eax
  800ac7:	8d 50 08             	lea    0x8(%eax),%edx
  800aca:	8b 45 08             	mov    0x8(%ebp),%eax
  800acd:	89 10                	mov    %edx,(%eax)
  800acf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad2:	8b 00                	mov    (%eax),%eax
  800ad4:	83 e8 08             	sub    $0x8,%eax
  800ad7:	8b 50 04             	mov    0x4(%eax),%edx
  800ada:	8b 00                	mov    (%eax),%eax
  800adc:	eb 38                	jmp    800b16 <getint+0x5d>
	else if (lflag)
  800ade:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ae2:	74 1a                	je     800afe <getint+0x45>
		return va_arg(*ap, long);
  800ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae7:	8b 00                	mov    (%eax),%eax
  800ae9:	8d 50 04             	lea    0x4(%eax),%edx
  800aec:	8b 45 08             	mov    0x8(%ebp),%eax
  800aef:	89 10                	mov    %edx,(%eax)
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	8b 00                	mov    (%eax),%eax
  800af6:	83 e8 04             	sub    $0x4,%eax
  800af9:	8b 00                	mov    (%eax),%eax
  800afb:	99                   	cltd   
  800afc:	eb 18                	jmp    800b16 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800afe:	8b 45 08             	mov    0x8(%ebp),%eax
  800b01:	8b 00                	mov    (%eax),%eax
  800b03:	8d 50 04             	lea    0x4(%eax),%edx
  800b06:	8b 45 08             	mov    0x8(%ebp),%eax
  800b09:	89 10                	mov    %edx,(%eax)
  800b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0e:	8b 00                	mov    (%eax),%eax
  800b10:	83 e8 04             	sub    $0x4,%eax
  800b13:	8b 00                	mov    (%eax),%eax
  800b15:	99                   	cltd   
}
  800b16:	5d                   	pop    %ebp
  800b17:	c3                   	ret    

00800b18 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800b18:	55                   	push   %ebp
  800b19:	89 e5                	mov    %esp,%ebp
  800b1b:	56                   	push   %esi
  800b1c:	53                   	push   %ebx
  800b1d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b20:	eb 17                	jmp    800b39 <vprintfmt+0x21>
			if (ch == '\0')
  800b22:	85 db                	test   %ebx,%ebx
  800b24:	0f 84 c1 03 00 00    	je     800eeb <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800b2a:	83 ec 08             	sub    $0x8,%esp
  800b2d:	ff 75 0c             	pushl  0xc(%ebp)
  800b30:	53                   	push   %ebx
  800b31:	8b 45 08             	mov    0x8(%ebp),%eax
  800b34:	ff d0                	call   *%eax
  800b36:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b39:	8b 45 10             	mov    0x10(%ebp),%eax
  800b3c:	8d 50 01             	lea    0x1(%eax),%edx
  800b3f:	89 55 10             	mov    %edx,0x10(%ebp)
  800b42:	8a 00                	mov    (%eax),%al
  800b44:	0f b6 d8             	movzbl %al,%ebx
  800b47:	83 fb 25             	cmp    $0x25,%ebx
  800b4a:	75 d6                	jne    800b22 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800b4c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800b50:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800b57:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800b5e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800b65:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800b6c:	8b 45 10             	mov    0x10(%ebp),%eax
  800b6f:	8d 50 01             	lea    0x1(%eax),%edx
  800b72:	89 55 10             	mov    %edx,0x10(%ebp)
  800b75:	8a 00                	mov    (%eax),%al
  800b77:	0f b6 d8             	movzbl %al,%ebx
  800b7a:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800b7d:	83 f8 5b             	cmp    $0x5b,%eax
  800b80:	0f 87 3d 03 00 00    	ja     800ec3 <vprintfmt+0x3ab>
  800b86:	8b 04 85 d8 27 80 00 	mov    0x8027d8(,%eax,4),%eax
  800b8d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800b8f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800b93:	eb d7                	jmp    800b6c <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800b95:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800b99:	eb d1                	jmp    800b6c <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b9b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ba2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ba5:	89 d0                	mov    %edx,%eax
  800ba7:	c1 e0 02             	shl    $0x2,%eax
  800baa:	01 d0                	add    %edx,%eax
  800bac:	01 c0                	add    %eax,%eax
  800bae:	01 d8                	add    %ebx,%eax
  800bb0:	83 e8 30             	sub    $0x30,%eax
  800bb3:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800bb6:	8b 45 10             	mov    0x10(%ebp),%eax
  800bb9:	8a 00                	mov    (%eax),%al
  800bbb:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800bbe:	83 fb 2f             	cmp    $0x2f,%ebx
  800bc1:	7e 3e                	jle    800c01 <vprintfmt+0xe9>
  800bc3:	83 fb 39             	cmp    $0x39,%ebx
  800bc6:	7f 39                	jg     800c01 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800bc8:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800bcb:	eb d5                	jmp    800ba2 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800bcd:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd0:	83 c0 04             	add    $0x4,%eax
  800bd3:	89 45 14             	mov    %eax,0x14(%ebp)
  800bd6:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd9:	83 e8 04             	sub    $0x4,%eax
  800bdc:	8b 00                	mov    (%eax),%eax
  800bde:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800be1:	eb 1f                	jmp    800c02 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800be3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800be7:	79 83                	jns    800b6c <vprintfmt+0x54>
				width = 0;
  800be9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800bf0:	e9 77 ff ff ff       	jmp    800b6c <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800bf5:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800bfc:	e9 6b ff ff ff       	jmp    800b6c <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800c01:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800c02:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c06:	0f 89 60 ff ff ff    	jns    800b6c <vprintfmt+0x54>
				width = precision, precision = -1;
  800c0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c0f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800c12:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800c19:	e9 4e ff ff ff       	jmp    800b6c <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800c1e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800c21:	e9 46 ff ff ff       	jmp    800b6c <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800c26:	8b 45 14             	mov    0x14(%ebp),%eax
  800c29:	83 c0 04             	add    $0x4,%eax
  800c2c:	89 45 14             	mov    %eax,0x14(%ebp)
  800c2f:	8b 45 14             	mov    0x14(%ebp),%eax
  800c32:	83 e8 04             	sub    $0x4,%eax
  800c35:	8b 00                	mov    (%eax),%eax
  800c37:	83 ec 08             	sub    $0x8,%esp
  800c3a:	ff 75 0c             	pushl  0xc(%ebp)
  800c3d:	50                   	push   %eax
  800c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c41:	ff d0                	call   *%eax
  800c43:	83 c4 10             	add    $0x10,%esp
			break;
  800c46:	e9 9b 02 00 00       	jmp    800ee6 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800c4b:	8b 45 14             	mov    0x14(%ebp),%eax
  800c4e:	83 c0 04             	add    $0x4,%eax
  800c51:	89 45 14             	mov    %eax,0x14(%ebp)
  800c54:	8b 45 14             	mov    0x14(%ebp),%eax
  800c57:	83 e8 04             	sub    $0x4,%eax
  800c5a:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800c5c:	85 db                	test   %ebx,%ebx
  800c5e:	79 02                	jns    800c62 <vprintfmt+0x14a>
				err = -err;
  800c60:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800c62:	83 fb 64             	cmp    $0x64,%ebx
  800c65:	7f 0b                	jg     800c72 <vprintfmt+0x15a>
  800c67:	8b 34 9d 20 26 80 00 	mov    0x802620(,%ebx,4),%esi
  800c6e:	85 f6                	test   %esi,%esi
  800c70:	75 19                	jne    800c8b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800c72:	53                   	push   %ebx
  800c73:	68 c5 27 80 00       	push   $0x8027c5
  800c78:	ff 75 0c             	pushl  0xc(%ebp)
  800c7b:	ff 75 08             	pushl  0x8(%ebp)
  800c7e:	e8 70 02 00 00       	call   800ef3 <printfmt>
  800c83:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800c86:	e9 5b 02 00 00       	jmp    800ee6 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800c8b:	56                   	push   %esi
  800c8c:	68 ce 27 80 00       	push   $0x8027ce
  800c91:	ff 75 0c             	pushl  0xc(%ebp)
  800c94:	ff 75 08             	pushl  0x8(%ebp)
  800c97:	e8 57 02 00 00       	call   800ef3 <printfmt>
  800c9c:	83 c4 10             	add    $0x10,%esp
			break;
  800c9f:	e9 42 02 00 00       	jmp    800ee6 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ca4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ca7:	83 c0 04             	add    $0x4,%eax
  800caa:	89 45 14             	mov    %eax,0x14(%ebp)
  800cad:	8b 45 14             	mov    0x14(%ebp),%eax
  800cb0:	83 e8 04             	sub    $0x4,%eax
  800cb3:	8b 30                	mov    (%eax),%esi
  800cb5:	85 f6                	test   %esi,%esi
  800cb7:	75 05                	jne    800cbe <vprintfmt+0x1a6>
				p = "(null)";
  800cb9:	be d1 27 80 00       	mov    $0x8027d1,%esi
			if (width > 0 && padc != '-')
  800cbe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cc2:	7e 6d                	jle    800d31 <vprintfmt+0x219>
  800cc4:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800cc8:	74 67                	je     800d31 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800cca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ccd:	83 ec 08             	sub    $0x8,%esp
  800cd0:	50                   	push   %eax
  800cd1:	56                   	push   %esi
  800cd2:	e8 1e 03 00 00       	call   800ff5 <strnlen>
  800cd7:	83 c4 10             	add    $0x10,%esp
  800cda:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800cdd:	eb 16                	jmp    800cf5 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800cdf:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ce3:	83 ec 08             	sub    $0x8,%esp
  800ce6:	ff 75 0c             	pushl  0xc(%ebp)
  800ce9:	50                   	push   %eax
  800cea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ced:	ff d0                	call   *%eax
  800cef:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800cf2:	ff 4d e4             	decl   -0x1c(%ebp)
  800cf5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cf9:	7f e4                	jg     800cdf <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800cfb:	eb 34                	jmp    800d31 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800cfd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800d01:	74 1c                	je     800d1f <vprintfmt+0x207>
  800d03:	83 fb 1f             	cmp    $0x1f,%ebx
  800d06:	7e 05                	jle    800d0d <vprintfmt+0x1f5>
  800d08:	83 fb 7e             	cmp    $0x7e,%ebx
  800d0b:	7e 12                	jle    800d1f <vprintfmt+0x207>
					putch('?', putdat);
  800d0d:	83 ec 08             	sub    $0x8,%esp
  800d10:	ff 75 0c             	pushl  0xc(%ebp)
  800d13:	6a 3f                	push   $0x3f
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	ff d0                	call   *%eax
  800d1a:	83 c4 10             	add    $0x10,%esp
  800d1d:	eb 0f                	jmp    800d2e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800d1f:	83 ec 08             	sub    $0x8,%esp
  800d22:	ff 75 0c             	pushl  0xc(%ebp)
  800d25:	53                   	push   %ebx
  800d26:	8b 45 08             	mov    0x8(%ebp),%eax
  800d29:	ff d0                	call   *%eax
  800d2b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800d2e:	ff 4d e4             	decl   -0x1c(%ebp)
  800d31:	89 f0                	mov    %esi,%eax
  800d33:	8d 70 01             	lea    0x1(%eax),%esi
  800d36:	8a 00                	mov    (%eax),%al
  800d38:	0f be d8             	movsbl %al,%ebx
  800d3b:	85 db                	test   %ebx,%ebx
  800d3d:	74 24                	je     800d63 <vprintfmt+0x24b>
  800d3f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d43:	78 b8                	js     800cfd <vprintfmt+0x1e5>
  800d45:	ff 4d e0             	decl   -0x20(%ebp)
  800d48:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d4c:	79 af                	jns    800cfd <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d4e:	eb 13                	jmp    800d63 <vprintfmt+0x24b>
				putch(' ', putdat);
  800d50:	83 ec 08             	sub    $0x8,%esp
  800d53:	ff 75 0c             	pushl  0xc(%ebp)
  800d56:	6a 20                	push   $0x20
  800d58:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5b:	ff d0                	call   *%eax
  800d5d:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d60:	ff 4d e4             	decl   -0x1c(%ebp)
  800d63:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800d67:	7f e7                	jg     800d50 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800d69:	e9 78 01 00 00       	jmp    800ee6 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800d6e:	83 ec 08             	sub    $0x8,%esp
  800d71:	ff 75 e8             	pushl  -0x18(%ebp)
  800d74:	8d 45 14             	lea    0x14(%ebp),%eax
  800d77:	50                   	push   %eax
  800d78:	e8 3c fd ff ff       	call   800ab9 <getint>
  800d7d:	83 c4 10             	add    $0x10,%esp
  800d80:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d83:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800d86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d89:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d8c:	85 d2                	test   %edx,%edx
  800d8e:	79 23                	jns    800db3 <vprintfmt+0x29b>
				putch('-', putdat);
  800d90:	83 ec 08             	sub    $0x8,%esp
  800d93:	ff 75 0c             	pushl  0xc(%ebp)
  800d96:	6a 2d                	push   $0x2d
  800d98:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9b:	ff d0                	call   *%eax
  800d9d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800da0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da6:	f7 d8                	neg    %eax
  800da8:	83 d2 00             	adc    $0x0,%edx
  800dab:	f7 da                	neg    %edx
  800dad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800db0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800db3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800dba:	e9 bc 00 00 00       	jmp    800e7b <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800dbf:	83 ec 08             	sub    $0x8,%esp
  800dc2:	ff 75 e8             	pushl  -0x18(%ebp)
  800dc5:	8d 45 14             	lea    0x14(%ebp),%eax
  800dc8:	50                   	push   %eax
  800dc9:	e8 84 fc ff ff       	call   800a52 <getuint>
  800dce:	83 c4 10             	add    $0x10,%esp
  800dd1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dd4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800dd7:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800dde:	e9 98 00 00 00       	jmp    800e7b <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800de3:	83 ec 08             	sub    $0x8,%esp
  800de6:	ff 75 0c             	pushl  0xc(%ebp)
  800de9:	6a 58                	push   $0x58
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	ff d0                	call   *%eax
  800df0:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800df3:	83 ec 08             	sub    $0x8,%esp
  800df6:	ff 75 0c             	pushl  0xc(%ebp)
  800df9:	6a 58                	push   $0x58
  800dfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfe:	ff d0                	call   *%eax
  800e00:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800e03:	83 ec 08             	sub    $0x8,%esp
  800e06:	ff 75 0c             	pushl  0xc(%ebp)
  800e09:	6a 58                	push   $0x58
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	ff d0                	call   *%eax
  800e10:	83 c4 10             	add    $0x10,%esp
			break;
  800e13:	e9 ce 00 00 00       	jmp    800ee6 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800e18:	83 ec 08             	sub    $0x8,%esp
  800e1b:	ff 75 0c             	pushl  0xc(%ebp)
  800e1e:	6a 30                	push   $0x30
  800e20:	8b 45 08             	mov    0x8(%ebp),%eax
  800e23:	ff d0                	call   *%eax
  800e25:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800e28:	83 ec 08             	sub    $0x8,%esp
  800e2b:	ff 75 0c             	pushl  0xc(%ebp)
  800e2e:	6a 78                	push   $0x78
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	ff d0                	call   *%eax
  800e35:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800e38:	8b 45 14             	mov    0x14(%ebp),%eax
  800e3b:	83 c0 04             	add    $0x4,%eax
  800e3e:	89 45 14             	mov    %eax,0x14(%ebp)
  800e41:	8b 45 14             	mov    0x14(%ebp),%eax
  800e44:	83 e8 04             	sub    $0x4,%eax
  800e47:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800e49:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e4c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800e53:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800e5a:	eb 1f                	jmp    800e7b <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800e5c:	83 ec 08             	sub    $0x8,%esp
  800e5f:	ff 75 e8             	pushl  -0x18(%ebp)
  800e62:	8d 45 14             	lea    0x14(%ebp),%eax
  800e65:	50                   	push   %eax
  800e66:	e8 e7 fb ff ff       	call   800a52 <getuint>
  800e6b:	83 c4 10             	add    $0x10,%esp
  800e6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e71:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800e74:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800e7b:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800e7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e82:	83 ec 04             	sub    $0x4,%esp
  800e85:	52                   	push   %edx
  800e86:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e89:	50                   	push   %eax
  800e8a:	ff 75 f4             	pushl  -0xc(%ebp)
  800e8d:	ff 75 f0             	pushl  -0x10(%ebp)
  800e90:	ff 75 0c             	pushl  0xc(%ebp)
  800e93:	ff 75 08             	pushl  0x8(%ebp)
  800e96:	e8 00 fb ff ff       	call   80099b <printnum>
  800e9b:	83 c4 20             	add    $0x20,%esp
			break;
  800e9e:	eb 46                	jmp    800ee6 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ea0:	83 ec 08             	sub    $0x8,%esp
  800ea3:	ff 75 0c             	pushl  0xc(%ebp)
  800ea6:	53                   	push   %ebx
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	ff d0                	call   *%eax
  800eac:	83 c4 10             	add    $0x10,%esp
			break;
  800eaf:	eb 35                	jmp    800ee6 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800eb1:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
			break;
  800eb8:	eb 2c                	jmp    800ee6 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800eba:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
			break;
  800ec1:	eb 23                	jmp    800ee6 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ec3:	83 ec 08             	sub    $0x8,%esp
  800ec6:	ff 75 0c             	pushl  0xc(%ebp)
  800ec9:	6a 25                	push   $0x25
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	ff d0                	call   *%eax
  800ed0:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800ed3:	ff 4d 10             	decl   0x10(%ebp)
  800ed6:	eb 03                	jmp    800edb <vprintfmt+0x3c3>
  800ed8:	ff 4d 10             	decl   0x10(%ebp)
  800edb:	8b 45 10             	mov    0x10(%ebp),%eax
  800ede:	48                   	dec    %eax
  800edf:	8a 00                	mov    (%eax),%al
  800ee1:	3c 25                	cmp    $0x25,%al
  800ee3:	75 f3                	jne    800ed8 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ee5:	90                   	nop
		}
	}
  800ee6:	e9 35 fc ff ff       	jmp    800b20 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800eeb:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800eec:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800eef:	5b                   	pop    %ebx
  800ef0:	5e                   	pop    %esi
  800ef1:	5d                   	pop    %ebp
  800ef2:	c3                   	ret    

00800ef3 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800ef3:	55                   	push   %ebp
  800ef4:	89 e5                	mov    %esp,%ebp
  800ef6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ef9:	8d 45 10             	lea    0x10(%ebp),%eax
  800efc:	83 c0 04             	add    $0x4,%eax
  800eff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800f02:	8b 45 10             	mov    0x10(%ebp),%eax
  800f05:	ff 75 f4             	pushl  -0xc(%ebp)
  800f08:	50                   	push   %eax
  800f09:	ff 75 0c             	pushl  0xc(%ebp)
  800f0c:	ff 75 08             	pushl  0x8(%ebp)
  800f0f:	e8 04 fc ff ff       	call   800b18 <vprintfmt>
  800f14:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800f17:	90                   	nop
  800f18:	c9                   	leave  
  800f19:	c3                   	ret    

00800f1a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800f1a:	55                   	push   %ebp
  800f1b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800f1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f20:	8b 40 08             	mov    0x8(%eax),%eax
  800f23:	8d 50 01             	lea    0x1(%eax),%edx
  800f26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f29:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800f2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2f:	8b 10                	mov    (%eax),%edx
  800f31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f34:	8b 40 04             	mov    0x4(%eax),%eax
  800f37:	39 c2                	cmp    %eax,%edx
  800f39:	73 12                	jae    800f4d <sprintputch+0x33>
		*b->buf++ = ch;
  800f3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3e:	8b 00                	mov    (%eax),%eax
  800f40:	8d 48 01             	lea    0x1(%eax),%ecx
  800f43:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f46:	89 0a                	mov    %ecx,(%edx)
  800f48:	8b 55 08             	mov    0x8(%ebp),%edx
  800f4b:	88 10                	mov    %dl,(%eax)
}
  800f4d:	90                   	nop
  800f4e:	5d                   	pop    %ebp
  800f4f:	c3                   	ret    

00800f50 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800f50:	55                   	push   %ebp
  800f51:	89 e5                	mov    %esp,%ebp
  800f53:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800f56:	8b 45 08             	mov    0x8(%ebp),%eax
  800f59:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800f5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f62:	8b 45 08             	mov    0x8(%ebp),%eax
  800f65:	01 d0                	add    %edx,%eax
  800f67:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f6a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800f71:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800f75:	74 06                	je     800f7d <vsnprintf+0x2d>
  800f77:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f7b:	7f 07                	jg     800f84 <vsnprintf+0x34>
		return -E_INVAL;
  800f7d:	b8 03 00 00 00       	mov    $0x3,%eax
  800f82:	eb 20                	jmp    800fa4 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800f84:	ff 75 14             	pushl  0x14(%ebp)
  800f87:	ff 75 10             	pushl  0x10(%ebp)
  800f8a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800f8d:	50                   	push   %eax
  800f8e:	68 1a 0f 80 00       	push   $0x800f1a
  800f93:	e8 80 fb ff ff       	call   800b18 <vprintfmt>
  800f98:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800f9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800f9e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800fa1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800fa4:	c9                   	leave  
  800fa5:	c3                   	ret    

00800fa6 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800fa6:	55                   	push   %ebp
  800fa7:	89 e5                	mov    %esp,%ebp
  800fa9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800fac:	8d 45 10             	lea    0x10(%ebp),%eax
  800faf:	83 c0 04             	add    $0x4,%eax
  800fb2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800fb5:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb8:	ff 75 f4             	pushl  -0xc(%ebp)
  800fbb:	50                   	push   %eax
  800fbc:	ff 75 0c             	pushl  0xc(%ebp)
  800fbf:	ff 75 08             	pushl  0x8(%ebp)
  800fc2:	e8 89 ff ff ff       	call   800f50 <vsnprintf>
  800fc7:	83 c4 10             	add    $0x10,%esp
  800fca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800fcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fd0:	c9                   	leave  
  800fd1:	c3                   	ret    

00800fd2 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800fd2:	55                   	push   %ebp
  800fd3:	89 e5                	mov    %esp,%ebp
  800fd5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800fd8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800fdf:	eb 06                	jmp    800fe7 <strlen+0x15>
		n++;
  800fe1:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800fe4:	ff 45 08             	incl   0x8(%ebp)
  800fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fea:	8a 00                	mov    (%eax),%al
  800fec:	84 c0                	test   %al,%al
  800fee:	75 f1                	jne    800fe1 <strlen+0xf>
		n++;
	return n;
  800ff0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ff3:	c9                   	leave  
  800ff4:	c3                   	ret    

00800ff5 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ff5:	55                   	push   %ebp
  800ff6:	89 e5                	mov    %esp,%ebp
  800ff8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ffb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801002:	eb 09                	jmp    80100d <strnlen+0x18>
		n++;
  801004:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801007:	ff 45 08             	incl   0x8(%ebp)
  80100a:	ff 4d 0c             	decl   0xc(%ebp)
  80100d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801011:	74 09                	je     80101c <strnlen+0x27>
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	8a 00                	mov    (%eax),%al
  801018:	84 c0                	test   %al,%al
  80101a:	75 e8                	jne    801004 <strnlen+0xf>
		n++;
	return n;
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80101f:	c9                   	leave  
  801020:	c3                   	ret    

00801021 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801021:	55                   	push   %ebp
  801022:	89 e5                	mov    %esp,%ebp
  801024:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801027:	8b 45 08             	mov    0x8(%ebp),%eax
  80102a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80102d:	90                   	nop
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
  801031:	8d 50 01             	lea    0x1(%eax),%edx
  801034:	89 55 08             	mov    %edx,0x8(%ebp)
  801037:	8b 55 0c             	mov    0xc(%ebp),%edx
  80103a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801040:	8a 12                	mov    (%edx),%dl
  801042:	88 10                	mov    %dl,(%eax)
  801044:	8a 00                	mov    (%eax),%al
  801046:	84 c0                	test   %al,%al
  801048:	75 e4                	jne    80102e <strcpy+0xd>
		/* do nothing */;
	return ret;
  80104a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80104d:	c9                   	leave  
  80104e:	c3                   	ret    

0080104f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80104f:	55                   	push   %ebp
  801050:	89 e5                	mov    %esp,%ebp
  801052:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801055:	8b 45 08             	mov    0x8(%ebp),%eax
  801058:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80105b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801062:	eb 1f                	jmp    801083 <strncpy+0x34>
		*dst++ = *src;
  801064:	8b 45 08             	mov    0x8(%ebp),%eax
  801067:	8d 50 01             	lea    0x1(%eax),%edx
  80106a:	89 55 08             	mov    %edx,0x8(%ebp)
  80106d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801070:	8a 12                	mov    (%edx),%dl
  801072:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801074:	8b 45 0c             	mov    0xc(%ebp),%eax
  801077:	8a 00                	mov    (%eax),%al
  801079:	84 c0                	test   %al,%al
  80107b:	74 03                	je     801080 <strncpy+0x31>
			src++;
  80107d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801080:	ff 45 fc             	incl   -0x4(%ebp)
  801083:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801086:	3b 45 10             	cmp    0x10(%ebp),%eax
  801089:	72 d9                	jb     801064 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80108b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80108e:	c9                   	leave  
  80108f:	c3                   	ret    

00801090 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801090:	55                   	push   %ebp
  801091:	89 e5                	mov    %esp,%ebp
  801093:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80109c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010a0:	74 30                	je     8010d2 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8010a2:	eb 16                	jmp    8010ba <strlcpy+0x2a>
			*dst++ = *src++;
  8010a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a7:	8d 50 01             	lea    0x1(%eax),%edx
  8010aa:	89 55 08             	mov    %edx,0x8(%ebp)
  8010ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010b0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010b3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8010b6:	8a 12                	mov    (%edx),%dl
  8010b8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8010ba:	ff 4d 10             	decl   0x10(%ebp)
  8010bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010c1:	74 09                	je     8010cc <strlcpy+0x3c>
  8010c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c6:	8a 00                	mov    (%eax),%al
  8010c8:	84 c0                	test   %al,%al
  8010ca:	75 d8                	jne    8010a4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8010cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cf:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8010d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8010d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d8:	29 c2                	sub    %eax,%edx
  8010da:	89 d0                	mov    %edx,%eax
}
  8010dc:	c9                   	leave  
  8010dd:	c3                   	ret    

008010de <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8010de:	55                   	push   %ebp
  8010df:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8010e1:	eb 06                	jmp    8010e9 <strcmp+0xb>
		p++, q++;
  8010e3:	ff 45 08             	incl   0x8(%ebp)
  8010e6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8010e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ec:	8a 00                	mov    (%eax),%al
  8010ee:	84 c0                	test   %al,%al
  8010f0:	74 0e                	je     801100 <strcmp+0x22>
  8010f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f5:	8a 10                	mov    (%eax),%dl
  8010f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fa:	8a 00                	mov    (%eax),%al
  8010fc:	38 c2                	cmp    %al,%dl
  8010fe:	74 e3                	je     8010e3 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801100:	8b 45 08             	mov    0x8(%ebp),%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	0f b6 d0             	movzbl %al,%edx
  801108:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	0f b6 c0             	movzbl %al,%eax
  801110:	29 c2                	sub    %eax,%edx
  801112:	89 d0                	mov    %edx,%eax
}
  801114:	5d                   	pop    %ebp
  801115:	c3                   	ret    

00801116 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801116:	55                   	push   %ebp
  801117:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801119:	eb 09                	jmp    801124 <strncmp+0xe>
		n--, p++, q++;
  80111b:	ff 4d 10             	decl   0x10(%ebp)
  80111e:	ff 45 08             	incl   0x8(%ebp)
  801121:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801124:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801128:	74 17                	je     801141 <strncmp+0x2b>
  80112a:	8b 45 08             	mov    0x8(%ebp),%eax
  80112d:	8a 00                	mov    (%eax),%al
  80112f:	84 c0                	test   %al,%al
  801131:	74 0e                	je     801141 <strncmp+0x2b>
  801133:	8b 45 08             	mov    0x8(%ebp),%eax
  801136:	8a 10                	mov    (%eax),%dl
  801138:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113b:	8a 00                	mov    (%eax),%al
  80113d:	38 c2                	cmp    %al,%dl
  80113f:	74 da                	je     80111b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801141:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801145:	75 07                	jne    80114e <strncmp+0x38>
		return 0;
  801147:	b8 00 00 00 00       	mov    $0x0,%eax
  80114c:	eb 14                	jmp    801162 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80114e:	8b 45 08             	mov    0x8(%ebp),%eax
  801151:	8a 00                	mov    (%eax),%al
  801153:	0f b6 d0             	movzbl %al,%edx
  801156:	8b 45 0c             	mov    0xc(%ebp),%eax
  801159:	8a 00                	mov    (%eax),%al
  80115b:	0f b6 c0             	movzbl %al,%eax
  80115e:	29 c2                	sub    %eax,%edx
  801160:	89 d0                	mov    %edx,%eax
}
  801162:	5d                   	pop    %ebp
  801163:	c3                   	ret    

00801164 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801164:	55                   	push   %ebp
  801165:	89 e5                	mov    %esp,%ebp
  801167:	83 ec 04             	sub    $0x4,%esp
  80116a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801170:	eb 12                	jmp    801184 <strchr+0x20>
		if (*s == c)
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	8a 00                	mov    (%eax),%al
  801177:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80117a:	75 05                	jne    801181 <strchr+0x1d>
			return (char *) s;
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	eb 11                	jmp    801192 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801181:	ff 45 08             	incl   0x8(%ebp)
  801184:	8b 45 08             	mov    0x8(%ebp),%eax
  801187:	8a 00                	mov    (%eax),%al
  801189:	84 c0                	test   %al,%al
  80118b:	75 e5                	jne    801172 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80118d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801192:	c9                   	leave  
  801193:	c3                   	ret    

00801194 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801194:	55                   	push   %ebp
  801195:	89 e5                	mov    %esp,%ebp
  801197:	83 ec 04             	sub    $0x4,%esp
  80119a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80119d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8011a0:	eb 0d                	jmp    8011af <strfind+0x1b>
		if (*s == c)
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8011aa:	74 0e                	je     8011ba <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8011ac:	ff 45 08             	incl   0x8(%ebp)
  8011af:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b2:	8a 00                	mov    (%eax),%al
  8011b4:	84 c0                	test   %al,%al
  8011b6:	75 ea                	jne    8011a2 <strfind+0xe>
  8011b8:	eb 01                	jmp    8011bb <strfind+0x27>
		if (*s == c)
			break;
  8011ba:	90                   	nop
	return (char *) s;
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011be:	c9                   	leave  
  8011bf:	c3                   	ret    

008011c0 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8011c0:	55                   	push   %ebp
  8011c1:	89 e5                	mov    %esp,%ebp
  8011c3:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8011c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8011cc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011d0:	76 63                	jbe    801235 <memset+0x75>
		uint64 data_block = c;
  8011d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011d5:	99                   	cltd   
  8011d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d9:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8011dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011e2:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8011e6:	c1 e0 08             	shl    $0x8,%eax
  8011e9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8011ec:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8011ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011f2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011f5:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8011f9:	c1 e0 10             	shl    $0x10,%eax
  8011fc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8011ff:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801202:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801205:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801208:	89 c2                	mov    %eax,%edx
  80120a:	b8 00 00 00 00       	mov    $0x0,%eax
  80120f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801212:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801215:	eb 18                	jmp    80122f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801217:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80121a:	8d 41 08             	lea    0x8(%ecx),%eax
  80121d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801220:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801223:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801226:	89 01                	mov    %eax,(%ecx)
  801228:	89 51 04             	mov    %edx,0x4(%ecx)
  80122b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80122f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801233:	77 e2                	ja     801217 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801235:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801239:	74 23                	je     80125e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80123b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80123e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801241:	eb 0e                	jmp    801251 <memset+0x91>
			*p8++ = (uint8)c;
  801243:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801246:	8d 50 01             	lea    0x1(%eax),%edx
  801249:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80124c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80124f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801251:	8b 45 10             	mov    0x10(%ebp),%eax
  801254:	8d 50 ff             	lea    -0x1(%eax),%edx
  801257:	89 55 10             	mov    %edx,0x10(%ebp)
  80125a:	85 c0                	test   %eax,%eax
  80125c:	75 e5                	jne    801243 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80125e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801261:	c9                   	leave  
  801262:	c3                   	ret    

00801263 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801263:	55                   	push   %ebp
  801264:	89 e5                	mov    %esp,%ebp
  801266:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801269:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80126f:	8b 45 08             	mov    0x8(%ebp),%eax
  801272:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801275:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801279:	76 24                	jbe    80129f <memcpy+0x3c>
		while(n >= 8){
  80127b:	eb 1c                	jmp    801299 <memcpy+0x36>
			*d64 = *s64;
  80127d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801280:	8b 50 04             	mov    0x4(%eax),%edx
  801283:	8b 00                	mov    (%eax),%eax
  801285:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801288:	89 01                	mov    %eax,(%ecx)
  80128a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80128d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801291:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801295:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801299:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80129d:	77 de                	ja     80127d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80129f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012a3:	74 31                	je     8012d6 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8012a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8012ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8012b1:	eb 16                	jmp    8012c9 <memcpy+0x66>
			*d8++ = *s8++;
  8012b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8012b6:	8d 50 01             	lea    0x1(%eax),%edx
  8012b9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8012bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012bf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012c2:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8012c5:	8a 12                	mov    (%edx),%dl
  8012c7:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8012c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012cf:	89 55 10             	mov    %edx,0x10(%ebp)
  8012d2:	85 c0                	test   %eax,%eax
  8012d4:	75 dd                	jne    8012b3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8012d6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012d9:	c9                   	leave  
  8012da:	c3                   	ret    

008012db <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8012db:	55                   	push   %ebp
  8012dc:	89 e5                	mov    %esp,%ebp
  8012de:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8012e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8012e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ea:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8012ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012f0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8012f3:	73 50                	jae    801345 <memmove+0x6a>
  8012f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012fb:	01 d0                	add    %edx,%eax
  8012fd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801300:	76 43                	jbe    801345 <memmove+0x6a>
		s += n;
  801302:	8b 45 10             	mov    0x10(%ebp),%eax
  801305:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801308:	8b 45 10             	mov    0x10(%ebp),%eax
  80130b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80130e:	eb 10                	jmp    801320 <memmove+0x45>
			*--d = *--s;
  801310:	ff 4d f8             	decl   -0x8(%ebp)
  801313:	ff 4d fc             	decl   -0x4(%ebp)
  801316:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801319:	8a 10                	mov    (%eax),%dl
  80131b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801320:	8b 45 10             	mov    0x10(%ebp),%eax
  801323:	8d 50 ff             	lea    -0x1(%eax),%edx
  801326:	89 55 10             	mov    %edx,0x10(%ebp)
  801329:	85 c0                	test   %eax,%eax
  80132b:	75 e3                	jne    801310 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80132d:	eb 23                	jmp    801352 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80132f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801332:	8d 50 01             	lea    0x1(%eax),%edx
  801335:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801338:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80133e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801341:	8a 12                	mov    (%edx),%dl
  801343:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801345:	8b 45 10             	mov    0x10(%ebp),%eax
  801348:	8d 50 ff             	lea    -0x1(%eax),%edx
  80134b:	89 55 10             	mov    %edx,0x10(%ebp)
  80134e:	85 c0                	test   %eax,%eax
  801350:	75 dd                	jne    80132f <memmove+0x54>
			*d++ = *s++;

	return dst;
  801352:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801355:	c9                   	leave  
  801356:	c3                   	ret    

00801357 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801357:	55                   	push   %ebp
  801358:	89 e5                	mov    %esp,%ebp
  80135a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80135d:	8b 45 08             	mov    0x8(%ebp),%eax
  801360:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801363:	8b 45 0c             	mov    0xc(%ebp),%eax
  801366:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801369:	eb 2a                	jmp    801395 <memcmp+0x3e>
		if (*s1 != *s2)
  80136b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80136e:	8a 10                	mov    (%eax),%dl
  801370:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	38 c2                	cmp    %al,%dl
  801377:	74 16                	je     80138f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801379:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80137c:	8a 00                	mov    (%eax),%al
  80137e:	0f b6 d0             	movzbl %al,%edx
  801381:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801384:	8a 00                	mov    (%eax),%al
  801386:	0f b6 c0             	movzbl %al,%eax
  801389:	29 c2                	sub    %eax,%edx
  80138b:	89 d0                	mov    %edx,%eax
  80138d:	eb 18                	jmp    8013a7 <memcmp+0x50>
		s1++, s2++;
  80138f:	ff 45 fc             	incl   -0x4(%ebp)
  801392:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801395:	8b 45 10             	mov    0x10(%ebp),%eax
  801398:	8d 50 ff             	lea    -0x1(%eax),%edx
  80139b:	89 55 10             	mov    %edx,0x10(%ebp)
  80139e:	85 c0                	test   %eax,%eax
  8013a0:	75 c9                	jne    80136b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8013a2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013a7:	c9                   	leave  
  8013a8:	c3                   	ret    

008013a9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8013a9:	55                   	push   %ebp
  8013aa:	89 e5                	mov    %esp,%ebp
  8013ac:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8013af:	8b 55 08             	mov    0x8(%ebp),%edx
  8013b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b5:	01 d0                	add    %edx,%eax
  8013b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8013ba:	eb 15                	jmp    8013d1 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	0f b6 d0             	movzbl %al,%edx
  8013c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c7:	0f b6 c0             	movzbl %al,%eax
  8013ca:	39 c2                	cmp    %eax,%edx
  8013cc:	74 0d                	je     8013db <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8013ce:	ff 45 08             	incl   0x8(%ebp)
  8013d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8013d7:	72 e3                	jb     8013bc <memfind+0x13>
  8013d9:	eb 01                	jmp    8013dc <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8013db:	90                   	nop
	return (void *) s;
  8013dc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013df:	c9                   	leave  
  8013e0:	c3                   	ret    

008013e1 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8013e1:	55                   	push   %ebp
  8013e2:	89 e5                	mov    %esp,%ebp
  8013e4:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8013e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8013ee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8013f5:	eb 03                	jmp    8013fa <strtol+0x19>
		s++;
  8013f7:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8013fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	3c 20                	cmp    $0x20,%al
  801401:	74 f4                	je     8013f7 <strtol+0x16>
  801403:	8b 45 08             	mov    0x8(%ebp),%eax
  801406:	8a 00                	mov    (%eax),%al
  801408:	3c 09                	cmp    $0x9,%al
  80140a:	74 eb                	je     8013f7 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80140c:	8b 45 08             	mov    0x8(%ebp),%eax
  80140f:	8a 00                	mov    (%eax),%al
  801411:	3c 2b                	cmp    $0x2b,%al
  801413:	75 05                	jne    80141a <strtol+0x39>
		s++;
  801415:	ff 45 08             	incl   0x8(%ebp)
  801418:	eb 13                	jmp    80142d <strtol+0x4c>
	else if (*s == '-')
  80141a:	8b 45 08             	mov    0x8(%ebp),%eax
  80141d:	8a 00                	mov    (%eax),%al
  80141f:	3c 2d                	cmp    $0x2d,%al
  801421:	75 0a                	jne    80142d <strtol+0x4c>
		s++, neg = 1;
  801423:	ff 45 08             	incl   0x8(%ebp)
  801426:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80142d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801431:	74 06                	je     801439 <strtol+0x58>
  801433:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801437:	75 20                	jne    801459 <strtol+0x78>
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8a 00                	mov    (%eax),%al
  80143e:	3c 30                	cmp    $0x30,%al
  801440:	75 17                	jne    801459 <strtol+0x78>
  801442:	8b 45 08             	mov    0x8(%ebp),%eax
  801445:	40                   	inc    %eax
  801446:	8a 00                	mov    (%eax),%al
  801448:	3c 78                	cmp    $0x78,%al
  80144a:	75 0d                	jne    801459 <strtol+0x78>
		s += 2, base = 16;
  80144c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801450:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801457:	eb 28                	jmp    801481 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801459:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80145d:	75 15                	jne    801474 <strtol+0x93>
  80145f:	8b 45 08             	mov    0x8(%ebp),%eax
  801462:	8a 00                	mov    (%eax),%al
  801464:	3c 30                	cmp    $0x30,%al
  801466:	75 0c                	jne    801474 <strtol+0x93>
		s++, base = 8;
  801468:	ff 45 08             	incl   0x8(%ebp)
  80146b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801472:	eb 0d                	jmp    801481 <strtol+0xa0>
	else if (base == 0)
  801474:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801478:	75 07                	jne    801481 <strtol+0xa0>
		base = 10;
  80147a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801481:	8b 45 08             	mov    0x8(%ebp),%eax
  801484:	8a 00                	mov    (%eax),%al
  801486:	3c 2f                	cmp    $0x2f,%al
  801488:	7e 19                	jle    8014a3 <strtol+0xc2>
  80148a:	8b 45 08             	mov    0x8(%ebp),%eax
  80148d:	8a 00                	mov    (%eax),%al
  80148f:	3c 39                	cmp    $0x39,%al
  801491:	7f 10                	jg     8014a3 <strtol+0xc2>
			dig = *s - '0';
  801493:	8b 45 08             	mov    0x8(%ebp),%eax
  801496:	8a 00                	mov    (%eax),%al
  801498:	0f be c0             	movsbl %al,%eax
  80149b:	83 e8 30             	sub    $0x30,%eax
  80149e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014a1:	eb 42                	jmp    8014e5 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8014a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a6:	8a 00                	mov    (%eax),%al
  8014a8:	3c 60                	cmp    $0x60,%al
  8014aa:	7e 19                	jle    8014c5 <strtol+0xe4>
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	3c 7a                	cmp    $0x7a,%al
  8014b3:	7f 10                	jg     8014c5 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8014b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b8:	8a 00                	mov    (%eax),%al
  8014ba:	0f be c0             	movsbl %al,%eax
  8014bd:	83 e8 57             	sub    $0x57,%eax
  8014c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014c3:	eb 20                	jmp    8014e5 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8014c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c8:	8a 00                	mov    (%eax),%al
  8014ca:	3c 40                	cmp    $0x40,%al
  8014cc:	7e 39                	jle    801507 <strtol+0x126>
  8014ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d1:	8a 00                	mov    (%eax),%al
  8014d3:	3c 5a                	cmp    $0x5a,%al
  8014d5:	7f 30                	jg     801507 <strtol+0x126>
			dig = *s - 'A' + 10;
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	8a 00                	mov    (%eax),%al
  8014dc:	0f be c0             	movsbl %al,%eax
  8014df:	83 e8 37             	sub    $0x37,%eax
  8014e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8014e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014e8:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014eb:	7d 19                	jge    801506 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8014ed:	ff 45 08             	incl   0x8(%ebp)
  8014f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014f3:	0f af 45 10          	imul   0x10(%ebp),%eax
  8014f7:	89 c2                	mov    %eax,%edx
  8014f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014fc:	01 d0                	add    %edx,%eax
  8014fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801501:	e9 7b ff ff ff       	jmp    801481 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801506:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801507:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80150b:	74 08                	je     801515 <strtol+0x134>
		*endptr = (char *) s;
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	8b 55 08             	mov    0x8(%ebp),%edx
  801513:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801515:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801519:	74 07                	je     801522 <strtol+0x141>
  80151b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80151e:	f7 d8                	neg    %eax
  801520:	eb 03                	jmp    801525 <strtol+0x144>
  801522:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801525:	c9                   	leave  
  801526:	c3                   	ret    

00801527 <ltostr>:

void
ltostr(long value, char *str)
{
  801527:	55                   	push   %ebp
  801528:	89 e5                	mov    %esp,%ebp
  80152a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80152d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801534:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80153b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80153f:	79 13                	jns    801554 <ltostr+0x2d>
	{
		neg = 1;
  801541:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80154e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801551:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80155c:	99                   	cltd   
  80155d:	f7 f9                	idiv   %ecx
  80155f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801562:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801565:	8d 50 01             	lea    0x1(%eax),%edx
  801568:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80156b:	89 c2                	mov    %eax,%edx
  80156d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801570:	01 d0                	add    %edx,%eax
  801572:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801575:	83 c2 30             	add    $0x30,%edx
  801578:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80157a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80157d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801582:	f7 e9                	imul   %ecx
  801584:	c1 fa 02             	sar    $0x2,%edx
  801587:	89 c8                	mov    %ecx,%eax
  801589:	c1 f8 1f             	sar    $0x1f,%eax
  80158c:	29 c2                	sub    %eax,%edx
  80158e:	89 d0                	mov    %edx,%eax
  801590:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801593:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801597:	75 bb                	jne    801554 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801599:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8015a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015a3:	48                   	dec    %eax
  8015a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8015a7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8015ab:	74 3d                	je     8015ea <ltostr+0xc3>
		start = 1 ;
  8015ad:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8015b4:	eb 34                	jmp    8015ea <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8015b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bc:	01 d0                	add    %edx,%eax
  8015be:	8a 00                	mov    (%eax),%al
  8015c0:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8015c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c9:	01 c2                	add    %eax,%edx
  8015cb:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8015ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d1:	01 c8                	add    %ecx,%eax
  8015d3:	8a 00                	mov    (%eax),%al
  8015d5:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8015d7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8015da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015dd:	01 c2                	add    %eax,%edx
  8015df:	8a 45 eb             	mov    -0x15(%ebp),%al
  8015e2:	88 02                	mov    %al,(%edx)
		start++ ;
  8015e4:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8015e7:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8015ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015ed:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015f0:	7c c4                	jl     8015b6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8015f2:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8015f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f8:	01 d0                	add    %edx,%eax
  8015fa:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8015fd:	90                   	nop
  8015fe:	c9                   	leave  
  8015ff:	c3                   	ret    

00801600 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801600:	55                   	push   %ebp
  801601:	89 e5                	mov    %esp,%ebp
  801603:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801606:	ff 75 08             	pushl  0x8(%ebp)
  801609:	e8 c4 f9 ff ff       	call   800fd2 <strlen>
  80160e:	83 c4 04             	add    $0x4,%esp
  801611:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801614:	ff 75 0c             	pushl  0xc(%ebp)
  801617:	e8 b6 f9 ff ff       	call   800fd2 <strlen>
  80161c:	83 c4 04             	add    $0x4,%esp
  80161f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801622:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801629:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801630:	eb 17                	jmp    801649 <strcconcat+0x49>
		final[s] = str1[s] ;
  801632:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801635:	8b 45 10             	mov    0x10(%ebp),%eax
  801638:	01 c2                	add    %eax,%edx
  80163a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
  801640:	01 c8                	add    %ecx,%eax
  801642:	8a 00                	mov    (%eax),%al
  801644:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801646:	ff 45 fc             	incl   -0x4(%ebp)
  801649:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80164c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80164f:	7c e1                	jl     801632 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801651:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801658:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80165f:	eb 1f                	jmp    801680 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801661:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801664:	8d 50 01             	lea    0x1(%eax),%edx
  801667:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80166a:	89 c2                	mov    %eax,%edx
  80166c:	8b 45 10             	mov    0x10(%ebp),%eax
  80166f:	01 c2                	add    %eax,%edx
  801671:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801674:	8b 45 0c             	mov    0xc(%ebp),%eax
  801677:	01 c8                	add    %ecx,%eax
  801679:	8a 00                	mov    (%eax),%al
  80167b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80167d:	ff 45 f8             	incl   -0x8(%ebp)
  801680:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801683:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801686:	7c d9                	jl     801661 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801688:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80168b:	8b 45 10             	mov    0x10(%ebp),%eax
  80168e:	01 d0                	add    %edx,%eax
  801690:	c6 00 00             	movb   $0x0,(%eax)
}
  801693:	90                   	nop
  801694:	c9                   	leave  
  801695:	c3                   	ret    

00801696 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801696:	55                   	push   %ebp
  801697:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801699:	8b 45 14             	mov    0x14(%ebp),%eax
  80169c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8016a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8016a5:	8b 00                	mov    (%eax),%eax
  8016a7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b1:	01 d0                	add    %edx,%eax
  8016b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016b9:	eb 0c                	jmp    8016c7 <strsplit+0x31>
			*string++ = 0;
  8016bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016be:	8d 50 01             	lea    0x1(%eax),%edx
  8016c1:	89 55 08             	mov    %edx,0x8(%ebp)
  8016c4:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ca:	8a 00                	mov    (%eax),%al
  8016cc:	84 c0                	test   %al,%al
  8016ce:	74 18                	je     8016e8 <strsplit+0x52>
  8016d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d3:	8a 00                	mov    (%eax),%al
  8016d5:	0f be c0             	movsbl %al,%eax
  8016d8:	50                   	push   %eax
  8016d9:	ff 75 0c             	pushl  0xc(%ebp)
  8016dc:	e8 83 fa ff ff       	call   801164 <strchr>
  8016e1:	83 c4 08             	add    $0x8,%esp
  8016e4:	85 c0                	test   %eax,%eax
  8016e6:	75 d3                	jne    8016bb <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8016e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016eb:	8a 00                	mov    (%eax),%al
  8016ed:	84 c0                	test   %al,%al
  8016ef:	74 5a                	je     80174b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8016f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8016f4:	8b 00                	mov    (%eax),%eax
  8016f6:	83 f8 0f             	cmp    $0xf,%eax
  8016f9:	75 07                	jne    801702 <strsplit+0x6c>
		{
			return 0;
  8016fb:	b8 00 00 00 00       	mov    $0x0,%eax
  801700:	eb 66                	jmp    801768 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801702:	8b 45 14             	mov    0x14(%ebp),%eax
  801705:	8b 00                	mov    (%eax),%eax
  801707:	8d 48 01             	lea    0x1(%eax),%ecx
  80170a:	8b 55 14             	mov    0x14(%ebp),%edx
  80170d:	89 0a                	mov    %ecx,(%edx)
  80170f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801716:	8b 45 10             	mov    0x10(%ebp),%eax
  801719:	01 c2                	add    %eax,%edx
  80171b:	8b 45 08             	mov    0x8(%ebp),%eax
  80171e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801720:	eb 03                	jmp    801725 <strsplit+0x8f>
			string++;
  801722:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801725:	8b 45 08             	mov    0x8(%ebp),%eax
  801728:	8a 00                	mov    (%eax),%al
  80172a:	84 c0                	test   %al,%al
  80172c:	74 8b                	je     8016b9 <strsplit+0x23>
  80172e:	8b 45 08             	mov    0x8(%ebp),%eax
  801731:	8a 00                	mov    (%eax),%al
  801733:	0f be c0             	movsbl %al,%eax
  801736:	50                   	push   %eax
  801737:	ff 75 0c             	pushl  0xc(%ebp)
  80173a:	e8 25 fa ff ff       	call   801164 <strchr>
  80173f:	83 c4 08             	add    $0x8,%esp
  801742:	85 c0                	test   %eax,%eax
  801744:	74 dc                	je     801722 <strsplit+0x8c>
			string++;
	}
  801746:	e9 6e ff ff ff       	jmp    8016b9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80174b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80174c:	8b 45 14             	mov    0x14(%ebp),%eax
  80174f:	8b 00                	mov    (%eax),%eax
  801751:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801758:	8b 45 10             	mov    0x10(%ebp),%eax
  80175b:	01 d0                	add    %edx,%eax
  80175d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801763:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801768:	c9                   	leave  
  801769:	c3                   	ret    

0080176a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80176a:	55                   	push   %ebp
  80176b:	89 e5                	mov    %esp,%ebp
  80176d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801776:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80177d:	eb 4a                	jmp    8017c9 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80177f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801782:	8b 45 08             	mov    0x8(%ebp),%eax
  801785:	01 c2                	add    %eax,%edx
  801787:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80178a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178d:	01 c8                	add    %ecx,%eax
  80178f:	8a 00                	mov    (%eax),%al
  801791:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801793:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801796:	8b 45 0c             	mov    0xc(%ebp),%eax
  801799:	01 d0                	add    %edx,%eax
  80179b:	8a 00                	mov    (%eax),%al
  80179d:	3c 40                	cmp    $0x40,%al
  80179f:	7e 25                	jle    8017c6 <str2lower+0x5c>
  8017a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a7:	01 d0                	add    %edx,%eax
  8017a9:	8a 00                	mov    (%eax),%al
  8017ab:	3c 5a                	cmp    $0x5a,%al
  8017ad:	7f 17                	jg     8017c6 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8017af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b5:	01 d0                	add    %edx,%eax
  8017b7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017ba:	8b 55 08             	mov    0x8(%ebp),%edx
  8017bd:	01 ca                	add    %ecx,%edx
  8017bf:	8a 12                	mov    (%edx),%dl
  8017c1:	83 c2 20             	add    $0x20,%edx
  8017c4:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8017c6:	ff 45 fc             	incl   -0x4(%ebp)
  8017c9:	ff 75 0c             	pushl  0xc(%ebp)
  8017cc:	e8 01 f8 ff ff       	call   800fd2 <strlen>
  8017d1:	83 c4 04             	add    $0x4,%esp
  8017d4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017d7:	7f a6                	jg     80177f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8017d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8017dc:	c9                   	leave  
  8017dd:	c3                   	ret    

008017de <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8017de:	55                   	push   %ebp
  8017df:	89 e5                	mov    %esp,%ebp
  8017e1:	57                   	push   %edi
  8017e2:	56                   	push   %esi
  8017e3:	53                   	push   %ebx
  8017e4:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8017e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ed:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017f0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017f3:	8b 7d 18             	mov    0x18(%ebp),%edi
  8017f6:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8017f9:	cd 30                	int    $0x30
  8017fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8017fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801801:	83 c4 10             	add    $0x10,%esp
  801804:	5b                   	pop    %ebx
  801805:	5e                   	pop    %esi
  801806:	5f                   	pop    %edi
  801807:	5d                   	pop    %ebp
  801808:	c3                   	ret    

00801809 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
  80180c:	83 ec 04             	sub    $0x4,%esp
  80180f:	8b 45 10             	mov    0x10(%ebp),%eax
  801812:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801815:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801818:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80181c:	8b 45 08             	mov    0x8(%ebp),%eax
  80181f:	6a 00                	push   $0x0
  801821:	51                   	push   %ecx
  801822:	52                   	push   %edx
  801823:	ff 75 0c             	pushl  0xc(%ebp)
  801826:	50                   	push   %eax
  801827:	6a 00                	push   $0x0
  801829:	e8 b0 ff ff ff       	call   8017de <syscall>
  80182e:	83 c4 18             	add    $0x18,%esp
}
  801831:	90                   	nop
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <sys_cgetc>:

int
sys_cgetc(void)
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 02                	push   $0x2
  801843:	e8 96 ff ff ff       	call   8017de <syscall>
  801848:	83 c4 18             	add    $0x18,%esp
}
  80184b:	c9                   	leave  
  80184c:	c3                   	ret    

0080184d <sys_lock_cons>:

void sys_lock_cons(void)
{
  80184d:	55                   	push   %ebp
  80184e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 03                	push   $0x3
  80185c:	e8 7d ff ff ff       	call   8017de <syscall>
  801861:	83 c4 18             	add    $0x18,%esp
}
  801864:	90                   	nop
  801865:	c9                   	leave  
  801866:	c3                   	ret    

00801867 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801867:	55                   	push   %ebp
  801868:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 04                	push   $0x4
  801876:	e8 63 ff ff ff       	call   8017de <syscall>
  80187b:	83 c4 18             	add    $0x18,%esp
}
  80187e:	90                   	nop
  80187f:	c9                   	leave  
  801880:	c3                   	ret    

00801881 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801881:	55                   	push   %ebp
  801882:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801884:	8b 55 0c             	mov    0xc(%ebp),%edx
  801887:	8b 45 08             	mov    0x8(%ebp),%eax
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	52                   	push   %edx
  801891:	50                   	push   %eax
  801892:	6a 08                	push   $0x8
  801894:	e8 45 ff ff ff       	call   8017de <syscall>
  801899:	83 c4 18             	add    $0x18,%esp
}
  80189c:	c9                   	leave  
  80189d:	c3                   	ret    

0080189e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80189e:	55                   	push   %ebp
  80189f:	89 e5                	mov    %esp,%ebp
  8018a1:	56                   	push   %esi
  8018a2:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8018a3:	8b 75 18             	mov    0x18(%ebp),%esi
  8018a6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018a9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018af:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b2:	56                   	push   %esi
  8018b3:	53                   	push   %ebx
  8018b4:	51                   	push   %ecx
  8018b5:	52                   	push   %edx
  8018b6:	50                   	push   %eax
  8018b7:	6a 09                	push   $0x9
  8018b9:	e8 20 ff ff ff       	call   8017de <syscall>
  8018be:	83 c4 18             	add    $0x18,%esp
}
  8018c1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8018c4:	5b                   	pop    %ebx
  8018c5:	5e                   	pop    %esi
  8018c6:	5d                   	pop    %ebp
  8018c7:	c3                   	ret    

008018c8 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8018c8:	55                   	push   %ebp
  8018c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	ff 75 08             	pushl  0x8(%ebp)
  8018d6:	6a 0a                	push   $0xa
  8018d8:	e8 01 ff ff ff       	call   8017de <syscall>
  8018dd:	83 c4 18             	add    $0x18,%esp
}
  8018e0:	c9                   	leave  
  8018e1:	c3                   	ret    

008018e2 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8018e2:	55                   	push   %ebp
  8018e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	ff 75 0c             	pushl  0xc(%ebp)
  8018ee:	ff 75 08             	pushl  0x8(%ebp)
  8018f1:	6a 0b                	push   $0xb
  8018f3:	e8 e6 fe ff ff       	call   8017de <syscall>
  8018f8:	83 c4 18             	add    $0x18,%esp
}
  8018fb:	c9                   	leave  
  8018fc:	c3                   	ret    

008018fd <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8018fd:	55                   	push   %ebp
  8018fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 0c                	push   $0xc
  80190c:	e8 cd fe ff ff       	call   8017de <syscall>
  801911:	83 c4 18             	add    $0x18,%esp
}
  801914:	c9                   	leave  
  801915:	c3                   	ret    

00801916 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801916:	55                   	push   %ebp
  801917:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	6a 00                	push   $0x0
  801921:	6a 00                	push   $0x0
  801923:	6a 0d                	push   $0xd
  801925:	e8 b4 fe ff ff       	call   8017de <syscall>
  80192a:	83 c4 18             	add    $0x18,%esp
}
  80192d:	c9                   	leave  
  80192e:	c3                   	ret    

0080192f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80192f:	55                   	push   %ebp
  801930:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 00                	push   $0x0
  80193c:	6a 0e                	push   $0xe
  80193e:	e8 9b fe ff ff       	call   8017de <syscall>
  801943:	83 c4 18             	add    $0x18,%esp
}
  801946:	c9                   	leave  
  801947:	c3                   	ret    

00801948 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801948:	55                   	push   %ebp
  801949:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80194b:	6a 00                	push   $0x0
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	6a 00                	push   $0x0
  801955:	6a 0f                	push   $0xf
  801957:	e8 82 fe ff ff       	call   8017de <syscall>
  80195c:	83 c4 18             	add    $0x18,%esp
}
  80195f:	c9                   	leave  
  801960:	c3                   	ret    

00801961 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801961:	55                   	push   %ebp
  801962:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801964:	6a 00                	push   $0x0
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	ff 75 08             	pushl  0x8(%ebp)
  80196f:	6a 10                	push   $0x10
  801971:	e8 68 fe ff ff       	call   8017de <syscall>
  801976:	83 c4 18             	add    $0x18,%esp
}
  801979:	c9                   	leave  
  80197a:	c3                   	ret    

0080197b <sys_scarce_memory>:

void sys_scarce_memory()
{
  80197b:	55                   	push   %ebp
  80197c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80197e:	6a 00                	push   $0x0
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	6a 11                	push   $0x11
  80198a:	e8 4f fe ff ff       	call   8017de <syscall>
  80198f:	83 c4 18             	add    $0x18,%esp
}
  801992:	90                   	nop
  801993:	c9                   	leave  
  801994:	c3                   	ret    

00801995 <sys_cputc>:

void
sys_cputc(const char c)
{
  801995:	55                   	push   %ebp
  801996:	89 e5                	mov    %esp,%ebp
  801998:	83 ec 04             	sub    $0x4,%esp
  80199b:	8b 45 08             	mov    0x8(%ebp),%eax
  80199e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8019a1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	50                   	push   %eax
  8019ae:	6a 01                	push   $0x1
  8019b0:	e8 29 fe ff ff       	call   8017de <syscall>
  8019b5:	83 c4 18             	add    $0x18,%esp
}
  8019b8:	90                   	nop
  8019b9:	c9                   	leave  
  8019ba:	c3                   	ret    

008019bb <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8019bb:	55                   	push   %ebp
  8019bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8019be:	6a 00                	push   $0x0
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 14                	push   $0x14
  8019ca:	e8 0f fe ff ff       	call   8017de <syscall>
  8019cf:	83 c4 18             	add    $0x18,%esp
}
  8019d2:	90                   	nop
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
  8019d8:	83 ec 04             	sub    $0x4,%esp
  8019db:	8b 45 10             	mov    0x10(%ebp),%eax
  8019de:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8019e1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019e4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8019e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019eb:	6a 00                	push   $0x0
  8019ed:	51                   	push   %ecx
  8019ee:	52                   	push   %edx
  8019ef:	ff 75 0c             	pushl  0xc(%ebp)
  8019f2:	50                   	push   %eax
  8019f3:	6a 15                	push   $0x15
  8019f5:	e8 e4 fd ff ff       	call   8017de <syscall>
  8019fa:	83 c4 18             	add    $0x18,%esp
}
  8019fd:	c9                   	leave  
  8019fe:	c3                   	ret    

008019ff <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8019ff:	55                   	push   %ebp
  801a00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801a02:	8b 55 10             	mov    0x10(%ebp),%edx
  801a05:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a08:	6a 00                	push   $0x0
  801a0a:	6a 00                	push   $0x0
  801a0c:	52                   	push   %edx
  801a0d:	50                   	push   %eax
  801a0e:	ff 75 08             	pushl  0x8(%ebp)
  801a11:	6a 16                	push   $0x16
  801a13:	e8 c6 fd ff ff       	call   8017de <syscall>
  801a18:	83 c4 18             	add    $0x18,%esp
}
  801a1b:	c9                   	leave  
  801a1c:	c3                   	ret    

00801a1d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801a1d:	55                   	push   %ebp
  801a1e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a20:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a23:	8b 45 08             	mov    0x8(%ebp),%eax
  801a26:	6a 00                	push   $0x0
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	52                   	push   %edx
  801a2d:	50                   	push   %eax
  801a2e:	6a 17                	push   $0x17
  801a30:	e8 a9 fd ff ff       	call   8017de <syscall>
  801a35:	83 c4 18             	add    $0x18,%esp
}
  801a38:	c9                   	leave  
  801a39:	c3                   	ret    

00801a3a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801a3a:	55                   	push   %ebp
  801a3b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a40:	8b 45 08             	mov    0x8(%ebp),%eax
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	52                   	push   %edx
  801a4a:	50                   	push   %eax
  801a4b:	6a 18                	push   $0x18
  801a4d:	e8 8c fd ff ff       	call   8017de <syscall>
  801a52:	83 c4 18             	add    $0x18,%esp
}
  801a55:	c9                   	leave  
  801a56:	c3                   	ret    

00801a57 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801a57:	55                   	push   %ebp
  801a58:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801a5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5d:	6a 00                	push   $0x0
  801a5f:	ff 75 14             	pushl  0x14(%ebp)
  801a62:	ff 75 10             	pushl  0x10(%ebp)
  801a65:	ff 75 0c             	pushl  0xc(%ebp)
  801a68:	50                   	push   %eax
  801a69:	6a 19                	push   $0x19
  801a6b:	e8 6e fd ff ff       	call   8017de <syscall>
  801a70:	83 c4 18             	add    $0x18,%esp
}
  801a73:	c9                   	leave  
  801a74:	c3                   	ret    

00801a75 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801a75:	55                   	push   %ebp
  801a76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801a78:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	6a 00                	push   $0x0
  801a83:	50                   	push   %eax
  801a84:	6a 1a                	push   $0x1a
  801a86:	e8 53 fd ff ff       	call   8017de <syscall>
  801a8b:	83 c4 18             	add    $0x18,%esp
}
  801a8e:	90                   	nop
  801a8f:	c9                   	leave  
  801a90:	c3                   	ret    

00801a91 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801a91:	55                   	push   %ebp
  801a92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 00                	push   $0x0
  801a9f:	50                   	push   %eax
  801aa0:	6a 1b                	push   $0x1b
  801aa2:	e8 37 fd ff ff       	call   8017de <syscall>
  801aa7:	83 c4 18             	add    $0x18,%esp
}
  801aaa:	c9                   	leave  
  801aab:	c3                   	ret    

00801aac <sys_getenvid>:

int32 sys_getenvid(void)
{
  801aac:	55                   	push   %ebp
  801aad:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801aaf:	6a 00                	push   $0x0
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 05                	push   $0x5
  801abb:	e8 1e fd ff ff       	call   8017de <syscall>
  801ac0:	83 c4 18             	add    $0x18,%esp
}
  801ac3:	c9                   	leave  
  801ac4:	c3                   	ret    

00801ac5 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801ac5:	55                   	push   %ebp
  801ac6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 06                	push   $0x6
  801ad4:	e8 05 fd ff ff       	call   8017de <syscall>
  801ad9:	83 c4 18             	add    $0x18,%esp
}
  801adc:	c9                   	leave  
  801add:	c3                   	ret    

00801ade <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801ade:	55                   	push   %ebp
  801adf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801ae1:	6a 00                	push   $0x0
  801ae3:	6a 00                	push   $0x0
  801ae5:	6a 00                	push   $0x0
  801ae7:	6a 00                	push   $0x0
  801ae9:	6a 00                	push   $0x0
  801aeb:	6a 07                	push   $0x7
  801aed:	e8 ec fc ff ff       	call   8017de <syscall>
  801af2:	83 c4 18             	add    $0x18,%esp
}
  801af5:	c9                   	leave  
  801af6:	c3                   	ret    

00801af7 <sys_exit_env>:


void sys_exit_env(void)
{
  801af7:	55                   	push   %ebp
  801af8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801afa:	6a 00                	push   $0x0
  801afc:	6a 00                	push   $0x0
  801afe:	6a 00                	push   $0x0
  801b00:	6a 00                	push   $0x0
  801b02:	6a 00                	push   $0x0
  801b04:	6a 1c                	push   $0x1c
  801b06:	e8 d3 fc ff ff       	call   8017de <syscall>
  801b0b:	83 c4 18             	add    $0x18,%esp
}
  801b0e:	90                   	nop
  801b0f:	c9                   	leave  
  801b10:	c3                   	ret    

00801b11 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801b11:	55                   	push   %ebp
  801b12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801b14:	6a 00                	push   $0x0
  801b16:	6a 00                	push   $0x0
  801b18:	ff 75 10             	pushl  0x10(%ebp)
  801b1b:	ff 75 0c             	pushl  0xc(%ebp)
  801b1e:	ff 75 08             	pushl  0x8(%ebp)
  801b21:	6a 13                	push   $0x13
  801b23:	e8 b6 fc ff ff       	call   8017de <syscall>
  801b28:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2b:	90                   	nop
}
  801b2c:	c9                   	leave  
  801b2d:	c3                   	ret    

00801b2e <sys_rcr2>:
uint32 sys_rcr2()
{
  801b2e:	55                   	push   %ebp
  801b2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801b31:	6a 00                	push   $0x0
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 00                	push   $0x0
  801b39:	6a 00                	push   $0x0
  801b3b:	6a 1e                	push   $0x1e
  801b3d:	e8 9c fc ff ff       	call   8017de <syscall>
  801b42:	83 c4 18             	add    $0x18,%esp
}
  801b45:	c9                   	leave  
  801b46:	c3                   	ret    

00801b47 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801b47:	55                   	push   %ebp
  801b48:	89 e5                	mov    %esp,%ebp
  801b4a:	83 ec 04             	sub    $0x4,%esp
  801b4d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b50:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801b53:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801b57:	6a 00                	push   $0x0
  801b59:	6a 00                	push   $0x0
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	50                   	push   %eax
  801b60:	6a 1f                	push   $0x1f
  801b62:	e8 77 fc ff ff       	call   8017de <syscall>
  801b67:	83 c4 18             	add    $0x18,%esp
	return ;
  801b6a:	90                   	nop
}
  801b6b:	c9                   	leave  
  801b6c:	c3                   	ret    

00801b6d <rsttst>:
void rsttst()
{
  801b6d:	55                   	push   %ebp
  801b6e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801b70:	6a 00                	push   $0x0
  801b72:	6a 00                	push   $0x0
  801b74:	6a 00                	push   $0x0
  801b76:	6a 00                	push   $0x0
  801b78:	6a 00                	push   $0x0
  801b7a:	6a 21                	push   $0x21
  801b7c:	e8 5d fc ff ff       	call   8017de <syscall>
  801b81:	83 c4 18             	add    $0x18,%esp
	return ;
  801b84:	90                   	nop
}
  801b85:	c9                   	leave  
  801b86:	c3                   	ret    

00801b87 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801b87:	55                   	push   %ebp
  801b88:	89 e5                	mov    %esp,%ebp
  801b8a:	83 ec 04             	sub    $0x4,%esp
  801b8d:	8b 45 14             	mov    0x14(%ebp),%eax
  801b90:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801b93:	8b 55 18             	mov    0x18(%ebp),%edx
  801b96:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801b9a:	52                   	push   %edx
  801b9b:	50                   	push   %eax
  801b9c:	ff 75 10             	pushl  0x10(%ebp)
  801b9f:	ff 75 0c             	pushl  0xc(%ebp)
  801ba2:	ff 75 08             	pushl  0x8(%ebp)
  801ba5:	6a 20                	push   $0x20
  801ba7:	e8 32 fc ff ff       	call   8017de <syscall>
  801bac:	83 c4 18             	add    $0x18,%esp
	return ;
  801baf:	90                   	nop
}
  801bb0:	c9                   	leave  
  801bb1:	c3                   	ret    

00801bb2 <chktst>:
void chktst(uint32 n)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801bb5:	6a 00                	push   $0x0
  801bb7:	6a 00                	push   $0x0
  801bb9:	6a 00                	push   $0x0
  801bbb:	6a 00                	push   $0x0
  801bbd:	ff 75 08             	pushl  0x8(%ebp)
  801bc0:	6a 22                	push   $0x22
  801bc2:	e8 17 fc ff ff       	call   8017de <syscall>
  801bc7:	83 c4 18             	add    $0x18,%esp
	return ;
  801bca:	90                   	nop
}
  801bcb:	c9                   	leave  
  801bcc:	c3                   	ret    

00801bcd <inctst>:

void inctst()
{
  801bcd:	55                   	push   %ebp
  801bce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801bd0:	6a 00                	push   $0x0
  801bd2:	6a 00                	push   $0x0
  801bd4:	6a 00                	push   $0x0
  801bd6:	6a 00                	push   $0x0
  801bd8:	6a 00                	push   $0x0
  801bda:	6a 23                	push   $0x23
  801bdc:	e8 fd fb ff ff       	call   8017de <syscall>
  801be1:	83 c4 18             	add    $0x18,%esp
	return ;
  801be4:	90                   	nop
}
  801be5:	c9                   	leave  
  801be6:	c3                   	ret    

00801be7 <gettst>:
uint32 gettst()
{
  801be7:	55                   	push   %ebp
  801be8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801bea:	6a 00                	push   $0x0
  801bec:	6a 00                	push   $0x0
  801bee:	6a 00                	push   $0x0
  801bf0:	6a 00                	push   $0x0
  801bf2:	6a 00                	push   $0x0
  801bf4:	6a 24                	push   $0x24
  801bf6:	e8 e3 fb ff ff       	call   8017de <syscall>
  801bfb:	83 c4 18             	add    $0x18,%esp
}
  801bfe:	c9                   	leave  
  801bff:	c3                   	ret    

00801c00 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801c00:	55                   	push   %ebp
  801c01:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801c03:	6a 00                	push   $0x0
  801c05:	6a 00                	push   $0x0
  801c07:	6a 00                	push   $0x0
  801c09:	6a 00                	push   $0x0
  801c0b:	6a 00                	push   $0x0
  801c0d:	6a 25                	push   $0x25
  801c0f:	e8 ca fb ff ff       	call   8017de <syscall>
  801c14:	83 c4 18             	add    $0x18,%esp
  801c17:	a3 b8 90 98 00       	mov    %eax,0x9890b8
	return uheapPlaceStrategy ;
  801c1c:	a1 b8 90 98 00       	mov    0x9890b8,%eax
}
  801c21:	c9                   	leave  
  801c22:	c3                   	ret    

00801c23 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801c23:	55                   	push   %ebp
  801c24:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801c26:	8b 45 08             	mov    0x8(%ebp),%eax
  801c29:	a3 b8 90 98 00       	mov    %eax,0x9890b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801c2e:	6a 00                	push   $0x0
  801c30:	6a 00                	push   $0x0
  801c32:	6a 00                	push   $0x0
  801c34:	6a 00                	push   $0x0
  801c36:	ff 75 08             	pushl  0x8(%ebp)
  801c39:	6a 26                	push   $0x26
  801c3b:	e8 9e fb ff ff       	call   8017de <syscall>
  801c40:	83 c4 18             	add    $0x18,%esp
	return ;
  801c43:	90                   	nop
}
  801c44:	c9                   	leave  
  801c45:	c3                   	ret    

00801c46 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801c46:	55                   	push   %ebp
  801c47:	89 e5                	mov    %esp,%ebp
  801c49:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801c4a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c4d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c50:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c53:	8b 45 08             	mov    0x8(%ebp),%eax
  801c56:	6a 00                	push   $0x0
  801c58:	53                   	push   %ebx
  801c59:	51                   	push   %ecx
  801c5a:	52                   	push   %edx
  801c5b:	50                   	push   %eax
  801c5c:	6a 27                	push   $0x27
  801c5e:	e8 7b fb ff ff       	call   8017de <syscall>
  801c63:	83 c4 18             	add    $0x18,%esp
}
  801c66:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801c69:	c9                   	leave  
  801c6a:	c3                   	ret    

00801c6b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801c6b:	55                   	push   %ebp
  801c6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801c6e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c71:	8b 45 08             	mov    0x8(%ebp),%eax
  801c74:	6a 00                	push   $0x0
  801c76:	6a 00                	push   $0x0
  801c78:	6a 00                	push   $0x0
  801c7a:	52                   	push   %edx
  801c7b:	50                   	push   %eax
  801c7c:	6a 28                	push   $0x28
  801c7e:	e8 5b fb ff ff       	call   8017de <syscall>
  801c83:	83 c4 18             	add    $0x18,%esp
}
  801c86:	c9                   	leave  
  801c87:	c3                   	ret    

00801c88 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801c88:	55                   	push   %ebp
  801c89:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801c8b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c91:	8b 45 08             	mov    0x8(%ebp),%eax
  801c94:	6a 00                	push   $0x0
  801c96:	51                   	push   %ecx
  801c97:	ff 75 10             	pushl  0x10(%ebp)
  801c9a:	52                   	push   %edx
  801c9b:	50                   	push   %eax
  801c9c:	6a 29                	push   $0x29
  801c9e:	e8 3b fb ff ff       	call   8017de <syscall>
  801ca3:	83 c4 18             	add    $0x18,%esp
}
  801ca6:	c9                   	leave  
  801ca7:	c3                   	ret    

00801ca8 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ca8:	55                   	push   %ebp
  801ca9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801cab:	6a 00                	push   $0x0
  801cad:	6a 00                	push   $0x0
  801caf:	ff 75 10             	pushl  0x10(%ebp)
  801cb2:	ff 75 0c             	pushl  0xc(%ebp)
  801cb5:	ff 75 08             	pushl  0x8(%ebp)
  801cb8:	6a 12                	push   $0x12
  801cba:	e8 1f fb ff ff       	call   8017de <syscall>
  801cbf:	83 c4 18             	add    $0x18,%esp
	return ;
  801cc2:	90                   	nop
}
  801cc3:	c9                   	leave  
  801cc4:	c3                   	ret    

00801cc5 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801cc5:	55                   	push   %ebp
  801cc6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801cc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cce:	6a 00                	push   $0x0
  801cd0:	6a 00                	push   $0x0
  801cd2:	6a 00                	push   $0x0
  801cd4:	52                   	push   %edx
  801cd5:	50                   	push   %eax
  801cd6:	6a 2a                	push   $0x2a
  801cd8:	e8 01 fb ff ff       	call   8017de <syscall>
  801cdd:	83 c4 18             	add    $0x18,%esp
	return;
  801ce0:	90                   	nop
}
  801ce1:	c9                   	leave  
  801ce2:	c3                   	ret    

00801ce3 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ce3:	55                   	push   %ebp
  801ce4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 00                	push   $0x0
  801cea:	6a 00                	push   $0x0
  801cec:	6a 00                	push   $0x0
  801cee:	6a 00                	push   $0x0
  801cf0:	6a 2b                	push   $0x2b
  801cf2:	e8 e7 fa ff ff       	call   8017de <syscall>
  801cf7:	83 c4 18             	add    $0x18,%esp
}
  801cfa:	c9                   	leave  
  801cfb:	c3                   	ret    

00801cfc <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801cfc:	55                   	push   %ebp
  801cfd:	89 e5                	mov    %esp,%ebp
  801cff:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801d02:	83 ec 04             	sub    $0x4,%esp
  801d05:	68 48 29 80 00       	push   $0x802948
  801d0a:	68 0a 01 00 00       	push   $0x10a
  801d0f:	68 58 29 80 00       	push   $0x802958
  801d14:	e8 12 e9 ff ff       	call   80062b <_panic>

00801d19 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801d19:	55                   	push   %ebp
  801d1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 00                	push   $0x0
  801d22:	ff 75 0c             	pushl  0xc(%ebp)
  801d25:	ff 75 08             	pushl  0x8(%ebp)
  801d28:	6a 33                	push   $0x33
  801d2a:	e8 af fa ff ff       	call   8017de <syscall>
  801d2f:	83 c4 18             	add    $0x18,%esp
	return;
  801d32:	90                   	nop
}
  801d33:	c9                   	leave  
  801d34:	c3                   	ret    

00801d35 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801d35:	55                   	push   %ebp
  801d36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801d38:	6a 00                	push   $0x0
  801d3a:	6a 00                	push   $0x0
  801d3c:	6a 00                	push   $0x0
  801d3e:	ff 75 0c             	pushl  0xc(%ebp)
  801d41:	ff 75 08             	pushl  0x8(%ebp)
  801d44:	6a 34                	push   $0x34
  801d46:	e8 93 fa ff ff       	call   8017de <syscall>
  801d4b:	83 c4 18             	add    $0x18,%esp
	return ;
  801d4e:	90                   	nop
}
  801d4f:	c9                   	leave  
  801d50:	c3                   	ret    
  801d51:	66 90                	xchg   %ax,%ax
  801d53:	90                   	nop

00801d54 <__udivdi3>:
  801d54:	55                   	push   %ebp
  801d55:	57                   	push   %edi
  801d56:	56                   	push   %esi
  801d57:	53                   	push   %ebx
  801d58:	83 ec 1c             	sub    $0x1c,%esp
  801d5b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d5f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d63:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d67:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d6b:	89 ca                	mov    %ecx,%edx
  801d6d:	89 f8                	mov    %edi,%eax
  801d6f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d73:	85 f6                	test   %esi,%esi
  801d75:	75 2d                	jne    801da4 <__udivdi3+0x50>
  801d77:	39 cf                	cmp    %ecx,%edi
  801d79:	77 65                	ja     801de0 <__udivdi3+0x8c>
  801d7b:	89 fd                	mov    %edi,%ebp
  801d7d:	85 ff                	test   %edi,%edi
  801d7f:	75 0b                	jne    801d8c <__udivdi3+0x38>
  801d81:	b8 01 00 00 00       	mov    $0x1,%eax
  801d86:	31 d2                	xor    %edx,%edx
  801d88:	f7 f7                	div    %edi
  801d8a:	89 c5                	mov    %eax,%ebp
  801d8c:	31 d2                	xor    %edx,%edx
  801d8e:	89 c8                	mov    %ecx,%eax
  801d90:	f7 f5                	div    %ebp
  801d92:	89 c1                	mov    %eax,%ecx
  801d94:	89 d8                	mov    %ebx,%eax
  801d96:	f7 f5                	div    %ebp
  801d98:	89 cf                	mov    %ecx,%edi
  801d9a:	89 fa                	mov    %edi,%edx
  801d9c:	83 c4 1c             	add    $0x1c,%esp
  801d9f:	5b                   	pop    %ebx
  801da0:	5e                   	pop    %esi
  801da1:	5f                   	pop    %edi
  801da2:	5d                   	pop    %ebp
  801da3:	c3                   	ret    
  801da4:	39 ce                	cmp    %ecx,%esi
  801da6:	77 28                	ja     801dd0 <__udivdi3+0x7c>
  801da8:	0f bd fe             	bsr    %esi,%edi
  801dab:	83 f7 1f             	xor    $0x1f,%edi
  801dae:	75 40                	jne    801df0 <__udivdi3+0x9c>
  801db0:	39 ce                	cmp    %ecx,%esi
  801db2:	72 0a                	jb     801dbe <__udivdi3+0x6a>
  801db4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801db8:	0f 87 9e 00 00 00    	ja     801e5c <__udivdi3+0x108>
  801dbe:	b8 01 00 00 00       	mov    $0x1,%eax
  801dc3:	89 fa                	mov    %edi,%edx
  801dc5:	83 c4 1c             	add    $0x1c,%esp
  801dc8:	5b                   	pop    %ebx
  801dc9:	5e                   	pop    %esi
  801dca:	5f                   	pop    %edi
  801dcb:	5d                   	pop    %ebp
  801dcc:	c3                   	ret    
  801dcd:	8d 76 00             	lea    0x0(%esi),%esi
  801dd0:	31 ff                	xor    %edi,%edi
  801dd2:	31 c0                	xor    %eax,%eax
  801dd4:	89 fa                	mov    %edi,%edx
  801dd6:	83 c4 1c             	add    $0x1c,%esp
  801dd9:	5b                   	pop    %ebx
  801dda:	5e                   	pop    %esi
  801ddb:	5f                   	pop    %edi
  801ddc:	5d                   	pop    %ebp
  801ddd:	c3                   	ret    
  801dde:	66 90                	xchg   %ax,%ax
  801de0:	89 d8                	mov    %ebx,%eax
  801de2:	f7 f7                	div    %edi
  801de4:	31 ff                	xor    %edi,%edi
  801de6:	89 fa                	mov    %edi,%edx
  801de8:	83 c4 1c             	add    $0x1c,%esp
  801deb:	5b                   	pop    %ebx
  801dec:	5e                   	pop    %esi
  801ded:	5f                   	pop    %edi
  801dee:	5d                   	pop    %ebp
  801def:	c3                   	ret    
  801df0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801df5:	89 eb                	mov    %ebp,%ebx
  801df7:	29 fb                	sub    %edi,%ebx
  801df9:	89 f9                	mov    %edi,%ecx
  801dfb:	d3 e6                	shl    %cl,%esi
  801dfd:	89 c5                	mov    %eax,%ebp
  801dff:	88 d9                	mov    %bl,%cl
  801e01:	d3 ed                	shr    %cl,%ebp
  801e03:	89 e9                	mov    %ebp,%ecx
  801e05:	09 f1                	or     %esi,%ecx
  801e07:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801e0b:	89 f9                	mov    %edi,%ecx
  801e0d:	d3 e0                	shl    %cl,%eax
  801e0f:	89 c5                	mov    %eax,%ebp
  801e11:	89 d6                	mov    %edx,%esi
  801e13:	88 d9                	mov    %bl,%cl
  801e15:	d3 ee                	shr    %cl,%esi
  801e17:	89 f9                	mov    %edi,%ecx
  801e19:	d3 e2                	shl    %cl,%edx
  801e1b:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e1f:	88 d9                	mov    %bl,%cl
  801e21:	d3 e8                	shr    %cl,%eax
  801e23:	09 c2                	or     %eax,%edx
  801e25:	89 d0                	mov    %edx,%eax
  801e27:	89 f2                	mov    %esi,%edx
  801e29:	f7 74 24 0c          	divl   0xc(%esp)
  801e2d:	89 d6                	mov    %edx,%esi
  801e2f:	89 c3                	mov    %eax,%ebx
  801e31:	f7 e5                	mul    %ebp
  801e33:	39 d6                	cmp    %edx,%esi
  801e35:	72 19                	jb     801e50 <__udivdi3+0xfc>
  801e37:	74 0b                	je     801e44 <__udivdi3+0xf0>
  801e39:	89 d8                	mov    %ebx,%eax
  801e3b:	31 ff                	xor    %edi,%edi
  801e3d:	e9 58 ff ff ff       	jmp    801d9a <__udivdi3+0x46>
  801e42:	66 90                	xchg   %ax,%ax
  801e44:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e48:	89 f9                	mov    %edi,%ecx
  801e4a:	d3 e2                	shl    %cl,%edx
  801e4c:	39 c2                	cmp    %eax,%edx
  801e4e:	73 e9                	jae    801e39 <__udivdi3+0xe5>
  801e50:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e53:	31 ff                	xor    %edi,%edi
  801e55:	e9 40 ff ff ff       	jmp    801d9a <__udivdi3+0x46>
  801e5a:	66 90                	xchg   %ax,%ax
  801e5c:	31 c0                	xor    %eax,%eax
  801e5e:	e9 37 ff ff ff       	jmp    801d9a <__udivdi3+0x46>
  801e63:	90                   	nop

00801e64 <__umoddi3>:
  801e64:	55                   	push   %ebp
  801e65:	57                   	push   %edi
  801e66:	56                   	push   %esi
  801e67:	53                   	push   %ebx
  801e68:	83 ec 1c             	sub    $0x1c,%esp
  801e6b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e6f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e73:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e77:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e7b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e7f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e83:	89 f3                	mov    %esi,%ebx
  801e85:	89 fa                	mov    %edi,%edx
  801e87:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e8b:	89 34 24             	mov    %esi,(%esp)
  801e8e:	85 c0                	test   %eax,%eax
  801e90:	75 1a                	jne    801eac <__umoddi3+0x48>
  801e92:	39 f7                	cmp    %esi,%edi
  801e94:	0f 86 a2 00 00 00    	jbe    801f3c <__umoddi3+0xd8>
  801e9a:	89 c8                	mov    %ecx,%eax
  801e9c:	89 f2                	mov    %esi,%edx
  801e9e:	f7 f7                	div    %edi
  801ea0:	89 d0                	mov    %edx,%eax
  801ea2:	31 d2                	xor    %edx,%edx
  801ea4:	83 c4 1c             	add    $0x1c,%esp
  801ea7:	5b                   	pop    %ebx
  801ea8:	5e                   	pop    %esi
  801ea9:	5f                   	pop    %edi
  801eaa:	5d                   	pop    %ebp
  801eab:	c3                   	ret    
  801eac:	39 f0                	cmp    %esi,%eax
  801eae:	0f 87 ac 00 00 00    	ja     801f60 <__umoddi3+0xfc>
  801eb4:	0f bd e8             	bsr    %eax,%ebp
  801eb7:	83 f5 1f             	xor    $0x1f,%ebp
  801eba:	0f 84 ac 00 00 00    	je     801f6c <__umoddi3+0x108>
  801ec0:	bf 20 00 00 00       	mov    $0x20,%edi
  801ec5:	29 ef                	sub    %ebp,%edi
  801ec7:	89 fe                	mov    %edi,%esi
  801ec9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ecd:	89 e9                	mov    %ebp,%ecx
  801ecf:	d3 e0                	shl    %cl,%eax
  801ed1:	89 d7                	mov    %edx,%edi
  801ed3:	89 f1                	mov    %esi,%ecx
  801ed5:	d3 ef                	shr    %cl,%edi
  801ed7:	09 c7                	or     %eax,%edi
  801ed9:	89 e9                	mov    %ebp,%ecx
  801edb:	d3 e2                	shl    %cl,%edx
  801edd:	89 14 24             	mov    %edx,(%esp)
  801ee0:	89 d8                	mov    %ebx,%eax
  801ee2:	d3 e0                	shl    %cl,%eax
  801ee4:	89 c2                	mov    %eax,%edx
  801ee6:	8b 44 24 08          	mov    0x8(%esp),%eax
  801eea:	d3 e0                	shl    %cl,%eax
  801eec:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ef0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ef4:	89 f1                	mov    %esi,%ecx
  801ef6:	d3 e8                	shr    %cl,%eax
  801ef8:	09 d0                	or     %edx,%eax
  801efa:	d3 eb                	shr    %cl,%ebx
  801efc:	89 da                	mov    %ebx,%edx
  801efe:	f7 f7                	div    %edi
  801f00:	89 d3                	mov    %edx,%ebx
  801f02:	f7 24 24             	mull   (%esp)
  801f05:	89 c6                	mov    %eax,%esi
  801f07:	89 d1                	mov    %edx,%ecx
  801f09:	39 d3                	cmp    %edx,%ebx
  801f0b:	0f 82 87 00 00 00    	jb     801f98 <__umoddi3+0x134>
  801f11:	0f 84 91 00 00 00    	je     801fa8 <__umoddi3+0x144>
  801f17:	8b 54 24 04          	mov    0x4(%esp),%edx
  801f1b:	29 f2                	sub    %esi,%edx
  801f1d:	19 cb                	sbb    %ecx,%ebx
  801f1f:	89 d8                	mov    %ebx,%eax
  801f21:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801f25:	d3 e0                	shl    %cl,%eax
  801f27:	89 e9                	mov    %ebp,%ecx
  801f29:	d3 ea                	shr    %cl,%edx
  801f2b:	09 d0                	or     %edx,%eax
  801f2d:	89 e9                	mov    %ebp,%ecx
  801f2f:	d3 eb                	shr    %cl,%ebx
  801f31:	89 da                	mov    %ebx,%edx
  801f33:	83 c4 1c             	add    $0x1c,%esp
  801f36:	5b                   	pop    %ebx
  801f37:	5e                   	pop    %esi
  801f38:	5f                   	pop    %edi
  801f39:	5d                   	pop    %ebp
  801f3a:	c3                   	ret    
  801f3b:	90                   	nop
  801f3c:	89 fd                	mov    %edi,%ebp
  801f3e:	85 ff                	test   %edi,%edi
  801f40:	75 0b                	jne    801f4d <__umoddi3+0xe9>
  801f42:	b8 01 00 00 00       	mov    $0x1,%eax
  801f47:	31 d2                	xor    %edx,%edx
  801f49:	f7 f7                	div    %edi
  801f4b:	89 c5                	mov    %eax,%ebp
  801f4d:	89 f0                	mov    %esi,%eax
  801f4f:	31 d2                	xor    %edx,%edx
  801f51:	f7 f5                	div    %ebp
  801f53:	89 c8                	mov    %ecx,%eax
  801f55:	f7 f5                	div    %ebp
  801f57:	89 d0                	mov    %edx,%eax
  801f59:	e9 44 ff ff ff       	jmp    801ea2 <__umoddi3+0x3e>
  801f5e:	66 90                	xchg   %ax,%ax
  801f60:	89 c8                	mov    %ecx,%eax
  801f62:	89 f2                	mov    %esi,%edx
  801f64:	83 c4 1c             	add    $0x1c,%esp
  801f67:	5b                   	pop    %ebx
  801f68:	5e                   	pop    %esi
  801f69:	5f                   	pop    %edi
  801f6a:	5d                   	pop    %ebp
  801f6b:	c3                   	ret    
  801f6c:	3b 04 24             	cmp    (%esp),%eax
  801f6f:	72 06                	jb     801f77 <__umoddi3+0x113>
  801f71:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f75:	77 0f                	ja     801f86 <__umoddi3+0x122>
  801f77:	89 f2                	mov    %esi,%edx
  801f79:	29 f9                	sub    %edi,%ecx
  801f7b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f7f:	89 14 24             	mov    %edx,(%esp)
  801f82:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f86:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f8a:	8b 14 24             	mov    (%esp),%edx
  801f8d:	83 c4 1c             	add    $0x1c,%esp
  801f90:	5b                   	pop    %ebx
  801f91:	5e                   	pop    %esi
  801f92:	5f                   	pop    %edi
  801f93:	5d                   	pop    %ebp
  801f94:	c3                   	ret    
  801f95:	8d 76 00             	lea    0x0(%esi),%esi
  801f98:	2b 04 24             	sub    (%esp),%eax
  801f9b:	19 fa                	sbb    %edi,%edx
  801f9d:	89 d1                	mov    %edx,%ecx
  801f9f:	89 c6                	mov    %eax,%esi
  801fa1:	e9 71 ff ff ff       	jmp    801f17 <__umoddi3+0xb3>
  801fa6:	66 90                	xchg   %ax,%ax
  801fa8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801fac:	72 ea                	jb     801f98 <__umoddi3+0x134>
  801fae:	89 d9                	mov    %ebx,%ecx
  801fb0:	e9 62 ff ff ff       	jmp    801f17 <__umoddi3+0xb3>
