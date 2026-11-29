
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
  80004c:	e8 ab 18 00 00       	call   8018fc <sys_calculate_free_frames>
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
  8000f2:	e8 4e 1b 00 00       	call   801c45 <sys_check_LRU_lists>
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
  800112:	e8 13 05 00 00       	call   80062a <_panic>
	}

	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  800117:	e8 2b 18 00 00       	call   801947 <sys_pf_calculate_allocated_pages>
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
  800199:	e8 87 07 00 00       	call   800925 <cprintf_colored>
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
  8001c1:	e8 64 04 00 00       	call   80062a <_panic>
		if( arr[PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n");}
  8001c6:	8a 85 d4 0f 00 ff    	mov    -0xfff02c(%ebp),%al
  8001cc:	3c 41                	cmp    $0x41,%al
  8001ce:	74 1b                	je     8001eb <_main+0x1b3>
  8001d0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001d7:	83 ec 04             	sub    $0x4,%esp
  8001da:	68 90 20 80 00       	push   $0x802090
  8001df:	6a 48                	push   $0x48
  8001e1:	68 42 20 80 00       	push   $0x802042
  8001e6:	e8 3f 04 00 00       	call   80062a <_panic>

		if( arr[PAGE_SIZE*1024] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  8001eb:	8a 85 d4 ff 3f ff    	mov    -0xc0002c(%ebp),%al
  8001f1:	3c 41                	cmp    $0x41,%al
  8001f3:	74 1b                	je     800210 <_main+0x1d8>
  8001f5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8001fc:	83 ec 04             	sub    $0x4,%esp
  8001ff:	68 90 20 80 00       	push   $0x802090
  800204:	6a 4a                	push   $0x4a
  800206:	68 42 20 80 00       	push   $0x802042
  80020b:	e8 1a 04 00 00       	call   80062a <_panic>
		if( arr[PAGE_SIZE*1025] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800210:	8a 85 d4 0f 40 ff    	mov    -0xbff02c(%ebp),%al
  800216:	3c 41                	cmp    $0x41,%al
  800218:	74 1b                	je     800235 <_main+0x1fd>
  80021a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800221:	83 ec 04             	sub    $0x4,%esp
  800224:	68 90 20 80 00       	push   $0x802090
  800229:	6a 4b                	push   $0x4b
  80022b:	68 42 20 80 00       	push   $0x802042
  800230:	e8 f5 03 00 00       	call   80062a <_panic>

		if( arr[PAGE_SIZE*1024*2] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  800235:	8a 85 d4 ff 7f ff    	mov    -0x80002c(%ebp),%al
  80023b:	3c 41                	cmp    $0x41,%al
  80023d:	74 1b                	je     80025a <_main+0x222>
  80023f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800246:	83 ec 04             	sub    $0x4,%esp
  800249:	68 90 20 80 00       	push   $0x802090
  80024e:	6a 4d                	push   $0x4d
  800250:	68 42 20 80 00       	push   $0x802042
  800255:	e8 d0 03 00 00       	call   80062a <_panic>
		if( arr[PAGE_SIZE*1024*2 + PAGE_SIZE] != 'A')  { is_correct = 0; panic("PLACEMENT of stack page failed\n"); }
  80025a:	8a 85 d4 0f 80 ff    	mov    -0x7ff02c(%ebp),%al
  800260:	3c 41                	cmp    $0x41,%al
  800262:	74 1b                	je     80027f <_main+0x247>
  800264:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80026b:	83 ec 04             	sub    $0x4,%esp
  80026e:	68 90 20 80 00       	push   $0x802090
  800273:	6a 4e                	push   $0x4e
  800275:	68 42 20 80 00       	push   $0x802042
  80027a:	e8 ab 03 00 00       	call   80062a <_panic>

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) { is_correct = 0; panic("new stack pages should NOT written to Page File until it's replaced\n"); }
  80027f:	e8 c3 16 00 00       	call   801947 <sys_pf_calculate_allocated_pages>
  800284:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800287:	74 1b                	je     8002a4 <_main+0x26c>
  800289:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800290:	83 ec 04             	sub    $0x4,%esp
  800293:	68 b0 20 80 00       	push   $0x8020b0
  800298:	6a 50                	push   $0x50
  80029a:	68 42 20 80 00       	push   $0x802042
  80029f:	e8 86 03 00 00       	call   80062a <_panic>

		expected = 6 /*pages*/ + 3 /*tables*/ - 2 /*table + page due to a fault in the 1st call of sys_calculate_free_frames*/;
  8002a4:	c7 45 dc 07 00 00 00 	movl   $0x7,-0x24(%ebp)
		actual = (freePages - sys_calculate_free_frames()) ;
  8002ab:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8002ae:	e8 49 16 00 00       	call   8018fc <sys_calculate_free_frames>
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
  8002de:	e8 47 03 00 00       	call   80062a <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP A passed: PLACEMENT fault handling works!\n\n");
  8002e3:	83 ec 08             	sub    $0x8,%esp
  8002e6:	68 38 21 80 00       	push   $0x802138
  8002eb:	6a 0b                	push   $0xb
  8002ed:	e8 33 06 00 00       	call   800925 <cprintf_colored>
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
  80035a:	e8 c6 05 00 00       	call   800925 <cprintf_colored>
  80035f:	83 c4 10             	add    $0x10,%esp
	{
		int check = sys_check_LRU_lists(actual_active_list, actual_second_list, 17, 0);
  800362:	6a 00                	push   $0x0
  800364:	6a 11                	push   $0x11
  800366:	8d 85 88 ff ff fe    	lea    -0x1000078(%ebp),%eax
  80036c:	50                   	push   %eax
  80036d:	8d 85 90 ff ff fe    	lea    -0x1000070(%ebp),%eax
  800373:	50                   	push   %eax
  800374:	e8 cc 18 00 00       	call   801c45 <sys_check_LRU_lists>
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
  80039b:	e8 8a 02 00 00       	call   80062a <_panic>
	}
	cprintf_colored(TEXT_light_cyan, "%~STEP B passed: LRU lists entries test are correct\n\n");
  8003a0:	83 ec 08             	sub    $0x8,%esp
  8003a3:	68 d8 21 80 00       	push   $0x8021d8
  8003a8:	6a 0b                	push   $0xb
  8003aa:	e8 76 05 00 00       	call   800925 <cprintf_colored>
  8003af:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_green, "%~\nCongratulations!! Test of PAGE PLACEMENT FIRST SCENARIO completed successfully\n");
  8003b2:	83 ec 08             	sub    $0x8,%esp
  8003b5:	68 10 22 80 00       	push   $0x802210
  8003ba:	6a 0a                	push   $0xa
  8003bc:	e8 64 05 00 00       	call   800925 <cprintf_colored>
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
  8003d6:	e8 e9 16 00 00       	call   801ac4 <sys_getenvindex>
  8003db:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8003de:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8003e1:	89 d0                	mov    %edx,%eax
  8003e3:	c1 e0 03             	shl    $0x3,%eax
  8003e6:	01 d0                	add    %edx,%eax
  8003e8:	c1 e0 07             	shl    $0x7,%eax
  8003eb:	29 d0                	sub    %edx,%eax
  8003ed:	c1 e0 02             	shl    $0x2,%eax
  8003f0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8003f5:	a3 20 90 80 00       	mov    %eax,0x809020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8003fa:	a1 20 90 80 00       	mov    0x809020,%eax
  8003ff:	8a 40 10             	mov    0x10(%eax),%al
  800402:	84 c0                	test   %al,%al
  800404:	74 0d                	je     800413 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800406:	a1 20 90 80 00       	mov    0x809020,%eax
  80040b:	83 c0 10             	add    $0x10,%eax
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
  80043b:	0f 84 b7 01 00 00    	je     8005f8 <libmain+0x22e>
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
  80047f:	e8 40 18 00 00       	call   801cc4 <sys_utilities>
  800484:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800487:	e8 c0 13 00 00       	call   80184c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80048c:	83 ec 0c             	sub    $0xc,%esp
  80048f:	68 7c 22 80 00       	push   $0x80227c
  800494:	e8 5f 04 00 00       	call   8008f8 <cprintf>
  800499:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80049c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80049f:	85 c0                	test   %eax,%eax
  8004a1:	74 58                	je     8004fb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8004a3:	e8 3a 18 00 00       	call   801ce2 <sys_get_optimal_num_faults>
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
  8004de:	e8 e1 17 00 00       	call   801cc4 <sys_utilities>
  8004e3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8004e6:	83 ec 08             	sub    $0x8,%esp
  8004e9:	ff 75 dc             	pushl  -0x24(%ebp)
  8004ec:	68 a4 22 80 00       	push   $0x8022a4
  8004f1:	e8 02 04 00 00       	call   8008f8 <cprintf>
  8004f6:	83 c4 10             	add    $0x10,%esp
  8004f9:	eb 59                	jmp    800554 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8004fb:	a1 20 90 80 00       	mov    0x809020,%eax
  800500:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800506:	a1 20 90 80 00       	mov    0x809020,%eax
  80050b:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  800511:	83 ec 04             	sub    $0x4,%esp
  800514:	52                   	push   %edx
  800515:	50                   	push   %eax
  800516:	68 c8 22 80 00       	push   $0x8022c8
  80051b:	e8 d8 03 00 00       	call   8008f8 <cprintf>
  800520:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800523:	a1 20 90 80 00       	mov    0x809020,%eax
  800528:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  80052e:	a1 20 90 80 00       	mov    0x809020,%eax
  800533:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800539:	a1 20 90 80 00       	mov    0x809020,%eax
  80053e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800544:	51                   	push   %ecx
  800545:	52                   	push   %edx
  800546:	50                   	push   %eax
  800547:	68 f0 22 80 00       	push   $0x8022f0
  80054c:	e8 a7 03 00 00       	call   8008f8 <cprintf>
  800551:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800554:	a1 20 90 80 00       	mov    0x809020,%eax
  800559:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80055f:	83 ec 08             	sub    $0x8,%esp
  800562:	50                   	push   %eax
  800563:	68 48 23 80 00       	push   $0x802348
  800568:	e8 8b 03 00 00       	call   8008f8 <cprintf>
  80056d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800570:	83 ec 0c             	sub    $0xc,%esp
  800573:	68 5c 23 80 00       	push   $0x80235c
  800578:	e8 7b 03 00 00       	call   8008f8 <cprintf>
  80057d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800580:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800587:	eb 28                	jmp    8005b1 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800589:	a1 20 90 80 00       	mov    0x809020,%eax
  80058e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800591:	81 c2 74 04 00 00    	add    $0x474,%edx
  800597:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80059a:	83 ec 04             	sub    $0x4,%esp
  80059d:	50                   	push   %eax
  80059e:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005a1:	68 73 23 80 00       	push   $0x802373
  8005a6:	e8 4d 03 00 00       	call   8008f8 <cprintf>
  8005ab:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8005ae:	ff 45 e4             	incl   -0x1c(%ebp)
  8005b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8005b5:	7e d2                	jle    800589 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8005b7:	83 ec 0c             	sub    $0xc,%esp
  8005ba:	68 82 23 80 00       	push   $0x802382
  8005bf:	e8 34 03 00 00       	call   8008f8 <cprintf>
  8005c4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8005c7:	a1 20 90 80 00       	mov    0x809020,%eax
  8005cc:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8005d2:	83 ec 08             	sub    $0x8,%esp
  8005d5:	50                   	push   %eax
  8005d6:	68 86 23 80 00       	push   $0x802386
  8005db:	e8 18 03 00 00       	call   8008f8 <cprintf>
  8005e0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8005e3:	83 ec 0c             	sub    $0xc,%esp
  8005e6:	68 7c 22 80 00       	push   $0x80227c
  8005eb:	e8 08 03 00 00       	call   8008f8 <cprintf>
  8005f0:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8005f3:	e8 6e 12 00 00       	call   801866 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8005f8:	e8 1f 00 00 00       	call   80061c <exit>
}
  8005fd:	90                   	nop
  8005fe:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800601:	5b                   	pop    %ebx
  800602:	5e                   	pop    %esi
  800603:	5f                   	pop    %edi
  800604:	5d                   	pop    %ebp
  800605:	c3                   	ret    

00800606 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800606:	55                   	push   %ebp
  800607:	89 e5                	mov    %esp,%ebp
  800609:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80060c:	83 ec 0c             	sub    $0xc,%esp
  80060f:	6a 00                	push   $0x0
  800611:	e8 7a 14 00 00       	call   801a90 <sys_destroy_env>
  800616:	83 c4 10             	add    $0x10,%esp
}
  800619:	90                   	nop
  80061a:	c9                   	leave  
  80061b:	c3                   	ret    

0080061c <exit>:

void
exit(void)
{
  80061c:	55                   	push   %ebp
  80061d:	89 e5                	mov    %esp,%ebp
  80061f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800622:	e8 cf 14 00 00       	call   801af6 <sys_exit_env>
}
  800627:	90                   	nop
  800628:	c9                   	leave  
  800629:	c3                   	ret    

0080062a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80062a:	55                   	push   %ebp
  80062b:	89 e5                	mov    %esp,%ebp
  80062d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800630:	8d 45 10             	lea    0x10(%ebp),%eax
  800633:	83 c0 04             	add    $0x4,%eax
  800636:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800639:	a1 a8 91 a0 00       	mov    0xa091a8,%eax
  80063e:	85 c0                	test   %eax,%eax
  800640:	74 16                	je     800658 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800642:	a1 a8 91 a0 00       	mov    0xa091a8,%eax
  800647:	83 ec 08             	sub    $0x8,%esp
  80064a:	50                   	push   %eax
  80064b:	68 68 24 80 00       	push   $0x802468
  800650:	e8 a3 02 00 00       	call   8008f8 <cprintf>
  800655:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800658:	a1 04 30 80 00       	mov    0x803004,%eax
  80065d:	83 ec 0c             	sub    $0xc,%esp
  800660:	ff 75 0c             	pushl  0xc(%ebp)
  800663:	ff 75 08             	pushl  0x8(%ebp)
  800666:	50                   	push   %eax
  800667:	68 70 24 80 00       	push   $0x802470
  80066c:	6a 74                	push   $0x74
  80066e:	e8 b2 02 00 00       	call   800925 <cprintf_colored>
  800673:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800676:	8b 45 10             	mov    0x10(%ebp),%eax
  800679:	83 ec 08             	sub    $0x8,%esp
  80067c:	ff 75 f4             	pushl  -0xc(%ebp)
  80067f:	50                   	push   %eax
  800680:	e8 04 02 00 00       	call   800889 <vcprintf>
  800685:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800688:	83 ec 08             	sub    $0x8,%esp
  80068b:	6a 00                	push   $0x0
  80068d:	68 98 24 80 00       	push   $0x802498
  800692:	e8 f2 01 00 00       	call   800889 <vcprintf>
  800697:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80069a:	e8 7d ff ff ff       	call   80061c <exit>

	// should not return here
	while (1) ;
  80069f:	eb fe                	jmp    80069f <_panic+0x75>

008006a1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8006a1:	55                   	push   %ebp
  8006a2:	89 e5                	mov    %esp,%ebp
  8006a4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8006a7:	a1 20 90 80 00       	mov    0x809020,%eax
  8006ac:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006b5:	39 c2                	cmp    %eax,%edx
  8006b7:	74 14                	je     8006cd <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8006b9:	83 ec 04             	sub    $0x4,%esp
  8006bc:	68 9c 24 80 00       	push   $0x80249c
  8006c1:	6a 26                	push   $0x26
  8006c3:	68 e8 24 80 00       	push   $0x8024e8
  8006c8:	e8 5d ff ff ff       	call   80062a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8006cd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8006d4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006db:	e9 c5 00 00 00       	jmp    8007a5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8006e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ed:	01 d0                	add    %edx,%eax
  8006ef:	8b 00                	mov    (%eax),%eax
  8006f1:	85 c0                	test   %eax,%eax
  8006f3:	75 08                	jne    8006fd <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8006f5:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8006f8:	e9 a5 00 00 00       	jmp    8007a2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8006fd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800704:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80070b:	eb 69                	jmp    800776 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80070d:	a1 20 90 80 00       	mov    0x809020,%eax
  800712:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800718:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80071b:	89 d0                	mov    %edx,%eax
  80071d:	01 c0                	add    %eax,%eax
  80071f:	01 d0                	add    %edx,%eax
  800721:	c1 e0 03             	shl    $0x3,%eax
  800724:	01 c8                	add    %ecx,%eax
  800726:	8a 40 04             	mov    0x4(%eax),%al
  800729:	84 c0                	test   %al,%al
  80072b:	75 46                	jne    800773 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80072d:	a1 20 90 80 00       	mov    0x809020,%eax
  800732:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800738:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80073b:	89 d0                	mov    %edx,%eax
  80073d:	01 c0                	add    %eax,%eax
  80073f:	01 d0                	add    %edx,%eax
  800741:	c1 e0 03             	shl    $0x3,%eax
  800744:	01 c8                	add    %ecx,%eax
  800746:	8b 00                	mov    (%eax),%eax
  800748:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80074b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80074e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800753:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800755:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800758:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80075f:	8b 45 08             	mov    0x8(%ebp),%eax
  800762:	01 c8                	add    %ecx,%eax
  800764:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800766:	39 c2                	cmp    %eax,%edx
  800768:	75 09                	jne    800773 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80076a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800771:	eb 15                	jmp    800788 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800773:	ff 45 e8             	incl   -0x18(%ebp)
  800776:	a1 20 90 80 00       	mov    0x809020,%eax
  80077b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800781:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800784:	39 c2                	cmp    %eax,%edx
  800786:	77 85                	ja     80070d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800788:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80078c:	75 14                	jne    8007a2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80078e:	83 ec 04             	sub    $0x4,%esp
  800791:	68 f4 24 80 00       	push   $0x8024f4
  800796:	6a 3a                	push   $0x3a
  800798:	68 e8 24 80 00       	push   $0x8024e8
  80079d:	e8 88 fe ff ff       	call   80062a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8007a2:	ff 45 f0             	incl   -0x10(%ebp)
  8007a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8007ab:	0f 8c 2f ff ff ff    	jl     8006e0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8007b1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8007b8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8007bf:	eb 26                	jmp    8007e7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8007c1:	a1 20 90 80 00       	mov    0x809020,%eax
  8007c6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8007cc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007cf:	89 d0                	mov    %edx,%eax
  8007d1:	01 c0                	add    %eax,%eax
  8007d3:	01 d0                	add    %edx,%eax
  8007d5:	c1 e0 03             	shl    $0x3,%eax
  8007d8:	01 c8                	add    %ecx,%eax
  8007da:	8a 40 04             	mov    0x4(%eax),%al
  8007dd:	3c 01                	cmp    $0x1,%al
  8007df:	75 03                	jne    8007e4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8007e1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8007e4:	ff 45 e0             	incl   -0x20(%ebp)
  8007e7:	a1 20 90 80 00       	mov    0x809020,%eax
  8007ec:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8007f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007f5:	39 c2                	cmp    %eax,%edx
  8007f7:	77 c8                	ja     8007c1 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8007f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8007fc:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8007ff:	74 14                	je     800815 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800801:	83 ec 04             	sub    $0x4,%esp
  800804:	68 48 25 80 00       	push   $0x802548
  800809:	6a 44                	push   $0x44
  80080b:	68 e8 24 80 00       	push   $0x8024e8
  800810:	e8 15 fe ff ff       	call   80062a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800815:	90                   	nop
  800816:	c9                   	leave  
  800817:	c3                   	ret    

00800818 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800818:	55                   	push   %ebp
  800819:	89 e5                	mov    %esp,%ebp
  80081b:	53                   	push   %ebx
  80081c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80081f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800822:	8b 00                	mov    (%eax),%eax
  800824:	8d 48 01             	lea    0x1(%eax),%ecx
  800827:	8b 55 0c             	mov    0xc(%ebp),%edx
  80082a:	89 0a                	mov    %ecx,(%edx)
  80082c:	8b 55 08             	mov    0x8(%ebp),%edx
  80082f:	88 d1                	mov    %dl,%cl
  800831:	8b 55 0c             	mov    0xc(%ebp),%edx
  800834:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800838:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083b:	8b 00                	mov    (%eax),%eax
  80083d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800842:	75 30                	jne    800874 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800844:	8b 15 ac 91 a0 00    	mov    0xa091ac,%edx
  80084a:	a0 40 90 80 00       	mov    0x809040,%al
  80084f:	0f b6 c0             	movzbl %al,%eax
  800852:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800855:	8b 09                	mov    (%ecx),%ecx
  800857:	89 cb                	mov    %ecx,%ebx
  800859:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80085c:	83 c1 08             	add    $0x8,%ecx
  80085f:	52                   	push   %edx
  800860:	50                   	push   %eax
  800861:	53                   	push   %ebx
  800862:	51                   	push   %ecx
  800863:	e8 a0 0f 00 00       	call   801808 <sys_cputs>
  800868:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80086b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80086e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800874:	8b 45 0c             	mov    0xc(%ebp),%eax
  800877:	8b 40 04             	mov    0x4(%eax),%eax
  80087a:	8d 50 01             	lea    0x1(%eax),%edx
  80087d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800880:	89 50 04             	mov    %edx,0x4(%eax)
}
  800883:	90                   	nop
  800884:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800887:	c9                   	leave  
  800888:	c3                   	ret    

