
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
  800067:	e8 ce 3c 00 00       	call   803d3a <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 11 3d 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 88 35 00 00       	call   80364f <malloc>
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
  8000df:	e8 56 3c 00 00       	call   803d3a <sys_calculate_free_frames>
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
  80012c:	e8 59 24 00 00       	call   80258a <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 4c 3c 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 1c 4c 80 00       	push   $0x804c1c
  800150:	6a 0c                	push   $0xc
  800152:	e8 33 24 00 00       	call   80258a <cprintf_colored>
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
  800174:	e8 c1 3b 00 00       	call   803d3a <sys_calculate_free_frames>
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
  8001b9:	e8 7c 3b 00 00       	call   803d3a <sys_calculate_free_frames>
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
  8001ff:	e8 86 23 00 00       	call   80258a <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 79 3b 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 20 4d 80 00       	push   $0x804d20
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 59 23 00 00       	call   80258a <cprintf_colored>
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
  800270:	e8 50 3e 00 00       	call   8040c5 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 98 4d 80 00       	push   $0x804d98
  80028f:	6a 0c                	push   $0xc
  800291:	e8 f4 22 00 00       	call   80258a <cprintf_colored>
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
  8002ae:	e8 87 3a 00 00       	call   803d3a <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 ca 3a 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 c4 35 00 00       	call   803895 <free>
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
  8002fc:	e8 84 3a 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 d0 4d 80 00       	push   $0x804dd0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 6b 22 00 00       	call   80258a <cprintf_colored>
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
  8003bb:	e8 ca 21 00 00       	call   80258a <cprintf_colored>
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
  8003d8:	e8 e8 3c 00 00       	call   8040c5 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 58 4e 80 00       	push   $0x804e58
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 8c 21 00 00       	call   80258a <cprintf_colored>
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
  80041b:	e8 6a 21 00 00       	call   80258a <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 22 32 00 00       	call   80364f <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 b8 72 ac 00 00 	movl   $0x1000,0xac72b8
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
  800480:	e8 05 21 00 00       	call   80258a <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 d4 72 b4 00 00 	movl   $0x0,0xb472d4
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
  8004e4:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800516:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  80052e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800535:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 0c 4f 80 00       	push   $0x804f0c
  800547:	6a 0c                	push   $0xc
  800549:	e8 3c 20 00 00       	call   80258a <cprintf_colored>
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
  800562:	c7 05 d4 72 b4 00 01 	movl   $0x1,0xb472d4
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
  8005be:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8005f0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800608:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80060f:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 0c 4f 80 00       	push   $0x804f0c
  800621:	6a 0c                	push   $0xc
  800623:	e8 62 1f 00 00       	call   80258a <cprintf_colored>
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
  80063c:	c7 05 d4 72 b4 00 02 	movl   $0x2,0xb472d4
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
  800698:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8006ca:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8006e2:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8006e9:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 0c 4f 80 00       	push   $0x804f0c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 88 1e 00 00       	call   80258a <cprintf_colored>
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
  800716:	c7 05 d4 72 b4 00 03 	movl   $0x3,0xb472d4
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
  800772:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8007a4:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8007bc:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8007c3:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 0c 4f 80 00       	push   $0x804f0c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 ae 1d 00 00       	call   80258a <cprintf_colored>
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
  8007f0:	c7 05 d4 72 b4 00 04 	movl   $0x4,0xb472d4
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
  80084c:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  80087e:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800896:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80089d:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 0c 4f 80 00       	push   $0x804f0c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 d4 1c 00 00       	call   80258a <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 d4 72 b4 00 05 	movl   $0x5,0xb472d4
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
  800926:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800958:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800970:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800977:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 0c 4f 80 00       	push   $0x804f0c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 fa 1b 00 00       	call   80258a <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 d4 72 b4 00 06 	movl   $0x6,0xb472d4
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
  800a24:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800a56:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800a6e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800a75:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 0c 4f 80 00       	push   $0x804f0c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 fc 1a 00 00       	call   80258a <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 d4 72 b4 00 07 	movl   $0x7,0xb472d4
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
  800b22:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800b54:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800b6c:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800b73:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 0c 4f 80 00       	push   $0x804f0c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 fe 19 00 00       	call   80258a <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 d4 72 b4 00 08 	movl   $0x8,0xb472d4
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
  800c20:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800c52:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800c6a:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800c71:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 0c 4f 80 00       	push   $0x804f0c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 00 19 00 00       	call   80258a <cprintf_colored>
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
  800c9e:	c7 05 d4 72 b4 00 09 	movl   $0x9,0xb472d4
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
  800d1e:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800d50:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800d68:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800d6f:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 0c 4f 80 00       	push   $0x804f0c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 02 18 00 00       	call   80258a <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 d4 72 b4 00 0a 	movl   $0xa,0xb472d4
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
  800e0b:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800e3d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800e55:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800e5c:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 0c 4f 80 00       	push   $0x804f0c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 15 17 00 00       	call   80258a <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 d4 72 b4 00 0b 	movl   $0xb,0xb472d4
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
  800ef8:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800f2a:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800f42:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800f49:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 0c 4f 80 00       	push   $0x804f0c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 28 16 00 00       	call   80258a <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 d4 72 b4 00 0c 	movl   $0xc,0xb472d4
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
  800fe5:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 b8 72 ac 00       	mov    %eax,0xac72b8
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  801017:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  80102f:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  801036:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 0c 4f 80 00       	push   $0x804f0c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 3b 15 00 00       	call   80258a <cprintf_colored>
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
  80106d:	e8 18 15 00 00       	call   80258a <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 72 b4 00 0d 	movl   $0xd,0xb472d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 af 2c 00 00       	call   803d3a <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 ef 2c 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d d4 72 b4 00    	mov    0xb472d4,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 89 25 00 00       	call   80364f <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 70 80 00 	mov    %eax,0x807020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8010d5:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 7c 4f 80 00       	push   $0x804f7c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 8e 14 00 00       	call   80258a <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 81 2c 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 b8 4f 80 00       	push   $0x804fb8
  801121:	6a 0c                	push   $0xc
  801123:	e8 62 14 00 00       	call   80258a <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 0a 2c 00 00       	call   803d3a <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 28 50 80 00       	push   $0x805028
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 36 14 00 00       	call   80258a <cprintf_colored>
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
  80117e:	e8 cc 24 00 00       	call   80364f <malloc>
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
  80122c:	e8 59 13 00 00       	call   80258a <cprintf_colored>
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
  801256:	e8 6a 2e 00 00       	call   8040c5 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 d0 50 80 00       	push   $0x8050d0
  801275:	6a 0c                	push   $0xc
  801277:	e8 0e 13 00 00       	call   80258a <cprintf_colored>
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
  801297:	e8 88 1b 00 00       	call   802e24 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 7e 2a 00 00       	call   803d3a <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 c1 2a 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 98 12 00 00       	call   80258a <cprintf_colored>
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
  801348:	e8 42 0f 00 00       	call   80228f <_panic>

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
  8013a0:	e8 ea 0e 00 00       	call   80228f <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 a8 51 80 00       	push   $0x8051a8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 d6 11 00 00       	call   80258a <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 3c 73 b4 00       	mov    0xb4733c,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 2c 73 b4 00       	mov    0xb4732c,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 00 52 80 00       	push   $0x805200
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 9b 11 00 00       	call   80258a <cprintf_colored>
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
  801427:	e8 5e 11 00 00       	call   80258a <cprintf_colored>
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
  8014a6:	e8 df 10 00 00       	call   80258a <cprintf_colored>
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
  801561:	e8 24 10 00 00       	call   80258a <cprintf_colored>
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
  801605:	e8 80 0f 00 00       	call   80258a <cprintf_colored>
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
  801632:	e8 53 0f 00 00       	call   80258a <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 38 27 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 4c 53 80 00       	push   $0x80534c
  801667:	6a 0c                	push   $0xc
  801669:	e8 1c 0f 00 00       	call   80258a <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 c1 26 00 00       	call   803d3a <sys_calculate_free_frames>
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
  8016d4:	e8 b1 0e 00 00       	call   80258a <cprintf_colored>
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
  801707:	e8 54 29 00 00       	call   804060 <sys_set_uheap_strategy>
  80170c:	83 c4 10             	add    $0x10,%esp
	 *********************************************************/

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  80170f:	a1 38 72 94 00       	mov    0x947238,%eax
  801714:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  80171a:	a1 38 72 94 00       	mov    0x947238,%eax
  80171f:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801725:	39 c2                	cmp    %eax,%edx
  801727:	72 14                	jb     80173d <_main+0x4f>
			panic("InitialWSError1: Please increase the WS size");
  801729:	83 ec 04             	sub    $0x4,%esp
  80172c:	68 10 54 80 00       	push   $0x805410
  801731:	6a 1b                	push   $0x1b
  801733:	68 3d 54 80 00       	push   $0x80543d
  801738:	e8 52 0b 00 00       	call   80228f <_panic>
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
  80174e:	e8 37 0e 00 00       	call   80258a <cprintf_colored>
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
  80176e:	e8 17 0e 00 00       	call   80258a <cprintf_colored>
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
  80178c:	e8 f9 0d 00 00       	call   80258a <cprintf_colored>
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
  801812:	e8 73 0d 00 00       	call   80258a <cprintf_colored>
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
  8018da:	e8 ab 0c 00 00       	call   80258a <cprintf_colored>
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
  8018e8:	a1 d4 72 b4 00       	mov    0xb472d4,%eax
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
  80191f:	e8 66 0c 00 00       	call   80258a <cprintf_colored>
  801924:	83 c4 10             	add    $0x10,%esp
	{
		expectedBreak = ACTUAL_PAGE_ALLOC_START + totalRequestedSize;
  801927:	a1 b8 72 ac 00       	mov    0xac72b8,%eax
  80192c:	05 00 00 00 80       	add    $0x80000000,%eax
  801931:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if(uheapPageAllocBreak != expectedBreak)
  801934:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  801939:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80193c:	74 1f                	je     80195d <_main+0x26f>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  80193e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801945:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  80194a:	50                   	push   %eax
  80194b:	ff 75 e0             	pushl  -0x20(%ebp)
  80194e:	68 b4 55 80 00       	push   $0x8055b4
  801953:	6a 0c                	push   $0xc
  801955:	e8 30 0c 00 00       	call   80258a <cprintf_colored>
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
  80197f:	e8 06 0c 00 00       	call   80258a <cprintf_colored>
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
  8019ed:	e8 98 0b 00 00       	call   80258a <cprintf_colored>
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
  801a5b:	e8 2a 0b 00 00       	call   80258a <cprintf_colored>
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
  801ace:	e8 b7 0a 00 00       	call   80258a <cprintf_colored>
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
  801b3c:	e8 49 0a 00 00       	call   80258a <cprintf_colored>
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
  801bce:	e8 b7 09 00 00       	call   80258a <cprintf_colored>
  801bd3:	83 c4 20             	add    $0x20,%esp
		if(uheapPageAllocBreak != expectedBreak)
  801bd6:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  801bdb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801bde:	74 1f                	je     801bff <_main+0x511>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  801be0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801be7:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  801bec:	50                   	push   %eax
  801bed:	ff 75 e0             	pushl  -0x20(%ebp)
  801bf0:	68 b4 55 80 00       	push   $0x8055b4
  801bf5:	6a 0c                	push   $0xc
  801bf7:	e8 8e 09 00 00       	call   80258a <cprintf_colored>
  801bfc:	83 c4 10             	add    $0x10,%esp

		//Insufficient space
		allocIndex = 19;
  801bff:	c7 45 d8 13 00 00 00 	movl   $0x13,-0x28(%ebp)
		expectedVA = 0;
  801c06:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801c0d:	e8 28 21 00 00       	call   803d3a <sys_calculate_free_frames>
  801c12:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskFrames = (int)sys_pf_calculate_allocated_pages() ;
  801c15:	e8 6b 21 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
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
  801c30:	e8 1a 1a 00 00       	call   80364f <malloc>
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
  801c66:	e8 1f 09 00 00       	call   80258a <cprintf_colored>
  801c6b:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskFrames) != 0)
  801c6e:	e8 12 21 00 00       	call   803d85 <sys_pf_calculate_allocated_pages>
  801c73:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  801c76:	74 1c                	je     801c94 <_main+0x5a6>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  801c78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801c7f:	83 ec 04             	sub    $0x4,%esp
  801c82:	ff 75 d8             	pushl  -0x28(%ebp)
  801c85:	68 a8 56 80 00       	push   $0x8056a8
  801c8a:	6a 0c                	push   $0xc
  801c8c:	e8 f9 08 00 00       	call   80258a <cprintf_colored>
  801c91:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0)
  801c94:	e8 a1 20 00 00       	call   803d3a <sys_calculate_free_frames>
  801c99:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801c9c:	74 1c                	je     801cba <_main+0x5cc>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  801c9e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801ca5:	83 ec 04             	sub    $0x4,%esp
  801ca8:	ff 75 d8             	pushl  -0x28(%ebp)
  801cab:	68 18 57 80 00       	push   $0x805718
  801cb0:	6a 0c                	push   $0xc
  801cb2:	e8 d3 08 00 00       	call   80258a <cprintf_colored>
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
  801cd5:	e8 b0 08 00 00       	call   80258a <cprintf_colored>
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
  801d75:	e8 10 08 00 00       	call   80258a <cprintf_colored>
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
  801dae:	e8 d7 07 00 00       	call   80258a <cprintf_colored>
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
  801e3d:	e8 48 07 00 00       	call   80258a <cprintf_colored>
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
  801eab:	e8 da 06 00 00       	call   80258a <cprintf_colored>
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
  801f19:	e8 6c 06 00 00       	call   80258a <cprintf_colored>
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
  801f87:	e8 fe 05 00 00       	call   80258a <cprintf_colored>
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
  801ffa:	e8 8b 05 00 00       	call   80258a <cprintf_colored>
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
  802020:	e8 65 05 00 00       	call   80258a <cprintf_colored>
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
  80203a:	e8 c3 1e 00 00       	call   803f02 <sys_getenvindex>
  80203f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  802042:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802045:	89 d0                	mov    %edx,%eax
  802047:	c1 e0 03             	shl    $0x3,%eax
  80204a:	01 d0                	add    %edx,%eax
  80204c:	c1 e0 07             	shl    $0x7,%eax
  80204f:	01 d0                	add    %edx,%eax
  802051:	c1 e0 02             	shl    $0x2,%eax
  802054:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  802059:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80205e:	a1 38 72 94 00       	mov    0x947238,%eax
  802063:	8a 40 18             	mov    0x18(%eax),%al
  802066:	84 c0                	test   %al,%al
  802068:	74 0d                	je     802077 <libmain+0x49>
		binaryname = myEnv->prog_name;
  80206a:	a1 38 72 94 00       	mov    0x947238,%eax
  80206f:	83 c0 18             	add    $0x18,%eax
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
  80209f:	0f 84 b8 01 00 00    	je     80225d <libmain+0x22f>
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
  8020e3:	e8 1a 20 00 00       	call   804102 <sys_utilities>
  8020e8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8020eb:	e8 9a 1b 00 00       	call   803c8a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8020f0:	83 ec 0c             	sub    $0xc,%esp
  8020f3:	68 78 58 80 00       	push   $0x805878
  8020f8:	e8 60 04 00 00       	call   80255d <cprintf>
  8020fd:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  802100:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802103:	85 c0                	test   %eax,%eax
  802105:	74 58                	je     80215f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  802107:	e8 14 20 00 00       	call   804120 <sys_get_optimal_num_faults>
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
  802142:	e8 bb 1f 00 00       	call   804102 <sys_utilities>
  802147:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80214a:	83 ec 08             	sub    $0x8,%esp
  80214d:	ff 75 dc             	pushl  -0x24(%ebp)
  802150:	68 a0 58 80 00       	push   $0x8058a0
  802155:	e8 03 04 00 00       	call   80255d <cprintf>
  80215a:	83 c4 10             	add    $0x10,%esp
  80215d:	eb 59                	jmp    8021b8 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80215f:	a1 38 72 94 00       	mov    0x947238,%eax
  802164:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80216a:	a1 38 72 94 00       	mov    0x947238,%eax
  80216f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  802175:	83 ec 04             	sub    $0x4,%esp
  802178:	52                   	push   %edx
  802179:	50                   	push   %eax
  80217a:	68 c4 58 80 00       	push   $0x8058c4
  80217f:	e8 d9 03 00 00       	call   80255d <cprintf>
  802184:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  802187:	a1 38 72 94 00       	mov    0x947238,%eax
  80218c:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  802192:	a1 38 72 94 00       	mov    0x947238,%eax
  802197:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80219d:	a1 38 72 94 00       	mov    0x947238,%eax
  8021a2:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8021a8:	51                   	push   %ecx
  8021a9:	52                   	push   %edx
  8021aa:	50                   	push   %eax
  8021ab:	68 ec 58 80 00       	push   $0x8058ec
  8021b0:	e8 a8 03 00 00       	call   80255d <cprintf>
  8021b5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8021b8:	a1 38 72 94 00       	mov    0x947238,%eax
  8021bd:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8021c3:	83 ec 08             	sub    $0x8,%esp
  8021c6:	50                   	push   %eax
  8021c7:	68 44 59 80 00       	push   $0x805944
  8021cc:	e8 8c 03 00 00       	call   80255d <cprintf>
  8021d1:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8021d4:	83 ec 0c             	sub    $0xc,%esp
  8021d7:	68 58 59 80 00       	push   $0x805958
  8021dc:	e8 7c 03 00 00       	call   80255d <cprintf>
  8021e1:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8021e4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8021eb:	eb 29                	jmp    802216 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8021ed:	a1 38 72 94 00       	mov    0x947238,%eax
  8021f2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8021f5:	81 c2 74 04 00 00    	add    $0x474,%edx
  8021fb:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8021ff:	83 ec 04             	sub    $0x4,%esp
  802202:	50                   	push   %eax
  802203:	ff 75 e4             	pushl  -0x1c(%ebp)
  802206:	68 6f 59 80 00       	push   $0x80596f
  80220b:	e8 4d 03 00 00       	call   80255d <cprintf>
  802210:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  802213:	ff 45 e4             	incl   -0x1c(%ebp)
  802216:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80221a:	7e d1                	jle    8021ed <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80221c:	83 ec 0c             	sub    $0xc,%esp
  80221f:	68 7e 59 80 00       	push   $0x80597e
  802224:	e8 34 03 00 00       	call   80255d <cprintf>
  802229:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80222c:	a1 38 72 94 00       	mov    0x947238,%eax
  802231:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  802237:	83 ec 08             	sub    $0x8,%esp
  80223a:	50                   	push   %eax
  80223b:	68 82 59 80 00       	push   $0x805982
  802240:	e8 18 03 00 00       	call   80255d <cprintf>
  802245:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  802248:	83 ec 0c             	sub    $0xc,%esp
  80224b:	68 78 58 80 00       	push   $0x805878
  802250:	e8 08 03 00 00       	call   80255d <cprintf>
  802255:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  802258:	e8 47 1a 00 00       	call   803ca4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80225d:	e8 1f 00 00 00       	call   802281 <exit>
}
  802262:	90                   	nop
  802263:	8d 65 f4             	lea    -0xc(%ebp),%esp
  802266:	5b                   	pop    %ebx
  802267:	5e                   	pop    %esi
  802268:	5f                   	pop    %edi
  802269:	5d                   	pop    %ebp
  80226a:	c3                   	ret    

0080226b <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80226b:	55                   	push   %ebp
  80226c:	89 e5                	mov    %esp,%ebp
  80226e:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  802271:	83 ec 0c             	sub    $0xc,%esp
  802274:	6a 00                	push   $0x0
  802276:	e8 53 1c 00 00       	call   803ece <sys_destroy_env>
  80227b:	83 c4 10             	add    $0x10,%esp
}
  80227e:	90                   	nop
  80227f:	c9                   	leave  
  802280:	c3                   	ret    

00802281 <exit>:

void
exit(void)
{
  802281:	55                   	push   %ebp
  802282:	89 e5                	mov    %esp,%ebp
  802284:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  802287:	e8 a8 1c 00 00       	call   803f34 <sys_exit_env>
}
  80228c:	90                   	nop
  80228d:	c9                   	leave  
  80228e:	c3                   	ret    

0080228f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80228f:	55                   	push   %ebp
  802290:	89 e5                	mov    %esp,%ebp
  802292:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802295:	8d 45 10             	lea    0x10(%ebp),%eax
  802298:	83 c0 04             	add    $0x4,%eax
  80229b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80229e:	a1 a8 73 b4 00       	mov    0xb473a8,%eax
  8022a3:	85 c0                	test   %eax,%eax
  8022a5:	74 16                	je     8022bd <_panic+0x2e>
		cprintf("%s: ", argv0);
  8022a7:	a1 a8 73 b4 00       	mov    0xb473a8,%eax
  8022ac:	83 ec 08             	sub    $0x8,%esp
  8022af:	50                   	push   %eax
  8022b0:	68 64 5a 80 00       	push   $0x805a64
  8022b5:	e8 a3 02 00 00       	call   80255d <cprintf>
  8022ba:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8022bd:	a1 04 70 80 00       	mov    0x807004,%eax
  8022c2:	83 ec 0c             	sub    $0xc,%esp
  8022c5:	ff 75 0c             	pushl  0xc(%ebp)
  8022c8:	ff 75 08             	pushl  0x8(%ebp)
  8022cb:	50                   	push   %eax
  8022cc:	68 6c 5a 80 00       	push   $0x805a6c
  8022d1:	6a 74                	push   $0x74
  8022d3:	e8 b2 02 00 00       	call   80258a <cprintf_colored>
  8022d8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8022db:	8b 45 10             	mov    0x10(%ebp),%eax
  8022de:	83 ec 08             	sub    $0x8,%esp
  8022e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8022e4:	50                   	push   %eax
  8022e5:	e8 04 02 00 00       	call   8024ee <vcprintf>
  8022ea:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8022ed:	83 ec 08             	sub    $0x8,%esp
  8022f0:	6a 00                	push   $0x0
  8022f2:	68 94 5a 80 00       	push   $0x805a94
  8022f7:	e8 f2 01 00 00       	call   8024ee <vcprintf>
  8022fc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8022ff:	e8 7d ff ff ff       	call   802281 <exit>

	// should not return here
	while (1) ;
  802304:	eb fe                	jmp    802304 <_panic+0x75>

