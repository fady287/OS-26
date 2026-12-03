
obj/user/tst_custom_fit_1:     file format elf32-i386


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
  800031:	e8 f8 1f 00 00       	call   80202e <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <inRange>:

bool allocSpaceInBlockAlloc(int index, uint32 size, uint32 level, uint32 expectedVA);
int initial_block_allocations();

int inRange(int val, int min, int max)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
	return (val >= min && val <= max) ? 1 : 0;
  80003b:	8b 45 08             	mov    0x8(%ebp),%eax
  80003e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800041:	7c 0f                	jl     800052 <inRange+0x1a>
  800043:	8b 45 08             	mov    0x8(%ebp),%eax
  800046:	3b 45 10             	cmp    0x10(%ebp),%eax
  800049:	7f 07                	jg     800052 <inRange+0x1a>
  80004b:	b8 01 00 00 00       	mov    $0x1,%eax
  800050:	eb 05                	jmp    800057 <inRange+0x1f>
  800052:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800057:	5d                   	pop    %ebp
  800058:	c3                   	ret    

00800059 <allocSpaceInPageAlloc>:

bool allocSpaceInPageAlloc(int index, uint32 size, bool writeData, uint32 expectedNumOfTables)
{
  800059:	55                   	push   %ebp
  80005a:	89 e5                	mov    %esp,%ebp
  80005c:	53                   	push   %ebx
  80005d:	83 ec 34             	sub    $0x34,%esp
	int correct = 1;
  800060:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int freeFrames = (int)sys_calculate_free_frames() ;
  800067:	e8 cd 3c 00 00       	call   803d39 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 10 3d 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  800074:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char *byteArr;

	//Allocate the required size
	requestedSizes[index] = size ;
  800077:	8b 45 08             	mov    0x8(%ebp),%eax
  80007a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80007d:	89 14 85 60 71 80 00 	mov    %edx,0x807160(,%eax,4)
	uint32 expectedNumOfFrames = ROUNDUP(requestedSizes[index], PAGE_SIZE) / PAGE_SIZE ;
  800084:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80008b:	8b 45 08             	mov    0x8(%ebp),%eax
  80008e:	8b 14 85 60 71 80 00 	mov    0x807160(,%eax,4),%edx
  800095:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800098:	01 d0                	add    %edx,%eax
  80009a:	48                   	dec    %eax
  80009b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80009e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8000a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8000a6:	f7 75 e4             	divl   -0x1c(%ebp)
  8000a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8000ac:	29 d0                	sub    %edx,%eax
  8000ae:	c1 e8 0c             	shr    $0xc,%eax
  8000b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	{
		ptr_allocations[index] = malloc(requestedSizes[index]);
  8000b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8000b7:	8b 04 85 60 71 80 00 	mov    0x807160(,%eax,4),%eax
  8000be:	83 ec 0c             	sub    $0xc,%esp
  8000c1:	50                   	push   %eax
  8000c2:	e8 87 35 00 00       	call   80364e <malloc>
  8000c7:	83 c4 10             	add    $0x10,%esp
  8000ca:	89 c2                	mov    %eax,%edx
  8000cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cf:	89 14 85 20 70 80 00 	mov    %edx,0x807020(,%eax,4)
	}

	//Check allocation in RAM & Page File
	expectedNumOfFrames = expectedNumOfTables ;
  8000d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8000d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 actualNumOfFrames = freeFrames - sys_calculate_free_frames();
  8000dc:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8000df:	e8 55 3c 00 00       	call   803d39 <sys_calculate_free_frames>
  8000e4:	29 c3                	sub    %eax,%ebx
  8000e6:	89 d8                	mov    %ebx,%eax
  8000e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*Block Alloc: max of 1 page & 1 table*/))
  8000eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000ee:	83 c0 02             	add    $0x2,%eax
  8000f1:	89 c1                	mov    %eax,%ecx
  8000f3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8000f6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8000f9:	83 ec 04             	sub    $0x4,%esp
  8000fc:	51                   	push   %ecx
  8000fd:	52                   	push   %edx
  8000fe:	50                   	push   %eax
  8000ff:	e8 34 ff ff ff       	call   800038 <inRange>
  800104:	83 c4 10             	add    $0x10,%esp
  800107:	85 c0                	test   %eax,%eax
  800109:	75 29                	jne    800134 <allocSpaceInPageAlloc+0xdb>
	{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong allocation in alloc#%d: unexpected number of pages that are allocated in memory! Expected = [%d, %d], Actual = %d\n", index, expectedNumOfFrames, expectedNumOfFrames+2, actualNumOfFrames);}
  80010b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800115:	83 c0 02             	add    $0x2,%eax
  800118:	83 ec 08             	sub    $0x8,%esp
  80011b:	ff 75 dc             	pushl  -0x24(%ebp)
  80011e:	50                   	push   %eax
  80011f:	ff 75 f0             	pushl  -0x10(%ebp)
  800122:	ff 75 08             	pushl  0x8(%ebp)
  800125:	68 a0 4b 80 00       	push   $0x804ba0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 58 24 00 00       	call   802589 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 4b 3c 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 1c 4c 80 00       	push   $0x804c1c
  800150:	6a 0c                	push   $0xc
  800152:	e8 32 24 00 00       	call   802589 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp

	lastIndices[index] = (size)/sizeof(char) - 1;
  80015a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015d:	48                   	dec    %eax
  80015e:	89 c2                	mov    %eax,%edx
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	89 14 85 c0 70 80 00 	mov    %edx,0x8070c0(,%eax,4)
	if (writeData)
  80016a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80016e:	0f 84 25 01 00 00    	je     800299 <allocSpaceInPageAlloc+0x240>
	{
		//Write in first & last pages
		freeFrames = sys_calculate_free_frames() ;
  800174:	e8 c0 3b 00 00       	call   803d39 <sys_calculate_free_frames>
  800179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		byteArr = (char *) ptr_allocations[index];
  80017c:	8b 45 08             	mov    0x8(%ebp),%eax
  80017f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800186:	89 45 d8             	mov    %eax,-0x28(%ebp)
		byteArr[0] = maxByte ;
  800189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018c:	c6 00 7f             	movb   $0x7f,(%eax)
		byteArr[lastIndices[index]] = maxByte ;
  80018f:	8b 45 08             	mov    0x8(%ebp),%eax
  800192:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  800199:	89 c2                	mov    %eax,%edx
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	01 d0                	add    %edx,%eax
  8001a0:	c6 00 7f             	movb   $0x7f,(%eax)

		//Check allocation in RAM & Page File
		expectedNumOfFrames = 1; /*table already created in malloc due to marking the allocated pages*/ ;
  8001a3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		if(size > PAGE_SIZE)
  8001aa:	81 7d 0c 00 10 00 00 	cmpl   $0x1000,0xc(%ebp)
  8001b1:	76 03                	jbe    8001b6 <allocSpaceInPageAlloc+0x15d>
			expectedNumOfFrames++ ;
  8001b3:	ff 45 f0             	incl   -0x10(%ebp)

		actualNumOfFrames = (freeFrames - sys_calculate_free_frames()) ;
  8001b6:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8001b9:	e8 7b 3b 00 00       	call   803d39 <sys_calculate_free_frames>
  8001be:	29 c3                	sub    %eax,%ebx
  8001c0:	89 d8                	mov    %ebx,%eax
  8001c2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*Block Alloc: max of 1 page & 1 table*/))
  8001c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001c8:	83 c0 02             	add    $0x2,%eax
  8001cb:	89 c1                	mov    %eax,%ecx
  8001cd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8001d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001d3:	83 ec 04             	sub    $0x4,%esp
  8001d6:	51                   	push   %ecx
  8001d7:	52                   	push   %edx
  8001d8:	50                   	push   %eax
  8001d9:	e8 5a fe ff ff       	call   800038 <inRange>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	85 c0                	test   %eax,%eax
  8001e3:	75 22                	jne    800207 <allocSpaceInPageAlloc+0x1ae>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong fault handler in alloc#%d: pages are not loaded successfully into memory/WS. Expected diff in frames at least = %d, actual = %d\n", index, expectedNumOfFrames, actualNumOfFrames);}
  8001e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8001ec:	83 ec 0c             	sub    $0xc,%esp
  8001ef:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 08             	pushl  0x8(%ebp)
  8001f8:	68 94 4c 80 00       	push   $0x804c94
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 85 23 00 00       	call   802589 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 78 3b 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 20 4d 80 00       	push   $0x804d20
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 58 23 00 00       	call   802589 <cprintf_colored>
  800231:	83 c4 10             	add    $0x10,%esp

		//Check WS
		uint32 expectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80023a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80023d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800242:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800245:	8b 45 08             	mov    0x8(%ebp),%eax
  800248:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  80024f:	89 c2                	mov    %eax,%edx
  800251:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800254:	01 d0                	add    %edx,%eax
  800256:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800259:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80025c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800261:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if (sys_check_WS_list(expectedVAs, expectedNumOfFrames, 0, 2) != 1)
  800264:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800267:	6a 02                	push   $0x2
  800269:	6a 00                	push   $0x0
  80026b:	50                   	push   %eax
  80026c:	8d 45 c8             	lea    -0x38(%ebp),%eax
  80026f:	50                   	push   %eax
  800270:	e8 4f 3e 00 00       	call   8040c4 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 98 4d 80 00       	push   $0x804d98
  80028f:	6a 0c                	push   $0xc
  800291:	e8 f3 22 00 00       	call   802589 <cprintf_colored>
  800296:	83 c4 10             	add    $0x10,%esp
	}
	return correct;
  800299:	8b 45 f4             	mov    -0xc(%ebp),%eax

}
  80029c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80029f:	c9                   	leave  
  8002a0:	c3                   	ret    

008002a1 <freeSpaceInPageAlloc>:

bool freeSpaceInPageAlloc(int index, bool isDataWritten)
{
  8002a1:	55                   	push   %ebp
  8002a2:	89 e5                	mov    %esp,%ebp
  8002a4:	83 ec 38             	sub    $0x38,%esp
	int correct = 1;
  8002a7:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int freeFrames = (int)sys_calculate_free_frames() ;
  8002ae:	e8 86 3a 00 00       	call   803d39 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 c9 3a 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 c3 35 00 00       	call   803894 <free>
  8002d1:	83 c4 10             	add    $0x10,%esp
	}

	uint32 expectedNumOfFrames = 0;
  8002d4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	if (isDataWritten)
  8002db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8002df:	74 1b                	je     8002fc <freeSpaceInPageAlloc+0x5b>
	{
		expectedNumOfFrames = 1;
  8002e1:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		if(requestedSizes[index] > PAGE_SIZE)
  8002e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8002eb:	8b 04 85 60 71 80 00 	mov    0x807160(,%eax,4),%eax
  8002f2:	3d 00 10 00 00       	cmp    $0x1000,%eax
  8002f7:	76 03                	jbe    8002fc <freeSpaceInPageAlloc+0x5b>
			expectedNumOfFrames++ ;
  8002f9:	ff 45 f0             	incl   -0x10(%ebp)
	}
	//Check allocation in RAM & Page File
	if ((usedDiskPages - sys_pf_calculate_allocated_pages()) != 0)
  8002fc:	e8 83 3a 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 d0 4d 80 00       	push   $0x804dd0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 6a 22 00 00       	call   802589 <cprintf_colored>
  80031f:	83 c4 10             	add    $0x10,%esp

//	int actualNumOfFrames = (sys_calculate_free_frames() - freeFrames) ;
//	if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*max of: 1 page for KERN Block Alloc (WSelement) + 1 page for USER block alloc (private DS) */))
//	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: WS pages in memory are not freed correctly. Actual: %d, Expected: [%d, %d]\n", index, actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames+2);}

	if (isDataWritten)
  800322:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800326:	0f 84 d5 00 00 00    	je     800401 <freeSpaceInPageAlloc+0x160>
	{
		char* byteArr = (char *) ptr_allocations[index];
  80032c:	8b 45 08             	mov    0x8(%ebp),%eax
  80032f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800336:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80033c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80033f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800347:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80034a:	8b 45 08             	mov    0x8(%ebp),%eax
  80034d:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  800354:	89 c2                	mov    %eax,%edx
  800356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800359:	01 d0                	add    %edx,%eax
  80035b:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80035e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800361:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800366:	89 45 cc             	mov    %eax,-0x34(%ebp)
		//Check Permeissions
		for (int i = 0; i < 2; ++i)
  800369:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800370:	eb 54                	jmp    8003c6 <freeSpaceInPageAlloc+0x125>
		{
			uint32 va = notExpectedVAs[i];
  800372:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800375:	8b 44 85 c8          	mov    -0x38(%ebp,%eax,4),%eax
  800379:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			uint32 perm = vpt[VPN(va)] & 0xFFF;
  80037c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80037f:	c1 e8 0c             	shr    $0xc,%eax
  800382:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800389:	25 ff 0f 00 00       	and    $0xfff,%eax
  80038e:	89 45 d0             	mov    %eax,-0x30(%ebp)
			if ((perm & PERM_PRESENT) || (perm & PERM_UHPAGE))
  800391:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800394:	83 e0 01             	and    $0x1,%eax
  800397:	85 c0                	test   %eax,%eax
  800399:	75 0c                	jne    8003a7 <freeSpaceInPageAlloc+0x106>
  80039b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80039e:	25 00 04 00 00       	and    $0x400,%eax
  8003a3:	85 c0                	test   %eax,%eax
  8003a5:	74 1c                	je     8003c3 <freeSpaceInPageAlloc+0x122>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: page is not removed from memory\n", index);}
  8003a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ae:	83 ec 04             	sub    $0x4,%esp
  8003b1:	ff 75 08             	pushl  0x8(%ebp)
  8003b4:	68 1c 4e 80 00       	push   $0x804e1c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 c9 21 00 00       	call   802589 <cprintf_colored>
  8003c0:	83 c4 10             	add    $0x10,%esp
	if (isDataWritten)
	{
		char* byteArr = (char *) ptr_allocations[index];
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
		//Check Permeissions
		for (int i = 0; i < 2; ++i)
  8003c3:	ff 45 ec             	incl   -0x14(%ebp)
  8003c6:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  8003ca:	7e a6                	jle    800372 <freeSpaceInPageAlloc+0xd1>
			uint32 perm = vpt[VPN(va)] & 0xFFF;
			if ((perm & PERM_PRESENT) || (perm & PERM_UHPAGE))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: page is not removed from memory\n", index);}
		}
		//Check WS
		if (sys_check_WS_list(notExpectedVAs, expectedNumOfFrames, 0, 3) != 1)
  8003cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003cf:	6a 03                	push   $0x3
  8003d1:	6a 00                	push   $0x0
  8003d3:	50                   	push   %eax
  8003d4:	8d 45 c8             	lea    -0x38(%ebp),%eax
  8003d7:	50                   	push   %eax
  8003d8:	e8 e7 3c 00 00       	call   8040c4 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 58 4e 80 00       	push   $0x804e58
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 8b 21 00 00       	call   802589 <cprintf_colored>
  8003fe:	83 c4 10             	add    $0x10,%esp
	}
	return correct;
  800401:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800404:	c9                   	leave  
  800405:	c3                   	ret    

00800406 <initial_page_allocations>:

int initial_page_allocations()
{
  800406:	55                   	push   %ebp
  800407:	89 e5                	mov    %esp,%ebp
  800409:	57                   	push   %edi
  80040a:	53                   	push   %ebx
  80040b:	81 ec 50 01 00 00    	sub    $0x150,%esp
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE FOR SOME
	 * IMPLEMENTATIONS TO DYNAMICALLY ALLOCATE SPECIAL DATA
	 * STRUCTURE TO MANAGE THE PAGE ALLOCATOR.
	 *********************************************************/
	//0. Alloc initial Buddy to be used for any further small allocations
	cprintf_colored(TEXT_cyan,"%~\n	1.0 Alloc initial Buddy to be used for any further small allocations\n");
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	68 90 4e 80 00       	push   $0x804e90
  800419:	6a 03                	push   $0x3
  80041b:	e8 69 21 00 00       	call   802589 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 21 32 00 00       	call   80364e <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 48 72 94 00 00 	movl   $0x1000,0x947248
  80044a:	10 00 00 

	//malloc some spaces
	int i, freeFrames, usedDiskPages, expectedNumOfTables ;
	uint32 size = 0;
  80044d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	char* ptr;
	int sums[20] = {0};
  800454:	8d 95 b4 fe ff ff    	lea    -0x14c(%ebp),%edx
  80045a:	b9 14 00 00 00       	mov    $0x14,%ecx
  80045f:	b8 00 00 00 00       	mov    $0x0,%eax
  800464:	89 d7                	mov    %edx,%edi
  800466:	f3 ab                	rep stos %eax,%es:(%edi)

	int eval = 0;
  800468:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool correct ;

	correct = 1;
  80046f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	//Create some areas in PAGE allocators
	cprintf_colored(TEXT_cyan,"%~\n	1.1 Create some areas in PAGE allocators\n");
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	68 dc 4e 80 00       	push   $0x804edc
  80047e:	6a 03                	push   $0x3
  800480:	e8 04 21 00 00       	call   802589 <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 50 72 94 00 00 	movl   $0x0,0x947250
  80048f:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800492:	c7 45 e0 00 10 00 00 	movl   $0x1000,-0x20(%ebp)
  800499:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80049c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80049f:	01 d0                	add    %edx,%eax
  8004a1:	48                   	dec    %eax
  8004a2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004a5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8004ad:	f7 75 e0             	divl   -0x20(%ebp)
  8004b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004b3:	29 d0                	sub    %edx,%eax
  8004b5:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 4*Mega - 4*kilo; /*since 1 page for Buddy is already allocated at the begin of UHEAP*/
  8004b8:	c7 45 e4 00 f0 3f 00 	movl   $0x3ff000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  8004bf:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8004c6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004c9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8004cc:	01 d0                	add    %edx,%eax
  8004ce:	48                   	dec    %eax
  8004cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8004d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8004d5:	ba 00 00 00 00       	mov    $0x0,%edx
  8004da:	f7 75 d8             	divl   -0x28(%ebp)
  8004dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8004e0:	29 d0                	sub    %edx,%eax
  8004e2:	89 c2                	mov    %eax,%edx
  8004e4:	a1 48 72 94 00       	mov    0x947248,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 50 72 94 00       	mov    0x947250,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 50 72 94 00       	mov    0x947250,%eax
  800516:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 50 72 94 00       	mov    0x947250,%eax
  80052e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800535:	a1 50 72 94 00       	mov    0x947250,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 0c 4f 80 00       	push   $0x804f0c
  800547:	6a 0c                	push   $0xc
  800549:	e8 3b 20 00 00       	call   802589 <cprintf_colored>
  80054e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800551:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800555:	74 04                	je     80055b <initial_page_allocations+0x155>
  800557:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  80055b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//3 MB
		allocIndex = 1;
  800562:	c7 05 50 72 94 00 01 	movl   $0x1,0x947250
  800569:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  80056c:	c7 45 cc 00 10 00 00 	movl   $0x1000,-0x34(%ebp)
  800573:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800576:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800579:	01 d0                	add    %edx,%eax
  80057b:	48                   	dec    %eax
  80057c:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80057f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800582:	ba 00 00 00 00       	mov    $0x0,%edx
  800587:	f7 75 cc             	divl   -0x34(%ebp)
  80058a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80058d:	29 d0                	sub    %edx,%eax
  80058f:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 3*Mega - kilo;
  800592:	c7 45 e4 00 fc 2f 00 	movl   $0x2ffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800599:	c7 45 c4 00 10 00 00 	movl   $0x1000,-0x3c(%ebp)
  8005a0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8005a3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8005a6:	01 d0                	add    %edx,%eax
  8005a8:	48                   	dec    %eax
  8005a9:	89 45 c0             	mov    %eax,-0x40(%ebp)
  8005ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8005af:	ba 00 00 00 00       	mov    $0x0,%edx
  8005b4:	f7 75 c4             	divl   -0x3c(%ebp)
  8005b7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8005ba:	29 d0                	sub    %edx,%eax
  8005bc:	89 c2                	mov    %eax,%edx
  8005be:	a1 48 72 94 00       	mov    0x947248,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 50 72 94 00       	mov    0x947250,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 50 72 94 00       	mov    0x947250,%eax
  8005f0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 50 72 94 00       	mov    0x947250,%eax
  800608:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80060f:	a1 50 72 94 00       	mov    0x947250,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 0c 4f 80 00       	push   $0x804f0c
  800621:	6a 0c                	push   $0xc
  800623:	e8 61 1f 00 00       	call   802589 <cprintf_colored>
  800628:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  80062b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80062f:	74 04                	je     800635 <initial_page_allocations+0x22f>
  800631:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800635:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//2 MB
		allocIndex = 2;
  80063c:	c7 05 50 72 94 00 02 	movl   $0x2,0x947250
  800643:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800646:	c7 45 bc 00 10 00 00 	movl   $0x1000,-0x44(%ebp)
  80064d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800650:	8b 45 bc             	mov    -0x44(%ebp),%eax
  800653:	01 d0                	add    %edx,%eax
  800655:	48                   	dec    %eax
  800656:	89 45 b8             	mov    %eax,-0x48(%ebp)
  800659:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80065c:	ba 00 00 00 00       	mov    $0x0,%edx
  800661:	f7 75 bc             	divl   -0x44(%ebp)
  800664:	8b 45 b8             	mov    -0x48(%ebp),%eax
  800667:	29 d0                	sub    %edx,%eax
  800669:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  80066c:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800673:	c7 45 b4 00 10 00 00 	movl   $0x1000,-0x4c(%ebp)
  80067a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80067d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  800680:	01 d0                	add    %edx,%eax
  800682:	48                   	dec    %eax
  800683:	89 45 b0             	mov    %eax,-0x50(%ebp)
  800686:	8b 45 b0             	mov    -0x50(%ebp),%eax
  800689:	ba 00 00 00 00       	mov    $0x0,%edx
  80068e:	f7 75 b4             	divl   -0x4c(%ebp)
  800691:	8b 45 b0             	mov    -0x50(%ebp),%eax
  800694:	29 d0                	sub    %edx,%eax
  800696:	89 c2                	mov    %eax,%edx
  800698:	a1 48 72 94 00       	mov    0x947248,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 50 72 94 00       	mov    0x947250,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 50 72 94 00       	mov    0x947250,%eax
  8006ca:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 50 72 94 00       	mov    0x947250,%eax
  8006e2:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8006e9:	a1 50 72 94 00       	mov    0x947250,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 0c 4f 80 00       	push   $0x804f0c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 87 1e 00 00       	call   802589 <cprintf_colored>
  800702:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800705:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800709:	74 04                	je     80070f <initial_page_allocations+0x309>
  80070b:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  80070f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//4 MB
		allocIndex = 3;
  800716:	c7 05 50 72 94 00 03 	movl   $0x3,0x947250
  80071d:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800720:	c7 45 ac 00 10 00 00 	movl   $0x1000,-0x54(%ebp)
  800727:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80072a:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80072d:	01 d0                	add    %edx,%eax
  80072f:	48                   	dec    %eax
  800730:	89 45 a8             	mov    %eax,-0x58(%ebp)
  800733:	8b 45 a8             	mov    -0x58(%ebp),%eax
  800736:	ba 00 00 00 00       	mov    $0x0,%edx
  80073b:	f7 75 ac             	divl   -0x54(%ebp)
  80073e:	8b 45 a8             	mov    -0x58(%ebp),%eax
  800741:	29 d0                	sub    %edx,%eax
  800743:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 4*Mega - kilo;
  800746:	c7 45 e4 00 fc 3f 00 	movl   $0x3ffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  80074d:	c7 45 a4 00 10 00 00 	movl   $0x1000,-0x5c(%ebp)
  800754:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800757:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80075a:	01 d0                	add    %edx,%eax
  80075c:	48                   	dec    %eax
  80075d:	89 45 a0             	mov    %eax,-0x60(%ebp)
  800760:	8b 45 a0             	mov    -0x60(%ebp),%eax
  800763:	ba 00 00 00 00       	mov    $0x0,%edx
  800768:	f7 75 a4             	divl   -0x5c(%ebp)
  80076b:	8b 45 a0             	mov    -0x60(%ebp),%eax
  80076e:	29 d0                	sub    %edx,%eax
  800770:	89 c2                	mov    %eax,%edx
  800772:	a1 48 72 94 00       	mov    0x947248,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 50 72 94 00       	mov    0x947250,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 50 72 94 00       	mov    0x947250,%eax
  8007a4:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 50 72 94 00       	mov    0x947250,%eax
  8007bc:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8007c3:	a1 50 72 94 00       	mov    0x947250,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 0c 4f 80 00       	push   $0x804f0c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 ad 1d 00 00       	call   802589 <cprintf_colored>
  8007dc:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  8007df:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8007e3:	74 04                	je     8007e9 <initial_page_allocations+0x3e3>
  8007e5:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  8007e9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//1 MB
		allocIndex = 4;
  8007f0:	c7 05 50 72 94 00 04 	movl   $0x4,0x947250
  8007f7:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8007fa:	c7 45 9c 00 10 00 00 	movl   $0x1000,-0x64(%ebp)
  800801:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800804:	8b 45 9c             	mov    -0x64(%ebp),%eax
  800807:	01 d0                	add    %edx,%eax
  800809:	48                   	dec    %eax
  80080a:	89 45 98             	mov    %eax,-0x68(%ebp)
  80080d:	8b 45 98             	mov    -0x68(%ebp),%eax
  800810:	ba 00 00 00 00       	mov    $0x0,%edx
  800815:	f7 75 9c             	divl   -0x64(%ebp)
  800818:	8b 45 98             	mov    -0x68(%ebp),%eax
  80081b:	29 d0                	sub    %edx,%eax
  80081d:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 3*kilo;
  800820:	c7 45 e4 00 f4 0f 00 	movl   $0xff400,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800827:	c7 45 94 00 10 00 00 	movl   $0x1000,-0x6c(%ebp)
  80082e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800831:	8b 45 94             	mov    -0x6c(%ebp),%eax
  800834:	01 d0                	add    %edx,%eax
  800836:	48                   	dec    %eax
  800837:	89 45 90             	mov    %eax,-0x70(%ebp)
  80083a:	8b 45 90             	mov    -0x70(%ebp),%eax
  80083d:	ba 00 00 00 00       	mov    $0x0,%edx
  800842:	f7 75 94             	divl   -0x6c(%ebp)
  800845:	8b 45 90             	mov    -0x70(%ebp),%eax
  800848:	29 d0                	sub    %edx,%eax
  80084a:	89 c2                	mov    %eax,%edx
  80084c:	a1 48 72 94 00       	mov    0x947248,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 50 72 94 00       	mov    0x947250,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 50 72 94 00       	mov    0x947250,%eax
  80087e:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 50 72 94 00       	mov    0x947250,%eax
  800896:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80089d:	a1 50 72 94 00       	mov    0x947250,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 0c 4f 80 00       	push   $0x804f0c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 d3 1c 00 00       	call   802589 <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 50 72 94 00 05 	movl   $0x5,0x947250
  8008d1:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8008d4:	c7 45 8c 00 10 00 00 	movl   $0x1000,-0x74(%ebp)
  8008db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008de:	8b 45 8c             	mov    -0x74(%ebp),%eax
  8008e1:	01 d0                	add    %edx,%eax
  8008e3:	48                   	dec    %eax
  8008e4:	89 45 88             	mov    %eax,-0x78(%ebp)
  8008e7:	8b 45 88             	mov    -0x78(%ebp),%eax
  8008ea:	ba 00 00 00 00       	mov    $0x0,%edx
  8008ef:	f7 75 8c             	divl   -0x74(%ebp)
  8008f2:	8b 45 88             	mov    -0x78(%ebp),%eax
  8008f5:	29 d0                	sub    %edx,%eax
  8008f7:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 2*kilo;
  8008fa:	c7 45 e4 00 f8 0f 00 	movl   $0xff800,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800901:	c7 45 84 00 10 00 00 	movl   $0x1000,-0x7c(%ebp)
  800908:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80090b:	8b 45 84             	mov    -0x7c(%ebp),%eax
  80090e:	01 d0                	add    %edx,%eax
  800910:	48                   	dec    %eax
  800911:	89 45 80             	mov    %eax,-0x80(%ebp)
  800914:	8b 45 80             	mov    -0x80(%ebp),%eax
  800917:	ba 00 00 00 00       	mov    $0x0,%edx
  80091c:	f7 75 84             	divl   -0x7c(%ebp)
  80091f:	8b 45 80             	mov    -0x80(%ebp),%eax
  800922:	29 d0                	sub    %edx,%eax
  800924:	89 c2                	mov    %eax,%edx
  800926:	a1 48 72 94 00       	mov    0x947248,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 50 72 94 00       	mov    0x947250,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 50 72 94 00       	mov    0x947250,%eax
  800958:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 50 72 94 00       	mov    0x947250,%eax
  800970:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800977:	a1 50 72 94 00       	mov    0x947250,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 0c 4f 80 00       	push   $0x804f0c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 f9 1b 00 00       	call   802589 <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 50 72 94 00 06 	movl   $0x6,0x947250
  8009ab:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8009ae:	c7 85 7c ff ff ff 00 	movl   $0x1000,-0x84(%ebp)
  8009b5:	10 00 00 
  8009b8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009bb:	8b 85 7c ff ff ff    	mov    -0x84(%ebp),%eax
  8009c1:	01 d0                	add    %edx,%eax
  8009c3:	48                   	dec    %eax
  8009c4:	89 85 78 ff ff ff    	mov    %eax,-0x88(%ebp)
  8009ca:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  8009d0:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d5:	f7 b5 7c ff ff ff    	divl   -0x84(%ebp)
  8009db:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  8009e1:	29 d0                	sub    %edx,%eax
  8009e3:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 1*kilo;
  8009e6:	c7 45 e4 00 fc 0f 00 	movl   $0xffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  8009ed:	c7 85 74 ff ff ff 00 	movl   $0x1000,-0x8c(%ebp)
  8009f4:	10 00 00 
  8009f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009fa:	8b 85 74 ff ff ff    	mov    -0x8c(%ebp),%eax
  800a00:	01 d0                	add    %edx,%eax
  800a02:	48                   	dec    %eax
  800a03:	89 85 70 ff ff ff    	mov    %eax,-0x90(%ebp)
  800a09:	8b 85 70 ff ff ff    	mov    -0x90(%ebp),%eax
  800a0f:	ba 00 00 00 00       	mov    $0x0,%edx
  800a14:	f7 b5 74 ff ff ff    	divl   -0x8c(%ebp)
  800a1a:	8b 85 70 ff ff ff    	mov    -0x90(%ebp),%eax
  800a20:	29 d0                	sub    %edx,%eax
  800a22:	89 c2                	mov    %eax,%edx
  800a24:	a1 48 72 94 00       	mov    0x947248,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 50 72 94 00       	mov    0x947250,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 50 72 94 00       	mov    0x947250,%eax
  800a56:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 50 72 94 00       	mov    0x947250,%eax
  800a6e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800a75:	a1 50 72 94 00       	mov    0x947250,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 0c 4f 80 00       	push   $0x804f0c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 fb 1a 00 00       	call   802589 <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 50 72 94 00 07 	movl   $0x7,0x947250
  800aa9:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800aac:	c7 85 6c ff ff ff 00 	movl   $0x1000,-0x94(%ebp)
  800ab3:	10 00 00 
  800ab6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800ab9:	8b 85 6c ff ff ff    	mov    -0x94(%ebp),%eax
  800abf:	01 d0                	add    %edx,%eax
  800ac1:	48                   	dec    %eax
  800ac2:	89 85 68 ff ff ff    	mov    %eax,-0x98(%ebp)
  800ac8:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  800ace:	ba 00 00 00 00       	mov    $0x0,%edx
  800ad3:	f7 b5 6c ff ff ff    	divl   -0x94(%ebp)
  800ad9:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  800adf:	29 d0                	sub    %edx,%eax
  800ae1:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  800ae4:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800aeb:	c7 85 64 ff ff ff 00 	movl   $0x1000,-0x9c(%ebp)
  800af2:	10 00 00 
  800af5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800af8:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
  800afe:	01 d0                	add    %edx,%eax
  800b00:	48                   	dec    %eax
  800b01:	89 85 60 ff ff ff    	mov    %eax,-0xa0(%ebp)
  800b07:	8b 85 60 ff ff ff    	mov    -0xa0(%ebp),%eax
  800b0d:	ba 00 00 00 00       	mov    $0x0,%edx
  800b12:	f7 b5 64 ff ff ff    	divl   -0x9c(%ebp)
  800b18:	8b 85 60 ff ff ff    	mov    -0xa0(%ebp),%eax
  800b1e:	29 d0                	sub    %edx,%eax
  800b20:	89 c2                	mov    %eax,%edx
  800b22:	a1 48 72 94 00       	mov    0x947248,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 50 72 94 00       	mov    0x947250,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 50 72 94 00       	mov    0x947250,%eax
  800b54:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 50 72 94 00       	mov    0x947250,%eax
  800b6c:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800b73:	a1 50 72 94 00       	mov    0x947250,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 0c 4f 80 00       	push   $0x804f0c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 fd 19 00 00       	call   802589 <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 50 72 94 00 08 	movl   $0x8,0x947250
  800ba7:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800baa:	c7 85 5c ff ff ff 00 	movl   $0x1000,-0xa4(%ebp)
  800bb1:	10 00 00 
  800bb4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800bb7:	8b 85 5c ff ff ff    	mov    -0xa4(%ebp),%eax
  800bbd:	01 d0                	add    %edx,%eax
  800bbf:	48                   	dec    %eax
  800bc0:	89 85 58 ff ff ff    	mov    %eax,-0xa8(%ebp)
  800bc6:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  800bcc:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd1:	f7 b5 5c ff ff ff    	divl   -0xa4(%ebp)
  800bd7:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  800bdd:	29 d0                	sub    %edx,%eax
  800bdf:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  800be2:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800be9:	c7 85 54 ff ff ff 00 	movl   $0x1000,-0xac(%ebp)
  800bf0:	10 00 00 
  800bf3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800bf6:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  800bfc:	01 d0                	add    %edx,%eax
  800bfe:	48                   	dec    %eax
  800bff:	89 85 50 ff ff ff    	mov    %eax,-0xb0(%ebp)
  800c05:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  800c0b:	ba 00 00 00 00       	mov    $0x0,%edx
  800c10:	f7 b5 54 ff ff ff    	divl   -0xac(%ebp)
  800c16:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  800c1c:	29 d0                	sub    %edx,%eax
  800c1e:	89 c2                	mov    %eax,%edx
  800c20:	a1 48 72 94 00       	mov    0x947248,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 50 72 94 00       	mov    0x947250,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 50 72 94 00       	mov    0x947250,%eax
  800c52:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 50 72 94 00       	mov    0x947250,%eax
  800c6a:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800c71:	a1 50 72 94 00       	mov    0x947250,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 0c 4f 80 00       	push   $0x804f0c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 ff 18 00 00       	call   802589 <cprintf_colored>
  800c8a:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800c8d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c91:	74 04                	je     800c97 <initial_page_allocations+0x891>
  800c93:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800c97:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//ALLOCATIONS OF KILO BYTES
		{
			//3 KB
			allocIndex = 9;
  800c9e:	c7 05 50 72 94 00 09 	movl   $0x9,0x947250
  800ca5:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800ca8:	c7 85 4c ff ff ff 00 	movl   $0x1000,-0xb4(%ebp)
  800caf:	10 00 00 
  800cb2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800cb5:	8b 85 4c ff ff ff    	mov    -0xb4(%ebp),%eax
  800cbb:	01 d0                	add    %edx,%eax
  800cbd:	48                   	dec    %eax
  800cbe:	89 85 48 ff ff ff    	mov    %eax,-0xb8(%ebp)
  800cc4:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  800cca:	ba 00 00 00 00       	mov    $0x0,%edx
  800ccf:	f7 b5 4c ff ff ff    	divl   -0xb4(%ebp)
  800cd5:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  800cdb:	29 d0                	sub    %edx,%eax
  800cdd:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 3*kilo ;
  800ce0:	c7 45 e4 00 0c 00 00 	movl   $0xc00,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800ce7:	c7 85 44 ff ff ff 00 	movl   $0x1000,-0xbc(%ebp)
  800cee:	10 00 00 
  800cf1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800cf4:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  800cfa:	01 d0                	add    %edx,%eax
  800cfc:	48                   	dec    %eax
  800cfd:	89 85 40 ff ff ff    	mov    %eax,-0xc0(%ebp)
  800d03:	8b 85 40 ff ff ff    	mov    -0xc0(%ebp),%eax
  800d09:	ba 00 00 00 00       	mov    $0x0,%edx
  800d0e:	f7 b5 44 ff ff ff    	divl   -0xbc(%ebp)
  800d14:	8b 85 40 ff ff ff    	mov    -0xc0(%ebp),%eax
  800d1a:	29 d0                	sub    %edx,%eax
  800d1c:	89 c2                	mov    %eax,%edx
  800d1e:	a1 48 72 94 00       	mov    0x947248,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 50 72 94 00       	mov    0x947250,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 50 72 94 00       	mov    0x947250,%eax
  800d50:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 50 72 94 00       	mov    0x947250,%eax
  800d68:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800d6f:	a1 50 72 94 00       	mov    0x947250,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 0c 4f 80 00       	push   $0x804f0c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 01 18 00 00       	call   802589 <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 50 72 94 00 0a 	movl   $0xa,0x947250
  800d92:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800d95:	c7 85 3c ff ff ff 00 	movl   $0x1000,-0xc4(%ebp)
  800d9c:	10 00 00 
  800d9f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800da2:	8b 85 3c ff ff ff    	mov    -0xc4(%ebp),%eax
  800da8:	01 d0                	add    %edx,%eax
  800daa:	48                   	dec    %eax
  800dab:	89 85 38 ff ff ff    	mov    %eax,-0xc8(%ebp)
  800db1:	8b 85 38 ff ff ff    	mov    -0xc8(%ebp),%eax
  800db7:	ba 00 00 00 00       	mov    $0x0,%edx
  800dbc:	f7 b5 3c ff ff ff    	divl   -0xc4(%ebp)
  800dc2:	8b 85 38 ff ff ff    	mov    -0xc8(%ebp),%eax
  800dc8:	29 d0                	sub    %edx,%eax
  800dca:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 5*kilo ;
  800dcd:	c7 45 e4 00 14 00 00 	movl   $0x1400,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800dd4:	c7 85 34 ff ff ff 00 	movl   $0x1000,-0xcc(%ebp)
  800ddb:	10 00 00 
  800dde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800de1:	8b 85 34 ff ff ff    	mov    -0xcc(%ebp),%eax
  800de7:	01 d0                	add    %edx,%eax
  800de9:	48                   	dec    %eax
  800dea:	89 85 30 ff ff ff    	mov    %eax,-0xd0(%ebp)
  800df0:	8b 85 30 ff ff ff    	mov    -0xd0(%ebp),%eax
  800df6:	ba 00 00 00 00       	mov    $0x0,%edx
  800dfb:	f7 b5 34 ff ff ff    	divl   -0xcc(%ebp)
  800e01:	8b 85 30 ff ff ff    	mov    -0xd0(%ebp),%eax
  800e07:	29 d0                	sub    %edx,%eax
  800e09:	89 c2                	mov    %eax,%edx
  800e0b:	a1 48 72 94 00       	mov    0x947248,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 50 72 94 00       	mov    0x947250,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 50 72 94 00       	mov    0x947250,%eax
  800e3d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 50 72 94 00       	mov    0x947250,%eax
  800e55:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800e5c:	a1 50 72 94 00       	mov    0x947250,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 0c 4f 80 00       	push   $0x804f0c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 14 17 00 00       	call   802589 <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 50 72 94 00 0b 	movl   $0xb,0x947250
  800e7f:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800e82:	c7 85 2c ff ff ff 00 	movl   $0x1000,-0xd4(%ebp)
  800e89:	10 00 00 
  800e8c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800e8f:	8b 85 2c ff ff ff    	mov    -0xd4(%ebp),%eax
  800e95:	01 d0                	add    %edx,%eax
  800e97:	48                   	dec    %eax
  800e98:	89 85 28 ff ff ff    	mov    %eax,-0xd8(%ebp)
  800e9e:	8b 85 28 ff ff ff    	mov    -0xd8(%ebp),%eax
  800ea4:	ba 00 00 00 00       	mov    $0x0,%edx
  800ea9:	f7 b5 2c ff ff ff    	divl   -0xd4(%ebp)
  800eaf:	8b 85 28 ff ff ff    	mov    -0xd8(%ebp),%eax
  800eb5:	29 d0                	sub    %edx,%eax
  800eb7:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 3*kilo ;
  800eba:	c7 45 e4 00 0c 00 00 	movl   $0xc00,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800ec1:	c7 85 24 ff ff ff 00 	movl   $0x1000,-0xdc(%ebp)
  800ec8:	10 00 00 
  800ecb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800ece:	8b 85 24 ff ff ff    	mov    -0xdc(%ebp),%eax
  800ed4:	01 d0                	add    %edx,%eax
  800ed6:	48                   	dec    %eax
  800ed7:	89 85 20 ff ff ff    	mov    %eax,-0xe0(%ebp)
  800edd:	8b 85 20 ff ff ff    	mov    -0xe0(%ebp),%eax
  800ee3:	ba 00 00 00 00       	mov    $0x0,%edx
  800ee8:	f7 b5 24 ff ff ff    	divl   -0xdc(%ebp)
  800eee:	8b 85 20 ff ff ff    	mov    -0xe0(%ebp),%eax
  800ef4:	29 d0                	sub    %edx,%eax
  800ef6:	89 c2                	mov    %eax,%edx
  800ef8:	a1 48 72 94 00       	mov    0x947248,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 50 72 94 00       	mov    0x947250,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 50 72 94 00       	mov    0x947250,%eax
  800f2a:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 50 72 94 00       	mov    0x947250,%eax
  800f42:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800f49:	a1 50 72 94 00       	mov    0x947250,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 0c 4f 80 00       	push   $0x804f0c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 27 16 00 00       	call   802589 <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 50 72 94 00 0c 	movl   $0xc,0x947250
  800f6c:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800f6f:	c7 85 1c ff ff ff 00 	movl   $0x1000,-0xe4(%ebp)
  800f76:	10 00 00 
  800f79:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800f7c:	8b 85 1c ff ff ff    	mov    -0xe4(%ebp),%eax
  800f82:	01 d0                	add    %edx,%eax
  800f84:	48                   	dec    %eax
  800f85:	89 85 18 ff ff ff    	mov    %eax,-0xe8(%ebp)
  800f8b:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
  800f91:	ba 00 00 00 00       	mov    $0x0,%edx
  800f96:	f7 b5 1c ff ff ff    	divl   -0xe4(%ebp)
  800f9c:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
  800fa2:	29 d0                	sub    %edx,%eax
  800fa4:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 9*kilo ;
  800fa7:	c7 45 e4 00 24 00 00 	movl   $0x2400,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800fae:	c7 85 14 ff ff ff 00 	movl   $0x1000,-0xec(%ebp)
  800fb5:	10 00 00 
  800fb8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800fbb:	8b 85 14 ff ff ff    	mov    -0xec(%ebp),%eax
  800fc1:	01 d0                	add    %edx,%eax
  800fc3:	48                   	dec    %eax
  800fc4:	89 85 10 ff ff ff    	mov    %eax,-0xf0(%ebp)
  800fca:	8b 85 10 ff ff ff    	mov    -0xf0(%ebp),%eax
  800fd0:	ba 00 00 00 00       	mov    $0x0,%edx
  800fd5:	f7 b5 14 ff ff ff    	divl   -0xec(%ebp)
  800fdb:	8b 85 10 ff ff ff    	mov    -0xf0(%ebp),%eax
  800fe1:	29 d0                	sub    %edx,%eax
  800fe3:	89 c2                	mov    %eax,%edx
  800fe5:	a1 48 72 94 00       	mov    0x947248,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 50 72 94 00       	mov    0x947250,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 50 72 94 00       	mov    0x947250,%eax
  801017:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 50 72 94 00       	mov    0x947250,%eax
  80102f:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  801036:	a1 50 72 94 00       	mov    0x947250,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 0c 4f 80 00       	push   $0x804f0c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 3a 15 00 00       	call   802589 <cprintf_colored>
  80104f:	83 c4 20             	add    $0x20,%esp
		}
		if (correct) eval += 15;
  801052:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801056:	74 04                	je     80105c <initial_page_allocations+0xc56>
  801058:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)
		correct = 1;
  80105c:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	}
	//Insufficient space
	cprintf_colored(TEXT_cyan,"%~\n	1.2 Insufficient Space\n");
  801063:	83 ec 08             	sub    $0x8,%esp
  801066:	68 5e 4f 80 00       	push   $0x804f5e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 17 15 00 00       	call   802589 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 94 00 0d 	movl   $0xd,0x947250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 ae 2c 00 00       	call   803d39 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 ee 2c 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 48 72 94 00       	mov    0x947248,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d 50 72 94 00    	mov    0x947250,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 88 25 00 00       	call   80364e <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 70 80 00 	mov    %eax,0x807020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 50 72 94 00       	mov    0x947250,%eax
  8010d5:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 50 72 94 00       	mov    0x947250,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 7c 4f 80 00       	push   $0x804f7c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 8d 14 00 00       	call   802589 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 80 2c 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 94 00       	mov    0x947250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 b8 4f 80 00       	push   $0x804fb8
  801121:	6a 0c                	push   $0xc
  801123:	e8 61 14 00 00       	call   802589 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 09 2c 00 00       	call   803d39 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 94 00       	mov    0x947250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 28 50 80 00       	push   $0x805028
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 35 14 00 00       	call   802589 <cprintf_colored>
  801154:	83 c4 10             	add    $0x10,%esp
	}
	if (correct)	eval+=10 ;
  801157:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80115b:	74 04                	je     801161 <initial_page_allocations+0xd5b>
  80115d:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)

	return eval;
  801161:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801164:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801167:	5b                   	pop    %ebx
  801168:	5f                   	pop    %edi
  801169:	5d                   	pop    %ebp
  80116a:	c3                   	ret    