00800889 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800889:	55                   	push   %ebp
  80088a:	89 e5                	mov    %esp,%ebp
  80088c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800892:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800899:	00 00 00 
	b.cnt = 0;
  80089c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8008a3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8008a6:	ff 75 0c             	pushl  0xc(%ebp)
  8008a9:	ff 75 08             	pushl  0x8(%ebp)
  8008ac:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008b2:	50                   	push   %eax
  8008b3:	68 18 08 80 00       	push   $0x800818
  8008b8:	e8 5a 02 00 00       	call   800b17 <vprintfmt>
  8008bd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8008c0:	8b 15 ac 91 a0 00    	mov    0xa091ac,%edx
  8008c6:	a0 40 90 80 00       	mov    0x809040,%al
  8008cb:	0f b6 c0             	movzbl %al,%eax
  8008ce:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8008d4:	52                   	push   %edx
  8008d5:	50                   	push   %eax
  8008d6:	51                   	push   %ecx
  8008d7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8008dd:	83 c0 08             	add    $0x8,%eax
  8008e0:	50                   	push   %eax
  8008e1:	e8 22 0f 00 00       	call   801808 <sys_cputs>
  8008e6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8008e9:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
	return b.cnt;
  8008f0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8008f6:	c9                   	leave  
  8008f7:	c3                   	ret    

008008f8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8008f8:	55                   	push   %ebp
  8008f9:	89 e5                	mov    %esp,%ebp
  8008fb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8008fe:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	va_start(ap, fmt);
  800905:	8d 45 0c             	lea    0xc(%ebp),%eax
  800908:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80090b:	8b 45 08             	mov    0x8(%ebp),%eax
  80090e:	83 ec 08             	sub    $0x8,%esp
  800911:	ff 75 f4             	pushl  -0xc(%ebp)
  800914:	50                   	push   %eax
  800915:	e8 6f ff ff ff       	call   800889 <vcprintf>
  80091a:	83 c4 10             	add    $0x10,%esp
  80091d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800920:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800923:	c9                   	leave  
  800924:	c3                   	ret    

00800925 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800925:	55                   	push   %ebp
  800926:	89 e5                	mov    %esp,%ebp
  800928:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80092b:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	c1 e0 08             	shl    $0x8,%eax
  800938:	a3 ac 91 a0 00       	mov    %eax,0xa091ac
	va_start(ap, fmt);
  80093d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800940:	83 c0 04             	add    $0x4,%eax
  800943:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800946:	8b 45 0c             	mov    0xc(%ebp),%eax
  800949:	83 ec 08             	sub    $0x8,%esp
  80094c:	ff 75 f4             	pushl  -0xc(%ebp)
  80094f:	50                   	push   %eax
  800950:	e8 34 ff ff ff       	call   800889 <vcprintf>
  800955:	83 c4 10             	add    $0x10,%esp
  800958:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80095b:	c7 05 ac 91 a0 00 00 	movl   $0x700,0xa091ac
  800962:	07 00 00 

	return cnt;
  800965:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800968:	c9                   	leave  
  800969:	c3                   	ret    

0080096a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80096a:	55                   	push   %ebp
  80096b:	89 e5                	mov    %esp,%ebp
  80096d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800970:	e8 d7 0e 00 00       	call   80184c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800975:	8d 45 0c             	lea    0xc(%ebp),%eax
  800978:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80097b:	8b 45 08             	mov    0x8(%ebp),%eax
  80097e:	83 ec 08             	sub    $0x8,%esp
  800981:	ff 75 f4             	pushl  -0xc(%ebp)
  800984:	50                   	push   %eax
  800985:	e8 ff fe ff ff       	call   800889 <vcprintf>
  80098a:	83 c4 10             	add    $0x10,%esp
  80098d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800990:	e8 d1 0e 00 00       	call   801866 <sys_unlock_cons>
	return cnt;
  800995:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800998:	c9                   	leave  
  800999:	c3                   	ret    

0080099a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80099a:	55                   	push   %ebp
  80099b:	89 e5                	mov    %esp,%ebp
  80099d:	53                   	push   %ebx
  80099e:	83 ec 14             	sub    $0x14,%esp
  8009a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8009a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8009ad:	8b 45 18             	mov    0x18(%ebp),%eax
  8009b0:	ba 00 00 00 00       	mov    $0x0,%edx
  8009b5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009b8:	77 55                	ja     800a0f <printnum+0x75>
  8009ba:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8009bd:	72 05                	jb     8009c4 <printnum+0x2a>
  8009bf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8009c2:	77 4b                	ja     800a0f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8009c4:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8009c7:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8009ca:	8b 45 18             	mov    0x18(%ebp),%eax
  8009cd:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d2:	52                   	push   %edx
  8009d3:	50                   	push   %eax
  8009d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8009d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8009da:	e8 71 13 00 00       	call   801d50 <__udivdi3>
  8009df:	83 c4 10             	add    $0x10,%esp
  8009e2:	83 ec 04             	sub    $0x4,%esp
  8009e5:	ff 75 20             	pushl  0x20(%ebp)
  8009e8:	53                   	push   %ebx
  8009e9:	ff 75 18             	pushl  0x18(%ebp)
  8009ec:	52                   	push   %edx
  8009ed:	50                   	push   %eax
  8009ee:	ff 75 0c             	pushl  0xc(%ebp)
  8009f1:	ff 75 08             	pushl  0x8(%ebp)
  8009f4:	e8 a1 ff ff ff       	call   80099a <printnum>
  8009f9:	83 c4 20             	add    $0x20,%esp
  8009fc:	eb 1a                	jmp    800a18 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8009fe:	83 ec 08             	sub    $0x8,%esp
  800a01:	ff 75 0c             	pushl  0xc(%ebp)
  800a04:	ff 75 20             	pushl  0x20(%ebp)
  800a07:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0a:	ff d0                	call   *%eax
  800a0c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800a0f:	ff 4d 1c             	decl   0x1c(%ebp)
  800a12:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800a16:	7f e6                	jg     8009fe <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800a18:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800a1b:	bb 00 00 00 00       	mov    $0x0,%ebx
  800a20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a26:	53                   	push   %ebx
  800a27:	51                   	push   %ecx
  800a28:	52                   	push   %edx
  800a29:	50                   	push   %eax
  800a2a:	e8 31 14 00 00       	call   801e60 <__umoddi3>
  800a2f:	83 c4 10             	add    $0x10,%esp
  800a32:	05 b4 27 80 00       	add    $0x8027b4,%eax
  800a37:	8a 00                	mov    (%eax),%al
  800a39:	0f be c0             	movsbl %al,%eax
  800a3c:	83 ec 08             	sub    $0x8,%esp
  800a3f:	ff 75 0c             	pushl  0xc(%ebp)
  800a42:	50                   	push   %eax
  800a43:	8b 45 08             	mov    0x8(%ebp),%eax
  800a46:	ff d0                	call   *%eax
  800a48:	83 c4 10             	add    $0x10,%esp
}
  800a4b:	90                   	nop
  800a4c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a4f:	c9                   	leave  
  800a50:	c3                   	ret    

00800a51 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800a51:	55                   	push   %ebp
  800a52:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800a54:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800a58:	7e 1c                	jle    800a76 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800a5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5d:	8b 00                	mov    (%eax),%eax
  800a5f:	8d 50 08             	lea    0x8(%eax),%edx
  800a62:	8b 45 08             	mov    0x8(%ebp),%eax
  800a65:	89 10                	mov    %edx,(%eax)
  800a67:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6a:	8b 00                	mov    (%eax),%eax
  800a6c:	83 e8 08             	sub    $0x8,%eax
  800a6f:	8b 50 04             	mov    0x4(%eax),%edx
  800a72:	8b 00                	mov    (%eax),%eax
  800a74:	eb 40                	jmp    800ab6 <getuint+0x65>
	else if (lflag)
  800a76:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a7a:	74 1e                	je     800a9a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7f:	8b 00                	mov    (%eax),%eax
  800a81:	8d 50 04             	lea    0x4(%eax),%edx
  800a84:	8b 45 08             	mov    0x8(%ebp),%eax
  800a87:	89 10                	mov    %edx,(%eax)
  800a89:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8c:	8b 00                	mov    (%eax),%eax
  800a8e:	83 e8 04             	sub    $0x4,%eax
  800a91:	8b 00                	mov    (%eax),%eax
  800a93:	ba 00 00 00 00       	mov    $0x0,%edx
  800a98:	eb 1c                	jmp    800ab6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800a9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9d:	8b 00                	mov    (%eax),%eax
  800a9f:	8d 50 04             	lea    0x4(%eax),%edx
  800aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa5:	89 10                	mov    %edx,(%eax)
  800aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aaa:	8b 00                	mov    (%eax),%eax
  800aac:	83 e8 04             	sub    $0x4,%eax
  800aaf:	8b 00                	mov    (%eax),%eax
  800ab1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ab6:	5d                   	pop    %ebp
  800ab7:	c3                   	ret    

00800ab8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ab8:	55                   	push   %ebp
  800ab9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800abb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800abf:	7e 1c                	jle    800add <getint+0x25>
		return va_arg(*ap, long long);
  800ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac4:	8b 00                	mov    (%eax),%eax
  800ac6:	8d 50 08             	lea    0x8(%eax),%edx
  800ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  800acc:	89 10                	mov    %edx,(%eax)
  800ace:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad1:	8b 00                	mov    (%eax),%eax
  800ad3:	83 e8 08             	sub    $0x8,%eax
  800ad6:	8b 50 04             	mov    0x4(%eax),%edx
  800ad9:	8b 00                	mov    (%eax),%eax
  800adb:	eb 38                	jmp    800b15 <getint+0x5d>
	else if (lflag)
  800add:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ae1:	74 1a                	je     800afd <getint+0x45>
		return va_arg(*ap, long);
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	8b 00                	mov    (%eax),%eax
  800ae8:	8d 50 04             	lea    0x4(%eax),%edx
  800aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800aee:	89 10                	mov    %edx,(%eax)
  800af0:	8b 45 08             	mov    0x8(%ebp),%eax
  800af3:	8b 00                	mov    (%eax),%eax
  800af5:	83 e8 04             	sub    $0x4,%eax
  800af8:	8b 00                	mov    (%eax),%eax
  800afa:	99                   	cltd   
  800afb:	eb 18                	jmp    800b15 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	8b 00                	mov    (%eax),%eax
  800b02:	8d 50 04             	lea    0x4(%eax),%edx
  800b05:	8b 45 08             	mov    0x8(%ebp),%eax
  800b08:	89 10                	mov    %edx,(%eax)
  800b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0d:	8b 00                	mov    (%eax),%eax
  800b0f:	83 e8 04             	sub    $0x4,%eax
  800b12:	8b 00                	mov    (%eax),%eax
  800b14:	99                   	cltd   
}
  800b15:	5d                   	pop    %ebp
  800b16:	c3                   	ret    