00802306 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802306:	55                   	push   %ebp
  802307:	89 e5                	mov    %esp,%ebp
  802309:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80230c:	a1 38 72 94 00       	mov    0x947238,%eax
  802311:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802317:	8b 45 0c             	mov    0xc(%ebp),%eax
  80231a:	39 c2                	cmp    %eax,%edx
  80231c:	74 14                	je     802332 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80231e:	83 ec 04             	sub    $0x4,%esp
  802321:	68 98 5a 80 00       	push   $0x805a98
  802326:	6a 26                	push   $0x26
  802328:	68 e4 5a 80 00       	push   $0x805ae4
  80232d:	e8 5d ff ff ff       	call   80228f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802332:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802339:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802340:	e9 c5 00 00 00       	jmp    80240a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802345:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802348:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80234f:	8b 45 08             	mov    0x8(%ebp),%eax
  802352:	01 d0                	add    %edx,%eax
  802354:	8b 00                	mov    (%eax),%eax
  802356:	85 c0                	test   %eax,%eax
  802358:	75 08                	jne    802362 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80235a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80235d:	e9 a5 00 00 00       	jmp    802407 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802362:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802369:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802370:	eb 69                	jmp    8023db <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802372:	a1 38 72 94 00       	mov    0x947238,%eax
  802377:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80237d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802380:	89 d0                	mov    %edx,%eax
  802382:	01 c0                	add    %eax,%eax
  802384:	01 d0                	add    %edx,%eax
  802386:	c1 e0 03             	shl    $0x3,%eax
  802389:	01 c8                	add    %ecx,%eax
  80238b:	8a 40 04             	mov    0x4(%eax),%al
  80238e:	84 c0                	test   %al,%al
  802390:	75 46                	jne    8023d8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802392:	a1 38 72 94 00       	mov    0x947238,%eax
  802397:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80239d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8023a0:	89 d0                	mov    %edx,%eax
  8023a2:	01 c0                	add    %eax,%eax
  8023a4:	01 d0                	add    %edx,%eax
  8023a6:	c1 e0 03             	shl    $0x3,%eax
  8023a9:	01 c8                	add    %ecx,%eax
  8023ab:	8b 00                	mov    (%eax),%eax
  8023ad:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8023b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023b3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8023b8:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8023ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023bd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8023c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c7:	01 c8                	add    %ecx,%eax
  8023c9:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8023cb:	39 c2                	cmp    %eax,%edx
  8023cd:	75 09                	jne    8023d8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8023cf:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8023d6:	eb 15                	jmp    8023ed <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8023d8:	ff 45 e8             	incl   -0x18(%ebp)
  8023db:	a1 38 72 94 00       	mov    0x947238,%eax
  8023e0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8023e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023e9:	39 c2                	cmp    %eax,%edx
  8023eb:	77 85                	ja     802372 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8023ed:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023f1:	75 14                	jne    802407 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8023f3:	83 ec 04             	sub    $0x4,%esp
  8023f6:	68 f0 5a 80 00       	push   $0x805af0
  8023fb:	6a 3a                	push   $0x3a
  8023fd:	68 e4 5a 80 00       	push   $0x805ae4
  802402:	e8 88 fe ff ff       	call   80228f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802407:	ff 45 f0             	incl   -0x10(%ebp)
  80240a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80240d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802410:	0f 8c 2f ff ff ff    	jl     802345 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802416:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80241d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802424:	eb 26                	jmp    80244c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802426:	a1 38 72 94 00       	mov    0x947238,%eax
  80242b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802431:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802434:	89 d0                	mov    %edx,%eax
  802436:	01 c0                	add    %eax,%eax
  802438:	01 d0                	add    %edx,%eax
  80243a:	c1 e0 03             	shl    $0x3,%eax
  80243d:	01 c8                	add    %ecx,%eax
  80243f:	8a 40 04             	mov    0x4(%eax),%al
  802442:	3c 01                	cmp    $0x1,%al
  802444:	75 03                	jne    802449 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802446:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802449:	ff 45 e0             	incl   -0x20(%ebp)
  80244c:	a1 38 72 94 00       	mov    0x947238,%eax
  802451:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802457:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80245a:	39 c2                	cmp    %eax,%edx
  80245c:	77 c8                	ja     802426 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80245e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802461:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802464:	74 14                	je     80247a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802466:	83 ec 04             	sub    $0x4,%esp
  802469:	68 44 5b 80 00       	push   $0x805b44
  80246e:	6a 44                	push   $0x44
  802470:	68 e4 5a 80 00       	push   $0x805ae4
  802475:	e8 15 fe ff ff       	call   80228f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80247a:	90                   	nop
  80247b:	c9                   	leave  
  80247c:	c3                   	ret    

0080247d <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80247d:	55                   	push   %ebp
  80247e:	89 e5                	mov    %esp,%ebp
  802480:	53                   	push   %ebx
  802481:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  802484:	8b 45 0c             	mov    0xc(%ebp),%eax
  802487:	8b 00                	mov    (%eax),%eax
  802489:	8d 48 01             	lea    0x1(%eax),%ecx
  80248c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80248f:	89 0a                	mov    %ecx,(%edx)
  802491:	8b 55 08             	mov    0x8(%ebp),%edx
  802494:	88 d1                	mov    %dl,%cl
  802496:	8b 55 0c             	mov    0xc(%ebp),%edx
  802499:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80249d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024a0:	8b 00                	mov    (%eax),%eax
  8024a2:	3d ff 00 00 00       	cmp    $0xff,%eax
  8024a7:	75 30                	jne    8024d9 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8024a9:	8b 15 ac 73 b4 00    	mov    0xb473ac,%edx
  8024af:	a0 40 72 94 00       	mov    0x947240,%al
  8024b4:	0f b6 c0             	movzbl %al,%eax
  8024b7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024ba:	8b 09                	mov    (%ecx),%ecx
  8024bc:	89 cb                	mov    %ecx,%ebx
  8024be:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024c1:	83 c1 08             	add    $0x8,%ecx
  8024c4:	52                   	push   %edx
  8024c5:	50                   	push   %eax
  8024c6:	53                   	push   %ebx
  8024c7:	51                   	push   %ecx
  8024c8:	e8 79 17 00 00       	call   803c46 <sys_cputs>
  8024cd:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8024d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024d3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8024d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024dc:	8b 40 04             	mov    0x4(%eax),%eax
  8024df:	8d 50 01             	lea    0x1(%eax),%edx
  8024e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024e5:	89 50 04             	mov    %edx,0x4(%eax)
}
  8024e8:	90                   	nop
  8024e9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8024ec:	c9                   	leave  
  8024ed:	c3                   	ret    

008024ee <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8024ee:	55                   	push   %ebp
  8024ef:	89 e5                	mov    %esp,%ebp
  8024f1:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8024f7:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8024fe:	00 00 00 
	b.cnt = 0;
  802501:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802508:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80250b:	ff 75 0c             	pushl  0xc(%ebp)
  80250e:	ff 75 08             	pushl  0x8(%ebp)
  802511:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802517:	50                   	push   %eax
  802518:	68 7d 24 80 00       	push   $0x80247d
  80251d:	e8 5a 02 00 00       	call   80277c <vprintfmt>
  802522:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802525:	8b 15 ac 73 b4 00    	mov    0xb473ac,%edx
  80252b:	a0 40 72 94 00       	mov    0x947240,%al
  802530:	0f b6 c0             	movzbl %al,%eax
  802533:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802539:	52                   	push   %edx
  80253a:	50                   	push   %eax
  80253b:	51                   	push   %ecx
  80253c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802542:	83 c0 08             	add    $0x8,%eax
  802545:	50                   	push   %eax
  802546:	e8 fb 16 00 00       	call   803c46 <sys_cputs>
  80254b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80254e:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  802555:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80255b:	c9                   	leave  
  80255c:	c3                   	ret    

0080255d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80255d:	55                   	push   %ebp
  80255e:	89 e5                	mov    %esp,%ebp
  802560:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802563:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  80256a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80256d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802570:	8b 45 08             	mov    0x8(%ebp),%eax
  802573:	83 ec 08             	sub    $0x8,%esp
  802576:	ff 75 f4             	pushl  -0xc(%ebp)
  802579:	50                   	push   %eax
  80257a:	e8 6f ff ff ff       	call   8024ee <vcprintf>
  80257f:	83 c4 10             	add    $0x10,%esp
  802582:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802585:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802588:	c9                   	leave  
  802589:	c3                   	ret    

0080258a <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80258a:	55                   	push   %ebp
  80258b:	89 e5                	mov    %esp,%ebp
  80258d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802590:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802597:	8b 45 08             	mov    0x8(%ebp),%eax
  80259a:	c1 e0 08             	shl    $0x8,%eax
  80259d:	a3 ac 73 b4 00       	mov    %eax,0xb473ac
	va_start(ap, fmt);
  8025a2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025a5:	83 c0 04             	add    $0x4,%eax
  8025a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8025ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ae:	83 ec 08             	sub    $0x8,%esp
  8025b1:	ff 75 f4             	pushl  -0xc(%ebp)
  8025b4:	50                   	push   %eax
  8025b5:	e8 34 ff ff ff       	call   8024ee <vcprintf>
  8025ba:	83 c4 10             	add    $0x10,%esp
  8025bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8025c0:	c7 05 ac 73 b4 00 00 	movl   $0x700,0xb473ac
  8025c7:	07 00 00 

	return cnt;
  8025ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025cd:	c9                   	leave  
  8025ce:	c3                   	ret    

008025cf <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8025cf:	55                   	push   %ebp
  8025d0:	89 e5                	mov    %esp,%ebp
  8025d2:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8025d5:	e8 b0 16 00 00       	call   803c8a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8025da:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8025e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e3:	83 ec 08             	sub    $0x8,%esp
  8025e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8025e9:	50                   	push   %eax
  8025ea:	e8 ff fe ff ff       	call   8024ee <vcprintf>
  8025ef:	83 c4 10             	add    $0x10,%esp
  8025f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8025f5:	e8 aa 16 00 00       	call   803ca4 <sys_unlock_cons>
	return cnt;
  8025fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025fd:	c9                   	leave  
  8025fe:	c3                   	ret    

008025ff <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8025ff:	55                   	push   %ebp
  802600:	89 e5                	mov    %esp,%ebp
  802602:	53                   	push   %ebx
  802603:	83 ec 14             	sub    $0x14,%esp
  802606:	8b 45 10             	mov    0x10(%ebp),%eax
  802609:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80260c:	8b 45 14             	mov    0x14(%ebp),%eax
  80260f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802612:	8b 45 18             	mov    0x18(%ebp),%eax
  802615:	ba 00 00 00 00       	mov    $0x0,%edx
  80261a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80261d:	77 55                	ja     802674 <printnum+0x75>
  80261f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802622:	72 05                	jb     802629 <printnum+0x2a>
  802624:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802627:	77 4b                	ja     802674 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802629:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80262c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80262f:	8b 45 18             	mov    0x18(%ebp),%eax
  802632:	ba 00 00 00 00       	mov    $0x0,%edx
  802637:	52                   	push   %edx
  802638:	50                   	push   %eax
  802639:	ff 75 f4             	pushl  -0xc(%ebp)
  80263c:	ff 75 f0             	pushl  -0x10(%ebp)
  80263f:	e8 f8 22 00 00       	call   80493c <__udivdi3>
  802644:	83 c4 10             	add    $0x10,%esp
  802647:	83 ec 04             	sub    $0x4,%esp
  80264a:	ff 75 20             	pushl  0x20(%ebp)
  80264d:	53                   	push   %ebx
  80264e:	ff 75 18             	pushl  0x18(%ebp)
  802651:	52                   	push   %edx
  802652:	50                   	push   %eax
  802653:	ff 75 0c             	pushl  0xc(%ebp)
  802656:	ff 75 08             	pushl  0x8(%ebp)
  802659:	e8 a1 ff ff ff       	call   8025ff <printnum>
  80265e:	83 c4 20             	add    $0x20,%esp
  802661:	eb 1a                	jmp    80267d <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  802663:	83 ec 08             	sub    $0x8,%esp
  802666:	ff 75 0c             	pushl  0xc(%ebp)
  802669:	ff 75 20             	pushl  0x20(%ebp)
  80266c:	8b 45 08             	mov    0x8(%ebp),%eax
  80266f:	ff d0                	call   *%eax
  802671:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802674:	ff 4d 1c             	decl   0x1c(%ebp)
  802677:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80267b:	7f e6                	jg     802663 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80267d:	8b 4d 18             	mov    0x18(%ebp),%ecx
  802680:	bb 00 00 00 00       	mov    $0x0,%ebx
  802685:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802688:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80268b:	53                   	push   %ebx
  80268c:	51                   	push   %ecx
  80268d:	52                   	push   %edx
  80268e:	50                   	push   %eax
  80268f:	e8 b8 23 00 00       	call   804a4c <__umoddi3>
  802694:	83 c4 10             	add    $0x10,%esp
  802697:	05 b4 5d 80 00       	add    $0x805db4,%eax
  80269c:	8a 00                	mov    (%eax),%al
  80269e:	0f be c0             	movsbl %al,%eax
  8026a1:	83 ec 08             	sub    $0x8,%esp
  8026a4:	ff 75 0c             	pushl  0xc(%ebp)
  8026a7:	50                   	push   %eax
  8026a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ab:	ff d0                	call   *%eax
  8026ad:	83 c4 10             	add    $0x10,%esp
}
  8026b0:	90                   	nop
  8026b1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026b4:	c9                   	leave  
  8026b5:	c3                   	ret    

008026b6 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8026b6:	55                   	push   %ebp
  8026b7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8026b9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8026bd:	7e 1c                	jle    8026db <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8026bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c2:	8b 00                	mov    (%eax),%eax
  8026c4:	8d 50 08             	lea    0x8(%eax),%edx
  8026c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ca:	89 10                	mov    %edx,(%eax)
  8026cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cf:	8b 00                	mov    (%eax),%eax
  8026d1:	83 e8 08             	sub    $0x8,%eax
  8026d4:	8b 50 04             	mov    0x4(%eax),%edx
  8026d7:	8b 00                	mov    (%eax),%eax
  8026d9:	eb 40                	jmp    80271b <getuint+0x65>
	else if (lflag)
  8026db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026df:	74 1e                	je     8026ff <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8026e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e4:	8b 00                	mov    (%eax),%eax
  8026e6:	8d 50 04             	lea    0x4(%eax),%edx
  8026e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ec:	89 10                	mov    %edx,(%eax)
  8026ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f1:	8b 00                	mov    (%eax),%eax
  8026f3:	83 e8 04             	sub    $0x4,%eax
  8026f6:	8b 00                	mov    (%eax),%eax
  8026f8:	ba 00 00 00 00       	mov    $0x0,%edx
  8026fd:	eb 1c                	jmp    80271b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8026ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802702:	8b 00                	mov    (%eax),%eax
  802704:	8d 50 04             	lea    0x4(%eax),%edx
  802707:	8b 45 08             	mov    0x8(%ebp),%eax
  80270a:	89 10                	mov    %edx,(%eax)
  80270c:	8b 45 08             	mov    0x8(%ebp),%eax
  80270f:	8b 00                	mov    (%eax),%eax
  802711:	83 e8 04             	sub    $0x4,%eax
  802714:	8b 00                	mov    (%eax),%eax
  802716:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80271b:	5d                   	pop    %ebp
  80271c:	c3                   	ret    

0080271d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802720:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802724:	7e 1c                	jle    802742 <getint+0x25>
		return va_arg(*ap, long long);
  802726:	8b 45 08             	mov    0x8(%ebp),%eax
  802729:	8b 00                	mov    (%eax),%eax
  80272b:	8d 50 08             	lea    0x8(%eax),%edx
  80272e:	8b 45 08             	mov    0x8(%ebp),%eax
  802731:	89 10                	mov    %edx,(%eax)
  802733:	8b 45 08             	mov    0x8(%ebp),%eax
  802736:	8b 00                	mov    (%eax),%eax
  802738:	83 e8 08             	sub    $0x8,%eax
  80273b:	8b 50 04             	mov    0x4(%eax),%edx
  80273e:	8b 00                	mov    (%eax),%eax
  802740:	eb 38                	jmp    80277a <getint+0x5d>
	else if (lflag)
  802742:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802746:	74 1a                	je     802762 <getint+0x45>
		return va_arg(*ap, long);
  802748:	8b 45 08             	mov    0x8(%ebp),%eax
  80274b:	8b 00                	mov    (%eax),%eax
  80274d:	8d 50 04             	lea    0x4(%eax),%edx
  802750:	8b 45 08             	mov    0x8(%ebp),%eax
  802753:	89 10                	mov    %edx,(%eax)
  802755:	8b 45 08             	mov    0x8(%ebp),%eax
  802758:	8b 00                	mov    (%eax),%eax
  80275a:	83 e8 04             	sub    $0x4,%eax
  80275d:	8b 00                	mov    (%eax),%eax
  80275f:	99                   	cltd   
  802760:	eb 18                	jmp    80277a <getint+0x5d>
	else
		return va_arg(*ap, int);
  802762:	8b 45 08             	mov    0x8(%ebp),%eax
  802765:	8b 00                	mov    (%eax),%eax
  802767:	8d 50 04             	lea    0x4(%eax),%edx
  80276a:	8b 45 08             	mov    0x8(%ebp),%eax
  80276d:	89 10                	mov    %edx,(%eax)
  80276f:	8b 45 08             	mov    0x8(%ebp),%eax
  802772:	8b 00                	mov    (%eax),%eax
  802774:	83 e8 04             	sub    $0x4,%eax
  802777:	8b 00                	mov    (%eax),%eax
  802779:	99                   	cltd   
}
  80277a:	5d                   	pop    %ebp
  80277b:	c3                   	ret    