0080116b <allocSpaceInBlockAlloc>:
int numOfAllocBlocksPerSize[numOfLevels] = {0};
int numOfAllocPages = 0;
int numOfAllocBlocks = 0;

bool allocSpaceInBlockAlloc(int index, uint32 size, uint32 level, uint32 expectedVA)
{
  80116b:	55                   	push   %ebp
  80116c:	89 e5                	mov    %esp,%ebp
  80116e:	83 ec 28             	sub    $0x28,%esp
	int is_correct = 1;
  801171:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	void *va ;
	//allocate a new block with the curSize
	{
		va = malloc(size);
  801178:	83 ec 0c             	sub    $0xc,%esp
  80117b:	ff 75 0c             	pushl  0xc(%ebp)
  80117e:	e8 cb 24 00 00       	call   80364e <malloc>
  801183:	83 c4 10             	add    $0x10,%esp
  801186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		startBlockVAs[index] = va;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80118f:	89 14 85 00 72 80 00 	mov    %edx,0x807200(,%eax,4)
		levelOfEachAllocBlock[index] = level;
  801196:	8b 45 10             	mov    0x10(%ebp),%eax
  801199:	88 c2                	mov    %al,%dl
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	05 00 72 90 00       	add    $0x907200,%eax
  8011a3:	88 10                	mov    %dl,(%eax)
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011a5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8011ac:	eb 1a                	jmp    8011c8 <allocSpaceInBlockAlloc+0x5d>
	{
		startBlockVAs[index][i] = index;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8b 14 85 00 72 80 00 	mov    0x807200(,%eax,4),%edx
  8011b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011bb:	01 c0                	add    %eax,%eax
  8011bd:	01 c2                	add    %eax,%edx
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	66 89 02             	mov    %ax,(%edx)
		startBlockVAs[index] = va;
		levelOfEachAllocBlock[index] = level;
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011c5:	ff 45 f0             	incl   -0x10(%ebp)
  8011c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011cb:	d1 e8                	shr    %eax
  8011cd:	89 c2                	mov    %eax,%edx
  8011cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011d2:	39 c2                	cmp    %eax,%edx
  8011d4:	77 d8                	ja     8011ae <allocSpaceInBlockAlloc+0x43>
	{
		startBlockVAs[index][i] = index;
	}

	numOfAllocBlocksPerSize[level]++ ;
  8011d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d9:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)

	if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  8011ed:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8011f1:	74 41                	je     801234 <allocSpaceInBlockAlloc+0xc9>
  8011f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8011f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8011fc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801201:	3b 45 14             	cmp    0x14(%ebp),%eax
  801204:	74 2e                	je     801234 <allocSpaceInBlockAlloc+0xc9>
	{
		is_correct = 0;
  801206:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~allocSpaceInBlockAlloc() alloc%d: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n", index, expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  80120d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801210:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801213:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801216:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80121b:	83 ec 0c             	sub    $0xc,%esp
  80121e:	50                   	push   %eax
  80121f:	ff 75 14             	pushl  0x14(%ebp)
  801222:	ff 75 08             	pushl  0x8(%ebp)
  801225:	68 70 50 80 00       	push   $0x805070
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 58 13 00 00       	call   802589 <cprintf_colored>
  801231:	83 c4 20             	add    $0x20,%esp
	}

	//Check WS
	uint32 expectedVAs[1] = { ROUNDDOWN((uint32)(&(startBlockVAs[index][0])), PAGE_SIZE)} ;
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8b 04 85 00 72 80 00 	mov    0x807200(,%eax,4),%eax
  80123e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801241:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801244:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801249:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (sys_check_WS_list(expectedVAs, 1, 0, 2) != 1)
  80124c:	6a 02                	push   $0x2
  80124e:	6a 00                	push   $0x0
  801250:	6a 01                	push   $0x1
  801252:	8d 45 dc             	lea    -0x24(%ebp),%eax
  801255:	50                   	push   %eax
  801256:	e8 69 2e 00 00       	call   8040c4 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 d0 50 80 00       	push   $0x8050d0
  801275:	6a 0c                	push   $0xc
  801277:	e8 0d 13 00 00       	call   802589 <cprintf_colored>
  80127c:	83 c4 10             	add    $0x10,%esp

	return is_correct;
  80127f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801282:	c9                   	leave  
  801283:	c3                   	ret    

00801284 <initial_block_allocations>:

int initial_block_allocations()
{
  801284:	55                   	push   %ebp
  801285:	89 e5                	mov    %esp,%ebp
  801287:	53                   	push   %ebx
  801288:	83 ec 74             	sub    $0x74,%esp
	memset(numOfAllocBlocksPerSize, 0, numOfLevels * sizeof(int)) ;
  80128b:	83 ec 04             	sub    $0x4,%esp
  80128e:	6a 30                	push   $0x30
  801290:	6a 00                	push   $0x0
  801292:	68 00 72 94 00       	push   $0x947200
  801297:	e8 87 1b 00 00       	call   802e23 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 7d 2a 00 00       	call   803d39 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 c0 2a 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  8012c4:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 currentVA = USER_HEAP_START;
  8012c7:	c7 45 ec 00 00 00 80 	movl   $0x80000000,-0x14(%ebp)

	void *va ;
	int idx = 0, size = 0, level = 0;
  8012ce:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8012d5:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%ebp)
  8012dc:	c7 45 c0 00 00 00 00 	movl   $0x0,-0x40(%ebp)
	//====================================================================//
	/*0: Allocate two blocks with size 16B & 32B*/
	cprintf_colored(TEXT_cyan, "%~\n	1.0: 0: Allocate two blocks with size 16B & 32B\n\n") ;
  8012e3:	83 ec 08             	sub    $0x8,%esp
  8012e6:	68 14 51 80 00       	push   $0x805114
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 97 12 00 00       	call   802589 <cprintf_colored>
  8012f2:	83 c4 10             	add    $0x10,%esp
	level = 4;
  8012f5:	c7 45 c0 04 00 00 00 	movl   $0x4,-0x40(%ebp)
	size = BLOCK_SIZE(level) - META_DATA_SIZE;
  8012fc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8012ff:	ba 01 00 00 00       	mov    $0x1,%edx
  801304:	88 c1                	mov    %al,%cl
  801306:	d3 e2                	shl    %cl,%edx
  801308:	89 d0                	mov    %edx,%eax
  80130a:	83 e8 0a             	sub    $0xa,%eax
  80130d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	is_correct = allocSpaceInBlockAlloc(idx++, size, level, currentVA);
  801310:	8b 4d c0             	mov    -0x40(%ebp),%ecx
  801313:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801316:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801319:	8d 58 01             	lea    0x1(%eax),%ebx
  80131c:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  80131f:	ff 75 ec             	pushl  -0x14(%ebp)
  801322:	51                   	push   %ecx
  801323:	52                   	push   %edx
  801324:	50                   	push   %eax
  801325:	e8 41 fe ff ff       	call   80116b <allocSpaceInBlockAlloc>
  80132a:	83 c4 10             	add    $0x10,%esp
  80132d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (!is_correct) panic("First block allocation FAILED!");
  801330:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801334:	75 17                	jne    80134d <initial_block_allocations+0xc9>
  801336:	83 ec 04             	sub    $0x4,%esp
  801339:	68 4c 51 80 00       	push   $0x80514c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 6b 51 80 00       	push   $0x80516b
  801348:	e8 41 0f 00 00       	call   80228e <_panic>

	level = 5;
  80134d:	c7 45 c0 05 00 00 00 	movl   $0x5,-0x40(%ebp)
	size = BLOCK_SIZE(level) - META_DATA_SIZE;
  801354:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801357:	ba 01 00 00 00       	mov    $0x1,%edx
  80135c:	88 c1                	mov    %al,%cl
  80135e:	d3 e2                	shl    %cl,%edx
  801360:	89 d0                	mov    %edx,%eax
  801362:	83 e8 0a             	sub    $0xa,%eax
  801365:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	is_correct = allocSpaceInBlockAlloc(idx++, size, level, currentVA);
  801368:	8b 4d c0             	mov    -0x40(%ebp),%ecx
  80136b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80136e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801371:	8d 58 01             	lea    0x1(%eax),%ebx
  801374:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  801377:	ff 75 ec             	pushl  -0x14(%ebp)
  80137a:	51                   	push   %ecx
  80137b:	52                   	push   %edx
  80137c:	50                   	push   %eax
  80137d:	e8 e9 fd ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801382:	83 c4 10             	add    $0x10,%esp
  801385:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (!is_correct) panic("Second block allocation FAILED!");
  801388:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80138c:	75 17                	jne    8013a5 <initial_block_allocations+0x121>
  80138e:	83 ec 04             	sub    $0x4,%esp
  801391:	68 88 51 80 00       	push   $0x805188
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 6b 51 80 00       	push   $0x80516b
  8013a0:	e8 e9 0e 00 00       	call   80228e <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 a8 51 80 00       	push   $0x8051a8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 d5 11 00 00       	call   802589 <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 bc 72 94 00       	mov    0x9472bc,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 ac 72 94 00       	mov    0x9472ac,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 00 52 80 00       	push   $0x805200
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 9a 11 00 00       	call   802589 <cprintf_colored>
  8013ef:	83 c4 10             	add    $0x10,%esp
	}
	numOfAllocBlocksPerSize[4]++ ;
  8013f2:	a1 10 72 94 00       	mov    0x947210,%eax
  8013f7:	40                   	inc    %eax
  8013f8:	a3 10 72 94 00       	mov    %eax,0x947210
	numOfAllocBlocksPerSize[5]++ ;
  8013fd:	a1 14 72 94 00       	mov    0x947214,%eax
  801402:	40                   	inc    %eax
  801403:	a3 14 72 94 00       	mov    %eax,0x947214
	numOfAllocPages++;
  801408:	a1 30 72 94 00       	mov    0x947230,%eax
  80140d:	40                   	inc    %eax
  80140e:	a3 30 72 94 00       	mov    %eax,0x947230

	if (is_correct) eval += 10;
  801413:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801417:	74 04                	je     80141d <initial_block_allocations+0x199>
  801419:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	68 4c 52 80 00       	push   $0x80524c
  801425:	6a 03                	push   $0x3
  801427:	e8 5d 11 00 00       	call   802589 <cprintf_colored>
  80142c:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
  80142f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801436:	c7 45 e4 04 00 00 00 	movl   $0x4,-0x1c(%ebp)
  80143d:	eb 4d                	jmp    80148c <initial_block_allocations+0x208>
		{
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
  80143f:	83 7d e4 05          	cmpl   $0x5,-0x1c(%ebp)
  801443:	74 43                	je     801488 <initial_block_allocations+0x204>
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
  801445:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801448:	ba 01 00 00 00       	mov    $0x1,%edx
  80144d:	88 c1                	mov    %al,%cl
  80144f:	d3 e2                	shl    %cl,%edx
  801451:	89 d0                	mov    %edx,%eax
  801453:	83 e8 0a             	sub    $0xa,%eax
  801456:	89 45 b4             	mov    %eax,-0x4c(%ebp)
			bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
  801459:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80145c:	8b 55 b4             	mov    -0x4c(%ebp),%edx
  80145f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801462:	8d 58 01             	lea    0x1(%eax),%ebx
  801465:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  801468:	ff 75 ec             	pushl  -0x14(%ebp)
  80146b:	51                   	push   %ecx
  80146c:	52                   	push   %edx
  80146d:	50                   	push   %eax
  80146e:	e8 f8 fc ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801473:	83 c4 10             	add    $0x10,%esp
  801476:	89 45 b0             	mov    %eax,-0x50(%ebp)
			if (res == 0) { is_correct = 0; }
  801479:	83 7d b0 00          	cmpl   $0x0,-0x50(%ebp)
  80147d:	75 0a                	jne    801489 <initial_block_allocations+0x205>
  80147f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801486:	eb 01                	jmp    801489 <initial_block_allocations+0x205>
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
		{
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
  801488:	90                   	nop
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801489:	ff 45 e4             	incl   -0x1c(%ebp)
  80148c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  801490:	7e ad                	jle    80143f <initial_block_allocations+0x1bb>
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
			bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
			if (res == 0) { is_correct = 0; }
		}
		if (is_correct) eval += 20;
  801492:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801496:	74 04                	je     80149c <initial_block_allocations+0x218>
  801498:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	//====================================================================//
	/*3: For each possible block size, allocate all, except one, blocks from one page */
	cprintf_colored(TEXT_cyan, "%~\n	1.3: For each possible block size, allocate all, except one, blocks from one page\n\n") ;
  80149c:	83 ec 08             	sub    $0x8,%esp
  80149f:	68 8c 52 80 00       	push   $0x80528c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 de 10 00 00       	call   802589 <cprintf_colored>
  8014ab:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8014ae:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8014b5:	c7 45 e0 04 00 00 00 	movl   $0x4,-0x20(%ebp)
  8014bc:	eb 7d                	jmp    80153b <initial_block_allocations+0x2b7>
		{
			int curSize = BLOCK_SIZE(l)  ;
  8014be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8014c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8014c6:	88 c1                	mov    %al,%cl
  8014c8:	d3 e2                	shl    %cl,%edx
  8014ca:	89 d0                	mov    %edx,%eax
  8014cc:	89 45 ac             	mov    %eax,-0x54(%ebp)
			int maxNumOfBlksAtCurPage = PAGE_SIZE / curSize;
  8014cf:	b8 00 10 00 00       	mov    $0x1000,%eax
  8014d4:	99                   	cltd   
  8014d5:	f7 7d ac             	idivl  -0x54(%ebp)
  8014d8:	89 45 a8             	mov    %eax,-0x58(%ebp)
			curSize -= META_DATA_SIZE;
  8014db:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8014de:	83 e8 0a             	sub    $0xa,%eax
  8014e1:	89 45 ac             	mov    %eax,-0x54(%ebp)

			numOfAllocPages++; currentVA += PAGE_SIZE;
  8014e4:	a1 30 72 94 00       	mov    0x947230,%eax
  8014e9:	40                   	inc    %eax
  8014ea:	a3 30 72 94 00       	mov    %eax,0x947230
  8014ef:	81 45 ec 00 10 00 00 	addl   $0x1000,-0x14(%ebp)

			for (int b = 0; b < maxNumOfBlksAtCurPage - 1; ++b)
  8014f6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8014fd:	eb 30                	jmp    80152f <initial_block_allocations+0x2ab>
			{
				bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
  8014ff:	8b 4d e0             	mov    -0x20(%ebp),%ecx
  801502:	8b 55 ac             	mov    -0x54(%ebp),%edx
  801505:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801508:	8d 58 01             	lea    0x1(%eax),%ebx
  80150b:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  80150e:	ff 75 ec             	pushl  -0x14(%ebp)
  801511:	51                   	push   %ecx
  801512:	52                   	push   %edx
  801513:	50                   	push   %eax
  801514:	e8 52 fc ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801519:	83 c4 10             	add    $0x10,%esp
  80151c:	89 45 a4             	mov    %eax,-0x5c(%ebp)
				if (res == 0) { is_correct = 0; }
  80151f:	83 7d a4 00          	cmpl   $0x0,-0x5c(%ebp)
  801523:	75 07                	jne    80152c <initial_block_allocations+0x2a8>
  801525:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			int maxNumOfBlksAtCurPage = PAGE_SIZE / curSize;
			curSize -= META_DATA_SIZE;

			numOfAllocPages++; currentVA += PAGE_SIZE;

			for (int b = 0; b < maxNumOfBlksAtCurPage - 1; ++b)
  80152c:	ff 45 dc             	incl   -0x24(%ebp)
  80152f:	8b 45 a8             	mov    -0x58(%ebp),%eax
  801532:	48                   	dec    %eax
  801533:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801536:	7f c7                	jg     8014ff <initial_block_allocations+0x27b>
	//====================================================================//
	/*3: For each possible block size, allocate all, except one, blocks from one page */
	cprintf_colored(TEXT_cyan, "%~\n	1.3: For each possible block size, allocate all, except one, blocks from one page\n\n") ;
	{
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801538:	ff 45 e0             	incl   -0x20(%ebp)
  80153b:	83 7d e0 0b          	cmpl   $0xb,-0x20(%ebp)
  80153f:	0f 8e 79 ff ff ff    	jle    8014be <initial_block_allocations+0x23a>
				bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
				if (res == 0) { is_correct = 0; }
			}

		}
		if (is_correct) eval += 30;
  801545:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801549:	74 04                	je     80154f <initial_block_allocations+0x2cb>
  80154b:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)
	}

	//====================================================================//
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
  80154f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801552:	a3 34 72 94 00       	mov    %eax,0x947234
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
  801557:	83 ec 08             	sub    $0x8,%esp
  80155a:	68 e4 52 80 00       	push   $0x8052e4
  80155f:	6a 03                	push   $0x3
  801561:	e8 23 10 00 00       	call   802589 <cprintf_colored>
  801566:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
  801569:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int b = 0; b < numOfAllocBlocks; ++b)
  801570:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  801577:	e9 94 00 00 00       	jmp    801610 <initial_block_allocations+0x38c>
		{
			//check the content of the current block
			int sum = 0;
  80157c:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
			int curSize = BLOCK_SIZE(levelOfEachAllocBlock[b]) - META_DATA_SIZE;
  801583:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801586:	05 00 72 90 00       	add    $0x907200,%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	0f b6 c0             	movzbl %al,%eax
  801590:	ba 01 00 00 00       	mov    $0x1,%edx
  801595:	88 c1                	mov    %al,%cl
  801597:	d3 e2                	shl    %cl,%edx
  801599:	89 d0                	mov    %edx,%eax
  80159b:	83 e8 0a             	sub    $0xa,%eax
  80159e:	89 45 a0             	mov    %eax,-0x60(%ebp)

			for (int i = 0; i < curSize/2; ++i)
  8015a1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
  8015a8:	eb 1b                	jmp    8015c5 <initial_block_allocations+0x341>
			{
				sum += startBlockVAs[b][i] ;
  8015aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8015ad:	8b 14 85 00 72 80 00 	mov    0x807200(,%eax,4),%edx
  8015b4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8015b7:	01 c0                	add    %eax,%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	66 8b 00             	mov    (%eax),%ax
  8015be:	98                   	cwtl   
  8015bf:	01 45 d4             	add    %eax,-0x2c(%ebp)
		{
			//check the content of the current block
			int sum = 0;
			int curSize = BLOCK_SIZE(levelOfEachAllocBlock[b]) - META_DATA_SIZE;

			for (int i = 0; i < curSize/2; ++i)
  8015c2:	ff 45 d0             	incl   -0x30(%ebp)
  8015c5:	8b 45 a0             	mov    -0x60(%ebp),%eax
  8015c8:	89 c2                	mov    %eax,%edx
  8015ca:	c1 ea 1f             	shr    $0x1f,%edx
  8015cd:	01 d0                	add    %edx,%eax
  8015cf:	d1 f8                	sar    %eax
  8015d1:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8015d4:	7f d4                	jg     8015aa <initial_block_allocations+0x326>
			{
				sum += startBlockVAs[b][i] ;
			}
			if (is_correct && sum != b * curSize/2)
  8015d6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015da:	74 31                	je     80160d <initial_block_allocations+0x389>
  8015dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8015df:	0f af 45 a0          	imul   -0x60(%ebp),%eax
  8015e3:	89 c2                	mov    %eax,%edx
  8015e5:	c1 ea 1f             	shr    $0x1f,%edx
  8015e8:	01 d0                	add    %edx,%eax
  8015ea:	d1 f8                	sar    %eax
  8015ec:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8015ef:	74 1c                	je     80160d <initial_block_allocations+0x389>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d wrong content\n", b); }
  8015f1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8015f8:	83 ec 04             	sub    $0x4,%esp
  8015fb:	ff 75 d8             	pushl  -0x28(%ebp)
  8015fe:	68 0b 53 80 00       	push   $0x80530b
  801603:	6a 0c                	push   $0xc
  801605:	e8 7f 0f 00 00       	call   802589 <cprintf_colored>
  80160a:	83 c4 10             	add    $0x10,%esp
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
		is_correct = 1;
		for (int b = 0; b < numOfAllocBlocks; ++b)
  80160d:	ff 45 d8             	incl   -0x28(%ebp)
  801610:	a1 34 72 94 00       	mov    0x947234,%eax
  801615:	39 45 d8             	cmp    %eax,-0x28(%ebp)
  801618:	0f 8c 5e ff ff ff    	jl     80157c <initial_block_allocations+0x2f8>
				sum += startBlockVAs[b][i] ;
			}
			if (is_correct && sum != b * curSize/2)
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d wrong content\n", b); }
		}
		if (is_correct) eval += 20;
  80161e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801622:	74 04                	je     801628 <initial_block_allocations+0x3a4>
  801624:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}
	//====================================================================//
	/*5: Check number of allocated pages */
	cprintf_colored(TEXT_cyan, "%~	1.5: Check number of allocated pages \n\n") ;
  801628:	83 ec 08             	sub    $0x8,%esp
  80162b:	68 20 53 80 00       	push   $0x805320
  801630:	6a 03                	push   $0x3
  801632:	e8 52 0f 00 00       	call   802589 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 37 27 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 4c 53 80 00       	push   $0x80534c
  801667:	6a 0c                	push   $0xc
  801669:	e8 1b 0f 00 00       	call   802589 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 c0 26 00 00       	call   803d39 <sys_calculate_free_frames>
  801679:	29 c3                	sub    %eax,%ebx
  80167b:	89 d8                	mov    %ebx,%eax
  80167d:	89 45 94             	mov    %eax,-0x6c(%ebp)
		int expected =(numOfAllocPages + expectedNumOfTables);
  801680:	a1 30 72 94 00       	mov    0x947230,%eax
  801685:	89 c2                	mov    %eax,%edx
  801687:	8b 45 9c             	mov    -0x64(%ebp),%eax
  80168a:	01 d0                	add    %edx,%eax
  80168c:	89 45 90             	mov    %eax,-0x70(%ebp)
		int extraPages = 1;
  80168f:	c7 45 8c 01 00 00 00 	movl   $0x1,-0x74(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH: Max of 1 extra Buddy page for WS elements*/))
  801696:	8b 55 90             	mov    -0x70(%ebp),%edx
  801699:	8b 45 8c             	mov    -0x74(%ebp),%eax
  80169c:	01 d0                	add    %edx,%eax
  80169e:	83 ec 04             	sub    $0x4,%esp
  8016a1:	50                   	push   %eax
  8016a2:	ff 75 90             	pushl  -0x70(%ebp)
  8016a5:	ff 75 94             	pushl  -0x6c(%ebp)
  8016a8:	e8 8b e9 ff ff       	call   800038 <inRange>
  8016ad:	83 c4 10             	add    $0x10,%esp
  8016b0:	85 c0                	test   %eax,%eax
  8016b2:	75 28                	jne    8016dc <initial_block_allocations+0x458>
		{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Wrong allocation: invalid number of allocated pages! Expected = [%d, %d], Actual = %d\n", expected, expected + extraPages, diff); }
  8016b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8016bb:	8b 55 90             	mov    -0x70(%ebp),%edx
  8016be:	8b 45 8c             	mov    -0x74(%ebp),%eax
  8016c1:	01 d0                	add    %edx,%eax
  8016c3:	83 ec 0c             	sub    $0xc,%esp
  8016c6:	ff 75 94             	pushl  -0x6c(%ebp)
  8016c9:	50                   	push   %eax
  8016ca:	ff 75 90             	pushl  -0x70(%ebp)
  8016cd:	68 b8 53 80 00       	push   $0x8053b8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 b0 0e 00 00       	call   802589 <cprintf_colored>
  8016d9:	83 c4 20             	add    $0x20,%esp
		if (is_correct)	eval += 20;
  8016dc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8016e0:	74 04                	je     8016e6 <initial_block_allocations+0x462>
  8016e2:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}
	return eval;
  8016e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016e9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8016ec:	c9                   	leave  
  8016ed:	c3                   	ret    

008016ee <_main>:
#include <user/tst_malloc_helpers.h>

extern volatile bool printStats;

void _main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	57                   	push   %edi
  8016f2:	81 ec e4 00 00 00    	sub    $0xe4,%esp
	printStats = 0;
  8016f8:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016ff:	00 00 00 