00800b17 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800b17:	55                   	push   %ebp
  800b18:	89 e5                	mov    %esp,%ebp
  800b1a:	56                   	push   %esi
  800b1b:	53                   	push   %ebx
  800b1c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b1f:	eb 17                	jmp    800b38 <vprintfmt+0x21>
			if (ch == '\0')
  800b21:	85 db                	test   %ebx,%ebx
  800b23:	0f 84 c1 03 00 00    	je     800eea <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800b29:	83 ec 08             	sub    $0x8,%esp
  800b2c:	ff 75 0c             	pushl  0xc(%ebp)
  800b2f:	53                   	push   %ebx
  800b30:	8b 45 08             	mov    0x8(%ebp),%eax
  800b33:	ff d0                	call   *%eax
  800b35:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800b38:	8b 45 10             	mov    0x10(%ebp),%eax
  800b3b:	8d 50 01             	lea    0x1(%eax),%edx
  800b3e:	89 55 10             	mov    %edx,0x10(%ebp)
  800b41:	8a 00                	mov    (%eax),%al
  800b43:	0f b6 d8             	movzbl %al,%ebx
  800b46:	83 fb 25             	cmp    $0x25,%ebx
  800b49:	75 d6                	jne    800b21 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800b4b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800b4f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800b56:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800b5d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800b64:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800b6b:	8b 45 10             	mov    0x10(%ebp),%eax
  800b6e:	8d 50 01             	lea    0x1(%eax),%edx
  800b71:	89 55 10             	mov    %edx,0x10(%ebp)
  800b74:	8a 00                	mov    (%eax),%al
  800b76:	0f b6 d8             	movzbl %al,%ebx
  800b79:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800b7c:	83 f8 5b             	cmp    $0x5b,%eax
  800b7f:	0f 87 3d 03 00 00    	ja     800ec2 <vprintfmt+0x3ab>
  800b85:	8b 04 85 d8 27 80 00 	mov    0x8027d8(,%eax,4),%eax
  800b8c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800b8e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800b92:	eb d7                	jmp    800b6b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800b94:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800b98:	eb d1                	jmp    800b6b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800b9a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ba1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ba4:	89 d0                	mov    %edx,%eax
  800ba6:	c1 e0 02             	shl    $0x2,%eax
  800ba9:	01 d0                	add    %edx,%eax
  800bab:	01 c0                	add    %eax,%eax
  800bad:	01 d8                	add    %ebx,%eax
  800baf:	83 e8 30             	sub    $0x30,%eax
  800bb2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800bb5:	8b 45 10             	mov    0x10(%ebp),%eax
  800bb8:	8a 00                	mov    (%eax),%al
  800bba:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800bbd:	83 fb 2f             	cmp    $0x2f,%ebx
  800bc0:	7e 3e                	jle    800c00 <vprintfmt+0xe9>
  800bc2:	83 fb 39             	cmp    $0x39,%ebx
  800bc5:	7f 39                	jg     800c00 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800bc7:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800bca:	eb d5                	jmp    800ba1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800bcc:	8b 45 14             	mov    0x14(%ebp),%eax
  800bcf:	83 c0 04             	add    $0x4,%eax
  800bd2:	89 45 14             	mov    %eax,0x14(%ebp)
  800bd5:	8b 45 14             	mov    0x14(%ebp),%eax
  800bd8:	83 e8 04             	sub    $0x4,%eax
  800bdb:	8b 00                	mov    (%eax),%eax
  800bdd:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800be0:	eb 1f                	jmp    800c01 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800be2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800be6:	79 83                	jns    800b6b <vprintfmt+0x54>
				width = 0;
  800be8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800bef:	e9 77 ff ff ff       	jmp    800b6b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800bf4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800bfb:	e9 6b ff ff ff       	jmp    800b6b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800c00:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800c01:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c05:	0f 89 60 ff ff ff    	jns    800b6b <vprintfmt+0x54>
				width = precision, precision = -1;
  800c0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c0e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800c11:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800c18:	e9 4e ff ff ff       	jmp    800b6b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800c1d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800c20:	e9 46 ff ff ff       	jmp    800b6b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800c25:	8b 45 14             	mov    0x14(%ebp),%eax
  800c28:	83 c0 04             	add    $0x4,%eax
  800c2b:	89 45 14             	mov    %eax,0x14(%ebp)
  800c2e:	8b 45 14             	mov    0x14(%ebp),%eax
  800c31:	83 e8 04             	sub    $0x4,%eax
  800c34:	8b 00                	mov    (%eax),%eax
  800c36:	83 ec 08             	sub    $0x8,%esp
  800c39:	ff 75 0c             	pushl  0xc(%ebp)
  800c3c:	50                   	push   %eax
  800c3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c40:	ff d0                	call   *%eax
  800c42:	83 c4 10             	add    $0x10,%esp
			break;
  800c45:	e9 9b 02 00 00       	jmp    800ee5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800c4a:	8b 45 14             	mov    0x14(%ebp),%eax
  800c4d:	83 c0 04             	add    $0x4,%eax
  800c50:	89 45 14             	mov    %eax,0x14(%ebp)
  800c53:	8b 45 14             	mov    0x14(%ebp),%eax
  800c56:	83 e8 04             	sub    $0x4,%eax
  800c59:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800c5b:	85 db                	test   %ebx,%ebx
  800c5d:	79 02                	jns    800c61 <vprintfmt+0x14a>
				err = -err;
  800c5f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800c61:	83 fb 64             	cmp    $0x64,%ebx
  800c64:	7f 0b                	jg     800c71 <vprintfmt+0x15a>
  800c66:	8b 34 9d 20 26 80 00 	mov    0x802620(,%ebx,4),%esi
  800c6d:	85 f6                	test   %esi,%esi
  800c6f:	75 19                	jne    800c8a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800c71:	53                   	push   %ebx
  800c72:	68 c5 27 80 00       	push   $0x8027c5
  800c77:	ff 75 0c             	pushl  0xc(%ebp)
  800c7a:	ff 75 08             	pushl  0x8(%ebp)
  800c7d:	e8 70 02 00 00       	call   800ef2 <printfmt>
  800c82:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800c85:	e9 5b 02 00 00       	jmp    800ee5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800c8a:	56                   	push   %esi
  800c8b:	68 ce 27 80 00       	push   $0x8027ce
  800c90:	ff 75 0c             	pushl  0xc(%ebp)
  800c93:	ff 75 08             	pushl  0x8(%ebp)
  800c96:	e8 57 02 00 00       	call   800ef2 <printfmt>
  800c9b:	83 c4 10             	add    $0x10,%esp
			break;
  800c9e:	e9 42 02 00 00       	jmp    800ee5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ca3:	8b 45 14             	mov    0x14(%ebp),%eax
  800ca6:	83 c0 04             	add    $0x4,%eax
  800ca9:	89 45 14             	mov    %eax,0x14(%ebp)
  800cac:	8b 45 14             	mov    0x14(%ebp),%eax
  800caf:	83 e8 04             	sub    $0x4,%eax
  800cb2:	8b 30                	mov    (%eax),%esi
  800cb4:	85 f6                	test   %esi,%esi
  800cb6:	75 05                	jne    800cbd <vprintfmt+0x1a6>
				p = "(null)";
  800cb8:	be d1 27 80 00       	mov    $0x8027d1,%esi
			if (width > 0 && padc != '-')
  800cbd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cc1:	7e 6d                	jle    800d30 <vprintfmt+0x219>
  800cc3:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800cc7:	74 67                	je     800d30 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800cc9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ccc:	83 ec 08             	sub    $0x8,%esp
  800ccf:	50                   	push   %eax
  800cd0:	56                   	push   %esi
  800cd1:	e8 1e 03 00 00       	call   800ff4 <strnlen>
  800cd6:	83 c4 10             	add    $0x10,%esp
  800cd9:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800cdc:	eb 16                	jmp    800cf4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800cde:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ce2:	83 ec 08             	sub    $0x8,%esp
  800ce5:	ff 75 0c             	pushl  0xc(%ebp)
  800ce8:	50                   	push   %eax
  800ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cec:	ff d0                	call   *%eax
  800cee:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800cf1:	ff 4d e4             	decl   -0x1c(%ebp)
  800cf4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800cf8:	7f e4                	jg     800cde <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800cfa:	eb 34                	jmp    800d30 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800cfc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800d00:	74 1c                	je     800d1e <vprintfmt+0x207>
  800d02:	83 fb 1f             	cmp    $0x1f,%ebx
  800d05:	7e 05                	jle    800d0c <vprintfmt+0x1f5>
  800d07:	83 fb 7e             	cmp    $0x7e,%ebx
  800d0a:	7e 12                	jle    800d1e <vprintfmt+0x207>
					putch('?', putdat);
  800d0c:	83 ec 08             	sub    $0x8,%esp
  800d0f:	ff 75 0c             	pushl  0xc(%ebp)
  800d12:	6a 3f                	push   $0x3f
  800d14:	8b 45 08             	mov    0x8(%ebp),%eax
  800d17:	ff d0                	call   *%eax
  800d19:	83 c4 10             	add    $0x10,%esp
  800d1c:	eb 0f                	jmp    800d2d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800d1e:	83 ec 08             	sub    $0x8,%esp
  800d21:	ff 75 0c             	pushl  0xc(%ebp)
  800d24:	53                   	push   %ebx
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	ff d0                	call   *%eax
  800d2a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800d2d:	ff 4d e4             	decl   -0x1c(%ebp)
  800d30:	89 f0                	mov    %esi,%eax
  800d32:	8d 70 01             	lea    0x1(%eax),%esi
  800d35:	8a 00                	mov    (%eax),%al
  800d37:	0f be d8             	movsbl %al,%ebx
  800d3a:	85 db                	test   %ebx,%ebx
  800d3c:	74 24                	je     800d62 <vprintfmt+0x24b>
  800d3e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d42:	78 b8                	js     800cfc <vprintfmt+0x1e5>
  800d44:	ff 4d e0             	decl   -0x20(%ebp)
  800d47:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800d4b:	79 af                	jns    800cfc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d4d:	eb 13                	jmp    800d62 <vprintfmt+0x24b>
				putch(' ', putdat);
  800d4f:	83 ec 08             	sub    $0x8,%esp
  800d52:	ff 75 0c             	pushl  0xc(%ebp)
  800d55:	6a 20                	push   $0x20
  800d57:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5a:	ff d0                	call   *%eax
  800d5c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800d5f:	ff 4d e4             	decl   -0x1c(%ebp)
  800d62:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800d66:	7f e7                	jg     800d4f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800d68:	e9 78 01 00 00       	jmp    800ee5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800d6d:	83 ec 08             	sub    $0x8,%esp
  800d70:	ff 75 e8             	pushl  -0x18(%ebp)
  800d73:	8d 45 14             	lea    0x14(%ebp),%eax
  800d76:	50                   	push   %eax
  800d77:	e8 3c fd ff ff       	call   800ab8 <getint>
  800d7c:	83 c4 10             	add    $0x10,%esp
  800d7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d82:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800d85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d88:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d8b:	85 d2                	test   %edx,%edx
  800d8d:	79 23                	jns    800db2 <vprintfmt+0x29b>
				putch('-', putdat);
  800d8f:	83 ec 08             	sub    $0x8,%esp
  800d92:	ff 75 0c             	pushl  0xc(%ebp)
  800d95:	6a 2d                	push   $0x2d
  800d97:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9a:	ff d0                	call   *%eax
  800d9c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800d9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da5:	f7 d8                	neg    %eax
  800da7:	83 d2 00             	adc    $0x0,%edx
  800daa:	f7 da                	neg    %edx
  800dac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800daf:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800db2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800db9:	e9 bc 00 00 00       	jmp    800e7a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800dbe:	83 ec 08             	sub    $0x8,%esp
  800dc1:	ff 75 e8             	pushl  -0x18(%ebp)
  800dc4:	8d 45 14             	lea    0x14(%ebp),%eax
  800dc7:	50                   	push   %eax
  800dc8:	e8 84 fc ff ff       	call   800a51 <getuint>
  800dcd:	83 c4 10             	add    $0x10,%esp
  800dd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dd3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800dd6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ddd:	e9 98 00 00 00       	jmp    800e7a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800de2:	83 ec 08             	sub    $0x8,%esp
  800de5:	ff 75 0c             	pushl  0xc(%ebp)
  800de8:	6a 58                	push   $0x58
  800dea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ded:	ff d0                	call   *%eax
  800def:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800df2:	83 ec 08             	sub    $0x8,%esp
  800df5:	ff 75 0c             	pushl  0xc(%ebp)
  800df8:	6a 58                	push   $0x58
  800dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfd:	ff d0                	call   *%eax
  800dff:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800e02:	83 ec 08             	sub    $0x8,%esp
  800e05:	ff 75 0c             	pushl  0xc(%ebp)
  800e08:	6a 58                	push   $0x58
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	ff d0                	call   *%eax
  800e0f:	83 c4 10             	add    $0x10,%esp
			break;
  800e12:	e9 ce 00 00 00       	jmp    800ee5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800e17:	83 ec 08             	sub    $0x8,%esp
  800e1a:	ff 75 0c             	pushl  0xc(%ebp)
  800e1d:	6a 30                	push   $0x30
  800e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e22:	ff d0                	call   *%eax
  800e24:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800e27:	83 ec 08             	sub    $0x8,%esp
  800e2a:	ff 75 0c             	pushl  0xc(%ebp)
  800e2d:	6a 78                	push   $0x78
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	ff d0                	call   *%eax
  800e34:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800e37:	8b 45 14             	mov    0x14(%ebp),%eax
  800e3a:	83 c0 04             	add    $0x4,%eax
  800e3d:	89 45 14             	mov    %eax,0x14(%ebp)
  800e40:	8b 45 14             	mov    0x14(%ebp),%eax
  800e43:	83 e8 04             	sub    $0x4,%eax
  800e46:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800e48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e4b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800e52:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800e59:	eb 1f                	jmp    800e7a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800e5b:	83 ec 08             	sub    $0x8,%esp
  800e5e:	ff 75 e8             	pushl  -0x18(%ebp)
  800e61:	8d 45 14             	lea    0x14(%ebp),%eax
  800e64:	50                   	push   %eax
  800e65:	e8 e7 fb ff ff       	call   800a51 <getuint>
  800e6a:	83 c4 10             	add    $0x10,%esp
  800e6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e70:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800e73:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800e7a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800e7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e81:	83 ec 04             	sub    $0x4,%esp
  800e84:	52                   	push   %edx
  800e85:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e88:	50                   	push   %eax
  800e89:	ff 75 f4             	pushl  -0xc(%ebp)
  800e8c:	ff 75 f0             	pushl  -0x10(%ebp)
  800e8f:	ff 75 0c             	pushl  0xc(%ebp)
  800e92:	ff 75 08             	pushl  0x8(%ebp)
  800e95:	e8 00 fb ff ff       	call   80099a <printnum>
  800e9a:	83 c4 20             	add    $0x20,%esp
			break;
  800e9d:	eb 46                	jmp    800ee5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800e9f:	83 ec 08             	sub    $0x8,%esp
  800ea2:	ff 75 0c             	pushl  0xc(%ebp)
  800ea5:	53                   	push   %ebx
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea9:	ff d0                	call   *%eax
  800eab:	83 c4 10             	add    $0x10,%esp
			break;
  800eae:	eb 35                	jmp    800ee5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800eb0:	c6 05 40 90 80 00 00 	movb   $0x0,0x809040
			break;
  800eb7:	eb 2c                	jmp    800ee5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800eb9:	c6 05 40 90 80 00 01 	movb   $0x1,0x809040
			break;
  800ec0:	eb 23                	jmp    800ee5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ec2:	83 ec 08             	sub    $0x8,%esp
  800ec5:	ff 75 0c             	pushl  0xc(%ebp)
  800ec8:	6a 25                	push   $0x25
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	ff d0                	call   *%eax
  800ecf:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800ed2:	ff 4d 10             	decl   0x10(%ebp)
  800ed5:	eb 03                	jmp    800eda <vprintfmt+0x3c3>
  800ed7:	ff 4d 10             	decl   0x10(%ebp)
  800eda:	8b 45 10             	mov    0x10(%ebp),%eax
  800edd:	48                   	dec    %eax
  800ede:	8a 00                	mov    (%eax),%al
  800ee0:	3c 25                	cmp    $0x25,%al
  800ee2:	75 f3                	jne    800ed7 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ee4:	90                   	nop
		}
	}
  800ee5:	e9 35 fc ff ff       	jmp    800b1f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800eea:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800eeb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800eee:	5b                   	pop    %ebx
  800eef:	5e                   	pop    %esi
  800ef0:	5d                   	pop    %ebp
  800ef1:	c3                   	ret    