0080277c <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80277c:	55                   	push   %ebp
  80277d:	89 e5                	mov    %esp,%ebp
  80277f:	56                   	push   %esi
  802780:	53                   	push   %ebx
  802781:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802784:	eb 17                	jmp    80279d <vprintfmt+0x21>
			if (ch == '\0')
  802786:	85 db                	test   %ebx,%ebx
  802788:	0f 84 c1 03 00 00    	je     802b4f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80278e:	83 ec 08             	sub    $0x8,%esp
  802791:	ff 75 0c             	pushl  0xc(%ebp)
  802794:	53                   	push   %ebx
  802795:	8b 45 08             	mov    0x8(%ebp),%eax
  802798:	ff d0                	call   *%eax
  80279a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80279d:	8b 45 10             	mov    0x10(%ebp),%eax
  8027a0:	8d 50 01             	lea    0x1(%eax),%edx
  8027a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8027a6:	8a 00                	mov    (%eax),%al
  8027a8:	0f b6 d8             	movzbl %al,%ebx
  8027ab:	83 fb 25             	cmp    $0x25,%ebx
  8027ae:	75 d6                	jne    802786 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8027b0:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8027b4:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8027bb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8027c2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8027c9:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8027d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8027d3:	8d 50 01             	lea    0x1(%eax),%edx
  8027d6:	89 55 10             	mov    %edx,0x10(%ebp)
  8027d9:	8a 00                	mov    (%eax),%al
  8027db:	0f b6 d8             	movzbl %al,%ebx
  8027de:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8027e1:	83 f8 5b             	cmp    $0x5b,%eax
  8027e4:	0f 87 3d 03 00 00    	ja     802b27 <vprintfmt+0x3ab>
  8027ea:	8b 04 85 d8 5d 80 00 	mov    0x805dd8(,%eax,4),%eax
  8027f1:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8027f3:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8027f7:	eb d7                	jmp    8027d0 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8027f9:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8027fd:	eb d1                	jmp    8027d0 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8027ff:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802806:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802809:	89 d0                	mov    %edx,%eax
  80280b:	c1 e0 02             	shl    $0x2,%eax
  80280e:	01 d0                	add    %edx,%eax
  802810:	01 c0                	add    %eax,%eax
  802812:	01 d8                	add    %ebx,%eax
  802814:	83 e8 30             	sub    $0x30,%eax
  802817:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80281a:	8b 45 10             	mov    0x10(%ebp),%eax
  80281d:	8a 00                	mov    (%eax),%al
  80281f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802822:	83 fb 2f             	cmp    $0x2f,%ebx
  802825:	7e 3e                	jle    802865 <vprintfmt+0xe9>
  802827:	83 fb 39             	cmp    $0x39,%ebx
  80282a:	7f 39                	jg     802865 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80282c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80282f:	eb d5                	jmp    802806 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802831:	8b 45 14             	mov    0x14(%ebp),%eax
  802834:	83 c0 04             	add    $0x4,%eax
  802837:	89 45 14             	mov    %eax,0x14(%ebp)
  80283a:	8b 45 14             	mov    0x14(%ebp),%eax
  80283d:	83 e8 04             	sub    $0x4,%eax
  802840:	8b 00                	mov    (%eax),%eax
  802842:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802845:	eb 1f                	jmp    802866 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802847:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80284b:	79 83                	jns    8027d0 <vprintfmt+0x54>
				width = 0;
  80284d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802854:	e9 77 ff ff ff       	jmp    8027d0 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802859:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802860:	e9 6b ff ff ff       	jmp    8027d0 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802865:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802866:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80286a:	0f 89 60 ff ff ff    	jns    8027d0 <vprintfmt+0x54>
				width = precision, precision = -1;
  802870:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802873:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802876:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80287d:	e9 4e ff ff ff       	jmp    8027d0 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802882:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802885:	e9 46 ff ff ff       	jmp    8027d0 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80288a:	8b 45 14             	mov    0x14(%ebp),%eax
  80288d:	83 c0 04             	add    $0x4,%eax
  802890:	89 45 14             	mov    %eax,0x14(%ebp)
  802893:	8b 45 14             	mov    0x14(%ebp),%eax
  802896:	83 e8 04             	sub    $0x4,%eax
  802899:	8b 00                	mov    (%eax),%eax
  80289b:	83 ec 08             	sub    $0x8,%esp
  80289e:	ff 75 0c             	pushl  0xc(%ebp)
  8028a1:	50                   	push   %eax
  8028a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a5:	ff d0                	call   *%eax
  8028a7:	83 c4 10             	add    $0x10,%esp
			break;
  8028aa:	e9 9b 02 00 00       	jmp    802b4a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8028af:	8b 45 14             	mov    0x14(%ebp),%eax
  8028b2:	83 c0 04             	add    $0x4,%eax
  8028b5:	89 45 14             	mov    %eax,0x14(%ebp)
  8028b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8028bb:	83 e8 04             	sub    $0x4,%eax
  8028be:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8028c0:	85 db                	test   %ebx,%ebx
  8028c2:	79 02                	jns    8028c6 <vprintfmt+0x14a>
				err = -err;
  8028c4:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8028c6:	83 fb 64             	cmp    $0x64,%ebx
  8028c9:	7f 0b                	jg     8028d6 <vprintfmt+0x15a>
  8028cb:	8b 34 9d 20 5c 80 00 	mov    0x805c20(,%ebx,4),%esi
  8028d2:	85 f6                	test   %esi,%esi
  8028d4:	75 19                	jne    8028ef <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8028d6:	53                   	push   %ebx
  8028d7:	68 c5 5d 80 00       	push   $0x805dc5
  8028dc:	ff 75 0c             	pushl  0xc(%ebp)
  8028df:	ff 75 08             	pushl  0x8(%ebp)
  8028e2:	e8 70 02 00 00       	call   802b57 <printfmt>
  8028e7:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8028ea:	e9 5b 02 00 00       	jmp    802b4a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8028ef:	56                   	push   %esi
  8028f0:	68 ce 5d 80 00       	push   $0x805dce
  8028f5:	ff 75 0c             	pushl  0xc(%ebp)
  8028f8:	ff 75 08             	pushl  0x8(%ebp)
  8028fb:	e8 57 02 00 00       	call   802b57 <printfmt>
  802900:	83 c4 10             	add    $0x10,%esp
			break;
  802903:	e9 42 02 00 00       	jmp    802b4a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802908:	8b 45 14             	mov    0x14(%ebp),%eax
  80290b:	83 c0 04             	add    $0x4,%eax
  80290e:	89 45 14             	mov    %eax,0x14(%ebp)
  802911:	8b 45 14             	mov    0x14(%ebp),%eax
  802914:	83 e8 04             	sub    $0x4,%eax
  802917:	8b 30                	mov    (%eax),%esi
  802919:	85 f6                	test   %esi,%esi
  80291b:	75 05                	jne    802922 <vprintfmt+0x1a6>
				p = "(null)";
  80291d:	be d1 5d 80 00       	mov    $0x805dd1,%esi
			if (width > 0 && padc != '-')
  802922:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802926:	7e 6d                	jle    802995 <vprintfmt+0x219>
  802928:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80292c:	74 67                	je     802995 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80292e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802931:	83 ec 08             	sub    $0x8,%esp
  802934:	50                   	push   %eax
  802935:	56                   	push   %esi
  802936:	e8 1e 03 00 00       	call   802c59 <strnlen>
  80293b:	83 c4 10             	add    $0x10,%esp
  80293e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802941:	eb 16                	jmp    802959 <vprintfmt+0x1dd>
					putch(padc, putdat);
  802943:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802947:	83 ec 08             	sub    $0x8,%esp
  80294a:	ff 75 0c             	pushl  0xc(%ebp)
  80294d:	50                   	push   %eax
  80294e:	8b 45 08             	mov    0x8(%ebp),%eax
  802951:	ff d0                	call   *%eax
  802953:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802956:	ff 4d e4             	decl   -0x1c(%ebp)
  802959:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80295d:	7f e4                	jg     802943 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80295f:	eb 34                	jmp    802995 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802961:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802965:	74 1c                	je     802983 <vprintfmt+0x207>
  802967:	83 fb 1f             	cmp    $0x1f,%ebx
  80296a:	7e 05                	jle    802971 <vprintfmt+0x1f5>
  80296c:	83 fb 7e             	cmp    $0x7e,%ebx
  80296f:	7e 12                	jle    802983 <vprintfmt+0x207>
					putch('?', putdat);
  802971:	83 ec 08             	sub    $0x8,%esp
  802974:	ff 75 0c             	pushl  0xc(%ebp)
  802977:	6a 3f                	push   $0x3f
  802979:	8b 45 08             	mov    0x8(%ebp),%eax
  80297c:	ff d0                	call   *%eax
  80297e:	83 c4 10             	add    $0x10,%esp
  802981:	eb 0f                	jmp    802992 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  802983:	83 ec 08             	sub    $0x8,%esp
  802986:	ff 75 0c             	pushl  0xc(%ebp)
  802989:	53                   	push   %ebx
  80298a:	8b 45 08             	mov    0x8(%ebp),%eax
  80298d:	ff d0                	call   *%eax
  80298f:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802992:	ff 4d e4             	decl   -0x1c(%ebp)
  802995:	89 f0                	mov    %esi,%eax
  802997:	8d 70 01             	lea    0x1(%eax),%esi
  80299a:	8a 00                	mov    (%eax),%al
  80299c:	0f be d8             	movsbl %al,%ebx
  80299f:	85 db                	test   %ebx,%ebx
  8029a1:	74 24                	je     8029c7 <vprintfmt+0x24b>
  8029a3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029a7:	78 b8                	js     802961 <vprintfmt+0x1e5>
  8029a9:	ff 4d e0             	decl   -0x20(%ebp)
  8029ac:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029b0:	79 af                	jns    802961 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029b2:	eb 13                	jmp    8029c7 <vprintfmt+0x24b>
				putch(' ', putdat);
  8029b4:	83 ec 08             	sub    $0x8,%esp
  8029b7:	ff 75 0c             	pushl  0xc(%ebp)
  8029ba:	6a 20                	push   $0x20
  8029bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bf:	ff d0                	call   *%eax
  8029c1:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029c4:	ff 4d e4             	decl   -0x1c(%ebp)
  8029c7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029cb:	7f e7                	jg     8029b4 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8029cd:	e9 78 01 00 00       	jmp    802b4a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8029d2:	83 ec 08             	sub    $0x8,%esp
  8029d5:	ff 75 e8             	pushl  -0x18(%ebp)
  8029d8:	8d 45 14             	lea    0x14(%ebp),%eax
  8029db:	50                   	push   %eax
  8029dc:	e8 3c fd ff ff       	call   80271d <getint>
  8029e1:	83 c4 10             	add    $0x10,%esp
  8029e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029e7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8029ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029f0:	85 d2                	test   %edx,%edx
  8029f2:	79 23                	jns    802a17 <vprintfmt+0x29b>
				putch('-', putdat);
  8029f4:	83 ec 08             	sub    $0x8,%esp
  8029f7:	ff 75 0c             	pushl  0xc(%ebp)
  8029fa:	6a 2d                	push   $0x2d
  8029fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ff:	ff d0                	call   *%eax
  802a01:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802a04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a07:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a0a:	f7 d8                	neg    %eax
  802a0c:	83 d2 00             	adc    $0x0,%edx
  802a0f:	f7 da                	neg    %edx
  802a11:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a14:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802a17:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a1e:	e9 bc 00 00 00       	jmp    802adf <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802a23:	83 ec 08             	sub    $0x8,%esp
  802a26:	ff 75 e8             	pushl  -0x18(%ebp)
  802a29:	8d 45 14             	lea    0x14(%ebp),%eax
  802a2c:	50                   	push   %eax
  802a2d:	e8 84 fc ff ff       	call   8026b6 <getuint>
  802a32:	83 c4 10             	add    $0x10,%esp
  802a35:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a38:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802a3b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a42:	e9 98 00 00 00       	jmp    802adf <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802a47:	83 ec 08             	sub    $0x8,%esp
  802a4a:	ff 75 0c             	pushl  0xc(%ebp)
  802a4d:	6a 58                	push   $0x58
  802a4f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a52:	ff d0                	call   *%eax
  802a54:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a57:	83 ec 08             	sub    $0x8,%esp
  802a5a:	ff 75 0c             	pushl  0xc(%ebp)
  802a5d:	6a 58                	push   $0x58
  802a5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a62:	ff d0                	call   *%eax
  802a64:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a67:	83 ec 08             	sub    $0x8,%esp
  802a6a:	ff 75 0c             	pushl  0xc(%ebp)
  802a6d:	6a 58                	push   $0x58
  802a6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a72:	ff d0                	call   *%eax
  802a74:	83 c4 10             	add    $0x10,%esp
			break;
  802a77:	e9 ce 00 00 00       	jmp    802b4a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802a7c:	83 ec 08             	sub    $0x8,%esp
  802a7f:	ff 75 0c             	pushl  0xc(%ebp)
  802a82:	6a 30                	push   $0x30
  802a84:	8b 45 08             	mov    0x8(%ebp),%eax
  802a87:	ff d0                	call   *%eax
  802a89:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802a8c:	83 ec 08             	sub    $0x8,%esp
  802a8f:	ff 75 0c             	pushl  0xc(%ebp)
  802a92:	6a 78                	push   $0x78
  802a94:	8b 45 08             	mov    0x8(%ebp),%eax
  802a97:	ff d0                	call   *%eax
  802a99:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802a9c:	8b 45 14             	mov    0x14(%ebp),%eax
  802a9f:	83 c0 04             	add    $0x4,%eax
  802aa2:	89 45 14             	mov    %eax,0x14(%ebp)
  802aa5:	8b 45 14             	mov    0x14(%ebp),%eax
  802aa8:	83 e8 04             	sub    $0x4,%eax
  802aab:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802aad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802ab0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802ab7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802abe:	eb 1f                	jmp    802adf <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802ac0:	83 ec 08             	sub    $0x8,%esp
  802ac3:	ff 75 e8             	pushl  -0x18(%ebp)
  802ac6:	8d 45 14             	lea    0x14(%ebp),%eax
  802ac9:	50                   	push   %eax
  802aca:	e8 e7 fb ff ff       	call   8026b6 <getuint>
  802acf:	83 c4 10             	add    $0x10,%esp
  802ad2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802ad5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802ad8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802adf:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802ae3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ae6:	83 ec 04             	sub    $0x4,%esp
  802ae9:	52                   	push   %edx
  802aea:	ff 75 e4             	pushl  -0x1c(%ebp)
  802aed:	50                   	push   %eax
  802aee:	ff 75 f4             	pushl  -0xc(%ebp)
  802af1:	ff 75 f0             	pushl  -0x10(%ebp)
  802af4:	ff 75 0c             	pushl  0xc(%ebp)
  802af7:	ff 75 08             	pushl  0x8(%ebp)
  802afa:	e8 00 fb ff ff       	call   8025ff <printnum>
  802aff:	83 c4 20             	add    $0x20,%esp
			break;
  802b02:	eb 46                	jmp    802b4a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802b04:	83 ec 08             	sub    $0x8,%esp
  802b07:	ff 75 0c             	pushl  0xc(%ebp)
  802b0a:	53                   	push   %ebx
  802b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0e:	ff d0                	call   *%eax
  802b10:	83 c4 10             	add    $0x10,%esp
			break;
  802b13:	eb 35                	jmp    802b4a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802b15:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  802b1c:	eb 2c                	jmp    802b4a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802b1e:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  802b25:	eb 23                	jmp    802b4a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802b27:	83 ec 08             	sub    $0x8,%esp
  802b2a:	ff 75 0c             	pushl  0xc(%ebp)
  802b2d:	6a 25                	push   $0x25
  802b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b32:	ff d0                	call   *%eax
  802b34:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802b37:	ff 4d 10             	decl   0x10(%ebp)
  802b3a:	eb 03                	jmp    802b3f <vprintfmt+0x3c3>
  802b3c:	ff 4d 10             	decl   0x10(%ebp)
  802b3f:	8b 45 10             	mov    0x10(%ebp),%eax
  802b42:	48                   	dec    %eax
  802b43:	8a 00                	mov    (%eax),%al
  802b45:	3c 25                	cmp    $0x25,%al
  802b47:	75 f3                	jne    802b3c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802b49:	90                   	nop
		}
	}
  802b4a:	e9 35 fc ff ff       	jmp    802784 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802b4f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802b50:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802b53:	5b                   	pop    %ebx
  802b54:	5e                   	pop    %esi
  802b55:	5d                   	pop    %ebp
  802b56:	c3                   	ret    

00802b57 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802b57:	55                   	push   %ebp
  802b58:	89 e5                	mov    %esp,%ebp
  802b5a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802b5d:	8d 45 10             	lea    0x10(%ebp),%eax
  802b60:	83 c0 04             	add    $0x4,%eax
  802b63:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802b66:	8b 45 10             	mov    0x10(%ebp),%eax
  802b69:	ff 75 f4             	pushl  -0xc(%ebp)
  802b6c:	50                   	push   %eax
  802b6d:	ff 75 0c             	pushl  0xc(%ebp)
  802b70:	ff 75 08             	pushl  0x8(%ebp)
  802b73:	e8 04 fc ff ff       	call   80277c <vprintfmt>
  802b78:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802b7b:	90                   	nop
  802b7c:	c9                   	leave  
  802b7d:	c3                   	ret    

00802b7e <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802b7e:	55                   	push   %ebp
  802b7f:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802b81:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b84:	8b 40 08             	mov    0x8(%eax),%eax
  802b87:	8d 50 01             	lea    0x1(%eax),%edx
  802b8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b8d:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802b90:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b93:	8b 10                	mov    (%eax),%edx
  802b95:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b98:	8b 40 04             	mov    0x4(%eax),%eax
  802b9b:	39 c2                	cmp    %eax,%edx
  802b9d:	73 12                	jae    802bb1 <sprintputch+0x33>
		*b->buf++ = ch;
  802b9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba2:	8b 00                	mov    (%eax),%eax
  802ba4:	8d 48 01             	lea    0x1(%eax),%ecx
  802ba7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802baa:	89 0a                	mov    %ecx,(%edx)
  802bac:	8b 55 08             	mov    0x8(%ebp),%edx
  802baf:	88 10                	mov    %dl,(%eax)
}
  802bb1:	90                   	nop
  802bb2:	5d                   	pop    %ebp
  802bb3:	c3                   	ret    

00802bb4 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802bb4:	55                   	push   %ebp
  802bb5:	89 e5                	mov    %esp,%ebp
  802bb7:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802bba:	8b 45 08             	mov    0x8(%ebp),%eax
  802bbd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802bc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bc3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bc6:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc9:	01 d0                	add    %edx,%eax
  802bcb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802bce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802bd5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bd9:	74 06                	je     802be1 <vsnprintf+0x2d>
  802bdb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bdf:	7f 07                	jg     802be8 <vsnprintf+0x34>
		return -E_INVAL;
  802be1:	b8 03 00 00 00       	mov    $0x3,%eax
  802be6:	eb 20                	jmp    802c08 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802be8:	ff 75 14             	pushl  0x14(%ebp)
  802beb:	ff 75 10             	pushl  0x10(%ebp)
  802bee:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802bf1:	50                   	push   %eax
  802bf2:	68 7e 2b 80 00       	push   $0x802b7e
  802bf7:	e8 80 fb ff ff       	call   80277c <vprintfmt>
  802bfc:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802bff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c02:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802c05:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802c08:	c9                   	leave  
  802c09:	c3                   	ret    

00802c0a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802c0a:	55                   	push   %ebp
  802c0b:	89 e5                	mov    %esp,%ebp
  802c0d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802c10:	8d 45 10             	lea    0x10(%ebp),%eax
  802c13:	83 c0 04             	add    $0x4,%eax
  802c16:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802c19:	8b 45 10             	mov    0x10(%ebp),%eax
  802c1c:	ff 75 f4             	pushl  -0xc(%ebp)
  802c1f:	50                   	push   %eax
  802c20:	ff 75 0c             	pushl  0xc(%ebp)
  802c23:	ff 75 08             	pushl  0x8(%ebp)
  802c26:	e8 89 ff ff ff       	call   802bb4 <vsnprintf>
  802c2b:	83 c4 10             	add    $0x10,%esp
  802c2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802c31:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802c34:	c9                   	leave  
  802c35:	c3                   	ret    

00802c36 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802c36:	55                   	push   %ebp
  802c37:	89 e5                	mov    %esp,%ebp
  802c39:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802c3c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c43:	eb 06                	jmp    802c4b <strlen+0x15>
		n++;
  802c45:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802c48:	ff 45 08             	incl   0x8(%ebp)
  802c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c4e:	8a 00                	mov    (%eax),%al
  802c50:	84 c0                	test   %al,%al
  802c52:	75 f1                	jne    802c45 <strlen+0xf>
		n++;
	return n;
  802c54:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c57:	c9                   	leave  
  802c58:	c3                   	ret    

00802c59 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802c59:	55                   	push   %ebp
  802c5a:	89 e5                	mov    %esp,%ebp
  802c5c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c5f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c66:	eb 09                	jmp    802c71 <strnlen+0x18>
		n++;
  802c68:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c6b:	ff 45 08             	incl   0x8(%ebp)
  802c6e:	ff 4d 0c             	decl   0xc(%ebp)
  802c71:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c75:	74 09                	je     802c80 <strnlen+0x27>
  802c77:	8b 45 08             	mov    0x8(%ebp),%eax
  802c7a:	8a 00                	mov    (%eax),%al
  802c7c:	84 c0                	test   %al,%al
  802c7e:	75 e8                	jne    802c68 <strnlen+0xf>
		n++;
	return n;
  802c80:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c83:	c9                   	leave  
  802c84:	c3                   	ret    

00802c85 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802c85:	55                   	push   %ebp
  802c86:	89 e5                	mov    %esp,%ebp
  802c88:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802c91:	90                   	nop
  802c92:	8b 45 08             	mov    0x8(%ebp),%eax
  802c95:	8d 50 01             	lea    0x1(%eax),%edx
  802c98:	89 55 08             	mov    %edx,0x8(%ebp)
  802c9b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c9e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ca1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802ca4:	8a 12                	mov    (%edx),%dl
  802ca6:	88 10                	mov    %dl,(%eax)
  802ca8:	8a 00                	mov    (%eax),%al
  802caa:	84 c0                	test   %al,%al
  802cac:	75 e4                	jne    802c92 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802cae:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802cb1:	c9                   	leave  
  802cb2:	c3                   	ret    

00802cb3 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802cb3:	55                   	push   %ebp
  802cb4:	89 e5                	mov    %esp,%ebp
  802cb6:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802cbf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802cc6:	eb 1f                	jmp    802ce7 <strncpy+0x34>
		*dst++ = *src;
  802cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ccb:	8d 50 01             	lea    0x1(%eax),%edx
  802cce:	89 55 08             	mov    %edx,0x8(%ebp)
  802cd1:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cd4:	8a 12                	mov    (%edx),%dl
  802cd6:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cdb:	8a 00                	mov    (%eax),%al
  802cdd:	84 c0                	test   %al,%al
  802cdf:	74 03                	je     802ce4 <strncpy+0x31>
			src++;
  802ce1:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802ce4:	ff 45 fc             	incl   -0x4(%ebp)
  802ce7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cea:	3b 45 10             	cmp    0x10(%ebp),%eax
  802ced:	72 d9                	jb     802cc8 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802cef:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cf2:	c9                   	leave  
  802cf3:	c3                   	ret    

00802cf4 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802cf4:	55                   	push   %ebp
  802cf5:	89 e5                	mov    %esp,%ebp
  802cf7:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802d00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d04:	74 30                	je     802d36 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802d06:	eb 16                	jmp    802d1e <strlcpy+0x2a>
			*dst++ = *src++;
  802d08:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0b:	8d 50 01             	lea    0x1(%eax),%edx
  802d0e:	89 55 08             	mov    %edx,0x8(%ebp)
  802d11:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d14:	8d 4a 01             	lea    0x1(%edx),%ecx
  802d17:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802d1a:	8a 12                	mov    (%edx),%dl
  802d1c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802d1e:	ff 4d 10             	decl   0x10(%ebp)
  802d21:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d25:	74 09                	je     802d30 <strlcpy+0x3c>
  802d27:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d2a:	8a 00                	mov    (%eax),%al
  802d2c:	84 c0                	test   %al,%al
  802d2e:	75 d8                	jne    802d08 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802d30:	8b 45 08             	mov    0x8(%ebp),%eax
  802d33:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802d36:	8b 55 08             	mov    0x8(%ebp),%edx
  802d39:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d3c:	29 c2                	sub    %eax,%edx
  802d3e:	89 d0                	mov    %edx,%eax
}
  802d40:	c9                   	leave  
  802d41:	c3                   	ret    

00802d42 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802d42:	55                   	push   %ebp
  802d43:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802d45:	eb 06                	jmp    802d4d <strcmp+0xb>
		p++, q++;
  802d47:	ff 45 08             	incl   0x8(%ebp)
  802d4a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802d4d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d50:	8a 00                	mov    (%eax),%al
  802d52:	84 c0                	test   %al,%al
  802d54:	74 0e                	je     802d64 <strcmp+0x22>
  802d56:	8b 45 08             	mov    0x8(%ebp),%eax
  802d59:	8a 10                	mov    (%eax),%dl
  802d5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d5e:	8a 00                	mov    (%eax),%al
  802d60:	38 c2                	cmp    %al,%dl
  802d62:	74 e3                	je     802d47 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802d64:	8b 45 08             	mov    0x8(%ebp),%eax
  802d67:	8a 00                	mov    (%eax),%al
  802d69:	0f b6 d0             	movzbl %al,%edx
  802d6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d6f:	8a 00                	mov    (%eax),%al
  802d71:	0f b6 c0             	movzbl %al,%eax
  802d74:	29 c2                	sub    %eax,%edx
  802d76:	89 d0                	mov    %edx,%eax
}
  802d78:	5d                   	pop    %ebp
  802d79:	c3                   	ret    

00802d7a <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802d7a:	55                   	push   %ebp
  802d7b:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802d7d:	eb 09                	jmp    802d88 <strncmp+0xe>
		n--, p++, q++;
  802d7f:	ff 4d 10             	decl   0x10(%ebp)
  802d82:	ff 45 08             	incl   0x8(%ebp)
  802d85:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802d88:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d8c:	74 17                	je     802da5 <strncmp+0x2b>
  802d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d91:	8a 00                	mov    (%eax),%al
  802d93:	84 c0                	test   %al,%al
  802d95:	74 0e                	je     802da5 <strncmp+0x2b>
  802d97:	8b 45 08             	mov    0x8(%ebp),%eax
  802d9a:	8a 10                	mov    (%eax),%dl
  802d9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d9f:	8a 00                	mov    (%eax),%al
  802da1:	38 c2                	cmp    %al,%dl
  802da3:	74 da                	je     802d7f <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802da5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802da9:	75 07                	jne    802db2 <strncmp+0x38>
		return 0;
  802dab:	b8 00 00 00 00       	mov    $0x0,%eax
  802db0:	eb 14                	jmp    802dc6 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802db2:	8b 45 08             	mov    0x8(%ebp),%eax
  802db5:	8a 00                	mov    (%eax),%al
  802db7:	0f b6 d0             	movzbl %al,%edx
  802dba:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dbd:	8a 00                	mov    (%eax),%al
  802dbf:	0f b6 c0             	movzbl %al,%eax
  802dc2:	29 c2                	sub    %eax,%edx
  802dc4:	89 d0                	mov    %edx,%eax
}
  802dc6:	5d                   	pop    %ebp
  802dc7:	c3                   	ret    