#if USE_KHEAP

	sys_set_uheap_strategy(UHP_PLACE_CUSTOMFIT);
  801702:	83 ec 0c             	sub    $0xc,%esp
  801705:	6a 05                	push   $0x5
  801707:	e8 53 29 00 00       	call   80405f <sys_set_uheap_strategy>
  80170c:	83 c4 10             	add    $0x10,%esp
	 *********************************************************/

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  80170f:	a1 38 72 94 00       	mov    0x947238,%eax
  801714:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80171a:	a1 38 72 94 00       	mov    0x947238,%eax
  80171f:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801725:	39 c2                	cmp    %eax,%edx
  801727:	72 14                	jb     80173d <_main+0x4f>
			panic("InitialWSError1: Please increase the WS size");
  801729:	83 ec 04             	sub    $0x4,%esp
  80172c:	68 10 54 80 00       	push   $0x805410
  801731:	6a 1b                	push   $0x1b
  801733:	68 3d 54 80 00       	push   $0x80543d
  801738:	e8 51 0b 00 00       	call   80228e <_panic>
	}
	/*=================================================*/
	int correct = 1;
  80173d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int eval;
	int expectedNumOfTables;

	//1. Alloc some spaces in PAGE allocator
	cprintf_colored(TEXT_cyan,"%~\n1. Alloc some spaces in PAGE allocator\n");
  801744:	83 ec 08             	sub    $0x8,%esp
  801747:	68 58 54 80 00       	push   $0x805458
  80174c:	6a 03                	push   $0x3
  80174e:	e8 36 0e 00 00       	call   802589 <cprintf_colored>
  801753:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_page_allocations();
  801756:	e8 ab ec ff ff       	call   800406 <initial_page_allocations>
  80175b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if (eval != 100)
  80175e:	83 7d f0 64          	cmpl   $0x64,-0x10(%ebp)
  801762:	74 17                	je     80177b <_main+0x8d>
		{
			cprintf_colored(TEXT_TESTERR_CLR,"initial allocations are not correct!\nplease make sure the the kmalloc test is correct before testing the kfree\n");
  801764:	83 ec 08             	sub    $0x8,%esp
  801767:	68 84 54 80 00       	push   $0x805484
  80176c:	6a 0c                	push   $0xc
  80176e:	e8 16 0e 00 00       	call   802589 <cprintf_colored>
  801773:	83 c4 10             	add    $0x10,%esp
			return ;
  801776:	e9 ae 08 00 00       	jmp    802029 <_main+0x93b>
		}
	}
	eval = 0;
  80177b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	//2. Free some allocations to create initial holes
	cprintf_colored(TEXT_cyan,"%~\n2. Free some allocations to create initial holes [5%]\n");
  801782:	83 ec 08             	sub    $0x8,%esp
  801785:	68 f4 54 80 00       	push   $0x8054f4
  80178a:	6a 03                	push   $0x3
  80178c:	e8 f8 0d 00 00       	call   802589 <cprintf_colored>
  801791:	83 c4 10             	add    $0x10,%esp
	correct = 1;
  801794:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	{
		//3 MB Hole
		correct = freeSpaceInPageAlloc(1, 1);
  80179b:	83 ec 08             	sub    $0x8,%esp
  80179e:	6a 01                	push   $0x1
  8017a0:	6a 01                	push   $0x1
  8017a2:	e8 fa ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017a7:	83 c4 10             	add    $0x10,%esp
  8017aa:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//2nd 4 MB Hole
		correct = freeSpaceInPageAlloc(3, 1);
  8017ad:	83 ec 08             	sub    $0x8,%esp
  8017b0:	6a 01                	push   $0x1
  8017b2:	6a 03                	push   $0x3
  8017b4:	e8 e8 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017b9:	83 c4 10             	add    $0x10,%esp
  8017bc:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//2nd 1 MB Hole
		correct = freeSpaceInPageAlloc(5, 1);
  8017bf:	83 ec 08             	sub    $0x8,%esp
  8017c2:	6a 01                	push   $0x1
  8017c4:	6a 05                	push   $0x5
  8017c6:	e8 d6 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017cb:	83 c4 10             	add    $0x10,%esp
  8017ce:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//2nd 2 MB Hole
		correct = freeSpaceInPageAlloc(7, 1);
  8017d1:	83 ec 08             	sub    $0x8,%esp
  8017d4:	6a 01                	push   $0x1
  8017d6:	6a 07                	push   $0x7
  8017d8:	e8 c4 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017dd:	83 c4 10             	add    $0x10,%esp
  8017e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (correct) eval += 5;
  8017e3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017e7:	74 04                	je     8017ed <_main+0xff>
  8017e9:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  8017ed:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//3. Check content of un-freed spaces
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
  8017f4:	8d 95 18 ff ff ff    	lea    -0xe8(%ebp),%edx
  8017fa:	b9 28 00 00 00       	mov    $0x28,%ecx
  8017ff:	b8 00 00 00 00       	mov    $0x0,%eax
  801804:	89 d7                	mov    %edx,%edi
  801806:	f3 ab                	rep stos %eax,%es:(%edi)
	cprintf_colored(TEXT_cyan,"%~\n3. Check content of un-freed spaces [5%]\n");
  801808:	83 ec 08             	sub    $0x8,%esp
  80180b:	68 30 55 80 00       	push   $0x805530
  801810:	6a 03                	push   $0x3
  801812:	e8 72 0d 00 00       	call   802589 <cprintf_colored>
  801817:	83 c4 10             	add    $0x10,%esp
	{
		for (int i = 0; i < allocIndex; ++i)
  80181a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801821:	e9 c2 00 00 00       	jmp    8018e8 <_main+0x1fa>
		{
			//skip the freed spaces
			if (i == 1 || i == 3 || i == 5 || i == 7)
  801826:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  80182a:	0f 84 b4 00 00 00    	je     8018e4 <_main+0x1f6>
  801830:	83 7d ec 03          	cmpl   $0x3,-0x14(%ebp)
  801834:	0f 84 aa 00 00 00    	je     8018e4 <_main+0x1f6>
  80183a:	83 7d ec 05          	cmpl   $0x5,-0x14(%ebp)
  80183e:	0f 84 a0 00 00 00    	je     8018e4 <_main+0x1f6>
  801844:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801848:	0f 84 96 00 00 00    	je     8018e4 <_main+0x1f6>
				continue;
			char* ptr = (char*)ptr_allocations[i];
  80184e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801851:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801858:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			sums[i] += ptr[0] ;
  80185b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80185e:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801865:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801868:	8a 00                	mov    (%eax),%al
  80186a:	0f be c0             	movsbl %al,%eax
  80186d:	01 c2                	add    %eax,%edx
  80186f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801872:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			sums[i] += ptr[lastIndices[i]] ;
  801879:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80187c:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801883:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801886:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  80188d:	89 c1                	mov    %eax,%ecx
  80188f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801892:	01 c8                	add    %ecx,%eax
  801894:	8a 00                	mov    (%eax),%al
  801896:	0f be c0             	movsbl %al,%eax
  801899:	01 c2                	add    %eax,%edx
  80189b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80189e:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			if (sums[i] != (maxByte + maxByte))
  8018a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018a8:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  8018af:	3d fe 00 00 00       	cmp    $0xfe,%eax
  8018b4:	74 2f                	je     8018e5 <_main+0x1f7>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
  8018b6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8018bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018c0:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  8018c7:	83 ec 0c             	sub    $0xc,%esp
  8018ca:	50                   	push   %eax
  8018cb:	68 fe 00 00 00       	push   $0xfe
  8018d0:	ff 75 ec             	pushl  -0x14(%ebp)
  8018d3:	68 60 55 80 00       	push   $0x805560
  8018d8:	6a 0c                	push   $0xc
  8018da:	e8 aa 0c 00 00       	call   802589 <cprintf_colored>
  8018df:	83 c4 20             	add    $0x20,%esp
  8018e2:	eb 01                	jmp    8018e5 <_main+0x1f7>
	{
		for (int i = 0; i < allocIndex; ++i)
		{
			//skip the freed spaces
			if (i == 1 || i == 3 || i == 5 || i == 7)
				continue;
  8018e4:	90                   	nop

	//3. Check content of un-freed spaces
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
	cprintf_colored(TEXT_cyan,"%~\n3. Check content of un-freed spaces [5%]\n");
	{
		for (int i = 0; i < allocIndex; ++i)
  8018e5:	ff 45 ec             	incl   -0x14(%ebp)
  8018e8:	a1 50 72 94 00       	mov    0x947250,%eax
  8018ed:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8018f0:	0f 8c 30 ff ff ff    	jl     801826 <_main+0x138>
			sums[i] += ptr[lastIndices[i]] ;
			if (sums[i] != (maxByte + maxByte))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
		}
	}
	if (correct) eval += 5;
  8018f6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8018fa:	74 04                	je     801900 <_main+0x212>
  8018fc:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  801900:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//4. Check BREAK
	correct = 1;
  801907:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	uint32 expectedBreak = 0;
  80190e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n4. Check BREAK [5%]\n");
  801915:	83 ec 08             	sub    $0x8,%esp
  801918:	68 99 55 80 00       	push   $0x805599
  80191d:	6a 03                	push   $0x3
  80191f:	e8 65 0c 00 00       	call   802589 <cprintf_colored>
  801924:	83 c4 10             	add    $0x10,%esp
	{
		expectedBreak = ACTUAL_PAGE_ALLOC_START + totalRequestedSize;
  801927:	a1 48 72 94 00       	mov    0x947248,%eax
  80192c:	05 00 00 00 80       	add    $0x80000000,%eax
  801931:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if(uheapPageAllocBreak != expectedBreak)
  801934:	a1 54 72 94 00       	mov    0x947254,%eax
  801939:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80193c:	74 1f                	je     80195d <_main+0x26f>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  80193e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801945:	a1 54 72 94 00       	mov    0x947254,%eax
  80194a:	50                   	push   %eax
  80194b:	ff 75 e0             	pushl  -0x20(%ebp)
  80194e:	68 b4 55 80 00       	push   $0x8055b4
  801953:	6a 0c                	push   $0xc
  801955:	e8 2f 0c 00 00       	call   802589 <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 5;
  80195d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801961:	74 04                	je     801967 <_main+0x279>
  801963:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  801967:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//5. Allocate after kfree [Test CUSTOM FIT]
	uint32 allocIndex,expectedVA, size = 0;
  80196e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n5. Allocate after free [Test CUSTOM FIT] [30%]\n");
  801975:	83 ec 08             	sub    $0x8,%esp
  801978:	68 ec 55 80 00       	push   $0x8055ec
  80197d:	6a 03                	push   $0x3
  80197f:	e8 05 0c 00 00       	call   802589 <cprintf_colored>
  801984:	83 c4 10             	add    $0x10,%esp
	{
		//1 MB [EXACT FIT in 1MB Hole (alloc#5)]
		allocIndex = 14;
  801987:	c7 45 d8 0e 00 00 00 	movl   $0xe,-0x28(%ebp)
		size = 1*Mega - kilo;
  80198e:	c7 45 dc 00 fc 0f 00 	movl   $0xffc00,-0x24(%ebp)
		expectedNumOfTables = 0;
  801995:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80199c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80199f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019a2:	52                   	push   %edx
  8019a3:	6a 01                	push   $0x1
  8019a5:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a8:	50                   	push   %eax
  8019a9:	e8 ab e6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8019ae:	83 c4 10             	add    $0x10,%esp
  8019b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[5] ; //Address of 1MB Hole
  8019b4:	a1 34 70 80 00       	mov    0x807034,%eax
  8019b9:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8019bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019bf:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8019c6:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8019c9:	74 2a                	je     8019f5 <_main+0x307>
  8019cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8019d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019d5:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8019dc:	83 ec 0c             	sub    $0xc,%esp
  8019df:	50                   	push   %eax
  8019e0:	ff 75 d0             	pushl  -0x30(%ebp)
  8019e3:	ff 75 d8             	pushl  -0x28(%ebp)
  8019e6:	68 20 56 80 00       	push   $0x805620
  8019eb:	6a 0c                	push   $0xc
  8019ed:	e8 97 0b 00 00       	call   802589 <cprintf_colored>
  8019f2:	83 c4 20             	add    $0x20,%esp

		//1MB + 4KB [WORST FIT in 4MB Hole (alloc#3)]
		allocIndex = 15;
  8019f5:	c7 45 d8 0f 00 00 00 	movl   $0xf,-0x28(%ebp)
		size = 1*Mega + 4*kilo;
  8019fc:	c7 45 dc 00 10 10 00 	movl   $0x101000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801a03:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801a0a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801a0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a10:	52                   	push   %edx
  801a11:	6a 01                	push   $0x1
  801a13:	ff 75 dc             	pushl  -0x24(%ebp)
  801a16:	50                   	push   %eax
  801a17:	e8 3d e6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801a1c:	83 c4 10             	add    $0x10,%esp
  801a1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[3] ; //Address of 4MB Hole
  801a22:	a1 2c 70 80 00       	mov    0x80702c,%eax
  801a27:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801a2a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a2d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801a34:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801a37:	74 2a                	je     801a63 <_main+0x375>
  801a39:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a40:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a43:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801a4a:	83 ec 0c             	sub    $0xc,%esp
  801a4d:	50                   	push   %eax
  801a4e:	ff 75 d0             	pushl  -0x30(%ebp)
  801a51:	ff 75 d8             	pushl  -0x28(%ebp)
  801a54:	68 20 56 80 00       	push   $0x805620
  801a59:	6a 0c                	push   $0xc
  801a5b:	e8 29 0b 00 00       	call   802589 <cprintf_colored>
  801a60:	83 c4 20             	add    $0x20,%esp

		//3MB - 4KB [EXACT FIT in remaining area of 4MB Hole (alloc#3)]
		allocIndex = 16;
  801a63:	c7 45 d8 10 00 00 00 	movl   $0x10,-0x28(%ebp)
		size = 3*Mega - 4*kilo;
  801a6a:	c7 45 dc 00 f0 2f 00 	movl   $0x2ff000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801a71:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801a78:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801a7b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a7e:	52                   	push   %edx
  801a7f:	6a 01                	push   $0x1
  801a81:	ff 75 dc             	pushl  -0x24(%ebp)
  801a84:	50                   	push   %eax
  801a85:	e8 cf e5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801a8a:	83 c4 10             	add    $0x10,%esp
  801a8d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[3] + 1*Mega + 4*kilo; //1MB.4KB after the Start Address of 4MB Hole
  801a90:	a1 2c 70 80 00       	mov    0x80702c,%eax
  801a95:	05 00 10 10 00       	add    $0x101000,%eax
  801a9a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801a9d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aa0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801aa7:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801aaa:	74 2a                	je     801ad6 <_main+0x3e8>
  801aac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801ab3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ab6:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801abd:	83 ec 0c             	sub    $0xc,%esp
  801ac0:	50                   	push   %eax
  801ac1:	ff 75 d0             	pushl  -0x30(%ebp)
  801ac4:	ff 75 d8             	pushl  -0x28(%ebp)
  801ac7:	68 20 56 80 00       	push   $0x805620
  801acc:	6a 0c                	push   $0xc
  801ace:	e8 b6 0a 00 00       	call   802589 <cprintf_colored>
  801ad3:	83 c4 20             	add    $0x20,%esp

		//1.5 MB [WORST FIT in 3MB Hole (alloc#1)]
		allocIndex = 17;
  801ad6:	c7 45 d8 11 00 00 00 	movl   $0x11,-0x28(%ebp)
		size = 1*Mega + Mega/2;
  801add:	c7 45 dc 00 00 18 00 	movl   $0x180000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801ae4:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801aeb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801aee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801af1:	52                   	push   %edx
  801af2:	6a 01                	push   $0x1
  801af4:	ff 75 dc             	pushl  -0x24(%ebp)
  801af7:	50                   	push   %eax
  801af8:	e8 5c e5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801afd:	83 c4 10             	add    $0x10,%esp
  801b00:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[1] ; //Address of 3MB Hole
  801b03:	a1 24 70 80 00       	mov    0x807024,%eax
  801b08:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801b0b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b0e:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801b15:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801b18:	74 2a                	je     801b44 <_main+0x456>
  801b1a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801b21:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b24:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801b2b:	83 ec 0c             	sub    $0xc,%esp
  801b2e:	50                   	push   %eax
  801b2f:	ff 75 d0             	pushl  -0x30(%ebp)
  801b32:	ff 75 d8             	pushl  -0x28(%ebp)
  801b35:	68 20 56 80 00       	push   $0x805620
  801b3a:	6a 0c                	push   $0xc
  801b3c:	e8 48 0a 00 00       	call   802589 <cprintf_colored>
  801b41:	83 c4 20             	add    $0x20,%esp

		//2.5 MB [EXTEND THE BREAK]
		allocIndex = 18;
  801b44:	c7 45 d8 12 00 00 00 	movl   $0x12,-0x28(%ebp)
		size = 2*Mega + Mega/2;
  801b4b:	c7 45 dc 00 00 28 00 	movl   $0x280000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801b52:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801b59:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801b5c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b5f:	52                   	push   %edx
  801b60:	6a 01                	push   $0x1
  801b62:	ff 75 dc             	pushl  -0x24(%ebp)
  801b65:	50                   	push   %eax
  801b66:	e8 ee e4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801b6b:	83 c4 10             	add    $0x10,%esp
  801b6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = expectedBreak ;
  801b71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b74:	89 45 d0             	mov    %eax,-0x30(%ebp)
		expectedBreak += ROUNDUP(size, PAGE_SIZE);
  801b77:	c7 45 cc 00 10 00 00 	movl   $0x1000,-0x34(%ebp)
  801b7e:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801b81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b84:	01 d0                	add    %edx,%eax
  801b86:	48                   	dec    %eax
  801b87:	89 45 c8             	mov    %eax,-0x38(%ebp)
  801b8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b8d:	ba 00 00 00 00       	mov    $0x0,%edx
  801b92:	f7 75 cc             	divl   -0x34(%ebp)
  801b95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b98:	29 d0                	sub    %edx,%eax
  801b9a:	01 45 e0             	add    %eax,-0x20(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA))
  801b9d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801ba7:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801baa:	74 2a                	je     801bd6 <_main+0x4e8>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801bac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801bb3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bb6:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801bbd:	83 ec 0c             	sub    $0xc,%esp
  801bc0:	50                   	push   %eax
  801bc1:	ff 75 d0             	pushl  -0x30(%ebp)
  801bc4:	ff 75 d8             	pushl  -0x28(%ebp)
  801bc7:	68 20 56 80 00       	push   $0x805620
  801bcc:	6a 0c                	push   $0xc
  801bce:	e8 b6 09 00 00       	call   802589 <cprintf_colored>
  801bd3:	83 c4 20             	add    $0x20,%esp
		if(uheapPageAllocBreak != expectedBreak)
  801bd6:	a1 54 72 94 00       	mov    0x947254,%eax
  801bdb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801bde:	74 1f                	je     801bff <_main+0x511>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  801be0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801be7:	a1 54 72 94 00       	mov    0x947254,%eax
  801bec:	50                   	push   %eax
  801bed:	ff 75 e0             	pushl  -0x20(%ebp)
  801bf0:	68 b4 55 80 00       	push   $0x8055b4
  801bf5:	6a 0c                	push   $0xc
  801bf7:	e8 8d 09 00 00       	call   802589 <cprintf_colored>
  801bfc:	83 c4 10             	add    $0x10,%esp

		//Insufficient space
		allocIndex = 19;
  801bff:	c7 45 d8 13 00 00 00 	movl   $0x13,-0x28(%ebp)
		expectedVA = 0;
  801c06:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801c0d:	e8 27 21 00 00       	call   803d39 <sys_calculate_free_frames>
  801c12:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskFrames = (int)sys_pf_calculate_allocated_pages() ;
  801c15:	e8 6a 21 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  801c1a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - expectedBreak ;
  801c1d:	b8 00 00 00 20       	mov    $0x20000000,%eax
  801c22:	2b 45 e0             	sub    -0x20(%ebp),%eax
  801c25:	89 45 bc             	mov    %eax,-0x44(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  801c28:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c2b:	40                   	inc    %eax
  801c2c:	83 ec 0c             	sub    $0xc,%esp
  801c2f:	50                   	push   %eax
  801c30:	e8 19 1a 00 00       	call   80364e <malloc>
  801c35:	83 c4 10             	add    $0x10,%esp
  801c38:	89 c2                	mov    %eax,%edx
  801c3a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c3d:	89 14 85 20 70 80 00 	mov    %edx,0x807020(,%eax,4)
		if (ptr_allocations[allocIndex] != NULL)
  801c44:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c47:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801c4e:	85 c0                	test   %eax,%eax
  801c50:	74 1c                	je     801c6e <_main+0x580>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  801c52:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801c59:	83 ec 04             	sub    $0x4,%esp
  801c5c:	ff 75 d8             	pushl  -0x28(%ebp)
  801c5f:	68 70 56 80 00       	push   $0x805670
  801c64:	6a 0c                	push   $0xc
  801c66:	e8 1e 09 00 00       	call   802589 <cprintf_colored>
  801c6b:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskFrames) != 0)
  801c6e:	e8 11 21 00 00       	call   803d84 <sys_pf_calculate_allocated_pages>
  801c73:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  801c76:	74 1c                	je     801c94 <_main+0x5a6>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  801c78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801c7f:	83 ec 04             	sub    $0x4,%esp
  801c82:	ff 75 d8             	pushl  -0x28(%ebp)
  801c85:	68 a8 56 80 00       	push   $0x8056a8
  801c8a:	6a 0c                	push   $0xc
  801c8c:	e8 f8 08 00 00       	call   802589 <cprintf_colored>
  801c91:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0)
  801c94:	e8 a0 20 00 00       	call   803d39 <sys_calculate_free_frames>
  801c99:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801c9c:	74 1c                	je     801cba <_main+0x5cc>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  801c9e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801ca5:	83 ec 04             	sub    $0x4,%esp
  801ca8:	ff 75 d8             	pushl  -0x28(%ebp)
  801cab:	68 18 57 80 00       	push   $0x805718
  801cb0:	6a 0c                	push   $0xc
  801cb2:	e8 d2 08 00 00       	call   802589 <cprintf_colored>
  801cb7:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval+=30;
  801cba:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cbe:	74 04                	je     801cc4 <_main+0x5d6>
  801cc0:	83 45 f0 1e          	addl   $0x1e,-0x10(%ebp)
	correct = 1;
  801cc4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//6. Check content of newly allocated spaces
	cprintf_colored(TEXT_cyan,"%~\n6. Check content of newly allocated spaces [10%]\n");
  801ccb:	83 ec 08             	sub    $0x8,%esp
  801cce:	68 60 57 80 00       	push   $0x805760
  801cd3:	6a 03                	push   $0x3
  801cd5:	e8 af 08 00 00       	call   802589 <cprintf_colored>
  801cda:	83 c4 10             	add    $0x10,%esp
	{
		for (int i = 14; i < allocIndex; ++i)
  801cdd:	c7 45 e8 0e 00 00 00 	movl   $0xe,-0x18(%ebp)
  801ce4:	e9 97 00 00 00       	jmp    801d80 <_main+0x692>
		{
			char* ptr = (char*)ptr_allocations[i];
  801ce9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cec:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801cf3:	89 45 b8             	mov    %eax,-0x48(%ebp)
			sums[i] += ptr[0] ;
  801cf6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf9:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801d00:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d03:	8a 00                	mov    (%eax),%al
  801d05:	0f be c0             	movsbl %al,%eax
  801d08:	01 c2                	add    %eax,%edx
  801d0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0d:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			sums[i] += ptr[lastIndices[i]] ;
  801d14:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d17:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801d1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d21:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  801d28:	89 c1                	mov    %eax,%ecx
  801d2a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d2d:	01 c8                	add    %ecx,%eax
  801d2f:	8a 00                	mov    (%eax),%al
  801d31:	0f be c0             	movsbl %al,%eax
  801d34:	01 c2                	add    %eax,%edx
  801d36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d39:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			if (sums[i] != (maxByte + maxByte))
  801d40:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d43:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  801d4a:	3d fe 00 00 00       	cmp    $0xfe,%eax
  801d4f:	74 2c                	je     801d7d <_main+0x68f>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
  801d51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801d58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d5b:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  801d62:	83 ec 0c             	sub    $0xc,%esp
  801d65:	50                   	push   %eax
  801d66:	68 fe 00 00 00       	push   $0xfe
  801d6b:	ff 75 e8             	pushl  -0x18(%ebp)
  801d6e:	68 60 55 80 00       	push   $0x805560
  801d73:	6a 0c                	push   $0xc
  801d75:	e8 0f 08 00 00       	call   802589 <cprintf_colored>
  801d7a:	83 c4 20             	add    $0x20,%esp
	correct = 1;

	//6. Check content of newly allocated spaces
	cprintf_colored(TEXT_cyan,"%~\n6. Check content of newly allocated spaces [10%]\n");
	{
		for (int i = 14; i < allocIndex; ++i)
  801d7d:	ff 45 e8             	incl   -0x18(%ebp)
  801d80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d83:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801d86:	0f 82 5d ff ff ff    	jb     801ce9 <_main+0x5fb>
			sums[i] += ptr[lastIndices[i]] ;
			if (sums[i] != (maxByte + maxByte))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
		}
	}
	if (correct) eval += 10;
  801d8c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d90:	74 04                	je     801d96 <_main+0x6a8>
  801d92:	83 45 f0 0a          	addl   $0xa,-0x10(%ebp)
	correct = 1;
  801d96:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//7. Free some allocations to create MERGED holes
	correct = 1;
  801d9d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n7. Free some allocations to create MERGED holes [5%]\n");
  801da4:	83 ec 08             	sub    $0x8,%esp
  801da7:	68 98 57 80 00       	push   $0x805798
  801dac:	6a 03                	push   $0x3
  801dae:	e8 d6 07 00 00       	call   802589 <cprintf_colored>
  801db3:	83 c4 10             	add    $0x10,%esp
	{
		//Free new 3MB allocation inside the 4MB Hole
		correct = freeSpaceInPageAlloc(16,1);
  801db6:	83 ec 08             	sub    $0x8,%esp
  801db9:	6a 01                	push   $0x1
  801dbb:	6a 10                	push   $0x10
  801dbd:	e8 df e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801dc2:	83 c4 10             	add    $0x10,%esp
  801dc5:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free new 1MB allocation at the beginning of the 4MB Hole (should be MERGED with next 3MB) => 4MB HOLE
		correct = freeSpaceInPageAlloc(15,1);
  801dc8:	83 ec 08             	sub    $0x8,%esp
  801dcb:	6a 01                	push   $0x1
  801dcd:	6a 0f                	push   $0xf
  801dcf:	e8 cd e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801dd4:	83 c4 10             	add    $0x10,%esp
  801dd7:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free new 1MB allocation at the beginning of the 3MB Hole (should be MERGED with next 1.5MB) => 3MB HOLE
		correct = freeSpaceInPageAlloc(17,1);
  801dda:	83 ec 08             	sub    $0x8,%esp
  801ddd:	6a 01                	push   $0x1
  801ddf:	6a 11                	push   $0x11
  801de1:	e8 bb e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801de6:	83 c4 10             	add    $0x10,%esp
  801de9:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free new 1MB allocation at the 1MB Hole (NO MERGED)
		correct = freeSpaceInPageAlloc(14,1);
  801dec:	83 ec 08             	sub    $0x8,%esp
  801def:	6a 01                	push   $0x1
  801df1:	6a 0e                	push   $0xe
  801df3:	e8 a9 e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801df8:	83 c4 10             	add    $0x10,%esp
  801dfb:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free original 3rd 1MB allocation (should be MERGED with next 2MB hole and the prev 1MB hole) => 4MB HOLE
		correct = freeSpaceInPageAlloc(6,1);
  801dfe:	83 ec 08             	sub    $0x8,%esp
  801e01:	6a 01                	push   $0x1
  801e03:	6a 06                	push   $0x6
  801e05:	e8 97 e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801e0a:	83 c4 10             	add    $0x10,%esp
  801e0d:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free original last 2MB allocation (should be MERGED with the prev 4MB created hole) => 6MB HOLE
		correct = freeSpaceInPageAlloc(8,1);
  801e10:	83 ec 08             	sub    $0x8,%esp
  801e13:	6a 01                	push   $0x1
  801e15:	6a 08                	push   $0x8
  801e17:	e8 85 e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801e1c:	83 c4 10             	add    $0x10,%esp
  801e1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (correct) eval += 5;
  801e22:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e26:	74 04                	je     801e2c <_main+0x73e>
  801e28:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  801e2c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//8. Allocate after kfree [Test CUSTOM FIT in MERGED FREE SPACES]
	cprintf_colored(TEXT_cyan,"%~\n8. Allocate after free [Test CUSTOM FIT in MERGED FREE SPACES] [40%]\n");
  801e33:	83 ec 08             	sub    $0x8,%esp
  801e36:	68 d4 57 80 00       	push   $0x8057d4
  801e3b:	6a 03                	push   $0x3
  801e3d:	e8 47 07 00 00       	call   802589 <cprintf_colored>
  801e42:	83 c4 10             	add    $0x10,%esp
	{
		//3 MB [EXACT FIT in 3MB Hole]
		allocIndex = 20;
  801e45:	c7 45 d8 14 00 00 00 	movl   $0x14,-0x28(%ebp)
		size = 3*Mega - kilo;
  801e4c:	c7 45 dc 00 fc 2f 00 	movl   $0x2ffc00,-0x24(%ebp)
		expectedNumOfTables = 0;
  801e53:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801e5a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801e5d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e60:	52                   	push   %edx
  801e61:	6a 01                	push   $0x1
  801e63:	ff 75 dc             	pushl  -0x24(%ebp)
  801e66:	50                   	push   %eax
  801e67:	e8 ed e1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801e6c:	83 c4 10             	add    $0x10,%esp
  801e6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[1] ; //Address of 3MB Hole
  801e72:	a1 24 70 80 00       	mov    0x807024,%eax
  801e77:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801e7a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e7d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801e84:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801e87:	74 2a                	je     801eb3 <_main+0x7c5>
  801e89:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801e90:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e93:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801e9a:	83 ec 0c             	sub    $0xc,%esp
  801e9d:	50                   	push   %eax
  801e9e:	ff 75 d0             	pushl  -0x30(%ebp)
  801ea1:	ff 75 d8             	pushl  -0x28(%ebp)
  801ea4:	68 20 56 80 00       	push   $0x805620
  801ea9:	6a 0c                	push   $0xc
  801eab:	e8 d9 06 00 00       	call   802589 <cprintf_colored>
  801eb0:	83 c4 20             	add    $0x20,%esp

		//3 MB [WORST FIT in 6MB Hole]
		allocIndex = 21;
  801eb3:	c7 45 d8 15 00 00 00 	movl   $0x15,-0x28(%ebp)
		size = 3*Mega - kilo;
  801eba:	c7 45 dc 00 fc 2f 00 	movl   $0x2ffc00,-0x24(%ebp)
		expectedNumOfTables = 0;
  801ec1:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801ec8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801ecb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ece:	52                   	push   %edx
  801ecf:	6a 01                	push   $0x1
  801ed1:	ff 75 dc             	pushl  -0x24(%ebp)
  801ed4:	50                   	push   %eax
  801ed5:	e8 7f e1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801eda:	83 c4 10             	add    $0x10,%esp
  801edd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[5] ; //Address of 6MB Hole
  801ee0:	a1 34 70 80 00       	mov    0x807034,%eax
  801ee5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801ee8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801eeb:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801ef2:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801ef5:	74 2a                	je     801f21 <_main+0x833>
  801ef7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801efe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f01:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801f08:	83 ec 0c             	sub    $0xc,%esp
  801f0b:	50                   	push   %eax
  801f0c:	ff 75 d0             	pushl  -0x30(%ebp)
  801f0f:	ff 75 d8             	pushl  -0x28(%ebp)
  801f12:	68 20 56 80 00       	push   $0x805620
  801f17:	6a 0c                	push   $0xc
  801f19:	e8 6b 06 00 00       	call   802589 <cprintf_colored>
  801f1e:	83 c4 20             	add    $0x20,%esp

		//3MB - 4KB [WORST FIT in 4MB Hole]
		allocIndex = 22;
  801f21:	c7 45 d8 16 00 00 00 	movl   $0x16,-0x28(%ebp)
		size = 3*Mega - 4*kilo;
  801f28:	c7 45 dc 00 f0 2f 00 	movl   $0x2ff000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801f2f:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801f36:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f39:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f3c:	52                   	push   %edx
  801f3d:	6a 01                	push   $0x1
  801f3f:	ff 75 dc             	pushl  -0x24(%ebp)
  801f42:	50                   	push   %eax
  801f43:	e8 11 e1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801f48:	83 c4 10             	add    $0x10,%esp
  801f4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[3] ; //Address of 4MB Hole
  801f4e:	a1 2c 70 80 00       	mov    0x80702c,%eax
  801f53:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801f56:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f59:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801f60:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801f63:	74 2a                	je     801f8f <_main+0x8a1>
  801f65:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801f6c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f6f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801f76:	83 ec 0c             	sub    $0xc,%esp
  801f79:	50                   	push   %eax
  801f7a:	ff 75 d0             	pushl  -0x30(%ebp)
  801f7d:	ff 75 d8             	pushl  -0x28(%ebp)
  801f80:	68 20 56 80 00       	push   $0x805620
  801f85:	6a 0c                	push   $0xc
  801f87:	e8 fd 05 00 00       	call   802589 <cprintf_colored>
  801f8c:	83 c4 20             	add    $0x20,%esp

		//3 MB [EXACT FIT in remaining of 6MB Hole]
		allocIndex = 23;
  801f8f:	c7 45 d8 17 00 00 00 	movl   $0x17,-0x28(%ebp)
		size = 3*Mega;
  801f96:	c7 45 dc 00 00 30 00 	movl   $0x300000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801f9d:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801fa4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801fa7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801faa:	52                   	push   %edx
  801fab:	6a 01                	push   $0x1
  801fad:	ff 75 dc             	pushl  -0x24(%ebp)
  801fb0:	50                   	push   %eax
  801fb1:	e8 a3 e0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801fb6:	83 c4 10             	add    $0x10,%esp
  801fb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[5] + 3*Mega ; //3MB after the start address of 6MB Hole
  801fbc:	a1 34 70 80 00       	mov    0x807034,%eax
  801fc1:	05 00 00 30 00       	add    $0x300000,%eax
  801fc6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801fc9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fcc:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801fd3:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801fd6:	74 2a                	je     802002 <_main+0x914>
  801fd8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801fdf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fe2:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801fe9:	83 ec 0c             	sub    $0xc,%esp
  801fec:	50                   	push   %eax
  801fed:	ff 75 d0             	pushl  -0x30(%ebp)
  801ff0:	ff 75 d8             	pushl  -0x28(%ebp)
  801ff3:	68 20 56 80 00       	push   $0x805620
  801ff8:	6a 0c                	push   $0xc
  801ffa:	e8 8a 05 00 00       	call   802589 <cprintf_colored>
  801fff:	83 c4 20             	add    $0x20,%esp
	}
	if (correct) eval += 40;
  802002:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802006:	74 04                	je     80200c <_main+0x91e>
  802008:	83 45 f0 28          	addl   $0x28,-0x10(%ebp)
	correct = 1;
  80200c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)


	cprintf_colored(TEXT_light_green, "%~\ntest CUSTOM FIT (1) [PAGE ALLOCATOR] completed. Eval = %d\n\n", eval);
  802013:	83 ec 04             	sub    $0x4,%esp
  802016:	ff 75 f0             	pushl  -0x10(%ebp)
  802019:	68 20 58 80 00       	push   $0x805820
  80201e:	6a 0a                	push   $0xa
  802020:	e8 64 05 00 00       	call   802589 <cprintf_colored>
  802025:	83 c4 10             	add    $0x10,%esp

	return;
  802028:	90                   	nop
#endif
}
  802029:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80202c:	c9                   	leave  
  80202d:	c3                   	ret    

0080202e <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80202e:	55                   	push   %ebp
  80202f:	89 e5                	mov    %esp,%ebp
  802031:	57                   	push   %edi
  802032:	56                   	push   %esi
  802033:	53                   	push   %ebx
  802034:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80203a:	e8 c2 1e 00 00       	call   803f01 <sys_getenvindex>
  80203f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  802042:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802045:	89 d0                	mov    %edx,%eax
  802047:	c1 e0 03             	shl    $0x3,%eax
  80204a:	01 d0                	add    %edx,%eax
  80204c:	c1 e0 07             	shl    $0x7,%eax
  80204f:	29 d0                	sub    %edx,%eax
  802051:	c1 e0 02             	shl    $0x2,%eax
  802054:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  802059:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80205e:	a1 38 72 94 00       	mov    0x947238,%eax
  802063:	8a 40 10             	mov    0x10(%eax),%al
  802066:	84 c0                	test   %al,%al
  802068:	74 0d                	je     802077 <libmain+0x49>
		binaryname = myEnv->prog_name;
  80206a:	a1 38 72 94 00       	mov    0x947238,%eax
  80206f:	83 c0 10             	add    $0x10,%eax
  802072:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  802077:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80207b:	7e 0a                	jle    802087 <libmain+0x59>
		binaryname = argv[0];
  80207d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802080:	8b 00                	mov    (%eax),%eax
  802082:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  802087:	83 ec 08             	sub    $0x8,%esp
  80208a:	ff 75 0c             	pushl  0xc(%ebp)
  80208d:	ff 75 08             	pushl  0x8(%ebp)
  802090:	e8 59 f6 ff ff       	call   8016ee <_main>
  802095:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  802098:	a1 00 70 80 00       	mov    0x807000,%eax
  80209d:	85 c0                	test   %eax,%eax
  80209f:	0f 84 b7 01 00 00    	je     80225c <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8020a5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8020ab:	bb 9c 59 80 00       	mov    $0x80599c,%ebx
  8020b0:	ba 0e 00 00 00       	mov    $0xe,%edx
  8020b5:	89 c7                	mov    %eax,%edi
  8020b7:	89 de                	mov    %ebx,%esi
  8020b9:	89 d1                	mov    %edx,%ecx
  8020bb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8020bd:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8020c3:	b9 56 00 00 00       	mov    $0x56,%ecx
  8020c8:	b0 00                	mov    $0x0,%al
  8020ca:	89 d7                	mov    %edx,%edi
  8020cc:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8020ce:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8020d5:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8020d8:	83 ec 08             	sub    $0x8,%esp
  8020db:	50                   	push   %eax
  8020dc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8020e2:	50                   	push   %eax
  8020e3:	e8 19 20 00 00       	call   804101 <sys_utilities>
  8020e8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8020eb:	e8 99 1b 00 00       	call   803c89 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8020f0:	83 ec 0c             	sub    $0xc,%esp
  8020f3:	68 78 58 80 00       	push   $0x805878
  8020f8:	e8 5f 04 00 00       	call   80255c <cprintf>
  8020fd:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  802100:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802103:	85 c0                	test   %eax,%eax
  802105:	74 58                	je     80215f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  802107:	e8 13 20 00 00       	call   80411f <sys_get_optimal_num_faults>
  80210c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80210f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  802115:	bb 00 5a 80 00       	mov    $0x805a00,%ebx
  80211a:	ba 11 00 00 00       	mov    $0x11,%edx
  80211f:	89 c7                	mov    %eax,%edi
  802121:	89 de                	mov    %ebx,%esi
  802123:	89 d1                	mov    %edx,%ecx
  802125:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  802127:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80212a:	b9 53 00 00 00       	mov    $0x53,%ecx
  80212f:	b0 00                	mov    $0x0,%al
  802131:	89 d7                	mov    %edx,%edi
  802133:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  802135:	83 ec 08             	sub    $0x8,%esp
  802138:	ff 75 dc             	pushl  -0x24(%ebp)
  80213b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  802141:	50                   	push   %eax
  802142:	e8 ba 1f 00 00       	call   804101 <sys_utilities>
  802147:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80214a:	83 ec 08             	sub    $0x8,%esp
  80214d:	ff 75 dc             	pushl  -0x24(%ebp)
  802150:	68 a0 58 80 00       	push   $0x8058a0
  802155:	e8 02 04 00 00       	call   80255c <cprintf>
  80215a:	83 c4 10             	add    $0x10,%esp
  80215d:	eb 59                	jmp    8021b8 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80215f:	a1 38 72 94 00       	mov    0x947238,%eax
  802164:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80216a:	a1 38 72 94 00       	mov    0x947238,%eax
  80216f:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  802175:	83 ec 04             	sub    $0x4,%esp
  802178:	52                   	push   %edx
  802179:	50                   	push   %eax
  80217a:	68 c4 58 80 00       	push   $0x8058c4
  80217f:	e8 d8 03 00 00       	call   80255c <cprintf>
  802184:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  802187:	a1 38 72 94 00       	mov    0x947238,%eax
  80218c:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  802192:	a1 38 72 94 00       	mov    0x947238,%eax
  802197:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  80219d:	a1 38 72 94 00       	mov    0x947238,%eax
  8021a2:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8021a8:	51                   	push   %ecx
  8021a9:	52                   	push   %edx
  8021aa:	50                   	push   %eax
  8021ab:	68 ec 58 80 00       	push   $0x8058ec
  8021b0:	e8 a7 03 00 00       	call   80255c <cprintf>
  8021b5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8021b8:	a1 38 72 94 00       	mov    0x947238,%eax
  8021bd:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8021c3:	83 ec 08             	sub    $0x8,%esp
  8021c6:	50                   	push   %eax
  8021c7:	68 44 59 80 00       	push   $0x805944
  8021cc:	e8 8b 03 00 00       	call   80255c <cprintf>
  8021d1:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8021d4:	83 ec 0c             	sub    $0xc,%esp
  8021d7:	68 58 59 80 00       	push   $0x805958
  8021dc:	e8 7b 03 00 00       	call   80255c <cprintf>
  8021e1:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8021e4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8021eb:	eb 28                	jmp    802215 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8021ed:	a1 38 72 94 00       	mov    0x947238,%eax
  8021f2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8021f5:	81 c2 74 04 00 00    	add    $0x474,%edx
  8021fb:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8021fe:	83 ec 04             	sub    $0x4,%esp
  802201:	50                   	push   %eax
  802202:	ff 75 e4             	pushl  -0x1c(%ebp)
  802205:	68 6f 59 80 00       	push   $0x80596f
  80220a:	e8 4d 03 00 00       	call   80255c <cprintf>
  80220f:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  802212:	ff 45 e4             	incl   -0x1c(%ebp)
  802215:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802219:	7e d2                	jle    8021ed <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80221b:	83 ec 0c             	sub    $0xc,%esp
  80221e:	68 7e 59 80 00       	push   $0x80597e
  802223:	e8 34 03 00 00       	call   80255c <cprintf>
  802228:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80222b:	a1 38 72 94 00       	mov    0x947238,%eax
  802230:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  802236:	83 ec 08             	sub    $0x8,%esp
  802239:	50                   	push   %eax
  80223a:	68 82 59 80 00       	push   $0x805982
  80223f:	e8 18 03 00 00       	call   80255c <cprintf>
  802244:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  802247:	83 ec 0c             	sub    $0xc,%esp
  80224a:	68 78 58 80 00       	push   $0x805878
  80224f:	e8 08 03 00 00       	call   80255c <cprintf>
  802254:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  802257:	e8 47 1a 00 00       	call   803ca3 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80225c:	e8 1f 00 00 00       	call   802280 <exit>
}
  802261:	90                   	nop
  802262:	8d 65 f4             	lea    -0xc(%ebp),%esp
  802265:	5b                   	pop    %ebx
  802266:	5e                   	pop    %esi
  802267:	5f                   	pop    %edi
  802268:	5d                   	pop    %ebp
  802269:	c3                   	ret    

0080226a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80226a:	55                   	push   %ebp
  80226b:	89 e5                	mov    %esp,%ebp
  80226d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  802270:	83 ec 0c             	sub    $0xc,%esp
  802273:	6a 00                	push   $0x0
  802275:	e8 53 1c 00 00       	call   803ecd <sys_destroy_env>
  80227a:	83 c4 10             	add    $0x10,%esp
}
  80227d:	90                   	nop
  80227e:	c9                   	leave  
  80227f:	c3                   	ret    

00802280 <exit>:

void
exit(void)
{
  802280:	55                   	push   %ebp
  802281:	89 e5                	mov    %esp,%ebp
  802283:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  802286:	e8 a8 1c 00 00       	call   803f33 <sys_exit_env>
}
  80228b:	90                   	nop
  80228c:	c9                   	leave  
  80228d:	c3                   	ret    

0080228e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80228e:	55                   	push   %ebp
  80228f:	89 e5                	mov    %esp,%ebp
  802291:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802294:	8d 45 10             	lea    0x10(%ebp),%eax
  802297:	83 c0 04             	add    $0x4,%eax
  80229a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80229d:	a1 28 73 94 00       	mov    0x947328,%eax
  8022a2:	85 c0                	test   %eax,%eax
  8022a4:	74 16                	je     8022bc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8022a6:	a1 28 73 94 00       	mov    0x947328,%eax
  8022ab:	83 ec 08             	sub    $0x8,%esp
  8022ae:	50                   	push   %eax
  8022af:	68 64 5a 80 00       	push   $0x805a64
  8022b4:	e8 a3 02 00 00       	call   80255c <cprintf>
  8022b9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8022bc:	a1 04 70 80 00       	mov    0x807004,%eax
  8022c1:	83 ec 0c             	sub    $0xc,%esp
  8022c4:	ff 75 0c             	pushl  0xc(%ebp)
  8022c7:	ff 75 08             	pushl  0x8(%ebp)
  8022ca:	50                   	push   %eax
  8022cb:	68 6c 5a 80 00       	push   $0x805a6c
  8022d0:	6a 74                	push   $0x74
  8022d2:	e8 b2 02 00 00       	call   802589 <cprintf_colored>
  8022d7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8022da:	8b 45 10             	mov    0x10(%ebp),%eax
  8022dd:	83 ec 08             	sub    $0x8,%esp
  8022e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8022e3:	50                   	push   %eax
  8022e4:	e8 04 02 00 00       	call   8024ed <vcprintf>
  8022e9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8022ec:	83 ec 08             	sub    $0x8,%esp
  8022ef:	6a 00                	push   $0x0
  8022f1:	68 94 5a 80 00       	push   $0x805a94
  8022f6:	e8 f2 01 00 00       	call   8024ed <vcprintf>
  8022fb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8022fe:	e8 7d ff ff ff       	call   802280 <exit>

	// should not return here
	while (1) ;
  802303:	eb fe                	jmp    802303 <_panic+0x75>

00802305 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802305:	55                   	push   %ebp
  802306:	89 e5                	mov    %esp,%ebp
  802308:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80230b:	a1 38 72 94 00       	mov    0x947238,%eax
  802310:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802316:	8b 45 0c             	mov    0xc(%ebp),%eax
  802319:	39 c2                	cmp    %eax,%edx
  80231b:	74 14                	je     802331 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80231d:	83 ec 04             	sub    $0x4,%esp
  802320:	68 98 5a 80 00       	push   $0x805a98
  802325:	6a 26                	push   $0x26
  802327:	68 e4 5a 80 00       	push   $0x805ae4
  80232c:	e8 5d ff ff ff       	call   80228e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802331:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802338:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80233f:	e9 c5 00 00 00       	jmp    802409 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802344:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802347:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80234e:	8b 45 08             	mov    0x8(%ebp),%eax
  802351:	01 d0                	add    %edx,%eax
  802353:	8b 00                	mov    (%eax),%eax
  802355:	85 c0                	test   %eax,%eax
  802357:	75 08                	jne    802361 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802359:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80235c:	e9 a5 00 00 00       	jmp    802406 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802361:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802368:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80236f:	eb 69                	jmp    8023da <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802371:	a1 38 72 94 00       	mov    0x947238,%eax
  802376:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80237c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80237f:	89 d0                	mov    %edx,%eax
  802381:	01 c0                	add    %eax,%eax
  802383:	01 d0                	add    %edx,%eax
  802385:	c1 e0 03             	shl    $0x3,%eax
  802388:	01 c8                	add    %ecx,%eax
  80238a:	8a 40 04             	mov    0x4(%eax),%al
  80238d:	84 c0                	test   %al,%al
  80238f:	75 46                	jne    8023d7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802391:	a1 38 72 94 00       	mov    0x947238,%eax
  802396:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80239c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80239f:	89 d0                	mov    %edx,%eax
  8023a1:	01 c0                	add    %eax,%eax
  8023a3:	01 d0                	add    %edx,%eax
  8023a5:	c1 e0 03             	shl    $0x3,%eax
  8023a8:	01 c8                	add    %ecx,%eax
  8023aa:	8b 00                	mov    (%eax),%eax
  8023ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8023af:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023b2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8023b7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8023b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023bc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8023c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c6:	01 c8                	add    %ecx,%eax
  8023c8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8023ca:	39 c2                	cmp    %eax,%edx
  8023cc:	75 09                	jne    8023d7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8023ce:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8023d5:	eb 15                	jmp    8023ec <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8023d7:	ff 45 e8             	incl   -0x18(%ebp)
  8023da:	a1 38 72 94 00       	mov    0x947238,%eax
  8023df:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8023e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e8:	39 c2                	cmp    %eax,%edx
  8023ea:	77 85                	ja     802371 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8023ec:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023f0:	75 14                	jne    802406 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8023f2:	83 ec 04             	sub    $0x4,%esp
  8023f5:	68 f0 5a 80 00       	push   $0x805af0
  8023fa:	6a 3a                	push   $0x3a
  8023fc:	68 e4 5a 80 00       	push   $0x805ae4
  802401:	e8 88 fe ff ff       	call   80228e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802406:	ff 45 f0             	incl   -0x10(%ebp)
  802409:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80240c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80240f:	0f 8c 2f ff ff ff    	jl     802344 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802415:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80241c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802423:	eb 26                	jmp    80244b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802425:	a1 38 72 94 00       	mov    0x947238,%eax
  80242a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802430:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802433:	89 d0                	mov    %edx,%eax
  802435:	01 c0                	add    %eax,%eax
  802437:	01 d0                	add    %edx,%eax
  802439:	c1 e0 03             	shl    $0x3,%eax
  80243c:	01 c8                	add    %ecx,%eax
  80243e:	8a 40 04             	mov    0x4(%eax),%al
  802441:	3c 01                	cmp    $0x1,%al
  802443:	75 03                	jne    802448 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802445:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802448:	ff 45 e0             	incl   -0x20(%ebp)
  80244b:	a1 38 72 94 00       	mov    0x947238,%eax
  802450:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802456:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802459:	39 c2                	cmp    %eax,%edx
  80245b:	77 c8                	ja     802425 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80245d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802460:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802463:	74 14                	je     802479 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802465:	83 ec 04             	sub    $0x4,%esp
  802468:	68 44 5b 80 00       	push   $0x805b44
  80246d:	6a 44                	push   $0x44
  80246f:	68 e4 5a 80 00       	push   $0x805ae4
  802474:	e8 15 fe ff ff       	call   80228e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802479:	90                   	nop
  80247a:	c9                   	leave  
  80247b:	c3                   	ret    

0080247c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80247c:	55                   	push   %ebp
  80247d:	89 e5                	mov    %esp,%ebp
  80247f:	53                   	push   %ebx
  802480:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  802483:	8b 45 0c             	mov    0xc(%ebp),%eax
  802486:	8b 00                	mov    (%eax),%eax
  802488:	8d 48 01             	lea    0x1(%eax),%ecx
  80248b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80248e:	89 0a                	mov    %ecx,(%edx)
  802490:	8b 55 08             	mov    0x8(%ebp),%edx
  802493:	88 d1                	mov    %dl,%cl
  802495:	8b 55 0c             	mov    0xc(%ebp),%edx
  802498:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80249c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80249f:	8b 00                	mov    (%eax),%eax
  8024a1:	3d ff 00 00 00       	cmp    $0xff,%eax
  8024a6:	75 30                	jne    8024d8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8024a8:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  8024ae:	a0 40 72 94 00       	mov    0x947240,%al
  8024b3:	0f b6 c0             	movzbl %al,%eax
  8024b6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024b9:	8b 09                	mov    (%ecx),%ecx
  8024bb:	89 cb                	mov    %ecx,%ebx
  8024bd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024c0:	83 c1 08             	add    $0x8,%ecx
  8024c3:	52                   	push   %edx
  8024c4:	50                   	push   %eax
  8024c5:	53                   	push   %ebx
  8024c6:	51                   	push   %ecx
  8024c7:	e8 79 17 00 00       	call   803c45 <sys_cputs>
  8024cc:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8024cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024d2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8024d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024db:	8b 40 04             	mov    0x4(%eax),%eax
  8024de:	8d 50 01             	lea    0x1(%eax),%edx
  8024e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024e4:	89 50 04             	mov    %edx,0x4(%eax)
}
  8024e7:	90                   	nop
  8024e8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8024eb:	c9                   	leave  
  8024ec:	c3                   	ret    