00800ef2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800ef2:	55                   	push   %ebp
  800ef3:	89 e5                	mov    %esp,%ebp
  800ef5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ef8:	8d 45 10             	lea    0x10(%ebp),%eax
  800efb:	83 c0 04             	add    $0x4,%eax
  800efe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800f01:	8b 45 10             	mov    0x10(%ebp),%eax
  800f04:	ff 75 f4             	pushl  -0xc(%ebp)
  800f07:	50                   	push   %eax
  800f08:	ff 75 0c             	pushl  0xc(%ebp)
  800f0b:	ff 75 08             	pushl  0x8(%ebp)
  800f0e:	e8 04 fc ff ff       	call   800b17 <vprintfmt>
  800f13:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800f16:	90                   	nop
  800f17:	c9                   	leave  
  800f18:	c3                   	ret    

00800f19 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800f19:	55                   	push   %ebp
  800f1a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800f1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1f:	8b 40 08             	mov    0x8(%eax),%eax
  800f22:	8d 50 01             	lea    0x1(%eax),%edx
  800f25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f28:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2e:	8b 10                	mov    (%eax),%edx
  800f30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f33:	8b 40 04             	mov    0x4(%eax),%eax
  800f36:	39 c2                	cmp    %eax,%edx
  800f38:	73 12                	jae    800f4c <sprintputch+0x33>
		*b->buf++ = ch;
  800f3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3d:	8b 00                	mov    (%eax),%eax
  800f3f:	8d 48 01             	lea    0x1(%eax),%ecx
  800f42:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f45:	89 0a                	mov    %ecx,(%edx)
  800f47:	8b 55 08             	mov    0x8(%ebp),%edx
  800f4a:	88 10                	mov    %dl,(%eax)
}
  800f4c:	90                   	nop
  800f4d:	5d                   	pop    %ebp
  800f4e:	c3                   	ret    

00800f4f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800f4f:	55                   	push   %ebp
  800f50:	89 e5                	mov    %esp,%ebp
  800f52:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800f55:	8b 45 08             	mov    0x8(%ebp),%eax
  800f58:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800f5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	01 d0                	add    %edx,%eax
  800f66:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f69:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800f70:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800f74:	74 06                	je     800f7c <vsnprintf+0x2d>
  800f76:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f7a:	7f 07                	jg     800f83 <vsnprintf+0x34>
		return -E_INVAL;
  800f7c:	b8 03 00 00 00       	mov    $0x3,%eax
  800f81:	eb 20                	jmp    800fa3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800f83:	ff 75 14             	pushl  0x14(%ebp)
  800f86:	ff 75 10             	pushl  0x10(%ebp)
  800f89:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800f8c:	50                   	push   %eax
  800f8d:	68 19 0f 80 00       	push   $0x800f19
  800f92:	e8 80 fb ff ff       	call   800b17 <vprintfmt>
  800f97:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800f9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800f9d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800fa0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800fa3:	c9                   	leave  
  800fa4:	c3                   	ret    

00800fa5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800fa5:	55                   	push   %ebp
  800fa6:	89 e5                	mov    %esp,%ebp
  800fa8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800fab:	8d 45 10             	lea    0x10(%ebp),%eax
  800fae:	83 c0 04             	add    $0x4,%eax
  800fb1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800fb4:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb7:	ff 75 f4             	pushl  -0xc(%ebp)
  800fba:	50                   	push   %eax
  800fbb:	ff 75 0c             	pushl  0xc(%ebp)
  800fbe:	ff 75 08             	pushl  0x8(%ebp)
  800fc1:	e8 89 ff ff ff       	call   800f4f <vsnprintf>
  800fc6:	83 c4 10             	add    $0x10,%esp
  800fc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800fcc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800fcf:	c9                   	leave  
  800fd0:	c3                   	ret    

00800fd1 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800fd1:	55                   	push   %ebp
  800fd2:	89 e5                	mov    %esp,%ebp
  800fd4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800fd7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800fde:	eb 06                	jmp    800fe6 <strlen+0x15>
		n++;
  800fe0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800fe3:	ff 45 08             	incl   0x8(%ebp)
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	8a 00                	mov    (%eax),%al
  800feb:	84 c0                	test   %al,%al
  800fed:	75 f1                	jne    800fe0 <strlen+0xf>
		n++;
	return n;
  800fef:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ff2:	c9                   	leave  
  800ff3:	c3                   	ret    

00800ff4 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ff4:	55                   	push   %ebp
  800ff5:	89 e5                	mov    %esp,%ebp
  800ff7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ffa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801001:	eb 09                	jmp    80100c <strnlen+0x18>
		n++;
  801003:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801006:	ff 45 08             	incl   0x8(%ebp)
  801009:	ff 4d 0c             	decl   0xc(%ebp)
  80100c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801010:	74 09                	je     80101b <strnlen+0x27>
  801012:	8b 45 08             	mov    0x8(%ebp),%eax
  801015:	8a 00                	mov    (%eax),%al
  801017:	84 c0                	test   %al,%al
  801019:	75 e8                	jne    801003 <strnlen+0xf>
		n++;
	return n;
  80101b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80101e:	c9                   	leave  
  80101f:	c3                   	ret    

00801020 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801020:	55                   	push   %ebp
  801021:	89 e5                	mov    %esp,%ebp
  801023:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801026:	8b 45 08             	mov    0x8(%ebp),%eax
  801029:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80102c:	90                   	nop
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8d 50 01             	lea    0x1(%eax),%edx
  801033:	89 55 08             	mov    %edx,0x8(%ebp)
  801036:	8b 55 0c             	mov    0xc(%ebp),%edx
  801039:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80103f:	8a 12                	mov    (%edx),%dl
  801041:	88 10                	mov    %dl,(%eax)
  801043:	8a 00                	mov    (%eax),%al
  801045:	84 c0                	test   %al,%al
  801047:	75 e4                	jne    80102d <strcpy+0xd>
		/* do nothing */;
	return ret;
  801049:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80104c:	c9                   	leave  
  80104d:	c3                   	ret    

0080104e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80104e:	55                   	push   %ebp
  80104f:	89 e5                	mov    %esp,%ebp
  801051:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801054:	8b 45 08             	mov    0x8(%ebp),%eax
  801057:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80105a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801061:	eb 1f                	jmp    801082 <strncpy+0x34>
		*dst++ = *src;
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
  801066:	8d 50 01             	lea    0x1(%eax),%edx
  801069:	89 55 08             	mov    %edx,0x8(%ebp)
  80106c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80106f:	8a 12                	mov    (%edx),%dl
  801071:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801073:	8b 45 0c             	mov    0xc(%ebp),%eax
  801076:	8a 00                	mov    (%eax),%al
  801078:	84 c0                	test   %al,%al
  80107a:	74 03                	je     80107f <strncpy+0x31>
			src++;
  80107c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80107f:	ff 45 fc             	incl   -0x4(%ebp)
  801082:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801085:	3b 45 10             	cmp    0x10(%ebp),%eax
  801088:	72 d9                	jb     801063 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80108a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80108d:	c9                   	leave  
  80108e:	c3                   	ret    

0080108f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80108f:	55                   	push   %ebp
  801090:	89 e5                	mov    %esp,%ebp
  801092:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
  801098:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80109b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80109f:	74 30                	je     8010d1 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8010a1:	eb 16                	jmp    8010b9 <strlcpy+0x2a>
			*dst++ = *src++;
  8010a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a6:	8d 50 01             	lea    0x1(%eax),%edx
  8010a9:	89 55 08             	mov    %edx,0x8(%ebp)
  8010ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8010af:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010b2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8010b5:	8a 12                	mov    (%edx),%dl
  8010b7:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8010b9:	ff 4d 10             	decl   0x10(%ebp)
  8010bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010c0:	74 09                	je     8010cb <strlcpy+0x3c>
  8010c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c5:	8a 00                	mov    (%eax),%al
  8010c7:	84 c0                	test   %al,%al
  8010c9:	75 d8                	jne    8010a3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8010cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ce:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8010d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8010d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d7:	29 c2                	sub    %eax,%edx
  8010d9:	89 d0                	mov    %edx,%eax
}
  8010db:	c9                   	leave  
  8010dc:	c3                   	ret    

008010dd <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8010dd:	55                   	push   %ebp
  8010de:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8010e0:	eb 06                	jmp    8010e8 <strcmp+0xb>
		p++, q++;
  8010e2:	ff 45 08             	incl   0x8(%ebp)
  8010e5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	8a 00                	mov    (%eax),%al
  8010ed:	84 c0                	test   %al,%al
  8010ef:	74 0e                	je     8010ff <strcmp+0x22>
  8010f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f4:	8a 10                	mov    (%eax),%dl
  8010f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f9:	8a 00                	mov    (%eax),%al
  8010fb:	38 c2                	cmp    %al,%dl
  8010fd:	74 e3                	je     8010e2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8010ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801102:	8a 00                	mov    (%eax),%al
  801104:	0f b6 d0             	movzbl %al,%edx
  801107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110a:	8a 00                	mov    (%eax),%al
  80110c:	0f b6 c0             	movzbl %al,%eax
  80110f:	29 c2                	sub    %eax,%edx
  801111:	89 d0                	mov    %edx,%eax
}
  801113:	5d                   	pop    %ebp
  801114:	c3                   	ret    

00801115 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801115:	55                   	push   %ebp
  801116:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801118:	eb 09                	jmp    801123 <strncmp+0xe>
		n--, p++, q++;
  80111a:	ff 4d 10             	decl   0x10(%ebp)
  80111d:	ff 45 08             	incl   0x8(%ebp)
  801120:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801123:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801127:	74 17                	je     801140 <strncmp+0x2b>
  801129:	8b 45 08             	mov    0x8(%ebp),%eax
  80112c:	8a 00                	mov    (%eax),%al
  80112e:	84 c0                	test   %al,%al
  801130:	74 0e                	je     801140 <strncmp+0x2b>
  801132:	8b 45 08             	mov    0x8(%ebp),%eax
  801135:	8a 10                	mov    (%eax),%dl
  801137:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113a:	8a 00                	mov    (%eax),%al
  80113c:	38 c2                	cmp    %al,%dl
  80113e:	74 da                	je     80111a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801140:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801144:	75 07                	jne    80114d <strncmp+0x38>
		return 0;
  801146:	b8 00 00 00 00       	mov    $0x0,%eax
  80114b:	eb 14                	jmp    801161 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80114d:	8b 45 08             	mov    0x8(%ebp),%eax
  801150:	8a 00                	mov    (%eax),%al
  801152:	0f b6 d0             	movzbl %al,%edx
  801155:	8b 45 0c             	mov    0xc(%ebp),%eax
  801158:	8a 00                	mov    (%eax),%al
  80115a:	0f b6 c0             	movzbl %al,%eax
  80115d:	29 c2                	sub    %eax,%edx
  80115f:	89 d0                	mov    %edx,%eax
}
  801161:	5d                   	pop    %ebp
  801162:	c3                   	ret    

00801163 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801163:	55                   	push   %ebp
  801164:	89 e5                	mov    %esp,%ebp
  801166:	83 ec 04             	sub    $0x4,%esp
  801169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80116f:	eb 12                	jmp    801183 <strchr+0x20>
		if (*s == c)
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	8a 00                	mov    (%eax),%al
  801176:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801179:	75 05                	jne    801180 <strchr+0x1d>
			return (char *) s;
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	eb 11                	jmp    801191 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801180:	ff 45 08             	incl   0x8(%ebp)
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	8a 00                	mov    (%eax),%al
  801188:	84 c0                	test   %al,%al
  80118a:	75 e5                	jne    801171 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80118c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801191:	c9                   	leave  
  801192:	c3                   	ret    

00801193 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801193:	55                   	push   %ebp
  801194:	89 e5                	mov    %esp,%ebp
  801196:	83 ec 04             	sub    $0x4,%esp
  801199:	8b 45 0c             	mov    0xc(%ebp),%eax
  80119c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80119f:	eb 0d                	jmp    8011ae <strfind+0x1b>
		if (*s == c)
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	8a 00                	mov    (%eax),%al
  8011a6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8011a9:	74 0e                	je     8011b9 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8011ab:	ff 45 08             	incl   0x8(%ebp)
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8a 00                	mov    (%eax),%al
  8011b3:	84 c0                	test   %al,%al
  8011b5:	75 ea                	jne    8011a1 <strfind+0xe>
  8011b7:	eb 01                	jmp    8011ba <strfind+0x27>
		if (*s == c)
			break;
  8011b9:	90                   	nop
	return (char *) s;
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011bd:	c9                   	leave  
  8011be:	c3                   	ret    

008011bf <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8011bf:	55                   	push   %ebp
  8011c0:	89 e5                	mov    %esp,%ebp
  8011c2:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8011cb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011cf:	76 63                	jbe    801234 <memset+0x75>
		uint64 data_block = c;
  8011d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011d4:	99                   	cltd   
  8011d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d8:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8011db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011e1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8011e5:	c1 e0 08             	shl    $0x8,%eax
  8011e8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8011eb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8011ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011f1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011f4:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8011f8:	c1 e0 10             	shl    $0x10,%eax
  8011fb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8011fe:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801201:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801204:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801207:	89 c2                	mov    %eax,%edx
  801209:	b8 00 00 00 00       	mov    $0x0,%eax
  80120e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801211:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801214:	eb 18                	jmp    80122e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801216:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801219:	8d 41 08             	lea    0x8(%ecx),%eax
  80121c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80121f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801222:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801225:	89 01                	mov    %eax,(%ecx)
  801227:	89 51 04             	mov    %edx,0x4(%ecx)
  80122a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80122e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801232:	77 e2                	ja     801216 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801234:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801238:	74 23                	je     80125d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80123a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80123d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801240:	eb 0e                	jmp    801250 <memset+0x91>
			*p8++ = (uint8)c;
  801242:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801245:	8d 50 01             	lea    0x1(%eax),%edx
  801248:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80124b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80124e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801250:	8b 45 10             	mov    0x10(%ebp),%eax
  801253:	8d 50 ff             	lea    -0x1(%eax),%edx
  801256:	89 55 10             	mov    %edx,0x10(%ebp)
  801259:	85 c0                	test   %eax,%eax
  80125b:	75 e5                	jne    801242 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80125d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801260:	c9                   	leave  
  801261:	c3                   	ret    