00802dc8 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802dc8:	55                   	push   %ebp
  802dc9:	89 e5                	mov    %esp,%ebp
  802dcb:	83 ec 04             	sub    $0x4,%esp
  802dce:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd1:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802dd4:	eb 12                	jmp    802de8 <strchr+0x20>
		if (*s == c)
  802dd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd9:	8a 00                	mov    (%eax),%al
  802ddb:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802dde:	75 05                	jne    802de5 <strchr+0x1d>
			return (char *) s;
  802de0:	8b 45 08             	mov    0x8(%ebp),%eax
  802de3:	eb 11                	jmp    802df6 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802de5:	ff 45 08             	incl   0x8(%ebp)
  802de8:	8b 45 08             	mov    0x8(%ebp),%eax
  802deb:	8a 00                	mov    (%eax),%al
  802ded:	84 c0                	test   %al,%al
  802def:	75 e5                	jne    802dd6 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802df1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802df6:	c9                   	leave  
  802df7:	c3                   	ret    

00802df8 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802df8:	55                   	push   %ebp
  802df9:	89 e5                	mov    %esp,%ebp
  802dfb:	83 ec 04             	sub    $0x4,%esp
  802dfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e01:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802e04:	eb 0d                	jmp    802e13 <strfind+0x1b>
		if (*s == c)
  802e06:	8b 45 08             	mov    0x8(%ebp),%eax
  802e09:	8a 00                	mov    (%eax),%al
  802e0b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802e0e:	74 0e                	je     802e1e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802e10:	ff 45 08             	incl   0x8(%ebp)
  802e13:	8b 45 08             	mov    0x8(%ebp),%eax
  802e16:	8a 00                	mov    (%eax),%al
  802e18:	84 c0                	test   %al,%al
  802e1a:	75 ea                	jne    802e06 <strfind+0xe>
  802e1c:	eb 01                	jmp    802e1f <strfind+0x27>
		if (*s == c)
			break;
  802e1e:	90                   	nop
	return (char *) s;
  802e1f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802e22:	c9                   	leave  
  802e23:	c3                   	ret    

00802e24 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802e24:	55                   	push   %ebp
  802e25:	89 e5                	mov    %esp,%ebp
  802e27:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802e30:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802e34:	76 63                	jbe    802e99 <memset+0x75>
		uint64 data_block = c;
  802e36:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e39:	99                   	cltd   
  802e3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802e3d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802e40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e43:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e46:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802e4a:	c1 e0 08             	shl    $0x8,%eax
  802e4d:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e50:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802e53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e56:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e59:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802e5d:	c1 e0 10             	shl    $0x10,%eax
  802e60:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e63:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802e66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e6c:	89 c2                	mov    %eax,%edx
  802e6e:	b8 00 00 00 00       	mov    $0x0,%eax
  802e73:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e76:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802e79:	eb 18                	jmp    802e93 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802e7b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e7e:	8d 41 08             	lea    0x8(%ecx),%eax
  802e81:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802e84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e87:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e8a:	89 01                	mov    %eax,(%ecx)
  802e8c:	89 51 04             	mov    %edx,0x4(%ecx)
  802e8f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802e93:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802e97:	77 e2                	ja     802e7b <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802e99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e9d:	74 23                	je     802ec2 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802e9f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ea2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802ea5:	eb 0e                	jmp    802eb5 <memset+0x91>
			*p8++ = (uint8)c;
  802ea7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802eaa:	8d 50 01             	lea    0x1(%eax),%edx
  802ead:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802eb0:	8b 55 0c             	mov    0xc(%ebp),%edx
  802eb3:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802eb5:	8b 45 10             	mov    0x10(%ebp),%eax
  802eb8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ebb:	89 55 10             	mov    %edx,0x10(%ebp)
  802ebe:	85 c0                	test   %eax,%eax
  802ec0:	75 e5                	jne    802ea7 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802ec2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ec5:	c9                   	leave  
  802ec6:	c3                   	ret    

00802ec7 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802ec7:	55                   	push   %ebp
  802ec8:	89 e5                	mov    %esp,%ebp
  802eca:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802ecd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ed0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802ed9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802edd:	76 24                	jbe    802f03 <memcpy+0x3c>
		while(n >= 8){
  802edf:	eb 1c                	jmp    802efd <memcpy+0x36>
			*d64 = *s64;
  802ee1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ee4:	8b 50 04             	mov    0x4(%eax),%edx
  802ee7:	8b 00                	mov    (%eax),%eax
  802ee9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802eec:	89 01                	mov    %eax,(%ecx)
  802eee:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802ef1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802ef5:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802ef9:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802efd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802f01:	77 de                	ja     802ee1 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802f03:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802f07:	74 31                	je     802f3a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802f09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802f0f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f12:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802f15:	eb 16                	jmp    802f2d <memcpy+0x66>
			*d8++ = *s8++;
  802f17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f1a:	8d 50 01             	lea    0x1(%eax),%edx
  802f1d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802f20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f23:	8d 4a 01             	lea    0x1(%edx),%ecx
  802f26:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802f29:	8a 12                	mov    (%edx),%dl
  802f2b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802f2d:	8b 45 10             	mov    0x10(%ebp),%eax
  802f30:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f33:	89 55 10             	mov    %edx,0x10(%ebp)
  802f36:	85 c0                	test   %eax,%eax
  802f38:	75 dd                	jne    802f17 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802f3a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802f3d:	c9                   	leave  
  802f3e:	c3                   	ret    

00802f3f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802f3f:	55                   	push   %ebp
  802f40:	89 e5                	mov    %esp,%ebp
  802f42:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802f45:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f48:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f4e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802f51:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f54:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f57:	73 50                	jae    802fa9 <memmove+0x6a>
  802f59:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f5c:	8b 45 10             	mov    0x10(%ebp),%eax
  802f5f:	01 d0                	add    %edx,%eax
  802f61:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f64:	76 43                	jbe    802fa9 <memmove+0x6a>
		s += n;
  802f66:	8b 45 10             	mov    0x10(%ebp),%eax
  802f69:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802f6c:	8b 45 10             	mov    0x10(%ebp),%eax
  802f6f:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802f72:	eb 10                	jmp    802f84 <memmove+0x45>
			*--d = *--s;
  802f74:	ff 4d f8             	decl   -0x8(%ebp)
  802f77:	ff 4d fc             	decl   -0x4(%ebp)
  802f7a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f7d:	8a 10                	mov    (%eax),%dl
  802f7f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f82:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802f84:	8b 45 10             	mov    0x10(%ebp),%eax
  802f87:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f8a:	89 55 10             	mov    %edx,0x10(%ebp)
  802f8d:	85 c0                	test   %eax,%eax
  802f8f:	75 e3                	jne    802f74 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802f91:	eb 23                	jmp    802fb6 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802f93:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f96:	8d 50 01             	lea    0x1(%eax),%edx
  802f99:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f9c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f9f:	8d 4a 01             	lea    0x1(%edx),%ecx
  802fa2:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802fa5:	8a 12                	mov    (%edx),%dl
  802fa7:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802fa9:	8b 45 10             	mov    0x10(%ebp),%eax
  802fac:	8d 50 ff             	lea    -0x1(%eax),%edx
  802faf:	89 55 10             	mov    %edx,0x10(%ebp)
  802fb2:	85 c0                	test   %eax,%eax
  802fb4:	75 dd                	jne    802f93 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802fb6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802fb9:	c9                   	leave  
  802fba:	c3                   	ret    

00802fbb <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802fbb:	55                   	push   %ebp
  802fbc:	89 e5                	mov    %esp,%ebp
  802fbe:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802fc1:	8b 45 08             	mov    0x8(%ebp),%eax
  802fc4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802fc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fca:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802fcd:	eb 2a                	jmp    802ff9 <memcmp+0x3e>
		if (*s1 != *s2)
  802fcf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fd2:	8a 10                	mov    (%eax),%dl
  802fd4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fd7:	8a 00                	mov    (%eax),%al
  802fd9:	38 c2                	cmp    %al,%dl
  802fdb:	74 16                	je     802ff3 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802fdd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fe0:	8a 00                	mov    (%eax),%al
  802fe2:	0f b6 d0             	movzbl %al,%edx
  802fe5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fe8:	8a 00                	mov    (%eax),%al
  802fea:	0f b6 c0             	movzbl %al,%eax
  802fed:	29 c2                	sub    %eax,%edx
  802fef:	89 d0                	mov    %edx,%eax
  802ff1:	eb 18                	jmp    80300b <memcmp+0x50>
		s1++, s2++;
  802ff3:	ff 45 fc             	incl   -0x4(%ebp)
  802ff6:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802ff9:	8b 45 10             	mov    0x10(%ebp),%eax
  802ffc:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fff:	89 55 10             	mov    %edx,0x10(%ebp)
  803002:	85 c0                	test   %eax,%eax
  803004:	75 c9                	jne    802fcf <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  803006:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80300b:	c9                   	leave  
  80300c:	c3                   	ret    

0080300d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80300d:	55                   	push   %ebp
  80300e:	89 e5                	mov    %esp,%ebp
  803010:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  803013:	8b 55 08             	mov    0x8(%ebp),%edx
  803016:	8b 45 10             	mov    0x10(%ebp),%eax
  803019:	01 d0                	add    %edx,%eax
  80301b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80301e:	eb 15                	jmp    803035 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  803020:	8b 45 08             	mov    0x8(%ebp),%eax
  803023:	8a 00                	mov    (%eax),%al
  803025:	0f b6 d0             	movzbl %al,%edx
  803028:	8b 45 0c             	mov    0xc(%ebp),%eax
  80302b:	0f b6 c0             	movzbl %al,%eax
  80302e:	39 c2                	cmp    %eax,%edx
  803030:	74 0d                	je     80303f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  803032:	ff 45 08             	incl   0x8(%ebp)
  803035:	8b 45 08             	mov    0x8(%ebp),%eax
  803038:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80303b:	72 e3                	jb     803020 <memfind+0x13>
  80303d:	eb 01                	jmp    803040 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80303f:	90                   	nop
	return (void *) s;
  803040:	8b 45 08             	mov    0x8(%ebp),%eax
}
  803043:	c9                   	leave  
  803044:	c3                   	ret    

00803045 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  803045:	55                   	push   %ebp
  803046:	89 e5                	mov    %esp,%ebp
  803048:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80304b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  803052:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  803059:	eb 03                	jmp    80305e <strtol+0x19>
		s++;
  80305b:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80305e:	8b 45 08             	mov    0x8(%ebp),%eax
  803061:	8a 00                	mov    (%eax),%al
  803063:	3c 20                	cmp    $0x20,%al
  803065:	74 f4                	je     80305b <strtol+0x16>
  803067:	8b 45 08             	mov    0x8(%ebp),%eax
  80306a:	8a 00                	mov    (%eax),%al
  80306c:	3c 09                	cmp    $0x9,%al
  80306e:	74 eb                	je     80305b <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  803070:	8b 45 08             	mov    0x8(%ebp),%eax
  803073:	8a 00                	mov    (%eax),%al
  803075:	3c 2b                	cmp    $0x2b,%al
  803077:	75 05                	jne    80307e <strtol+0x39>
		s++;
  803079:	ff 45 08             	incl   0x8(%ebp)
  80307c:	eb 13                	jmp    803091 <strtol+0x4c>
	else if (*s == '-')
  80307e:	8b 45 08             	mov    0x8(%ebp),%eax
  803081:	8a 00                	mov    (%eax),%al
  803083:	3c 2d                	cmp    $0x2d,%al
  803085:	75 0a                	jne    803091 <strtol+0x4c>
		s++, neg = 1;
  803087:	ff 45 08             	incl   0x8(%ebp)
  80308a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  803091:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803095:	74 06                	je     80309d <strtol+0x58>
  803097:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80309b:	75 20                	jne    8030bd <strtol+0x78>
  80309d:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a0:	8a 00                	mov    (%eax),%al
  8030a2:	3c 30                	cmp    $0x30,%al
  8030a4:	75 17                	jne    8030bd <strtol+0x78>
  8030a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a9:	40                   	inc    %eax
  8030aa:	8a 00                	mov    (%eax),%al
  8030ac:	3c 78                	cmp    $0x78,%al
  8030ae:	75 0d                	jne    8030bd <strtol+0x78>
		s += 2, base = 16;
  8030b0:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8030b4:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8030bb:	eb 28                	jmp    8030e5 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8030bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030c1:	75 15                	jne    8030d8 <strtol+0x93>
  8030c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c6:	8a 00                	mov    (%eax),%al
  8030c8:	3c 30                	cmp    $0x30,%al
  8030ca:	75 0c                	jne    8030d8 <strtol+0x93>
		s++, base = 8;
  8030cc:	ff 45 08             	incl   0x8(%ebp)
  8030cf:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8030d6:	eb 0d                	jmp    8030e5 <strtol+0xa0>
	else if (base == 0)
  8030d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030dc:	75 07                	jne    8030e5 <strtol+0xa0>
		base = 10;
  8030de:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8030e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e8:	8a 00                	mov    (%eax),%al
  8030ea:	3c 2f                	cmp    $0x2f,%al
  8030ec:	7e 19                	jle    803107 <strtol+0xc2>
  8030ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f1:	8a 00                	mov    (%eax),%al
  8030f3:	3c 39                	cmp    $0x39,%al
  8030f5:	7f 10                	jg     803107 <strtol+0xc2>
			dig = *s - '0';
  8030f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8030fa:	8a 00                	mov    (%eax),%al
  8030fc:	0f be c0             	movsbl %al,%eax
  8030ff:	83 e8 30             	sub    $0x30,%eax
  803102:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803105:	eb 42                	jmp    803149 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  803107:	8b 45 08             	mov    0x8(%ebp),%eax
  80310a:	8a 00                	mov    (%eax),%al
  80310c:	3c 60                	cmp    $0x60,%al
  80310e:	7e 19                	jle    803129 <strtol+0xe4>
  803110:	8b 45 08             	mov    0x8(%ebp),%eax
  803113:	8a 00                	mov    (%eax),%al
  803115:	3c 7a                	cmp    $0x7a,%al
  803117:	7f 10                	jg     803129 <strtol+0xe4>
			dig = *s - 'a' + 10;
  803119:	8b 45 08             	mov    0x8(%ebp),%eax
  80311c:	8a 00                	mov    (%eax),%al
  80311e:	0f be c0             	movsbl %al,%eax
  803121:	83 e8 57             	sub    $0x57,%eax
  803124:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803127:	eb 20                	jmp    803149 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  803129:	8b 45 08             	mov    0x8(%ebp),%eax
  80312c:	8a 00                	mov    (%eax),%al
  80312e:	3c 40                	cmp    $0x40,%al
  803130:	7e 39                	jle    80316b <strtol+0x126>
  803132:	8b 45 08             	mov    0x8(%ebp),%eax
  803135:	8a 00                	mov    (%eax),%al
  803137:	3c 5a                	cmp    $0x5a,%al
  803139:	7f 30                	jg     80316b <strtol+0x126>
			dig = *s - 'A' + 10;
  80313b:	8b 45 08             	mov    0x8(%ebp),%eax
  80313e:	8a 00                	mov    (%eax),%al
  803140:	0f be c0             	movsbl %al,%eax
  803143:	83 e8 37             	sub    $0x37,%eax
  803146:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  803149:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80314c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80314f:	7d 19                	jge    80316a <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  803151:	ff 45 08             	incl   0x8(%ebp)
  803154:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803157:	0f af 45 10          	imul   0x10(%ebp),%eax
  80315b:	89 c2                	mov    %eax,%edx
  80315d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803160:	01 d0                	add    %edx,%eax
  803162:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  803165:	e9 7b ff ff ff       	jmp    8030e5 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80316a:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80316b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80316f:	74 08                	je     803179 <strtol+0x134>
		*endptr = (char *) s;
  803171:	8b 45 0c             	mov    0xc(%ebp),%eax
  803174:	8b 55 08             	mov    0x8(%ebp),%edx
  803177:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  803179:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80317d:	74 07                	je     803186 <strtol+0x141>
  80317f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803182:	f7 d8                	neg    %eax
  803184:	eb 03                	jmp    803189 <strtol+0x144>
  803186:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803189:	c9                   	leave  
  80318a:	c3                   	ret    

0080318b <ltostr>:

void
ltostr(long value, char *str)
{
  80318b:	55                   	push   %ebp
  80318c:	89 e5                	mov    %esp,%ebp
  80318e:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  803191:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  803198:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80319f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031a3:	79 13                	jns    8031b8 <ltostr+0x2d>
	{
		neg = 1;
  8031a5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8031ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031af:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8031b2:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8031b5:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8031b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8031bb:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8031c0:	99                   	cltd   
  8031c1:	f7 f9                	idiv   %ecx
  8031c3:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8031c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8031c9:	8d 50 01             	lea    0x1(%eax),%edx
  8031cc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8031cf:	89 c2                	mov    %eax,%edx
  8031d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031d4:	01 d0                	add    %edx,%eax
  8031d6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8031d9:	83 c2 30             	add    $0x30,%edx
  8031dc:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8031de:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8031e1:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8031e6:	f7 e9                	imul   %ecx
  8031e8:	c1 fa 02             	sar    $0x2,%edx
  8031eb:	89 c8                	mov    %ecx,%eax
  8031ed:	c1 f8 1f             	sar    $0x1f,%eax
  8031f0:	29 c2                	sub    %eax,%edx
  8031f2:	89 d0                	mov    %edx,%eax
  8031f4:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8031f7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031fb:	75 bb                	jne    8031b8 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8031fd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  803204:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803207:	48                   	dec    %eax
  803208:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80320b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80320f:	74 3d                	je     80324e <ltostr+0xc3>
		start = 1 ;
  803211:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  803218:	eb 34                	jmp    80324e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80321a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80321d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803220:	01 d0                	add    %edx,%eax
  803222:	8a 00                	mov    (%eax),%al
  803224:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  803227:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80322a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80322d:	01 c2                	add    %eax,%edx
  80322f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  803232:	8b 45 0c             	mov    0xc(%ebp),%eax
  803235:	01 c8                	add    %ecx,%eax
  803237:	8a 00                	mov    (%eax),%al
  803239:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80323b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80323e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803241:	01 c2                	add    %eax,%edx
  803243:	8a 45 eb             	mov    -0x15(%ebp),%al
  803246:	88 02                	mov    %al,(%edx)
		start++ ;
  803248:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80324b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80324e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803251:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803254:	7c c4                	jl     80321a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  803256:	8b 55 f8             	mov    -0x8(%ebp),%edx
  803259:	8b 45 0c             	mov    0xc(%ebp),%eax
  80325c:	01 d0                	add    %edx,%eax
  80325e:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  803261:	90                   	nop
  803262:	c9                   	leave  
  803263:	c3                   	ret    

00803264 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  803264:	55                   	push   %ebp
  803265:	89 e5                	mov    %esp,%ebp
  803267:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80326a:	ff 75 08             	pushl  0x8(%ebp)
  80326d:	e8 c4 f9 ff ff       	call   802c36 <strlen>
  803272:	83 c4 04             	add    $0x4,%esp
  803275:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  803278:	ff 75 0c             	pushl  0xc(%ebp)
  80327b:	e8 b6 f9 ff ff       	call   802c36 <strlen>
  803280:	83 c4 04             	add    $0x4,%esp
  803283:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  803286:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80328d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803294:	eb 17                	jmp    8032ad <strcconcat+0x49>
		final[s] = str1[s] ;
  803296:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803299:	8b 45 10             	mov    0x10(%ebp),%eax
  80329c:	01 c2                	add    %eax,%edx
  80329e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8032a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8032a4:	01 c8                	add    %ecx,%eax
  8032a6:	8a 00                	mov    (%eax),%al
  8032a8:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8032aa:	ff 45 fc             	incl   -0x4(%ebp)
  8032ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032b0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032b3:	7c e1                	jl     803296 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8032b5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8032bc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8032c3:	eb 1f                	jmp    8032e4 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8032c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032c8:	8d 50 01             	lea    0x1(%eax),%edx
  8032cb:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8032ce:	89 c2                	mov    %eax,%edx
  8032d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8032d3:	01 c2                	add    %eax,%edx
  8032d5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8032d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032db:	01 c8                	add    %ecx,%eax
  8032dd:	8a 00                	mov    (%eax),%al
  8032df:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8032e1:	ff 45 f8             	incl   -0x8(%ebp)
  8032e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8032e7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8032ea:	7c d9                	jl     8032c5 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8032ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8032ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8032f2:	01 d0                	add    %edx,%eax
  8032f4:	c6 00 00             	movb   $0x0,(%eax)
}
  8032f7:	90                   	nop
  8032f8:	c9                   	leave  
  8032f9:	c3                   	ret    

008032fa <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8032fa:	55                   	push   %ebp
  8032fb:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8032fd:	8b 45 14             	mov    0x14(%ebp),%eax
  803300:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803306:	8b 45 14             	mov    0x14(%ebp),%eax
  803309:	8b 00                	mov    (%eax),%eax
  80330b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803312:	8b 45 10             	mov    0x10(%ebp),%eax
  803315:	01 d0                	add    %edx,%eax
  803317:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80331d:	eb 0c                	jmp    80332b <strsplit+0x31>
			*string++ = 0;
  80331f:	8b 45 08             	mov    0x8(%ebp),%eax
  803322:	8d 50 01             	lea    0x1(%eax),%edx
  803325:	89 55 08             	mov    %edx,0x8(%ebp)
  803328:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80332b:	8b 45 08             	mov    0x8(%ebp),%eax
  80332e:	8a 00                	mov    (%eax),%al
  803330:	84 c0                	test   %al,%al
  803332:	74 18                	je     80334c <strsplit+0x52>
  803334:	8b 45 08             	mov    0x8(%ebp),%eax
  803337:	8a 00                	mov    (%eax),%al
  803339:	0f be c0             	movsbl %al,%eax
  80333c:	50                   	push   %eax
  80333d:	ff 75 0c             	pushl  0xc(%ebp)
  803340:	e8 83 fa ff ff       	call   802dc8 <strchr>
  803345:	83 c4 08             	add    $0x8,%esp
  803348:	85 c0                	test   %eax,%eax
  80334a:	75 d3                	jne    80331f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80334c:	8b 45 08             	mov    0x8(%ebp),%eax
  80334f:	8a 00                	mov    (%eax),%al
  803351:	84 c0                	test   %al,%al
  803353:	74 5a                	je     8033af <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803355:	8b 45 14             	mov    0x14(%ebp),%eax
  803358:	8b 00                	mov    (%eax),%eax
  80335a:	83 f8 0f             	cmp    $0xf,%eax
  80335d:	75 07                	jne    803366 <strsplit+0x6c>
		{
			return 0;
  80335f:	b8 00 00 00 00       	mov    $0x0,%eax
  803364:	eb 66                	jmp    8033cc <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  803366:	8b 45 14             	mov    0x14(%ebp),%eax
  803369:	8b 00                	mov    (%eax),%eax
  80336b:	8d 48 01             	lea    0x1(%eax),%ecx
  80336e:	8b 55 14             	mov    0x14(%ebp),%edx
  803371:	89 0a                	mov    %ecx,(%edx)
  803373:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80337a:	8b 45 10             	mov    0x10(%ebp),%eax
  80337d:	01 c2                	add    %eax,%edx
  80337f:	8b 45 08             	mov    0x8(%ebp),%eax
  803382:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  803384:	eb 03                	jmp    803389 <strsplit+0x8f>
			string++;
  803386:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  803389:	8b 45 08             	mov    0x8(%ebp),%eax
  80338c:	8a 00                	mov    (%eax),%al
  80338e:	84 c0                	test   %al,%al
  803390:	74 8b                	je     80331d <strsplit+0x23>
  803392:	8b 45 08             	mov    0x8(%ebp),%eax
  803395:	8a 00                	mov    (%eax),%al
  803397:	0f be c0             	movsbl %al,%eax
  80339a:	50                   	push   %eax
  80339b:	ff 75 0c             	pushl  0xc(%ebp)
  80339e:	e8 25 fa ff ff       	call   802dc8 <strchr>
  8033a3:	83 c4 08             	add    $0x8,%esp
  8033a6:	85 c0                	test   %eax,%eax
  8033a8:	74 dc                	je     803386 <strsplit+0x8c>
			string++;
	}
  8033aa:	e9 6e ff ff ff       	jmp    80331d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8033af:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8033b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8033b3:	8b 00                	mov    (%eax),%eax
  8033b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8033bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8033bf:	01 d0                	add    %edx,%eax
  8033c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8033c7:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8033cc:	c9                   	leave  
  8033cd:	c3                   	ret    

008033ce <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8033ce:	55                   	push   %ebp
  8033cf:	89 e5                	mov    %esp,%ebp
  8033d1:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8033d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8033d7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8033da:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8033e1:	eb 4a                	jmp    80342d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8033e3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8033e9:	01 c2                	add    %eax,%edx
  8033eb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8033ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033f1:	01 c8                	add    %ecx,%eax
  8033f3:	8a 00                	mov    (%eax),%al
  8033f5:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8033f7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033fd:	01 d0                	add    %edx,%eax
  8033ff:	8a 00                	mov    (%eax),%al
  803401:	3c 40                	cmp    $0x40,%al
  803403:	7e 25                	jle    80342a <str2lower+0x5c>
  803405:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803408:	8b 45 0c             	mov    0xc(%ebp),%eax
  80340b:	01 d0                	add    %edx,%eax
  80340d:	8a 00                	mov    (%eax),%al
  80340f:	3c 5a                	cmp    $0x5a,%al
  803411:	7f 17                	jg     80342a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803413:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803416:	8b 45 08             	mov    0x8(%ebp),%eax
  803419:	01 d0                	add    %edx,%eax
  80341b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80341e:	8b 55 08             	mov    0x8(%ebp),%edx
  803421:	01 ca                	add    %ecx,%edx
  803423:	8a 12                	mov    (%edx),%dl
  803425:	83 c2 20             	add    $0x20,%edx
  803428:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80342a:	ff 45 fc             	incl   -0x4(%ebp)
  80342d:	ff 75 0c             	pushl  0xc(%ebp)
  803430:	e8 01 f8 ff ff       	call   802c36 <strlen>
  803435:	83 c4 04             	add    $0x4,%esp
  803438:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80343b:	7f a6                	jg     8033e3 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80343d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803440:	c9                   	leave  
  803441:	c3                   	ret    

00803442 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803442:	55                   	push   %ebp
  803443:	89 e5                	mov    %esp,%ebp
  803445:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  803448:	a1 10 70 80 00       	mov    0x807010,%eax
  80344d:	85 c0                	test   %eax,%eax
  80344f:	74 2d                	je     80347e <uheap_init+0x3c>
	{
		buddy_init();
  803451:	e8 38 0d 00 00       	call   80418e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803456:	e8 e2 0b 00 00       	call   80403d <sys_get_uheap_strategy>
  80345b:	a3 bc 72 ac 00       	mov    %eax,0xac72bc
		uheapPageAllocStart = USER_HEAP_START;
  803460:	c7 05 a0 73 b4 00 00 	movl   $0x80000000,0xb473a0
  803467:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80346a:	c7 05 d8 72 b4 00 00 	movl   $0x80000000,0xb472d8
  803471:	00 00 80 
		__firstTimeFlag = 0;
  803474:	c7 05 10 70 80 00 00 	movl   $0x0,0x807010
  80347b:	00 00 00 
	}
}
  80347e:	90                   	nop
  80347f:	c9                   	leave  
  803480:	c3                   	ret    