008024ed <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8024ed:	55                   	push   %ebp
  8024ee:	89 e5                	mov    %esp,%ebp
  8024f0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8024f6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8024fd:	00 00 00 
	b.cnt = 0;
  802500:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802507:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80250a:	ff 75 0c             	pushl  0xc(%ebp)
  80250d:	ff 75 08             	pushl  0x8(%ebp)
  802510:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802516:	50                   	push   %eax
  802517:	68 7c 24 80 00       	push   $0x80247c
  80251c:	e8 5a 02 00 00       	call   80277b <vprintfmt>
  802521:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802524:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  80252a:	a0 40 72 94 00       	mov    0x947240,%al
  80252f:	0f b6 c0             	movzbl %al,%eax
  802532:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802538:	52                   	push   %edx
  802539:	50                   	push   %eax
  80253a:	51                   	push   %ecx
  80253b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802541:	83 c0 08             	add    $0x8,%eax
  802544:	50                   	push   %eax
  802545:	e8 fb 16 00 00       	call   803c45 <sys_cputs>
  80254a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80254d:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  802554:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80255a:	c9                   	leave  
  80255b:	c3                   	ret    

0080255c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80255c:	55                   	push   %ebp
  80255d:	89 e5                	mov    %esp,%ebp
  80255f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802562:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  802569:	8d 45 0c             	lea    0xc(%ebp),%eax
  80256c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80256f:	8b 45 08             	mov    0x8(%ebp),%eax
  802572:	83 ec 08             	sub    $0x8,%esp
  802575:	ff 75 f4             	pushl  -0xc(%ebp)
  802578:	50                   	push   %eax
  802579:	e8 6f ff ff ff       	call   8024ed <vcprintf>
  80257e:	83 c4 10             	add    $0x10,%esp
  802581:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802584:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802587:	c9                   	leave  
  802588:	c3                   	ret    

00802589 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802589:	55                   	push   %ebp
  80258a:	89 e5                	mov    %esp,%ebp
  80258c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80258f:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802596:	8b 45 08             	mov    0x8(%ebp),%eax
  802599:	c1 e0 08             	shl    $0x8,%eax
  80259c:	a3 2c 73 94 00       	mov    %eax,0x94732c
	va_start(ap, fmt);
  8025a1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025a4:	83 c0 04             	add    $0x4,%eax
  8025a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8025aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ad:	83 ec 08             	sub    $0x8,%esp
  8025b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8025b3:	50                   	push   %eax
  8025b4:	e8 34 ff ff ff       	call   8024ed <vcprintf>
  8025b9:	83 c4 10             	add    $0x10,%esp
  8025bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8025bf:	c7 05 2c 73 94 00 00 	movl   $0x700,0x94732c
  8025c6:	07 00 00 

	return cnt;
  8025c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025cc:	c9                   	leave  
  8025cd:	c3                   	ret    

008025ce <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8025ce:	55                   	push   %ebp
  8025cf:	89 e5                	mov    %esp,%ebp
  8025d1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8025d4:	e8 b0 16 00 00       	call   803c89 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8025d9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8025df:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e2:	83 ec 08             	sub    $0x8,%esp
  8025e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8025e8:	50                   	push   %eax
  8025e9:	e8 ff fe ff ff       	call   8024ed <vcprintf>
  8025ee:	83 c4 10             	add    $0x10,%esp
  8025f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8025f4:	e8 aa 16 00 00       	call   803ca3 <sys_unlock_cons>
	return cnt;
  8025f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025fc:	c9                   	leave  
  8025fd:	c3                   	ret    

008025fe <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8025fe:	55                   	push   %ebp
  8025ff:	89 e5                	mov    %esp,%ebp
  802601:	53                   	push   %ebx
  802602:	83 ec 14             	sub    $0x14,%esp
  802605:	8b 45 10             	mov    0x10(%ebp),%eax
  802608:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80260b:	8b 45 14             	mov    0x14(%ebp),%eax
  80260e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802611:	8b 45 18             	mov    0x18(%ebp),%eax
  802614:	ba 00 00 00 00       	mov    $0x0,%edx
  802619:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80261c:	77 55                	ja     802673 <printnum+0x75>
  80261e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802621:	72 05                	jb     802628 <printnum+0x2a>
  802623:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802626:	77 4b                	ja     802673 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802628:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80262b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80262e:	8b 45 18             	mov    0x18(%ebp),%eax
  802631:	ba 00 00 00 00       	mov    $0x0,%edx
  802636:	52                   	push   %edx
  802637:	50                   	push   %eax
  802638:	ff 75 f4             	pushl  -0xc(%ebp)
  80263b:	ff 75 f0             	pushl  -0x10(%ebp)
  80263e:	e8 f9 22 00 00       	call   80493c <__udivdi3>
  802643:	83 c4 10             	add    $0x10,%esp
  802646:	83 ec 04             	sub    $0x4,%esp
  802649:	ff 75 20             	pushl  0x20(%ebp)
  80264c:	53                   	push   %ebx
  80264d:	ff 75 18             	pushl  0x18(%ebp)
  802650:	52                   	push   %edx
  802651:	50                   	push   %eax
  802652:	ff 75 0c             	pushl  0xc(%ebp)
  802655:	ff 75 08             	pushl  0x8(%ebp)
  802658:	e8 a1 ff ff ff       	call   8025fe <printnum>
  80265d:	83 c4 20             	add    $0x20,%esp
  802660:	eb 1a                	jmp    80267c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  802662:	83 ec 08             	sub    $0x8,%esp
  802665:	ff 75 0c             	pushl  0xc(%ebp)
  802668:	ff 75 20             	pushl  0x20(%ebp)
  80266b:	8b 45 08             	mov    0x8(%ebp),%eax
  80266e:	ff d0                	call   *%eax
  802670:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802673:	ff 4d 1c             	decl   0x1c(%ebp)
  802676:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80267a:	7f e6                	jg     802662 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80267c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80267f:	bb 00 00 00 00       	mov    $0x0,%ebx
  802684:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802687:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80268a:	53                   	push   %ebx
  80268b:	51                   	push   %ecx
  80268c:	52                   	push   %edx
  80268d:	50                   	push   %eax
  80268e:	e8 b9 23 00 00       	call   804a4c <__umoddi3>
  802693:	83 c4 10             	add    $0x10,%esp
  802696:	05 b4 5d 80 00       	add    $0x805db4,%eax
  80269b:	8a 00                	mov    (%eax),%al
  80269d:	0f be c0             	movsbl %al,%eax
  8026a0:	83 ec 08             	sub    $0x8,%esp
  8026a3:	ff 75 0c             	pushl  0xc(%ebp)
  8026a6:	50                   	push   %eax
  8026a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026aa:	ff d0                	call   *%eax
  8026ac:	83 c4 10             	add    $0x10,%esp
}
  8026af:	90                   	nop
  8026b0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026b3:	c9                   	leave  
  8026b4:	c3                   	ret    

008026b5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8026b5:	55                   	push   %ebp
  8026b6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8026b8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8026bc:	7e 1c                	jle    8026da <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8026be:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c1:	8b 00                	mov    (%eax),%eax
  8026c3:	8d 50 08             	lea    0x8(%eax),%edx
  8026c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c9:	89 10                	mov    %edx,(%eax)
  8026cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ce:	8b 00                	mov    (%eax),%eax
  8026d0:	83 e8 08             	sub    $0x8,%eax
  8026d3:	8b 50 04             	mov    0x4(%eax),%edx
  8026d6:	8b 00                	mov    (%eax),%eax
  8026d8:	eb 40                	jmp    80271a <getuint+0x65>
	else if (lflag)
  8026da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026de:	74 1e                	je     8026fe <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8026e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e3:	8b 00                	mov    (%eax),%eax
  8026e5:	8d 50 04             	lea    0x4(%eax),%edx
  8026e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026eb:	89 10                	mov    %edx,(%eax)
  8026ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f0:	8b 00                	mov    (%eax),%eax
  8026f2:	83 e8 04             	sub    $0x4,%eax
  8026f5:	8b 00                	mov    (%eax),%eax
  8026f7:	ba 00 00 00 00       	mov    $0x0,%edx
  8026fc:	eb 1c                	jmp    80271a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8026fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802701:	8b 00                	mov    (%eax),%eax
  802703:	8d 50 04             	lea    0x4(%eax),%edx
  802706:	8b 45 08             	mov    0x8(%ebp),%eax
  802709:	89 10                	mov    %edx,(%eax)
  80270b:	8b 45 08             	mov    0x8(%ebp),%eax
  80270e:	8b 00                	mov    (%eax),%eax
  802710:	83 e8 04             	sub    $0x4,%eax
  802713:	8b 00                	mov    (%eax),%eax
  802715:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80271a:	5d                   	pop    %ebp
  80271b:	c3                   	ret    

0080271c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80271c:	55                   	push   %ebp
  80271d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80271f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802723:	7e 1c                	jle    802741 <getint+0x25>
		return va_arg(*ap, long long);
  802725:	8b 45 08             	mov    0x8(%ebp),%eax
  802728:	8b 00                	mov    (%eax),%eax
  80272a:	8d 50 08             	lea    0x8(%eax),%edx
  80272d:	8b 45 08             	mov    0x8(%ebp),%eax
  802730:	89 10                	mov    %edx,(%eax)
  802732:	8b 45 08             	mov    0x8(%ebp),%eax
  802735:	8b 00                	mov    (%eax),%eax
  802737:	83 e8 08             	sub    $0x8,%eax
  80273a:	8b 50 04             	mov    0x4(%eax),%edx
  80273d:	8b 00                	mov    (%eax),%eax
  80273f:	eb 38                	jmp    802779 <getint+0x5d>
	else if (lflag)
  802741:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802745:	74 1a                	je     802761 <getint+0x45>
		return va_arg(*ap, long);
  802747:	8b 45 08             	mov    0x8(%ebp),%eax
  80274a:	8b 00                	mov    (%eax),%eax
  80274c:	8d 50 04             	lea    0x4(%eax),%edx
  80274f:	8b 45 08             	mov    0x8(%ebp),%eax
  802752:	89 10                	mov    %edx,(%eax)
  802754:	8b 45 08             	mov    0x8(%ebp),%eax
  802757:	8b 00                	mov    (%eax),%eax
  802759:	83 e8 04             	sub    $0x4,%eax
  80275c:	8b 00                	mov    (%eax),%eax
  80275e:	99                   	cltd   
  80275f:	eb 18                	jmp    802779 <getint+0x5d>
	else
		return va_arg(*ap, int);
  802761:	8b 45 08             	mov    0x8(%ebp),%eax
  802764:	8b 00                	mov    (%eax),%eax
  802766:	8d 50 04             	lea    0x4(%eax),%edx
  802769:	8b 45 08             	mov    0x8(%ebp),%eax
  80276c:	89 10                	mov    %edx,(%eax)
  80276e:	8b 45 08             	mov    0x8(%ebp),%eax
  802771:	8b 00                	mov    (%eax),%eax
  802773:	83 e8 04             	sub    $0x4,%eax
  802776:	8b 00                	mov    (%eax),%eax
  802778:	99                   	cltd   
}
  802779:	5d                   	pop    %ebp
  80277a:	c3                   	ret    