00801262 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801262:	55                   	push   %ebp
  801263:	89 e5                	mov    %esp,%ebp
  801265:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801268:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80126e:	8b 45 08             	mov    0x8(%ebp),%eax
  801271:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801274:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801278:	76 24                	jbe    80129e <memcpy+0x3c>
		while(n >= 8){
  80127a:	eb 1c                	jmp    801298 <memcpy+0x36>
			*d64 = *s64;
  80127c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80127f:	8b 50 04             	mov    0x4(%eax),%edx
  801282:	8b 00                	mov    (%eax),%eax
  801284:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801287:	89 01                	mov    %eax,(%ecx)
  801289:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80128c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801290:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801294:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801298:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80129c:	77 de                	ja     80127c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80129e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012a2:	74 31                	je     8012d5 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8012a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8012aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8012b0:	eb 16                	jmp    8012c8 <memcpy+0x66>
			*d8++ = *s8++;
  8012b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8012b5:	8d 50 01             	lea    0x1(%eax),%edx
  8012b8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8012bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012be:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012c1:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8012c4:	8a 12                	mov    (%edx),%dl
  8012c6:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8012c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012ce:	89 55 10             	mov    %edx,0x10(%ebp)
  8012d1:	85 c0                	test   %eax,%eax
  8012d3:	75 dd                	jne    8012b2 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8012d5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012d8:	c9                   	leave  
  8012d9:	c3                   	ret    

008012da <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8012da:	55                   	push   %ebp
  8012db:	89 e5                	mov    %esp,%ebp
  8012dd:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8012e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8012ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012ef:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8012f2:	73 50                	jae    801344 <memmove+0x6a>
  8012f4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8012fa:	01 d0                	add    %edx,%eax
  8012fc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8012ff:	76 43                	jbe    801344 <memmove+0x6a>
		s += n;
  801301:	8b 45 10             	mov    0x10(%ebp),%eax
  801304:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801307:	8b 45 10             	mov    0x10(%ebp),%eax
  80130a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80130d:	eb 10                	jmp    80131f <memmove+0x45>
			*--d = *--s;
  80130f:	ff 4d f8             	decl   -0x8(%ebp)
  801312:	ff 4d fc             	decl   -0x4(%ebp)
  801315:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801318:	8a 10                	mov    (%eax),%dl
  80131a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80131f:	8b 45 10             	mov    0x10(%ebp),%eax
  801322:	8d 50 ff             	lea    -0x1(%eax),%edx
  801325:	89 55 10             	mov    %edx,0x10(%ebp)
  801328:	85 c0                	test   %eax,%eax
  80132a:	75 e3                	jne    80130f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80132c:	eb 23                	jmp    801351 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80132e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801331:	8d 50 01             	lea    0x1(%eax),%edx
  801334:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801337:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80133d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801340:	8a 12                	mov    (%edx),%dl
  801342:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801344:	8b 45 10             	mov    0x10(%ebp),%eax
  801347:	8d 50 ff             	lea    -0x1(%eax),%edx
  80134a:	89 55 10             	mov    %edx,0x10(%ebp)
  80134d:	85 c0                	test   %eax,%eax
  80134f:	75 dd                	jne    80132e <memmove+0x54>
			*d++ = *s++;

	return dst;
  801351:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801354:	c9                   	leave  
  801355:	c3                   	ret    

00801356 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801356:	55                   	push   %ebp
  801357:	89 e5                	mov    %esp,%ebp
  801359:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80135c:	8b 45 08             	mov    0x8(%ebp),%eax
  80135f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801362:	8b 45 0c             	mov    0xc(%ebp),%eax
  801365:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801368:	eb 2a                	jmp    801394 <memcmp+0x3e>
		if (*s1 != *s2)
  80136a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80136d:	8a 10                	mov    (%eax),%dl
  80136f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801372:	8a 00                	mov    (%eax),%al
  801374:	38 c2                	cmp    %al,%dl
  801376:	74 16                	je     80138e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801378:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80137b:	8a 00                	mov    (%eax),%al
  80137d:	0f b6 d0             	movzbl %al,%edx
  801380:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	0f b6 c0             	movzbl %al,%eax
  801388:	29 c2                	sub    %eax,%edx
  80138a:	89 d0                	mov    %edx,%eax
  80138c:	eb 18                	jmp    8013a6 <memcmp+0x50>
		s1++, s2++;
  80138e:	ff 45 fc             	incl   -0x4(%ebp)
  801391:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801394:	8b 45 10             	mov    0x10(%ebp),%eax
  801397:	8d 50 ff             	lea    -0x1(%eax),%edx
  80139a:	89 55 10             	mov    %edx,0x10(%ebp)
  80139d:	85 c0                	test   %eax,%eax
  80139f:	75 c9                	jne    80136a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8013a1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013a6:	c9                   	leave  
  8013a7:	c3                   	ret    

008013a8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8013a8:	55                   	push   %ebp
  8013a9:	89 e5                	mov    %esp,%ebp
  8013ab:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8013ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8013b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b4:	01 d0                	add    %edx,%eax
  8013b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8013b9:	eb 15                	jmp    8013d0 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8013bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013be:	8a 00                	mov    (%eax),%al
  8013c0:	0f b6 d0             	movzbl %al,%edx
  8013c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c6:	0f b6 c0             	movzbl %al,%eax
  8013c9:	39 c2                	cmp    %eax,%edx
  8013cb:	74 0d                	je     8013da <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8013cd:	ff 45 08             	incl   0x8(%ebp)
  8013d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8013d6:	72 e3                	jb     8013bb <memfind+0x13>
  8013d8:	eb 01                	jmp    8013db <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8013da:	90                   	nop
	return (void *) s;
  8013db:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013de:	c9                   	leave  
  8013df:	c3                   	ret    

008013e0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8013e0:	55                   	push   %ebp
  8013e1:	89 e5                	mov    %esp,%ebp
  8013e3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8013e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8013ed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8013f4:	eb 03                	jmp    8013f9 <strtol+0x19>
		s++;
  8013f6:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8013f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fc:	8a 00                	mov    (%eax),%al
  8013fe:	3c 20                	cmp    $0x20,%al
  801400:	74 f4                	je     8013f6 <strtol+0x16>
  801402:	8b 45 08             	mov    0x8(%ebp),%eax
  801405:	8a 00                	mov    (%eax),%al
  801407:	3c 09                	cmp    $0x9,%al
  801409:	74 eb                	je     8013f6 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80140b:	8b 45 08             	mov    0x8(%ebp),%eax
  80140e:	8a 00                	mov    (%eax),%al
  801410:	3c 2b                	cmp    $0x2b,%al
  801412:	75 05                	jne    801419 <strtol+0x39>
		s++;
  801414:	ff 45 08             	incl   0x8(%ebp)
  801417:	eb 13                	jmp    80142c <strtol+0x4c>
	else if (*s == '-')
  801419:	8b 45 08             	mov    0x8(%ebp),%eax
  80141c:	8a 00                	mov    (%eax),%al
  80141e:	3c 2d                	cmp    $0x2d,%al
  801420:	75 0a                	jne    80142c <strtol+0x4c>
		s++, neg = 1;
  801422:	ff 45 08             	incl   0x8(%ebp)
  801425:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80142c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801430:	74 06                	je     801438 <strtol+0x58>
  801432:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801436:	75 20                	jne    801458 <strtol+0x78>
  801438:	8b 45 08             	mov    0x8(%ebp),%eax
  80143b:	8a 00                	mov    (%eax),%al
  80143d:	3c 30                	cmp    $0x30,%al
  80143f:	75 17                	jne    801458 <strtol+0x78>
  801441:	8b 45 08             	mov    0x8(%ebp),%eax
  801444:	40                   	inc    %eax
  801445:	8a 00                	mov    (%eax),%al
  801447:	3c 78                	cmp    $0x78,%al
  801449:	75 0d                	jne    801458 <strtol+0x78>
		s += 2, base = 16;
  80144b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80144f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801456:	eb 28                	jmp    801480 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801458:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80145c:	75 15                	jne    801473 <strtol+0x93>
  80145e:	8b 45 08             	mov    0x8(%ebp),%eax
  801461:	8a 00                	mov    (%eax),%al
  801463:	3c 30                	cmp    $0x30,%al
  801465:	75 0c                	jne    801473 <strtol+0x93>
		s++, base = 8;
  801467:	ff 45 08             	incl   0x8(%ebp)
  80146a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801471:	eb 0d                	jmp    801480 <strtol+0xa0>
	else if (base == 0)
  801473:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801477:	75 07                	jne    801480 <strtol+0xa0>
		base = 10;
  801479:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801480:	8b 45 08             	mov    0x8(%ebp),%eax
  801483:	8a 00                	mov    (%eax),%al
  801485:	3c 2f                	cmp    $0x2f,%al
  801487:	7e 19                	jle    8014a2 <strtol+0xc2>
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
  80148c:	8a 00                	mov    (%eax),%al
  80148e:	3c 39                	cmp    $0x39,%al
  801490:	7f 10                	jg     8014a2 <strtol+0xc2>
			dig = *s - '0';
  801492:	8b 45 08             	mov    0x8(%ebp),%eax
  801495:	8a 00                	mov    (%eax),%al
  801497:	0f be c0             	movsbl %al,%eax
  80149a:	83 e8 30             	sub    $0x30,%eax
  80149d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014a0:	eb 42                	jmp    8014e4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8014a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a5:	8a 00                	mov    (%eax),%al
  8014a7:	3c 60                	cmp    $0x60,%al
  8014a9:	7e 19                	jle    8014c4 <strtol+0xe4>
  8014ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ae:	8a 00                	mov    (%eax),%al
  8014b0:	3c 7a                	cmp    $0x7a,%al
  8014b2:	7f 10                	jg     8014c4 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8014b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	0f be c0             	movsbl %al,%eax
  8014bc:	83 e8 57             	sub    $0x57,%eax
  8014bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8014c2:	eb 20                	jmp    8014e4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8014c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	3c 40                	cmp    $0x40,%al
  8014cb:	7e 39                	jle    801506 <strtol+0x126>
  8014cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d0:	8a 00                	mov    (%eax),%al
  8014d2:	3c 5a                	cmp    $0x5a,%al
  8014d4:	7f 30                	jg     801506 <strtol+0x126>
			dig = *s - 'A' + 10;
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	8a 00                	mov    (%eax),%al
  8014db:	0f be c0             	movsbl %al,%eax
  8014de:	83 e8 37             	sub    $0x37,%eax
  8014e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8014e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014e7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014ea:	7d 19                	jge    801505 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8014ec:	ff 45 08             	incl   0x8(%ebp)
  8014ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014f2:	0f af 45 10          	imul   0x10(%ebp),%eax
  8014f6:	89 c2                	mov    %eax,%edx
  8014f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014fb:	01 d0                	add    %edx,%eax
  8014fd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801500:	e9 7b ff ff ff       	jmp    801480 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801505:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801506:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80150a:	74 08                	je     801514 <strtol+0x134>
		*endptr = (char *) s;
  80150c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150f:	8b 55 08             	mov    0x8(%ebp),%edx
  801512:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801514:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801518:	74 07                	je     801521 <strtol+0x141>
  80151a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80151d:	f7 d8                	neg    %eax
  80151f:	eb 03                	jmp    801524 <strtol+0x144>
  801521:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <ltostr>:

void
ltostr(long value, char *str)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
  801529:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80152c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801533:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80153a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80153e:	79 13                	jns    801553 <ltostr+0x2d>
	{
		neg = 1;
  801540:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801547:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80154d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801550:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
  801556:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80155b:	99                   	cltd   
  80155c:	f7 f9                	idiv   %ecx
  80155e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801561:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801564:	8d 50 01             	lea    0x1(%eax),%edx
  801567:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80156a:	89 c2                	mov    %eax,%edx
  80156c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156f:	01 d0                	add    %edx,%eax
  801571:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801574:	83 c2 30             	add    $0x30,%edx
  801577:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801579:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80157c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801581:	f7 e9                	imul   %ecx
  801583:	c1 fa 02             	sar    $0x2,%edx
  801586:	89 c8                	mov    %ecx,%eax
  801588:	c1 f8 1f             	sar    $0x1f,%eax
  80158b:	29 c2                	sub    %eax,%edx
  80158d:	89 d0                	mov    %edx,%eax
  80158f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801592:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801596:	75 bb                	jne    801553 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801598:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80159f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015a2:	48                   	dec    %eax
  8015a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8015a6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8015aa:	74 3d                	je     8015e9 <ltostr+0xc3>
		start = 1 ;
  8015ac:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8015b3:	eb 34                	jmp    8015e9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8015b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bb:	01 d0                	add    %edx,%eax
  8015bd:	8a 00                	mov    (%eax),%al
  8015bf:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8015c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c8:	01 c2                	add    %eax,%edx
  8015ca:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8015cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d0:	01 c8                	add    %ecx,%eax
  8015d2:	8a 00                	mov    (%eax),%al
  8015d4:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8015d6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8015d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015dc:	01 c2                	add    %eax,%edx
  8015de:	8a 45 eb             	mov    -0x15(%ebp),%al
  8015e1:	88 02                	mov    %al,(%edx)
		start++ ;
  8015e3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8015e6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8015e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015ec:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8015ef:	7c c4                	jl     8015b5 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8015f1:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8015f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f7:	01 d0                	add    %edx,%eax
  8015f9:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8015fc:	90                   	nop
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801605:	ff 75 08             	pushl  0x8(%ebp)
  801608:	e8 c4 f9 ff ff       	call   800fd1 <strlen>
  80160d:	83 c4 04             	add    $0x4,%esp
  801610:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801613:	ff 75 0c             	pushl  0xc(%ebp)
  801616:	e8 b6 f9 ff ff       	call   800fd1 <strlen>
  80161b:	83 c4 04             	add    $0x4,%esp
  80161e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801621:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801628:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80162f:	eb 17                	jmp    801648 <strcconcat+0x49>
		final[s] = str1[s] ;
  801631:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801634:	8b 45 10             	mov    0x10(%ebp),%eax
  801637:	01 c2                	add    %eax,%edx
  801639:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80163c:	8b 45 08             	mov    0x8(%ebp),%eax
  80163f:	01 c8                	add    %ecx,%eax
  801641:	8a 00                	mov    (%eax),%al
  801643:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801645:	ff 45 fc             	incl   -0x4(%ebp)
  801648:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80164b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80164e:	7c e1                	jl     801631 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801650:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801657:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80165e:	eb 1f                	jmp    80167f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801660:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801663:	8d 50 01             	lea    0x1(%eax),%edx
  801666:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801669:	89 c2                	mov    %eax,%edx
  80166b:	8b 45 10             	mov    0x10(%ebp),%eax
  80166e:	01 c2                	add    %eax,%edx
  801670:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801673:	8b 45 0c             	mov    0xc(%ebp),%eax
  801676:	01 c8                	add    %ecx,%eax
  801678:	8a 00                	mov    (%eax),%al
  80167a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80167c:	ff 45 f8             	incl   -0x8(%ebp)
  80167f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801682:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801685:	7c d9                	jl     801660 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801687:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80168a:	8b 45 10             	mov    0x10(%ebp),%eax
  80168d:	01 d0                	add    %edx,%eax
  80168f:	c6 00 00             	movb   $0x0,(%eax)
}
  801692:	90                   	nop
  801693:	c9                   	leave  
  801694:	c3                   	ret    

00801695 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801695:	55                   	push   %ebp
  801696:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801698:	8b 45 14             	mov    0x14(%ebp),%eax
  80169b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8016a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8016a4:	8b 00                	mov    (%eax),%eax
  8016a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8016ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b0:	01 d0                	add    %edx,%eax
  8016b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016b8:	eb 0c                	jmp    8016c6 <strsplit+0x31>
			*string++ = 0;
  8016ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bd:	8d 50 01             	lea    0x1(%eax),%edx
  8016c0:	89 55 08             	mov    %edx,0x8(%ebp)
  8016c3:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	8a 00                	mov    (%eax),%al
  8016cb:	84 c0                	test   %al,%al
  8016cd:	74 18                	je     8016e7 <strsplit+0x52>
  8016cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d2:	8a 00                	mov    (%eax),%al
  8016d4:	0f be c0             	movsbl %al,%eax
  8016d7:	50                   	push   %eax
  8016d8:	ff 75 0c             	pushl  0xc(%ebp)
  8016db:	e8 83 fa ff ff       	call   801163 <strchr>
  8016e0:	83 c4 08             	add    $0x8,%esp
  8016e3:	85 c0                	test   %eax,%eax
  8016e5:	75 d3                	jne    8016ba <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8016e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ea:	8a 00                	mov    (%eax),%al
  8016ec:	84 c0                	test   %al,%al
  8016ee:	74 5a                	je     80174a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8016f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8016f3:	8b 00                	mov    (%eax),%eax
  8016f5:	83 f8 0f             	cmp    $0xf,%eax
  8016f8:	75 07                	jne    801701 <strsplit+0x6c>
		{
			return 0;
  8016fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8016ff:	eb 66                	jmp    801767 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801701:	8b 45 14             	mov    0x14(%ebp),%eax
  801704:	8b 00                	mov    (%eax),%eax
  801706:	8d 48 01             	lea    0x1(%eax),%ecx
  801709:	8b 55 14             	mov    0x14(%ebp),%edx
  80170c:	89 0a                	mov    %ecx,(%edx)
  80170e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801715:	8b 45 10             	mov    0x10(%ebp),%eax
  801718:	01 c2                	add    %eax,%edx
  80171a:	8b 45 08             	mov    0x8(%ebp),%eax
  80171d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80171f:	eb 03                	jmp    801724 <strsplit+0x8f>
			string++;
  801721:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801724:	8b 45 08             	mov    0x8(%ebp),%eax
  801727:	8a 00                	mov    (%eax),%al
  801729:	84 c0                	test   %al,%al
  80172b:	74 8b                	je     8016b8 <strsplit+0x23>
  80172d:	8b 45 08             	mov    0x8(%ebp),%eax
  801730:	8a 00                	mov    (%eax),%al
  801732:	0f be c0             	movsbl %al,%eax
  801735:	50                   	push   %eax
  801736:	ff 75 0c             	pushl  0xc(%ebp)
  801739:	e8 25 fa ff ff       	call   801163 <strchr>
  80173e:	83 c4 08             	add    $0x8,%esp
  801741:	85 c0                	test   %eax,%eax
  801743:	74 dc                	je     801721 <strsplit+0x8c>
			string++;
	}
  801745:	e9 6e ff ff ff       	jmp    8016b8 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80174a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80174b:	8b 45 14             	mov    0x14(%ebp),%eax
  80174e:	8b 00                	mov    (%eax),%eax
  801750:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801757:	8b 45 10             	mov    0x10(%ebp),%eax
  80175a:	01 d0                	add    %edx,%eax
  80175c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801762:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801767:	c9                   	leave  
  801768:	c3                   	ret    

00801769 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801769:	55                   	push   %ebp
  80176a:	89 e5                	mov    %esp,%ebp
  80176c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801775:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80177c:	eb 4a                	jmp    8017c8 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80177e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801781:	8b 45 08             	mov    0x8(%ebp),%eax
  801784:	01 c2                	add    %eax,%edx
  801786:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801789:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178c:	01 c8                	add    %ecx,%eax
  80178e:	8a 00                	mov    (%eax),%al
  801790:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801792:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801795:	8b 45 0c             	mov    0xc(%ebp),%eax
  801798:	01 d0                	add    %edx,%eax
  80179a:	8a 00                	mov    (%eax),%al
  80179c:	3c 40                	cmp    $0x40,%al
  80179e:	7e 25                	jle    8017c5 <str2lower+0x5c>
  8017a0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a6:	01 d0                	add    %edx,%eax
  8017a8:	8a 00                	mov    (%eax),%al
  8017aa:	3c 5a                	cmp    $0x5a,%al
  8017ac:	7f 17                	jg     8017c5 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8017ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b4:	01 d0                	add    %edx,%eax
  8017b6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8017bc:	01 ca                	add    %ecx,%edx
  8017be:	8a 12                	mov    (%edx),%dl
  8017c0:	83 c2 20             	add    $0x20,%edx
  8017c3:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8017c5:	ff 45 fc             	incl   -0x4(%ebp)
  8017c8:	ff 75 0c             	pushl  0xc(%ebp)
  8017cb:	e8 01 f8 ff ff       	call   800fd1 <strlen>
  8017d0:	83 c4 04             	add    $0x4,%esp
  8017d3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017d6:	7f a6                	jg     80177e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8017d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8017db:	c9                   	leave  
  8017dc:	c3                   	ret    

008017dd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8017dd:	55                   	push   %ebp
  8017de:	89 e5                	mov    %esp,%ebp
  8017e0:	57                   	push   %edi
  8017e1:	56                   	push   %esi
  8017e2:	53                   	push   %ebx
  8017e3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8017e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017ef:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017f2:	8b 7d 18             	mov    0x18(%ebp),%edi
  8017f5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8017f8:	cd 30                	int    $0x30
  8017fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8017fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801800:	83 c4 10             	add    $0x10,%esp
  801803:	5b                   	pop    %ebx
  801804:	5e                   	pop    %esi
  801805:	5f                   	pop    %edi
  801806:	5d                   	pop    %ebp
  801807:	c3                   	ret    

00801808 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801808:	55                   	push   %ebp
  801809:	89 e5                	mov    %esp,%ebp
  80180b:	83 ec 04             	sub    $0x4,%esp
  80180e:	8b 45 10             	mov    0x10(%ebp),%eax
  801811:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801814:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801817:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80181b:	8b 45 08             	mov    0x8(%ebp),%eax
  80181e:	6a 00                	push   $0x0
  801820:	51                   	push   %ecx
  801821:	52                   	push   %edx
  801822:	ff 75 0c             	pushl  0xc(%ebp)
  801825:	50                   	push   %eax
  801826:	6a 00                	push   $0x0
  801828:	e8 b0 ff ff ff       	call   8017dd <syscall>
  80182d:	83 c4 18             	add    $0x18,%esp
}
  801830:	90                   	nop
  801831:	c9                   	leave  
  801832:	c3                   	ret    