00803481 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  803481:	55                   	push   %ebp
  803482:	89 e5                	mov    %esp,%ebp
  803484:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  803487:	8b 45 08             	mov    0x8(%ebp),%eax
  80348a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80348d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803490:	05 00 00 00 80       	add    $0x80000000,%eax
  803495:	c1 e8 0c             	shr    $0xc,%eax
  803498:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80349b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80349e:	c9                   	leave  
  80349f:	c3                   	ret    

008034a0 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8034a0:	55                   	push   %ebp
  8034a1:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8034a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8034a6:	05 00 00 08 00       	add    $0x80000,%eax
  8034ab:	c1 e0 0c             	shl    $0xc,%eax
}
  8034ae:	5d                   	pop    %ebp
  8034af:	c3                   	ret    

008034b0 <uremgap>:

void uremgap(uint32 curgap)
{
  8034b0:	55                   	push   %ebp
  8034b1:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8034b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8034b6:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  8034bd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034c2:	74 1d                	je     8034e1 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8034c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8034c7:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  8034ce:	8b 55 08             	mov    0x8(%ebp),%edx
  8034d1:	8b 14 95 a0 72 a4 00 	mov    0xa472a0(,%edx,4),%edx
  8034d8:	89 14 85 a0 72 a4 00 	mov    %edx,0xa472a0(,%eax,4)
  8034df:	eb 0f                	jmp    8034f0 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  8034e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8034e4:	8b 04 85 a0 72 a4 00 	mov    0xa472a0(,%eax,4),%eax
  8034eb:	a3 0c 70 80 00       	mov    %eax,0x80700c

    if (uprev[curgap] != UMAXXING)
  8034f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f3:	8b 04 85 a0 72 a4 00 	mov    0xa472a0(,%eax,4),%eax
  8034fa:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8034ff:	74 1d                	je     80351e <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  803501:	8b 45 08             	mov    0x8(%ebp),%eax
  803504:	8b 04 85 a0 72 a4 00 	mov    0xa472a0(,%eax,4),%eax
  80350b:	8b 55 08             	mov    0x8(%ebp),%edx
  80350e:	8b 14 95 80 72 9c 00 	mov    0x9c7280(,%edx,4),%edx
  803515:	89 14 85 80 72 9c 00 	mov    %edx,0x9c7280(,%eax,4)
  80351c:	eb 0f                	jmp    80352d <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80351e:	8b 45 08             	mov    0x8(%ebp),%eax
  803521:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  803528:	a3 08 70 80 00       	mov    %eax,0x807008

    unext[curgap] = UMAXXING;
  80352d:	8b 45 08             	mov    0x8(%ebp),%eax
  803530:	c7 04 85 80 72 9c 00 	movl   $0xa0000000,0x9c7280(,%eax,4)
  803537:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80353b:	8b 45 08             	mov    0x8(%ebp),%eax
  80353e:	c7 04 85 a0 72 a4 00 	movl   $0xa0000000,0xa472a0(,%eax,4)
  803545:	00 00 00 a0 
}
  803549:	90                   	nop
  80354a:	5d                   	pop    %ebp
  80354b:	c3                   	ret    

0080354c <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  80354c:	55                   	push   %ebp
  80354d:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80354f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803552:	8b 55 08             	mov    0x8(%ebp),%edx
  803555:	89 14 85 a0 72 a4 00 	mov    %edx,0xa472a0(,%eax,4)

    if (idxafter == UMAXXING)
  80355c:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  803563:	75 1a                	jne    80357f <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  803565:	8b 15 08 70 80 00    	mov    0x807008,%edx
  80356b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80356e:	89 14 85 80 72 9c 00 	mov    %edx,0x9c7280(,%eax,4)
        UFirstGap = curgap;
  803575:	8b 45 0c             	mov    0xc(%ebp),%eax
  803578:	a3 08 70 80 00       	mov    %eax,0x807008
  80357d:	eb 21                	jmp    8035a0 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80357f:	8b 45 08             	mov    0x8(%ebp),%eax
  803582:	8b 14 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%edx
  803589:	8b 45 0c             	mov    0xc(%ebp),%eax
  80358c:	89 14 85 80 72 9c 00 	mov    %edx,0x9c7280(,%eax,4)
        unext[idxafter] = curgap;
  803593:	8b 45 08             	mov    0x8(%ebp),%eax
  803596:	8b 55 0c             	mov    0xc(%ebp),%edx
  803599:	89 14 85 80 72 9c 00 	mov    %edx,0x9c7280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8035a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035a3:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  8035aa:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8035af:	74 16                	je     8035c7 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8035b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035b4:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  8035bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035be:	89 14 85 a0 72 a4 00 	mov    %edx,0xa472a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8035c5:	eb 08                	jmp    8035cf <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  8035c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035ca:	a3 0c 70 80 00       	mov    %eax,0x80700c
}
  8035cf:	90                   	nop
  8035d0:	5d                   	pop    %ebp
  8035d1:	c3                   	ret    

008035d2 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8035d2:	55                   	push   %ebp
  8035d3:	89 e5                	mov    %esp,%ebp
  8035d5:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  8035d8:	83 ec 0c             	sub    $0xc,%esp
  8035db:	68 00 10 00 00       	push   $0x1000
  8035e0:	e8 6a 00 00 00       	call   80364f <malloc>
  8035e5:	83 c4 10             	add    $0x10,%esp
  8035e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8035eb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035ef:	75 07                	jne    8035f8 <create_buddy_space+0x26>
  8035f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8035f6:	eb 22                	jmp    80361a <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8035f8:	83 ec 0c             	sub    $0xc,%esp
  8035fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8035fe:	e8 7e fe ff ff       	call   803481 <ugetindex>
  803603:	83 c4 10             	add    $0x10,%esp
  803606:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803609:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80360c:	c7 04 85 c0 72 ac 00 	movl   $0x1,0xac72c0(,%eax,4)
  803613:	01 00 00 00 
	return va;
  803617:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80361a:	c9                   	leave  
  80361b:	c3                   	ret    

0080361c <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80361c:	55                   	push   %ebp
  80361d:	89 e5                	mov    %esp,%ebp
  80361f:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  803622:	ff 75 08             	pushl  0x8(%ebp)
  803625:	e8 57 fe ff ff       	call   803481 <ugetindex>
  80362a:	83 c4 04             	add    $0x4,%esp
  80362d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  803630:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803633:	c7 04 85 c0 72 ac 00 	movl   $0x0,0xac72c0(,%eax,4)
  80363a:	00 00 00 00 
	free(va);
  80363e:	83 ec 0c             	sub    $0xc,%esp
  803641:	ff 75 08             	pushl  0x8(%ebp)
  803644:	e8 4c 02 00 00       	call   803895 <free>
  803649:	83 c4 10             	add    $0x10,%esp
}
  80364c:	90                   	nop
  80364d:	c9                   	leave  
  80364e:	c3                   	ret    

0080364f <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80364f:	55                   	push   %ebp
  803650:	89 e5                	mov    %esp,%ebp
  803652:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803655:	e8 e8 fd ff ff       	call   803442 <uheap_init>
	if (size == 0) return NULL ;
  80365a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80365e:	75 0a                	jne    80366a <malloc+0x1b>
  803660:	b8 00 00 00 00       	mov    $0x0,%eax
  803665:	e9 29 02 00 00       	jmp    803893 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80366a:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  803671:	77 13                	ja     803686 <malloc+0x37>
  803673:	83 ec 0c             	sub    $0xc,%esp
  803676:	ff 75 08             	pushl  0x8(%ebp)
  803679:	e8 ca 0b 00 00       	call   804248 <alloc_block>
  80367e:	83 c4 10             	add    $0x10,%esp
  803681:	e9 0d 02 00 00       	jmp    803893 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803686:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80368d:	76 0a                	jbe    803699 <malloc+0x4a>
  80368f:	b8 00 00 00 00       	mov    $0x0,%eax
  803694:	e9 fa 01 00 00       	jmp    803893 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803699:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8036a0:	8b 55 08             	mov    0x8(%ebp),%edx
  8036a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8036a6:	01 d0                	add    %edx,%eax
  8036a8:	48                   	dec    %eax
  8036a9:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8036ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036af:	ba 00 00 00 00       	mov    $0x0,%edx
  8036b4:	f7 75 ec             	divl   -0x14(%ebp)
  8036b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036ba:	29 d0                	sub    %edx,%eax
  8036bc:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8036bf:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8036c6:	a1 08 70 80 00       	mov    0x807008,%eax
  8036cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8036ce:	eb 4b                	jmp    80371b <malloc+0xcc>
	{
		if(usz[cur] == size){
  8036d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036d3:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  8036da:	3b 45 08             	cmp    0x8(%ebp),%eax
  8036dd:	75 08                	jne    8036e7 <malloc+0x98>
			mx = cur;
  8036df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8036e5:	eb 3d                	jmp    803724 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8036e7:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8036ee:	74 18                	je     803708 <malloc+0xb9>
  8036f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036f3:	8b 14 85 60 72 94 00 	mov    0x947260(,%eax,4),%edx
  8036fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036fd:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  803704:	39 c2                	cmp    %eax,%edx
  803706:	73 06                	jae    80370e <malloc+0xbf>
  803708:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80370b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80370e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803711:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  803718:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80371b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803722:	75 ac                	jne    8036d0 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803724:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80372b:	0f 84 a3 00 00 00    	je     8037d4 <malloc+0x185>
  803731:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803734:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  80373b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80373e:	0f 86 90 00 00 00    	jbe    8037d4 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  803744:	83 ec 0c             	sub    $0xc,%esp
  803747:	ff 75 f0             	pushl  -0x10(%ebp)
  80374a:	e8 51 fd ff ff       	call   8034a0 <ugetaddr>
  80374f:	83 c4 10             	add    $0x10,%esp
  803752:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803755:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803758:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  80375f:	2b 45 08             	sub    0x8(%ebp),%eax
  803762:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803765:	8b 45 08             	mov    0x8(%ebp),%eax
  803768:	c1 e8 0c             	shr    $0xc,%eax
  80376b:	89 c2                	mov    %eax,%edx
  80376d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803770:	01 d0                	add    %edx,%eax
  803772:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803775:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803778:	8b 04 85 a0 72 a4 00 	mov    0xa472a0(,%eax,4),%eax
  80377f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  803782:	83 ec 0c             	sub    $0xc,%esp
  803785:	ff 75 f0             	pushl  -0x10(%ebp)
  803788:	e8 23 fd ff ff       	call   8034b0 <uremgap>
  80378d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803790:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803793:	8b 55 08             	mov    0x8(%ebp),%edx
  803796:	89 14 85 60 72 94 00 	mov    %edx,0x947260(,%eax,4)
		usz[newadd] = newsz;
  80379d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8037a0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8037a3:	89 14 85 60 72 94 00 	mov    %edx,0x947260(,%eax,4)
		uaddgap(prv, newadd);
  8037aa:	83 ec 08             	sub    $0x8,%esp
  8037ad:	ff 75 dc             	pushl  -0x24(%ebp)
  8037b0:	ff 75 d8             	pushl  -0x28(%ebp)
  8037b3:	e8 94 fd ff ff       	call   80354c <uaddgap>
  8037b8:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8037bb:	83 ec 08             	sub    $0x8,%esp
  8037be:	ff 75 08             	pushl  0x8(%ebp)
  8037c1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8037c4:	e8 a9 09 00 00       	call   804172 <sys_allocate_user_mem>
  8037c9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8037cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8037cf:	e9 bf 00 00 00       	jmp    803893 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8037d4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8037db:	74 51                	je     80382e <malloc+0x1df>
  8037dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037e0:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  8037e7:	3b 45 08             	cmp    0x8(%ebp),%eax
  8037ea:	75 42                	jne    80382e <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8037ec:	83 ec 0c             	sub    $0xc,%esp
  8037ef:	ff 75 f0             	pushl  -0x10(%ebp)
  8037f2:	e8 a9 fc ff ff       	call   8034a0 <ugetaddr>
  8037f7:	83 c4 10             	add    $0x10,%esp
  8037fa:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8037fd:	83 ec 0c             	sub    $0xc,%esp
  803800:	ff 75 f0             	pushl  -0x10(%ebp)
  803803:	e8 a8 fc ff ff       	call   8034b0 <uremgap>
  803808:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80380b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80380e:	8b 55 08             	mov    0x8(%ebp),%edx
  803811:	89 14 85 60 72 94 00 	mov    %edx,0x947260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803818:	83 ec 08             	sub    $0x8,%esp
  80381b:	ff 75 08             	pushl  0x8(%ebp)
  80381e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803821:	e8 4c 09 00 00       	call   804172 <sys_allocate_user_mem>
  803826:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803829:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80382c:	eb 65                	jmp    803893 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80382e:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  803833:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803838:	29 c2                	sub    %eax,%edx
  80383a:	89 d0                	mov    %edx,%eax
  80383c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80383f:	73 07                	jae    803848 <malloc+0x1f9>
  803841:	b8 00 00 00 00       	mov    $0x0,%eax
  803846:	eb 4b                	jmp    803893 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  803848:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  80384d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  803850:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803853:	83 ec 0c             	sub    $0xc,%esp
  803856:	50                   	push   %eax
  803857:	e8 25 fc ff ff       	call   803481 <ugetindex>
  80385c:	83 c4 10             	add    $0x10,%esp
  80385f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803862:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803865:	8b 55 08             	mov    0x8(%ebp),%edx
  803868:	89 14 85 60 72 94 00 	mov    %edx,0x947260(,%eax,4)
		uheapPageAllocBreak += size;
  80386f:	8b 15 d8 72 b4 00    	mov    0xb472d8,%edx
  803875:	8b 45 08             	mov    0x8(%ebp),%eax
  803878:	01 d0                	add    %edx,%eax
  80387a:	a3 d8 72 b4 00       	mov    %eax,0xb472d8
		sys_allocate_user_mem(ret, size);
  80387f:	83 ec 08             	sub    $0x8,%esp
  803882:	ff 75 08             	pushl  0x8(%ebp)
  803885:	ff 75 d0             	pushl  -0x30(%ebp)
  803888:	e8 e5 08 00 00       	call   804172 <sys_allocate_user_mem>
  80388d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803890:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803893:	c9                   	leave  
  803894:	c3                   	ret    

00803895 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803895:	55                   	push   %ebp
  803896:	89 e5                	mov    %esp,%ebp
  803898:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80389b:	8b 45 08             	mov    0x8(%ebp),%eax
  80389e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8038a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038a4:	85 c0                	test   %eax,%eax
  8038a6:	0f 89 fd 01 00 00    	jns    803aa9 <free+0x214>
  8038ac:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  8038b1:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8038b4:	0f 83 ef 01 00 00    	jae    803aa9 <free+0x214>
  8038ba:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8038be:	0f 84 e5 01 00 00    	je     803aa9 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8038c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038c7:	50                   	push   %eax
  8038c8:	e8 b4 fb ff ff       	call   803481 <ugetindex>
  8038cd:	83 c4 04             	add    $0x4,%esp
  8038d0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8038d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8038d6:	8b 04 85 c0 72 ac 00 	mov    0xac72c0(,%eax,4),%eax
  8038dd:	85 c0                	test   %eax,%eax
  8038df:	74 13                	je     8038f4 <free+0x5f>
		free_block(virtual_address);
  8038e1:	83 ec 0c             	sub    $0xc,%esp
  8038e4:	ff 75 08             	pushl  0x8(%ebp)
  8038e7:	e8 12 0e 00 00       	call   8046fe <free_block>
  8038ec:	83 c4 10             	add    $0x10,%esp
		return;
  8038ef:	e9 b9 01 00 00       	jmp    803aad <free+0x218>
	}
	uint32 size = usz[index];
  8038f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8038f7:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  8038fe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803901:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803904:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803907:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80390e:	a1 08 70 80 00       	mov    0x807008,%eax
  803913:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803916:	eb 1b                	jmp    803933 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803918:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80391b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80391e:	73 1e                	jae    80393e <free+0xa9>
  803920:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803923:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803926:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803929:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  803930:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803933:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80393a:	75 dc                	jne    803918 <free+0x83>
  80393c:	eb 01                	jmp    80393f <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80393e:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80393f:	83 ec 08             	sub    $0x8,%esp
  803942:	ff 75 e0             	pushl  -0x20(%ebp)
  803945:	ff 75 f0             	pushl  -0x10(%ebp)
  803948:	e8 ff fb ff ff       	call   80354c <uaddgap>
  80394d:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  803950:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803953:	8b 04 85 80 72 9c 00 	mov    0x9c7280(,%eax,4),%eax
  80395a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80395d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803960:	8b 04 85 a0 72 a4 00 	mov    0xa472a0(,%eax,4),%eax
  803967:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80396a:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803971:	74 55                	je     8039c8 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803973:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803976:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  80397d:	c1 e8 0c             	shr    $0xc,%eax
  803980:	89 c2                	mov    %eax,%edx
  803982:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803985:	01 d0                	add    %edx,%eax
  803987:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80398a:	75 3c                	jne    8039c8 <free+0x133>
			usz[cur] += usz[nxt];
  80398c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80398f:	8b 14 85 60 72 94 00 	mov    0x947260(,%eax,4),%edx
  803996:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803999:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  8039a0:	01 c2                	add    %eax,%edx
  8039a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039a5:	89 14 85 60 72 94 00 	mov    %edx,0x947260(,%eax,4)
			usz[nxt] = 0;
  8039ac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8039af:	c7 04 85 60 72 94 00 	movl   $0x0,0x947260(,%eax,4)
  8039b6:	00 00 00 00 
			uremgap(nxt);
  8039ba:	83 ec 0c             	sub    $0xc,%esp
  8039bd:	ff 75 dc             	pushl  -0x24(%ebp)
  8039c0:	e8 eb fa ff ff       	call   8034b0 <uremgap>
  8039c5:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8039c8:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8039cf:	74 5b                	je     803a2c <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8039d1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8039d4:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  8039db:	c1 e8 0c             	shr    $0xc,%eax
  8039de:	89 c2                	mov    %eax,%edx
  8039e0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8039e3:	01 d0                	add    %edx,%eax
  8039e5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8039e8:	75 42                	jne    803a2c <free+0x197>
			usz[prv] += usz[cur];
  8039ea:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8039ed:	8b 14 85 60 72 94 00 	mov    0x947260(,%eax,4),%edx
  8039f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039f7:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  8039fe:	01 c2                	add    %eax,%edx
  803a00:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a03:	89 14 85 60 72 94 00 	mov    %edx,0x947260(,%eax,4)
			usz[cur] = 0;
  803a0a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a0d:	c7 04 85 60 72 94 00 	movl   $0x0,0x947260(,%eax,4)
  803a14:	00 00 00 00 
			uremgap(cur);
  803a18:	83 ec 0c             	sub    $0xc,%esp
  803a1b:	ff 75 e0             	pushl  -0x20(%ebp)
  803a1e:	e8 8d fa ff ff       	call   8034b0 <uremgap>
  803a23:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803a26:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a29:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803a2c:	83 ec 08             	sub    $0x8,%esp
  803a2f:	ff 75 e4             	pushl  -0x1c(%ebp)
  803a32:	ff 75 ec             	pushl  -0x14(%ebp)
  803a35:	e8 1c 07 00 00       	call   804156 <sys_free_user_mem>
  803a3a:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803a3d:	eb 5c                	jmp    803a9b <free+0x206>
		uint32 tmp = ULastGap;
  803a3f:	a1 0c 70 80 00       	mov    0x80700c,%eax
  803a44:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803a47:	83 ec 0c             	sub    $0xc,%esp
  803a4a:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a4d:	e8 4e fa ff ff       	call   8034a0 <ugetaddr>
  803a52:	83 c4 10             	add    $0x10,%esp
  803a55:	89 c2                	mov    %eax,%edx
  803a57:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a5a:	8b 04 85 60 72 94 00 	mov    0x947260(,%eax,4),%eax
  803a61:	01 c2                	add    %eax,%edx
  803a63:	a1 d8 72 b4 00       	mov    0xb472d8,%eax
  803a68:	39 c2                	cmp    %eax,%edx
  803a6a:	75 40                	jne    803aac <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803a6c:	83 ec 0c             	sub    $0xc,%esp
  803a6f:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a72:	e8 29 fa ff ff       	call   8034a0 <ugetaddr>
  803a77:	83 c4 10             	add    $0x10,%esp
  803a7a:	a3 d8 72 b4 00       	mov    %eax,0xb472d8
		uremgap(tmp);
  803a7f:	83 ec 0c             	sub    $0xc,%esp
  803a82:	ff 75 d4             	pushl  -0x2c(%ebp)
  803a85:	e8 26 fa ff ff       	call   8034b0 <uremgap>
  803a8a:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803a8d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a90:	c7 04 85 60 72 94 00 	movl   $0x0,0x947260(,%eax,4)
  803a97:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803a9b:	a1 0c 70 80 00       	mov    0x80700c,%eax
  803aa0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803aa5:	75 98                	jne    803a3f <free+0x1aa>
  803aa7:	eb 04                	jmp    803aad <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803aa9:	90                   	nop
  803aaa:	eb 01                	jmp    803aad <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803aac:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803aad:	c9                   	leave  
  803aae:	c3                   	ret    

00803aaf <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803aaf:	55                   	push   %ebp
  803ab0:	89 e5                	mov    %esp,%ebp
  803ab2:	83 ec 38             	sub    $0x38,%esp
  803ab5:	8b 45 10             	mov    0x10(%ebp),%eax
  803ab8:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803abb:	e8 82 f9 ff ff       	call   803442 <uheap_init>
	if (size == 0) return NULL ;
  803ac0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803ac4:	75 0a                	jne    803ad0 <smalloc+0x21>
  803ac6:	b8 00 00 00 00       	mov    $0x0,%eax
  803acb:	e9 87 00 00 00       	jmp    803b57 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  803ad0:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803ad7:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ada:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803add:	01 d0                	add    %edx,%eax
  803adf:	48                   	dec    %eax
  803ae0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803ae3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ae6:	ba 00 00 00 00       	mov    $0x0,%edx
  803aeb:	f7 75 f4             	divl   -0xc(%ebp)
  803aee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803af1:	29 d0                	sub    %edx,%eax
  803af3:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803af6:	83 ec 0c             	sub    $0xc,%esp
  803af9:	ff 75 ec             	pushl  -0x14(%ebp)
  803afc:	e8 4e fb ff ff       	call   80364f <malloc>
  803b01:	83 c4 10             	add    $0x10,%esp
  803b04:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803b07:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803b0b:	75 07                	jne    803b14 <smalloc+0x65>
  803b0d:	b8 00 00 00 00       	mov    $0x0,%eax
  803b12:	eb 43                	jmp    803b57 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803b14:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803b18:	ff 75 e8             	pushl  -0x18(%ebp)
  803b1b:	50                   	push   %eax
  803b1c:	ff 75 0c             	pushl  0xc(%ebp)
  803b1f:	ff 75 08             	pushl  0x8(%ebp)
  803b22:	e8 eb 02 00 00       	call   803e12 <sys_create_shared_object>
  803b27:	83 c4 10             	add    $0x10,%esp
  803b2a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803b2d:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803b31:	74 0c                	je     803b3f <smalloc+0x90>
  803b33:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803b37:	74 06                	je     803b3f <smalloc+0x90>
  803b39:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803b3d:	75 15                	jne    803b54 <smalloc+0xa5>
		free(va);
  803b3f:	83 ec 0c             	sub    $0xc,%esp
  803b42:	ff 75 e8             	pushl  -0x18(%ebp)
  803b45:	e8 4b fd ff ff       	call   803895 <free>
  803b4a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803b4d:	b8 00 00 00 00       	mov    $0x0,%eax
  803b52:	eb 03                	jmp    803b57 <smalloc+0xa8>
	}
	return va;
  803b54:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803b57:	c9                   	leave  
  803b58:	c3                   	ret    