0080277b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80277b:	55                   	push   %ebp
  80277c:	89 e5                	mov    %esp,%ebp
  80277e:	56                   	push   %esi
  80277f:	53                   	push   %ebx
  802780:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802783:	eb 17                	jmp    80279c <vprintfmt+0x21>
			if (ch == '\0')
  802785:	85 db                	test   %ebx,%ebx
  802787:	0f 84 c1 03 00 00    	je     802b4e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80278d:	83 ec 08             	sub    $0x8,%esp
  802790:	ff 75 0c             	pushl  0xc(%ebp)
  802793:	53                   	push   %ebx
  802794:	8b 45 08             	mov    0x8(%ebp),%eax
  802797:	ff d0                	call   *%eax
  802799:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80279c:	8b 45 10             	mov    0x10(%ebp),%eax
  80279f:	8d 50 01             	lea    0x1(%eax),%edx
  8027a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8027a5:	8a 00                	mov    (%eax),%al
  8027a7:	0f b6 d8             	movzbl %al,%ebx
  8027aa:	83 fb 25             	cmp    $0x25,%ebx
  8027ad:	75 d6                	jne    802785 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8027af:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8027b3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8027ba:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8027c1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8027c8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8027cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8027d2:	8d 50 01             	lea    0x1(%eax),%edx
  8027d5:	89 55 10             	mov    %edx,0x10(%ebp)
  8027d8:	8a 00                	mov    (%eax),%al
  8027da:	0f b6 d8             	movzbl %al,%ebx
  8027dd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8027e0:	83 f8 5b             	cmp    $0x5b,%eax
  8027e3:	0f 87 3d 03 00 00    	ja     802b26 <vprintfmt+0x3ab>
  8027e9:	8b 04 85 d8 5d 80 00 	mov    0x805dd8(,%eax,4),%eax
  8027f0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8027f2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8027f6:	eb d7                	jmp    8027cf <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8027f8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8027fc:	eb d1                	jmp    8027cf <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8027fe:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802805:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802808:	89 d0                	mov    %edx,%eax
  80280a:	c1 e0 02             	shl    $0x2,%eax
  80280d:	01 d0                	add    %edx,%eax
  80280f:	01 c0                	add    %eax,%eax
  802811:	01 d8                	add    %ebx,%eax
  802813:	83 e8 30             	sub    $0x30,%eax
  802816:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802819:	8b 45 10             	mov    0x10(%ebp),%eax
  80281c:	8a 00                	mov    (%eax),%al
  80281e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802821:	83 fb 2f             	cmp    $0x2f,%ebx
  802824:	7e 3e                	jle    802864 <vprintfmt+0xe9>
  802826:	83 fb 39             	cmp    $0x39,%ebx
  802829:	7f 39                	jg     802864 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80282b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80282e:	eb d5                	jmp    802805 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802830:	8b 45 14             	mov    0x14(%ebp),%eax
  802833:	83 c0 04             	add    $0x4,%eax
  802836:	89 45 14             	mov    %eax,0x14(%ebp)
  802839:	8b 45 14             	mov    0x14(%ebp),%eax
  80283c:	83 e8 04             	sub    $0x4,%eax
  80283f:	8b 00                	mov    (%eax),%eax
  802841:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802844:	eb 1f                	jmp    802865 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802846:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80284a:	79 83                	jns    8027cf <vprintfmt+0x54>
				width = 0;
  80284c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802853:	e9 77 ff ff ff       	jmp    8027cf <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802858:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80285f:	e9 6b ff ff ff       	jmp    8027cf <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802864:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802865:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802869:	0f 89 60 ff ff ff    	jns    8027cf <vprintfmt+0x54>
				width = precision, precision = -1;
  80286f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802872:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802875:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80287c:	e9 4e ff ff ff       	jmp    8027cf <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802881:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802884:	e9 46 ff ff ff       	jmp    8027cf <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802889:	8b 45 14             	mov    0x14(%ebp),%eax
  80288c:	83 c0 04             	add    $0x4,%eax
  80288f:	89 45 14             	mov    %eax,0x14(%ebp)
  802892:	8b 45 14             	mov    0x14(%ebp),%eax
  802895:	83 e8 04             	sub    $0x4,%eax
  802898:	8b 00                	mov    (%eax),%eax
  80289a:	83 ec 08             	sub    $0x8,%esp
  80289d:	ff 75 0c             	pushl  0xc(%ebp)
  8028a0:	50                   	push   %eax
  8028a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a4:	ff d0                	call   *%eax
  8028a6:	83 c4 10             	add    $0x10,%esp
			break;
  8028a9:	e9 9b 02 00 00       	jmp    802b49 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8028ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8028b1:	83 c0 04             	add    $0x4,%eax
  8028b4:	89 45 14             	mov    %eax,0x14(%ebp)
  8028b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8028ba:	83 e8 04             	sub    $0x4,%eax
  8028bd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8028bf:	85 db                	test   %ebx,%ebx
  8028c1:	79 02                	jns    8028c5 <vprintfmt+0x14a>
				err = -err;
  8028c3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8028c5:	83 fb 64             	cmp    $0x64,%ebx
  8028c8:	7f 0b                	jg     8028d5 <vprintfmt+0x15a>
  8028ca:	8b 34 9d 20 5c 80 00 	mov    0x805c20(,%ebx,4),%esi
  8028d1:	85 f6                	test   %esi,%esi
  8028d3:	75 19                	jne    8028ee <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8028d5:	53                   	push   %ebx
  8028d6:	68 c5 5d 80 00       	push   $0x805dc5
  8028db:	ff 75 0c             	pushl  0xc(%ebp)
  8028de:	ff 75 08             	pushl  0x8(%ebp)
  8028e1:	e8 70 02 00 00       	call   802b56 <printfmt>
  8028e6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8028e9:	e9 5b 02 00 00       	jmp    802b49 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8028ee:	56                   	push   %esi
  8028ef:	68 ce 5d 80 00       	push   $0x805dce
  8028f4:	ff 75 0c             	pushl  0xc(%ebp)
  8028f7:	ff 75 08             	pushl  0x8(%ebp)
  8028fa:	e8 57 02 00 00       	call   802b56 <printfmt>
  8028ff:	83 c4 10             	add    $0x10,%esp
			break;
  802902:	e9 42 02 00 00       	jmp    802b49 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802907:	8b 45 14             	mov    0x14(%ebp),%eax
  80290a:	83 c0 04             	add    $0x4,%eax
  80290d:	89 45 14             	mov    %eax,0x14(%ebp)
  802910:	8b 45 14             	mov    0x14(%ebp),%eax
  802913:	83 e8 04             	sub    $0x4,%eax
  802916:	8b 30                	mov    (%eax),%esi
  802918:	85 f6                	test   %esi,%esi
  80291a:	75 05                	jne    802921 <vprintfmt+0x1a6>
				p = "(null)";
  80291c:	be d1 5d 80 00       	mov    $0x805dd1,%esi
			if (width > 0 && padc != '-')
  802921:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802925:	7e 6d                	jle    802994 <vprintfmt+0x219>
  802927:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80292b:	74 67                	je     802994 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80292d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802930:	83 ec 08             	sub    $0x8,%esp
  802933:	50                   	push   %eax
  802934:	56                   	push   %esi
  802935:	e8 1e 03 00 00       	call   802c58 <strnlen>
  80293a:	83 c4 10             	add    $0x10,%esp
  80293d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802940:	eb 16                	jmp    802958 <vprintfmt+0x1dd>
					putch(padc, putdat);
  802942:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802946:	83 ec 08             	sub    $0x8,%esp
  802949:	ff 75 0c             	pushl  0xc(%ebp)
  80294c:	50                   	push   %eax
  80294d:	8b 45 08             	mov    0x8(%ebp),%eax
  802950:	ff d0                	call   *%eax
  802952:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802955:	ff 4d e4             	decl   -0x1c(%ebp)
  802958:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80295c:	7f e4                	jg     802942 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80295e:	eb 34                	jmp    802994 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802960:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802964:	74 1c                	je     802982 <vprintfmt+0x207>
  802966:	83 fb 1f             	cmp    $0x1f,%ebx
  802969:	7e 05                	jle    802970 <vprintfmt+0x1f5>
  80296b:	83 fb 7e             	cmp    $0x7e,%ebx
  80296e:	7e 12                	jle    802982 <vprintfmt+0x207>
					putch('?', putdat);
  802970:	83 ec 08             	sub    $0x8,%esp
  802973:	ff 75 0c             	pushl  0xc(%ebp)
  802976:	6a 3f                	push   $0x3f
  802978:	8b 45 08             	mov    0x8(%ebp),%eax
  80297b:	ff d0                	call   *%eax
  80297d:	83 c4 10             	add    $0x10,%esp
  802980:	eb 0f                	jmp    802991 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  802982:	83 ec 08             	sub    $0x8,%esp
  802985:	ff 75 0c             	pushl  0xc(%ebp)
  802988:	53                   	push   %ebx
  802989:	8b 45 08             	mov    0x8(%ebp),%eax
  80298c:	ff d0                	call   *%eax
  80298e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802991:	ff 4d e4             	decl   -0x1c(%ebp)
  802994:	89 f0                	mov    %esi,%eax
  802996:	8d 70 01             	lea    0x1(%eax),%esi
  802999:	8a 00                	mov    (%eax),%al
  80299b:	0f be d8             	movsbl %al,%ebx
  80299e:	85 db                	test   %ebx,%ebx
  8029a0:	74 24                	je     8029c6 <vprintfmt+0x24b>
  8029a2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029a6:	78 b8                	js     802960 <vprintfmt+0x1e5>
  8029a8:	ff 4d e0             	decl   -0x20(%ebp)
  8029ab:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029af:	79 af                	jns    802960 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029b1:	eb 13                	jmp    8029c6 <vprintfmt+0x24b>
				putch(' ', putdat);
  8029b3:	83 ec 08             	sub    $0x8,%esp
  8029b6:	ff 75 0c             	pushl  0xc(%ebp)
  8029b9:	6a 20                	push   $0x20
  8029bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029be:	ff d0                	call   *%eax
  8029c0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029c3:	ff 4d e4             	decl   -0x1c(%ebp)
  8029c6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029ca:	7f e7                	jg     8029b3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8029cc:	e9 78 01 00 00       	jmp    802b49 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8029d1:	83 ec 08             	sub    $0x8,%esp
  8029d4:	ff 75 e8             	pushl  -0x18(%ebp)
  8029d7:	8d 45 14             	lea    0x14(%ebp),%eax
  8029da:	50                   	push   %eax
  8029db:	e8 3c fd ff ff       	call   80271c <getint>
  8029e0:	83 c4 10             	add    $0x10,%esp
  8029e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029e6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8029e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029ef:	85 d2                	test   %edx,%edx
  8029f1:	79 23                	jns    802a16 <vprintfmt+0x29b>
				putch('-', putdat);
  8029f3:	83 ec 08             	sub    $0x8,%esp
  8029f6:	ff 75 0c             	pushl  0xc(%ebp)
  8029f9:	6a 2d                	push   $0x2d
  8029fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fe:	ff d0                	call   *%eax
  802a00:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802a03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a06:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a09:	f7 d8                	neg    %eax
  802a0b:	83 d2 00             	adc    $0x0,%edx
  802a0e:	f7 da                	neg    %edx
  802a10:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a13:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802a16:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a1d:	e9 bc 00 00 00       	jmp    802ade <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802a22:	83 ec 08             	sub    $0x8,%esp
  802a25:	ff 75 e8             	pushl  -0x18(%ebp)
  802a28:	8d 45 14             	lea    0x14(%ebp),%eax
  802a2b:	50                   	push   %eax
  802a2c:	e8 84 fc ff ff       	call   8026b5 <getuint>
  802a31:	83 c4 10             	add    $0x10,%esp
  802a34:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a37:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802a3a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a41:	e9 98 00 00 00       	jmp    802ade <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802a46:	83 ec 08             	sub    $0x8,%esp
  802a49:	ff 75 0c             	pushl  0xc(%ebp)
  802a4c:	6a 58                	push   $0x58
  802a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a51:	ff d0                	call   *%eax
  802a53:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a56:	83 ec 08             	sub    $0x8,%esp
  802a59:	ff 75 0c             	pushl  0xc(%ebp)
  802a5c:	6a 58                	push   $0x58
  802a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a61:	ff d0                	call   *%eax
  802a63:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a66:	83 ec 08             	sub    $0x8,%esp
  802a69:	ff 75 0c             	pushl  0xc(%ebp)
  802a6c:	6a 58                	push   $0x58
  802a6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a71:	ff d0                	call   *%eax
  802a73:	83 c4 10             	add    $0x10,%esp
			break;
  802a76:	e9 ce 00 00 00       	jmp    802b49 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802a7b:	83 ec 08             	sub    $0x8,%esp
  802a7e:	ff 75 0c             	pushl  0xc(%ebp)
  802a81:	6a 30                	push   $0x30
  802a83:	8b 45 08             	mov    0x8(%ebp),%eax
  802a86:	ff d0                	call   *%eax
  802a88:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802a8b:	83 ec 08             	sub    $0x8,%esp
  802a8e:	ff 75 0c             	pushl  0xc(%ebp)
  802a91:	6a 78                	push   $0x78
  802a93:	8b 45 08             	mov    0x8(%ebp),%eax
  802a96:	ff d0                	call   *%eax
  802a98:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802a9b:	8b 45 14             	mov    0x14(%ebp),%eax
  802a9e:	83 c0 04             	add    $0x4,%eax
  802aa1:	89 45 14             	mov    %eax,0x14(%ebp)
  802aa4:	8b 45 14             	mov    0x14(%ebp),%eax
  802aa7:	83 e8 04             	sub    $0x4,%eax
  802aaa:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802aac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802aaf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802ab6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802abd:	eb 1f                	jmp    802ade <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802abf:	83 ec 08             	sub    $0x8,%esp
  802ac2:	ff 75 e8             	pushl  -0x18(%ebp)
  802ac5:	8d 45 14             	lea    0x14(%ebp),%eax
  802ac8:	50                   	push   %eax
  802ac9:	e8 e7 fb ff ff       	call   8026b5 <getuint>
  802ace:	83 c4 10             	add    $0x10,%esp
  802ad1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802ad4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802ad7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802ade:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802ae2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ae5:	83 ec 04             	sub    $0x4,%esp
  802ae8:	52                   	push   %edx
  802ae9:	ff 75 e4             	pushl  -0x1c(%ebp)
  802aec:	50                   	push   %eax
  802aed:	ff 75 f4             	pushl  -0xc(%ebp)
  802af0:	ff 75 f0             	pushl  -0x10(%ebp)
  802af3:	ff 75 0c             	pushl  0xc(%ebp)
  802af6:	ff 75 08             	pushl  0x8(%ebp)
  802af9:	e8 00 fb ff ff       	call   8025fe <printnum>
  802afe:	83 c4 20             	add    $0x20,%esp
			break;
  802b01:	eb 46                	jmp    802b49 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802b03:	83 ec 08             	sub    $0x8,%esp
  802b06:	ff 75 0c             	pushl  0xc(%ebp)
  802b09:	53                   	push   %ebx
  802b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0d:	ff d0                	call   *%eax
  802b0f:	83 c4 10             	add    $0x10,%esp
			break;
  802b12:	eb 35                	jmp    802b49 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802b14:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  802b1b:	eb 2c                	jmp    802b49 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802b1d:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  802b24:	eb 23                	jmp    802b49 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802b26:	83 ec 08             	sub    $0x8,%esp
  802b29:	ff 75 0c             	pushl  0xc(%ebp)
  802b2c:	6a 25                	push   $0x25
  802b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b31:	ff d0                	call   *%eax
  802b33:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802b36:	ff 4d 10             	decl   0x10(%ebp)
  802b39:	eb 03                	jmp    802b3e <vprintfmt+0x3c3>
  802b3b:	ff 4d 10             	decl   0x10(%ebp)
  802b3e:	8b 45 10             	mov    0x10(%ebp),%eax
  802b41:	48                   	dec    %eax
  802b42:	8a 00                	mov    (%eax),%al
  802b44:	3c 25                	cmp    $0x25,%al
  802b46:	75 f3                	jne    802b3b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802b48:	90                   	nop
		}
	}
  802b49:	e9 35 fc ff ff       	jmp    802783 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802b4e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802b4f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802b52:	5b                   	pop    %ebx
  802b53:	5e                   	pop    %esi
  802b54:	5d                   	pop    %ebp
  802b55:	c3                   	ret    

00802b56 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802b56:	55                   	push   %ebp
  802b57:	89 e5                	mov    %esp,%ebp
  802b59:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802b5c:	8d 45 10             	lea    0x10(%ebp),%eax
  802b5f:	83 c0 04             	add    $0x4,%eax
  802b62:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802b65:	8b 45 10             	mov    0x10(%ebp),%eax
  802b68:	ff 75 f4             	pushl  -0xc(%ebp)
  802b6b:	50                   	push   %eax
  802b6c:	ff 75 0c             	pushl  0xc(%ebp)
  802b6f:	ff 75 08             	pushl  0x8(%ebp)
  802b72:	e8 04 fc ff ff       	call   80277b <vprintfmt>
  802b77:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802b7a:	90                   	nop
  802b7b:	c9                   	leave  
  802b7c:	c3                   	ret    

00802b7d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802b7d:	55                   	push   %ebp
  802b7e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802b80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b83:	8b 40 08             	mov    0x8(%eax),%eax
  802b86:	8d 50 01             	lea    0x1(%eax),%edx
  802b89:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b8c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802b8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b92:	8b 10                	mov    (%eax),%edx
  802b94:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b97:	8b 40 04             	mov    0x4(%eax),%eax
  802b9a:	39 c2                	cmp    %eax,%edx
  802b9c:	73 12                	jae    802bb0 <sprintputch+0x33>
		*b->buf++ = ch;
  802b9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba1:	8b 00                	mov    (%eax),%eax
  802ba3:	8d 48 01             	lea    0x1(%eax),%ecx
  802ba6:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ba9:	89 0a                	mov    %ecx,(%edx)
  802bab:	8b 55 08             	mov    0x8(%ebp),%edx
  802bae:	88 10                	mov    %dl,(%eax)
}
  802bb0:	90                   	nop
  802bb1:	5d                   	pop    %ebp
  802bb2:	c3                   	ret    

00802bb3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802bb3:	55                   	push   %ebp
  802bb4:	89 e5                	mov    %esp,%ebp
  802bb6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802bb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802bbc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802bbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bc2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bc5:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc8:	01 d0                	add    %edx,%eax
  802bca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802bcd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802bd4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bd8:	74 06                	je     802be0 <vsnprintf+0x2d>
  802bda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bde:	7f 07                	jg     802be7 <vsnprintf+0x34>
		return -E_INVAL;
  802be0:	b8 03 00 00 00       	mov    $0x3,%eax
  802be5:	eb 20                	jmp    802c07 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802be7:	ff 75 14             	pushl  0x14(%ebp)
  802bea:	ff 75 10             	pushl  0x10(%ebp)
  802bed:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802bf0:	50                   	push   %eax
  802bf1:	68 7d 2b 80 00       	push   $0x802b7d
  802bf6:	e8 80 fb ff ff       	call   80277b <vprintfmt>
  802bfb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802bfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c01:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802c04:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802c07:	c9                   	leave  
  802c08:	c3                   	ret    

00802c09 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802c09:	55                   	push   %ebp
  802c0a:	89 e5                	mov    %esp,%ebp
  802c0c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802c0f:	8d 45 10             	lea    0x10(%ebp),%eax
  802c12:	83 c0 04             	add    $0x4,%eax
  802c15:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802c18:	8b 45 10             	mov    0x10(%ebp),%eax
  802c1b:	ff 75 f4             	pushl  -0xc(%ebp)
  802c1e:	50                   	push   %eax
  802c1f:	ff 75 0c             	pushl  0xc(%ebp)
  802c22:	ff 75 08             	pushl  0x8(%ebp)
  802c25:	e8 89 ff ff ff       	call   802bb3 <vsnprintf>
  802c2a:	83 c4 10             	add    $0x10,%esp
  802c2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802c30:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802c33:	c9                   	leave  
  802c34:	c3                   	ret    

00802c35 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802c35:	55                   	push   %ebp
  802c36:	89 e5                	mov    %esp,%ebp
  802c38:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802c3b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c42:	eb 06                	jmp    802c4a <strlen+0x15>
		n++;
  802c44:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802c47:	ff 45 08             	incl   0x8(%ebp)
  802c4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c4d:	8a 00                	mov    (%eax),%al
  802c4f:	84 c0                	test   %al,%al
  802c51:	75 f1                	jne    802c44 <strlen+0xf>
		n++;
	return n;
  802c53:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c56:	c9                   	leave  
  802c57:	c3                   	ret    

00802c58 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802c58:	55                   	push   %ebp
  802c59:	89 e5                	mov    %esp,%ebp
  802c5b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c5e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c65:	eb 09                	jmp    802c70 <strnlen+0x18>
		n++;
  802c67:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c6a:	ff 45 08             	incl   0x8(%ebp)
  802c6d:	ff 4d 0c             	decl   0xc(%ebp)
  802c70:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c74:	74 09                	je     802c7f <strnlen+0x27>
  802c76:	8b 45 08             	mov    0x8(%ebp),%eax
  802c79:	8a 00                	mov    (%eax),%al
  802c7b:	84 c0                	test   %al,%al
  802c7d:	75 e8                	jne    802c67 <strnlen+0xf>
		n++;
	return n;
  802c7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c82:	c9                   	leave  
  802c83:	c3                   	ret    

00802c84 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802c84:	55                   	push   %ebp
  802c85:	89 e5                	mov    %esp,%ebp
  802c87:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802c90:	90                   	nop
  802c91:	8b 45 08             	mov    0x8(%ebp),%eax
  802c94:	8d 50 01             	lea    0x1(%eax),%edx
  802c97:	89 55 08             	mov    %edx,0x8(%ebp)
  802c9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c9d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ca0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802ca3:	8a 12                	mov    (%edx),%dl
  802ca5:	88 10                	mov    %dl,(%eax)
  802ca7:	8a 00                	mov    (%eax),%al
  802ca9:	84 c0                	test   %al,%al
  802cab:	75 e4                	jne    802c91 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802cad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802cb0:	c9                   	leave  
  802cb1:	c3                   	ret    

00802cb2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802cb2:	55                   	push   %ebp
  802cb3:	89 e5                	mov    %esp,%ebp
  802cb5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802cbe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802cc5:	eb 1f                	jmp    802ce6 <strncpy+0x34>
		*dst++ = *src;
  802cc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cca:	8d 50 01             	lea    0x1(%eax),%edx
  802ccd:	89 55 08             	mov    %edx,0x8(%ebp)
  802cd0:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cd3:	8a 12                	mov    (%edx),%dl
  802cd5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802cd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cda:	8a 00                	mov    (%eax),%al
  802cdc:	84 c0                	test   %al,%al
  802cde:	74 03                	je     802ce3 <strncpy+0x31>
			src++;
  802ce0:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802ce3:	ff 45 fc             	incl   -0x4(%ebp)
  802ce6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ce9:	3b 45 10             	cmp    0x10(%ebp),%eax
  802cec:	72 d9                	jb     802cc7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802cee:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cf1:	c9                   	leave  
  802cf2:	c3                   	ret    

00802cf3 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802cf3:	55                   	push   %ebp
  802cf4:	89 e5                	mov    %esp,%ebp
  802cf6:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802cff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d03:	74 30                	je     802d35 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802d05:	eb 16                	jmp    802d1d <strlcpy+0x2a>
			*dst++ = *src++;
  802d07:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0a:	8d 50 01             	lea    0x1(%eax),%edx
  802d0d:	89 55 08             	mov    %edx,0x8(%ebp)
  802d10:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d13:	8d 4a 01             	lea    0x1(%edx),%ecx
  802d16:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802d19:	8a 12                	mov    (%edx),%dl
  802d1b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802d1d:	ff 4d 10             	decl   0x10(%ebp)
  802d20:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d24:	74 09                	je     802d2f <strlcpy+0x3c>
  802d26:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d29:	8a 00                	mov    (%eax),%al
  802d2b:	84 c0                	test   %al,%al
  802d2d:	75 d8                	jne    802d07 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d32:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802d35:	8b 55 08             	mov    0x8(%ebp),%edx
  802d38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d3b:	29 c2                	sub    %eax,%edx
  802d3d:	89 d0                	mov    %edx,%eax
}
  802d3f:	c9                   	leave  
  802d40:	c3                   	ret    

00802d41 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802d41:	55                   	push   %ebp
  802d42:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802d44:	eb 06                	jmp    802d4c <strcmp+0xb>
		p++, q++;
  802d46:	ff 45 08             	incl   0x8(%ebp)
  802d49:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4f:	8a 00                	mov    (%eax),%al
  802d51:	84 c0                	test   %al,%al
  802d53:	74 0e                	je     802d63 <strcmp+0x22>
  802d55:	8b 45 08             	mov    0x8(%ebp),%eax
  802d58:	8a 10                	mov    (%eax),%dl
  802d5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d5d:	8a 00                	mov    (%eax),%al
  802d5f:	38 c2                	cmp    %al,%dl
  802d61:	74 e3                	je     802d46 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802d63:	8b 45 08             	mov    0x8(%ebp),%eax
  802d66:	8a 00                	mov    (%eax),%al
  802d68:	0f b6 d0             	movzbl %al,%edx
  802d6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d6e:	8a 00                	mov    (%eax),%al
  802d70:	0f b6 c0             	movzbl %al,%eax
  802d73:	29 c2                	sub    %eax,%edx
  802d75:	89 d0                	mov    %edx,%eax
}
  802d77:	5d                   	pop    %ebp
  802d78:	c3                   	ret    

00802d79 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802d79:	55                   	push   %ebp
  802d7a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802d7c:	eb 09                	jmp    802d87 <strncmp+0xe>
		n--, p++, q++;
  802d7e:	ff 4d 10             	decl   0x10(%ebp)
  802d81:	ff 45 08             	incl   0x8(%ebp)
  802d84:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802d87:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d8b:	74 17                	je     802da4 <strncmp+0x2b>
  802d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d90:	8a 00                	mov    (%eax),%al
  802d92:	84 c0                	test   %al,%al
  802d94:	74 0e                	je     802da4 <strncmp+0x2b>
  802d96:	8b 45 08             	mov    0x8(%ebp),%eax
  802d99:	8a 10                	mov    (%eax),%dl
  802d9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d9e:	8a 00                	mov    (%eax),%al
  802da0:	38 c2                	cmp    %al,%dl
  802da2:	74 da                	je     802d7e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802da4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802da8:	75 07                	jne    802db1 <strncmp+0x38>
		return 0;
  802daa:	b8 00 00 00 00       	mov    $0x0,%eax
  802daf:	eb 14                	jmp    802dc5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802db1:	8b 45 08             	mov    0x8(%ebp),%eax
  802db4:	8a 00                	mov    (%eax),%al
  802db6:	0f b6 d0             	movzbl %al,%edx
  802db9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dbc:	8a 00                	mov    (%eax),%al
  802dbe:	0f b6 c0             	movzbl %al,%eax
  802dc1:	29 c2                	sub    %eax,%edx
  802dc3:	89 d0                	mov    %edx,%eax
}
  802dc5:	5d                   	pop    %ebp
  802dc6:	c3                   	ret    

00802dc7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802dc7:	55                   	push   %ebp
  802dc8:	89 e5                	mov    %esp,%ebp
  802dca:	83 ec 04             	sub    $0x4,%esp
  802dcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802dd3:	eb 12                	jmp    802de7 <strchr+0x20>
		if (*s == c)
  802dd5:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd8:	8a 00                	mov    (%eax),%al
  802dda:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802ddd:	75 05                	jne    802de4 <strchr+0x1d>
			return (char *) s;
  802ddf:	8b 45 08             	mov    0x8(%ebp),%eax
  802de2:	eb 11                	jmp    802df5 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802de4:	ff 45 08             	incl   0x8(%ebp)
  802de7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dea:	8a 00                	mov    (%eax),%al
  802dec:	84 c0                	test   %al,%al
  802dee:	75 e5                	jne    802dd5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802df0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802df5:	c9                   	leave  
  802df6:	c3                   	ret    

00802df7 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802df7:	55                   	push   %ebp
  802df8:	89 e5                	mov    %esp,%ebp
  802dfa:	83 ec 04             	sub    $0x4,%esp
  802dfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e00:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802e03:	eb 0d                	jmp    802e12 <strfind+0x1b>
		if (*s == c)
  802e05:	8b 45 08             	mov    0x8(%ebp),%eax
  802e08:	8a 00                	mov    (%eax),%al
  802e0a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802e0d:	74 0e                	je     802e1d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802e0f:	ff 45 08             	incl   0x8(%ebp)
  802e12:	8b 45 08             	mov    0x8(%ebp),%eax
  802e15:	8a 00                	mov    (%eax),%al
  802e17:	84 c0                	test   %al,%al
  802e19:	75 ea                	jne    802e05 <strfind+0xe>
  802e1b:	eb 01                	jmp    802e1e <strfind+0x27>
		if (*s == c)
			break;
  802e1d:	90                   	nop
	return (char *) s;
  802e1e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802e21:	c9                   	leave  
  802e22:	c3                   	ret    

00802e23 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802e23:	55                   	push   %ebp
  802e24:	89 e5                	mov    %esp,%ebp
  802e26:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802e29:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802e2f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802e33:	76 63                	jbe    802e98 <memset+0x75>
		uint64 data_block = c;
  802e35:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e38:	99                   	cltd   
  802e39:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802e3c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802e3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e42:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e45:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802e49:	c1 e0 08             	shl    $0x8,%eax
  802e4c:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e4f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802e52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e58:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802e5c:	c1 e0 10             	shl    $0x10,%eax
  802e5f:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e62:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802e65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e68:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e6b:	89 c2                	mov    %eax,%edx
  802e6d:	b8 00 00 00 00       	mov    $0x0,%eax
  802e72:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e75:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802e78:	eb 18                	jmp    802e92 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802e7a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e7d:	8d 41 08             	lea    0x8(%ecx),%eax
  802e80:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802e83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e89:	89 01                	mov    %eax,(%ecx)
  802e8b:	89 51 04             	mov    %edx,0x4(%ecx)
  802e8e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802e92:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802e96:	77 e2                	ja     802e7a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802e98:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e9c:	74 23                	je     802ec1 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802e9e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ea1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802ea4:	eb 0e                	jmp    802eb4 <memset+0x91>
			*p8++ = (uint8)c;
  802ea6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ea9:	8d 50 01             	lea    0x1(%eax),%edx
  802eac:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802eaf:	8b 55 0c             	mov    0xc(%ebp),%edx
  802eb2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802eb4:	8b 45 10             	mov    0x10(%ebp),%eax
  802eb7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802eba:	89 55 10             	mov    %edx,0x10(%ebp)
  802ebd:	85 c0                	test   %eax,%eax
  802ebf:	75 e5                	jne    802ea6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802ec1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ec4:	c9                   	leave  
  802ec5:	c3                   	ret    

00802ec6 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802ec6:	55                   	push   %ebp
  802ec7:	89 e5                	mov    %esp,%ebp
  802ec9:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802ecc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ecf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802ed8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802edc:	76 24                	jbe    802f02 <memcpy+0x3c>
		while(n >= 8){
  802ede:	eb 1c                	jmp    802efc <memcpy+0x36>
			*d64 = *s64;
  802ee0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ee3:	8b 50 04             	mov    0x4(%eax),%edx
  802ee6:	8b 00                	mov    (%eax),%eax
  802ee8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802eeb:	89 01                	mov    %eax,(%ecx)
  802eed:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802ef0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802ef4:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802ef8:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802efc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802f00:	77 de                	ja     802ee0 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802f02:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802f06:	74 31                	je     802f39 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802f08:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802f0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f11:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802f14:	eb 16                	jmp    802f2c <memcpy+0x66>
			*d8++ = *s8++;
  802f16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f19:	8d 50 01             	lea    0x1(%eax),%edx
  802f1c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802f1f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f22:	8d 4a 01             	lea    0x1(%edx),%ecx
  802f25:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802f28:	8a 12                	mov    (%edx),%dl
  802f2a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802f2c:	8b 45 10             	mov    0x10(%ebp),%eax
  802f2f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f32:	89 55 10             	mov    %edx,0x10(%ebp)
  802f35:	85 c0                	test   %eax,%eax
  802f37:	75 dd                	jne    802f16 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802f39:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802f3c:	c9                   	leave  
  802f3d:	c3                   	ret    

00802f3e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802f3e:	55                   	push   %ebp
  802f3f:	89 e5                	mov    %esp,%ebp
  802f41:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802f44:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f47:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f4d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802f50:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f53:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f56:	73 50                	jae    802fa8 <memmove+0x6a>
  802f58:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f5b:	8b 45 10             	mov    0x10(%ebp),%eax
  802f5e:	01 d0                	add    %edx,%eax
  802f60:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f63:	76 43                	jbe    802fa8 <memmove+0x6a>
		s += n;
  802f65:	8b 45 10             	mov    0x10(%ebp),%eax
  802f68:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802f6b:	8b 45 10             	mov    0x10(%ebp),%eax
  802f6e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802f71:	eb 10                	jmp    802f83 <memmove+0x45>
			*--d = *--s;
  802f73:	ff 4d f8             	decl   -0x8(%ebp)
  802f76:	ff 4d fc             	decl   -0x4(%ebp)
  802f79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f7c:	8a 10                	mov    (%eax),%dl
  802f7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f81:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802f83:	8b 45 10             	mov    0x10(%ebp),%eax
  802f86:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f89:	89 55 10             	mov    %edx,0x10(%ebp)
  802f8c:	85 c0                	test   %eax,%eax
  802f8e:	75 e3                	jne    802f73 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802f90:	eb 23                	jmp    802fb5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802f92:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f95:	8d 50 01             	lea    0x1(%eax),%edx
  802f98:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f9b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f9e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802fa1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802fa4:	8a 12                	mov    (%edx),%dl
  802fa6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802fa8:	8b 45 10             	mov    0x10(%ebp),%eax
  802fab:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fae:	89 55 10             	mov    %edx,0x10(%ebp)
  802fb1:	85 c0                	test   %eax,%eax
  802fb3:	75 dd                	jne    802f92 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802fb5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802fb8:	c9                   	leave  
  802fb9:	c3                   	ret    

00802fba <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802fba:	55                   	push   %ebp
  802fbb:	89 e5                	mov    %esp,%ebp
  802fbd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  802fc3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802fc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fc9:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802fcc:	eb 2a                	jmp    802ff8 <memcmp+0x3e>
		if (*s1 != *s2)
  802fce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fd1:	8a 10                	mov    (%eax),%dl
  802fd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fd6:	8a 00                	mov    (%eax),%al
  802fd8:	38 c2                	cmp    %al,%dl
  802fda:	74 16                	je     802ff2 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802fdc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fdf:	8a 00                	mov    (%eax),%al
  802fe1:	0f b6 d0             	movzbl %al,%edx
  802fe4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fe7:	8a 00                	mov    (%eax),%al
  802fe9:	0f b6 c0             	movzbl %al,%eax
  802fec:	29 c2                	sub    %eax,%edx
  802fee:	89 d0                	mov    %edx,%eax
  802ff0:	eb 18                	jmp    80300a <memcmp+0x50>
		s1++, s2++;
  802ff2:	ff 45 fc             	incl   -0x4(%ebp)
  802ff5:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802ff8:	8b 45 10             	mov    0x10(%ebp),%eax
  802ffb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ffe:	89 55 10             	mov    %edx,0x10(%ebp)
  803001:	85 c0                	test   %eax,%eax
  803003:	75 c9                	jne    802fce <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  803005:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80300a:	c9                   	leave  
  80300b:	c3                   	ret    

0080300c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80300c:	55                   	push   %ebp
  80300d:	89 e5                	mov    %esp,%ebp
  80300f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  803012:	8b 55 08             	mov    0x8(%ebp),%edx
  803015:	8b 45 10             	mov    0x10(%ebp),%eax
  803018:	01 d0                	add    %edx,%eax
  80301a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80301d:	eb 15                	jmp    803034 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80301f:	8b 45 08             	mov    0x8(%ebp),%eax
  803022:	8a 00                	mov    (%eax),%al
  803024:	0f b6 d0             	movzbl %al,%edx
  803027:	8b 45 0c             	mov    0xc(%ebp),%eax
  80302a:	0f b6 c0             	movzbl %al,%eax
  80302d:	39 c2                	cmp    %eax,%edx
  80302f:	74 0d                	je     80303e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  803031:	ff 45 08             	incl   0x8(%ebp)
  803034:	8b 45 08             	mov    0x8(%ebp),%eax
  803037:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80303a:	72 e3                	jb     80301f <memfind+0x13>
  80303c:	eb 01                	jmp    80303f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80303e:	90                   	nop
	return (void *) s;
  80303f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  803042:	c9                   	leave  
  803043:	c3                   	ret    

00803044 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  803044:	55                   	push   %ebp
  803045:	89 e5                	mov    %esp,%ebp
  803047:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80304a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  803051:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  803058:	eb 03                	jmp    80305d <strtol+0x19>
		s++;
  80305a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80305d:	8b 45 08             	mov    0x8(%ebp),%eax
  803060:	8a 00                	mov    (%eax),%al
  803062:	3c 20                	cmp    $0x20,%al
  803064:	74 f4                	je     80305a <strtol+0x16>
  803066:	8b 45 08             	mov    0x8(%ebp),%eax
  803069:	8a 00                	mov    (%eax),%al
  80306b:	3c 09                	cmp    $0x9,%al
  80306d:	74 eb                	je     80305a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80306f:	8b 45 08             	mov    0x8(%ebp),%eax
  803072:	8a 00                	mov    (%eax),%al
  803074:	3c 2b                	cmp    $0x2b,%al
  803076:	75 05                	jne    80307d <strtol+0x39>
		s++;
  803078:	ff 45 08             	incl   0x8(%ebp)
  80307b:	eb 13                	jmp    803090 <strtol+0x4c>
	else if (*s == '-')
  80307d:	8b 45 08             	mov    0x8(%ebp),%eax
  803080:	8a 00                	mov    (%eax),%al
  803082:	3c 2d                	cmp    $0x2d,%al
  803084:	75 0a                	jne    803090 <strtol+0x4c>
		s++, neg = 1;
  803086:	ff 45 08             	incl   0x8(%ebp)
  803089:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  803090:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803094:	74 06                	je     80309c <strtol+0x58>
  803096:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80309a:	75 20                	jne    8030bc <strtol+0x78>
  80309c:	8b 45 08             	mov    0x8(%ebp),%eax
  80309f:	8a 00                	mov    (%eax),%al
  8030a1:	3c 30                	cmp    $0x30,%al
  8030a3:	75 17                	jne    8030bc <strtol+0x78>
  8030a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a8:	40                   	inc    %eax
  8030a9:	8a 00                	mov    (%eax),%al
  8030ab:	3c 78                	cmp    $0x78,%al
  8030ad:	75 0d                	jne    8030bc <strtol+0x78>
		s += 2, base = 16;
  8030af:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8030b3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8030ba:	eb 28                	jmp    8030e4 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8030bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030c0:	75 15                	jne    8030d7 <strtol+0x93>
  8030c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c5:	8a 00                	mov    (%eax),%al
  8030c7:	3c 30                	cmp    $0x30,%al
  8030c9:	75 0c                	jne    8030d7 <strtol+0x93>
		s++, base = 8;
  8030cb:	ff 45 08             	incl   0x8(%ebp)
  8030ce:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8030d5:	eb 0d                	jmp    8030e4 <strtol+0xa0>
	else if (base == 0)
  8030d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030db:	75 07                	jne    8030e4 <strtol+0xa0>
		base = 10;
  8030dd:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8030e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e7:	8a 00                	mov    (%eax),%al
  8030e9:	3c 2f                	cmp    $0x2f,%al
  8030eb:	7e 19                	jle    803106 <strtol+0xc2>
  8030ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f0:	8a 00                	mov    (%eax),%al
  8030f2:	3c 39                	cmp    $0x39,%al
  8030f4:	7f 10                	jg     803106 <strtol+0xc2>
			dig = *s - '0';
  8030f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f9:	8a 00                	mov    (%eax),%al
  8030fb:	0f be c0             	movsbl %al,%eax
  8030fe:	83 e8 30             	sub    $0x30,%eax
  803101:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803104:	eb 42                	jmp    803148 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  803106:	8b 45 08             	mov    0x8(%ebp),%eax
  803109:	8a 00                	mov    (%eax),%al
  80310b:	3c 60                	cmp    $0x60,%al
  80310d:	7e 19                	jle    803128 <strtol+0xe4>
  80310f:	8b 45 08             	mov    0x8(%ebp),%eax
  803112:	8a 00                	mov    (%eax),%al
  803114:	3c 7a                	cmp    $0x7a,%al
  803116:	7f 10                	jg     803128 <strtol+0xe4>
			dig = *s - 'a' + 10;
  803118:	8b 45 08             	mov    0x8(%ebp),%eax
  80311b:	8a 00                	mov    (%eax),%al
  80311d:	0f be c0             	movsbl %al,%eax
  803120:	83 e8 57             	sub    $0x57,%eax
  803123:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803126:	eb 20                	jmp    803148 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  803128:	8b 45 08             	mov    0x8(%ebp),%eax
  80312b:	8a 00                	mov    (%eax),%al
  80312d:	3c 40                	cmp    $0x40,%al
  80312f:	7e 39                	jle    80316a <strtol+0x126>
  803131:	8b 45 08             	mov    0x8(%ebp),%eax
  803134:	8a 00                	mov    (%eax),%al
  803136:	3c 5a                	cmp    $0x5a,%al
  803138:	7f 30                	jg     80316a <strtol+0x126>
			dig = *s - 'A' + 10;
  80313a:	8b 45 08             	mov    0x8(%ebp),%eax
  80313d:	8a 00                	mov    (%eax),%al
  80313f:	0f be c0             	movsbl %al,%eax
  803142:	83 e8 37             	sub    $0x37,%eax
  803145:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  803148:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80314b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80314e:	7d 19                	jge    803169 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  803150:	ff 45 08             	incl   0x8(%ebp)
  803153:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803156:	0f af 45 10          	imul   0x10(%ebp),%eax
  80315a:	89 c2                	mov    %eax,%edx
  80315c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80315f:	01 d0                	add    %edx,%eax
  803161:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  803164:	e9 7b ff ff ff       	jmp    8030e4 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  803169:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80316a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80316e:	74 08                	je     803178 <strtol+0x134>
		*endptr = (char *) s;
  803170:	8b 45 0c             	mov    0xc(%ebp),%eax
  803173:	8b 55 08             	mov    0x8(%ebp),%edx
  803176:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  803178:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80317c:	74 07                	je     803185 <strtol+0x141>
  80317e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803181:	f7 d8                	neg    %eax
  803183:	eb 03                	jmp    803188 <strtol+0x144>
  803185:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803188:	c9                   	leave  
  803189:	c3                   	ret    

0080318a <ltostr>:

void
ltostr(long value, char *str)
{
  80318a:	55                   	push   %ebp
  80318b:	89 e5                	mov    %esp,%ebp
  80318d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  803190:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  803197:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80319e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031a2:	79 13                	jns    8031b7 <ltostr+0x2d>
	{
		neg = 1;
  8031a4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8031ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031ae:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8031b1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8031b4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8031b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ba:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8031bf:	99                   	cltd   
  8031c0:	f7 f9                	idiv   %ecx
  8031c2:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8031c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8031c8:	8d 50 01             	lea    0x1(%eax),%edx
  8031cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8031ce:	89 c2                	mov    %eax,%edx
  8031d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031d3:	01 d0                	add    %edx,%eax
  8031d5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8031d8:	83 c2 30             	add    $0x30,%edx
  8031db:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8031dd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8031e0:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8031e5:	f7 e9                	imul   %ecx
  8031e7:	c1 fa 02             	sar    $0x2,%edx
  8031ea:	89 c8                	mov    %ecx,%eax
  8031ec:	c1 f8 1f             	sar    $0x1f,%eax
  8031ef:	29 c2                	sub    %eax,%edx
  8031f1:	89 d0                	mov    %edx,%eax
  8031f3:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8031f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031fa:	75 bb                	jne    8031b7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8031fc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  803203:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803206:	48                   	dec    %eax
  803207:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80320a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80320e:	74 3d                	je     80324d <ltostr+0xc3>
		start = 1 ;
  803210:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  803217:	eb 34                	jmp    80324d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  803219:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80321c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80321f:	01 d0                	add    %edx,%eax
  803221:	8a 00                	mov    (%eax),%al
  803223:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  803226:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803229:	8b 45 0c             	mov    0xc(%ebp),%eax
  80322c:	01 c2                	add    %eax,%edx
  80322e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  803231:	8b 45 0c             	mov    0xc(%ebp),%eax
  803234:	01 c8                	add    %ecx,%eax
  803236:	8a 00                	mov    (%eax),%al
  803238:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80323a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80323d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803240:	01 c2                	add    %eax,%edx
  803242:	8a 45 eb             	mov    -0x15(%ebp),%al
  803245:	88 02                	mov    %al,(%edx)
		start++ ;
  803247:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80324a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80324d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803250:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803253:	7c c4                	jl     803219 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  803255:	8b 55 f8             	mov    -0x8(%ebp),%edx
  803258:	8b 45 0c             	mov    0xc(%ebp),%eax
  80325b:	01 d0                	add    %edx,%eax
  80325d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  803260:	90                   	nop
  803261:	c9                   	leave  
  803262:	c3                   	ret    

00803263 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  803263:	55                   	push   %ebp
  803264:	89 e5                	mov    %esp,%ebp
  803266:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  803269:	ff 75 08             	pushl  0x8(%ebp)
  80326c:	e8 c4 f9 ff ff       	call   802c35 <strlen>
  803271:	83 c4 04             	add    $0x4,%esp
  803274:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  803277:	ff 75 0c             	pushl  0xc(%ebp)
  80327a:	e8 b6 f9 ff ff       	call   802c35 <strlen>
  80327f:	83 c4 04             	add    $0x4,%esp
  803282:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  803285:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80328c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803293:	eb 17                	jmp    8032ac <strcconcat+0x49>
		final[s] = str1[s] ;
  803295:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803298:	8b 45 10             	mov    0x10(%ebp),%eax
  80329b:	01 c2                	add    %eax,%edx
  80329d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8032a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8032a3:	01 c8                	add    %ecx,%eax
  8032a5:	8a 00                	mov    (%eax),%al
  8032a7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8032a9:	ff 45 fc             	incl   -0x4(%ebp)
  8032ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032af:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032b2:	7c e1                	jl     803295 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8032b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8032bb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8032c2:	eb 1f                	jmp    8032e3 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8032c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032c7:	8d 50 01             	lea    0x1(%eax),%edx
  8032ca:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8032cd:	89 c2                	mov    %eax,%edx
  8032cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8032d2:	01 c2                	add    %eax,%edx
  8032d4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8032d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032da:	01 c8                	add    %ecx,%eax
  8032dc:	8a 00                	mov    (%eax),%al
  8032de:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8032e0:	ff 45 f8             	incl   -0x8(%ebp)
  8032e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8032e6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8032e9:	7c d9                	jl     8032c4 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8032eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8032ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8032f1:	01 d0                	add    %edx,%eax
  8032f3:	c6 00 00             	movb   $0x0,(%eax)
}
  8032f6:	90                   	nop
  8032f7:	c9                   	leave  
  8032f8:	c3                   	ret    

008032f9 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8032f9:	55                   	push   %ebp
  8032fa:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8032fc:	8b 45 14             	mov    0x14(%ebp),%eax
  8032ff:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803305:	8b 45 14             	mov    0x14(%ebp),%eax
  803308:	8b 00                	mov    (%eax),%eax
  80330a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803311:	8b 45 10             	mov    0x10(%ebp),%eax
  803314:	01 d0                	add    %edx,%eax
  803316:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80331c:	eb 0c                	jmp    80332a <strsplit+0x31>
			*string++ = 0;
  80331e:	8b 45 08             	mov    0x8(%ebp),%eax
  803321:	8d 50 01             	lea    0x1(%eax),%edx
  803324:	89 55 08             	mov    %edx,0x8(%ebp)
  803327:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80332a:	8b 45 08             	mov    0x8(%ebp),%eax
  80332d:	8a 00                	mov    (%eax),%al
  80332f:	84 c0                	test   %al,%al
  803331:	74 18                	je     80334b <strsplit+0x52>
  803333:	8b 45 08             	mov    0x8(%ebp),%eax
  803336:	8a 00                	mov    (%eax),%al
  803338:	0f be c0             	movsbl %al,%eax
  80333b:	50                   	push   %eax
  80333c:	ff 75 0c             	pushl  0xc(%ebp)
  80333f:	e8 83 fa ff ff       	call   802dc7 <strchr>
  803344:	83 c4 08             	add    $0x8,%esp
  803347:	85 c0                	test   %eax,%eax
  803349:	75 d3                	jne    80331e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80334b:	8b 45 08             	mov    0x8(%ebp),%eax
  80334e:	8a 00                	mov    (%eax),%al
  803350:	84 c0                	test   %al,%al
  803352:	74 5a                	je     8033ae <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803354:	8b 45 14             	mov    0x14(%ebp),%eax
  803357:	8b 00                	mov    (%eax),%eax
  803359:	83 f8 0f             	cmp    $0xf,%eax
  80335c:	75 07                	jne    803365 <strsplit+0x6c>
		{
			return 0;
  80335e:	b8 00 00 00 00       	mov    $0x0,%eax
  803363:	eb 66                	jmp    8033cb <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  803365:	8b 45 14             	mov    0x14(%ebp),%eax
  803368:	8b 00                	mov    (%eax),%eax
  80336a:	8d 48 01             	lea    0x1(%eax),%ecx
  80336d:	8b 55 14             	mov    0x14(%ebp),%edx
  803370:	89 0a                	mov    %ecx,(%edx)
  803372:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803379:	8b 45 10             	mov    0x10(%ebp),%eax
  80337c:	01 c2                	add    %eax,%edx
  80337e:	8b 45 08             	mov    0x8(%ebp),%eax
  803381:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  803383:	eb 03                	jmp    803388 <strsplit+0x8f>
			string++;
  803385:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  803388:	8b 45 08             	mov    0x8(%ebp),%eax
  80338b:	8a 00                	mov    (%eax),%al
  80338d:	84 c0                	test   %al,%al
  80338f:	74 8b                	je     80331c <strsplit+0x23>
  803391:	8b 45 08             	mov    0x8(%ebp),%eax
  803394:	8a 00                	mov    (%eax),%al
  803396:	0f be c0             	movsbl %al,%eax
  803399:	50                   	push   %eax
  80339a:	ff 75 0c             	pushl  0xc(%ebp)
  80339d:	e8 25 fa ff ff       	call   802dc7 <strchr>
  8033a2:	83 c4 08             	add    $0x8,%esp
  8033a5:	85 c0                	test   %eax,%eax
  8033a7:	74 dc                	je     803385 <strsplit+0x8c>
			string++;
	}
  8033a9:	e9 6e ff ff ff       	jmp    80331c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8033ae:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8033af:	8b 45 14             	mov    0x14(%ebp),%eax
  8033b2:	8b 00                	mov    (%eax),%eax
  8033b4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8033bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8033be:	01 d0                	add    %edx,%eax
  8033c0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8033c6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8033cb:	c9                   	leave  
  8033cc:	c3                   	ret    

008033cd <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8033cd:	55                   	push   %ebp
  8033ce:	89 e5                	mov    %esp,%ebp
  8033d0:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8033d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8033d6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8033d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8033e0:	eb 4a                	jmp    80342c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8033e2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8033e8:	01 c2                	add    %eax,%edx
  8033ea:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8033ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033f0:	01 c8                	add    %ecx,%eax
  8033f2:	8a 00                	mov    (%eax),%al
  8033f4:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8033f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033fc:	01 d0                	add    %edx,%eax
  8033fe:	8a 00                	mov    (%eax),%al
  803400:	3c 40                	cmp    $0x40,%al
  803402:	7e 25                	jle    803429 <str2lower+0x5c>
  803404:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803407:	8b 45 0c             	mov    0xc(%ebp),%eax
  80340a:	01 d0                	add    %edx,%eax
  80340c:	8a 00                	mov    (%eax),%al
  80340e:	3c 5a                	cmp    $0x5a,%al
  803410:	7f 17                	jg     803429 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803412:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803415:	8b 45 08             	mov    0x8(%ebp),%eax
  803418:	01 d0                	add    %edx,%eax
  80341a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80341d:	8b 55 08             	mov    0x8(%ebp),%edx
  803420:	01 ca                	add    %ecx,%edx
  803422:	8a 12                	mov    (%edx),%dl
  803424:	83 c2 20             	add    $0x20,%edx
  803427:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803429:	ff 45 fc             	incl   -0x4(%ebp)
  80342c:	ff 75 0c             	pushl  0xc(%ebp)
  80342f:	e8 01 f8 ff ff       	call   802c35 <strlen>
  803434:	83 c4 04             	add    $0x4,%esp
  803437:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80343a:	7f a6                	jg     8033e2 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80343c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80343f:	c9                   	leave  
  803440:	c3                   	ret    

00803441 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803441:	55                   	push   %ebp
  803442:	89 e5                	mov    %esp,%ebp
  803444:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  803447:	a1 10 70 80 00       	mov    0x807010,%eax
  80344c:	85 c0                	test   %eax,%eax
  80344e:	74 2d                	je     80347d <uheap_init+0x3c>
	{
		buddy_init();
  803450:	e8 38 0d 00 00       	call   80418d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803455:	e8 e2 0b 00 00       	call   80403c <sys_get_uheap_strategy>
  80345a:	a3 4c 72 94 00       	mov    %eax,0x94724c
		uheapPageAllocStart = USER_HEAP_START;
  80345f:	c7 05 20 73 94 00 00 	movl   $0x80000000,0x947320
  803466:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  803469:	c7 05 54 72 94 00 00 	movl   $0x80000000,0x947254
  803470:	00 00 80 
		__firstTimeFlag = 0;
  803473:	c7 05 10 70 80 00 00 	movl   $0x0,0x807010
  80347a:	00 00 00 
	}
}
  80347d:	90                   	nop
  80347e:	c9                   	leave  
  80347f:	c3                   	ret    

00803480 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  803480:	55                   	push   %ebp
  803481:	89 e5                	mov    %esp,%ebp
  803483:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  803486:	8b 45 08             	mov    0x8(%ebp),%eax
  803489:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80348c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80348f:	05 00 00 00 80       	add    $0x80000000,%eax
  803494:	c1 e8 0c             	shr    $0xc,%eax
  803497:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80349a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80349d:	c9                   	leave  
  80349e:	c3                   	ret    

0080349f <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80349f:	55                   	push   %ebp
  8034a0:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8034a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8034a5:	05 00 00 08 00       	add    $0x80000,%eax
  8034aa:	c1 e0 0c             	shl    $0xc,%eax
}
  8034ad:	5d                   	pop    %ebp
  8034ae:	c3                   	ret    