00801833 <sys_cgetc>:

int
sys_cgetc(void)
{
  801833:	55                   	push   %ebp
  801834:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801836:	6a 00                	push   $0x0
  801838:	6a 00                	push   $0x0
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	6a 02                	push   $0x2
  801842:	e8 96 ff ff ff       	call   8017dd <syscall>
  801847:	83 c4 18             	add    $0x18,%esp
}
  80184a:	c9                   	leave  
  80184b:	c3                   	ret    

0080184c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80184c:	55                   	push   %ebp
  80184d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80184f:	6a 00                	push   $0x0
  801851:	6a 00                	push   $0x0
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	6a 03                	push   $0x3
  80185b:	e8 7d ff ff ff       	call   8017dd <syscall>
  801860:	83 c4 18             	add    $0x18,%esp
}
  801863:	90                   	nop
  801864:	c9                   	leave  
  801865:	c3                   	ret    

00801866 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801866:	55                   	push   %ebp
  801867:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 04                	push   $0x4
  801875:	e8 63 ff ff ff       	call   8017dd <syscall>
  80187a:	83 c4 18             	add    $0x18,%esp
}
  80187d:	90                   	nop
  80187e:	c9                   	leave  
  80187f:	c3                   	ret    

00801880 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801880:	55                   	push   %ebp
  801881:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801883:	8b 55 0c             	mov    0xc(%ebp),%edx
  801886:	8b 45 08             	mov    0x8(%ebp),%eax
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	52                   	push   %edx
  801890:	50                   	push   %eax
  801891:	6a 08                	push   $0x8
  801893:	e8 45 ff ff ff       	call   8017dd <syscall>
  801898:	83 c4 18             	add    $0x18,%esp
}
  80189b:	c9                   	leave  
  80189c:	c3                   	ret    

0080189d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80189d:	55                   	push   %ebp
  80189e:	89 e5                	mov    %esp,%ebp
  8018a0:	56                   	push   %esi
  8018a1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8018a2:	8b 75 18             	mov    0x18(%ebp),%esi
  8018a5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b1:	56                   	push   %esi
  8018b2:	53                   	push   %ebx
  8018b3:	51                   	push   %ecx
  8018b4:	52                   	push   %edx
  8018b5:	50                   	push   %eax
  8018b6:	6a 09                	push   $0x9
  8018b8:	e8 20 ff ff ff       	call   8017dd <syscall>
  8018bd:	83 c4 18             	add    $0x18,%esp
}
  8018c0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8018c3:	5b                   	pop    %ebx
  8018c4:	5e                   	pop    %esi
  8018c5:	5d                   	pop    %ebp
  8018c6:	c3                   	ret    

008018c7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8018c7:	55                   	push   %ebp
  8018c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	6a 00                	push   $0x0
  8018d0:	6a 00                	push   $0x0
  8018d2:	ff 75 08             	pushl  0x8(%ebp)
  8018d5:	6a 0a                	push   $0xa
  8018d7:	e8 01 ff ff ff       	call   8017dd <syscall>
  8018dc:	83 c4 18             	add    $0x18,%esp
}
  8018df:	c9                   	leave  
  8018e0:	c3                   	ret    

008018e1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8018e1:	55                   	push   %ebp
  8018e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 00                	push   $0x0
  8018ea:	ff 75 0c             	pushl  0xc(%ebp)
  8018ed:	ff 75 08             	pushl  0x8(%ebp)
  8018f0:	6a 0b                	push   $0xb
  8018f2:	e8 e6 fe ff ff       	call   8017dd <syscall>
  8018f7:	83 c4 18             	add    $0x18,%esp
}
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8018ff:	6a 00                	push   $0x0
  801901:	6a 00                	push   $0x0
  801903:	6a 00                	push   $0x0
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	6a 0c                	push   $0xc
  80190b:	e8 cd fe ff ff       	call   8017dd <syscall>
  801910:	83 c4 18             	add    $0x18,%esp
}
  801913:	c9                   	leave  
  801914:	c3                   	ret    

00801915 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801915:	55                   	push   %ebp
  801916:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801918:	6a 00                	push   $0x0
  80191a:	6a 00                	push   $0x0
  80191c:	6a 00                	push   $0x0
  80191e:	6a 00                	push   $0x0
  801920:	6a 00                	push   $0x0
  801922:	6a 0d                	push   $0xd
  801924:	e8 b4 fe ff ff       	call   8017dd <syscall>
  801929:	83 c4 18             	add    $0x18,%esp
}
  80192c:	c9                   	leave  
  80192d:	c3                   	ret    

0080192e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80192e:	55                   	push   %ebp
  80192f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801931:	6a 00                	push   $0x0
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	6a 00                	push   $0x0
  801939:	6a 00                	push   $0x0
  80193b:	6a 0e                	push   $0xe
  80193d:	e8 9b fe ff ff       	call   8017dd <syscall>
  801942:	83 c4 18             	add    $0x18,%esp
}
  801945:	c9                   	leave  
  801946:	c3                   	ret    

00801947 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801947:	55                   	push   %ebp
  801948:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80194a:	6a 00                	push   $0x0
  80194c:	6a 00                	push   $0x0
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	6a 0f                	push   $0xf
  801956:	e8 82 fe ff ff       	call   8017dd <syscall>
  80195b:	83 c4 18             	add    $0x18,%esp
}
  80195e:	c9                   	leave  
  80195f:	c3                   	ret    

00801960 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801960:	55                   	push   %ebp
  801961:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801963:	6a 00                	push   $0x0
  801965:	6a 00                	push   $0x0
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	ff 75 08             	pushl  0x8(%ebp)
  80196e:	6a 10                	push   $0x10
  801970:	e8 68 fe ff ff       	call   8017dd <syscall>
  801975:	83 c4 18             	add    $0x18,%esp
}
  801978:	c9                   	leave  
  801979:	c3                   	ret    

0080197a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80197a:	55                   	push   %ebp
  80197b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80197d:	6a 00                	push   $0x0
  80197f:	6a 00                	push   $0x0
  801981:	6a 00                	push   $0x0
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 11                	push   $0x11
  801989:	e8 4f fe ff ff       	call   8017dd <syscall>
  80198e:	83 c4 18             	add    $0x18,%esp
}
  801991:	90                   	nop
  801992:	c9                   	leave  
  801993:	c3                   	ret    

00801994 <sys_cputc>:

void
sys_cputc(const char c)
{
  801994:	55                   	push   %ebp
  801995:	89 e5                	mov    %esp,%ebp
  801997:	83 ec 04             	sub    $0x4,%esp
  80199a:	8b 45 08             	mov    0x8(%ebp),%eax
  80199d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8019a0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	50                   	push   %eax
  8019ad:	6a 01                	push   $0x1
  8019af:	e8 29 fe ff ff       	call   8017dd <syscall>
  8019b4:	83 c4 18             	add    $0x18,%esp
}
  8019b7:	90                   	nop
  8019b8:	c9                   	leave  
  8019b9:	c3                   	ret    

008019ba <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8019ba:	55                   	push   %ebp
  8019bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 14                	push   $0x14
  8019c9:	e8 0f fe ff ff       	call   8017dd <syscall>
  8019ce:	83 c4 18             	add    $0x18,%esp
}
  8019d1:	90                   	nop
  8019d2:	c9                   	leave  
  8019d3:	c3                   	ret    

008019d4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8019d4:	55                   	push   %ebp
  8019d5:	89 e5                	mov    %esp,%ebp
  8019d7:	83 ec 04             	sub    $0x4,%esp
  8019da:	8b 45 10             	mov    0x10(%ebp),%eax
  8019dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8019e0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019e3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8019e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ea:	6a 00                	push   $0x0
  8019ec:	51                   	push   %ecx
  8019ed:	52                   	push   %edx
  8019ee:	ff 75 0c             	pushl  0xc(%ebp)
  8019f1:	50                   	push   %eax
  8019f2:	6a 15                	push   $0x15
  8019f4:	e8 e4 fd ff ff       	call   8017dd <syscall>
  8019f9:	83 c4 18             	add    $0x18,%esp
}
  8019fc:	c9                   	leave  
  8019fd:	c3                   	ret    

008019fe <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8019fe:	55                   	push   %ebp
  8019ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801a01:	8b 55 10             	mov    0x10(%ebp),%edx
  801a04:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a07:	6a 00                	push   $0x0
  801a09:	6a 00                	push   $0x0
  801a0b:	52                   	push   %edx
  801a0c:	50                   	push   %eax
  801a0d:	ff 75 08             	pushl  0x8(%ebp)
  801a10:	6a 16                	push   $0x16
  801a12:	e8 c6 fd ff ff       	call   8017dd <syscall>
  801a17:	83 c4 18             	add    $0x18,%esp
}
  801a1a:	c9                   	leave  
  801a1b:	c3                   	ret    