00803b59 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803b59:	55                   	push   %ebp
  803b5a:	89 e5                	mov    %esp,%ebp
  803b5c:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803b5f:	e8 de f8 ff ff       	call   803442 <uheap_init>
	//==============================================================
	int size = 0;
  803b64:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  803b6e:	83 ec 04             	sub    $0x4,%esp
  803b71:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803b74:	52                   	push   %edx
  803b75:	ff 75 0c             	pushl  0xc(%ebp)
  803b78:	50                   	push   %eax
  803b79:	e8 be 02 00 00       	call   803e3c <sys_get_share_info>
  803b7e:	83 c4 10             	add    $0x10,%esp
  803b81:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  803b84:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803b88:	75 07                	jne    803b91 <sget+0x38>
  803b8a:	b8 00 00 00 00       	mov    $0x0,%eax
  803b8f:	eb 6b                	jmp    803bfc <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  803b91:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803b98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803b9b:	89 c2                	mov    %eax,%edx
  803b9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ba0:	01 d0                	add    %edx,%eax
  803ba2:	48                   	dec    %eax
  803ba3:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803ba6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ba9:	ba 00 00 00 00       	mov    $0x0,%edx
  803bae:	f7 75 f0             	divl   -0x10(%ebp)
  803bb1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803bb4:	29 d0                	sub    %edx,%eax
  803bb6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803bb9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bbc:	83 ec 0c             	sub    $0xc,%esp
  803bbf:	50                   	push   %eax
  803bc0:	e8 8a fa ff ff       	call   80364f <malloc>
  803bc5:	83 c4 10             	add    $0x10,%esp
  803bc8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803bcb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803bcf:	75 07                	jne    803bd8 <sget+0x7f>
  803bd1:	b8 00 00 00 00       	mov    $0x0,%eax
  803bd6:	eb 24                	jmp    803bfc <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803bd8:	83 ec 08             	sub    $0x8,%esp
  803bdb:	ff 75 e8             	pushl  -0x18(%ebp)
  803bde:	ff 75 f4             	pushl  -0xc(%ebp)
  803be1:	e8 74 02 00 00       	call   803e5a <sys_get_shared_object>
  803be6:	83 c4 10             	add    $0x10,%esp
  803be9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803bec:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803bf0:	75 05                	jne    803bf7 <sget+0x9e>
  803bf2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803bf5:	eb 05                	jmp    803bfc <sget+0xa3>
	else return NULL;
  803bf7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803bfc:	c9                   	leave  
  803bfd:	c3                   	ret    

00803bfe <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803bfe:	55                   	push   %ebp
  803bff:	89 e5                	mov    %esp,%ebp
  803c01:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803c04:	83 ec 04             	sub    $0x4,%esp
  803c07:	68 48 5f 80 00       	push   $0x805f48
  803c0c:	68 0b 01 00 00       	push   $0x10b
  803c11:	68 6c 5f 80 00       	push   $0x805f6c
  803c16:	e8 74 e6 ff ff       	call   80228f <_panic>

00803c1b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803c1b:	55                   	push   %ebp
  803c1c:	89 e5                	mov    %esp,%ebp
  803c1e:	57                   	push   %edi
  803c1f:	56                   	push   %esi
  803c20:	53                   	push   %ebx
  803c21:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803c24:	8b 45 08             	mov    0x8(%ebp),%eax
  803c27:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c2a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803c2d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803c30:	8b 7d 18             	mov    0x18(%ebp),%edi
  803c33:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803c36:	cd 30                	int    $0x30
  803c38:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803c3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803c3e:	83 c4 10             	add    $0x10,%esp
  803c41:	5b                   	pop    %ebx
  803c42:	5e                   	pop    %esi
  803c43:	5f                   	pop    %edi
  803c44:	5d                   	pop    %ebp
  803c45:	c3                   	ret    

00803c46 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803c46:	55                   	push   %ebp
  803c47:	89 e5                	mov    %esp,%ebp
  803c49:	83 ec 04             	sub    $0x4,%esp
  803c4c:	8b 45 10             	mov    0x10(%ebp),%eax
  803c4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803c52:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c55:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803c59:	8b 45 08             	mov    0x8(%ebp),%eax
  803c5c:	6a 00                	push   $0x0
  803c5e:	51                   	push   %ecx
  803c5f:	52                   	push   %edx
  803c60:	ff 75 0c             	pushl  0xc(%ebp)
  803c63:	50                   	push   %eax
  803c64:	6a 00                	push   $0x0
  803c66:	e8 b0 ff ff ff       	call   803c1b <syscall>
  803c6b:	83 c4 18             	add    $0x18,%esp
}
  803c6e:	90                   	nop
  803c6f:	c9                   	leave  
  803c70:	c3                   	ret    

00803c71 <sys_cgetc>:

int
sys_cgetc(void)
{
  803c71:	55                   	push   %ebp
  803c72:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803c74:	6a 00                	push   $0x0
  803c76:	6a 00                	push   $0x0
  803c78:	6a 00                	push   $0x0
  803c7a:	6a 00                	push   $0x0
  803c7c:	6a 00                	push   $0x0
  803c7e:	6a 02                	push   $0x2
  803c80:	e8 96 ff ff ff       	call   803c1b <syscall>
  803c85:	83 c4 18             	add    $0x18,%esp
}
  803c88:	c9                   	leave  
  803c89:	c3                   	ret    

00803c8a <sys_lock_cons>:

void sys_lock_cons(void)
{
  803c8a:	55                   	push   %ebp
  803c8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803c8d:	6a 00                	push   $0x0
  803c8f:	6a 00                	push   $0x0
  803c91:	6a 00                	push   $0x0
  803c93:	6a 00                	push   $0x0
  803c95:	6a 00                	push   $0x0
  803c97:	6a 03                	push   $0x3
  803c99:	e8 7d ff ff ff       	call   803c1b <syscall>
  803c9e:	83 c4 18             	add    $0x18,%esp
}
  803ca1:	90                   	nop
  803ca2:	c9                   	leave  
  803ca3:	c3                   	ret    

00803ca4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803ca4:	55                   	push   %ebp
  803ca5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803ca7:	6a 00                	push   $0x0
  803ca9:	6a 00                	push   $0x0
  803cab:	6a 00                	push   $0x0
  803cad:	6a 00                	push   $0x0
  803caf:	6a 00                	push   $0x0
  803cb1:	6a 04                	push   $0x4
  803cb3:	e8 63 ff ff ff       	call   803c1b <syscall>
  803cb8:	83 c4 18             	add    $0x18,%esp
}
  803cbb:	90                   	nop
  803cbc:	c9                   	leave  
  803cbd:	c3                   	ret    

00803cbe <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803cbe:	55                   	push   %ebp
  803cbf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803cc1:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  803cc7:	6a 00                	push   $0x0
  803cc9:	6a 00                	push   $0x0
  803ccb:	6a 00                	push   $0x0
  803ccd:	52                   	push   %edx
  803cce:	50                   	push   %eax
  803ccf:	6a 08                	push   $0x8
  803cd1:	e8 45 ff ff ff       	call   803c1b <syscall>
  803cd6:	83 c4 18             	add    $0x18,%esp
}
  803cd9:	c9                   	leave  
  803cda:	c3                   	ret    

00803cdb <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803cdb:	55                   	push   %ebp
  803cdc:	89 e5                	mov    %esp,%ebp
  803cde:	56                   	push   %esi
  803cdf:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803ce0:	8b 75 18             	mov    0x18(%ebp),%esi
  803ce3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803ce6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803ce9:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cec:	8b 45 08             	mov    0x8(%ebp),%eax
  803cef:	56                   	push   %esi
  803cf0:	53                   	push   %ebx
  803cf1:	51                   	push   %ecx
  803cf2:	52                   	push   %edx
  803cf3:	50                   	push   %eax
  803cf4:	6a 09                	push   $0x9
  803cf6:	e8 20 ff ff ff       	call   803c1b <syscall>
  803cfb:	83 c4 18             	add    $0x18,%esp
}
  803cfe:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803d01:	5b                   	pop    %ebx
  803d02:	5e                   	pop    %esi
  803d03:	5d                   	pop    %ebp
  803d04:	c3                   	ret    

00803d05 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803d05:	55                   	push   %ebp
  803d06:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803d08:	6a 00                	push   $0x0
  803d0a:	6a 00                	push   $0x0
  803d0c:	6a 00                	push   $0x0
  803d0e:	6a 00                	push   $0x0
  803d10:	ff 75 08             	pushl  0x8(%ebp)
  803d13:	6a 0a                	push   $0xa
  803d15:	e8 01 ff ff ff       	call   803c1b <syscall>
  803d1a:	83 c4 18             	add    $0x18,%esp
}
  803d1d:	c9                   	leave  
  803d1e:	c3                   	ret    

00803d1f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803d1f:	55                   	push   %ebp
  803d20:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803d22:	6a 00                	push   $0x0
  803d24:	6a 00                	push   $0x0
  803d26:	6a 00                	push   $0x0
  803d28:	ff 75 0c             	pushl  0xc(%ebp)
  803d2b:	ff 75 08             	pushl  0x8(%ebp)
  803d2e:	6a 0b                	push   $0xb
  803d30:	e8 e6 fe ff ff       	call   803c1b <syscall>
  803d35:	83 c4 18             	add    $0x18,%esp
}
  803d38:	c9                   	leave  
  803d39:	c3                   	ret    

00803d3a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803d3a:	55                   	push   %ebp
  803d3b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803d3d:	6a 00                	push   $0x0
  803d3f:	6a 00                	push   $0x0
  803d41:	6a 00                	push   $0x0
  803d43:	6a 00                	push   $0x0
  803d45:	6a 00                	push   $0x0
  803d47:	6a 0c                	push   $0xc
  803d49:	e8 cd fe ff ff       	call   803c1b <syscall>
  803d4e:	83 c4 18             	add    $0x18,%esp
}
  803d51:	c9                   	leave  
  803d52:	c3                   	ret    

00803d53 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803d53:	55                   	push   %ebp
  803d54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803d56:	6a 00                	push   $0x0
  803d58:	6a 00                	push   $0x0
  803d5a:	6a 00                	push   $0x0
  803d5c:	6a 00                	push   $0x0
  803d5e:	6a 00                	push   $0x0
  803d60:	6a 0d                	push   $0xd
  803d62:	e8 b4 fe ff ff       	call   803c1b <syscall>
  803d67:	83 c4 18             	add    $0x18,%esp
}
  803d6a:	c9                   	leave  
  803d6b:	c3                   	ret    

00803d6c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803d6c:	55                   	push   %ebp
  803d6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803d6f:	6a 00                	push   $0x0
  803d71:	6a 00                	push   $0x0
  803d73:	6a 00                	push   $0x0
  803d75:	6a 00                	push   $0x0
  803d77:	6a 00                	push   $0x0
  803d79:	6a 0e                	push   $0xe
  803d7b:	e8 9b fe ff ff       	call   803c1b <syscall>
  803d80:	83 c4 18             	add    $0x18,%esp
}
  803d83:	c9                   	leave  
  803d84:	c3                   	ret    

00803d85 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803d85:	55                   	push   %ebp
  803d86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803d88:	6a 00                	push   $0x0
  803d8a:	6a 00                	push   $0x0
  803d8c:	6a 00                	push   $0x0
  803d8e:	6a 00                	push   $0x0
  803d90:	6a 00                	push   $0x0
  803d92:	6a 0f                	push   $0xf
  803d94:	e8 82 fe ff ff       	call   803c1b <syscall>
  803d99:	83 c4 18             	add    $0x18,%esp
}
  803d9c:	c9                   	leave  
  803d9d:	c3                   	ret    

00803d9e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803d9e:	55                   	push   %ebp
  803d9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803da1:	6a 00                	push   $0x0
  803da3:	6a 00                	push   $0x0
  803da5:	6a 00                	push   $0x0
  803da7:	6a 00                	push   $0x0
  803da9:	ff 75 08             	pushl  0x8(%ebp)
  803dac:	6a 10                	push   $0x10
  803dae:	e8 68 fe ff ff       	call   803c1b <syscall>
  803db3:	83 c4 18             	add    $0x18,%esp
}
  803db6:	c9                   	leave  
  803db7:	c3                   	ret    

00803db8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803db8:	55                   	push   %ebp
  803db9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803dbb:	6a 00                	push   $0x0
  803dbd:	6a 00                	push   $0x0
  803dbf:	6a 00                	push   $0x0
  803dc1:	6a 00                	push   $0x0
  803dc3:	6a 00                	push   $0x0
  803dc5:	6a 11                	push   $0x11
  803dc7:	e8 4f fe ff ff       	call   803c1b <syscall>
  803dcc:	83 c4 18             	add    $0x18,%esp
}
  803dcf:	90                   	nop
  803dd0:	c9                   	leave  
  803dd1:	c3                   	ret    

00803dd2 <sys_cputc>:

void
sys_cputc(const char c)
{
  803dd2:	55                   	push   %ebp
  803dd3:	89 e5                	mov    %esp,%ebp
  803dd5:	83 ec 04             	sub    $0x4,%esp
  803dd8:	8b 45 08             	mov    0x8(%ebp),%eax
  803ddb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803dde:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803de2:	6a 00                	push   $0x0
  803de4:	6a 00                	push   $0x0
  803de6:	6a 00                	push   $0x0
  803de8:	6a 00                	push   $0x0
  803dea:	50                   	push   %eax
  803deb:	6a 01                	push   $0x1
  803ded:	e8 29 fe ff ff       	call   803c1b <syscall>
  803df2:	83 c4 18             	add    $0x18,%esp
}
  803df5:	90                   	nop
  803df6:	c9                   	leave  
  803df7:	c3                   	ret    

00803df8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803df8:	55                   	push   %ebp
  803df9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803dfb:	6a 00                	push   $0x0
  803dfd:	6a 00                	push   $0x0
  803dff:	6a 00                	push   $0x0
  803e01:	6a 00                	push   $0x0
  803e03:	6a 00                	push   $0x0
  803e05:	6a 14                	push   $0x14
  803e07:	e8 0f fe ff ff       	call   803c1b <syscall>
  803e0c:	83 c4 18             	add    $0x18,%esp
}
  803e0f:	90                   	nop
  803e10:	c9                   	leave  
  803e11:	c3                   	ret    

00803e12 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803e12:	55                   	push   %ebp
  803e13:	89 e5                	mov    %esp,%ebp
  803e15:	83 ec 04             	sub    $0x4,%esp
  803e18:	8b 45 10             	mov    0x10(%ebp),%eax
  803e1b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803e1e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e21:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803e25:	8b 45 08             	mov    0x8(%ebp),%eax
  803e28:	6a 00                	push   $0x0
  803e2a:	51                   	push   %ecx
  803e2b:	52                   	push   %edx
  803e2c:	ff 75 0c             	pushl  0xc(%ebp)
  803e2f:	50                   	push   %eax
  803e30:	6a 15                	push   $0x15
  803e32:	e8 e4 fd ff ff       	call   803c1b <syscall>
  803e37:	83 c4 18             	add    $0x18,%esp
}
  803e3a:	c9                   	leave  
  803e3b:	c3                   	ret    

00803e3c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803e3c:	55                   	push   %ebp
  803e3d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803e3f:	8b 55 10             	mov    0x10(%ebp),%edx
  803e42:	8b 45 0c             	mov    0xc(%ebp),%eax
  803e45:	6a 00                	push   $0x0
  803e47:	6a 00                	push   $0x0
  803e49:	52                   	push   %edx
  803e4a:	50                   	push   %eax
  803e4b:	ff 75 08             	pushl  0x8(%ebp)
  803e4e:	6a 16                	push   $0x16
  803e50:	e8 c6 fd ff ff       	call   803c1b <syscall>
  803e55:	83 c4 18             	add    $0x18,%esp
}
  803e58:	c9                   	leave  
  803e59:	c3                   	ret    