008034af <uremgap>:

void uremgap(uint32 curgap)
{
  8034af:	55                   	push   %ebp
  8034b0:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8034b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8034b5:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034bc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034c1:	74 1d                	je     8034e0 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8034c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8034c6:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8034cd:	8b 55 08             	mov    0x8(%ebp),%edx
  8034d0:	8b 14 95 80 73 a4 00 	mov    0xa47380(,%edx,4),%edx
  8034d7:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
  8034de:	eb 0f                	jmp    8034ef <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8034e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8034e3:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8034ea:	a3 0c 70 80 00       	mov    %eax,0x80700c

    if (uprev[curgap] != UMAXXING)
  8034ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f2:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8034f9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034fe:	74 1d                	je     80351d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803500:	8b 45 08             	mov    0x8(%ebp),%eax
  803503:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80350a:	8b 55 08             	mov    0x8(%ebp),%edx
  80350d:	8b 14 95 60 73 9c 00 	mov    0x9c7360(,%edx,4),%edx
  803514:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
  80351b:	eb 0f                	jmp    80352c <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80351d:	8b 45 08             	mov    0x8(%ebp),%eax
  803520:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803527:	a3 08 70 80 00       	mov    %eax,0x807008

    unext[curgap] = UMAXXING;
  80352c:	8b 45 08             	mov    0x8(%ebp),%eax
  80352f:	c7 04 85 60 73 9c 00 	movl   $0xa0000000,0x9c7360(,%eax,4)
  803536:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80353a:	8b 45 08             	mov    0x8(%ebp),%eax
  80353d:	c7 04 85 80 73 a4 00 	movl   $0xa0000000,0xa47380(,%eax,4)
  803544:	00 00 00 a0 
}
  803548:	90                   	nop
  803549:	5d                   	pop    %ebp
  80354a:	c3                   	ret    

0080354b <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  80354b:	55                   	push   %ebp
  80354c:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80354e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803551:	8b 55 08             	mov    0x8(%ebp),%edx
  803554:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)

    if (idxafter == UMAXXING)
  80355b:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  803562:	75 1a                	jne    80357e <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  803564:	8b 15 08 70 80 00    	mov    0x807008,%edx
  80356a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80356d:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
        UFirstGap = curgap;
  803574:	8b 45 0c             	mov    0xc(%ebp),%eax
  803577:	a3 08 70 80 00       	mov    %eax,0x807008
  80357c:	eb 21                	jmp    80359f <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80357e:	8b 45 08             	mov    0x8(%ebp),%eax
  803581:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803588:	8b 45 0c             	mov    0xc(%ebp),%eax
  80358b:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
        unext[idxafter] = curgap;
  803592:	8b 45 08             	mov    0x8(%ebp),%eax
  803595:	8b 55 0c             	mov    0xc(%ebp),%edx
  803598:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80359f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035a2:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8035a9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8035ae:	74 16                	je     8035c6 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8035b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035b3:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8035ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035bd:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
    else
        ULastGap = curgap;
}
  8035c4:	eb 08                	jmp    8035ce <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8035c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035c9:	a3 0c 70 80 00       	mov    %eax,0x80700c
}
  8035ce:	90                   	nop
  8035cf:	5d                   	pop    %ebp
  8035d0:	c3                   	ret    

008035d1 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8035d1:	55                   	push   %ebp
  8035d2:	89 e5                	mov    %esp,%ebp
  8035d4:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8035d7:	83 ec 0c             	sub    $0xc,%esp
  8035da:	68 00 10 00 00       	push   $0x1000
  8035df:	e8 6a 00 00 00       	call   80364e <malloc>
  8035e4:	83 c4 10             	add    $0x10,%esp
  8035e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8035ea:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035ee:	75 07                	jne    8035f7 <create_buddy_space+0x26>
  8035f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8035f5:	eb 22                	jmp    803619 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8035f7:	83 ec 0c             	sub    $0xc,%esp
  8035fa:	ff 75 f4             	pushl  -0xc(%ebp)
  8035fd:	e8 7e fe ff ff       	call   803480 <ugetindex>
  803602:	83 c4 10             	add    $0x10,%esp
  803605:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803608:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80360b:	c7 04 85 a0 73 ac 00 	movl   $0x1,0xac73a0(,%eax,4)
  803612:	01 00 00 00 
	return va;
  803616:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803619:	c9                   	leave  
  80361a:	c3                   	ret    

0080361b <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80361b:	55                   	push   %ebp
  80361c:	89 e5                	mov    %esp,%ebp
  80361e:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803621:	ff 75 08             	pushl  0x8(%ebp)
  803624:	e8 57 fe ff ff       	call   803480 <ugetindex>
  803629:	83 c4 04             	add    $0x4,%esp
  80362c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80362f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803632:	c7 04 85 a0 73 ac 00 	movl   $0x0,0xac73a0(,%eax,4)
  803639:	00 00 00 00 
	free(va);
  80363d:	83 ec 0c             	sub    $0xc,%esp
  803640:	ff 75 08             	pushl  0x8(%ebp)
  803643:	e8 4c 02 00 00       	call   803894 <free>
  803648:	83 c4 10             	add    $0x10,%esp
}
  80364b:	90                   	nop
  80364c:	c9                   	leave  
  80364d:	c3                   	ret    

0080364e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80364e:	55                   	push   %ebp
  80364f:	89 e5                	mov    %esp,%ebp
  803651:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803654:	e8 e8 fd ff ff       	call   803441 <uheap_init>
	if (size == 0) return NULL ;
  803659:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80365d:	75 0a                	jne    803669 <malloc+0x1b>
  80365f:	b8 00 00 00 00       	mov    $0x0,%eax
  803664:	e9 29 02 00 00       	jmp    803892 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803669:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  803670:	77 13                	ja     803685 <malloc+0x37>
  803672:	83 ec 0c             	sub    $0xc,%esp
  803675:	ff 75 08             	pushl  0x8(%ebp)
  803678:	e8 ca 0b 00 00       	call   804247 <alloc_block>
  80367d:	83 c4 10             	add    $0x10,%esp
  803680:	e9 0d 02 00 00       	jmp    803892 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803685:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80368c:	76 0a                	jbe    803698 <malloc+0x4a>
  80368e:	b8 00 00 00 00       	mov    $0x0,%eax
  803693:	e9 fa 01 00 00       	jmp    803892 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803698:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80369f:	8b 55 08             	mov    0x8(%ebp),%edx
  8036a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8036a5:	01 d0                	add    %edx,%eax
  8036a7:	48                   	dec    %eax
  8036a8:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8036ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8036b3:	f7 75 ec             	divl   -0x14(%ebp)
  8036b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036b9:	29 d0                	sub    %edx,%eax
  8036bb:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8036be:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8036c5:	a1 08 70 80 00       	mov    0x807008,%eax
  8036ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8036cd:	eb 4b                	jmp    80371a <malloc+0xcc>
	{
		if(usz[cur] == size){
  8036cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036d2:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8036d9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8036dc:	75 08                	jne    8036e6 <malloc+0x98>
			mx = cur;
  8036de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8036e4:	eb 3d                	jmp    803723 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8036e6:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8036ed:	74 18                	je     803707 <malloc+0xb9>
  8036ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036f2:	8b 14 85 40 73 94 00 	mov    0x947340(,%eax,4),%edx
  8036f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036fc:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803703:	39 c2                	cmp    %eax,%edx
  803705:	73 06                	jae    80370d <malloc+0xbf>
  803707:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80370a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80370d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803710:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803717:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80371a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803721:	75 ac                	jne    8036cf <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803723:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80372a:	0f 84 a3 00 00 00    	je     8037d3 <malloc+0x185>
  803730:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803733:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80373a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80373d:	0f 86 90 00 00 00    	jbe    8037d3 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  803743:	83 ec 0c             	sub    $0xc,%esp
  803746:	ff 75 f0             	pushl  -0x10(%ebp)
  803749:	e8 51 fd ff ff       	call   80349f <ugetaddr>
  80374e:	83 c4 10             	add    $0x10,%esp
  803751:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803754:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803757:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80375e:	2b 45 08             	sub    0x8(%ebp),%eax
  803761:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803764:	8b 45 08             	mov    0x8(%ebp),%eax
  803767:	c1 e8 0c             	shr    $0xc,%eax
  80376a:	89 c2                	mov    %eax,%edx
  80376c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80376f:	01 d0                	add    %edx,%eax
  803771:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803774:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803777:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  80377e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  803781:	83 ec 0c             	sub    $0xc,%esp
  803784:	ff 75 f0             	pushl  -0x10(%ebp)
  803787:	e8 23 fd ff ff       	call   8034af <uremgap>
  80378c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80378f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803792:	8b 55 08             	mov    0x8(%ebp),%edx
  803795:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		usz[newadd] = newsz;
  80379c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80379f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8037a2:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		uaddgap(prv, newadd);
  8037a9:	83 ec 08             	sub    $0x8,%esp
  8037ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8037af:	ff 75 d8             	pushl  -0x28(%ebp)
  8037b2:	e8 94 fd ff ff       	call   80354b <uaddgap>
  8037b7:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8037ba:	83 ec 08             	sub    $0x8,%esp
  8037bd:	ff 75 08             	pushl  0x8(%ebp)
  8037c0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8037c3:	e8 a9 09 00 00       	call   804171 <sys_allocate_user_mem>
  8037c8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8037cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8037ce:	e9 bf 00 00 00       	jmp    803892 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8037d3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8037da:	74 51                	je     80382d <malloc+0x1df>
  8037dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037df:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8037e6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8037e9:	75 42                	jne    80382d <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8037eb:	83 ec 0c             	sub    $0xc,%esp
  8037ee:	ff 75 f0             	pushl  -0x10(%ebp)
  8037f1:	e8 a9 fc ff ff       	call   80349f <ugetaddr>
  8037f6:	83 c4 10             	add    $0x10,%esp
  8037f9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8037fc:	83 ec 0c             	sub    $0xc,%esp
  8037ff:	ff 75 f0             	pushl  -0x10(%ebp)
  803802:	e8 a8 fc ff ff       	call   8034af <uremgap>
  803807:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80380a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80380d:	8b 55 08             	mov    0x8(%ebp),%edx
  803810:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803817:	83 ec 08             	sub    $0x8,%esp
  80381a:	ff 75 08             	pushl  0x8(%ebp)
  80381d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803820:	e8 4c 09 00 00       	call   804171 <sys_allocate_user_mem>
  803825:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803828:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80382b:	eb 65                	jmp    803892 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80382d:	a1 54 72 94 00       	mov    0x947254,%eax
  803832:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803837:	29 c2                	sub    %eax,%edx
  803839:	89 d0                	mov    %edx,%eax
  80383b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80383e:	73 07                	jae    803847 <malloc+0x1f9>
  803840:	b8 00 00 00 00       	mov    $0x0,%eax
  803845:	eb 4b                	jmp    803892 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  803847:	a1 54 72 94 00       	mov    0x947254,%eax
  80384c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80384f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803852:	83 ec 0c             	sub    $0xc,%esp
  803855:	50                   	push   %eax
  803856:	e8 25 fc ff ff       	call   803480 <ugetindex>
  80385b:	83 c4 10             	add    $0x10,%esp
  80385e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803861:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803864:	8b 55 08             	mov    0x8(%ebp),%edx
  803867:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		uheapPageAllocBreak += size;
  80386e:	8b 15 54 72 94 00    	mov    0x947254,%edx
  803874:	8b 45 08             	mov    0x8(%ebp),%eax
  803877:	01 d0                	add    %edx,%eax
  803879:	a3 54 72 94 00       	mov    %eax,0x947254
		sys_allocate_user_mem(ret, size);
  80387e:	83 ec 08             	sub    $0x8,%esp
  803881:	ff 75 08             	pushl  0x8(%ebp)
  803884:	ff 75 d0             	pushl  -0x30(%ebp)
  803887:	e8 e5 08 00 00       	call   804171 <sys_allocate_user_mem>
  80388c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80388f:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803892:	c9                   	leave  
  803893:	c3                   	ret    

00803894 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803894:	55                   	push   %ebp
  803895:	89 e5                	mov    %esp,%ebp
  803897:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80389a:	8b 45 08             	mov    0x8(%ebp),%eax
  80389d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8038a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038a3:	85 c0                	test   %eax,%eax
  8038a5:	0f 89 fd 01 00 00    	jns    803aa8 <free+0x214>
  8038ab:	a1 54 72 94 00       	mov    0x947254,%eax
  8038b0:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8038b3:	0f 83 ef 01 00 00    	jae    803aa8 <free+0x214>
  8038b9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8038bd:	0f 84 e5 01 00 00    	je     803aa8 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8038c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038c6:	50                   	push   %eax
  8038c7:	e8 b4 fb ff ff       	call   803480 <ugetindex>
  8038cc:	83 c4 04             	add    $0x4,%esp
  8038cf:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8038d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8038d5:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  8038dc:	85 c0                	test   %eax,%eax
  8038de:	74 13                	je     8038f3 <free+0x5f>
		free_block(virtual_address);
  8038e0:	83 ec 0c             	sub    $0xc,%esp
  8038e3:	ff 75 08             	pushl  0x8(%ebp)
  8038e6:	e8 12 0e 00 00       	call   8046fd <free_block>
  8038eb:	83 c4 10             	add    $0x10,%esp
		return;
  8038ee:	e9 b9 01 00 00       	jmp    803aac <free+0x218>
	}
	uint32 size = usz[index];
  8038f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8038f6:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8038fd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803900:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803903:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803906:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80390d:	a1 08 70 80 00       	mov    0x807008,%eax
  803912:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803915:	eb 1b                	jmp    803932 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80391a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80391d:	73 1e                	jae    80393d <free+0xa9>
  80391f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803922:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803925:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803928:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80392f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803932:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803939:	75 dc                	jne    803917 <free+0x83>
  80393b:	eb 01                	jmp    80393e <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80393d:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80393e:	83 ec 08             	sub    $0x8,%esp
  803941:	ff 75 e0             	pushl  -0x20(%ebp)
  803944:	ff 75 f0             	pushl  -0x10(%ebp)
  803947:	e8 ff fb ff ff       	call   80354b <uaddgap>
  80394c:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80394f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803952:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803959:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80395c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80395f:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803966:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803969:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803970:	74 55                	je     8039c7 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803972:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803975:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80397c:	c1 e8 0c             	shr    $0xc,%eax
  80397f:	89 c2                	mov    %eax,%edx
  803981:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803984:	01 d0                	add    %edx,%eax
  803986:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803989:	75 3c                	jne    8039c7 <free+0x133>
			usz[cur] += usz[nxt];
  80398b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80398e:	8b 14 85 40 73 94 00 	mov    0x947340(,%eax,4),%edx
  803995:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803998:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80399f:	01 c2                	add    %eax,%edx
  8039a1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039a4:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
			usz[nxt] = 0;
  8039ab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039ae:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  8039b5:	00 00 00 00 
			uremgap(nxt);
  8039b9:	83 ec 0c             	sub    $0xc,%esp
  8039bc:	ff 75 dc             	pushl  -0x24(%ebp)
  8039bf:	e8 eb fa ff ff       	call   8034af <uremgap>
  8039c4:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8039c7:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8039ce:	74 5b                	je     803a2b <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8039d0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8039d3:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039da:	c1 e8 0c             	shr    $0xc,%eax
  8039dd:	89 c2                	mov    %eax,%edx
  8039df:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8039e2:	01 d0                	add    %edx,%eax
  8039e4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8039e7:	75 42                	jne    803a2b <free+0x197>
			usz[prv] += usz[cur];
  8039e9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8039ec:	8b 14 85 40 73 94 00 	mov    0x947340(,%eax,4),%edx
  8039f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039f6:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039fd:	01 c2                	add    %eax,%edx
  8039ff:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a02:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
			usz[cur] = 0;
  803a09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a0c:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803a13:	00 00 00 00 
			uremgap(cur);
  803a17:	83 ec 0c             	sub    $0xc,%esp
  803a1a:	ff 75 e0             	pushl  -0x20(%ebp)
  803a1d:	e8 8d fa ff ff       	call   8034af <uremgap>
  803a22:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803a25:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a28:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803a2b:	83 ec 08             	sub    $0x8,%esp
  803a2e:	ff 75 e4             	pushl  -0x1c(%ebp)
  803a31:	ff 75 ec             	pushl  -0x14(%ebp)
  803a34:	e8 1c 07 00 00       	call   804155 <sys_free_user_mem>
  803a39:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803a3c:	eb 5c                	jmp    803a9a <free+0x206>
		uint32 tmp = ULastGap;
  803a3e:	a1 0c 70 80 00       	mov    0x80700c,%eax
  803a43:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803a46:	83 ec 0c             	sub    $0xc,%esp
  803a49:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a4c:	e8 4e fa ff ff       	call   80349f <ugetaddr>
  803a51:	83 c4 10             	add    $0x10,%esp
  803a54:	89 c2                	mov    %eax,%edx
  803a56:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a59:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803a60:	01 c2                	add    %eax,%edx
  803a62:	a1 54 72 94 00       	mov    0x947254,%eax
  803a67:	39 c2                	cmp    %eax,%edx
  803a69:	75 40                	jne    803aab <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803a6b:	83 ec 0c             	sub    $0xc,%esp
  803a6e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a71:	e8 29 fa ff ff       	call   80349f <ugetaddr>
  803a76:	83 c4 10             	add    $0x10,%esp
  803a79:	a3 54 72 94 00       	mov    %eax,0x947254
		uremgap(tmp);
  803a7e:	83 ec 0c             	sub    $0xc,%esp
  803a81:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a84:	e8 26 fa ff ff       	call   8034af <uremgap>
  803a89:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803a8c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a8f:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803a96:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803a9a:	a1 0c 70 80 00       	mov    0x80700c,%eax
  803a9f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803aa4:	75 98                	jne    803a3e <free+0x1aa>
  803aa6:	eb 04                	jmp    803aac <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803aa8:	90                   	nop
  803aa9:	eb 01                	jmp    803aac <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803aab:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803aac:	c9                   	leave  
  803aad:	c3                   	ret    

00803aae <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803aae:	55                   	push   %ebp
  803aaf:	89 e5                	mov    %esp,%ebp
  803ab1:	83 ec 38             	sub    $0x38,%esp
  803ab4:	8b 45 10             	mov    0x10(%ebp),%eax
  803ab7:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803aba:	e8 82 f9 ff ff       	call   803441 <uheap_init>
	if (size == 0) return NULL ;
  803abf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803ac3:	75 0a                	jne    803acf <smalloc+0x21>
  803ac5:	b8 00 00 00 00       	mov    $0x0,%eax
  803aca:	e9 87 00 00 00       	jmp    803b56 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803acf:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803ad6:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ad9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803adc:	01 d0                	add    %edx,%eax
  803ade:	48                   	dec    %eax
  803adf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803ae2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ae5:	ba 00 00 00 00       	mov    $0x0,%edx
  803aea:	f7 75 f4             	divl   -0xc(%ebp)
  803aed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803af0:	29 d0                	sub    %edx,%eax
  803af2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803af5:	83 ec 0c             	sub    $0xc,%esp
  803af8:	ff 75 ec             	pushl  -0x14(%ebp)
  803afb:	e8 4e fb ff ff       	call   80364e <malloc>
  803b00:	83 c4 10             	add    $0x10,%esp
  803b03:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803b06:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803b0a:	75 07                	jne    803b13 <smalloc+0x65>
  803b0c:	b8 00 00 00 00       	mov    $0x0,%eax
  803b11:	eb 43                	jmp    803b56 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803b13:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803b17:	ff 75 e8             	pushl  -0x18(%ebp)
  803b1a:	50                   	push   %eax
  803b1b:	ff 75 0c             	pushl  0xc(%ebp)
  803b1e:	ff 75 08             	pushl  0x8(%ebp)
  803b21:	e8 eb 02 00 00       	call   803e11 <sys_create_shared_object>
  803b26:	83 c4 10             	add    $0x10,%esp
  803b29:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803b2c:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803b30:	74 0c                	je     803b3e <smalloc+0x90>
  803b32:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803b36:	74 06                	je     803b3e <smalloc+0x90>
  803b38:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803b3c:	75 15                	jne    803b53 <smalloc+0xa5>
		free(va);
  803b3e:	83 ec 0c             	sub    $0xc,%esp
  803b41:	ff 75 e8             	pushl  -0x18(%ebp)
  803b44:	e8 4b fd ff ff       	call   803894 <free>
  803b49:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803b4c:	b8 00 00 00 00       	mov    $0x0,%eax
  803b51:	eb 03                	jmp    803b56 <smalloc+0xa8>
	}
	return va;
  803b53:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803b56:	c9                   	leave  
  803b57:	c3                   	ret    

00803b58 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803b58:	55                   	push   %ebp
  803b59:	89 e5                	mov    %esp,%ebp
  803b5b:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803b5e:	e8 de f8 ff ff       	call   803441 <uheap_init>
	//==============================================================
	int size = 0;
  803b63:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  803b6d:	83 ec 04             	sub    $0x4,%esp
  803b70:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803b73:	52                   	push   %edx
  803b74:	ff 75 0c             	pushl  0xc(%ebp)
  803b77:	50                   	push   %eax
  803b78:	e8 be 02 00 00       	call   803e3b <sys_get_share_info>
  803b7d:	83 c4 10             	add    $0x10,%esp
  803b80:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  803b83:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803b87:	75 07                	jne    803b90 <sget+0x38>
  803b89:	b8 00 00 00 00       	mov    $0x0,%eax
  803b8e:	eb 6b                	jmp    803bfb <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  803b90:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803b97:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803b9a:	89 c2                	mov    %eax,%edx
  803b9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b9f:	01 d0                	add    %edx,%eax
  803ba1:	48                   	dec    %eax
  803ba2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803ba5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ba8:	ba 00 00 00 00       	mov    $0x0,%edx
  803bad:	f7 75 f0             	divl   -0x10(%ebp)
  803bb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803bb3:	29 d0                	sub    %edx,%eax
  803bb5:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803bb8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bbb:	83 ec 0c             	sub    $0xc,%esp
  803bbe:	50                   	push   %eax
  803bbf:	e8 8a fa ff ff       	call   80364e <malloc>
  803bc4:	83 c4 10             	add    $0x10,%esp
  803bc7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803bca:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803bce:	75 07                	jne    803bd7 <sget+0x7f>
  803bd0:	b8 00 00 00 00       	mov    $0x0,%eax
  803bd5:	eb 24                	jmp    803bfb <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803bd7:	83 ec 08             	sub    $0x8,%esp
  803bda:	ff 75 e8             	pushl  -0x18(%ebp)
  803bdd:	ff 75 f4             	pushl  -0xc(%ebp)
  803be0:	e8 74 02 00 00       	call   803e59 <sys_get_shared_object>
  803be5:	83 c4 10             	add    $0x10,%esp
  803be8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803beb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803bef:	75 05                	jne    803bf6 <sget+0x9e>
  803bf1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803bf4:	eb 05                	jmp    803bfb <sget+0xa3>
	else return NULL;
  803bf6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803bfb:	c9                   	leave  
  803bfc:	c3                   	ret    

00803bfd <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803bfd:	55                   	push   %ebp
  803bfe:	89 e5                	mov    %esp,%ebp
  803c00:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803c03:	83 ec 04             	sub    $0x4,%esp
  803c06:	68 48 5f 80 00       	push   $0x805f48
  803c0b:	68 10 01 00 00       	push   $0x110
  803c10:	68 6c 5f 80 00       	push   $0x805f6c
  803c15:	e8 74 e6 ff ff       	call   80228e <_panic>