00801a1c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801a1c:	55                   	push   %ebp
  801a1d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a1f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a22:	8b 45 08             	mov    0x8(%ebp),%eax
  801a25:	6a 00                	push   $0x0
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	52                   	push   %edx
  801a2c:	50                   	push   %eax
  801a2d:	6a 17                	push   $0x17
  801a2f:	e8 a9 fd ff ff       	call   8017dd <syscall>
  801a34:	83 c4 18             	add    $0x18,%esp
}
  801a37:	c9                   	leave  
  801a38:	c3                   	ret    

00801a39 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801a39:	55                   	push   %ebp
  801a3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801a3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	52                   	push   %edx
  801a49:	50                   	push   %eax
  801a4a:	6a 18                	push   $0x18
  801a4c:	e8 8c fd ff ff       	call   8017dd <syscall>
  801a51:	83 c4 18             	add    $0x18,%esp
}
  801a54:	c9                   	leave  
  801a55:	c3                   	ret    

00801a56 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801a59:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5c:	6a 00                	push   $0x0
  801a5e:	ff 75 14             	pushl  0x14(%ebp)
  801a61:	ff 75 10             	pushl  0x10(%ebp)
  801a64:	ff 75 0c             	pushl  0xc(%ebp)
  801a67:	50                   	push   %eax
  801a68:	6a 19                	push   $0x19
  801a6a:	e8 6e fd ff ff       	call   8017dd <syscall>
  801a6f:	83 c4 18             	add    $0x18,%esp
}
  801a72:	c9                   	leave  
  801a73:	c3                   	ret    

00801a74 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801a74:	55                   	push   %ebp
  801a75:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801a77:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	50                   	push   %eax
  801a83:	6a 1a                	push   $0x1a
  801a85:	e8 53 fd ff ff       	call   8017dd <syscall>
  801a8a:	83 c4 18             	add    $0x18,%esp
}
  801a8d:	90                   	nop
  801a8e:	c9                   	leave  
  801a8f:	c3                   	ret    

00801a90 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801a90:	55                   	push   %ebp
  801a91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801a93:	8b 45 08             	mov    0x8(%ebp),%eax
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	50                   	push   %eax
  801a9f:	6a 1b                	push   $0x1b
  801aa1:	e8 37 fd ff ff       	call   8017dd <syscall>
  801aa6:	83 c4 18             	add    $0x18,%esp
}
  801aa9:	c9                   	leave  
  801aaa:	c3                   	ret    

00801aab <sys_getenvid>:

int32 sys_getenvid(void)
{
  801aab:	55                   	push   %ebp
  801aac:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 00                	push   $0x0
  801ab2:	6a 00                	push   $0x0
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 05                	push   $0x5
  801aba:	e8 1e fd ff ff       	call   8017dd <syscall>
  801abf:	83 c4 18             	add    $0x18,%esp
}
  801ac2:	c9                   	leave  
  801ac3:	c3                   	ret    

00801ac4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801ac4:	55                   	push   %ebp
  801ac5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801ac7:	6a 00                	push   $0x0
  801ac9:	6a 00                	push   $0x0
  801acb:	6a 00                	push   $0x0
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 06                	push   $0x6
  801ad3:	e8 05 fd ff ff       	call   8017dd <syscall>
  801ad8:	83 c4 18             	add    $0x18,%esp
}
  801adb:	c9                   	leave  
  801adc:	c3                   	ret    

00801add <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801add:	55                   	push   %ebp
  801ade:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801ae0:	6a 00                	push   $0x0
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 07                	push   $0x7
  801aec:	e8 ec fc ff ff       	call   8017dd <syscall>
  801af1:	83 c4 18             	add    $0x18,%esp
}
  801af4:	c9                   	leave  
  801af5:	c3                   	ret    

00801af6 <sys_exit_env>:


void sys_exit_env(void)
{
  801af6:	55                   	push   %ebp
  801af7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801af9:	6a 00                	push   $0x0
  801afb:	6a 00                	push   $0x0
  801afd:	6a 00                	push   $0x0
  801aff:	6a 00                	push   $0x0
  801b01:	6a 00                	push   $0x0
  801b03:	6a 1c                	push   $0x1c
  801b05:	e8 d3 fc ff ff       	call   8017dd <syscall>
  801b0a:	83 c4 18             	add    $0x18,%esp
}
  801b0d:	90                   	nop
  801b0e:	c9                   	leave  
  801b0f:	c3                   	ret    

00801b10 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801b10:	55                   	push   %ebp
  801b11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801b13:	6a 00                	push   $0x0
  801b15:	6a 00                	push   $0x0
  801b17:	ff 75 10             	pushl  0x10(%ebp)
  801b1a:	ff 75 0c             	pushl  0xc(%ebp)
  801b1d:	ff 75 08             	pushl  0x8(%ebp)
  801b20:	6a 13                	push   $0x13
  801b22:	e8 b6 fc ff ff       	call   8017dd <syscall>
  801b27:	83 c4 18             	add    $0x18,%esp
	return ;
  801b2a:	90                   	nop
}
  801b2b:	c9                   	leave  
  801b2c:	c3                   	ret    

00801b2d <sys_rcr2>:
uint32 sys_rcr2()
{
  801b2d:	55                   	push   %ebp
  801b2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801b30:	6a 00                	push   $0x0
  801b32:	6a 00                	push   $0x0
  801b34:	6a 00                	push   $0x0
  801b36:	6a 00                	push   $0x0
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 1e                	push   $0x1e
  801b3c:	e8 9c fc ff ff       	call   8017dd <syscall>
  801b41:	83 c4 18             	add    $0x18,%esp
}
  801b44:	c9                   	leave  
  801b45:	c3                   	ret    

00801b46 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801b46:	55                   	push   %ebp
  801b47:	89 e5                	mov    %esp,%ebp
  801b49:	83 ec 04             	sub    $0x4,%esp
  801b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801b52:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801b56:	6a 00                	push   $0x0
  801b58:	6a 00                	push   $0x0
  801b5a:	6a 00                	push   $0x0
  801b5c:	6a 00                	push   $0x0
  801b5e:	50                   	push   %eax
  801b5f:	6a 1f                	push   $0x1f
  801b61:	e8 77 fc ff ff       	call   8017dd <syscall>
  801b66:	83 c4 18             	add    $0x18,%esp
	return ;
  801b69:	90                   	nop
}
  801b6a:	c9                   	leave  
  801b6b:	c3                   	ret    

00801b6c <rsttst>:
void rsttst()
{
  801b6c:	55                   	push   %ebp
  801b6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801b6f:	6a 00                	push   $0x0
  801b71:	6a 00                	push   $0x0
  801b73:	6a 00                	push   $0x0
  801b75:	6a 00                	push   $0x0
  801b77:	6a 00                	push   $0x0
  801b79:	6a 21                	push   $0x21
  801b7b:	e8 5d fc ff ff       	call   8017dd <syscall>
  801b80:	83 c4 18             	add    $0x18,%esp
	return ;
  801b83:	90                   	nop
}
  801b84:	c9                   	leave  
  801b85:	c3                   	ret    

00801b86 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801b86:	55                   	push   %ebp
  801b87:	89 e5                	mov    %esp,%ebp
  801b89:	83 ec 04             	sub    $0x4,%esp
  801b8c:	8b 45 14             	mov    0x14(%ebp),%eax
  801b8f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801b92:	8b 55 18             	mov    0x18(%ebp),%edx
  801b95:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801b99:	52                   	push   %edx
  801b9a:	50                   	push   %eax
  801b9b:	ff 75 10             	pushl  0x10(%ebp)
  801b9e:	ff 75 0c             	pushl  0xc(%ebp)
  801ba1:	ff 75 08             	pushl  0x8(%ebp)
  801ba4:	6a 20                	push   $0x20
  801ba6:	e8 32 fc ff ff       	call   8017dd <syscall>
  801bab:	83 c4 18             	add    $0x18,%esp
	return ;
  801bae:	90                   	nop
}
  801baf:	c9                   	leave  
  801bb0:	c3                   	ret    

00801bb1 <chktst>:
void chktst(uint32 n)
{
  801bb1:	55                   	push   %ebp
  801bb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801bb4:	6a 00                	push   $0x0
  801bb6:	6a 00                	push   $0x0
  801bb8:	6a 00                	push   $0x0
  801bba:	6a 00                	push   $0x0
  801bbc:	ff 75 08             	pushl  0x8(%ebp)
  801bbf:	6a 22                	push   $0x22
  801bc1:	e8 17 fc ff ff       	call   8017dd <syscall>
  801bc6:	83 c4 18             	add    $0x18,%esp
	return ;
  801bc9:	90                   	nop
}
  801bca:	c9                   	leave  
  801bcb:	c3                   	ret    

00801bcc <inctst>:

void inctst()
{
  801bcc:	55                   	push   %ebp
  801bcd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 00                	push   $0x0
  801bd5:	6a 00                	push   $0x0
  801bd7:	6a 00                	push   $0x0
  801bd9:	6a 23                	push   $0x23
  801bdb:	e8 fd fb ff ff       	call   8017dd <syscall>
  801be0:	83 c4 18             	add    $0x18,%esp
	return ;
  801be3:	90                   	nop
}
  801be4:	c9                   	leave  
  801be5:	c3                   	ret    

00801be6 <gettst>:
uint32 gettst()
{
  801be6:	55                   	push   %ebp
  801be7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801be9:	6a 00                	push   $0x0
  801beb:	6a 00                	push   $0x0
  801bed:	6a 00                	push   $0x0
  801bef:	6a 00                	push   $0x0
  801bf1:	6a 00                	push   $0x0
  801bf3:	6a 24                	push   $0x24
  801bf5:	e8 e3 fb ff ff       	call   8017dd <syscall>
  801bfa:	83 c4 18             	add    $0x18,%esp
}
  801bfd:	c9                   	leave  
  801bfe:	c3                   	ret    

00801bff <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801bff:	55                   	push   %ebp
  801c00:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801c02:	6a 00                	push   $0x0
  801c04:	6a 00                	push   $0x0
  801c06:	6a 00                	push   $0x0
  801c08:	6a 00                	push   $0x0
  801c0a:	6a 00                	push   $0x0
  801c0c:	6a 25                	push   $0x25
  801c0e:	e8 ca fb ff ff       	call   8017dd <syscall>
  801c13:	83 c4 18             	add    $0x18,%esp
  801c16:	a3 b8 90 98 00       	mov    %eax,0x9890b8
	return uheapPlaceStrategy ;
  801c1b:	a1 b8 90 98 00       	mov    0x9890b8,%eax
}
  801c20:	c9                   	leave  
  801c21:	c3                   	ret    

00801c22 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801c22:	55                   	push   %ebp
  801c23:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801c25:	8b 45 08             	mov    0x8(%ebp),%eax
  801c28:	a3 b8 90 98 00       	mov    %eax,0x9890b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801c2d:	6a 00                	push   $0x0
  801c2f:	6a 00                	push   $0x0
  801c31:	6a 00                	push   $0x0
  801c33:	6a 00                	push   $0x0
  801c35:	ff 75 08             	pushl  0x8(%ebp)
  801c38:	6a 26                	push   $0x26
  801c3a:	e8 9e fb ff ff       	call   8017dd <syscall>
  801c3f:	83 c4 18             	add    $0x18,%esp
	return ;
  801c42:	90                   	nop
}
  801c43:	c9                   	leave  
  801c44:	c3                   	ret    

00801c45 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801c45:	55                   	push   %ebp
  801c46:	89 e5                	mov    %esp,%ebp
  801c48:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801c49:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c4c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c52:	8b 45 08             	mov    0x8(%ebp),%eax
  801c55:	6a 00                	push   $0x0
  801c57:	53                   	push   %ebx
  801c58:	51                   	push   %ecx
  801c59:	52                   	push   %edx
  801c5a:	50                   	push   %eax
  801c5b:	6a 27                	push   $0x27
  801c5d:	e8 7b fb ff ff       	call   8017dd <syscall>
  801c62:	83 c4 18             	add    $0x18,%esp
}
  801c65:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801c68:	c9                   	leave  
  801c69:	c3                   	ret    

00801c6a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801c6a:	55                   	push   %ebp
  801c6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801c6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c70:	8b 45 08             	mov    0x8(%ebp),%eax
  801c73:	6a 00                	push   $0x0
  801c75:	6a 00                	push   $0x0
  801c77:	6a 00                	push   $0x0
  801c79:	52                   	push   %edx
  801c7a:	50                   	push   %eax
  801c7b:	6a 28                	push   $0x28
  801c7d:	e8 5b fb ff ff       	call   8017dd <syscall>
  801c82:	83 c4 18             	add    $0x18,%esp
}
  801c85:	c9                   	leave  
  801c86:	c3                   	ret    

00801c87 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801c87:	55                   	push   %ebp
  801c88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801c8a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c90:	8b 45 08             	mov    0x8(%ebp),%eax
  801c93:	6a 00                	push   $0x0
  801c95:	51                   	push   %ecx
  801c96:	ff 75 10             	pushl  0x10(%ebp)
  801c99:	52                   	push   %edx
  801c9a:	50                   	push   %eax
  801c9b:	6a 29                	push   $0x29
  801c9d:	e8 3b fb ff ff       	call   8017dd <syscall>
  801ca2:	83 c4 18             	add    $0x18,%esp
}
  801ca5:	c9                   	leave  
  801ca6:	c3                   	ret    

00801ca7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ca7:	55                   	push   %ebp
  801ca8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801caa:	6a 00                	push   $0x0
  801cac:	6a 00                	push   $0x0
  801cae:	ff 75 10             	pushl  0x10(%ebp)
  801cb1:	ff 75 0c             	pushl  0xc(%ebp)
  801cb4:	ff 75 08             	pushl  0x8(%ebp)
  801cb7:	6a 12                	push   $0x12
  801cb9:	e8 1f fb ff ff       	call   8017dd <syscall>
  801cbe:	83 c4 18             	add    $0x18,%esp
	return ;
  801cc1:	90                   	nop
}
  801cc2:	c9                   	leave  
  801cc3:	c3                   	ret    

00801cc4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801cc4:	55                   	push   %ebp
  801cc5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801cc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cca:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccd:	6a 00                	push   $0x0
  801ccf:	6a 00                	push   $0x0
  801cd1:	6a 00                	push   $0x0
  801cd3:	52                   	push   %edx
  801cd4:	50                   	push   %eax
  801cd5:	6a 2a                	push   $0x2a
  801cd7:	e8 01 fb ff ff       	call   8017dd <syscall>
  801cdc:	83 c4 18             	add    $0x18,%esp
	return;
  801cdf:	90                   	nop
}
  801ce0:	c9                   	leave  
  801ce1:	c3                   	ret    

00801ce2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ce2:	55                   	push   %ebp
  801ce3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801ce5:	6a 00                	push   $0x0
  801ce7:	6a 00                	push   $0x0
  801ce9:	6a 00                	push   $0x0
  801ceb:	6a 00                	push   $0x0
  801ced:	6a 00                	push   $0x0
  801cef:	6a 2b                	push   $0x2b
  801cf1:	e8 e7 fa ff ff       	call   8017dd <syscall>
  801cf6:	83 c4 18             	add    $0x18,%esp
}
  801cf9:	c9                   	leave  
  801cfa:	c3                   	ret    

00801cfb <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801cfb:	55                   	push   %ebp
  801cfc:	89 e5                	mov    %esp,%ebp
  801cfe:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801d01:	83 ec 04             	sub    $0x4,%esp
  801d04:	68 48 29 80 00       	push   $0x802948
  801d09:	68 0a 01 00 00       	push   $0x10a
  801d0e:	68 58 29 80 00       	push   $0x802958
  801d13:	e8 12 e9 ff ff       	call   80062a <_panic>