00803e5a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803e5a:	55                   	push   %ebp
  803e5b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e60:	8b 45 08             	mov    0x8(%ebp),%eax
  803e63:	6a 00                	push   $0x0
  803e65:	6a 00                	push   $0x0
  803e67:	6a 00                	push   $0x0
  803e69:	52                   	push   %edx
  803e6a:	50                   	push   %eax
  803e6b:	6a 17                	push   $0x17
  803e6d:	e8 a9 fd ff ff       	call   803c1b <syscall>
  803e72:	83 c4 18             	add    $0x18,%esp
}
  803e75:	c9                   	leave  
  803e76:	c3                   	ret    

00803e77 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803e77:	55                   	push   %ebp
  803e78:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  803e80:	6a 00                	push   $0x0
  803e82:	6a 00                	push   $0x0
  803e84:	6a 00                	push   $0x0
  803e86:	52                   	push   %edx
  803e87:	50                   	push   %eax
  803e88:	6a 18                	push   $0x18
  803e8a:	e8 8c fd ff ff       	call   803c1b <syscall>
  803e8f:	83 c4 18             	add    $0x18,%esp
}
  803e92:	c9                   	leave  
  803e93:	c3                   	ret    

00803e94 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803e94:	55                   	push   %ebp
  803e95:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803e97:	8b 45 08             	mov    0x8(%ebp),%eax
  803e9a:	6a 00                	push   $0x0
  803e9c:	ff 75 14             	pushl  0x14(%ebp)
  803e9f:	ff 75 10             	pushl  0x10(%ebp)
  803ea2:	ff 75 0c             	pushl  0xc(%ebp)
  803ea5:	50                   	push   %eax
  803ea6:	6a 19                	push   $0x19
  803ea8:	e8 6e fd ff ff       	call   803c1b <syscall>
  803ead:	83 c4 18             	add    $0x18,%esp
}
  803eb0:	c9                   	leave  
  803eb1:	c3                   	ret    

00803eb2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803eb2:	55                   	push   %ebp
  803eb3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803eb5:	8b 45 08             	mov    0x8(%ebp),%eax
  803eb8:	6a 00                	push   $0x0
  803eba:	6a 00                	push   $0x0
  803ebc:	6a 00                	push   $0x0
  803ebe:	6a 00                	push   $0x0
  803ec0:	50                   	push   %eax
  803ec1:	6a 1a                	push   $0x1a
  803ec3:	e8 53 fd ff ff       	call   803c1b <syscall>
  803ec8:	83 c4 18             	add    $0x18,%esp
}
  803ecb:	90                   	nop
  803ecc:	c9                   	leave  
  803ecd:	c3                   	ret    

00803ece <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803ece:	55                   	push   %ebp
  803ecf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  803ed4:	6a 00                	push   $0x0
  803ed6:	6a 00                	push   $0x0
  803ed8:	6a 00                	push   $0x0
  803eda:	6a 00                	push   $0x0
  803edc:	50                   	push   %eax
  803edd:	6a 1b                	push   $0x1b
  803edf:	e8 37 fd ff ff       	call   803c1b <syscall>
  803ee4:	83 c4 18             	add    $0x18,%esp
}
  803ee7:	c9                   	leave  
  803ee8:	c3                   	ret    

00803ee9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803ee9:	55                   	push   %ebp
  803eea:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803eec:	6a 00                	push   $0x0
  803eee:	6a 00                	push   $0x0
  803ef0:	6a 00                	push   $0x0
  803ef2:	6a 00                	push   $0x0
  803ef4:	6a 00                	push   $0x0
  803ef6:	6a 05                	push   $0x5
  803ef8:	e8 1e fd ff ff       	call   803c1b <syscall>
  803efd:	83 c4 18             	add    $0x18,%esp
}
  803f00:	c9                   	leave  
  803f01:	c3                   	ret    

00803f02 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803f02:	55                   	push   %ebp
  803f03:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803f05:	6a 00                	push   $0x0
  803f07:	6a 00                	push   $0x0
  803f09:	6a 00                	push   $0x0
  803f0b:	6a 00                	push   $0x0
  803f0d:	6a 00                	push   $0x0
  803f0f:	6a 06                	push   $0x6
  803f11:	e8 05 fd ff ff       	call   803c1b <syscall>
  803f16:	83 c4 18             	add    $0x18,%esp
}
  803f19:	c9                   	leave  
  803f1a:	c3                   	ret    

00803f1b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803f1b:	55                   	push   %ebp
  803f1c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803f1e:	6a 00                	push   $0x0
  803f20:	6a 00                	push   $0x0
  803f22:	6a 00                	push   $0x0
  803f24:	6a 00                	push   $0x0
  803f26:	6a 00                	push   $0x0
  803f28:	6a 07                	push   $0x7
  803f2a:	e8 ec fc ff ff       	call   803c1b <syscall>
  803f2f:	83 c4 18             	add    $0x18,%esp
}
  803f32:	c9                   	leave  
  803f33:	c3                   	ret    

00803f34 <sys_exit_env>:


void sys_exit_env(void)
{
  803f34:	55                   	push   %ebp
  803f35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803f37:	6a 00                	push   $0x0
  803f39:	6a 00                	push   $0x0
  803f3b:	6a 00                	push   $0x0
  803f3d:	6a 00                	push   $0x0
  803f3f:	6a 00                	push   $0x0
  803f41:	6a 1c                	push   $0x1c
  803f43:	e8 d3 fc ff ff       	call   803c1b <syscall>
  803f48:	83 c4 18             	add    $0x18,%esp
}
  803f4b:	90                   	nop
  803f4c:	c9                   	leave  
  803f4d:	c3                   	ret    

00803f4e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803f4e:	55                   	push   %ebp
  803f4f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803f51:	6a 00                	push   $0x0
  803f53:	6a 00                	push   $0x0
  803f55:	ff 75 10             	pushl  0x10(%ebp)
  803f58:	ff 75 0c             	pushl  0xc(%ebp)
  803f5b:	ff 75 08             	pushl  0x8(%ebp)
  803f5e:	6a 13                	push   $0x13
  803f60:	e8 b6 fc ff ff       	call   803c1b <syscall>
  803f65:	83 c4 18             	add    $0x18,%esp
	return ;
  803f68:	90                   	nop
}
  803f69:	c9                   	leave  
  803f6a:	c3                   	ret    

00803f6b <sys_rcr2>:
uint32 sys_rcr2()
{
  803f6b:	55                   	push   %ebp
  803f6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803f6e:	6a 00                	push   $0x0
  803f70:	6a 00                	push   $0x0
  803f72:	6a 00                	push   $0x0
  803f74:	6a 00                	push   $0x0
  803f76:	6a 00                	push   $0x0
  803f78:	6a 1e                	push   $0x1e
  803f7a:	e8 9c fc ff ff       	call   803c1b <syscall>
  803f7f:	83 c4 18             	add    $0x18,%esp
}
  803f82:	c9                   	leave  
  803f83:	c3                   	ret    

00803f84 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803f84:	55                   	push   %ebp
  803f85:	89 e5                	mov    %esp,%ebp
  803f87:	83 ec 04             	sub    $0x4,%esp
  803f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  803f8d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803f90:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803f94:	6a 00                	push   $0x0
  803f96:	6a 00                	push   $0x0
  803f98:	6a 00                	push   $0x0
  803f9a:	6a 00                	push   $0x0
  803f9c:	50                   	push   %eax
  803f9d:	6a 1f                	push   $0x1f
  803f9f:	e8 77 fc ff ff       	call   803c1b <syscall>
  803fa4:	83 c4 18             	add    $0x18,%esp
	return ;
  803fa7:	90                   	nop
}
  803fa8:	c9                   	leave  
  803fa9:	c3                   	ret    

00803faa <rsttst>:
void rsttst()
{
  803faa:	55                   	push   %ebp
  803fab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803fad:	6a 00                	push   $0x0
  803faf:	6a 00                	push   $0x0
  803fb1:	6a 00                	push   $0x0
  803fb3:	6a 00                	push   $0x0
  803fb5:	6a 00                	push   $0x0
  803fb7:	6a 21                	push   $0x21
  803fb9:	e8 5d fc ff ff       	call   803c1b <syscall>
  803fbe:	83 c4 18             	add    $0x18,%esp
	return ;
  803fc1:	90                   	nop
}
  803fc2:	c9                   	leave  
  803fc3:	c3                   	ret    

00803fc4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803fc4:	55                   	push   %ebp
  803fc5:	89 e5                	mov    %esp,%ebp
  803fc7:	83 ec 04             	sub    $0x4,%esp
  803fca:	8b 45 14             	mov    0x14(%ebp),%eax
  803fcd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803fd0:	8b 55 18             	mov    0x18(%ebp),%edx
  803fd3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803fd7:	52                   	push   %edx
  803fd8:	50                   	push   %eax
  803fd9:	ff 75 10             	pushl  0x10(%ebp)
  803fdc:	ff 75 0c             	pushl  0xc(%ebp)
  803fdf:	ff 75 08             	pushl  0x8(%ebp)
  803fe2:	6a 20                	push   $0x20
  803fe4:	e8 32 fc ff ff       	call   803c1b <syscall>
  803fe9:	83 c4 18             	add    $0x18,%esp
	return ;
  803fec:	90                   	nop
}
  803fed:	c9                   	leave  
  803fee:	c3                   	ret    

00803fef <chktst>:
void chktst(uint32 n)
{
  803fef:	55                   	push   %ebp
  803ff0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803ff2:	6a 00                	push   $0x0
  803ff4:	6a 00                	push   $0x0
  803ff6:	6a 00                	push   $0x0
  803ff8:	6a 00                	push   $0x0
  803ffa:	ff 75 08             	pushl  0x8(%ebp)
  803ffd:	6a 22                	push   $0x22
  803fff:	e8 17 fc ff ff       	call   803c1b <syscall>
  804004:	83 c4 18             	add    $0x18,%esp
	return ;
  804007:	90                   	nop
}
  804008:	c9                   	leave  
  804009:	c3                   	ret    

0080400a <inctst>:

void inctst()
{
  80400a:	55                   	push   %ebp
  80400b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80400d:	6a 00                	push   $0x0
  80400f:	6a 00                	push   $0x0
  804011:	6a 00                	push   $0x0
  804013:	6a 00                	push   $0x0
  804015:	6a 00                	push   $0x0
  804017:	6a 23                	push   $0x23
  804019:	e8 fd fb ff ff       	call   803c1b <syscall>
  80401e:	83 c4 18             	add    $0x18,%esp
	return ;
  804021:	90                   	nop
}
  804022:	c9                   	leave  
  804023:	c3                   	ret    

00804024 <gettst>:
uint32 gettst()
{
  804024:	55                   	push   %ebp
  804025:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  804027:	6a 00                	push   $0x0
  804029:	6a 00                	push   $0x0
  80402b:	6a 00                	push   $0x0
  80402d:	6a 00                	push   $0x0
  80402f:	6a 00                	push   $0x0
  804031:	6a 24                	push   $0x24
  804033:	e8 e3 fb ff ff       	call   803c1b <syscall>
  804038:	83 c4 18             	add    $0x18,%esp
}
  80403b:	c9                   	leave  
  80403c:	c3                   	ret    

0080403d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80403d:	55                   	push   %ebp
  80403e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  804040:	6a 00                	push   $0x0
  804042:	6a 00                	push   $0x0
  804044:	6a 00                	push   $0x0
  804046:	6a 00                	push   $0x0
  804048:	6a 00                	push   $0x0
  80404a:	6a 25                	push   $0x25
  80404c:	e8 ca fb ff ff       	call   803c1b <syscall>
  804051:	83 c4 18             	add    $0x18,%esp
  804054:	a3 bc 72 ac 00       	mov    %eax,0xac72bc
	return uheapPlaceStrategy ;
  804059:	a1 bc 72 ac 00       	mov    0xac72bc,%eax
}
  80405e:	c9                   	leave  
  80405f:	c3                   	ret    

00804060 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  804060:	55                   	push   %ebp
  804061:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  804063:	8b 45 08             	mov    0x8(%ebp),%eax
  804066:	a3 bc 72 ac 00       	mov    %eax,0xac72bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80406b:	6a 00                	push   $0x0
  80406d:	6a 00                	push   $0x0
  80406f:	6a 00                	push   $0x0
  804071:	6a 00                	push   $0x0
  804073:	ff 75 08             	pushl  0x8(%ebp)
  804076:	6a 26                	push   $0x26
  804078:	e8 9e fb ff ff       	call   803c1b <syscall>
  80407d:	83 c4 18             	add    $0x18,%esp
	return ;
  804080:	90                   	nop
}
  804081:	c9                   	leave  
  804082:	c3                   	ret    

00804083 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  804083:	55                   	push   %ebp
  804084:	89 e5                	mov    %esp,%ebp
  804086:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  804087:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80408a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80408d:	8b 55 0c             	mov    0xc(%ebp),%edx
  804090:	8b 45 08             	mov    0x8(%ebp),%eax
  804093:	6a 00                	push   $0x0
  804095:	53                   	push   %ebx
  804096:	51                   	push   %ecx
  804097:	52                   	push   %edx
  804098:	50                   	push   %eax
  804099:	6a 27                	push   $0x27
  80409b:	e8 7b fb ff ff       	call   803c1b <syscall>
  8040a0:	83 c4 18             	add    $0x18,%esp
}
  8040a3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8040a6:	c9                   	leave  
  8040a7:	c3                   	ret    

008040a8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8040a8:	55                   	push   %ebp
  8040a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8040ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8040b1:	6a 00                	push   $0x0
  8040b3:	6a 00                	push   $0x0
  8040b5:	6a 00                	push   $0x0
  8040b7:	52                   	push   %edx
  8040b8:	50                   	push   %eax
  8040b9:	6a 28                	push   $0x28
  8040bb:	e8 5b fb ff ff       	call   803c1b <syscall>
  8040c0:	83 c4 18             	add    $0x18,%esp
}
  8040c3:	c9                   	leave  
  8040c4:	c3                   	ret    

008040c5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8040c5:	55                   	push   %ebp
  8040c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8040c8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8040cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8040d1:	6a 00                	push   $0x0
  8040d3:	51                   	push   %ecx
  8040d4:	ff 75 10             	pushl  0x10(%ebp)
  8040d7:	52                   	push   %edx
  8040d8:	50                   	push   %eax
  8040d9:	6a 29                	push   $0x29
  8040db:	e8 3b fb ff ff       	call   803c1b <syscall>
  8040e0:	83 c4 18             	add    $0x18,%esp
}
  8040e3:	c9                   	leave  
  8040e4:	c3                   	ret    

008040e5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8040e5:	55                   	push   %ebp
  8040e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8040e8:	6a 00                	push   $0x0
  8040ea:	6a 00                	push   $0x0
  8040ec:	ff 75 10             	pushl  0x10(%ebp)
  8040ef:	ff 75 0c             	pushl  0xc(%ebp)
  8040f2:	ff 75 08             	pushl  0x8(%ebp)
  8040f5:	6a 12                	push   $0x12
  8040f7:	e8 1f fb ff ff       	call   803c1b <syscall>
  8040fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8040ff:	90                   	nop
}
  804100:	c9                   	leave  
  804101:	c3                   	ret    

00804102 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  804102:	55                   	push   %ebp
  804103:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  804105:	8b 55 0c             	mov    0xc(%ebp),%edx
  804108:	8b 45 08             	mov    0x8(%ebp),%eax
  80410b:	6a 00                	push   $0x0
  80410d:	6a 00                	push   $0x0
  80410f:	6a 00                	push   $0x0
  804111:	52                   	push   %edx
  804112:	50                   	push   %eax
  804113:	6a 2a                	push   $0x2a
  804115:	e8 01 fb ff ff       	call   803c1b <syscall>
  80411a:	83 c4 18             	add    $0x18,%esp
	return;
  80411d:	90                   	nop
}
  80411e:	c9                   	leave  
  80411f:	c3                   	ret    

00804120 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  804120:	55                   	push   %ebp
  804121:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  804123:	6a 00                	push   $0x0
  804125:	6a 00                	push   $0x0
  804127:	6a 00                	push   $0x0
  804129:	6a 00                	push   $0x0
  80412b:	6a 00                	push   $0x0
  80412d:	6a 2b                	push   $0x2b
  80412f:	e8 e7 fa ff ff       	call   803c1b <syscall>
  804134:	83 c4 18             	add    $0x18,%esp
}
  804137:	c9                   	leave  
  804138:	c3                   	ret    

00804139 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  804139:	55                   	push   %ebp
  80413a:	89 e5                	mov    %esp,%ebp
  80413c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80413f:	83 ec 04             	sub    $0x4,%esp
  804142:	68 78 5f 80 00       	push   $0x805f78
  804147:	68 0a 01 00 00       	push   $0x10a
  80414c:	68 88 5f 80 00       	push   $0x805f88
  804151:	e8 39 e1 ff ff       	call   80228f <_panic>

00804156 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804156:	55                   	push   %ebp
  804157:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  804159:	6a 00                	push   $0x0
  80415b:	6a 00                	push   $0x0
  80415d:	6a 00                	push   $0x0
  80415f:	ff 75 0c             	pushl  0xc(%ebp)
  804162:	ff 75 08             	pushl  0x8(%ebp)
  804165:	6a 33                	push   $0x33
  804167:	e8 af fa ff ff       	call   803c1b <syscall>
  80416c:	83 c4 18             	add    $0x18,%esp
	return;
  80416f:	90                   	nop
}
  804170:	c9                   	leave  
  804171:	c3                   	ret    

00804172 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  804172:	55                   	push   %ebp
  804173:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  804175:	6a 00                	push   $0x0
  804177:	6a 00                	push   $0x0
  804179:	6a 00                	push   $0x0
  80417b:	ff 75 0c             	pushl  0xc(%ebp)
  80417e:	ff 75 08             	pushl  0x8(%ebp)
  804181:	6a 34                	push   $0x34
  804183:	e8 93 fa ff ff       	call   803c1b <syscall>
  804188:	83 c4 18             	add    $0x18,%esp
	return ;
  80418b:	90                   	nop
}
  80418c:	c9                   	leave  
  80418d:	c3                   	ret    

0080418e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80418e:	55                   	push   %ebp
  80418f:	89 e5                	mov    %esp,%ebp
  804191:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  804194:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80419b:	eb 36                	jmp    8041d3 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80419d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041a0:	c1 e0 04             	shl    $0x4,%eax
  8041a3:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  8041a8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041b1:	c1 e0 04             	shl    $0x4,%eax
  8041b4:	05 e4 72 b4 00       	add    $0xb472e4,%eax
  8041b9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8041bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8041c2:	c1 e0 04             	shl    $0x4,%eax
  8041c5:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  8041ca:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8041d0:	ff 45 fc             	incl   -0x4(%ebp)
  8041d3:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8041d7:	7e c4                	jle    80419d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8041d9:	90                   	nop
  8041da:	c9                   	leave  
  8041db:	c3                   	ret    

008041dc <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8041dc:	55                   	push   %ebp
  8041dd:	89 e5                	mov    %esp,%ebp
  8041df:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8041e2:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8041e9:	eb 24                	jmp    80420f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8041eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041ee:	c1 e0 04             	shl    $0x4,%eax
  8041f1:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  8041f6:	8b 00                	mov    (%eax),%eax
  8041f8:	83 ec 04             	sub    $0x4,%esp
  8041fb:	50                   	push   %eax
  8041fc:	ff 75 f4             	pushl  -0xc(%ebp)
  8041ff:	68 98 5f 80 00       	push   $0x805f98
  804204:	e8 54 e3 ff ff       	call   80255d <cprintf>
  804209:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80420c:	ff 45 f4             	incl   -0xc(%ebp)
  80420f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  804213:	7e d6                	jle    8041eb <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  804215:	90                   	nop
  804216:	c9                   	leave  
  804217:	c3                   	ret    

00804218 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  804218:	55                   	push   %ebp
  804219:	89 e5                	mov    %esp,%ebp
  80421b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80421e:	8b 45 08             	mov    0x8(%ebp),%eax
  804221:	83 e8 0a             	sub    $0xa,%eax
  804224:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  804227:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80422a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80422d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  804230:	8a 00                	mov    (%eax),%al
  804232:	0f b6 c0             	movzbl %al,%eax
  804235:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  804238:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80423b:	ba 01 00 00 00       	mov    $0x1,%edx
  804240:	88 c1                	mov    %al,%cl
  804242:	d3 e2                	shl    %cl,%edx
  804244:	89 d0                	mov    %edx,%eax

}
  804246:	c9                   	leave  
  804247:	c3                   	ret    