00803c1a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803c1a:	55                   	push   %ebp
  803c1b:	89 e5                	mov    %esp,%ebp
  803c1d:	57                   	push   %edi
  803c1e:	56                   	push   %esi
  803c1f:	53                   	push   %ebx
  803c20:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803c23:	8b 45 08             	mov    0x8(%ebp),%eax
  803c26:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c29:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803c2c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803c2f:	8b 7d 18             	mov    0x18(%ebp),%edi
  803c32:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803c35:	cd 30                	int    $0x30
  803c37:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803c3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803c3d:	83 c4 10             	add    $0x10,%esp
  803c40:	5b                   	pop    %ebx
  803c41:	5e                   	pop    %esi
  803c42:	5f                   	pop    %edi
  803c43:	5d                   	pop    %ebp
  803c44:	c3                   	ret    

00803c45 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803c45:	55                   	push   %ebp
  803c46:	89 e5                	mov    %esp,%ebp
  803c48:	83 ec 04             	sub    $0x4,%esp
  803c4b:	8b 45 10             	mov    0x10(%ebp),%eax
  803c4e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803c51:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c54:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803c58:	8b 45 08             	mov    0x8(%ebp),%eax
  803c5b:	6a 00                	push   $0x0
  803c5d:	51                   	push   %ecx
  803c5e:	52                   	push   %edx
  803c5f:	ff 75 0c             	pushl  0xc(%ebp)
  803c62:	50                   	push   %eax
  803c63:	6a 00                	push   $0x0
  803c65:	e8 b0 ff ff ff       	call   803c1a <syscall>
  803c6a:	83 c4 18             	add    $0x18,%esp
}
  803c6d:	90                   	nop
  803c6e:	c9                   	leave  
  803c6f:	c3                   	ret    

00803c70 <sys_cgetc>:

int
sys_cgetc(void)
{
  803c70:	55                   	push   %ebp
  803c71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803c73:	6a 00                	push   $0x0
  803c75:	6a 00                	push   $0x0
  803c77:	6a 00                	push   $0x0
  803c79:	6a 00                	push   $0x0
  803c7b:	6a 00                	push   $0x0
  803c7d:	6a 02                	push   $0x2
  803c7f:	e8 96 ff ff ff       	call   803c1a <syscall>
  803c84:	83 c4 18             	add    $0x18,%esp
}
  803c87:	c9                   	leave  
  803c88:	c3                   	ret    

00803c89 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803c89:	55                   	push   %ebp
  803c8a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803c8c:	6a 00                	push   $0x0
  803c8e:	6a 00                	push   $0x0
  803c90:	6a 00                	push   $0x0
  803c92:	6a 00                	push   $0x0
  803c94:	6a 00                	push   $0x0
  803c96:	6a 03                	push   $0x3
  803c98:	e8 7d ff ff ff       	call   803c1a <syscall>
  803c9d:	83 c4 18             	add    $0x18,%esp
}
  803ca0:	90                   	nop
  803ca1:	c9                   	leave  
  803ca2:	c3                   	ret    

00803ca3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803ca3:	55                   	push   %ebp
  803ca4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803ca6:	6a 00                	push   $0x0
  803ca8:	6a 00                	push   $0x0
  803caa:	6a 00                	push   $0x0
  803cac:	6a 00                	push   $0x0
  803cae:	6a 00                	push   $0x0
  803cb0:	6a 04                	push   $0x4
  803cb2:	e8 63 ff ff ff       	call   803c1a <syscall>
  803cb7:	83 c4 18             	add    $0x18,%esp
}
  803cba:	90                   	nop
  803cbb:	c9                   	leave  
  803cbc:	c3                   	ret    

00803cbd <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803cbd:	55                   	push   %ebp
  803cbe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803cc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  803cc6:	6a 00                	push   $0x0
  803cc8:	6a 00                	push   $0x0
  803cca:	6a 00                	push   $0x0
  803ccc:	52                   	push   %edx
  803ccd:	50                   	push   %eax
  803cce:	6a 08                	push   $0x8
  803cd0:	e8 45 ff ff ff       	call   803c1a <syscall>
  803cd5:	83 c4 18             	add    $0x18,%esp
}
  803cd8:	c9                   	leave  
  803cd9:	c3                   	ret    

00803cda <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803cda:	55                   	push   %ebp
  803cdb:	89 e5                	mov    %esp,%ebp
  803cdd:	56                   	push   %esi
  803cde:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803cdf:	8b 75 18             	mov    0x18(%ebp),%esi
  803ce2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803ce5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803ce8:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ceb:	8b 45 08             	mov    0x8(%ebp),%eax
  803cee:	56                   	push   %esi
  803cef:	53                   	push   %ebx
  803cf0:	51                   	push   %ecx
  803cf1:	52                   	push   %edx
  803cf2:	50                   	push   %eax
  803cf3:	6a 09                	push   $0x9
  803cf5:	e8 20 ff ff ff       	call   803c1a <syscall>
  803cfa:	83 c4 18             	add    $0x18,%esp
}
  803cfd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803d00:	5b                   	pop    %ebx
  803d01:	5e                   	pop    %esi
  803d02:	5d                   	pop    %ebp
  803d03:	c3                   	ret    

00803d04 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803d04:	55                   	push   %ebp
  803d05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803d07:	6a 00                	push   $0x0
  803d09:	6a 00                	push   $0x0
  803d0b:	6a 00                	push   $0x0
  803d0d:	6a 00                	push   $0x0
  803d0f:	ff 75 08             	pushl  0x8(%ebp)
  803d12:	6a 0a                	push   $0xa
  803d14:	e8 01 ff ff ff       	call   803c1a <syscall>
  803d19:	83 c4 18             	add    $0x18,%esp
}
  803d1c:	c9                   	leave  
  803d1d:	c3                   	ret    

00803d1e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803d1e:	55                   	push   %ebp
  803d1f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803d21:	6a 00                	push   $0x0
  803d23:	6a 00                	push   $0x0
  803d25:	6a 00                	push   $0x0
  803d27:	ff 75 0c             	pushl  0xc(%ebp)
  803d2a:	ff 75 08             	pushl  0x8(%ebp)
  803d2d:	6a 0b                	push   $0xb
  803d2f:	e8 e6 fe ff ff       	call   803c1a <syscall>
  803d34:	83 c4 18             	add    $0x18,%esp
}
  803d37:	c9                   	leave  
  803d38:	c3                   	ret    

00803d39 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803d39:	55                   	push   %ebp
  803d3a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803d3c:	6a 00                	push   $0x0
  803d3e:	6a 00                	push   $0x0
  803d40:	6a 00                	push   $0x0
  803d42:	6a 00                	push   $0x0
  803d44:	6a 00                	push   $0x0
  803d46:	6a 0c                	push   $0xc
  803d48:	e8 cd fe ff ff       	call   803c1a <syscall>
  803d4d:	83 c4 18             	add    $0x18,%esp
}
  803d50:	c9                   	leave  
  803d51:	c3                   	ret    

00803d52 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803d52:	55                   	push   %ebp
  803d53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803d55:	6a 00                	push   $0x0
  803d57:	6a 00                	push   $0x0
  803d59:	6a 00                	push   $0x0
  803d5b:	6a 00                	push   $0x0
  803d5d:	6a 00                	push   $0x0
  803d5f:	6a 0d                	push   $0xd
  803d61:	e8 b4 fe ff ff       	call   803c1a <syscall>
  803d66:	83 c4 18             	add    $0x18,%esp
}
  803d69:	c9                   	leave  
  803d6a:	c3                   	ret    

00803d6b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803d6b:	55                   	push   %ebp
  803d6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803d6e:	6a 00                	push   $0x0
  803d70:	6a 00                	push   $0x0
  803d72:	6a 00                	push   $0x0
  803d74:	6a 00                	push   $0x0
  803d76:	6a 00                	push   $0x0
  803d78:	6a 0e                	push   $0xe
  803d7a:	e8 9b fe ff ff       	call   803c1a <syscall>
  803d7f:	83 c4 18             	add    $0x18,%esp
}
  803d82:	c9                   	leave  
  803d83:	c3                   	ret    

00803d84 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803d84:	55                   	push   %ebp
  803d85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803d87:	6a 00                	push   $0x0
  803d89:	6a 00                	push   $0x0
  803d8b:	6a 00                	push   $0x0
  803d8d:	6a 00                	push   $0x0
  803d8f:	6a 00                	push   $0x0
  803d91:	6a 0f                	push   $0xf
  803d93:	e8 82 fe ff ff       	call   803c1a <syscall>
  803d98:	83 c4 18             	add    $0x18,%esp
}
  803d9b:	c9                   	leave  
  803d9c:	c3                   	ret    

00803d9d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803d9d:	55                   	push   %ebp
  803d9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803da0:	6a 00                	push   $0x0
  803da2:	6a 00                	push   $0x0
  803da4:	6a 00                	push   $0x0
  803da6:	6a 00                	push   $0x0
  803da8:	ff 75 08             	pushl  0x8(%ebp)
  803dab:	6a 10                	push   $0x10
  803dad:	e8 68 fe ff ff       	call   803c1a <syscall>
  803db2:	83 c4 18             	add    $0x18,%esp
}
  803db5:	c9                   	leave  
  803db6:	c3                   	ret    

00803db7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803db7:	55                   	push   %ebp
  803db8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803dba:	6a 00                	push   $0x0
  803dbc:	6a 00                	push   $0x0
  803dbe:	6a 00                	push   $0x0
  803dc0:	6a 00                	push   $0x0
  803dc2:	6a 00                	push   $0x0
  803dc4:	6a 11                	push   $0x11
  803dc6:	e8 4f fe ff ff       	call   803c1a <syscall>
  803dcb:	83 c4 18             	add    $0x18,%esp
}
  803dce:	90                   	nop
  803dcf:	c9                   	leave  
  803dd0:	c3                   	ret    

00803dd1 <sys_cputc>:

void
sys_cputc(const char c)
{
  803dd1:	55                   	push   %ebp
  803dd2:	89 e5                	mov    %esp,%ebp
  803dd4:	83 ec 04             	sub    $0x4,%esp
  803dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  803dda:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803ddd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803de1:	6a 00                	push   $0x0
  803de3:	6a 00                	push   $0x0
  803de5:	6a 00                	push   $0x0
  803de7:	6a 00                	push   $0x0
  803de9:	50                   	push   %eax
  803dea:	6a 01                	push   $0x1
  803dec:	e8 29 fe ff ff       	call   803c1a <syscall>
  803df1:	83 c4 18             	add    $0x18,%esp
}
  803df4:	90                   	nop
  803df5:	c9                   	leave  
  803df6:	c3                   	ret    

00803df7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803df7:	55                   	push   %ebp
  803df8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803dfa:	6a 00                	push   $0x0
  803dfc:	6a 00                	push   $0x0
  803dfe:	6a 00                	push   $0x0
  803e00:	6a 00                	push   $0x0
  803e02:	6a 00                	push   $0x0
  803e04:	6a 14                	push   $0x14
  803e06:	e8 0f fe ff ff       	call   803c1a <syscall>
  803e0b:	83 c4 18             	add    $0x18,%esp
}
  803e0e:	90                   	nop
  803e0f:	c9                   	leave  
  803e10:	c3                   	ret    

00803e11 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803e11:	55                   	push   %ebp
  803e12:	89 e5                	mov    %esp,%ebp
  803e14:	83 ec 04             	sub    $0x4,%esp
  803e17:	8b 45 10             	mov    0x10(%ebp),%eax
  803e1a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803e1d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e20:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803e24:	8b 45 08             	mov    0x8(%ebp),%eax
  803e27:	6a 00                	push   $0x0
  803e29:	51                   	push   %ecx
  803e2a:	52                   	push   %edx
  803e2b:	ff 75 0c             	pushl  0xc(%ebp)
  803e2e:	50                   	push   %eax
  803e2f:	6a 15                	push   $0x15
  803e31:	e8 e4 fd ff ff       	call   803c1a <syscall>
  803e36:	83 c4 18             	add    $0x18,%esp
}
  803e39:	c9                   	leave  
  803e3a:	c3                   	ret    

00803e3b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803e3b:	55                   	push   %ebp
  803e3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803e3e:	8b 55 10             	mov    0x10(%ebp),%edx
  803e41:	8b 45 0c             	mov    0xc(%ebp),%eax
  803e44:	6a 00                	push   $0x0
  803e46:	6a 00                	push   $0x0
  803e48:	52                   	push   %edx
  803e49:	50                   	push   %eax
  803e4a:	ff 75 08             	pushl  0x8(%ebp)
  803e4d:	6a 16                	push   $0x16
  803e4f:	e8 c6 fd ff ff       	call   803c1a <syscall>
  803e54:	83 c4 18             	add    $0x18,%esp
}
  803e57:	c9                   	leave  
  803e58:	c3                   	ret    

00803e59 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803e59:	55                   	push   %ebp
  803e5a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e5c:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  803e62:	6a 00                	push   $0x0
  803e64:	6a 00                	push   $0x0
  803e66:	6a 00                	push   $0x0
  803e68:	52                   	push   %edx
  803e69:	50                   	push   %eax
  803e6a:	6a 17                	push   $0x17
  803e6c:	e8 a9 fd ff ff       	call   803c1a <syscall>
  803e71:	83 c4 18             	add    $0x18,%esp
}
  803e74:	c9                   	leave  
  803e75:	c3                   	ret    

00803e76 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803e76:	55                   	push   %ebp
  803e77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e79:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  803e7f:	6a 00                	push   $0x0
  803e81:	6a 00                	push   $0x0
  803e83:	6a 00                	push   $0x0
  803e85:	52                   	push   %edx
  803e86:	50                   	push   %eax
  803e87:	6a 18                	push   $0x18
  803e89:	e8 8c fd ff ff       	call   803c1a <syscall>
  803e8e:	83 c4 18             	add    $0x18,%esp
}
  803e91:	c9                   	leave  
  803e92:	c3                   	ret    

00803e93 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803e93:	55                   	push   %ebp
  803e94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803e96:	8b 45 08             	mov    0x8(%ebp),%eax
  803e99:	6a 00                	push   $0x0
  803e9b:	ff 75 14             	pushl  0x14(%ebp)
  803e9e:	ff 75 10             	pushl  0x10(%ebp)
  803ea1:	ff 75 0c             	pushl  0xc(%ebp)
  803ea4:	50                   	push   %eax
  803ea5:	6a 19                	push   $0x19
  803ea7:	e8 6e fd ff ff       	call   803c1a <syscall>
  803eac:	83 c4 18             	add    $0x18,%esp
}
  803eaf:	c9                   	leave  
  803eb0:	c3                   	ret    

00803eb1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803eb1:	55                   	push   %ebp
  803eb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  803eb7:	6a 00                	push   $0x0
  803eb9:	6a 00                	push   $0x0
  803ebb:	6a 00                	push   $0x0
  803ebd:	6a 00                	push   $0x0
  803ebf:	50                   	push   %eax
  803ec0:	6a 1a                	push   $0x1a
  803ec2:	e8 53 fd ff ff       	call   803c1a <syscall>
  803ec7:	83 c4 18             	add    $0x18,%esp
}
  803eca:	90                   	nop
  803ecb:	c9                   	leave  
  803ecc:	c3                   	ret    

00803ecd <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803ecd:	55                   	push   %ebp
  803ece:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803ed0:	8b 45 08             	mov    0x8(%ebp),%eax
  803ed3:	6a 00                	push   $0x0
  803ed5:	6a 00                	push   $0x0
  803ed7:	6a 00                	push   $0x0
  803ed9:	6a 00                	push   $0x0
  803edb:	50                   	push   %eax
  803edc:	6a 1b                	push   $0x1b
  803ede:	e8 37 fd ff ff       	call   803c1a <syscall>
  803ee3:	83 c4 18             	add    $0x18,%esp
}
  803ee6:	c9                   	leave  
  803ee7:	c3                   	ret    

00803ee8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803ee8:	55                   	push   %ebp
  803ee9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803eeb:	6a 00                	push   $0x0
  803eed:	6a 00                	push   $0x0
  803eef:	6a 00                	push   $0x0
  803ef1:	6a 00                	push   $0x0
  803ef3:	6a 00                	push   $0x0
  803ef5:	6a 05                	push   $0x5
  803ef7:	e8 1e fd ff ff       	call   803c1a <syscall>
  803efc:	83 c4 18             	add    $0x18,%esp
}
  803eff:	c9                   	leave  
  803f00:	c3                   	ret    

00803f01 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803f01:	55                   	push   %ebp
  803f02:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803f04:	6a 00                	push   $0x0
  803f06:	6a 00                	push   $0x0
  803f08:	6a 00                	push   $0x0
  803f0a:	6a 00                	push   $0x0
  803f0c:	6a 00                	push   $0x0
  803f0e:	6a 06                	push   $0x6
  803f10:	e8 05 fd ff ff       	call   803c1a <syscall>
  803f15:	83 c4 18             	add    $0x18,%esp
}
  803f18:	c9                   	leave  
  803f19:	c3                   	ret    

00803f1a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803f1a:	55                   	push   %ebp
  803f1b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803f1d:	6a 00                	push   $0x0
  803f1f:	6a 00                	push   $0x0
  803f21:	6a 00                	push   $0x0
  803f23:	6a 00                	push   $0x0
  803f25:	6a 00                	push   $0x0
  803f27:	6a 07                	push   $0x7
  803f29:	e8 ec fc ff ff       	call   803c1a <syscall>
  803f2e:	83 c4 18             	add    $0x18,%esp
}
  803f31:	c9                   	leave  
  803f32:	c3                   	ret    

00803f33 <sys_exit_env>:


void sys_exit_env(void)
{
  803f33:	55                   	push   %ebp
  803f34:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803f36:	6a 00                	push   $0x0
  803f38:	6a 00                	push   $0x0
  803f3a:	6a 00                	push   $0x0
  803f3c:	6a 00                	push   $0x0
  803f3e:	6a 00                	push   $0x0
  803f40:	6a 1c                	push   $0x1c
  803f42:	e8 d3 fc ff ff       	call   803c1a <syscall>
  803f47:	83 c4 18             	add    $0x18,%esp
}
  803f4a:	90                   	nop
  803f4b:	c9                   	leave  
  803f4c:	c3                   	ret    

00803f4d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803f4d:	55                   	push   %ebp
  803f4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803f50:	6a 00                	push   $0x0
  803f52:	6a 00                	push   $0x0
  803f54:	ff 75 10             	pushl  0x10(%ebp)
  803f57:	ff 75 0c             	pushl  0xc(%ebp)
  803f5a:	ff 75 08             	pushl  0x8(%ebp)
  803f5d:	6a 13                	push   $0x13
  803f5f:	e8 b6 fc ff ff       	call   803c1a <syscall>
  803f64:	83 c4 18             	add    $0x18,%esp
	return ;
  803f67:	90                   	nop
}
  803f68:	c9                   	leave  
  803f69:	c3                   	ret    

00803f6a <sys_rcr2>:
uint32 sys_rcr2()
{
  803f6a:	55                   	push   %ebp
  803f6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803f6d:	6a 00                	push   $0x0
  803f6f:	6a 00                	push   $0x0
  803f71:	6a 00                	push   $0x0
  803f73:	6a 00                	push   $0x0
  803f75:	6a 00                	push   $0x0
  803f77:	6a 1e                	push   $0x1e
  803f79:	e8 9c fc ff ff       	call   803c1a <syscall>
  803f7e:	83 c4 18             	add    $0x18,%esp
}
  803f81:	c9                   	leave  
  803f82:	c3                   	ret    

00803f83 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803f83:	55                   	push   %ebp
  803f84:	89 e5                	mov    %esp,%ebp
  803f86:	83 ec 04             	sub    $0x4,%esp
  803f89:	8b 45 08             	mov    0x8(%ebp),%eax
  803f8c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803f8f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803f93:	6a 00                	push   $0x0
  803f95:	6a 00                	push   $0x0
  803f97:	6a 00                	push   $0x0
  803f99:	6a 00                	push   $0x0
  803f9b:	50                   	push   %eax
  803f9c:	6a 1f                	push   $0x1f
  803f9e:	e8 77 fc ff ff       	call   803c1a <syscall>
  803fa3:	83 c4 18             	add    $0x18,%esp
	return ;
  803fa6:	90                   	nop
}
  803fa7:	c9                   	leave  
  803fa8:	c3                   	ret    

00803fa9 <rsttst>:
void rsttst()
{
  803fa9:	55                   	push   %ebp
  803faa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803fac:	6a 00                	push   $0x0
  803fae:	6a 00                	push   $0x0
  803fb0:	6a 00                	push   $0x0
  803fb2:	6a 00                	push   $0x0
  803fb4:	6a 00                	push   $0x0
  803fb6:	6a 21                	push   $0x21
  803fb8:	e8 5d fc ff ff       	call   803c1a <syscall>
  803fbd:	83 c4 18             	add    $0x18,%esp
	return ;
  803fc0:	90                   	nop
}
  803fc1:	c9                   	leave  
  803fc2:	c3                   	ret    

00803fc3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803fc3:	55                   	push   %ebp
  803fc4:	89 e5                	mov    %esp,%ebp
  803fc6:	83 ec 04             	sub    $0x4,%esp
  803fc9:	8b 45 14             	mov    0x14(%ebp),%eax
  803fcc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803fcf:	8b 55 18             	mov    0x18(%ebp),%edx
  803fd2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803fd6:	52                   	push   %edx
  803fd7:	50                   	push   %eax
  803fd8:	ff 75 10             	pushl  0x10(%ebp)
  803fdb:	ff 75 0c             	pushl  0xc(%ebp)
  803fde:	ff 75 08             	pushl  0x8(%ebp)
  803fe1:	6a 20                	push   $0x20
  803fe3:	e8 32 fc ff ff       	call   803c1a <syscall>
  803fe8:	83 c4 18             	add    $0x18,%esp
	return ;
  803feb:	90                   	nop
}
  803fec:	c9                   	leave  
  803fed:	c3                   	ret    

00803fee <chktst>:
void chktst(uint32 n)
{
  803fee:	55                   	push   %ebp
  803fef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803ff1:	6a 00                	push   $0x0
  803ff3:	6a 00                	push   $0x0
  803ff5:	6a 00                	push   $0x0
  803ff7:	6a 00                	push   $0x0
  803ff9:	ff 75 08             	pushl  0x8(%ebp)
  803ffc:	6a 22                	push   $0x22
  803ffe:	e8 17 fc ff ff       	call   803c1a <syscall>
  804003:	83 c4 18             	add    $0x18,%esp
	return ;
  804006:	90                   	nop
}
  804007:	c9                   	leave  
  804008:	c3                   	ret    

00804009 <inctst>:

void inctst()
{
  804009:	55                   	push   %ebp
  80400a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80400c:	6a 00                	push   $0x0
  80400e:	6a 00                	push   $0x0
  804010:	6a 00                	push   $0x0
  804012:	6a 00                	push   $0x0
  804014:	6a 00                	push   $0x0
  804016:	6a 23                	push   $0x23
  804018:	e8 fd fb ff ff       	call   803c1a <syscall>
  80401d:	83 c4 18             	add    $0x18,%esp
	return ;
  804020:	90                   	nop
}
  804021:	c9                   	leave  
  804022:	c3                   	ret    

00804023 <gettst>:
uint32 gettst()
{
  804023:	55                   	push   %ebp
  804024:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  804026:	6a 00                	push   $0x0
  804028:	6a 00                	push   $0x0
  80402a:	6a 00                	push   $0x0
  80402c:	6a 00                	push   $0x0
  80402e:	6a 00                	push   $0x0
  804030:	6a 24                	push   $0x24
  804032:	e8 e3 fb ff ff       	call   803c1a <syscall>
  804037:	83 c4 18             	add    $0x18,%esp
}
  80403a:	c9                   	leave  
  80403b:	c3                   	ret    

0080403c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80403c:	55                   	push   %ebp
  80403d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80403f:	6a 00                	push   $0x0
  804041:	6a 00                	push   $0x0
  804043:	6a 00                	push   $0x0
  804045:	6a 00                	push   $0x0
  804047:	6a 00                	push   $0x0
  804049:	6a 25                	push   $0x25
  80404b:	e8 ca fb ff ff       	call   803c1a <syscall>
  804050:	83 c4 18             	add    $0x18,%esp
  804053:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  804058:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  80405d:	c9                   	leave  
  80405e:	c3                   	ret    

0080405f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80405f:	55                   	push   %ebp
  804060:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  804062:	8b 45 08             	mov    0x8(%ebp),%eax
  804065:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80406a:	6a 00                	push   $0x0
  80406c:	6a 00                	push   $0x0
  80406e:	6a 00                	push   $0x0
  804070:	6a 00                	push   $0x0
  804072:	ff 75 08             	pushl  0x8(%ebp)
  804075:	6a 26                	push   $0x26
  804077:	e8 9e fb ff ff       	call   803c1a <syscall>
  80407c:	83 c4 18             	add    $0x18,%esp
	return ;
  80407f:	90                   	nop
}
  804080:	c9                   	leave  
  804081:	c3                   	ret    

00804082 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  804082:	55                   	push   %ebp
  804083:	89 e5                	mov    %esp,%ebp
  804085:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  804086:	8b 5d 14             	mov    0x14(%ebp),%ebx
  804089:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80408c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80408f:	8b 45 08             	mov    0x8(%ebp),%eax
  804092:	6a 00                	push   $0x0
  804094:	53                   	push   %ebx
  804095:	51                   	push   %ecx
  804096:	52                   	push   %edx
  804097:	50                   	push   %eax
  804098:	6a 27                	push   $0x27
  80409a:	e8 7b fb ff ff       	call   803c1a <syscall>
  80409f:	83 c4 18             	add    $0x18,%esp
}
  8040a2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8040a5:	c9                   	leave  
  8040a6:	c3                   	ret    

008040a7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8040a7:	55                   	push   %ebp
  8040a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8040aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8040b0:	6a 00                	push   $0x0
  8040b2:	6a 00                	push   $0x0
  8040b4:	6a 00                	push   $0x0
  8040b6:	52                   	push   %edx
  8040b7:	50                   	push   %eax
  8040b8:	6a 28                	push   $0x28
  8040ba:	e8 5b fb ff ff       	call   803c1a <syscall>
  8040bf:	83 c4 18             	add    $0x18,%esp
}
  8040c2:	c9                   	leave  
  8040c3:	c3                   	ret    

008040c4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8040c4:	55                   	push   %ebp
  8040c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8040c7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8040ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8040d0:	6a 00                	push   $0x0
  8040d2:	51                   	push   %ecx
  8040d3:	ff 75 10             	pushl  0x10(%ebp)
  8040d6:	52                   	push   %edx
  8040d7:	50                   	push   %eax
  8040d8:	6a 29                	push   $0x29
  8040da:	e8 3b fb ff ff       	call   803c1a <syscall>
  8040df:	83 c4 18             	add    $0x18,%esp
}
  8040e2:	c9                   	leave  
  8040e3:	c3                   	ret    

008040e4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8040e4:	55                   	push   %ebp
  8040e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8040e7:	6a 00                	push   $0x0
  8040e9:	6a 00                	push   $0x0
  8040eb:	ff 75 10             	pushl  0x10(%ebp)
  8040ee:	ff 75 0c             	pushl  0xc(%ebp)
  8040f1:	ff 75 08             	pushl  0x8(%ebp)
  8040f4:	6a 12                	push   $0x12
  8040f6:	e8 1f fb ff ff       	call   803c1a <syscall>
  8040fb:	83 c4 18             	add    $0x18,%esp
	return ;
  8040fe:	90                   	nop
}
  8040ff:	c9                   	leave  
  804100:	c3                   	ret    

00804101 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  804101:	55                   	push   %ebp
  804102:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  804104:	8b 55 0c             	mov    0xc(%ebp),%edx
  804107:	8b 45 08             	mov    0x8(%ebp),%eax
  80410a:	6a 00                	push   $0x0
  80410c:	6a 00                	push   $0x0
  80410e:	6a 00                	push   $0x0
  804110:	52                   	push   %edx
  804111:	50                   	push   %eax
  804112:	6a 2a                	push   $0x2a
  804114:	e8 01 fb ff ff       	call   803c1a <syscall>
  804119:	83 c4 18             	add    $0x18,%esp
	return;
  80411c:	90                   	nop
}
  80411d:	c9                   	leave  
  80411e:	c3                   	ret    

0080411f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80411f:	55                   	push   %ebp
  804120:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  804122:	6a 00                	push   $0x0
  804124:	6a 00                	push   $0x0
  804126:	6a 00                	push   $0x0
  804128:	6a 00                	push   $0x0
  80412a:	6a 00                	push   $0x0
  80412c:	6a 2b                	push   $0x2b
  80412e:	e8 e7 fa ff ff       	call   803c1a <syscall>
  804133:	83 c4 18             	add    $0x18,%esp
}
  804136:	c9                   	leave  
  804137:	c3                   	ret    

00804138 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  804138:	55                   	push   %ebp
  804139:	89 e5                	mov    %esp,%ebp
  80413b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80413e:	83 ec 04             	sub    $0x4,%esp
  804141:	68 78 5f 80 00       	push   $0x805f78
  804146:	68 0a 01 00 00       	push   $0x10a
  80414b:	68 88 5f 80 00       	push   $0x805f88
  804150:	e8 39 e1 ff ff       	call   80228e <_panic>

00804155 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804155:	55                   	push   %ebp
  804156:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  804158:	6a 00                	push   $0x0
  80415a:	6a 00                	push   $0x0
  80415c:	6a 00                	push   $0x0
  80415e:	ff 75 0c             	pushl  0xc(%ebp)
  804161:	ff 75 08             	pushl  0x8(%ebp)
  804164:	6a 33                	push   $0x33
  804166:	e8 af fa ff ff       	call   803c1a <syscall>
  80416b:	83 c4 18             	add    $0x18,%esp
	return;
  80416e:	90                   	nop
}
  80416f:	c9                   	leave  
  804170:	c3                   	ret    

00804171 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  804171:	55                   	push   %ebp
  804172:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  804174:	6a 00                	push   $0x0
  804176:	6a 00                	push   $0x0
  804178:	6a 00                	push   $0x0
  80417a:	ff 75 0c             	pushl  0xc(%ebp)
  80417d:	ff 75 08             	pushl  0x8(%ebp)
  804180:	6a 34                	push   $0x34
  804182:	e8 93 fa ff ff       	call   803c1a <syscall>
  804187:	83 c4 18             	add    $0x18,%esp
	return ;
  80418a:	90                   	nop
}
  80418b:	c9                   	leave  
  80418c:	c3                   	ret    

0080418d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80418d:	55                   	push   %ebp
  80418e:	89 e5                	mov    %esp,%ebp
  804190:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  804193:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80419a:	eb 36                	jmp    8041d2 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80419c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80419f:	c1 e0 04             	shl    $0x4,%eax
  8041a2:	05 60 72 94 00       	add    $0x947260,%eax
  8041a7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041b0:	c1 e0 04             	shl    $0x4,%eax
  8041b3:	05 64 72 94 00       	add    $0x947264,%eax
  8041b8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041c1:	c1 e0 04             	shl    $0x4,%eax
  8041c4:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041c9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8041cf:	ff 45 fc             	incl   -0x4(%ebp)
  8041d2:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8041d6:	7e c4                	jle    80419c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8041d8:	90                   	nop
  8041d9:	c9                   	leave  
  8041da:	c3                   	ret    

008041db <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8041db:	55                   	push   %ebp
  8041dc:	89 e5                	mov    %esp,%ebp
  8041de:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8041e1:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8041e8:	eb 24                	jmp    80420e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8041ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041ed:	c1 e0 04             	shl    $0x4,%eax
  8041f0:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041f5:	8b 00                	mov    (%eax),%eax
  8041f7:	83 ec 04             	sub    $0x4,%esp
  8041fa:	50                   	push   %eax
  8041fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8041fe:	68 98 5f 80 00       	push   $0x805f98
  804203:	e8 54 e3 ff ff       	call   80255c <cprintf>
  804208:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80420b:	ff 45 f4             	incl   -0xc(%ebp)
  80420e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  804212:	7e d6                	jle    8041ea <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  804214:	90                   	nop
  804215:	c9                   	leave  
  804216:	c3                   	ret    

00804217 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  804217:	55                   	push   %ebp
  804218:	89 e5                	mov    %esp,%ebp
  80421a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80421d:	8b 45 08             	mov    0x8(%ebp),%eax
  804220:	83 e8 0a             	sub    $0xa,%eax
  804223:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  804226:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804229:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80422c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80422f:	8a 00                	mov    (%eax),%al
  804231:	0f b6 c0             	movzbl %al,%eax
  804234:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  804237:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80423a:	ba 01 00 00 00       	mov    $0x1,%edx
  80423f:	88 c1                	mov    %al,%cl
  804241:	d3 e2                	shl    %cl,%edx
  804243:	89 d0                	mov    %edx,%eax

}
  804245:	c9                   	leave  
  804246:	c3                   	ret    