00801d18 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801d18:	55                   	push   %ebp
  801d19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 00                	push   $0x0
  801d1f:	6a 00                	push   $0x0
  801d21:	ff 75 0c             	pushl  0xc(%ebp)
  801d24:	ff 75 08             	pushl  0x8(%ebp)
  801d27:	6a 33                	push   $0x33
  801d29:	e8 af fa ff ff       	call   8017dd <syscall>
  801d2e:	83 c4 18             	add    $0x18,%esp
	return;
  801d31:	90                   	nop
}
  801d32:	c9                   	leave  
  801d33:	c3                   	ret    

00801d34 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801d34:	55                   	push   %ebp
  801d35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801d37:	6a 00                	push   $0x0
  801d39:	6a 00                	push   $0x0
  801d3b:	6a 00                	push   $0x0
  801d3d:	ff 75 0c             	pushl  0xc(%ebp)
  801d40:	ff 75 08             	pushl  0x8(%ebp)
  801d43:	6a 34                	push   $0x34
  801d45:	e8 93 fa ff ff       	call   8017dd <syscall>
  801d4a:	83 c4 18             	add    $0x18,%esp
	return ;
  801d4d:	90                   	nop
}
  801d4e:	c9                   	leave  
  801d4f:	c3                   	ret    

00801d50 <__udivdi3>:
  801d50:	55                   	push   %ebp
  801d51:	57                   	push   %edi
  801d52:	56                   	push   %esi
  801d53:	53                   	push   %ebx
  801d54:	83 ec 1c             	sub    $0x1c,%esp
  801d57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d67:	89 ca                	mov    %ecx,%edx
  801d69:	89 f8                	mov    %edi,%eax
  801d6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d6f:	85 f6                	test   %esi,%esi
  801d71:	75 2d                	jne    801da0 <__udivdi3+0x50>
  801d73:	39 cf                	cmp    %ecx,%edi
  801d75:	77 65                	ja     801ddc <__udivdi3+0x8c>
  801d77:	89 fd                	mov    %edi,%ebp
  801d79:	85 ff                	test   %edi,%edi
  801d7b:	75 0b                	jne    801d88 <__udivdi3+0x38>
  801d7d:	b8 01 00 00 00       	mov    $0x1,%eax
  801d82:	31 d2                	xor    %edx,%edx
  801d84:	f7 f7                	div    %edi
  801d86:	89 c5                	mov    %eax,%ebp
  801d88:	31 d2                	xor    %edx,%edx
  801d8a:	89 c8                	mov    %ecx,%eax
  801d8c:	f7 f5                	div    %ebp
  801d8e:	89 c1                	mov    %eax,%ecx
  801d90:	89 d8                	mov    %ebx,%eax
  801d92:	f7 f5                	div    %ebp
  801d94:	89 cf                	mov    %ecx,%edi
  801d96:	89 fa                	mov    %edi,%edx
  801d98:	83 c4 1c             	add    $0x1c,%esp
  801d9b:	5b                   	pop    %ebx
  801d9c:	5e                   	pop    %esi
  801d9d:	5f                   	pop    %edi
  801d9e:	5d                   	pop    %ebp
  801d9f:	c3                   	ret    
  801da0:	39 ce                	cmp    %ecx,%esi
  801da2:	77 28                	ja     801dcc <__udivdi3+0x7c>
  801da4:	0f bd fe             	bsr    %esi,%edi
  801da7:	83 f7 1f             	xor    $0x1f,%edi
  801daa:	75 40                	jne    801dec <__udivdi3+0x9c>
  801dac:	39 ce                	cmp    %ecx,%esi
  801dae:	72 0a                	jb     801dba <__udivdi3+0x6a>
  801db0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801db4:	0f 87 9e 00 00 00    	ja     801e58 <__udivdi3+0x108>
  801dba:	b8 01 00 00 00       	mov    $0x1,%eax
  801dbf:	89 fa                	mov    %edi,%edx
  801dc1:	83 c4 1c             	add    $0x1c,%esp
  801dc4:	5b                   	pop    %ebx
  801dc5:	5e                   	pop    %esi
  801dc6:	5f                   	pop    %edi
  801dc7:	5d                   	pop    %ebp
  801dc8:	c3                   	ret    
  801dc9:	8d 76 00             	lea    0x0(%esi),%esi
  801dcc:	31 ff                	xor    %edi,%edi
  801dce:	31 c0                	xor    %eax,%eax
  801dd0:	89 fa                	mov    %edi,%edx
  801dd2:	83 c4 1c             	add    $0x1c,%esp
  801dd5:	5b                   	pop    %ebx
  801dd6:	5e                   	pop    %esi
  801dd7:	5f                   	pop    %edi
  801dd8:	5d                   	pop    %ebp
  801dd9:	c3                   	ret    
  801dda:	66 90                	xchg   %ax,%ax
  801ddc:	89 d8                	mov    %ebx,%eax
  801dde:	f7 f7                	div    %edi
  801de0:	31 ff                	xor    %edi,%edi
  801de2:	89 fa                	mov    %edi,%edx
  801de4:	83 c4 1c             	add    $0x1c,%esp
  801de7:	5b                   	pop    %ebx
  801de8:	5e                   	pop    %esi
  801de9:	5f                   	pop    %edi
  801dea:	5d                   	pop    %ebp
  801deb:	c3                   	ret    
  801dec:	bd 20 00 00 00       	mov    $0x20,%ebp
  801df1:	89 eb                	mov    %ebp,%ebx
  801df3:	29 fb                	sub    %edi,%ebx
  801df5:	89 f9                	mov    %edi,%ecx
  801df7:	d3 e6                	shl    %cl,%esi
  801df9:	89 c5                	mov    %eax,%ebp
  801dfb:	88 d9                	mov    %bl,%cl
  801dfd:	d3 ed                	shr    %cl,%ebp
  801dff:	89 e9                	mov    %ebp,%ecx
  801e01:	09 f1                	or     %esi,%ecx
  801e03:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801e07:	89 f9                	mov    %edi,%ecx
  801e09:	d3 e0                	shl    %cl,%eax
  801e0b:	89 c5                	mov    %eax,%ebp
  801e0d:	89 d6                	mov    %edx,%esi
  801e0f:	88 d9                	mov    %bl,%cl
  801e11:	d3 ee                	shr    %cl,%esi
  801e13:	89 f9                	mov    %edi,%ecx
  801e15:	d3 e2                	shl    %cl,%edx
  801e17:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e1b:	88 d9                	mov    %bl,%cl
  801e1d:	d3 e8                	shr    %cl,%eax
  801e1f:	09 c2                	or     %eax,%edx
  801e21:	89 d0                	mov    %edx,%eax
  801e23:	89 f2                	mov    %esi,%edx
  801e25:	f7 74 24 0c          	divl   0xc(%esp)
  801e29:	89 d6                	mov    %edx,%esi
  801e2b:	89 c3                	mov    %eax,%ebx
  801e2d:	f7 e5                	mul    %ebp
  801e2f:	39 d6                	cmp    %edx,%esi
  801e31:	72 19                	jb     801e4c <__udivdi3+0xfc>
  801e33:	74 0b                	je     801e40 <__udivdi3+0xf0>
  801e35:	89 d8                	mov    %ebx,%eax
  801e37:	31 ff                	xor    %edi,%edi
  801e39:	e9 58 ff ff ff       	jmp    801d96 <__udivdi3+0x46>
  801e3e:	66 90                	xchg   %ax,%ax
  801e40:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e44:	89 f9                	mov    %edi,%ecx
  801e46:	d3 e2                	shl    %cl,%edx
  801e48:	39 c2                	cmp    %eax,%edx
  801e4a:	73 e9                	jae    801e35 <__udivdi3+0xe5>
  801e4c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e4f:	31 ff                	xor    %edi,%edi
  801e51:	e9 40 ff ff ff       	jmp    801d96 <__udivdi3+0x46>
  801e56:	66 90                	xchg   %ax,%ax
  801e58:	31 c0                	xor    %eax,%eax
  801e5a:	e9 37 ff ff ff       	jmp    801d96 <__udivdi3+0x46>
  801e5f:	90                   	nop

00801e60 <__umoddi3>:
  801e60:	55                   	push   %ebp
  801e61:	57                   	push   %edi
  801e62:	56                   	push   %esi
  801e63:	53                   	push   %ebx
  801e64:	83 ec 1c             	sub    $0x1c,%esp
  801e67:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e6b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e6f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e73:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e77:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e7b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e7f:	89 f3                	mov    %esi,%ebx
  801e81:	89 fa                	mov    %edi,%edx
  801e83:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e87:	89 34 24             	mov    %esi,(%esp)
  801e8a:	85 c0                	test   %eax,%eax
  801e8c:	75 1a                	jne    801ea8 <__umoddi3+0x48>
  801e8e:	39 f7                	cmp    %esi,%edi
  801e90:	0f 86 a2 00 00 00    	jbe    801f38 <__umoddi3+0xd8>
  801e96:	89 c8                	mov    %ecx,%eax
  801e98:	89 f2                	mov    %esi,%edx
  801e9a:	f7 f7                	div    %edi
  801e9c:	89 d0                	mov    %edx,%eax
  801e9e:	31 d2                	xor    %edx,%edx
  801ea0:	83 c4 1c             	add    $0x1c,%esp
  801ea3:	5b                   	pop    %ebx
  801ea4:	5e                   	pop    %esi
  801ea5:	5f                   	pop    %edi
  801ea6:	5d                   	pop    %ebp
  801ea7:	c3                   	ret    
  801ea8:	39 f0                	cmp    %esi,%eax
  801eaa:	0f 87 ac 00 00 00    	ja     801f5c <__umoddi3+0xfc>
  801eb0:	0f bd e8             	bsr    %eax,%ebp
  801eb3:	83 f5 1f             	xor    $0x1f,%ebp
  801eb6:	0f 84 ac 00 00 00    	je     801f68 <__umoddi3+0x108>
  801ebc:	bf 20 00 00 00       	mov    $0x20,%edi
  801ec1:	29 ef                	sub    %ebp,%edi
  801ec3:	89 fe                	mov    %edi,%esi
  801ec5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ec9:	89 e9                	mov    %ebp,%ecx
  801ecb:	d3 e0                	shl    %cl,%eax
  801ecd:	89 d7                	mov    %edx,%edi
  801ecf:	89 f1                	mov    %esi,%ecx
  801ed1:	d3 ef                	shr    %cl,%edi
  801ed3:	09 c7                	or     %eax,%edi
  801ed5:	89 e9                	mov    %ebp,%ecx
  801ed7:	d3 e2                	shl    %cl,%edx
  801ed9:	89 14 24             	mov    %edx,(%esp)
  801edc:	89 d8                	mov    %ebx,%eax
  801ede:	d3 e0                	shl    %cl,%eax
  801ee0:	89 c2                	mov    %eax,%edx
  801ee2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ee6:	d3 e0                	shl    %cl,%eax
  801ee8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801eec:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ef0:	89 f1                	mov    %esi,%ecx
  801ef2:	d3 e8                	shr    %cl,%eax
  801ef4:	09 d0                	or     %edx,%eax
  801ef6:	d3 eb                	shr    %cl,%ebx
  801ef8:	89 da                	mov    %ebx,%edx
  801efa:	f7 f7                	div    %edi
  801efc:	89 d3                	mov    %edx,%ebx
  801efe:	f7 24 24             	mull   (%esp)
  801f01:	89 c6                	mov    %eax,%esi
  801f03:	89 d1                	mov    %edx,%ecx
  801f05:	39 d3                	cmp    %edx,%ebx
  801f07:	0f 82 87 00 00 00    	jb     801f94 <__umoddi3+0x134>
  801f0d:	0f 84 91 00 00 00    	je     801fa4 <__umoddi3+0x144>
  801f13:	8b 54 24 04          	mov    0x4(%esp),%edx
  801f17:	29 f2                	sub    %esi,%edx
  801f19:	19 cb                	sbb    %ecx,%ebx
  801f1b:	89 d8                	mov    %ebx,%eax
  801f1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801f21:	d3 e0                	shl    %cl,%eax
  801f23:	89 e9                	mov    %ebp,%ecx
  801f25:	d3 ea                	shr    %cl,%edx
  801f27:	09 d0                	or     %edx,%eax
  801f29:	89 e9                	mov    %ebp,%ecx
  801f2b:	d3 eb                	shr    %cl,%ebx
  801f2d:	89 da                	mov    %ebx,%edx
  801f2f:	83 c4 1c             	add    $0x1c,%esp
  801f32:	5b                   	pop    %ebx
  801f33:	5e                   	pop    %esi
  801f34:	5f                   	pop    %edi
  801f35:	5d                   	pop    %ebp
  801f36:	c3                   	ret    
  801f37:	90                   	nop
  801f38:	89 fd                	mov    %edi,%ebp
  801f3a:	85 ff                	test   %edi,%edi
  801f3c:	75 0b                	jne    801f49 <__umoddi3+0xe9>
  801f3e:	b8 01 00 00 00       	mov    $0x1,%eax
  801f43:	31 d2                	xor    %edx,%edx
  801f45:	f7 f7                	div    %edi
  801f47:	89 c5                	mov    %eax,%ebp
  801f49:	89 f0                	mov    %esi,%eax
  801f4b:	31 d2                	xor    %edx,%edx
  801f4d:	f7 f5                	div    %ebp
  801f4f:	89 c8                	mov    %ecx,%eax
  801f51:	f7 f5                	div    %ebp
  801f53:	89 d0                	mov    %edx,%eax
  801f55:	e9 44 ff ff ff       	jmp    801e9e <__umoddi3+0x3e>
  801f5a:	66 90                	xchg   %ax,%ax
  801f5c:	89 c8                	mov    %ecx,%eax
  801f5e:	89 f2                	mov    %esi,%edx
  801f60:	83 c4 1c             	add    $0x1c,%esp
  801f63:	5b                   	pop    %ebx
  801f64:	5e                   	pop    %esi
  801f65:	5f                   	pop    %edi
  801f66:	5d                   	pop    %ebp
  801f67:	c3                   	ret    
  801f68:	3b 04 24             	cmp    (%esp),%eax
  801f6b:	72 06                	jb     801f73 <__umoddi3+0x113>
  801f6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f71:	77 0f                	ja     801f82 <__umoddi3+0x122>
  801f73:	89 f2                	mov    %esi,%edx
  801f75:	29 f9                	sub    %edi,%ecx
  801f77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f7b:	89 14 24             	mov    %edx,(%esp)
  801f7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f82:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f86:	8b 14 24             	mov    (%esp),%edx
  801f89:	83 c4 1c             	add    $0x1c,%esp
  801f8c:	5b                   	pop    %ebx
  801f8d:	5e                   	pop    %esi
  801f8e:	5f                   	pop    %edi
  801f8f:	5d                   	pop    %ebp
  801f90:	c3                   	ret    
  801f91:	8d 76 00             	lea    0x0(%esi),%esi
  801f94:	2b 04 24             	sub    (%esp),%eax
  801f97:	19 fa                	sbb    %edi,%edx
  801f99:	89 d1                	mov    %edx,%ecx
  801f9b:	89 c6                	mov    %eax,%esi
  801f9d:	e9 71 ff ff ff       	jmp    801f13 <__umoddi3+0xb3>
  801fa2:	66 90                	xchg   %ax,%ax
  801fa4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801fa8:	72 ea                	jb     801f94 <__umoddi3+0x134>
  801faa:	89 d9                	mov    %ebx,%ecx
  801fac:	e9 62 ff ff ff       	jmp    801f13 <__umoddi3+0xb3>