00804248 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  804248:	55                   	push   %ebp
  804249:	89 e5                	mov    %esp,%ebp
  80424b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80424e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804252:	75 0a                	jne    80425e <alloc_block+0x16>
  804254:	b8 00 00 00 00       	mov    $0x0,%eax
  804259:	e9 9e 04 00 00       	jmp    8046fc <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80425e:	8b 45 08             	mov    0x8(%ebp),%eax
  804261:	83 c0 0a             	add    $0xa,%eax
  804264:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  804267:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80426e:	eb 1e                	jmp    80428e <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  804270:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804273:	ba 01 00 00 00       	mov    $0x1,%edx
  804278:	88 c1                	mov    %al,%cl
  80427a:	d3 e2                	shl    %cl,%edx
  80427c:	89 d0                	mov    %edx,%eax
  80427e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  804281:	72 08                	jb     80428b <alloc_block+0x43>
			level=i;
  804283:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804286:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  804289:	eb 09                	jmp    804294 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80428b:	ff 45 f0             	incl   -0x10(%ebp)
  80428e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804292:	7e dc                	jle    804270 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  804294:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80429b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80429e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8042a1:	eb 23                	jmp    8042c6 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8042a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042a6:	c1 e0 04             	shl    $0x4,%eax
  8042a9:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  8042ae:	8b 00                	mov    (%eax),%eax
  8042b0:	85 c0                	test   %eax,%eax
  8042b2:	74 0f                	je     8042c3 <alloc_block+0x7b>
			found = 1;
  8042b4:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8042bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042be:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8042c1:	eb 09                	jmp    8042cc <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8042c3:	ff 45 e4             	incl   -0x1c(%ebp)
  8042c6:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8042ca:	7e d7                	jle    8042a3 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8042cc:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8042d0:	0f 85 4e 03 00 00    	jne    804624 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8042d6:	e8 f7 f2 ff ff       	call   8035d2 <create_buddy_space>
  8042db:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8042de:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8042e2:	75 0a                	jne    8042ee <alloc_block+0xa6>
  8042e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8042e9:	e9 0e 04 00 00       	jmp    8046fc <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8042ee:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8042f1:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8042f4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8042f7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8042fa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8042fd:	05 00 08 00 00       	add    $0x800,%eax
  804302:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  804305:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804308:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80430b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80430e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  804312:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804315:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  804318:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80431b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80431f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804322:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  804325:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804329:	75 14                	jne    80433f <alloc_block+0xf7>
  80432b:	83 ec 04             	sub    $0x4,%esp
  80432e:	68 a8 5f 80 00       	push   $0x805fa8
  804333:	6a 5a                	push   $0x5a
  804335:	68 cb 5f 80 00       	push   $0x805fcb
  80433a:	e8 50 df ff ff       	call   80228f <_panic>
  80433f:	8b 15 90 73 b4 00    	mov    0xb47390,%edx
  804345:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804348:	89 50 02             	mov    %edx,0x2(%eax)
  80434b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80434e:	8b 40 02             	mov    0x2(%eax),%eax
  804351:	85 c0                	test   %eax,%eax
  804353:	74 0d                	je     804362 <alloc_block+0x11a>
  804355:	a1 90 73 b4 00       	mov    0xb47390,%eax
  80435a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80435d:	89 50 06             	mov    %edx,0x6(%eax)
  804360:	eb 08                	jmp    80436a <alloc_block+0x122>
  804362:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804365:	a3 94 73 b4 00       	mov    %eax,0xb47394
  80436a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80436d:	a3 90 73 b4 00       	mov    %eax,0xb47390
  804372:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804375:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80437c:	a1 9c 73 b4 00       	mov    0xb4739c,%eax
  804381:	40                   	inc    %eax
  804382:	a3 9c 73 b4 00       	mov    %eax,0xb4739c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  804387:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80438b:	75 14                	jne    8043a1 <alloc_block+0x159>
  80438d:	83 ec 04             	sub    $0x4,%esp
  804390:	68 a8 5f 80 00       	push   $0x805fa8
  804395:	6a 5b                	push   $0x5b
  804397:	68 cb 5f 80 00       	push   $0x805fcb
  80439c:	e8 ee de ff ff       	call   80228f <_panic>
  8043a1:	8b 15 90 73 b4 00    	mov    0xb47390,%edx
  8043a7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043aa:	89 50 02             	mov    %edx,0x2(%eax)
  8043ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043b0:	8b 40 02             	mov    0x2(%eax),%eax
  8043b3:	85 c0                	test   %eax,%eax
  8043b5:	74 0d                	je     8043c4 <alloc_block+0x17c>
  8043b7:	a1 90 73 b4 00       	mov    0xb47390,%eax
  8043bc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8043bf:	89 50 06             	mov    %edx,0x6(%eax)
  8043c2:	eb 08                	jmp    8043cc <alloc_block+0x184>
  8043c4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043c7:	a3 94 73 b4 00       	mov    %eax,0xb47394
  8043cc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043cf:	a3 90 73 b4 00       	mov    %eax,0xb47390
  8043d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8043d7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043de:	a1 9c 73 b4 00       	mov    0xb4739c,%eax
  8043e3:	40                   	inc    %eax
  8043e4:	a3 9c 73 b4 00       	mov    %eax,0xb4739c
		first_free_level=BUDDY_UPPER_LEVEL;
  8043e9:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8043f0:	e9 2f 02 00 00       	jmp    804624 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8043f5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043f8:	c1 e0 04             	shl    $0x4,%eax
  8043fb:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  804400:	8b 00                	mov    (%eax),%eax
  804402:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804405:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804409:	75 14                	jne    80441f <alloc_block+0x1d7>
  80440b:	83 ec 04             	sub    $0x4,%esp
  80440e:	68 e3 5f 80 00       	push   $0x805fe3
  804413:	6a 62                	push   $0x62
  804415:	68 cb 5f 80 00       	push   $0x805fcb
  80441a:	e8 70 de ff ff       	call   80228f <_panic>
  80441f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804422:	8b 40 02             	mov    0x2(%eax),%eax
  804425:	85 c0                	test   %eax,%eax
  804427:	74 11                	je     80443a <alloc_block+0x1f2>
  804429:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80442c:	8b 40 02             	mov    0x2(%eax),%eax
  80442f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804432:	8b 52 06             	mov    0x6(%edx),%edx
  804435:	89 50 06             	mov    %edx,0x6(%eax)
  804438:	eb 14                	jmp    80444e <alloc_block+0x206>
  80443a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80443d:	8b 40 06             	mov    0x6(%eax),%eax
  804440:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804443:	c1 e2 04             	shl    $0x4,%edx
  804446:	81 c2 e4 72 b4 00    	add    $0xb472e4,%edx
  80444c:	89 02                	mov    %eax,(%edx)
  80444e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804451:	8b 40 06             	mov    0x6(%eax),%eax
  804454:	85 c0                	test   %eax,%eax
  804456:	74 11                	je     804469 <alloc_block+0x221>
  804458:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80445b:	8b 40 06             	mov    0x6(%eax),%eax
  80445e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  804461:	8b 52 02             	mov    0x2(%edx),%edx
  804464:	89 50 02             	mov    %edx,0x2(%eax)
  804467:	eb 14                	jmp    80447d <alloc_block+0x235>
  804469:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80446c:	8b 40 02             	mov    0x2(%eax),%eax
  80446f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  804472:	c1 e2 04             	shl    $0x4,%edx
  804475:	81 c2 e0 72 b4 00    	add    $0xb472e0,%edx
  80447b:	89 02                	mov    %eax,(%edx)
  80447d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804480:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804487:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80448a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804491:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804494:	c1 e0 04             	shl    $0x4,%eax
  804497:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  80449c:	8b 00                	mov    (%eax),%eax
  80449e:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044a4:	c1 e0 04             	shl    $0x4,%eax
  8044a7:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  8044ac:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8044ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044b1:	48                   	dec    %eax
  8044b2:	ba 01 00 00 00       	mov    $0x1,%edx
  8044b7:	88 c1                	mov    %al,%cl
  8044b9:	d3 e2                	shl    %cl,%edx
  8044bb:	89 d0                	mov    %edx,%eax
  8044bd:	89 c2                	mov    %eax,%edx
  8044bf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044c2:	31 d0                	xor    %edx,%eax
  8044c4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8044c7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8044ca:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8044cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044d3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8044d6:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8044d8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8044db:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8044df:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044e2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8044e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8044e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8044ec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8044ef:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8044f1:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8044f5:	75 14                	jne    80450b <alloc_block+0x2c3>
  8044f7:	83 ec 04             	sub    $0x4,%esp
  8044fa:	68 a8 5f 80 00       	push   $0x805fa8
  8044ff:	6a 69                	push   $0x69
  804501:	68 cb 5f 80 00       	push   $0x805fcb
  804506:	e8 84 dd ff ff       	call   80228f <_panic>
  80450b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80450e:	48                   	dec    %eax
  80450f:	c1 e0 04             	shl    $0x4,%eax
  804512:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  804517:	8b 10                	mov    (%eax),%edx
  804519:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80451c:	89 50 02             	mov    %edx,0x2(%eax)
  80451f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804522:	8b 40 02             	mov    0x2(%eax),%eax
  804525:	85 c0                	test   %eax,%eax
  804527:	74 16                	je     80453f <alloc_block+0x2f7>
  804529:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80452c:	48                   	dec    %eax
  80452d:	c1 e0 04             	shl    $0x4,%eax
  804530:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  804535:	8b 00                	mov    (%eax),%eax
  804537:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80453a:	89 50 06             	mov    %edx,0x6(%eax)
  80453d:	eb 12                	jmp    804551 <alloc_block+0x309>
  80453f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804542:	48                   	dec    %eax
  804543:	c1 e0 04             	shl    $0x4,%eax
  804546:	8d 90 e4 72 b4 00    	lea    0xb472e4(%eax),%edx
  80454c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80454f:	89 02                	mov    %eax,(%edx)
  804551:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804554:	48                   	dec    %eax
  804555:	c1 e0 04             	shl    $0x4,%eax
  804558:	8d 90 e0 72 b4 00    	lea    0xb472e0(%eax),%edx
  80455e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804561:	89 02                	mov    %eax,(%edx)
  804563:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804566:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80456d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804570:	48                   	dec    %eax
  804571:	89 c2                	mov    %eax,%edx
  804573:	c1 e2 04             	shl    $0x4,%edx
  804576:	81 c2 ec 72 b4 00    	add    $0xb472ec,%edx
  80457c:	8b 12                	mov    (%edx),%edx
  80457e:	42                   	inc    %edx
  80457f:	c1 e0 04             	shl    $0x4,%eax
  804582:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  804587:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804589:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80458d:	75 14                	jne    8045a3 <alloc_block+0x35b>
  80458f:	83 ec 04             	sub    $0x4,%esp
  804592:	68 a8 5f 80 00       	push   $0x805fa8
  804597:	6a 6a                	push   $0x6a
  804599:	68 cb 5f 80 00       	push   $0x805fcb
  80459e:	e8 ec dc ff ff       	call   80228f <_panic>
  8045a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045a6:	48                   	dec    %eax
  8045a7:	c1 e0 04             	shl    $0x4,%eax
  8045aa:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  8045af:	8b 10                	mov    (%eax),%edx
  8045b1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045b4:	89 50 02             	mov    %edx,0x2(%eax)
  8045b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045ba:	8b 40 02             	mov    0x2(%eax),%eax
  8045bd:	85 c0                	test   %eax,%eax
  8045bf:	74 16                	je     8045d7 <alloc_block+0x38f>
  8045c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045c4:	48                   	dec    %eax
  8045c5:	c1 e0 04             	shl    $0x4,%eax
  8045c8:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  8045cd:	8b 00                	mov    (%eax),%eax
  8045cf:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8045d2:	89 50 06             	mov    %edx,0x6(%eax)
  8045d5:	eb 12                	jmp    8045e9 <alloc_block+0x3a1>
  8045d7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045da:	48                   	dec    %eax
  8045db:	c1 e0 04             	shl    $0x4,%eax
  8045de:	8d 90 e4 72 b4 00    	lea    0xb472e4(%eax),%edx
  8045e4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045e7:	89 02                	mov    %eax,(%edx)
  8045e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8045ec:	48                   	dec    %eax
  8045ed:	c1 e0 04             	shl    $0x4,%eax
  8045f0:	8d 90 e0 72 b4 00    	lea    0xb472e0(%eax),%edx
  8045f6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045f9:	89 02                	mov    %eax,(%edx)
  8045fb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8045fe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804605:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804608:	48                   	dec    %eax
  804609:	89 c2                	mov    %eax,%edx
  80460b:	c1 e2 04             	shl    $0x4,%edx
  80460e:	81 c2 ec 72 b4 00    	add    $0xb472ec,%edx
  804614:	8b 12                	mov    (%edx),%edx
  804616:	42                   	inc    %edx
  804617:	c1 e0 04             	shl    $0x4,%eax
  80461a:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  80461f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  804621:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  804624:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804627:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80462a:	0f 87 c5 fd ff ff    	ja     8043f5 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  804630:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804633:	c1 e0 04             	shl    $0x4,%eax
  804636:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  80463b:	8b 00                	mov    (%eax),%eax
  80463d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  804640:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  804644:	75 14                	jne    80465a <alloc_block+0x412>
  804646:	83 ec 04             	sub    $0x4,%esp
  804649:	68 e3 5f 80 00       	push   $0x805fe3
  80464e:	6a 6e                	push   $0x6e
  804650:	68 cb 5f 80 00       	push   $0x805fcb
  804655:	e8 35 dc ff ff       	call   80228f <_panic>
  80465a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80465d:	8b 40 02             	mov    0x2(%eax),%eax
  804660:	85 c0                	test   %eax,%eax
  804662:	74 11                	je     804675 <alloc_block+0x42d>
  804664:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804667:	8b 40 02             	mov    0x2(%eax),%eax
  80466a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80466d:	8b 52 06             	mov    0x6(%edx),%edx
  804670:	89 50 06             	mov    %edx,0x6(%eax)
  804673:	eb 14                	jmp    804689 <alloc_block+0x441>
  804675:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804678:	8b 40 06             	mov    0x6(%eax),%eax
  80467b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80467e:	c1 e2 04             	shl    $0x4,%edx
  804681:	81 c2 e4 72 b4 00    	add    $0xb472e4,%edx
  804687:	89 02                	mov    %eax,(%edx)
  804689:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80468c:	8b 40 06             	mov    0x6(%eax),%eax
  80468f:	85 c0                	test   %eax,%eax
  804691:	74 11                	je     8046a4 <alloc_block+0x45c>
  804693:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804696:	8b 40 06             	mov    0x6(%eax),%eax
  804699:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80469c:	8b 52 02             	mov    0x2(%edx),%edx
  80469f:	89 50 02             	mov    %edx,0x2(%eax)
  8046a2:	eb 14                	jmp    8046b8 <alloc_block+0x470>
  8046a4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046a7:	8b 40 02             	mov    0x2(%eax),%eax
  8046aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8046ad:	c1 e2 04             	shl    $0x4,%edx
  8046b0:	81 c2 e0 72 b4 00    	add    $0xb472e0,%edx
  8046b6:	89 02                	mov    %eax,(%edx)
  8046b8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046bb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8046c2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046c5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8046cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046cf:	c1 e0 04             	shl    $0x4,%eax
  8046d2:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  8046d7:	8b 00                	mov    (%eax),%eax
  8046d9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8046dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8046df:	c1 e0 04             	shl    $0x4,%eax
  8046e2:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  8046e7:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8046e9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046ec:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8046f0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8046f3:	83 c0 0a             	add    $0xa,%eax
  8046f6:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8046f9:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8046fc:	c9                   	leave  
  8046fd:	c3                   	ret    

008046fe <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8046fe:	55                   	push   %ebp
  8046ff:	89 e5                	mov    %esp,%ebp
  804701:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804704:	8b 45 08             	mov    0x8(%ebp),%eax
  804707:	83 e8 0a             	sub    $0xa,%eax
  80470a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80470d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804710:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804713:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804716:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80471a:	e9 1a 01 00 00       	jmp    804839 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80471f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804722:	83 c0 0a             	add    $0xa,%eax
  804725:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804728:	ff 75 ec             	pushl  -0x14(%ebp)
  80472b:	e8 e8 fa ff ff       	call   804218 <get_block_size>
  804730:	83 c4 04             	add    $0x4,%esp
  804733:	33 45 f4             	xor    -0xc(%ebp),%eax
  804736:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804739:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80473c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80473f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804742:	8a 40 01             	mov    0x1(%eax),%al
  804745:	3c 01                	cmp    $0x1,%al
  804747:	0f 85 f9 00 00 00    	jne    804846 <free_block+0x148>
  80474d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804750:	8a 10                	mov    (%eax),%dl
  804752:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804755:	8a 00                	mov    (%eax),%al
  804757:	38 c2                	cmp    %al,%dl
  804759:	0f 85 e7 00 00 00    	jne    804846 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80475f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804762:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804765:	73 06                	jae    80476d <free_block+0x6f>
  804767:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80476a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80476d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804771:	75 17                	jne    80478a <free_block+0x8c>
  804773:	83 ec 04             	sub    $0x4,%esp
  804776:	68 e3 5f 80 00       	push   $0x805fe3
  80477b:	68 83 00 00 00       	push   $0x83
  804780:	68 cb 5f 80 00       	push   $0x805fcb
  804785:	e8 05 db ff ff       	call   80228f <_panic>
  80478a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80478d:	8b 40 02             	mov    0x2(%eax),%eax
  804790:	85 c0                	test   %eax,%eax
  804792:	74 11                	je     8047a5 <free_block+0xa7>
  804794:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804797:	8b 40 02             	mov    0x2(%eax),%eax
  80479a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80479d:	8b 52 06             	mov    0x6(%edx),%edx
  8047a0:	89 50 06             	mov    %edx,0x6(%eax)
  8047a3:	eb 19                	jmp    8047be <free_block+0xc0>
  8047a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047a8:	8a 00                	mov    (%eax),%al
  8047aa:	0f b6 d0             	movzbl %al,%edx
  8047ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047b0:	8b 40 06             	mov    0x6(%eax),%eax
  8047b3:	c1 e2 04             	shl    $0x4,%edx
  8047b6:	81 c2 e4 72 b4 00    	add    $0xb472e4,%edx
  8047bc:	89 02                	mov    %eax,(%edx)
  8047be:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047c1:	8b 40 06             	mov    0x6(%eax),%eax
  8047c4:	85 c0                	test   %eax,%eax
  8047c6:	74 11                	je     8047d9 <free_block+0xdb>
  8047c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047cb:	8b 40 06             	mov    0x6(%eax),%eax
  8047ce:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8047d1:	8b 52 02             	mov    0x2(%edx),%edx
  8047d4:	89 50 02             	mov    %edx,0x2(%eax)
  8047d7:	eb 19                	jmp    8047f2 <free_block+0xf4>
  8047d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047dc:	8a 00                	mov    (%eax),%al
  8047de:	0f b6 d0             	movzbl %al,%edx
  8047e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047e4:	8b 40 02             	mov    0x2(%eax),%eax
  8047e7:	c1 e2 04             	shl    $0x4,%edx
  8047ea:	81 c2 e0 72 b4 00    	add    $0xb472e0,%edx
  8047f0:	89 02                	mov    %eax,(%edx)
  8047f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047f5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8047fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8047ff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804806:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804809:	8a 00                	mov    (%eax),%al
  80480b:	0f b6 c0             	movzbl %al,%eax
  80480e:	89 c2                	mov    %eax,%edx
  804810:	c1 e2 04             	shl    $0x4,%edx
  804813:	81 c2 ec 72 b4 00    	add    $0xb472ec,%edx
  804819:	8b 12                	mov    (%edx),%edx
  80481b:	4a                   	dec    %edx
  80481c:	c1 e0 04             	shl    $0x4,%eax
  80481f:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  804824:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804826:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804829:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80482c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80482f:	8a 00                	mov    (%eax),%al
  804831:	8d 50 01             	lea    0x1(%eax),%edx
  804834:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804837:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804839:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80483c:	8a 00                	mov    (%eax),%al
  80483e:	3c 0b                	cmp    $0xb,%al
  804840:	0f 86 d9 fe ff ff    	jbe    80471f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804846:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804849:	8a 00                	mov    (%eax),%al
  80484b:	3c 0b                	cmp    $0xb,%al
  80484d:	76 1c                	jbe    80486b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80484f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804852:	83 c0 0a             	add    $0xa,%eax
  804855:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804858:	83 ec 0c             	sub    $0xc,%esp
  80485b:	ff 75 e0             	pushl  -0x20(%ebp)
  80485e:	e8 b9 ed ff ff       	call   80361c <delete_buddy_space>
  804863:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804866:	e9 af 00 00 00       	jmp    80491a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80486b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80486f:	75 17                	jne    804888 <free_block+0x18a>
  804871:	83 ec 04             	sub    $0x4,%esp
  804874:	68 a8 5f 80 00       	push   $0x805fa8
  804879:	68 8d 00 00 00       	push   $0x8d
  80487e:	68 cb 5f 80 00       	push   $0x805fcb
  804883:	e8 07 da ff ff       	call   80228f <_panic>
  804888:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80488b:	8a 00                	mov    (%eax),%al
  80488d:	0f b6 c0             	movzbl %al,%eax
  804890:	c1 e0 04             	shl    $0x4,%eax
  804893:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  804898:	8b 10                	mov    (%eax),%edx
  80489a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80489d:	89 50 02             	mov    %edx,0x2(%eax)
  8048a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048a3:	8b 40 02             	mov    0x2(%eax),%eax
  8048a6:	85 c0                	test   %eax,%eax
  8048a8:	74 1a                	je     8048c4 <free_block+0x1c6>
  8048aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048ad:	8a 00                	mov    (%eax),%al
  8048af:	0f b6 c0             	movzbl %al,%eax
  8048b2:	c1 e0 04             	shl    $0x4,%eax
  8048b5:	05 e0 72 b4 00       	add    $0xb472e0,%eax
  8048ba:	8b 00                	mov    (%eax),%eax
  8048bc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8048bf:	89 50 06             	mov    %edx,0x6(%eax)
  8048c2:	eb 16                	jmp    8048da <free_block+0x1dc>
  8048c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048c7:	8a 00                	mov    (%eax),%al
  8048c9:	0f b6 c0             	movzbl %al,%eax
  8048cc:	c1 e0 04             	shl    $0x4,%eax
  8048cf:	8d 90 e4 72 b4 00    	lea    0xb472e4(%eax),%edx
  8048d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048d8:	89 02                	mov    %eax,(%edx)
  8048da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048dd:	8a 00                	mov    (%eax),%al
  8048df:	0f b6 c0             	movzbl %al,%eax
  8048e2:	c1 e0 04             	shl    $0x4,%eax
  8048e5:	8d 90 e0 72 b4 00    	lea    0xb472e0(%eax),%edx
  8048eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048ee:	89 02                	mov    %eax,(%edx)
  8048f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048f3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8048fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8048fd:	8a 00                	mov    (%eax),%al
  8048ff:	0f b6 c0             	movzbl %al,%eax
  804902:	89 c2                	mov    %eax,%edx
  804904:	c1 e2 04             	shl    $0x4,%edx
  804907:	81 c2 ec 72 b4 00    	add    $0xb472ec,%edx
  80490d:	8b 12                	mov    (%edx),%edx
  80490f:	42                   	inc    %edx
  804910:	c1 e0 04             	shl    $0x4,%eax
  804913:	05 ec 72 b4 00       	add    $0xb472ec,%eax
  804918:	89 10                	mov    %edx,(%eax)
}
  80491a:	90                   	nop
  80491b:	c9                   	leave  
  80491c:	c3                   	ret    

0080491d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80491d:	55                   	push   %ebp
  80491e:	89 e5                	mov    %esp,%ebp
  804920:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804923:	83 ec 04             	sub    $0x4,%esp
  804926:	68 04 60 80 00       	push   $0x806004
  80492b:	68 9c 00 00 00       	push   $0x9c
  804930:	68 cb 5f 80 00       	push   $0x805fcb
  804935:	e8 55 d9 ff ff       	call   80228f <_panic>
  80493a:	66 90                	xchg   %ax,%ax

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