00804247 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  804247:	55                   	push   %ebp
  804248:	89 e5                	mov    %esp,%ebp
  80424a:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80424d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804251:	75 0a                	jne    80425d <alloc_block+0x16>
  804253:	b8 00 00 00 00       	mov    $0x0,%eax
  804258:	e9 9e 04 00 00       	jmp    8046fb <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80425d:	8b 45 08             	mov    0x8(%ebp),%eax
  804260:	83 c0 0a             	add    $0xa,%eax
  804263:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  804266:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80426d:	eb 1e                	jmp    80428d <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80426f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804272:	ba 01 00 00 00       	mov    $0x1,%edx
  804277:	88 c1                	mov    %al,%cl
  804279:	d3 e2                	shl    %cl,%edx
  80427b:	89 d0                	mov    %edx,%eax
  80427d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  804280:	72 08                	jb     80428a <alloc_block+0x43>
			level=i;
  804282:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804285:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  804288:	eb 09                	jmp    804293 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80428a:	ff 45 f0             	incl   -0x10(%ebp)
  80428d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804291:	7e dc                	jle    80426f <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  804293:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80429a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80429d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8042a0:	eb 23                	jmp    8042c5 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8042a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042a5:	c1 e0 04             	shl    $0x4,%eax
  8042a8:	05 6c 72 94 00       	add    $0x94726c,%eax
  8042ad:	8b 00                	mov    (%eax),%eax
  8042af:	85 c0                	test   %eax,%eax
  8042b1:	74 0f                	je     8042c2 <alloc_block+0x7b>
			found = 1;
  8042b3:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8042ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042bd:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8042c0:	eb 09                	jmp    8042cb <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8042c2:	ff 45 e4             	incl   -0x1c(%ebp)
  8042c5:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8042c9:	7e d7                	jle    8042a2 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8042cb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8042cf:	0f 85 4e 03 00 00    	jne    804623 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8042d5:	e8 f7 f2 ff ff       	call   8035d1 <create_buddy_space>
  8042da:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8042dd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8042e1:	75 0a                	jne    8042ed <alloc_block+0xa6>
  8042e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8042e8:	e9 0e 04 00 00       	jmp    8046fb <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8042ed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8042f0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8042f3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8042f6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8042f9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8042fc:	05 00 08 00 00       	add    $0x800,%eax
  804301:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  804304:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804307:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80430a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80430d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  804311:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804314:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  804317:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80431a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80431e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804321:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  804324:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804328:	75 14                	jne    80433e <alloc_block+0xf7>
  80432a:	83 ec 04             	sub    $0x4,%esp
  80432d:	68 a8 5f 80 00       	push   $0x805fa8
  804332:	6a 5a                	push   $0x5a
  804334:	68 cb 5f 80 00       	push   $0x805fcb
  804339:	e8 50 df ff ff       	call   80228e <_panic>
  80433e:	8b 15 10 73 94 00    	mov    0x947310,%edx
  804344:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804347:	89 50 02             	mov    %edx,0x2(%eax)
  80434a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80434d:	8b 40 02             	mov    0x2(%eax),%eax
  804350:	85 c0                	test   %eax,%eax
  804352:	74 0d                	je     804361 <alloc_block+0x11a>
  804354:	a1 10 73 94 00       	mov    0x947310,%eax
  804359:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80435c:	89 50 06             	mov    %edx,0x6(%eax)
  80435f:	eb 08                	jmp    804369 <alloc_block+0x122>
  804361:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804364:	a3 14 73 94 00       	mov    %eax,0x947314
  804369:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80436c:	a3 10 73 94 00       	mov    %eax,0x947310
  804371:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804374:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80437b:	a1 1c 73 94 00       	mov    0x94731c,%eax
  804380:	40                   	inc    %eax
  804381:	a3 1c 73 94 00       	mov    %eax,0x94731c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  804386:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80438a:	75 14                	jne    8043a0 <alloc_block+0x159>
  80438c:	83 ec 04             	sub    $0x4,%esp
  80438f:	68 a8 5f 80 00       	push   $0x805fa8
  804394:	6a 5b                	push   $0x5b
  804396:	68 cb 5f 80 00       	push   $0x805fcb
  80439b:	e8 ee de ff ff       	call   80228e <_panic>
  8043a0:	8b 15 10 73 94 00    	mov    0x947310,%edx
  8043a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043a9:	89 50 02             	mov    %edx,0x2(%eax)
  8043ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043af:	8b 40 02             	mov    0x2(%eax),%eax
  8043b2:	85 c0                	test   %eax,%eax
  8043b4:	74 0d                	je     8043c3 <alloc_block+0x17c>
  8043b6:	a1 10 73 94 00       	mov    0x947310,%eax
  8043bb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8043be:	89 50 06             	mov    %edx,0x6(%eax)
  8043c1:	eb 08                	jmp    8043cb <alloc_block+0x184>
  8043c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043c6:	a3 14 73 94 00       	mov    %eax,0x947314
  8043cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043ce:	a3 10 73 94 00       	mov    %eax,0x947310
  8043d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043d6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043dd:	a1 1c 73 94 00       	mov    0x94731c,%eax
  8043e2:	40                   	inc    %eax
  8043e3:	a3 1c 73 94 00       	mov    %eax,0x94731c
		first_free_level=BUDDY_UPPER_LEVEL;
  8043e8:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8043ef:	e9 2f 02 00 00       	jmp    804623 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8043f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043f7:	c1 e0 04             	shl    $0x4,%eax
  8043fa:	05 60 72 94 00       	add    $0x947260,%eax
  8043ff:	8b 00                	mov    (%eax),%eax
  804401:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804404:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804408:	75 14                	jne    80441e <alloc_block+0x1d7>
  80440a:	83 ec 04             	sub    $0x4,%esp
  80440d:	68 e3 5f 80 00       	push   $0x805fe3
  804412:	6a 62                	push   $0x62
  804414:	68 cb 5f 80 00       	push   $0x805fcb
  804419:	e8 70 de ff ff       	call   80228e <_panic>
  80441e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804421:	8b 40 02             	mov    0x2(%eax),%eax
  804424:	85 c0                	test   %eax,%eax
  804426:	74 11                	je     804439 <alloc_block+0x1f2>
  804428:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80442b:	8b 40 02             	mov    0x2(%eax),%eax
  80442e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804431:	8b 52 06             	mov    0x6(%edx),%edx
  804434:	89 50 06             	mov    %edx,0x6(%eax)
  804437:	eb 14                	jmp    80444d <alloc_block+0x206>
  804439:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80443c:	8b 40 06             	mov    0x6(%eax),%eax
  80443f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804442:	c1 e2 04             	shl    $0x4,%edx
  804445:	81 c2 64 72 94 00    	add    $0x947264,%edx
  80444b:	89 02                	mov    %eax,(%edx)
  80444d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804450:	8b 40 06             	mov    0x6(%eax),%eax
  804453:	85 c0                	test   %eax,%eax
  804455:	74 11                	je     804468 <alloc_block+0x221>
  804457:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80445a:	8b 40 06             	mov    0x6(%eax),%eax
  80445d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804460:	8b 52 02             	mov    0x2(%edx),%edx
  804463:	89 50 02             	mov    %edx,0x2(%eax)
  804466:	eb 14                	jmp    80447c <alloc_block+0x235>
  804468:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80446b:	8b 40 02             	mov    0x2(%eax),%eax
  80446e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804471:	c1 e2 04             	shl    $0x4,%edx
  804474:	81 c2 60 72 94 00    	add    $0x947260,%edx
  80447a:	89 02                	mov    %eax,(%edx)
  80447c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80447f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804486:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804489:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804490:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804493:	c1 e0 04             	shl    $0x4,%eax
  804496:	05 6c 72 94 00       	add    $0x94726c,%eax
  80449b:	8b 00                	mov    (%eax),%eax
  80449d:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044a3:	c1 e0 04             	shl    $0x4,%eax
  8044a6:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044ab:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8044ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044b0:	48                   	dec    %eax
  8044b1:	ba 01 00 00 00       	mov    $0x1,%edx
  8044b6:	88 c1                	mov    %al,%cl
  8044b8:	d3 e2                	shl    %cl,%edx
  8044ba:	89 d0                	mov    %edx,%eax
  8044bc:	89 c2                	mov    %eax,%edx
  8044be:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044c1:	31 d0                	xor    %edx,%eax
  8044c3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8044c6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044c9:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8044cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044d2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8044d5:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8044d7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8044da:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8044de:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044e1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8044e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044eb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044ee:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8044f0:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8044f4:	75 14                	jne    80450a <alloc_block+0x2c3>
  8044f6:	83 ec 04             	sub    $0x4,%esp
  8044f9:	68 a8 5f 80 00       	push   $0x805fa8
  8044fe:	6a 69                	push   $0x69
  804500:	68 cb 5f 80 00       	push   $0x805fcb
  804505:	e8 84 dd ff ff       	call   80228e <_panic>
  80450a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80450d:	48                   	dec    %eax
  80450e:	c1 e0 04             	shl    $0x4,%eax
  804511:	05 60 72 94 00       	add    $0x947260,%eax
  804516:	8b 10                	mov    (%eax),%edx
  804518:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80451b:	89 50 02             	mov    %edx,0x2(%eax)
  80451e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804521:	8b 40 02             	mov    0x2(%eax),%eax
  804524:	85 c0                	test   %eax,%eax
  804526:	74 16                	je     80453e <alloc_block+0x2f7>
  804528:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80452b:	48                   	dec    %eax
  80452c:	c1 e0 04             	shl    $0x4,%eax
  80452f:	05 60 72 94 00       	add    $0x947260,%eax
  804534:	8b 00                	mov    (%eax),%eax
  804536:	8b 55 c0             	mov    -0x40(%ebp),%edx
  804539:	89 50 06             	mov    %edx,0x6(%eax)
  80453c:	eb 12                	jmp    804550 <alloc_block+0x309>
  80453e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804541:	48                   	dec    %eax
  804542:	c1 e0 04             	shl    $0x4,%eax
  804545:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  80454b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80454e:	89 02                	mov    %eax,(%edx)
  804550:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804553:	48                   	dec    %eax
  804554:	c1 e0 04             	shl    $0x4,%eax
  804557:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  80455d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804560:	89 02                	mov    %eax,(%edx)
  804562:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804565:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80456c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80456f:	48                   	dec    %eax
  804570:	89 c2                	mov    %eax,%edx
  804572:	c1 e2 04             	shl    $0x4,%edx
  804575:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80457b:	8b 12                	mov    (%edx),%edx
  80457d:	42                   	inc    %edx
  80457e:	c1 e0 04             	shl    $0x4,%eax
  804581:	05 6c 72 94 00       	add    $0x94726c,%eax
  804586:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804588:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80458c:	75 14                	jne    8045a2 <alloc_block+0x35b>
  80458e:	83 ec 04             	sub    $0x4,%esp
  804591:	68 a8 5f 80 00       	push   $0x805fa8
  804596:	6a 6a                	push   $0x6a
  804598:	68 cb 5f 80 00       	push   $0x805fcb
  80459d:	e8 ec dc ff ff       	call   80228e <_panic>
  8045a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045a5:	48                   	dec    %eax
  8045a6:	c1 e0 04             	shl    $0x4,%eax
  8045a9:	05 60 72 94 00       	add    $0x947260,%eax
  8045ae:	8b 10                	mov    (%eax),%edx
  8045b0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045b3:	89 50 02             	mov    %edx,0x2(%eax)
  8045b6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045b9:	8b 40 02             	mov    0x2(%eax),%eax
  8045bc:	85 c0                	test   %eax,%eax
  8045be:	74 16                	je     8045d6 <alloc_block+0x38f>
  8045c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045c3:	48                   	dec    %eax
  8045c4:	c1 e0 04             	shl    $0x4,%eax
  8045c7:	05 60 72 94 00       	add    $0x947260,%eax
  8045cc:	8b 00                	mov    (%eax),%eax
  8045ce:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8045d1:	89 50 06             	mov    %edx,0x6(%eax)
  8045d4:	eb 12                	jmp    8045e8 <alloc_block+0x3a1>
  8045d6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045d9:	48                   	dec    %eax
  8045da:	c1 e0 04             	shl    $0x4,%eax
  8045dd:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8045e3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045e6:	89 02                	mov    %eax,(%edx)
  8045e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045eb:	48                   	dec    %eax
  8045ec:	c1 e0 04             	shl    $0x4,%eax
  8045ef:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8045f5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045f8:	89 02                	mov    %eax,(%edx)
  8045fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045fd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804604:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804607:	48                   	dec    %eax
  804608:	89 c2                	mov    %eax,%edx
  80460a:	c1 e2 04             	shl    $0x4,%edx
  80460d:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804613:	8b 12                	mov    (%edx),%edx
  804615:	42                   	inc    %edx
  804616:	c1 e0 04             	shl    $0x4,%eax
  804619:	05 6c 72 94 00       	add    $0x94726c,%eax
  80461e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804620:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804623:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804626:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804629:	0f 87 c5 fd ff ff    	ja     8043f4 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80462f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804632:	c1 e0 04             	shl    $0x4,%eax
  804635:	05 60 72 94 00       	add    $0x947260,%eax
  80463a:	8b 00                	mov    (%eax),%eax
  80463c:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80463f:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804643:	75 14                	jne    804659 <alloc_block+0x412>
  804645:	83 ec 04             	sub    $0x4,%esp
  804648:	68 e3 5f 80 00       	push   $0x805fe3
  80464d:	6a 6e                	push   $0x6e
  80464f:	68 cb 5f 80 00       	push   $0x805fcb
  804654:	e8 35 dc ff ff       	call   80228e <_panic>
  804659:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80465c:	8b 40 02             	mov    0x2(%eax),%eax
  80465f:	85 c0                	test   %eax,%eax
  804661:	74 11                	je     804674 <alloc_block+0x42d>
  804663:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804666:	8b 40 02             	mov    0x2(%eax),%eax
  804669:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80466c:	8b 52 06             	mov    0x6(%edx),%edx
  80466f:	89 50 06             	mov    %edx,0x6(%eax)
  804672:	eb 14                	jmp    804688 <alloc_block+0x441>
  804674:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804677:	8b 40 06             	mov    0x6(%eax),%eax
  80467a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80467d:	c1 e2 04             	shl    $0x4,%edx
  804680:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804686:	89 02                	mov    %eax,(%edx)
  804688:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80468b:	8b 40 06             	mov    0x6(%eax),%eax
  80468e:	85 c0                	test   %eax,%eax
  804690:	74 11                	je     8046a3 <alloc_block+0x45c>
  804692:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804695:	8b 40 06             	mov    0x6(%eax),%eax
  804698:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80469b:	8b 52 02             	mov    0x2(%edx),%edx
  80469e:	89 50 02             	mov    %edx,0x2(%eax)
  8046a1:	eb 14                	jmp    8046b7 <alloc_block+0x470>
  8046a3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046a6:	8b 40 02             	mov    0x2(%eax),%eax
  8046a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8046ac:	c1 e2 04             	shl    $0x4,%edx
  8046af:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8046b5:	89 02                	mov    %eax,(%edx)
  8046b7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046ba:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8046c1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046c4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8046cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046ce:	c1 e0 04             	shl    $0x4,%eax
  8046d1:	05 6c 72 94 00       	add    $0x94726c,%eax
  8046d6:	8b 00                	mov    (%eax),%eax
  8046d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8046db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046de:	c1 e0 04             	shl    $0x4,%eax
  8046e1:	05 6c 72 94 00       	add    $0x94726c,%eax
  8046e6:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8046e8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046eb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8046ef:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046f2:	83 c0 0a             	add    $0xa,%eax
  8046f5:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8046f8:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8046fb:	c9                   	leave  
  8046fc:	c3                   	ret    

008046fd <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8046fd:	55                   	push   %ebp
  8046fe:	89 e5                	mov    %esp,%ebp
  804700:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804703:	8b 45 08             	mov    0x8(%ebp),%eax
  804706:	83 e8 0a             	sub    $0xa,%eax
  804709:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80470c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80470f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804712:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804715:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804719:	e9 1a 01 00 00       	jmp    804838 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80471e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804721:	83 c0 0a             	add    $0xa,%eax
  804724:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804727:	ff 75 ec             	pushl  -0x14(%ebp)
  80472a:	e8 e8 fa ff ff       	call   804217 <get_block_size>
  80472f:	83 c4 04             	add    $0x4,%esp
  804732:	33 45 f4             	xor    -0xc(%ebp),%eax
  804735:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804738:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80473b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80473e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804741:	8a 40 01             	mov    0x1(%eax),%al
  804744:	3c 01                	cmp    $0x1,%al
  804746:	0f 85 f9 00 00 00    	jne    804845 <free_block+0x148>
  80474c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80474f:	8a 10                	mov    (%eax),%dl
  804751:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804754:	8a 00                	mov    (%eax),%al
  804756:	38 c2                	cmp    %al,%dl
  804758:	0f 85 e7 00 00 00    	jne    804845 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80475e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804761:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804764:	73 06                	jae    80476c <free_block+0x6f>
  804766:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804769:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80476c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804770:	75 17                	jne    804789 <free_block+0x8c>
  804772:	83 ec 04             	sub    $0x4,%esp
  804775:	68 e3 5f 80 00       	push   $0x805fe3
  80477a:	68 83 00 00 00       	push   $0x83
  80477f:	68 cb 5f 80 00       	push   $0x805fcb
  804784:	e8 05 db ff ff       	call   80228e <_panic>
  804789:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80478c:	8b 40 02             	mov    0x2(%eax),%eax
  80478f:	85 c0                	test   %eax,%eax
  804791:	74 11                	je     8047a4 <free_block+0xa7>
  804793:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804796:	8b 40 02             	mov    0x2(%eax),%eax
  804799:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80479c:	8b 52 06             	mov    0x6(%edx),%edx
  80479f:	89 50 06             	mov    %edx,0x6(%eax)
  8047a2:	eb 19                	jmp    8047bd <free_block+0xc0>
  8047a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047a7:	8a 00                	mov    (%eax),%al
  8047a9:	0f b6 d0             	movzbl %al,%edx
  8047ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047af:	8b 40 06             	mov    0x6(%eax),%eax
  8047b2:	c1 e2 04             	shl    $0x4,%edx
  8047b5:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8047bb:	89 02                	mov    %eax,(%edx)
  8047bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047c0:	8b 40 06             	mov    0x6(%eax),%eax
  8047c3:	85 c0                	test   %eax,%eax
  8047c5:	74 11                	je     8047d8 <free_block+0xdb>
  8047c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047ca:	8b 40 06             	mov    0x6(%eax),%eax
  8047cd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8047d0:	8b 52 02             	mov    0x2(%edx),%edx
  8047d3:	89 50 02             	mov    %edx,0x2(%eax)
  8047d6:	eb 19                	jmp    8047f1 <free_block+0xf4>
  8047d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047db:	8a 00                	mov    (%eax),%al
  8047dd:	0f b6 d0             	movzbl %al,%edx
  8047e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047e3:	8b 40 02             	mov    0x2(%eax),%eax
  8047e6:	c1 e2 04             	shl    $0x4,%edx
  8047e9:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8047ef:	89 02                	mov    %eax,(%edx)
  8047f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047f4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8047fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047fe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804805:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804808:	8a 00                	mov    (%eax),%al
  80480a:	0f b6 c0             	movzbl %al,%eax
  80480d:	89 c2                	mov    %eax,%edx
  80480f:	c1 e2 04             	shl    $0x4,%edx
  804812:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804818:	8b 12                	mov    (%edx),%edx
  80481a:	4a                   	dec    %edx
  80481b:	c1 e0 04             	shl    $0x4,%eax
  80481e:	05 6c 72 94 00       	add    $0x94726c,%eax
  804823:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804825:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804828:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80482b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80482e:	8a 00                	mov    (%eax),%al
  804830:	8d 50 01             	lea    0x1(%eax),%edx
  804833:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804836:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804838:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80483b:	8a 00                	mov    (%eax),%al
  80483d:	3c 0b                	cmp    $0xb,%al
  80483f:	0f 86 d9 fe ff ff    	jbe    80471e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804845:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804848:	8a 00                	mov    (%eax),%al
  80484a:	3c 0b                	cmp    $0xb,%al
  80484c:	76 1c                	jbe    80486a <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80484e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804851:	83 c0 0a             	add    $0xa,%eax
  804854:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804857:	83 ec 0c             	sub    $0xc,%esp
  80485a:	ff 75 e0             	pushl  -0x20(%ebp)
  80485d:	e8 b9 ed ff ff       	call   80361b <delete_buddy_space>
  804862:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804865:	e9 af 00 00 00       	jmp    804919 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80486a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80486e:	75 17                	jne    804887 <free_block+0x18a>
  804870:	83 ec 04             	sub    $0x4,%esp
  804873:	68 a8 5f 80 00       	push   $0x805fa8
  804878:	68 8d 00 00 00       	push   $0x8d
  80487d:	68 cb 5f 80 00       	push   $0x805fcb
  804882:	e8 07 da ff ff       	call   80228e <_panic>
  804887:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80488a:	8a 00                	mov    (%eax),%al
  80488c:	0f b6 c0             	movzbl %al,%eax
  80488f:	c1 e0 04             	shl    $0x4,%eax
  804892:	05 60 72 94 00       	add    $0x947260,%eax
  804897:	8b 10                	mov    (%eax),%edx
  804899:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80489c:	89 50 02             	mov    %edx,0x2(%eax)
  80489f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048a2:	8b 40 02             	mov    0x2(%eax),%eax
  8048a5:	85 c0                	test   %eax,%eax
  8048a7:	74 1a                	je     8048c3 <free_block+0x1c6>
  8048a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048ac:	8a 00                	mov    (%eax),%al
  8048ae:	0f b6 c0             	movzbl %al,%eax
  8048b1:	c1 e0 04             	shl    $0x4,%eax
  8048b4:	05 60 72 94 00       	add    $0x947260,%eax
  8048b9:	8b 00                	mov    (%eax),%eax
  8048bb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8048be:	89 50 06             	mov    %edx,0x6(%eax)
  8048c1:	eb 16                	jmp    8048d9 <free_block+0x1dc>
  8048c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048c6:	8a 00                	mov    (%eax),%al
  8048c8:	0f b6 c0             	movzbl %al,%eax
  8048cb:	c1 e0 04             	shl    $0x4,%eax
  8048ce:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8048d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048d7:	89 02                	mov    %eax,(%edx)
  8048d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048dc:	8a 00                	mov    (%eax),%al
  8048de:	0f b6 c0             	movzbl %al,%eax
  8048e1:	c1 e0 04             	shl    $0x4,%eax
  8048e4:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8048ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048ed:	89 02                	mov    %eax,(%edx)
  8048ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048f2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8048f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048fc:	8a 00                	mov    (%eax),%al
  8048fe:	0f b6 c0             	movzbl %al,%eax
  804901:	89 c2                	mov    %eax,%edx
  804903:	c1 e2 04             	shl    $0x4,%edx
  804906:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80490c:	8b 12                	mov    (%edx),%edx
  80490e:	42                   	inc    %edx
  80490f:	c1 e0 04             	shl    $0x4,%eax
  804912:	05 6c 72 94 00       	add    $0x94726c,%eax
  804917:	89 10                	mov    %edx,(%eax)
}
  804919:	90                   	nop
  80491a:	c9                   	leave  
  80491b:	c3                   	ret    

0080491c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80491c:	55                   	push   %ebp
  80491d:	89 e5                	mov    %esp,%ebp
  80491f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804922:	83 ec 04             	sub    $0x4,%esp
  804925:	68 04 60 80 00       	push   $0x806004
  80492a:	68 9c 00 00 00       	push   $0x9c
  80492f:	68 cb 5f 80 00       	push   $0x805fcb
  804934:	e8 55 d9 ff ff       	call   80228e <_panic>
  804939:	66 90                	xchg   %ax,%ax
  80493b:	90                   	nop

0080493c <__udivdi3>:
  80493c:	55                   	push   %ebp
  80493d:	57                   	push   %edi
  80493e:	56                   	push   %esi
  80493f:	53                   	push   %ebx
  804940:	83 ec 1c             	sub    $0x1c,%esp
  804943:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804947:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80494b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80494f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804953:	89 ca                	mov    %ecx,%edx
  804955:	89 f8                	mov    %edi,%eax
  804957:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80495b:	85 f6                	test   %esi,%esi
  80495d:	75 2d                	jne    80498c <__udivdi3+0x50>
  80495f:	39 cf                	cmp    %ecx,%edi
  804961:	77 65                	ja     8049c8 <__udivdi3+0x8c>
  804963:	89 fd                	mov    %edi,%ebp
  804965:	85 ff                	test   %edi,%edi
  804967:	75 0b                	jne    804974 <__udivdi3+0x38>
  804969:	b8 01 00 00 00       	mov    $0x1,%eax
  80496e:	31 d2                	xor    %edx,%edx
  804970:	f7 f7                	div    %edi
  804972:	89 c5                	mov    %eax,%ebp
  804974:	31 d2                	xor    %edx,%edx
  804976:	89 c8                	mov    %ecx,%eax
  804978:	f7 f5                	div    %ebp
  80497a:	89 c1                	mov    %eax,%ecx
  80497c:	89 d8                	mov    %ebx,%eax
  80497e:	f7 f5                	div    %ebp
  804980:	89 cf                	mov    %ecx,%edi
  804982:	89 fa                	mov    %edi,%edx
  804984:	83 c4 1c             	add    $0x1c,%esp
  804987:	5b                   	pop    %ebx
  804988:	5e                   	pop    %esi
  804989:	5f                   	pop    %edi
  80498a:	5d                   	pop    %ebp
  80498b:	c3                   	ret    
  80498c:	39 ce                	cmp    %ecx,%esi
  80498e:	77 28                	ja     8049b8 <__udivdi3+0x7c>
  804990:	0f bd fe             	bsr    %esi,%edi
  804993:	83 f7 1f             	xor    $0x1f,%edi
  804996:	75 40                	jne    8049d8 <__udivdi3+0x9c>
  804998:	39 ce                	cmp    %ecx,%esi
  80499a:	72 0a                	jb     8049a6 <__udivdi3+0x6a>
  80499c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8049a0:	0f 87 9e 00 00 00    	ja     804a44 <__udivdi3+0x108>
  8049a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8049ab:	89 fa                	mov    %edi,%edx
  8049ad:	83 c4 1c             	add    $0x1c,%esp
  8049b0:	5b                   	pop    %ebx
  8049b1:	5e                   	pop    %esi
  8049b2:	5f                   	pop    %edi
  8049b3:	5d                   	pop    %ebp
  8049b4:	c3                   	ret    
  8049b5:	8d 76 00             	lea    0x0(%esi),%esi
  8049b8:	31 ff                	xor    %edi,%edi
  8049ba:	31 c0                	xor    %eax,%eax
  8049bc:	89 fa                	mov    %edi,%edx
  8049be:	83 c4 1c             	add    $0x1c,%esp
  8049c1:	5b                   	pop    %ebx
  8049c2:	5e                   	pop    %esi
  8049c3:	5f                   	pop    %edi
  8049c4:	5d                   	pop    %ebp
  8049c5:	c3                   	ret    
  8049c6:	66 90                	xchg   %ax,%ax
  8049c8:	89 d8                	mov    %ebx,%eax
  8049ca:	f7 f7                	div    %edi
  8049cc:	31 ff                	xor    %edi,%edi
  8049ce:	89 fa                	mov    %edi,%edx
  8049d0:	83 c4 1c             	add    $0x1c,%esp
  8049d3:	5b                   	pop    %ebx
  8049d4:	5e                   	pop    %esi
  8049d5:	5f                   	pop    %edi
  8049d6:	5d                   	pop    %ebp
  8049d7:	c3                   	ret    
  8049d8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8049dd:	89 eb                	mov    %ebp,%ebx
  8049df:	29 fb                	sub    %edi,%ebx
  8049e1:	89 f9                	mov    %edi,%ecx
  8049e3:	d3 e6                	shl    %cl,%esi
  8049e5:	89 c5                	mov    %eax,%ebp
  8049e7:	88 d9                	mov    %bl,%cl
  8049e9:	d3 ed                	shr    %cl,%ebp
  8049eb:	89 e9                	mov    %ebp,%ecx
  8049ed:	09 f1                	or     %esi,%ecx
  8049ef:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8049f3:	89 f9                	mov    %edi,%ecx
  8049f5:	d3 e0                	shl    %cl,%eax
  8049f7:	89 c5                	mov    %eax,%ebp
  8049f9:	89 d6                	mov    %edx,%esi
  8049fb:	88 d9                	mov    %bl,%cl
  8049fd:	d3 ee                	shr    %cl,%esi
  8049ff:	89 f9                	mov    %edi,%ecx
  804a01:	d3 e2                	shl    %cl,%edx
  804a03:	8b 44 24 08          	mov    0x8(%esp),%eax
  804a07:	88 d9                	mov    %bl,%cl
  804a09:	d3 e8                	shr    %cl,%eax
  804a0b:	09 c2                	or     %eax,%edx
  804a0d:	89 d0                	mov    %edx,%eax
  804a0f:	89 f2                	mov    %esi,%edx
  804a11:	f7 74 24 0c          	divl   0xc(%esp)
  804a15:	89 d6                	mov    %edx,%esi
  804a17:	89 c3                	mov    %eax,%ebx
  804a19:	f7 e5                	mul    %ebp
  804a1b:	39 d6                	cmp    %edx,%esi
  804a1d:	72 19                	jb     804a38 <__udivdi3+0xfc>
  804a1f:	74 0b                	je     804a2c <__udivdi3+0xf0>
  804a21:	89 d8                	mov    %ebx,%eax
  804a23:	31 ff                	xor    %edi,%edi
  804a25:	e9 58 ff ff ff       	jmp    804982 <__udivdi3+0x46>
  804a2a:	66 90                	xchg   %ax,%ax
  804a2c:	8b 54 24 08          	mov    0x8(%esp),%edx
  804a30:	89 f9                	mov    %edi,%ecx
  804a32:	d3 e2                	shl    %cl,%edx
  804a34:	39 c2                	cmp    %eax,%edx
  804a36:	73 e9                	jae    804a21 <__udivdi3+0xe5>
  804a38:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804a3b:	31 ff                	xor    %edi,%edi
  804a3d:	e9 40 ff ff ff       	jmp    804982 <__udivdi3+0x46>
  804a42:	66 90                	xchg   %ax,%ax
  804a44:	31 c0                	xor    %eax,%eax
  804a46:	e9 37 ff ff ff       	jmp    804982 <__udivdi3+0x46>
  804a4b:	90                   	nop

00804a4c <__umoddi3>:
  804a4c:	55                   	push   %ebp
  804a4d:	57                   	push   %edi
  804a4e:	56                   	push   %esi
  804a4f:	53                   	push   %ebx
  804a50:	83 ec 1c             	sub    $0x1c,%esp
  804a53:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804a57:	8b 74 24 34          	mov    0x34(%esp),%esi
  804a5b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804a5f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804a63:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804a67:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804a6b:	89 f3                	mov    %esi,%ebx
  804a6d:	89 fa                	mov    %edi,%edx
  804a6f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804a73:	89 34 24             	mov    %esi,(%esp)
  804a76:	85 c0                	test   %eax,%eax
  804a78:	75 1a                	jne    804a94 <__umoddi3+0x48>
  804a7a:	39 f7                	cmp    %esi,%edi
  804a7c:	0f 86 a2 00 00 00    	jbe    804b24 <__umoddi3+0xd8>
  804a82:	89 c8                	mov    %ecx,%eax
  804a84:	89 f2                	mov    %esi,%edx
  804a86:	f7 f7                	div    %edi
  804a88:	89 d0                	mov    %edx,%eax
  804a8a:	31 d2                	xor    %edx,%edx
  804a8c:	83 c4 1c             	add    $0x1c,%esp
  804a8f:	5b                   	pop    %ebx
  804a90:	5e                   	pop    %esi
  804a91:	5f                   	pop    %edi
  804a92:	5d                   	pop    %ebp
  804a93:	c3                   	ret    
  804a94:	39 f0                	cmp    %esi,%eax
  804a96:	0f 87 ac 00 00 00    	ja     804b48 <__umoddi3+0xfc>
  804a9c:	0f bd e8             	bsr    %eax,%ebp
  804a9f:	83 f5 1f             	xor    $0x1f,%ebp
  804aa2:	0f 84 ac 00 00 00    	je     804b54 <__umoddi3+0x108>
  804aa8:	bf 20 00 00 00       	mov    $0x20,%edi
  804aad:	29 ef                	sub    %ebp,%edi
  804aaf:	89 fe                	mov    %edi,%esi
  804ab1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804ab5:	89 e9                	mov    %ebp,%ecx
  804ab7:	d3 e0                	shl    %cl,%eax
  804ab9:	89 d7                	mov    %edx,%edi
  804abb:	89 f1                	mov    %esi,%ecx
  804abd:	d3 ef                	shr    %cl,%edi
  804abf:	09 c7                	or     %eax,%edi
  804ac1:	89 e9                	mov    %ebp,%ecx
  804ac3:	d3 e2                	shl    %cl,%edx
  804ac5:	89 14 24             	mov    %edx,(%esp)
  804ac8:	89 d8                	mov    %ebx,%eax
  804aca:	d3 e0                	shl    %cl,%eax
  804acc:	89 c2                	mov    %eax,%edx
  804ace:	8b 44 24 08          	mov    0x8(%esp),%eax
  804ad2:	d3 e0                	shl    %cl,%eax
  804ad4:	89 44 24 04          	mov    %eax,0x4(%esp)
  804ad8:	8b 44 24 08          	mov    0x8(%esp),%eax
  804adc:	89 f1                	mov    %esi,%ecx
  804ade:	d3 e8                	shr    %cl,%eax
  804ae0:	09 d0                	or     %edx,%eax
  804ae2:	d3 eb                	shr    %cl,%ebx
  804ae4:	89 da                	mov    %ebx,%edx
  804ae6:	f7 f7                	div    %edi
  804ae8:	89 d3                	mov    %edx,%ebx
  804aea:	f7 24 24             	mull   (%esp)
  804aed:	89 c6                	mov    %eax,%esi
  804aef:	89 d1                	mov    %edx,%ecx
  804af1:	39 d3                	cmp    %edx,%ebx
  804af3:	0f 82 87 00 00 00    	jb     804b80 <__umoddi3+0x134>
  804af9:	0f 84 91 00 00 00    	je     804b90 <__umoddi3+0x144>
  804aff:	8b 54 24 04          	mov    0x4(%esp),%edx
  804b03:	29 f2                	sub    %esi,%edx
  804b05:	19 cb                	sbb    %ecx,%ebx
  804b07:	89 d8                	mov    %ebx,%eax
  804b09:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804b0d:	d3 e0                	shl    %cl,%eax
  804b0f:	89 e9                	mov    %ebp,%ecx
  804b11:	d3 ea                	shr    %cl,%edx
  804b13:	09 d0                	or     %edx,%eax
  804b15:	89 e9                	mov    %ebp,%ecx
  804b17:	d3 eb                	shr    %cl,%ebx
  804b19:	89 da                	mov    %ebx,%edx
  804b1b:	83 c4 1c             	add    $0x1c,%esp
  804b1e:	5b                   	pop    %ebx
  804b1f:	5e                   	pop    %esi
  804b20:	5f                   	pop    %edi
  804b21:	5d                   	pop    %ebp
  804b22:	c3                   	ret    
  804b23:	90                   	nop
  804b24:	89 fd                	mov    %edi,%ebp
  804b26:	85 ff                	test   %edi,%edi
  804b28:	75 0b                	jne    804b35 <__umoddi3+0xe9>
  804b2a:	b8 01 00 00 00       	mov    $0x1,%eax
  804b2f:	31 d2                	xor    %edx,%edx
  804b31:	f7 f7                	div    %edi
  804b33:	89 c5                	mov    %eax,%ebp
  804b35:	89 f0                	mov    %esi,%eax
  804b37:	31 d2                	xor    %edx,%edx
  804b39:	f7 f5                	div    %ebp
  804b3b:	89 c8                	mov    %ecx,%eax
  804b3d:	f7 f5                	div    %ebp
  804b3f:	89 d0                	mov    %edx,%eax
  804b41:	e9 44 ff ff ff       	jmp    804a8a <__umoddi3+0x3e>
  804b46:	66 90                	xchg   %ax,%ax
  804b48:	89 c8                	mov    %ecx,%eax
  804b4a:	89 f2                	mov    %esi,%edx
  804b4c:	83 c4 1c             	add    $0x1c,%esp
  804b4f:	5b                   	pop    %ebx
  804b50:	5e                   	pop    %esi
  804b51:	5f                   	pop    %edi
  804b52:	5d                   	pop    %ebp
  804b53:	c3                   	ret    
  804b54:	3b 04 24             	cmp    (%esp),%eax
  804b57:	72 06                	jb     804b5f <__umoddi3+0x113>
  804b59:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804b5d:	77 0f                	ja     804b6e <__umoddi3+0x122>
  804b5f:	89 f2                	mov    %esi,%edx
  804b61:	29 f9                	sub    %edi,%ecx
  804b63:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804b67:	89 14 24             	mov    %edx,(%esp)
  804b6a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804b6e:	8b 44 24 04          	mov    0x4(%esp),%eax
  804b72:	8b 14 24             	mov    (%esp),%edx
  804b75:	83 c4 1c             	add    $0x1c,%esp
  804b78:	5b                   	pop    %ebx
  804b79:	5e                   	pop    %esi
  804b7a:	5f                   	pop    %edi
  804b7b:	5d                   	pop    %ebp
  804b7c:	c3                   	ret    
  804b7d:	8d 76 00             	lea    0x0(%esi),%esi
  804b80:	2b 04 24             	sub    (%esp),%eax
  804b83:	19 fa                	sbb    %edi,%edx
  804b85:	89 d1                	mov    %edx,%ecx
  804b87:	89 c6                	mov    %eax,%esi
  804b89:	e9 71 ff ff ff       	jmp    804aff <__umoddi3+0xb3>
  804b8e:	66 90                	xchg   %ax,%ax
  804b90:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804b94:	72 ea                	jb     804b80 <__umoddi3+0x134>
  804b96:	89 d9                	mov    %ebx,%ecx
  804b98:	e9 62 ff ff ff       	jmp    804aff <__umoddi3+0xb3>
