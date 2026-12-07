
obj/user/tst_sharing_2master:     file format elf32-i386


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
  800031:	e8 76 1c 00 00       	call   801cac <libmain>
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
  800067:	e8 08 3a 00 00       	call   803a74 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 4b 3a 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 22 32 00 00       	call   8032e9 <malloc>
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
  8000df:	e8 90 39 00 00       	call   803a74 <sys_calculate_free_frames>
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
  800125:	68 a0 4c 80 00       	push   $0x804ca0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 f3 20 00 00       	call   802224 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 86 39 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 1c 4d 80 00       	push   $0x804d1c
  800150:	6a 0c                	push   $0xc
  800152:	e8 cd 20 00 00       	call   802224 <cprintf_colored>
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
  800174:	e8 fb 38 00 00       	call   803a74 <sys_calculate_free_frames>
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
  8001b9:	e8 b6 38 00 00       	call   803a74 <sys_calculate_free_frames>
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
  8001f8:	68 94 4d 80 00       	push   $0x804d94
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 20 20 00 00       	call   802224 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 b3 38 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 20 4e 80 00       	push   $0x804e20
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 f3 1f 00 00       	call   802224 <cprintf_colored>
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
  800270:	e8 8a 3b 00 00       	call   803dff <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 98 4e 80 00       	push   $0x804e98
  80028f:	6a 0c                	push   $0xc
  800291:	e8 8e 1f 00 00       	call   802224 <cprintf_colored>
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
  8002ae:	e8 c1 37 00 00       	call   803a74 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 04 38 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 62 32 00 00       	call   803533 <free>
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
  8002fc:	e8 be 37 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 d0 4e 80 00       	push   $0x804ed0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 05 1f 00 00       	call   802224 <cprintf_colored>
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
  8003b4:	68 1c 4f 80 00       	push   $0x804f1c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 64 1e 00 00       	call   802224 <cprintf_colored>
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
  8003d8:	e8 22 3a 00 00       	call   803dff <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 58 4f 80 00       	push   $0x804f58
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 26 1e 00 00       	call   802224 <cprintf_colored>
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
  800414:	68 90 4f 80 00       	push   $0x804f90
  800419:	6a 03                	push   $0x3
  80041b:	e8 04 1e 00 00       	call   802224 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 bc 2e 00 00       	call   8032e9 <malloc>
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
  800479:	68 dc 4f 80 00       	push   $0x804fdc
  80047e:	6a 03                	push   $0x3
  800480:	e8 9f 1d 00 00       	call   802224 <cprintf_colored>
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
  800542:	68 0c 50 80 00       	push   $0x80500c
  800547:	6a 0c                	push   $0xc
  800549:	e8 d6 1c 00 00       	call   802224 <cprintf_colored>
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
  80061c:	68 0c 50 80 00       	push   $0x80500c
  800621:	6a 0c                	push   $0xc
  800623:	e8 fc 1b 00 00       	call   802224 <cprintf_colored>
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
  8006f6:	68 0c 50 80 00       	push   $0x80500c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 22 1b 00 00       	call   802224 <cprintf_colored>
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
  8007d0:	68 0c 50 80 00       	push   $0x80500c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 48 1a 00 00       	call   802224 <cprintf_colored>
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
  8008aa:	68 0c 50 80 00       	push   $0x80500c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 6e 19 00 00       	call   802224 <cprintf_colored>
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
  800984:	68 0c 50 80 00       	push   $0x80500c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 94 18 00 00       	call   802224 <cprintf_colored>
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
  800a82:	68 0c 50 80 00       	push   $0x80500c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 96 17 00 00       	call   802224 <cprintf_colored>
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
  800b80:	68 0c 50 80 00       	push   $0x80500c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 98 16 00 00       	call   802224 <cprintf_colored>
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
  800c7e:	68 0c 50 80 00       	push   $0x80500c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 9a 15 00 00       	call   802224 <cprintf_colored>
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
  800d7c:	68 0c 50 80 00       	push   $0x80500c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 9c 14 00 00       	call   802224 <cprintf_colored>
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
  800e69:	68 0c 50 80 00       	push   $0x80500c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 af 13 00 00       	call   802224 <cprintf_colored>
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
  800f56:	68 0c 50 80 00       	push   $0x80500c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 c2 12 00 00       	call   802224 <cprintf_colored>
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
  801043:	68 0c 50 80 00       	push   $0x80500c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 d5 11 00 00       	call   802224 <cprintf_colored>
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
  801066:	68 5e 50 80 00       	push   $0x80505e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 b2 11 00 00       	call   802224 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 94 00 0d 	movl   $0xd,0x947250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 e9 29 00 00       	call   803a74 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 29 2a 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 23 22 00 00       	call   8032e9 <malloc>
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
  8010f0:	68 7c 50 80 00       	push   $0x80507c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 28 11 00 00       	call   802224 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 bb 29 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 94 00       	mov    0x947250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 b8 50 80 00       	push   $0x8050b8
  801121:	6a 0c                	push   $0xc
  801123:	e8 fc 10 00 00       	call   802224 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 44 29 00 00       	call   803a74 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 94 00       	mov    0x947250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 28 51 80 00       	push   $0x805128
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 d0 10 00 00       	call   802224 <cprintf_colored>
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
  80117e:	e8 66 21 00 00       	call   8032e9 <malloc>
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
  801225:	68 70 51 80 00       	push   $0x805170
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 f3 0f 00 00       	call   802224 <cprintf_colored>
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
  801256:	e8 a4 2b 00 00       	call   803dff <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 d0 51 80 00       	push   $0x8051d0
  801275:	6a 0c                	push   $0xc
  801277:	e8 a8 0f 00 00       	call   802224 <cprintf_colored>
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
  801297:	e8 22 18 00 00       	call   802abe <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 b8 27 00 00       	call   803a74 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 fb 27 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 14 52 80 00       	push   $0x805214
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 32 0f 00 00       	call   802224 <cprintf_colored>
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
  801339:	68 4c 52 80 00       	push   $0x80524c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 6b 52 80 00       	push   $0x80526b
  801348:	e8 dc 0b 00 00       	call   801f29 <_panic>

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
  801391:	68 88 52 80 00       	push   $0x805288
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 6b 52 80 00       	push   $0x80526b
  8013a0:	e8 84 0b 00 00       	call   801f29 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 a8 52 80 00       	push   $0x8052a8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 70 0e 00 00       	call   802224 <cprintf_colored>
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
  8013e3:	68 00 53 80 00       	push   $0x805300
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 35 0e 00 00       	call   802224 <cprintf_colored>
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
  801420:	68 4c 53 80 00       	push   $0x80534c
  801425:	6a 03                	push   $0x3
  801427:	e8 f8 0d 00 00       	call   802224 <cprintf_colored>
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
  80149f:	68 8c 53 80 00       	push   $0x80538c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 79 0d 00 00       	call   802224 <cprintf_colored>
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
  80155a:	68 e4 53 80 00       	push   $0x8053e4
  80155f:	6a 03                	push   $0x3
  801561:	e8 be 0c 00 00       	call   802224 <cprintf_colored>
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
  8015fe:	68 0b 54 80 00       	push   $0x80540b
  801603:	6a 0c                	push   $0xc
  801605:	e8 1a 0c 00 00       	call   802224 <cprintf_colored>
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
  80162b:	68 20 54 80 00       	push   $0x805420
  801630:	6a 03                	push   $0x3
  801632:	e8 ed 0b 00 00       	call   802224 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 72 24 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 4c 54 80 00       	push   $0x80544c
  801667:	6a 0c                	push   $0xc
  801669:	e8 b6 0b 00 00       	call   802224 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 fb 23 00 00       	call   803a74 <sys_calculate_free_frames>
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
  8016cd:	68 b8 54 80 00       	push   $0x8054b8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 4b 0b 00 00       	call   802224 <cprintf_colored>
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

void
_main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	56                   	push   %esi
  8016f2:	53                   	push   %ebx
  8016f3:	83 ec 40             	sub    $0x40,%esp
	printStats = 0;
  8016f6:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016fd:	00 00 00 
	 * WE COMPARE THE DIFF IN FREE FRAMES BY "AT LEAST" RULE
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/
	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 10 55 80 00       	push   $0x805510
  801708:	6a 0e                	push   $0xe
  80170a:	e8 15 0b 00 00       	call   802224 <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 44 55 80 00       	push   $0x805544
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 03 0b 00 00       	call   802224 <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 a0 55 80 00       	push   $0x8055a0
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 f1 0a 00 00       	call   802224 <cprintf_colored>
  801733:	83 c4 10             	add    $0x10,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801736:	a1 38 72 94 00       	mov    0x947238,%eax
  80173b:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  801741:	a1 38 72 94 00       	mov    0x947238,%eax
  801746:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	72 14                	jb     801764 <_main+0x76>
			panic("InitialWSError1: Please increase the WS size");
  801750:	83 ec 04             	sub    $0x4,%esp
  801753:	68 d8 55 80 00       	push   $0x8055d8
  801758:	6a 1b                	push   $0x1b
  80175a:	68 05 56 80 00       	push   $0x805605
  80175f:	e8 c5 07 00 00       	call   801f29 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int eval = 0;
  801764:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  80176b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801772:	c7 45 e8 00 00 00 80 	movl   $0x80000000,-0x18(%ebp)
	uint32 *x, *y, *z ;
	int diff, expected;
	int freeFrames, usedDiskPages ;
	int extraPages = 2;
  801779:	c7 45 ec 02 00 00 00 	movl   $0x2,-0x14(%ebp)

	//x: Readonly
	freeFrames = sys_calculate_free_frames() ;
  801780:	e8 ef 22 00 00       	call   803a74 <sys_calculate_free_frames>
  801785:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801788:	e8 32 23 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  80178d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	x = smalloc("x", 4, 0);
  801790:	83 ec 04             	sub    $0x4,%esp
  801793:	6a 00                	push   $0x0
  801795:	6a 04                	push   $0x4
  801797:	68 20 56 80 00       	push   $0x805620
  80179c:	e8 ac 1f 00 00       	call   80374d <smalloc>
  8017a1:	83 c4 10             	add    $0x10,%esp
  8017a4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (x != (uint32*)pagealloc_start)
  8017a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017aa:	39 45 dc             	cmp    %eax,-0x24(%ebp)
  8017ad:	74 19                	je     8017c8 <_main+0xda>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  8017af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017b6:	83 ec 08             	sub    $0x8,%esp
  8017b9:	68 24 56 80 00       	push   $0x805624
  8017be:	6a 0c                	push   $0xc
  8017c0:	e8 5f 0a 00 00       	call   802224 <cprintf_colored>
  8017c5:	83 c4 10             	add    $0x10,%esp
	expected = 1+1 ; /*1page +1table*/
  8017c8:	c7 45 d8 02 00 00 00 	movl   $0x2,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8017cf:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8017d2:	e8 9d 22 00 00       	call   803a74 <sys_calculate_free_frames>
  8017d7:	29 c3                	sub    %eax,%ebx
  8017d9:	89 d8                	mov    %ebx,%eax
  8017db:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: max of 1 page for Buddy (if any)*/ ))
  8017de:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8017e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e4:	01 d0                	add    %edx,%eax
  8017e6:	83 ec 04             	sub    $0x4,%esp
  8017e9:	50                   	push   %eax
  8017ea:	ff 75 d8             	pushl  -0x28(%ebp)
  8017ed:	ff 75 d4             	pushl  -0x2c(%ebp)
  8017f0:	e8 43 e8 ff ff       	call   800038 <inRange>
  8017f5:	83 c4 10             	add    $0x10,%esp
  8017f8:	85 c0                	test   %eax,%eax
  8017fa:	75 30                	jne    80182c <_main+0x13e>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +1 +2);}
  8017fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801806:	8d 58 03             	lea    0x3(%eax),%ebx
  801809:	8b 75 e4             	mov    -0x1c(%ebp),%esi
  80180c:	e8 63 22 00 00       	call   803a74 <sys_calculate_free_frames>
  801811:	29 c6                	sub    %eax,%esi
  801813:	89 f0                	mov    %esi,%eax
  801815:	83 ec 0c             	sub    $0xc,%esp
  801818:	53                   	push   %ebx
  801819:	ff 75 d8             	pushl  -0x28(%ebp)
  80181c:	50                   	push   %eax
  80181d:	68 88 56 80 00       	push   $0x805688
  801822:	6a 0c                	push   $0xc
  801824:	e8 fb 09 00 00       	call   802224 <cprintf_colored>
  801829:	83 c4 20             	add    $0x20,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80182c:	e8 8e 22 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801831:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801834:	74 19                	je     80184f <_main+0x161>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801836:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80183d:	83 ec 08             	sub    $0x8,%esp
  801840:	68 27 57 80 00       	push   $0x805727
  801845:	6a 0c                	push   $0xc
  801847:	e8 d8 09 00 00       	call   802224 <cprintf_colored>
  80184c:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80184f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801852:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801855:	01 d0                	add    %edx,%eax
  801857:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80185a:	75 09                	jne    801865 <_main+0x177>
  80185c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801863:	eb 15                	jmp    80187a <_main+0x18c>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801865:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801868:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80186b:	01 d0                	add    %edx,%eax
  80186d:	48                   	dec    %eax
  80186e:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801871:	75 07                	jne    80187a <_main+0x18c>
  801873:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	//y: Readonly
	freeFrames = sys_calculate_free_frames() ;
  80187a:	e8 f5 21 00 00       	call   803a74 <sys_calculate_free_frames>
  80187f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801882:	e8 38 22 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801887:	89 45 e0             	mov    %eax,-0x20(%ebp)
	y = smalloc("y", 4, 0);
  80188a:	83 ec 04             	sub    $0x4,%esp
  80188d:	6a 00                	push   $0x0
  80188f:	6a 04                	push   $0x4
  801891:	68 44 57 80 00       	push   $0x805744
  801896:	e8 b2 1e 00 00       	call   80374d <smalloc>
  80189b:	83 c4 10             	add    $0x10,%esp
  80189e:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (y != (uint32*)(pagealloc_start + 1 * PAGE_SIZE))
  8018a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018a4:	05 00 10 00 00       	add    $0x1000,%eax
  8018a9:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8018ac:	74 19                	je     8018c7 <_main+0x1d9>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  8018ae:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018b5:	83 ec 08             	sub    $0x8,%esp
  8018b8:	68 24 56 80 00       	push   $0x805624
  8018bd:	6a 0c                	push   $0xc
  8018bf:	e8 60 09 00 00       	call   802224 <cprintf_colored>
  8018c4:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8018c7:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8018ce:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8018d1:	e8 9e 21 00 00       	call   803a74 <sys_calculate_free_frames>
  8018d6:	29 c3                	sub    %eax,%ebx
  8018d8:	89 d8                	mov    %ebx,%eax
  8018da:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages))
  8018dd:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018e3:	01 d0                	add    %edx,%eax
  8018e5:	83 ec 04             	sub    $0x4,%esp
  8018e8:	50                   	push   %eax
  8018e9:	ff 75 d8             	pushl  -0x28(%ebp)
  8018ec:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018ef:	e8 44 e7 ff ff       	call   800038 <inRange>
  8018f4:	83 c4 10             	add    $0x10,%esp
  8018f7:	85 c0                	test   %eax,%eax
  8018f9:	75 26                	jne    801921 <_main+0x233>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  8018fb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801902:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801905:	e8 6a 21 00 00       	call   803a74 <sys_calculate_free_frames>
  80190a:	29 c3                	sub    %eax,%ebx
  80190c:	89 d8                	mov    %ebx,%eax
  80190e:	ff 75 d8             	pushl  -0x28(%ebp)
  801911:	50                   	push   %eax
  801912:	68 48 57 80 00       	push   $0x805748
  801917:	6a 0c                	push   $0xc
  801919:	e8 06 09 00 00       	call   802224 <cprintf_colored>
  80191e:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801921:	e8 99 21 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801926:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801929:	74 19                	je     801944 <_main+0x256>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  80192b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801932:	83 ec 08             	sub    $0x8,%esp
  801935:	68 27 57 80 00       	push   $0x805727
  80193a:	6a 0c                	push   $0xc
  80193c:	e8 e3 08 00 00       	call   802224 <cprintf_colored>
  801941:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801944:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801947:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194a:	01 d0                	add    %edx,%eax
  80194c:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80194f:	75 09                	jne    80195a <_main+0x26c>
  801951:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801958:	eb 15                	jmp    80196f <_main+0x281>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  80195a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80195d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801960:	01 d0                	add    %edx,%eax
  801962:	48                   	dec    %eax
  801963:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801966:	75 07                	jne    80196f <_main+0x281>
  801968:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	//z: Writable
	freeFrames = sys_calculate_free_frames() ;
  80196f:	e8 00 21 00 00       	call   803a74 <sys_calculate_free_frames>
  801974:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801977:	e8 43 21 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  80197c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	z = smalloc("z", 4, 1);
  80197f:	83 ec 04             	sub    $0x4,%esp
  801982:	6a 01                	push   $0x1
  801984:	6a 04                	push   $0x4
  801986:	68 e1 57 80 00       	push   $0x8057e1
  80198b:	e8 bd 1d 00 00       	call   80374d <smalloc>
  801990:	83 c4 10             	add    $0x10,%esp
  801993:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if (z != (uint32*)(pagealloc_start + 2 * PAGE_SIZE)) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  801996:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801999:	05 00 20 00 00       	add    $0x2000,%eax
  80199e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019a1:	74 19                	je     8019bc <_main+0x2ce>
  8019a3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019aa:	83 ec 08             	sub    $0x8,%esp
  8019ad:	68 24 56 80 00       	push   $0x805624
  8019b2:	6a 0c                	push   $0xc
  8019b4:	e8 6b 08 00 00       	call   802224 <cprintf_colored>
  8019b9:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8019bc:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8019c3:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8019c6:	e8 a9 20 00 00       	call   803a74 <sys_calculate_free_frames>
  8019cb:	29 c3                	sub    %eax,%ebx
  8019cd:	89 d8                	mov    %ebx,%eax
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages))
  8019d2:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8019d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019d8:	01 d0                	add    %edx,%eax
  8019da:	83 ec 04             	sub    $0x4,%esp
  8019dd:	50                   	push   %eax
  8019de:	ff 75 d8             	pushl  -0x28(%ebp)
  8019e1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019e4:	e8 4f e6 ff ff       	call   800038 <inRange>
  8019e9:	83 c4 10             	add    $0x10,%esp
  8019ec:	85 c0                	test   %eax,%eax
  8019ee:	75 26                	jne    801a16 <_main+0x328>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  8019f0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019f7:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8019fa:	e8 75 20 00 00       	call   803a74 <sys_calculate_free_frames>
  8019ff:	29 c3                	sub    %eax,%ebx
  801a01:	89 d8                	mov    %ebx,%eax
  801a03:	ff 75 d8             	pushl  -0x28(%ebp)
  801a06:	50                   	push   %eax
  801a07:	68 48 57 80 00       	push   $0x805748
  801a0c:	6a 0c                	push   $0xc
  801a0e:	e8 11 08 00 00       	call   802224 <cprintf_colored>
  801a13:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a16:	e8 a4 20 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801a1b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a1e:	74 19                	je     801a39 <_main+0x34b>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801a20:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a27:	83 ec 08             	sub    $0x8,%esp
  801a2a:	68 27 57 80 00       	push   $0x805727
  801a2f:	6a 0c                	push   $0xc
  801a31:	e8 ee 07 00 00       	call   802224 <cprintf_colored>
  801a36:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a39:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a3f:	01 d0                	add    %edx,%eax
  801a41:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a44:	75 09                	jne    801a4f <_main+0x361>
  801a46:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801a4d:	eb 15                	jmp    801a64 <_main+0x376>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801a4f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a55:	01 d0                	add    %edx,%eax
  801a57:	48                   	dec    %eax
  801a58:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a5b:	75 07                	jne    801a64 <_main+0x376>
  801a5d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801a64:	a1 38 72 94 00       	mov    0x947238,%eax
  801a69:	8b 80 2c 0f 00 00    	mov    0xf2c(%eax),%eax
  801a6f:	83 f8 03             	cmp    $0x3,%eax
  801a72:	74 19                	je     801a8d <_main+0x39f>
	{
		is_correct = 0;
  801a74:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801a7b:	83 ec 08             	sub    $0x8,%esp
  801a7e:	68 e4 57 80 00       	push   $0x8057e4
  801a83:	6a 0c                	push   $0xc
  801a85:	e8 9a 07 00 00       	call   802224 <cprintf_colored>
  801a8a:	83 c4 10             	add    $0x10,%esp
	}

	if (is_correct)	eval+=25;
  801a8d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a91:	74 04                	je     801a97 <_main+0x3a9>
  801a93:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801a97:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	*x = 10 ;
  801a9e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801aa1:	c7 00 0a 00 00 00    	movl   $0xa,(%eax)
	*y = 20 ;
  801aa7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801aaa:	c7 00 14 00 00 00    	movl   $0x14,(%eax)

	int id1, id2, id3;
	id1 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  801ab0:	a1 38 72 94 00       	mov    0x947238,%eax
  801ab5:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801abb:	a1 38 72 94 00       	mov    0x947238,%eax
  801ac0:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801ac6:	a1 38 72 94 00       	mov    0x947238,%eax
  801acb:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801ad1:	51                   	push   %ecx
  801ad2:	52                   	push   %edx
  801ad3:	50                   	push   %eax
  801ad4:	68 0f 58 80 00       	push   $0x80580f
  801ad9:	e8 f0 20 00 00       	call   803bce <sys_create_env>
  801ade:	83 c4 10             	add    $0x10,%esp
  801ae1:	89 45 c8             	mov    %eax,-0x38(%ebp)
	id2 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801ae4:	a1 38 72 94 00       	mov    0x947238,%eax
  801ae9:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801aef:	a1 38 72 94 00       	mov    0x947238,%eax
  801af4:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801afa:	a1 38 72 94 00       	mov    0x947238,%eax
  801aff:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801b05:	51                   	push   %ecx
  801b06:	52                   	push   %edx
  801b07:	50                   	push   %eax
  801b08:	68 0f 58 80 00       	push   $0x80580f
  801b0d:	e8 bc 20 00 00       	call   803bce <sys_create_env>
  801b12:	83 c4 10             	add    $0x10,%esp
  801b15:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	id3 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801b18:	a1 38 72 94 00       	mov    0x947238,%eax
  801b1d:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801b23:	a1 38 72 94 00       	mov    0x947238,%eax
  801b28:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801b2e:	a1 38 72 94 00       	mov    0x947238,%eax
  801b33:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801b39:	51                   	push   %ecx
  801b3a:	52                   	push   %edx
  801b3b:	50                   	push   %eax
  801b3c:	68 0f 58 80 00       	push   $0x80580f
  801b41:	e8 88 20 00 00       	call   803bce <sys_create_env>
  801b46:	83 c4 10             	add    $0x10,%esp
  801b49:	89 45 c0             	mov    %eax,-0x40(%ebp)

	//to check that the slave environments completed successfully
	rsttst();
  801b4c:	e8 93 21 00 00       	call   803ce4 <rsttst>

	sys_run_env(id1);
  801b51:	83 ec 0c             	sub    $0xc,%esp
  801b54:	ff 75 c8             	pushl  -0x38(%ebp)
  801b57:	e8 90 20 00 00       	call   803bec <sys_run_env>
  801b5c:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id2);
  801b5f:	83 ec 0c             	sub    $0xc,%esp
  801b62:	ff 75 c4             	pushl  -0x3c(%ebp)
  801b65:	e8 82 20 00 00       	call   803bec <sys_run_env>
  801b6a:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id3);
  801b6d:	83 ec 0c             	sub    $0xc,%esp
  801b70:	ff 75 c0             	pushl  -0x40(%ebp)
  801b73:	e8 74 20 00 00       	call   803bec <sys_run_env>
  801b78:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environments completed successfully
	while (gettst()!=3) ;// panic("test failed");
  801b7b:	90                   	nop
  801b7c:	e8 dd 21 00 00       	call   803d5e <gettst>
  801b81:	83 f8 03             	cmp    $0x3,%eax
  801b84:	75 f6                	jne    801b7c <_main+0x48e>

	if (*z != 30)
  801b86:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b89:	8b 00                	mov    (%eax),%eax
  801b8b:	83 f8 1e             	cmp    $0x1e,%eax
  801b8e:	74 19                	je     801ba9 <_main+0x4bb>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801b90:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b97:	83 ec 08             	sub    $0x8,%esp
  801b9a:	68 1c 58 80 00       	push   $0x80581c
  801b9f:	6a 0c                	push   $0xc
  801ba1:	e8 7e 06 00 00       	call   802224 <cprintf_colored>
  801ba6:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801ba9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bad:	74 04                	je     801bb3 <_main+0x4c5>
  801baf:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801bb3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	atomic_cprintf("\n%@Now, attempting to write a ReadOnly variable\n\n\n");
  801bba:	83 ec 0c             	sub    $0xc,%esp
  801bbd:	68 6c 58 80 00       	push   $0x80586c
  801bc2:	e8 a2 06 00 00       	call   802269 <atomic_cprintf>
  801bc7:	83 c4 10             	add    $0x10,%esp

	id1 = sys_create_env("shr2Slave2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  801bca:	a1 38 72 94 00       	mov    0x947238,%eax
  801bcf:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  801bd5:	a1 38 72 94 00       	mov    0x947238,%eax
  801bda:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  801be0:	a1 38 72 94 00       	mov    0x947238,%eax
  801be5:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801beb:	51                   	push   %ecx
  801bec:	52                   	push   %edx
  801bed:	50                   	push   %eax
  801bee:	68 9f 58 80 00       	push   $0x80589f
  801bf3:	e8 d6 1f 00 00       	call   803bce <sys_create_env>
  801bf8:	83 c4 10             	add    $0x10,%esp
  801bfb:	89 45 c8             	mov    %eax,-0x38(%ebp)

	sys_run_env(id1);
  801bfe:	83 ec 0c             	sub    $0xc,%esp
  801c01:	ff 75 c8             	pushl  -0x38(%ebp)
  801c04:	e8 e3 1f 00 00       	call   803bec <sys_run_env>
  801c09:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environment edits the z variable
	while (gettst() != 4) ;
  801c0c:	90                   	nop
  801c0d:	e8 4c 21 00 00       	call   803d5e <gettst>
  801c12:	83 f8 04             	cmp    $0x4,%eax
  801c15:	75 f6                	jne    801c0d <_main+0x51f>


	if (*z != 50)
  801c17:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c1a:	8b 00                	mov    (%eax),%eax
  801c1c:	83 f8 32             	cmp    $0x32,%eax
  801c1f:	74 19                	je     801c3a <_main+0x54c>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801c21:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c28:	83 ec 08             	sub    $0x8,%esp
  801c2b:	68 1c 58 80 00       	push   $0x80581c
  801c30:	6a 0c                	push   $0xc
  801c32:	e8 ed 05 00 00       	call   802224 <cprintf_colored>
  801c37:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801c3a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c3e:	74 04                	je     801c44 <_main+0x556>
  801c40:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801c44:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	//Signal slave2
	inctst();
  801c4b:	e8 f4 20 00 00       	call   803d44 <inctst>

	//to ensure that the slave environment attempt to edit the x variable
	while (gettst()!=6) ;// panic("test failed");
  801c50:	90                   	nop
  801c51:	e8 08 21 00 00       	call   803d5e <gettst>
  801c56:	83 f8 06             	cmp    $0x6,%eax
  801c59:	75 f6                	jne    801c51 <_main+0x563>

	if (*x != 10)
  801c5b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c5e:	8b 00                	mov    (%eax),%eax
  801c60:	83 f8 0a             	cmp    $0xa,%eax
  801c63:	74 19                	je     801c7e <_main+0x590>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801c65:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c6c:	83 ec 08             	sub    $0x8,%esp
  801c6f:	68 1c 58 80 00       	push   $0x80581c
  801c74:	6a 0c                	push   $0xc
  801c76:	e8 a9 05 00 00       	call   802224 <cprintf_colored>
  801c7b:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801c7e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c82:	74 04                	je     801c88 <_main+0x59a>
  801c84:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801c88:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "\n\n%~Test of Shared Variables [Create & Get] completed. Eval = %d%%\n\n", eval);
  801c8f:	83 ec 04             	sub    $0x4,%esp
  801c92:	ff 75 f4             	pushl  -0xc(%ebp)
  801c95:	68 ac 58 80 00       	push   $0x8058ac
  801c9a:	6a 0a                	push   $0xa
  801c9c:	e8 83 05 00 00       	call   802224 <cprintf_colored>
  801ca1:	83 c4 10             	add    $0x10,%esp
	return;
  801ca4:	90                   	nop
}
  801ca5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ca8:	5b                   	pop    %ebx
  801ca9:	5e                   	pop    %esi
  801caa:	5d                   	pop    %ebp
  801cab:	c3                   	ret    

00801cac <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801cac:	55                   	push   %ebp
  801cad:	89 e5                	mov    %esp,%ebp
  801caf:	57                   	push   %edi
  801cb0:	56                   	push   %esi
  801cb1:	53                   	push   %ebx
  801cb2:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801cb8:	e8 7f 1f 00 00       	call   803c3c <sys_getenvindex>
  801cbd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801cc0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cc3:	89 d0                	mov    %edx,%eax
  801cc5:	c1 e0 03             	shl    $0x3,%eax
  801cc8:	01 d0                	add    %edx,%eax
  801cca:	c1 e0 07             	shl    $0x7,%eax
  801ccd:	01 d0                	add    %edx,%eax
  801ccf:	c1 e0 02             	shl    $0x2,%eax
  801cd2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801cd7:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801cdc:	a1 38 72 94 00       	mov    0x947238,%eax
  801ce1:	8a 40 18             	mov    0x18(%eax),%al
  801ce4:	84 c0                	test   %al,%al
  801ce6:	74 0d                	je     801cf5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801ce8:	a1 38 72 94 00       	mov    0x947238,%eax
  801ced:	83 c0 18             	add    $0x18,%eax
  801cf0:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cf9:	7e 0a                	jle    801d05 <libmain+0x59>
		binaryname = argv[0];
  801cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfe:	8b 00                	mov    (%eax),%eax
  801d00:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  801d05:	83 ec 08             	sub    $0x8,%esp
  801d08:	ff 75 0c             	pushl  0xc(%ebp)
  801d0b:	ff 75 08             	pushl  0x8(%ebp)
  801d0e:	e8 db f9 ff ff       	call   8016ee <_main>
  801d13:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801d16:	a1 00 70 80 00       	mov    0x807000,%eax
  801d1b:	85 c0                	test   %eax,%eax
  801d1d:	0f 84 d4 01 00 00    	je     801ef7 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801d23:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801d29:	bb 6f 5a 80 00       	mov    $0x805a6f,%ebx
  801d2e:	ba 0e 00 00 00       	mov    $0xe,%edx
  801d33:	89 c7                	mov    %eax,%edi
  801d35:	89 de                	mov    %ebx,%esi
  801d37:	89 d1                	mov    %edx,%ecx
  801d39:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801d3b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801d41:	b9 56 00 00 00       	mov    $0x56,%ecx
  801d46:	b0 00                	mov    $0x0,%al
  801d48:	89 d7                	mov    %edx,%edi
  801d4a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801d4c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801d53:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801d56:	83 ec 08             	sub    $0x8,%esp
  801d59:	50                   	push   %eax
  801d5a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801d60:	50                   	push   %eax
  801d61:	e8 d6 20 00 00       	call   803e3c <sys_utilities>
  801d66:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801d69:	e8 56 1c 00 00       	call   8039c4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801d6e:	83 ec 0c             	sub    $0xc,%esp
  801d71:	68 0c 59 80 00       	push   $0x80590c
  801d76:	e8 7c 04 00 00       	call   8021f7 <cprintf>
  801d7b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801d7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d81:	85 c0                	test   %eax,%eax
  801d83:	74 58                	je     801ddd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801d85:	e8 d0 20 00 00       	call   803e5a <sys_get_optimal_num_faults>
  801d8a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801d8d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801d93:	bb d3 5a 80 00       	mov    $0x805ad3,%ebx
  801d98:	ba 11 00 00 00       	mov    $0x11,%edx
  801d9d:	89 c7                	mov    %eax,%edi
  801d9f:	89 de                	mov    %ebx,%esi
  801da1:	89 d1                	mov    %edx,%ecx
  801da3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801da5:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801da8:	b9 53 00 00 00       	mov    $0x53,%ecx
  801dad:	b0 00                	mov    $0x0,%al
  801daf:	89 d7                	mov    %edx,%edi
  801db1:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801db3:	83 ec 08             	sub    $0x8,%esp
  801db6:	ff 75 dc             	pushl  -0x24(%ebp)
  801db9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801dbf:	50                   	push   %eax
  801dc0:	e8 77 20 00 00       	call   803e3c <sys_utilities>
  801dc5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801dc8:	83 ec 08             	sub    $0x8,%esp
  801dcb:	ff 75 dc             	pushl  -0x24(%ebp)
  801dce:	68 34 59 80 00       	push   $0x805934
  801dd3:	e8 1f 04 00 00       	call   8021f7 <cprintf>
  801dd8:	83 c4 10             	add    $0x10,%esp
  801ddb:	eb 59                	jmp    801e36 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801ddd:	a1 38 72 94 00       	mov    0x947238,%eax
  801de2:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801de8:	a1 38 72 94 00       	mov    0x947238,%eax
  801ded:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801df3:	83 ec 04             	sub    $0x4,%esp
  801df6:	52                   	push   %edx
  801df7:	50                   	push   %eax
  801df8:	68 58 59 80 00       	push   $0x805958
  801dfd:	e8 f5 03 00 00       	call   8021f7 <cprintf>
  801e02:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801e05:	a1 38 72 94 00       	mov    0x947238,%eax
  801e0a:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801e10:	a1 38 72 94 00       	mov    0x947238,%eax
  801e15:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801e1b:	a1 38 72 94 00       	mov    0x947238,%eax
  801e20:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801e26:	51                   	push   %ecx
  801e27:	52                   	push   %edx
  801e28:	50                   	push   %eax
  801e29:	68 84 59 80 00       	push   $0x805984
  801e2e:	e8 c4 03 00 00       	call   8021f7 <cprintf>
  801e33:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801e36:	a1 38 72 94 00       	mov    0x947238,%eax
  801e3b:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801e41:	83 ec 08             	sub    $0x8,%esp
  801e44:	50                   	push   %eax
  801e45:	68 e1 59 80 00       	push   $0x8059e1
  801e4a:	e8 a8 03 00 00       	call   8021f7 <cprintf>
  801e4f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801e52:	83 ec 0c             	sub    $0xc,%esp
  801e55:	68 fa 59 80 00       	push   $0x8059fa
  801e5a:	e8 98 03 00 00       	call   8021f7 <cprintf>
  801e5f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e62:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801e69:	eb 29                	jmp    801e94 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801e6b:	a1 38 72 94 00       	mov    0x947238,%eax
  801e70:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e73:	81 c2 74 04 00 00    	add    $0x474,%edx
  801e79:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801e7d:	83 ec 04             	sub    $0x4,%esp
  801e80:	50                   	push   %eax
  801e81:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e84:	68 16 5a 80 00       	push   $0x805a16
  801e89:	e8 69 03 00 00       	call   8021f7 <cprintf>
  801e8e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e91:	ff 45 e4             	incl   -0x1c(%ebp)
  801e94:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e98:	7e d1                	jle    801e6b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801e9a:	83 ec 0c             	sub    $0xc,%esp
  801e9d:	68 25 5a 80 00       	push   $0x805a25
  801ea2:	e8 50 03 00 00       	call   8021f7 <cprintf>
  801ea7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801eaa:	a1 38 72 94 00       	mov    0x947238,%eax
  801eaf:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801eb5:	83 ec 08             	sub    $0x8,%esp
  801eb8:	50                   	push   %eax
  801eb9:	68 2c 5a 80 00       	push   $0x805a2c
  801ebe:	e8 34 03 00 00       	call   8021f7 <cprintf>
  801ec3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801ec6:	a1 38 72 94 00       	mov    0x947238,%eax
  801ecb:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  801ed1:	83 ec 08             	sub    $0x8,%esp
  801ed4:	50                   	push   %eax
  801ed5:	68 4c 5a 80 00       	push   $0x805a4c
  801eda:	e8 18 03 00 00       	call   8021f7 <cprintf>
  801edf:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ee2:	83 ec 0c             	sub    $0xc,%esp
  801ee5:	68 0c 59 80 00       	push   $0x80590c
  801eea:	e8 08 03 00 00       	call   8021f7 <cprintf>
  801eef:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ef2:	e8 e7 1a 00 00       	call   8039de <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ef7:	e8 1f 00 00 00       	call   801f1b <exit>
}
  801efc:	90                   	nop
  801efd:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801f00:	5b                   	pop    %ebx
  801f01:	5e                   	pop    %esi
  801f02:	5f                   	pop    %edi
  801f03:	5d                   	pop    %ebp
  801f04:	c3                   	ret    

00801f05 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801f05:	55                   	push   %ebp
  801f06:	89 e5                	mov    %esp,%ebp
  801f08:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801f0b:	83 ec 0c             	sub    $0xc,%esp
  801f0e:	6a 00                	push   $0x0
  801f10:	e8 f3 1c 00 00       	call   803c08 <sys_destroy_env>
  801f15:	83 c4 10             	add    $0x10,%esp
}
  801f18:	90                   	nop
  801f19:	c9                   	leave  
  801f1a:	c3                   	ret    

00801f1b <exit>:

void
exit(void)
{
  801f1b:	55                   	push   %ebp
  801f1c:	89 e5                	mov    %esp,%ebp
  801f1e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801f21:	e8 48 1d 00 00       	call   803c6e <sys_exit_env>
}
  801f26:	90                   	nop
  801f27:	c9                   	leave  
  801f28:	c3                   	ret    

00801f29 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801f29:	55                   	push   %ebp
  801f2a:	89 e5                	mov    %esp,%ebp
  801f2c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801f2f:	8d 45 10             	lea    0x10(%ebp),%eax
  801f32:	83 c0 04             	add    $0x4,%eax
  801f35:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801f38:	a1 28 73 94 00       	mov    0x947328,%eax
  801f3d:	85 c0                	test   %eax,%eax
  801f3f:	74 16                	je     801f57 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801f41:	a1 28 73 94 00       	mov    0x947328,%eax
  801f46:	83 ec 08             	sub    $0x8,%esp
  801f49:	50                   	push   %eax
  801f4a:	68 38 5b 80 00       	push   $0x805b38
  801f4f:	e8 a3 02 00 00       	call   8021f7 <cprintf>
  801f54:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801f57:	a1 04 70 80 00       	mov    0x807004,%eax
  801f5c:	83 ec 0c             	sub    $0xc,%esp
  801f5f:	ff 75 0c             	pushl  0xc(%ebp)
  801f62:	ff 75 08             	pushl  0x8(%ebp)
  801f65:	50                   	push   %eax
  801f66:	68 40 5b 80 00       	push   $0x805b40
  801f6b:	6a 74                	push   $0x74
  801f6d:	e8 b2 02 00 00       	call   802224 <cprintf_colored>
  801f72:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801f75:	8b 45 10             	mov    0x10(%ebp),%eax
  801f78:	83 ec 08             	sub    $0x8,%esp
  801f7b:	ff 75 f4             	pushl  -0xc(%ebp)
  801f7e:	50                   	push   %eax
  801f7f:	e8 04 02 00 00       	call   802188 <vcprintf>
  801f84:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801f87:	83 ec 08             	sub    $0x8,%esp
  801f8a:	6a 00                	push   $0x0
  801f8c:	68 68 5b 80 00       	push   $0x805b68
  801f91:	e8 f2 01 00 00       	call   802188 <vcprintf>
  801f96:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801f99:	e8 7d ff ff ff       	call   801f1b <exit>

	// should not return here
	while (1) ;
  801f9e:	eb fe                	jmp    801f9e <_panic+0x75>

00801fa0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801fa0:	55                   	push   %ebp
  801fa1:	89 e5                	mov    %esp,%ebp
  801fa3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801fa6:	a1 38 72 94 00       	mov    0x947238,%eax
  801fab:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801fb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fb4:	39 c2                	cmp    %eax,%edx
  801fb6:	74 14                	je     801fcc <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801fb8:	83 ec 04             	sub    $0x4,%esp
  801fbb:	68 6c 5b 80 00       	push   $0x805b6c
  801fc0:	6a 26                	push   $0x26
  801fc2:	68 b8 5b 80 00       	push   $0x805bb8
  801fc7:	e8 5d ff ff ff       	call   801f29 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801fcc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801fd3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801fda:	e9 c5 00 00 00       	jmp    8020a4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801fdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fe2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fec:	01 d0                	add    %edx,%eax
  801fee:	8b 00                	mov    (%eax),%eax
  801ff0:	85 c0                	test   %eax,%eax
  801ff2:	75 08                	jne    801ffc <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801ff4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801ff7:	e9 a5 00 00 00       	jmp    8020a1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ffc:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802003:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80200a:	eb 69                	jmp    802075 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80200c:	a1 38 72 94 00       	mov    0x947238,%eax
  802011:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802017:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80201a:	89 d0                	mov    %edx,%eax
  80201c:	01 c0                	add    %eax,%eax
  80201e:	01 d0                	add    %edx,%eax
  802020:	c1 e0 03             	shl    $0x3,%eax
  802023:	01 c8                	add    %ecx,%eax
  802025:	8a 40 04             	mov    0x4(%eax),%al
  802028:	84 c0                	test   %al,%al
  80202a:	75 46                	jne    802072 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80202c:	a1 38 72 94 00       	mov    0x947238,%eax
  802031:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802037:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80203a:	89 d0                	mov    %edx,%eax
  80203c:	01 c0                	add    %eax,%eax
  80203e:	01 d0                	add    %edx,%eax
  802040:	c1 e0 03             	shl    $0x3,%eax
  802043:	01 c8                	add    %ecx,%eax
  802045:	8b 00                	mov    (%eax),%eax
  802047:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80204a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80204d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802052:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802054:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802057:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80205e:	8b 45 08             	mov    0x8(%ebp),%eax
  802061:	01 c8                	add    %ecx,%eax
  802063:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802065:	39 c2                	cmp    %eax,%edx
  802067:	75 09                	jne    802072 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802069:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802070:	eb 15                	jmp    802087 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802072:	ff 45 e8             	incl   -0x18(%ebp)
  802075:	a1 38 72 94 00       	mov    0x947238,%eax
  80207a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802080:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802083:	39 c2                	cmp    %eax,%edx
  802085:	77 85                	ja     80200c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802087:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80208b:	75 14                	jne    8020a1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80208d:	83 ec 04             	sub    $0x4,%esp
  802090:	68 c4 5b 80 00       	push   $0x805bc4
  802095:	6a 3a                	push   $0x3a
  802097:	68 b8 5b 80 00       	push   $0x805bb8
  80209c:	e8 88 fe ff ff       	call   801f29 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8020a1:	ff 45 f0             	incl   -0x10(%ebp)
  8020a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8020aa:	0f 8c 2f ff ff ff    	jl     801fdf <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8020b0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020b7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8020be:	eb 26                	jmp    8020e6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8020c0:	a1 38 72 94 00       	mov    0x947238,%eax
  8020c5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8020cb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8020ce:	89 d0                	mov    %edx,%eax
  8020d0:	01 c0                	add    %eax,%eax
  8020d2:	01 d0                	add    %edx,%eax
  8020d4:	c1 e0 03             	shl    $0x3,%eax
  8020d7:	01 c8                	add    %ecx,%eax
  8020d9:	8a 40 04             	mov    0x4(%eax),%al
  8020dc:	3c 01                	cmp    $0x1,%al
  8020de:	75 03                	jne    8020e3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8020e0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020e3:	ff 45 e0             	incl   -0x20(%ebp)
  8020e6:	a1 38 72 94 00       	mov    0x947238,%eax
  8020eb:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8020f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020f4:	39 c2                	cmp    %eax,%edx
  8020f6:	77 c8                	ja     8020c0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8020f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020fb:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8020fe:	74 14                	je     802114 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802100:	83 ec 04             	sub    $0x4,%esp
  802103:	68 18 5c 80 00       	push   $0x805c18
  802108:	6a 44                	push   $0x44
  80210a:	68 b8 5b 80 00       	push   $0x805bb8
  80210f:	e8 15 fe ff ff       	call   801f29 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802114:	90                   	nop
  802115:	c9                   	leave  
  802116:	c3                   	ret    

00802117 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  802117:	55                   	push   %ebp
  802118:	89 e5                	mov    %esp,%ebp
  80211a:	53                   	push   %ebx
  80211b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80211e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802121:	8b 00                	mov    (%eax),%eax
  802123:	8d 48 01             	lea    0x1(%eax),%ecx
  802126:	8b 55 0c             	mov    0xc(%ebp),%edx
  802129:	89 0a                	mov    %ecx,(%edx)
  80212b:	8b 55 08             	mov    0x8(%ebp),%edx
  80212e:	88 d1                	mov    %dl,%cl
  802130:	8b 55 0c             	mov    0xc(%ebp),%edx
  802133:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  802137:	8b 45 0c             	mov    0xc(%ebp),%eax
  80213a:	8b 00                	mov    (%eax),%eax
  80213c:	3d ff 00 00 00       	cmp    $0xff,%eax
  802141:	75 30                	jne    802173 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  802143:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  802149:	a0 40 72 94 00       	mov    0x947240,%al
  80214e:	0f b6 c0             	movzbl %al,%eax
  802151:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802154:	8b 09                	mov    (%ecx),%ecx
  802156:	89 cb                	mov    %ecx,%ebx
  802158:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80215b:	83 c1 08             	add    $0x8,%ecx
  80215e:	52                   	push   %edx
  80215f:	50                   	push   %eax
  802160:	53                   	push   %ebx
  802161:	51                   	push   %ecx
  802162:	e8 19 18 00 00       	call   803980 <sys_cputs>
  802167:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80216a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80216d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802173:	8b 45 0c             	mov    0xc(%ebp),%eax
  802176:	8b 40 04             	mov    0x4(%eax),%eax
  802179:	8d 50 01             	lea    0x1(%eax),%edx
  80217c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80217f:	89 50 04             	mov    %edx,0x4(%eax)
}
  802182:	90                   	nop
  802183:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802186:	c9                   	leave  
  802187:	c3                   	ret    

00802188 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802188:	55                   	push   %ebp
  802189:	89 e5                	mov    %esp,%ebp
  80218b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802191:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802198:	00 00 00 
	b.cnt = 0;
  80219b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8021a2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8021a5:	ff 75 0c             	pushl  0xc(%ebp)
  8021a8:	ff 75 08             	pushl  0x8(%ebp)
  8021ab:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8021b1:	50                   	push   %eax
  8021b2:	68 17 21 80 00       	push   $0x802117
  8021b7:	e8 5a 02 00 00       	call   802416 <vprintfmt>
  8021bc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8021bf:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  8021c5:	a0 40 72 94 00       	mov    0x947240,%al
  8021ca:	0f b6 c0             	movzbl %al,%eax
  8021cd:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8021d3:	52                   	push   %edx
  8021d4:	50                   	push   %eax
  8021d5:	51                   	push   %ecx
  8021d6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8021dc:	83 c0 08             	add    $0x8,%eax
  8021df:	50                   	push   %eax
  8021e0:	e8 9b 17 00 00       	call   803980 <sys_cputs>
  8021e5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8021e8:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  8021ef:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8021f5:	c9                   	leave  
  8021f6:	c3                   	ret    

008021f7 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8021f7:	55                   	push   %ebp
  8021f8:	89 e5                	mov    %esp,%ebp
  8021fa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8021fd:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  802204:	8d 45 0c             	lea    0xc(%ebp),%eax
  802207:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80220a:	8b 45 08             	mov    0x8(%ebp),%eax
  80220d:	83 ec 08             	sub    $0x8,%esp
  802210:	ff 75 f4             	pushl  -0xc(%ebp)
  802213:	50                   	push   %eax
  802214:	e8 6f ff ff ff       	call   802188 <vcprintf>
  802219:	83 c4 10             	add    $0x10,%esp
  80221c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80221f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802222:	c9                   	leave  
  802223:	c3                   	ret    

00802224 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802224:	55                   	push   %ebp
  802225:	89 e5                	mov    %esp,%ebp
  802227:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80222a:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802231:	8b 45 08             	mov    0x8(%ebp),%eax
  802234:	c1 e0 08             	shl    $0x8,%eax
  802237:	a3 2c 73 94 00       	mov    %eax,0x94732c
	va_start(ap, fmt);
  80223c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80223f:	83 c0 04             	add    $0x4,%eax
  802242:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802245:	8b 45 0c             	mov    0xc(%ebp),%eax
  802248:	83 ec 08             	sub    $0x8,%esp
  80224b:	ff 75 f4             	pushl  -0xc(%ebp)
  80224e:	50                   	push   %eax
  80224f:	e8 34 ff ff ff       	call   802188 <vcprintf>
  802254:	83 c4 10             	add    $0x10,%esp
  802257:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80225a:	c7 05 2c 73 94 00 00 	movl   $0x700,0x94732c
  802261:	07 00 00 

	return cnt;
  802264:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802267:	c9                   	leave  
  802268:	c3                   	ret    

00802269 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802269:	55                   	push   %ebp
  80226a:	89 e5                	mov    %esp,%ebp
  80226c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80226f:	e8 50 17 00 00       	call   8039c4 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802274:	8d 45 0c             	lea    0xc(%ebp),%eax
  802277:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80227a:	8b 45 08             	mov    0x8(%ebp),%eax
  80227d:	83 ec 08             	sub    $0x8,%esp
  802280:	ff 75 f4             	pushl  -0xc(%ebp)
  802283:	50                   	push   %eax
  802284:	e8 ff fe ff ff       	call   802188 <vcprintf>
  802289:	83 c4 10             	add    $0x10,%esp
  80228c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80228f:	e8 4a 17 00 00       	call   8039de <sys_unlock_cons>
	return cnt;
  802294:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802297:	c9                   	leave  
  802298:	c3                   	ret    

00802299 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
  80229c:	53                   	push   %ebx
  80229d:	83 ec 14             	sub    $0x14,%esp
  8022a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8022a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8022a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8022ac:	8b 45 18             	mov    0x18(%ebp),%eax
  8022af:	ba 00 00 00 00       	mov    $0x0,%edx
  8022b4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8022b7:	77 55                	ja     80230e <printnum+0x75>
  8022b9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8022bc:	72 05                	jb     8022c3 <printnum+0x2a>
  8022be:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8022c1:	77 4b                	ja     80230e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8022c3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8022c6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8022c9:	8b 45 18             	mov    0x18(%ebp),%eax
  8022cc:	ba 00 00 00 00       	mov    $0x0,%edx
  8022d1:	52                   	push   %edx
  8022d2:	50                   	push   %eax
  8022d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8022d6:	ff 75 f0             	pushl  -0x10(%ebp)
  8022d9:	e8 42 27 00 00       	call   804a20 <__udivdi3>
  8022de:	83 c4 10             	add    $0x10,%esp
  8022e1:	83 ec 04             	sub    $0x4,%esp
  8022e4:	ff 75 20             	pushl  0x20(%ebp)
  8022e7:	53                   	push   %ebx
  8022e8:	ff 75 18             	pushl  0x18(%ebp)
  8022eb:	52                   	push   %edx
  8022ec:	50                   	push   %eax
  8022ed:	ff 75 0c             	pushl  0xc(%ebp)
  8022f0:	ff 75 08             	pushl  0x8(%ebp)
  8022f3:	e8 a1 ff ff ff       	call   802299 <printnum>
  8022f8:	83 c4 20             	add    $0x20,%esp
  8022fb:	eb 1a                	jmp    802317 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8022fd:	83 ec 08             	sub    $0x8,%esp
  802300:	ff 75 0c             	pushl  0xc(%ebp)
  802303:	ff 75 20             	pushl  0x20(%ebp)
  802306:	8b 45 08             	mov    0x8(%ebp),%eax
  802309:	ff d0                	call   *%eax
  80230b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80230e:	ff 4d 1c             	decl   0x1c(%ebp)
  802311:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802315:	7f e6                	jg     8022fd <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802317:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80231a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80231f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802322:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802325:	53                   	push   %ebx
  802326:	51                   	push   %ecx
  802327:	52                   	push   %edx
  802328:	50                   	push   %eax
  802329:	e8 02 28 00 00       	call   804b30 <__umoddi3>
  80232e:	83 c4 10             	add    $0x10,%esp
  802331:	05 94 5e 80 00       	add    $0x805e94,%eax
  802336:	8a 00                	mov    (%eax),%al
  802338:	0f be c0             	movsbl %al,%eax
  80233b:	83 ec 08             	sub    $0x8,%esp
  80233e:	ff 75 0c             	pushl  0xc(%ebp)
  802341:	50                   	push   %eax
  802342:	8b 45 08             	mov    0x8(%ebp),%eax
  802345:	ff d0                	call   *%eax
  802347:	83 c4 10             	add    $0x10,%esp
}
  80234a:	90                   	nop
  80234b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80234e:	c9                   	leave  
  80234f:	c3                   	ret    

00802350 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802350:	55                   	push   %ebp
  802351:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802353:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802357:	7e 1c                	jle    802375 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802359:	8b 45 08             	mov    0x8(%ebp),%eax
  80235c:	8b 00                	mov    (%eax),%eax
  80235e:	8d 50 08             	lea    0x8(%eax),%edx
  802361:	8b 45 08             	mov    0x8(%ebp),%eax
  802364:	89 10                	mov    %edx,(%eax)
  802366:	8b 45 08             	mov    0x8(%ebp),%eax
  802369:	8b 00                	mov    (%eax),%eax
  80236b:	83 e8 08             	sub    $0x8,%eax
  80236e:	8b 50 04             	mov    0x4(%eax),%edx
  802371:	8b 00                	mov    (%eax),%eax
  802373:	eb 40                	jmp    8023b5 <getuint+0x65>
	else if (lflag)
  802375:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802379:	74 1e                	je     802399 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80237b:	8b 45 08             	mov    0x8(%ebp),%eax
  80237e:	8b 00                	mov    (%eax),%eax
  802380:	8d 50 04             	lea    0x4(%eax),%edx
  802383:	8b 45 08             	mov    0x8(%ebp),%eax
  802386:	89 10                	mov    %edx,(%eax)
  802388:	8b 45 08             	mov    0x8(%ebp),%eax
  80238b:	8b 00                	mov    (%eax),%eax
  80238d:	83 e8 04             	sub    $0x4,%eax
  802390:	8b 00                	mov    (%eax),%eax
  802392:	ba 00 00 00 00       	mov    $0x0,%edx
  802397:	eb 1c                	jmp    8023b5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802399:	8b 45 08             	mov    0x8(%ebp),%eax
  80239c:	8b 00                	mov    (%eax),%eax
  80239e:	8d 50 04             	lea    0x4(%eax),%edx
  8023a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a4:	89 10                	mov    %edx,(%eax)
  8023a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a9:	8b 00                	mov    (%eax),%eax
  8023ab:	83 e8 04             	sub    $0x4,%eax
  8023ae:	8b 00                	mov    (%eax),%eax
  8023b0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8023b5:	5d                   	pop    %ebp
  8023b6:	c3                   	ret    

008023b7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8023b7:	55                   	push   %ebp
  8023b8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023ba:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023be:	7e 1c                	jle    8023dc <getint+0x25>
		return va_arg(*ap, long long);
  8023c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c3:	8b 00                	mov    (%eax),%eax
  8023c5:	8d 50 08             	lea    0x8(%eax),%edx
  8023c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023cb:	89 10                	mov    %edx,(%eax)
  8023cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d0:	8b 00                	mov    (%eax),%eax
  8023d2:	83 e8 08             	sub    $0x8,%eax
  8023d5:	8b 50 04             	mov    0x4(%eax),%edx
  8023d8:	8b 00                	mov    (%eax),%eax
  8023da:	eb 38                	jmp    802414 <getint+0x5d>
	else if (lflag)
  8023dc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023e0:	74 1a                	je     8023fc <getint+0x45>
		return va_arg(*ap, long);
  8023e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e5:	8b 00                	mov    (%eax),%eax
  8023e7:	8d 50 04             	lea    0x4(%eax),%edx
  8023ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ed:	89 10                	mov    %edx,(%eax)
  8023ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f2:	8b 00                	mov    (%eax),%eax
  8023f4:	83 e8 04             	sub    $0x4,%eax
  8023f7:	8b 00                	mov    (%eax),%eax
  8023f9:	99                   	cltd   
  8023fa:	eb 18                	jmp    802414 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8023fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ff:	8b 00                	mov    (%eax),%eax
  802401:	8d 50 04             	lea    0x4(%eax),%edx
  802404:	8b 45 08             	mov    0x8(%ebp),%eax
  802407:	89 10                	mov    %edx,(%eax)
  802409:	8b 45 08             	mov    0x8(%ebp),%eax
  80240c:	8b 00                	mov    (%eax),%eax
  80240e:	83 e8 04             	sub    $0x4,%eax
  802411:	8b 00                	mov    (%eax),%eax
  802413:	99                   	cltd   
}
  802414:	5d                   	pop    %ebp
  802415:	c3                   	ret    

00802416 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802416:	55                   	push   %ebp
  802417:	89 e5                	mov    %esp,%ebp
  802419:	56                   	push   %esi
  80241a:	53                   	push   %ebx
  80241b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80241e:	eb 17                	jmp    802437 <vprintfmt+0x21>
			if (ch == '\0')
  802420:	85 db                	test   %ebx,%ebx
  802422:	0f 84 c1 03 00 00    	je     8027e9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802428:	83 ec 08             	sub    $0x8,%esp
  80242b:	ff 75 0c             	pushl  0xc(%ebp)
  80242e:	53                   	push   %ebx
  80242f:	8b 45 08             	mov    0x8(%ebp),%eax
  802432:	ff d0                	call   *%eax
  802434:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802437:	8b 45 10             	mov    0x10(%ebp),%eax
  80243a:	8d 50 01             	lea    0x1(%eax),%edx
  80243d:	89 55 10             	mov    %edx,0x10(%ebp)
  802440:	8a 00                	mov    (%eax),%al
  802442:	0f b6 d8             	movzbl %al,%ebx
  802445:	83 fb 25             	cmp    $0x25,%ebx
  802448:	75 d6                	jne    802420 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80244a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80244e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802455:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80245c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802463:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80246a:	8b 45 10             	mov    0x10(%ebp),%eax
  80246d:	8d 50 01             	lea    0x1(%eax),%edx
  802470:	89 55 10             	mov    %edx,0x10(%ebp)
  802473:	8a 00                	mov    (%eax),%al
  802475:	0f b6 d8             	movzbl %al,%ebx
  802478:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80247b:	83 f8 5b             	cmp    $0x5b,%eax
  80247e:	0f 87 3d 03 00 00    	ja     8027c1 <vprintfmt+0x3ab>
  802484:	8b 04 85 b8 5e 80 00 	mov    0x805eb8(,%eax,4),%eax
  80248b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80248d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802491:	eb d7                	jmp    80246a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802493:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802497:	eb d1                	jmp    80246a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802499:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8024a0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024a3:	89 d0                	mov    %edx,%eax
  8024a5:	c1 e0 02             	shl    $0x2,%eax
  8024a8:	01 d0                	add    %edx,%eax
  8024aa:	01 c0                	add    %eax,%eax
  8024ac:	01 d8                	add    %ebx,%eax
  8024ae:	83 e8 30             	sub    $0x30,%eax
  8024b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8024b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8024b7:	8a 00                	mov    (%eax),%al
  8024b9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8024bc:	83 fb 2f             	cmp    $0x2f,%ebx
  8024bf:	7e 3e                	jle    8024ff <vprintfmt+0xe9>
  8024c1:	83 fb 39             	cmp    $0x39,%ebx
  8024c4:	7f 39                	jg     8024ff <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8024c6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8024c9:	eb d5                	jmp    8024a0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8024cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8024ce:	83 c0 04             	add    $0x4,%eax
  8024d1:	89 45 14             	mov    %eax,0x14(%ebp)
  8024d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8024d7:	83 e8 04             	sub    $0x4,%eax
  8024da:	8b 00                	mov    (%eax),%eax
  8024dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8024df:	eb 1f                	jmp    802500 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8024e1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024e5:	79 83                	jns    80246a <vprintfmt+0x54>
				width = 0;
  8024e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8024ee:	e9 77 ff ff ff       	jmp    80246a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8024f3:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8024fa:	e9 6b ff ff ff       	jmp    80246a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8024ff:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802500:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802504:	0f 89 60 ff ff ff    	jns    80246a <vprintfmt+0x54>
				width = precision, precision = -1;
  80250a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80250d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802510:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802517:	e9 4e ff ff ff       	jmp    80246a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80251c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80251f:	e9 46 ff ff ff       	jmp    80246a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802524:	8b 45 14             	mov    0x14(%ebp),%eax
  802527:	83 c0 04             	add    $0x4,%eax
  80252a:	89 45 14             	mov    %eax,0x14(%ebp)
  80252d:	8b 45 14             	mov    0x14(%ebp),%eax
  802530:	83 e8 04             	sub    $0x4,%eax
  802533:	8b 00                	mov    (%eax),%eax
  802535:	83 ec 08             	sub    $0x8,%esp
  802538:	ff 75 0c             	pushl  0xc(%ebp)
  80253b:	50                   	push   %eax
  80253c:	8b 45 08             	mov    0x8(%ebp),%eax
  80253f:	ff d0                	call   *%eax
  802541:	83 c4 10             	add    $0x10,%esp
			break;
  802544:	e9 9b 02 00 00       	jmp    8027e4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802549:	8b 45 14             	mov    0x14(%ebp),%eax
  80254c:	83 c0 04             	add    $0x4,%eax
  80254f:	89 45 14             	mov    %eax,0x14(%ebp)
  802552:	8b 45 14             	mov    0x14(%ebp),%eax
  802555:	83 e8 04             	sub    $0x4,%eax
  802558:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80255a:	85 db                	test   %ebx,%ebx
  80255c:	79 02                	jns    802560 <vprintfmt+0x14a>
				err = -err;
  80255e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802560:	83 fb 64             	cmp    $0x64,%ebx
  802563:	7f 0b                	jg     802570 <vprintfmt+0x15a>
  802565:	8b 34 9d 00 5d 80 00 	mov    0x805d00(,%ebx,4),%esi
  80256c:	85 f6                	test   %esi,%esi
  80256e:	75 19                	jne    802589 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802570:	53                   	push   %ebx
  802571:	68 a5 5e 80 00       	push   $0x805ea5
  802576:	ff 75 0c             	pushl  0xc(%ebp)
  802579:	ff 75 08             	pushl  0x8(%ebp)
  80257c:	e8 70 02 00 00       	call   8027f1 <printfmt>
  802581:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802584:	e9 5b 02 00 00       	jmp    8027e4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802589:	56                   	push   %esi
  80258a:	68 ae 5e 80 00       	push   $0x805eae
  80258f:	ff 75 0c             	pushl  0xc(%ebp)
  802592:	ff 75 08             	pushl  0x8(%ebp)
  802595:	e8 57 02 00 00       	call   8027f1 <printfmt>
  80259a:	83 c4 10             	add    $0x10,%esp
			break;
  80259d:	e9 42 02 00 00       	jmp    8027e4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8025a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8025a5:	83 c0 04             	add    $0x4,%eax
  8025a8:	89 45 14             	mov    %eax,0x14(%ebp)
  8025ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ae:	83 e8 04             	sub    $0x4,%eax
  8025b1:	8b 30                	mov    (%eax),%esi
  8025b3:	85 f6                	test   %esi,%esi
  8025b5:	75 05                	jne    8025bc <vprintfmt+0x1a6>
				p = "(null)";
  8025b7:	be b1 5e 80 00       	mov    $0x805eb1,%esi
			if (width > 0 && padc != '-')
  8025bc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025c0:	7e 6d                	jle    80262f <vprintfmt+0x219>
  8025c2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8025c6:	74 67                	je     80262f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8025c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025cb:	83 ec 08             	sub    $0x8,%esp
  8025ce:	50                   	push   %eax
  8025cf:	56                   	push   %esi
  8025d0:	e8 1e 03 00 00       	call   8028f3 <strnlen>
  8025d5:	83 c4 10             	add    $0x10,%esp
  8025d8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8025db:	eb 16                	jmp    8025f3 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8025dd:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8025e1:	83 ec 08             	sub    $0x8,%esp
  8025e4:	ff 75 0c             	pushl  0xc(%ebp)
  8025e7:	50                   	push   %eax
  8025e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025eb:	ff d0                	call   *%eax
  8025ed:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8025f0:	ff 4d e4             	decl   -0x1c(%ebp)
  8025f3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025f7:	7f e4                	jg     8025dd <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8025f9:	eb 34                	jmp    80262f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8025fb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8025ff:	74 1c                	je     80261d <vprintfmt+0x207>
  802601:	83 fb 1f             	cmp    $0x1f,%ebx
  802604:	7e 05                	jle    80260b <vprintfmt+0x1f5>
  802606:	83 fb 7e             	cmp    $0x7e,%ebx
  802609:	7e 12                	jle    80261d <vprintfmt+0x207>
					putch('?', putdat);
  80260b:	83 ec 08             	sub    $0x8,%esp
  80260e:	ff 75 0c             	pushl  0xc(%ebp)
  802611:	6a 3f                	push   $0x3f
  802613:	8b 45 08             	mov    0x8(%ebp),%eax
  802616:	ff d0                	call   *%eax
  802618:	83 c4 10             	add    $0x10,%esp
  80261b:	eb 0f                	jmp    80262c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80261d:	83 ec 08             	sub    $0x8,%esp
  802620:	ff 75 0c             	pushl  0xc(%ebp)
  802623:	53                   	push   %ebx
  802624:	8b 45 08             	mov    0x8(%ebp),%eax
  802627:	ff d0                	call   *%eax
  802629:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80262c:	ff 4d e4             	decl   -0x1c(%ebp)
  80262f:	89 f0                	mov    %esi,%eax
  802631:	8d 70 01             	lea    0x1(%eax),%esi
  802634:	8a 00                	mov    (%eax),%al
  802636:	0f be d8             	movsbl %al,%ebx
  802639:	85 db                	test   %ebx,%ebx
  80263b:	74 24                	je     802661 <vprintfmt+0x24b>
  80263d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802641:	78 b8                	js     8025fb <vprintfmt+0x1e5>
  802643:	ff 4d e0             	decl   -0x20(%ebp)
  802646:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80264a:	79 af                	jns    8025fb <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80264c:	eb 13                	jmp    802661 <vprintfmt+0x24b>
				putch(' ', putdat);
  80264e:	83 ec 08             	sub    $0x8,%esp
  802651:	ff 75 0c             	pushl  0xc(%ebp)
  802654:	6a 20                	push   $0x20
  802656:	8b 45 08             	mov    0x8(%ebp),%eax
  802659:	ff d0                	call   *%eax
  80265b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80265e:	ff 4d e4             	decl   -0x1c(%ebp)
  802661:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802665:	7f e7                	jg     80264e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802667:	e9 78 01 00 00       	jmp    8027e4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80266c:	83 ec 08             	sub    $0x8,%esp
  80266f:	ff 75 e8             	pushl  -0x18(%ebp)
  802672:	8d 45 14             	lea    0x14(%ebp),%eax
  802675:	50                   	push   %eax
  802676:	e8 3c fd ff ff       	call   8023b7 <getint>
  80267b:	83 c4 10             	add    $0x10,%esp
  80267e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802681:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802684:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802687:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80268a:	85 d2                	test   %edx,%edx
  80268c:	79 23                	jns    8026b1 <vprintfmt+0x29b>
				putch('-', putdat);
  80268e:	83 ec 08             	sub    $0x8,%esp
  802691:	ff 75 0c             	pushl  0xc(%ebp)
  802694:	6a 2d                	push   $0x2d
  802696:	8b 45 08             	mov    0x8(%ebp),%eax
  802699:	ff d0                	call   *%eax
  80269b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80269e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026a4:	f7 d8                	neg    %eax
  8026a6:	83 d2 00             	adc    $0x0,%edx
  8026a9:	f7 da                	neg    %edx
  8026ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8026b1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8026b8:	e9 bc 00 00 00       	jmp    802779 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8026bd:	83 ec 08             	sub    $0x8,%esp
  8026c0:	ff 75 e8             	pushl  -0x18(%ebp)
  8026c3:	8d 45 14             	lea    0x14(%ebp),%eax
  8026c6:	50                   	push   %eax
  8026c7:	e8 84 fc ff ff       	call   802350 <getuint>
  8026cc:	83 c4 10             	add    $0x10,%esp
  8026cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026d2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8026d5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8026dc:	e9 98 00 00 00       	jmp    802779 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8026e1:	83 ec 08             	sub    $0x8,%esp
  8026e4:	ff 75 0c             	pushl  0xc(%ebp)
  8026e7:	6a 58                	push   $0x58
  8026e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ec:	ff d0                	call   *%eax
  8026ee:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8026f1:	83 ec 08             	sub    $0x8,%esp
  8026f4:	ff 75 0c             	pushl  0xc(%ebp)
  8026f7:	6a 58                	push   $0x58
  8026f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fc:	ff d0                	call   *%eax
  8026fe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802701:	83 ec 08             	sub    $0x8,%esp
  802704:	ff 75 0c             	pushl  0xc(%ebp)
  802707:	6a 58                	push   $0x58
  802709:	8b 45 08             	mov    0x8(%ebp),%eax
  80270c:	ff d0                	call   *%eax
  80270e:	83 c4 10             	add    $0x10,%esp
			break;
  802711:	e9 ce 00 00 00       	jmp    8027e4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802716:	83 ec 08             	sub    $0x8,%esp
  802719:	ff 75 0c             	pushl  0xc(%ebp)
  80271c:	6a 30                	push   $0x30
  80271e:	8b 45 08             	mov    0x8(%ebp),%eax
  802721:	ff d0                	call   *%eax
  802723:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802726:	83 ec 08             	sub    $0x8,%esp
  802729:	ff 75 0c             	pushl  0xc(%ebp)
  80272c:	6a 78                	push   $0x78
  80272e:	8b 45 08             	mov    0x8(%ebp),%eax
  802731:	ff d0                	call   *%eax
  802733:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802736:	8b 45 14             	mov    0x14(%ebp),%eax
  802739:	83 c0 04             	add    $0x4,%eax
  80273c:	89 45 14             	mov    %eax,0x14(%ebp)
  80273f:	8b 45 14             	mov    0x14(%ebp),%eax
  802742:	83 e8 04             	sub    $0x4,%eax
  802745:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802747:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80274a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802751:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802758:	eb 1f                	jmp    802779 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80275a:	83 ec 08             	sub    $0x8,%esp
  80275d:	ff 75 e8             	pushl  -0x18(%ebp)
  802760:	8d 45 14             	lea    0x14(%ebp),%eax
  802763:	50                   	push   %eax
  802764:	e8 e7 fb ff ff       	call   802350 <getuint>
  802769:	83 c4 10             	add    $0x10,%esp
  80276c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80276f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802772:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802779:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80277d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802780:	83 ec 04             	sub    $0x4,%esp
  802783:	52                   	push   %edx
  802784:	ff 75 e4             	pushl  -0x1c(%ebp)
  802787:	50                   	push   %eax
  802788:	ff 75 f4             	pushl  -0xc(%ebp)
  80278b:	ff 75 f0             	pushl  -0x10(%ebp)
  80278e:	ff 75 0c             	pushl  0xc(%ebp)
  802791:	ff 75 08             	pushl  0x8(%ebp)
  802794:	e8 00 fb ff ff       	call   802299 <printnum>
  802799:	83 c4 20             	add    $0x20,%esp
			break;
  80279c:	eb 46                	jmp    8027e4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80279e:	83 ec 08             	sub    $0x8,%esp
  8027a1:	ff 75 0c             	pushl  0xc(%ebp)
  8027a4:	53                   	push   %ebx
  8027a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a8:	ff d0                	call   *%eax
  8027aa:	83 c4 10             	add    $0x10,%esp
			break;
  8027ad:	eb 35                	jmp    8027e4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8027af:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  8027b6:	eb 2c                	jmp    8027e4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8027b8:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  8027bf:	eb 23                	jmp    8027e4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8027c1:	83 ec 08             	sub    $0x8,%esp
  8027c4:	ff 75 0c             	pushl  0xc(%ebp)
  8027c7:	6a 25                	push   $0x25
  8027c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027cc:	ff d0                	call   *%eax
  8027ce:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8027d1:	ff 4d 10             	decl   0x10(%ebp)
  8027d4:	eb 03                	jmp    8027d9 <vprintfmt+0x3c3>
  8027d6:	ff 4d 10             	decl   0x10(%ebp)
  8027d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8027dc:	48                   	dec    %eax
  8027dd:	8a 00                	mov    (%eax),%al
  8027df:	3c 25                	cmp    $0x25,%al
  8027e1:	75 f3                	jne    8027d6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8027e3:	90                   	nop
		}
	}
  8027e4:	e9 35 fc ff ff       	jmp    80241e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8027e9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8027ea:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8027ed:	5b                   	pop    %ebx
  8027ee:	5e                   	pop    %esi
  8027ef:	5d                   	pop    %ebp
  8027f0:	c3                   	ret    

008027f1 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8027f1:	55                   	push   %ebp
  8027f2:	89 e5                	mov    %esp,%ebp
  8027f4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8027f7:	8d 45 10             	lea    0x10(%ebp),%eax
  8027fa:	83 c0 04             	add    $0x4,%eax
  8027fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802800:	8b 45 10             	mov    0x10(%ebp),%eax
  802803:	ff 75 f4             	pushl  -0xc(%ebp)
  802806:	50                   	push   %eax
  802807:	ff 75 0c             	pushl  0xc(%ebp)
  80280a:	ff 75 08             	pushl  0x8(%ebp)
  80280d:	e8 04 fc ff ff       	call   802416 <vprintfmt>
  802812:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802815:	90                   	nop
  802816:	c9                   	leave  
  802817:	c3                   	ret    

00802818 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802818:	55                   	push   %ebp
  802819:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80281b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80281e:	8b 40 08             	mov    0x8(%eax),%eax
  802821:	8d 50 01             	lea    0x1(%eax),%edx
  802824:	8b 45 0c             	mov    0xc(%ebp),%eax
  802827:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80282a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80282d:	8b 10                	mov    (%eax),%edx
  80282f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802832:	8b 40 04             	mov    0x4(%eax),%eax
  802835:	39 c2                	cmp    %eax,%edx
  802837:	73 12                	jae    80284b <sprintputch+0x33>
		*b->buf++ = ch;
  802839:	8b 45 0c             	mov    0xc(%ebp),%eax
  80283c:	8b 00                	mov    (%eax),%eax
  80283e:	8d 48 01             	lea    0x1(%eax),%ecx
  802841:	8b 55 0c             	mov    0xc(%ebp),%edx
  802844:	89 0a                	mov    %ecx,(%edx)
  802846:	8b 55 08             	mov    0x8(%ebp),%edx
  802849:	88 10                	mov    %dl,(%eax)
}
  80284b:	90                   	nop
  80284c:	5d                   	pop    %ebp
  80284d:	c3                   	ret    

0080284e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80284e:	55                   	push   %ebp
  80284f:	89 e5                	mov    %esp,%ebp
  802851:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802854:	8b 45 08             	mov    0x8(%ebp),%eax
  802857:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80285a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80285d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802860:	8b 45 08             	mov    0x8(%ebp),%eax
  802863:	01 d0                	add    %edx,%eax
  802865:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802868:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80286f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802873:	74 06                	je     80287b <vsnprintf+0x2d>
  802875:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802879:	7f 07                	jg     802882 <vsnprintf+0x34>
		return -E_INVAL;
  80287b:	b8 03 00 00 00       	mov    $0x3,%eax
  802880:	eb 20                	jmp    8028a2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802882:	ff 75 14             	pushl  0x14(%ebp)
  802885:	ff 75 10             	pushl  0x10(%ebp)
  802888:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80288b:	50                   	push   %eax
  80288c:	68 18 28 80 00       	push   $0x802818
  802891:	e8 80 fb ff ff       	call   802416 <vprintfmt>
  802896:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802899:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80289c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80289f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8028a2:	c9                   	leave  
  8028a3:	c3                   	ret    

008028a4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8028a4:	55                   	push   %ebp
  8028a5:	89 e5                	mov    %esp,%ebp
  8028a7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8028aa:	8d 45 10             	lea    0x10(%ebp),%eax
  8028ad:	83 c0 04             	add    $0x4,%eax
  8028b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8028b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8028b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8028b9:	50                   	push   %eax
  8028ba:	ff 75 0c             	pushl  0xc(%ebp)
  8028bd:	ff 75 08             	pushl  0x8(%ebp)
  8028c0:	e8 89 ff ff ff       	call   80284e <vsnprintf>
  8028c5:	83 c4 10             	add    $0x10,%esp
  8028c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8028cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8028ce:	c9                   	leave  
  8028cf:	c3                   	ret    

008028d0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8028d0:	55                   	push   %ebp
  8028d1:	89 e5                	mov    %esp,%ebp
  8028d3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8028d6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8028dd:	eb 06                	jmp    8028e5 <strlen+0x15>
		n++;
  8028df:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8028e2:	ff 45 08             	incl   0x8(%ebp)
  8028e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e8:	8a 00                	mov    (%eax),%al
  8028ea:	84 c0                	test   %al,%al
  8028ec:	75 f1                	jne    8028df <strlen+0xf>
		n++;
	return n;
  8028ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8028f1:	c9                   	leave  
  8028f2:	c3                   	ret    

008028f3 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8028f3:	55                   	push   %ebp
  8028f4:	89 e5                	mov    %esp,%ebp
  8028f6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8028f9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802900:	eb 09                	jmp    80290b <strnlen+0x18>
		n++;
  802902:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802905:	ff 45 08             	incl   0x8(%ebp)
  802908:	ff 4d 0c             	decl   0xc(%ebp)
  80290b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80290f:	74 09                	je     80291a <strnlen+0x27>
  802911:	8b 45 08             	mov    0x8(%ebp),%eax
  802914:	8a 00                	mov    (%eax),%al
  802916:	84 c0                	test   %al,%al
  802918:	75 e8                	jne    802902 <strnlen+0xf>
		n++;
	return n;
  80291a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80291d:	c9                   	leave  
  80291e:	c3                   	ret    

0080291f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80291f:	55                   	push   %ebp
  802920:	89 e5                	mov    %esp,%ebp
  802922:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802925:	8b 45 08             	mov    0x8(%ebp),%eax
  802928:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80292b:	90                   	nop
  80292c:	8b 45 08             	mov    0x8(%ebp),%eax
  80292f:	8d 50 01             	lea    0x1(%eax),%edx
  802932:	89 55 08             	mov    %edx,0x8(%ebp)
  802935:	8b 55 0c             	mov    0xc(%ebp),%edx
  802938:	8d 4a 01             	lea    0x1(%edx),%ecx
  80293b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80293e:	8a 12                	mov    (%edx),%dl
  802940:	88 10                	mov    %dl,(%eax)
  802942:	8a 00                	mov    (%eax),%al
  802944:	84 c0                	test   %al,%al
  802946:	75 e4                	jne    80292c <strcpy+0xd>
		/* do nothing */;
	return ret;
  802948:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80294b:	c9                   	leave  
  80294c:	c3                   	ret    

0080294d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80294d:	55                   	push   %ebp
  80294e:	89 e5                	mov    %esp,%ebp
  802950:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802953:	8b 45 08             	mov    0x8(%ebp),%eax
  802956:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802959:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802960:	eb 1f                	jmp    802981 <strncpy+0x34>
		*dst++ = *src;
  802962:	8b 45 08             	mov    0x8(%ebp),%eax
  802965:	8d 50 01             	lea    0x1(%eax),%edx
  802968:	89 55 08             	mov    %edx,0x8(%ebp)
  80296b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80296e:	8a 12                	mov    (%edx),%dl
  802970:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802972:	8b 45 0c             	mov    0xc(%ebp),%eax
  802975:	8a 00                	mov    (%eax),%al
  802977:	84 c0                	test   %al,%al
  802979:	74 03                	je     80297e <strncpy+0x31>
			src++;
  80297b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80297e:	ff 45 fc             	incl   -0x4(%ebp)
  802981:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802984:	3b 45 10             	cmp    0x10(%ebp),%eax
  802987:	72 d9                	jb     802962 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802989:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80298c:	c9                   	leave  
  80298d:	c3                   	ret    

0080298e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80298e:	55                   	push   %ebp
  80298f:	89 e5                	mov    %esp,%ebp
  802991:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802994:	8b 45 08             	mov    0x8(%ebp),%eax
  802997:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80299a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80299e:	74 30                	je     8029d0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8029a0:	eb 16                	jmp    8029b8 <strlcpy+0x2a>
			*dst++ = *src++;
  8029a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a5:	8d 50 01             	lea    0x1(%eax),%edx
  8029a8:	89 55 08             	mov    %edx,0x8(%ebp)
  8029ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029ae:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029b1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029b4:	8a 12                	mov    (%edx),%dl
  8029b6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8029b8:	ff 4d 10             	decl   0x10(%ebp)
  8029bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029bf:	74 09                	je     8029ca <strlcpy+0x3c>
  8029c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c4:	8a 00                	mov    (%eax),%al
  8029c6:	84 c0                	test   %al,%al
  8029c8:	75 d8                	jne    8029a2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8029ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8029cd:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8029d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8029d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d6:	29 c2                	sub    %eax,%edx
  8029d8:	89 d0                	mov    %edx,%eax
}
  8029da:	c9                   	leave  
  8029db:	c3                   	ret    

008029dc <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8029dc:	55                   	push   %ebp
  8029dd:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8029df:	eb 06                	jmp    8029e7 <strcmp+0xb>
		p++, q++;
  8029e1:	ff 45 08             	incl   0x8(%ebp)
  8029e4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8029e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ea:	8a 00                	mov    (%eax),%al
  8029ec:	84 c0                	test   %al,%al
  8029ee:	74 0e                	je     8029fe <strcmp+0x22>
  8029f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f3:	8a 10                	mov    (%eax),%dl
  8029f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029f8:	8a 00                	mov    (%eax),%al
  8029fa:	38 c2                	cmp    %al,%dl
  8029fc:	74 e3                	je     8029e1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8029fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802a01:	8a 00                	mov    (%eax),%al
  802a03:	0f b6 d0             	movzbl %al,%edx
  802a06:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a09:	8a 00                	mov    (%eax),%al
  802a0b:	0f b6 c0             	movzbl %al,%eax
  802a0e:	29 c2                	sub    %eax,%edx
  802a10:	89 d0                	mov    %edx,%eax
}
  802a12:	5d                   	pop    %ebp
  802a13:	c3                   	ret    

00802a14 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802a14:	55                   	push   %ebp
  802a15:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802a17:	eb 09                	jmp    802a22 <strncmp+0xe>
		n--, p++, q++;
  802a19:	ff 4d 10             	decl   0x10(%ebp)
  802a1c:	ff 45 08             	incl   0x8(%ebp)
  802a1f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802a22:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a26:	74 17                	je     802a3f <strncmp+0x2b>
  802a28:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2b:	8a 00                	mov    (%eax),%al
  802a2d:	84 c0                	test   %al,%al
  802a2f:	74 0e                	je     802a3f <strncmp+0x2b>
  802a31:	8b 45 08             	mov    0x8(%ebp),%eax
  802a34:	8a 10                	mov    (%eax),%dl
  802a36:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a39:	8a 00                	mov    (%eax),%al
  802a3b:	38 c2                	cmp    %al,%dl
  802a3d:	74 da                	je     802a19 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802a3f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a43:	75 07                	jne    802a4c <strncmp+0x38>
		return 0;
  802a45:	b8 00 00 00 00       	mov    $0x0,%eax
  802a4a:	eb 14                	jmp    802a60 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4f:	8a 00                	mov    (%eax),%al
  802a51:	0f b6 d0             	movzbl %al,%edx
  802a54:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a57:	8a 00                	mov    (%eax),%al
  802a59:	0f b6 c0             	movzbl %al,%eax
  802a5c:	29 c2                	sub    %eax,%edx
  802a5e:	89 d0                	mov    %edx,%eax
}
  802a60:	5d                   	pop    %ebp
  802a61:	c3                   	ret    

00802a62 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802a62:	55                   	push   %ebp
  802a63:	89 e5                	mov    %esp,%ebp
  802a65:	83 ec 04             	sub    $0x4,%esp
  802a68:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a6e:	eb 12                	jmp    802a82 <strchr+0x20>
		if (*s == c)
  802a70:	8b 45 08             	mov    0x8(%ebp),%eax
  802a73:	8a 00                	mov    (%eax),%al
  802a75:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802a78:	75 05                	jne    802a7f <strchr+0x1d>
			return (char *) s;
  802a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7d:	eb 11                	jmp    802a90 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802a7f:	ff 45 08             	incl   0x8(%ebp)
  802a82:	8b 45 08             	mov    0x8(%ebp),%eax
  802a85:	8a 00                	mov    (%eax),%al
  802a87:	84 c0                	test   %al,%al
  802a89:	75 e5                	jne    802a70 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802a8b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a90:	c9                   	leave  
  802a91:	c3                   	ret    

00802a92 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802a92:	55                   	push   %ebp
  802a93:	89 e5                	mov    %esp,%ebp
  802a95:	83 ec 04             	sub    $0x4,%esp
  802a98:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a9b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a9e:	eb 0d                	jmp    802aad <strfind+0x1b>
		if (*s == c)
  802aa0:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa3:	8a 00                	mov    (%eax),%al
  802aa5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802aa8:	74 0e                	je     802ab8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802aaa:	ff 45 08             	incl   0x8(%ebp)
  802aad:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab0:	8a 00                	mov    (%eax),%al
  802ab2:	84 c0                	test   %al,%al
  802ab4:	75 ea                	jne    802aa0 <strfind+0xe>
  802ab6:	eb 01                	jmp    802ab9 <strfind+0x27>
		if (*s == c)
			break;
  802ab8:	90                   	nop
	return (char *) s;
  802ab9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802abc:	c9                   	leave  
  802abd:	c3                   	ret    

00802abe <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802abe:	55                   	push   %ebp
  802abf:	89 e5                	mov    %esp,%ebp
  802ac1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802aca:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802ace:	76 63                	jbe    802b33 <memset+0x75>
		uint64 data_block = c;
  802ad0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad3:	99                   	cltd   
  802ad4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802ad7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802ada:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802add:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ae0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802ae4:	c1 e0 08             	shl    $0x8,%eax
  802ae7:	09 45 f0             	or     %eax,-0x10(%ebp)
  802aea:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802aed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802af3:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802af7:	c1 e0 10             	shl    $0x10,%eax
  802afa:	09 45 f0             	or     %eax,-0x10(%ebp)
  802afd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802b00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b06:	89 c2                	mov    %eax,%edx
  802b08:	b8 00 00 00 00       	mov    $0x0,%eax
  802b0d:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b10:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802b13:	eb 18                	jmp    802b2d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802b15:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b18:	8d 41 08             	lea    0x8(%ecx),%eax
  802b1b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b21:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b24:	89 01                	mov    %eax,(%ecx)
  802b26:	89 51 04             	mov    %edx,0x4(%ecx)
  802b29:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802b2d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b31:	77 e2                	ja     802b15 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802b33:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b37:	74 23                	je     802b5c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802b39:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b3c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802b3f:	eb 0e                	jmp    802b4f <memset+0x91>
			*p8++ = (uint8)c;
  802b41:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b44:	8d 50 01             	lea    0x1(%eax),%edx
  802b47:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b4a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b4d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802b4f:	8b 45 10             	mov    0x10(%ebp),%eax
  802b52:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b55:	89 55 10             	mov    %edx,0x10(%ebp)
  802b58:	85 c0                	test   %eax,%eax
  802b5a:	75 e5                	jne    802b41 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802b5c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b5f:	c9                   	leave  
  802b60:	c3                   	ret    

00802b61 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802b61:	55                   	push   %ebp
  802b62:	89 e5                	mov    %esp,%ebp
  802b64:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802b67:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b6a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b70:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802b73:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b77:	76 24                	jbe    802b9d <memcpy+0x3c>
		while(n >= 8){
  802b79:	eb 1c                	jmp    802b97 <memcpy+0x36>
			*d64 = *s64;
  802b7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b7e:	8b 50 04             	mov    0x4(%eax),%edx
  802b81:	8b 00                	mov    (%eax),%eax
  802b83:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b86:	89 01                	mov    %eax,(%ecx)
  802b88:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802b8b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802b8f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802b93:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802b97:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b9b:	77 de                	ja     802b7b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802b9d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ba1:	74 31                	je     802bd4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802ba3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ba6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802ba9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bac:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802baf:	eb 16                	jmp    802bc7 <memcpy+0x66>
			*d8++ = *s8++;
  802bb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb4:	8d 50 01             	lea    0x1(%eax),%edx
  802bb7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802bba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bbd:	8d 4a 01             	lea    0x1(%edx),%ecx
  802bc0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802bc3:	8a 12                	mov    (%edx),%dl
  802bc5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802bc7:	8b 45 10             	mov    0x10(%ebp),%eax
  802bca:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bcd:	89 55 10             	mov    %edx,0x10(%ebp)
  802bd0:	85 c0                	test   %eax,%eax
  802bd2:	75 dd                	jne    802bb1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802bd4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bd7:	c9                   	leave  
  802bd8:	c3                   	ret    

00802bd9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802bd9:	55                   	push   %ebp
  802bda:	89 e5                	mov    %esp,%ebp
  802bdc:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802bdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802be2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802be5:	8b 45 08             	mov    0x8(%ebp),%eax
  802be8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802beb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bee:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802bf1:	73 50                	jae    802c43 <memmove+0x6a>
  802bf3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bf6:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf9:	01 d0                	add    %edx,%eax
  802bfb:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802bfe:	76 43                	jbe    802c43 <memmove+0x6a>
		s += n;
  802c00:	8b 45 10             	mov    0x10(%ebp),%eax
  802c03:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802c06:	8b 45 10             	mov    0x10(%ebp),%eax
  802c09:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802c0c:	eb 10                	jmp    802c1e <memmove+0x45>
			*--d = *--s;
  802c0e:	ff 4d f8             	decl   -0x8(%ebp)
  802c11:	ff 4d fc             	decl   -0x4(%ebp)
  802c14:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c17:	8a 10                	mov    (%eax),%dl
  802c19:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c1c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802c1e:	8b 45 10             	mov    0x10(%ebp),%eax
  802c21:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c24:	89 55 10             	mov    %edx,0x10(%ebp)
  802c27:	85 c0                	test   %eax,%eax
  802c29:	75 e3                	jne    802c0e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802c2b:	eb 23                	jmp    802c50 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802c2d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c30:	8d 50 01             	lea    0x1(%eax),%edx
  802c33:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c36:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c39:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c3c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802c3f:	8a 12                	mov    (%edx),%dl
  802c41:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802c43:	8b 45 10             	mov    0x10(%ebp),%eax
  802c46:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c49:	89 55 10             	mov    %edx,0x10(%ebp)
  802c4c:	85 c0                	test   %eax,%eax
  802c4e:	75 dd                	jne    802c2d <memmove+0x54>
			*d++ = *s++;

	return dst;
  802c50:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c53:	c9                   	leave  
  802c54:	c3                   	ret    

00802c55 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802c55:	55                   	push   %ebp
  802c56:	89 e5                	mov    %esp,%ebp
  802c58:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802c61:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c64:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802c67:	eb 2a                	jmp    802c93 <memcmp+0x3e>
		if (*s1 != *s2)
  802c69:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c6c:	8a 10                	mov    (%eax),%dl
  802c6e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c71:	8a 00                	mov    (%eax),%al
  802c73:	38 c2                	cmp    %al,%dl
  802c75:	74 16                	je     802c8d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802c77:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c7a:	8a 00                	mov    (%eax),%al
  802c7c:	0f b6 d0             	movzbl %al,%edx
  802c7f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c82:	8a 00                	mov    (%eax),%al
  802c84:	0f b6 c0             	movzbl %al,%eax
  802c87:	29 c2                	sub    %eax,%edx
  802c89:	89 d0                	mov    %edx,%eax
  802c8b:	eb 18                	jmp    802ca5 <memcmp+0x50>
		s1++, s2++;
  802c8d:	ff 45 fc             	incl   -0x4(%ebp)
  802c90:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802c93:	8b 45 10             	mov    0x10(%ebp),%eax
  802c96:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c99:	89 55 10             	mov    %edx,0x10(%ebp)
  802c9c:	85 c0                	test   %eax,%eax
  802c9e:	75 c9                	jne    802c69 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802ca0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802ca5:	c9                   	leave  
  802ca6:	c3                   	ret    

00802ca7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802ca7:	55                   	push   %ebp
  802ca8:	89 e5                	mov    %esp,%ebp
  802caa:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802cad:	8b 55 08             	mov    0x8(%ebp),%edx
  802cb0:	8b 45 10             	mov    0x10(%ebp),%eax
  802cb3:	01 d0                	add    %edx,%eax
  802cb5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802cb8:	eb 15                	jmp    802ccf <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802cba:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbd:	8a 00                	mov    (%eax),%al
  802cbf:	0f b6 d0             	movzbl %al,%edx
  802cc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cc5:	0f b6 c0             	movzbl %al,%eax
  802cc8:	39 c2                	cmp    %eax,%edx
  802cca:	74 0d                	je     802cd9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802ccc:	ff 45 08             	incl   0x8(%ebp)
  802ccf:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802cd5:	72 e3                	jb     802cba <memfind+0x13>
  802cd7:	eb 01                	jmp    802cda <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802cd9:	90                   	nop
	return (void *) s;
  802cda:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cdd:	c9                   	leave  
  802cde:	c3                   	ret    

00802cdf <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802cdf:	55                   	push   %ebp
  802ce0:	89 e5                	mov    %esp,%ebp
  802ce2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802ce5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802cec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cf3:	eb 03                	jmp    802cf8 <strtol+0x19>
		s++;
  802cf5:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfb:	8a 00                	mov    (%eax),%al
  802cfd:	3c 20                	cmp    $0x20,%al
  802cff:	74 f4                	je     802cf5 <strtol+0x16>
  802d01:	8b 45 08             	mov    0x8(%ebp),%eax
  802d04:	8a 00                	mov    (%eax),%al
  802d06:	3c 09                	cmp    $0x9,%al
  802d08:	74 eb                	je     802cf5 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0d:	8a 00                	mov    (%eax),%al
  802d0f:	3c 2b                	cmp    $0x2b,%al
  802d11:	75 05                	jne    802d18 <strtol+0x39>
		s++;
  802d13:	ff 45 08             	incl   0x8(%ebp)
  802d16:	eb 13                	jmp    802d2b <strtol+0x4c>
	else if (*s == '-')
  802d18:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1b:	8a 00                	mov    (%eax),%al
  802d1d:	3c 2d                	cmp    $0x2d,%al
  802d1f:	75 0a                	jne    802d2b <strtol+0x4c>
		s++, neg = 1;
  802d21:	ff 45 08             	incl   0x8(%ebp)
  802d24:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802d2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d2f:	74 06                	je     802d37 <strtol+0x58>
  802d31:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802d35:	75 20                	jne    802d57 <strtol+0x78>
  802d37:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3a:	8a 00                	mov    (%eax),%al
  802d3c:	3c 30                	cmp    $0x30,%al
  802d3e:	75 17                	jne    802d57 <strtol+0x78>
  802d40:	8b 45 08             	mov    0x8(%ebp),%eax
  802d43:	40                   	inc    %eax
  802d44:	8a 00                	mov    (%eax),%al
  802d46:	3c 78                	cmp    $0x78,%al
  802d48:	75 0d                	jne    802d57 <strtol+0x78>
		s += 2, base = 16;
  802d4a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802d4e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802d55:	eb 28                	jmp    802d7f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802d57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d5b:	75 15                	jne    802d72 <strtol+0x93>
  802d5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d60:	8a 00                	mov    (%eax),%al
  802d62:	3c 30                	cmp    $0x30,%al
  802d64:	75 0c                	jne    802d72 <strtol+0x93>
		s++, base = 8;
  802d66:	ff 45 08             	incl   0x8(%ebp)
  802d69:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802d70:	eb 0d                	jmp    802d7f <strtol+0xa0>
	else if (base == 0)
  802d72:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d76:	75 07                	jne    802d7f <strtol+0xa0>
		base = 10;
  802d78:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d82:	8a 00                	mov    (%eax),%al
  802d84:	3c 2f                	cmp    $0x2f,%al
  802d86:	7e 19                	jle    802da1 <strtol+0xc2>
  802d88:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8b:	8a 00                	mov    (%eax),%al
  802d8d:	3c 39                	cmp    $0x39,%al
  802d8f:	7f 10                	jg     802da1 <strtol+0xc2>
			dig = *s - '0';
  802d91:	8b 45 08             	mov    0x8(%ebp),%eax
  802d94:	8a 00                	mov    (%eax),%al
  802d96:	0f be c0             	movsbl %al,%eax
  802d99:	83 e8 30             	sub    $0x30,%eax
  802d9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802d9f:	eb 42                	jmp    802de3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802da1:	8b 45 08             	mov    0x8(%ebp),%eax
  802da4:	8a 00                	mov    (%eax),%al
  802da6:	3c 60                	cmp    $0x60,%al
  802da8:	7e 19                	jle    802dc3 <strtol+0xe4>
  802daa:	8b 45 08             	mov    0x8(%ebp),%eax
  802dad:	8a 00                	mov    (%eax),%al
  802daf:	3c 7a                	cmp    $0x7a,%al
  802db1:	7f 10                	jg     802dc3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802db3:	8b 45 08             	mov    0x8(%ebp),%eax
  802db6:	8a 00                	mov    (%eax),%al
  802db8:	0f be c0             	movsbl %al,%eax
  802dbb:	83 e8 57             	sub    $0x57,%eax
  802dbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802dc1:	eb 20                	jmp    802de3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802dc3:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc6:	8a 00                	mov    (%eax),%al
  802dc8:	3c 40                	cmp    $0x40,%al
  802dca:	7e 39                	jle    802e05 <strtol+0x126>
  802dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  802dcf:	8a 00                	mov    (%eax),%al
  802dd1:	3c 5a                	cmp    $0x5a,%al
  802dd3:	7f 30                	jg     802e05 <strtol+0x126>
			dig = *s - 'A' + 10;
  802dd5:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd8:	8a 00                	mov    (%eax),%al
  802dda:	0f be c0             	movsbl %al,%eax
  802ddd:	83 e8 37             	sub    $0x37,%eax
  802de0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802de3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de6:	3b 45 10             	cmp    0x10(%ebp),%eax
  802de9:	7d 19                	jge    802e04 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802deb:	ff 45 08             	incl   0x8(%ebp)
  802dee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802df1:	0f af 45 10          	imul   0x10(%ebp),%eax
  802df5:	89 c2                	mov    %eax,%edx
  802df7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dfa:	01 d0                	add    %edx,%eax
  802dfc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802dff:	e9 7b ff ff ff       	jmp    802d7f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802e04:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802e05:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e09:	74 08                	je     802e13 <strtol+0x134>
		*endptr = (char *) s;
  802e0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e0e:	8b 55 08             	mov    0x8(%ebp),%edx
  802e11:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802e13:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802e17:	74 07                	je     802e20 <strtol+0x141>
  802e19:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e1c:	f7 d8                	neg    %eax
  802e1e:	eb 03                	jmp    802e23 <strtol+0x144>
  802e20:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e23:	c9                   	leave  
  802e24:	c3                   	ret    

00802e25 <ltostr>:

void
ltostr(long value, char *str)
{
  802e25:	55                   	push   %ebp
  802e26:	89 e5                	mov    %esp,%ebp
  802e28:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802e2b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802e32:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802e39:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e3d:	79 13                	jns    802e52 <ltostr+0x2d>
	{
		neg = 1;
  802e3f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802e46:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e49:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802e4c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802e4f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802e52:	8b 45 08             	mov    0x8(%ebp),%eax
  802e55:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802e5a:	99                   	cltd   
  802e5b:	f7 f9                	idiv   %ecx
  802e5d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802e60:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e63:	8d 50 01             	lea    0x1(%eax),%edx
  802e66:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802e69:	89 c2                	mov    %eax,%edx
  802e6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e6e:	01 d0                	add    %edx,%eax
  802e70:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e73:	83 c2 30             	add    $0x30,%edx
  802e76:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802e78:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802e7b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802e80:	f7 e9                	imul   %ecx
  802e82:	c1 fa 02             	sar    $0x2,%edx
  802e85:	89 c8                	mov    %ecx,%eax
  802e87:	c1 f8 1f             	sar    $0x1f,%eax
  802e8a:	29 c2                	sub    %eax,%edx
  802e8c:	89 d0                	mov    %edx,%eax
  802e8e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802e91:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e95:	75 bb                	jne    802e52 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802e97:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802e9e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ea1:	48                   	dec    %eax
  802ea2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802ea5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ea9:	74 3d                	je     802ee8 <ltostr+0xc3>
		start = 1 ;
  802eab:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802eb2:	eb 34                	jmp    802ee8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802eb4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802eb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eba:	01 d0                	add    %edx,%eax
  802ebc:	8a 00                	mov    (%eax),%al
  802ebe:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802ec1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ec4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ec7:	01 c2                	add    %eax,%edx
  802ec9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802ecc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ecf:	01 c8                	add    %ecx,%eax
  802ed1:	8a 00                	mov    (%eax),%al
  802ed3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802ed5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ed8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802edb:	01 c2                	add    %eax,%edx
  802edd:	8a 45 eb             	mov    -0x15(%ebp),%al
  802ee0:	88 02                	mov    %al,(%edx)
		start++ ;
  802ee2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ee5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ee8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eeb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802eee:	7c c4                	jl     802eb4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802ef0:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ef3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ef6:	01 d0                	add    %edx,%eax
  802ef8:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802efb:	90                   	nop
  802efc:	c9                   	leave  
  802efd:	c3                   	ret    

00802efe <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802efe:	55                   	push   %ebp
  802eff:	89 e5                	mov    %esp,%ebp
  802f01:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802f04:	ff 75 08             	pushl  0x8(%ebp)
  802f07:	e8 c4 f9 ff ff       	call   8028d0 <strlen>
  802f0c:	83 c4 04             	add    $0x4,%esp
  802f0f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802f12:	ff 75 0c             	pushl  0xc(%ebp)
  802f15:	e8 b6 f9 ff ff       	call   8028d0 <strlen>
  802f1a:	83 c4 04             	add    $0x4,%esp
  802f1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802f20:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802f27:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f2e:	eb 17                	jmp    802f47 <strcconcat+0x49>
		final[s] = str1[s] ;
  802f30:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f33:	8b 45 10             	mov    0x10(%ebp),%eax
  802f36:	01 c2                	add    %eax,%edx
  802f38:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f3e:	01 c8                	add    %ecx,%eax
  802f40:	8a 00                	mov    (%eax),%al
  802f42:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802f44:	ff 45 fc             	incl   -0x4(%ebp)
  802f47:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f4a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f4d:	7c e1                	jl     802f30 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802f4f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802f56:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802f5d:	eb 1f                	jmp    802f7e <strcconcat+0x80>
		final[s++] = str2[i] ;
  802f5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f62:	8d 50 01             	lea    0x1(%eax),%edx
  802f65:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802f68:	89 c2                	mov    %eax,%edx
  802f6a:	8b 45 10             	mov    0x10(%ebp),%eax
  802f6d:	01 c2                	add    %eax,%edx
  802f6f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802f72:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f75:	01 c8                	add    %ecx,%eax
  802f77:	8a 00                	mov    (%eax),%al
  802f79:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802f7b:	ff 45 f8             	incl   -0x8(%ebp)
  802f7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f81:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f84:	7c d9                	jl     802f5f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802f86:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f89:	8b 45 10             	mov    0x10(%ebp),%eax
  802f8c:	01 d0                	add    %edx,%eax
  802f8e:	c6 00 00             	movb   $0x0,(%eax)
}
  802f91:	90                   	nop
  802f92:	c9                   	leave  
  802f93:	c3                   	ret    

00802f94 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802f94:	55                   	push   %ebp
  802f95:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802f97:	8b 45 14             	mov    0x14(%ebp),%eax
  802f9a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802fa0:	8b 45 14             	mov    0x14(%ebp),%eax
  802fa3:	8b 00                	mov    (%eax),%eax
  802fa5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fac:	8b 45 10             	mov    0x10(%ebp),%eax
  802faf:	01 d0                	add    %edx,%eax
  802fb1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802fb7:	eb 0c                	jmp    802fc5 <strsplit+0x31>
			*string++ = 0;
  802fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbc:	8d 50 01             	lea    0x1(%eax),%edx
  802fbf:	89 55 08             	mov    %edx,0x8(%ebp)
  802fc2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  802fc8:	8a 00                	mov    (%eax),%al
  802fca:	84 c0                	test   %al,%al
  802fcc:	74 18                	je     802fe6 <strsplit+0x52>
  802fce:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd1:	8a 00                	mov    (%eax),%al
  802fd3:	0f be c0             	movsbl %al,%eax
  802fd6:	50                   	push   %eax
  802fd7:	ff 75 0c             	pushl  0xc(%ebp)
  802fda:	e8 83 fa ff ff       	call   802a62 <strchr>
  802fdf:	83 c4 08             	add    $0x8,%esp
  802fe2:	85 c0                	test   %eax,%eax
  802fe4:	75 d3                	jne    802fb9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe9:	8a 00                	mov    (%eax),%al
  802feb:	84 c0                	test   %al,%al
  802fed:	74 5a                	je     803049 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802fef:	8b 45 14             	mov    0x14(%ebp),%eax
  802ff2:	8b 00                	mov    (%eax),%eax
  802ff4:	83 f8 0f             	cmp    $0xf,%eax
  802ff7:	75 07                	jne    803000 <strsplit+0x6c>
		{
			return 0;
  802ff9:	b8 00 00 00 00       	mov    $0x0,%eax
  802ffe:	eb 66                	jmp    803066 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  803000:	8b 45 14             	mov    0x14(%ebp),%eax
  803003:	8b 00                	mov    (%eax),%eax
  803005:	8d 48 01             	lea    0x1(%eax),%ecx
  803008:	8b 55 14             	mov    0x14(%ebp),%edx
  80300b:	89 0a                	mov    %ecx,(%edx)
  80300d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803014:	8b 45 10             	mov    0x10(%ebp),%eax
  803017:	01 c2                	add    %eax,%edx
  803019:	8b 45 08             	mov    0x8(%ebp),%eax
  80301c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80301e:	eb 03                	jmp    803023 <strsplit+0x8f>
			string++;
  803020:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  803023:	8b 45 08             	mov    0x8(%ebp),%eax
  803026:	8a 00                	mov    (%eax),%al
  803028:	84 c0                	test   %al,%al
  80302a:	74 8b                	je     802fb7 <strsplit+0x23>
  80302c:	8b 45 08             	mov    0x8(%ebp),%eax
  80302f:	8a 00                	mov    (%eax),%al
  803031:	0f be c0             	movsbl %al,%eax
  803034:	50                   	push   %eax
  803035:	ff 75 0c             	pushl  0xc(%ebp)
  803038:	e8 25 fa ff ff       	call   802a62 <strchr>
  80303d:	83 c4 08             	add    $0x8,%esp
  803040:	85 c0                	test   %eax,%eax
  803042:	74 dc                	je     803020 <strsplit+0x8c>
			string++;
	}
  803044:	e9 6e ff ff ff       	jmp    802fb7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  803049:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80304a:	8b 45 14             	mov    0x14(%ebp),%eax
  80304d:	8b 00                	mov    (%eax),%eax
  80304f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803056:	8b 45 10             	mov    0x10(%ebp),%eax
  803059:	01 d0                	add    %edx,%eax
  80305b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803061:	b8 01 00 00 00       	mov    $0x1,%eax
}
  803066:	c9                   	leave  
  803067:	c3                   	ret    

00803068 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803068:	55                   	push   %ebp
  803069:	89 e5                	mov    %esp,%ebp
  80306b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80306e:	8b 45 08             	mov    0x8(%ebp),%eax
  803071:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803074:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80307b:	eb 4a                	jmp    8030c7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80307d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803080:	8b 45 08             	mov    0x8(%ebp),%eax
  803083:	01 c2                	add    %eax,%edx
  803085:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803088:	8b 45 0c             	mov    0xc(%ebp),%eax
  80308b:	01 c8                	add    %ecx,%eax
  80308d:	8a 00                	mov    (%eax),%al
  80308f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803091:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803094:	8b 45 0c             	mov    0xc(%ebp),%eax
  803097:	01 d0                	add    %edx,%eax
  803099:	8a 00                	mov    (%eax),%al
  80309b:	3c 40                	cmp    $0x40,%al
  80309d:	7e 25                	jle    8030c4 <str2lower+0x5c>
  80309f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8030a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030a5:	01 d0                	add    %edx,%eax
  8030a7:	8a 00                	mov    (%eax),%al
  8030a9:	3c 5a                	cmp    $0x5a,%al
  8030ab:	7f 17                	jg     8030c4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8030ad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8030b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b3:	01 d0                	add    %edx,%eax
  8030b5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8030b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8030bb:	01 ca                	add    %ecx,%edx
  8030bd:	8a 12                	mov    (%edx),%dl
  8030bf:	83 c2 20             	add    $0x20,%edx
  8030c2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8030c4:	ff 45 fc             	incl   -0x4(%ebp)
  8030c7:	ff 75 0c             	pushl  0xc(%ebp)
  8030ca:	e8 01 f8 ff ff       	call   8028d0 <strlen>
  8030cf:	83 c4 04             	add    $0x4,%esp
  8030d2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8030d5:	7f a6                	jg     80307d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8030d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8030da:	c9                   	leave  
  8030db:	c3                   	ret    

008030dc <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8030dc:	55                   	push   %ebp
  8030dd:	89 e5                	mov    %esp,%ebp
  8030df:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8030e2:	a1 10 70 80 00       	mov    0x807010,%eax
  8030e7:	85 c0                	test   %eax,%eax
  8030e9:	74 2d                	je     803118 <uheap_init+0x3c>
	{
		buddy_init();
  8030eb:	e8 d8 0d 00 00       	call   803ec8 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8030f0:	e8 82 0c 00 00       	call   803d77 <sys_get_uheap_strategy>
  8030f5:	a3 4c 72 94 00       	mov    %eax,0x94724c
		uheapPageAllocStart = USER_HEAP_START;
  8030fa:	c7 05 20 73 94 00 00 	movl   $0x80000000,0x947320
  803101:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  803104:	c7 05 54 72 94 00 00 	movl   $0x80000000,0x947254
  80310b:	00 00 80 
		__firstTimeFlag = 0;
  80310e:	c7 05 10 70 80 00 00 	movl   $0x0,0x807010
  803115:	00 00 00 
	}
}
  803118:	90                   	nop
  803119:	c9                   	leave  
  80311a:	c3                   	ret    

0080311b <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80311b:	55                   	push   %ebp
  80311c:	89 e5                	mov    %esp,%ebp
  80311e:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  803121:	8b 45 08             	mov    0x8(%ebp),%eax
  803124:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  803127:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80312a:	05 00 00 00 80       	add    $0x80000000,%eax
  80312f:	c1 e8 0c             	shr    $0xc,%eax
  803132:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  803135:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803138:	c9                   	leave  
  803139:	c3                   	ret    

0080313a <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80313a:	55                   	push   %ebp
  80313b:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  80313d:	8b 45 08             	mov    0x8(%ebp),%eax
  803140:	05 00 00 08 00       	add    $0x80000,%eax
  803145:	c1 e0 0c             	shl    $0xc,%eax
}
  803148:	5d                   	pop    %ebp
  803149:	c3                   	ret    

0080314a <uremgap>:

void uremgap(uint32 curgap)
{
  80314a:	55                   	push   %ebp
  80314b:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80314d:	8b 45 08             	mov    0x8(%ebp),%eax
  803150:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803157:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80315c:	74 1d                	je     80317b <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80315e:	8b 45 08             	mov    0x8(%ebp),%eax
  803161:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803168:	8b 55 08             	mov    0x8(%ebp),%edx
  80316b:	8b 14 95 a0 73 ac 00 	mov    0xac73a0(,%edx,4),%edx
  803172:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
  803179:	eb 0f                	jmp    80318a <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80317b:	8b 45 08             	mov    0x8(%ebp),%eax
  80317e:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803185:	a3 0c 70 80 00       	mov    %eax,0x80700c

    if (uprev[curgap] != UMAXXING)
  80318a:	8b 45 08             	mov    0x8(%ebp),%eax
  80318d:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803194:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803199:	74 1d                	je     8031b8 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80319b:	8b 45 08             	mov    0x8(%ebp),%eax
  80319e:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  8031a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8031a8:	8b 14 95 80 73 a4 00 	mov    0xa47380(,%edx,4),%edx
  8031af:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
  8031b6:	eb 0f                	jmp    8031c7 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8031b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8031bb:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8031c2:	a3 08 70 80 00       	mov    %eax,0x807008

    unext[curgap] = UMAXXING;
  8031c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ca:	c7 04 85 80 73 a4 00 	movl   $0xa0000000,0xa47380(,%eax,4)
  8031d1:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8031d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8031d8:	c7 04 85 a0 73 ac 00 	movl   $0xa0000000,0xac73a0(,%eax,4)
  8031df:	00 00 00 a0 
}
  8031e3:	90                   	nop
  8031e4:	5d                   	pop    %ebp
  8031e5:	c3                   	ret    

008031e6 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8031e6:	55                   	push   %ebp
  8031e7:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8031e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8031ef:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)

    if (idxafter == UMAXXING)
  8031f6:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8031fd:	75 1a                	jne    803219 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8031ff:	8b 15 08 70 80 00    	mov    0x807008,%edx
  803205:	8b 45 0c             	mov    0xc(%ebp),%eax
  803208:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        UFirstGap = curgap;
  80320f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803212:	a3 08 70 80 00       	mov    %eax,0x807008
  803217:	eb 21                	jmp    80323a <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  803219:	8b 45 08             	mov    0x8(%ebp),%eax
  80321c:	8b 14 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%edx
  803223:	8b 45 0c             	mov    0xc(%ebp),%eax
  803226:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
        unext[idxafter] = curgap;
  80322d:	8b 45 08             	mov    0x8(%ebp),%eax
  803230:	8b 55 0c             	mov    0xc(%ebp),%edx
  803233:	89 14 85 80 73 a4 00 	mov    %edx,0xa47380(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80323a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80323d:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803244:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803249:	74 16                	je     803261 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80324b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80324e:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803255:	8b 55 0c             	mov    0xc(%ebp),%edx
  803258:	89 14 85 a0 73 ac 00 	mov    %edx,0xac73a0(,%eax,4)
    else
        ULastGap = curgap;
}
  80325f:	eb 08                	jmp    803269 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803261:	8b 45 0c             	mov    0xc(%ebp),%eax
  803264:	a3 0c 70 80 00       	mov    %eax,0x80700c
}
  803269:	90                   	nop
  80326a:	5d                   	pop    %ebp
  80326b:	c3                   	ret    

0080326c <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80326c:	55                   	push   %ebp
  80326d:	89 e5                	mov    %esp,%ebp
  80326f:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803272:	83 ec 0c             	sub    $0xc,%esp
  803275:	68 00 10 00 00       	push   $0x1000
  80327a:	e8 6a 00 00 00       	call   8032e9 <malloc>
  80327f:	83 c4 10             	add    $0x10,%esp
  803282:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803285:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803289:	75 07                	jne    803292 <create_buddy_space+0x26>
  80328b:	b8 00 00 00 00       	mov    $0x0,%eax
  803290:	eb 22                	jmp    8032b4 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803292:	83 ec 0c             	sub    $0xc,%esp
  803295:	ff 75 f4             	pushl  -0xc(%ebp)
  803298:	e8 7e fe ff ff       	call   80311b <ugetindex>
  80329d:	83 c4 10             	add    $0x10,%esp
  8032a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8032a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a6:	c7 04 85 c0 73 b4 00 	movl   $0x1,0xb473c0(,%eax,4)
  8032ad:	01 00 00 00 
	return va;
  8032b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8032b4:	c9                   	leave  
  8032b5:	c3                   	ret    

008032b6 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8032b6:	55                   	push   %ebp
  8032b7:	89 e5                	mov    %esp,%ebp
  8032b9:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8032bc:	ff 75 08             	pushl  0x8(%ebp)
  8032bf:	e8 57 fe ff ff       	call   80311b <ugetindex>
  8032c4:	83 c4 04             	add    $0x4,%esp
  8032c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8032ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032cd:	c7 04 85 c0 73 b4 00 	movl   $0x0,0xb473c0(,%eax,4)
  8032d4:	00 00 00 00 
	free(va);
  8032d8:	83 ec 0c             	sub    $0xc,%esp
  8032db:	ff 75 08             	pushl  0x8(%ebp)
  8032de:	e8 50 02 00 00       	call   803533 <free>
  8032e3:	83 c4 10             	add    $0x10,%esp
}
  8032e6:	90                   	nop
  8032e7:	c9                   	leave  
  8032e8:	c3                   	ret    

008032e9 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8032e9:	55                   	push   %ebp
  8032ea:	89 e5                	mov    %esp,%ebp
  8032ec:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8032ef:	e8 e8 fd ff ff       	call   8030dc <uheap_init>
	if (size == 0) return NULL ;
  8032f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8032f8:	75 0a                	jne    803304 <malloc+0x1b>
  8032fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8032ff:	e9 2d 02 00 00       	jmp    803531 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803304:	8b 45 08             	mov    0x8(%ebp),%eax
  803307:	83 c0 0a             	add    $0xa,%eax
  80330a:	3d 00 08 00 00       	cmp    $0x800,%eax
  80330f:	77 13                	ja     803324 <malloc+0x3b>
  803311:	83 ec 0c             	sub    $0xc,%esp
  803314:	ff 75 08             	pushl  0x8(%ebp)
  803317:	e8 66 0c 00 00       	call   803f82 <alloc_block>
  80331c:	83 c4 10             	add    $0x10,%esp
  80331f:	e9 0d 02 00 00       	jmp    803531 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  803324:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80332b:	8b 55 08             	mov    0x8(%ebp),%edx
  80332e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803331:	01 d0                	add    %edx,%eax
  803333:	48                   	dec    %eax
  803334:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803337:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80333a:	ba 00 00 00 00       	mov    $0x0,%edx
  80333f:	f7 75 ec             	divl   -0x14(%ebp)
  803342:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803345:	29 d0                	sub    %edx,%eax
  803347:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80334a:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803351:	76 0a                	jbe    80335d <malloc+0x74>
  803353:	b8 00 00 00 00       	mov    $0x0,%eax
  803358:	e9 d4 01 00 00       	jmp    803531 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80335d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803364:	a1 08 70 80 00       	mov    0x807008,%eax
  803369:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80336c:	eb 4b                	jmp    8033b9 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80336e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803371:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803378:	3b 45 08             	cmp    0x8(%ebp),%eax
  80337b:	75 08                	jne    803385 <malloc+0x9c>
			mx = cur;
  80337d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803380:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803383:	eb 3d                	jmp    8033c2 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803385:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80338c:	74 18                	je     8033a6 <malloc+0xbd>
  80338e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803391:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803398:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80339b:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8033a2:	39 c2                	cmp    %eax,%edx
  8033a4:	73 06                	jae    8033ac <malloc+0xc3>
  8033a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8033ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033af:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8033b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033b9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8033c0:	75 ac                	jne    80336e <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8033c2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8033c9:	0f 84 a3 00 00 00    	je     803472 <malloc+0x189>
  8033cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033d2:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8033d9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8033dc:	0f 86 90 00 00 00    	jbe    803472 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8033e2:	83 ec 0c             	sub    $0xc,%esp
  8033e5:	ff 75 f0             	pushl  -0x10(%ebp)
  8033e8:	e8 4d fd ff ff       	call   80313a <ugetaddr>
  8033ed:	83 c4 10             	add    $0x10,%esp
  8033f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8033f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f6:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8033fd:	2b 45 08             	sub    0x8(%ebp),%eax
  803400:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803403:	8b 45 08             	mov    0x8(%ebp),%eax
  803406:	c1 e8 0c             	shr    $0xc,%eax
  803409:	89 c2                	mov    %eax,%edx
  80340b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340e:	01 d0                	add    %edx,%eax
  803410:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803413:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803416:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80341d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  803420:	83 ec 0c             	sub    $0xc,%esp
  803423:	ff 75 f0             	pushl  -0x10(%ebp)
  803426:	e8 1f fd ff ff       	call   80314a <uremgap>
  80342b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80342e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803431:	8b 55 08             	mov    0x8(%ebp),%edx
  803434:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		usz[newadd] = newsz;
  80343b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80343e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803441:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uaddgap(prv, newadd);
  803448:	83 ec 08             	sub    $0x8,%esp
  80344b:	ff 75 dc             	pushl  -0x24(%ebp)
  80344e:	ff 75 d8             	pushl  -0x28(%ebp)
  803451:	e8 90 fd ff ff       	call   8031e6 <uaddgap>
  803456:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803459:	83 ec 08             	sub    $0x8,%esp
  80345c:	ff 75 08             	pushl  0x8(%ebp)
  80345f:	ff 75 e4             	pushl  -0x1c(%ebp)
  803462:	e8 45 0a 00 00       	call   803eac <sys_allocate_user_mem>
  803467:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80346a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80346d:	e9 bf 00 00 00       	jmp    803531 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803472:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803479:	74 51                	je     8034cc <malloc+0x1e3>
  80347b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80347e:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803485:	3b 45 08             	cmp    0x8(%ebp),%eax
  803488:	75 42                	jne    8034cc <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80348a:	83 ec 0c             	sub    $0xc,%esp
  80348d:	ff 75 f0             	pushl  -0x10(%ebp)
  803490:	e8 a5 fc ff ff       	call   80313a <ugetaddr>
  803495:	83 c4 10             	add    $0x10,%esp
  803498:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80349b:	83 ec 0c             	sub    $0xc,%esp
  80349e:	ff 75 f0             	pushl  -0x10(%ebp)
  8034a1:	e8 a4 fc ff ff       	call   80314a <uremgap>
  8034a6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8034af:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8034b6:	83 ec 08             	sub    $0x8,%esp
  8034b9:	ff 75 08             	pushl  0x8(%ebp)
  8034bc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034bf:	e8 e8 09 00 00       	call   803eac <sys_allocate_user_mem>
  8034c4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8034c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034ca:	eb 65                	jmp    803531 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8034cc:	a1 54 72 94 00       	mov    0x947254,%eax
  8034d1:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8034d6:	29 c2                	sub    %eax,%edx
  8034d8:	89 d0                	mov    %edx,%eax
  8034da:	3b 45 08             	cmp    0x8(%ebp),%eax
  8034dd:	73 07                	jae    8034e6 <malloc+0x1fd>
  8034df:	b8 00 00 00 00       	mov    $0x0,%eax
  8034e4:	eb 4b                	jmp    803531 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8034e6:	a1 54 72 94 00       	mov    0x947254,%eax
  8034eb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8034ee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034f1:	83 ec 0c             	sub    $0xc,%esp
  8034f4:	50                   	push   %eax
  8034f5:	e8 21 fc ff ff       	call   80311b <ugetindex>
  8034fa:	83 c4 10             	add    $0x10,%esp
  8034fd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803500:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803503:	8b 55 08             	mov    0x8(%ebp),%edx
  803506:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uheapPageAllocBreak += size;
  80350d:	8b 15 54 72 94 00    	mov    0x947254,%edx
  803513:	8b 45 08             	mov    0x8(%ebp),%eax
  803516:	01 d0                	add    %edx,%eax
  803518:	a3 54 72 94 00       	mov    %eax,0x947254
		sys_allocate_user_mem(ret, size);
  80351d:	83 ec 08             	sub    $0x8,%esp
  803520:	ff 75 08             	pushl  0x8(%ebp)
  803523:	ff 75 d0             	pushl  -0x30(%ebp)
  803526:	e8 81 09 00 00       	call   803eac <sys_allocate_user_mem>
  80352b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80352e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803531:	c9                   	leave  
  803532:	c3                   	ret    

00803533 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803533:	55                   	push   %ebp
  803534:	89 e5                	mov    %esp,%ebp
  803536:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803539:	8b 45 08             	mov    0x8(%ebp),%eax
  80353c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80353f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803542:	85 c0                	test   %eax,%eax
  803544:	0f 89 fd 01 00 00    	jns    803747 <free+0x214>
  80354a:	a1 54 72 94 00       	mov    0x947254,%eax
  80354f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803552:	0f 83 ef 01 00 00    	jae    803747 <free+0x214>
  803558:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80355c:	0f 84 e5 01 00 00    	je     803747 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803562:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803565:	50                   	push   %eax
  803566:	e8 b0 fb ff ff       	call   80311b <ugetindex>
  80356b:	83 c4 04             	add    $0x4,%esp
  80356e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803571:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803574:	8b 04 85 c0 73 b4 00 	mov    0xb473c0(,%eax,4),%eax
  80357b:	85 c0                	test   %eax,%eax
  80357d:	74 13                	je     803592 <free+0x5f>
		free_block(virtual_address);
  80357f:	83 ec 0c             	sub    $0xc,%esp
  803582:	ff 75 08             	pushl  0x8(%ebp)
  803585:	e8 ae 0e 00 00       	call   804438 <free_block>
  80358a:	83 c4 10             	add    $0x10,%esp
		return;
  80358d:	e9 b9 01 00 00       	jmp    80374b <free+0x218>
	}
	uint32 size = usz[index];
  803592:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803595:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80359c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80359f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8035a5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8035ac:	a1 08 70 80 00       	mov    0x807008,%eax
  8035b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8035b4:	eb 1b                	jmp    8035d1 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8035b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035b9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8035bc:	73 1e                	jae    8035dc <free+0xa9>
  8035be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8035c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035c7:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8035ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8035d1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8035d8:	75 dc                	jne    8035b6 <free+0x83>
  8035da:	eb 01                	jmp    8035dd <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8035dc:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8035dd:	83 ec 08             	sub    $0x8,%esp
  8035e0:	ff 75 e0             	pushl  -0x20(%ebp)
  8035e3:	ff 75 f0             	pushl  -0x10(%ebp)
  8035e6:	e8 fb fb ff ff       	call   8031e6 <uaddgap>
  8035eb:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8035ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035f1:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8035f8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8035fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035fe:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803605:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803608:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80360f:	74 55                	je     803666 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803611:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803614:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80361b:	c1 e8 0c             	shr    $0xc,%eax
  80361e:	89 c2                	mov    %eax,%edx
  803620:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803623:	01 d0                	add    %edx,%eax
  803625:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803628:	75 3c                	jne    803666 <free+0x133>
			usz[cur] += usz[nxt];
  80362a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80362d:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803634:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803637:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80363e:	01 c2                	add    %eax,%edx
  803640:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803643:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[nxt] = 0;
  80364a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80364d:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  803654:	00 00 00 00 
			uremgap(nxt);
  803658:	83 ec 0c             	sub    $0xc,%esp
  80365b:	ff 75 dc             	pushl  -0x24(%ebp)
  80365e:	e8 e7 fa ff ff       	call   80314a <uremgap>
  803663:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803666:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80366d:	74 5b                	je     8036ca <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80366f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803672:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803679:	c1 e8 0c             	shr    $0xc,%eax
  80367c:	89 c2                	mov    %eax,%edx
  80367e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803681:	01 d0                	add    %edx,%eax
  803683:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803686:	75 42                	jne    8036ca <free+0x197>
			usz[prv] += usz[cur];
  803688:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80368b:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803692:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803695:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80369c:	01 c2                	add    %eax,%edx
  80369e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036a1:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[cur] = 0;
  8036a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036ab:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  8036b2:	00 00 00 00 
			uremgap(cur);
  8036b6:	83 ec 0c             	sub    $0xc,%esp
  8036b9:	ff 75 e0             	pushl  -0x20(%ebp)
  8036bc:	e8 89 fa ff ff       	call   80314a <uremgap>
  8036c1:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8036c4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036c7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8036ca:	83 ec 08             	sub    $0x8,%esp
  8036cd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8036d0:	ff 75 ec             	pushl  -0x14(%ebp)
  8036d3:	e8 b8 07 00 00       	call   803e90 <sys_free_user_mem>
  8036d8:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8036db:	eb 5c                	jmp    803739 <free+0x206>
		uint32 tmp = ULastGap;
  8036dd:	a1 0c 70 80 00       	mov    0x80700c,%eax
  8036e2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8036e5:	83 ec 0c             	sub    $0xc,%esp
  8036e8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8036eb:	e8 4a fa ff ff       	call   80313a <ugetaddr>
  8036f0:	83 c4 10             	add    $0x10,%esp
  8036f3:	89 c2                	mov    %eax,%edx
  8036f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8036f8:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8036ff:	01 c2                	add    %eax,%edx
  803701:	a1 54 72 94 00       	mov    0x947254,%eax
  803706:	39 c2                	cmp    %eax,%edx
  803708:	75 40                	jne    80374a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80370a:	83 ec 0c             	sub    $0xc,%esp
  80370d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803710:	e8 25 fa ff ff       	call   80313a <ugetaddr>
  803715:	83 c4 10             	add    $0x10,%esp
  803718:	a3 54 72 94 00       	mov    %eax,0x947254
		uremgap(tmp);
  80371d:	83 ec 0c             	sub    $0xc,%esp
  803720:	ff 75 d4             	pushl  -0x2c(%ebp)
  803723:	e8 22 fa ff ff       	call   80314a <uremgap>
  803728:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80372b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80372e:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  803735:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803739:	a1 0c 70 80 00       	mov    0x80700c,%eax
  80373e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803743:	75 98                	jne    8036dd <free+0x1aa>
  803745:	eb 04                	jmp    80374b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803747:	90                   	nop
  803748:	eb 01                	jmp    80374b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80374a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80374b:	c9                   	leave  
  80374c:	c3                   	ret    

0080374d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80374d:	55                   	push   %ebp
  80374e:	89 e5                	mov    %esp,%ebp
  803750:	83 ec 38             	sub    $0x38,%esp
  803753:	8b 45 10             	mov    0x10(%ebp),%eax
  803756:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803759:	e8 7e f9 ff ff       	call   8030dc <uheap_init>
	if (size == 0) return NULL ;
  80375e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803762:	75 0a                	jne    80376e <smalloc+0x21>
  803764:	b8 00 00 00 00       	mov    $0x0,%eax
  803769:	e9 93 00 00 00       	jmp    803801 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80376e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803775:	8b 55 0c             	mov    0xc(%ebp),%edx
  803778:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80377b:	01 d0                	add    %edx,%eax
  80377d:	48                   	dec    %eax
  80377e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803781:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803784:	ba 00 00 00 00       	mov    $0x0,%edx
  803789:	f7 75 f4             	divl   -0xc(%ebp)
  80378c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80378f:	29 d0                	sub    %edx,%eax
  803791:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803794:	83 ec 0c             	sub    $0xc,%esp
  803797:	ff 75 ec             	pushl  -0x14(%ebp)
  80379a:	e8 4a fb ff ff       	call   8032e9 <malloc>
  80379f:	83 c4 10             	add    $0x10,%esp
  8037a2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8037a5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8037a9:	75 07                	jne    8037b2 <smalloc+0x65>
  8037ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8037b0:	eb 4f                	jmp    803801 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8037b2:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8037b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8037b9:	50                   	push   %eax
  8037ba:	ff 75 0c             	pushl  0xc(%ebp)
  8037bd:	ff 75 08             	pushl  0x8(%ebp)
  8037c0:	e8 87 03 00 00       	call   803b4c <sys_create_shared_object>
  8037c5:	83 c4 10             	add    $0x10,%esp
  8037c8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8037cb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8037cf:	7f 15                	jg     8037e6 <smalloc+0x99>
		free(va);
  8037d1:	83 ec 0c             	sub    $0xc,%esp
  8037d4:	ff 75 e8             	pushl  -0x18(%ebp)
  8037d7:	e8 57 fd ff ff       	call   803533 <free>
  8037dc:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8037df:	b8 00 00 00 00       	mov    $0x0,%eax
  8037e4:	eb 1b                	jmp    803801 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8037e6:	83 ec 0c             	sub    $0xc,%esp
  8037e9:	ff 75 e8             	pushl  -0x18(%ebp)
  8037ec:	e8 2a f9 ff ff       	call   80311b <ugetindex>
  8037f1:	83 c4 10             	add    $0x10,%esp
  8037f4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8037f7:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  8037fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803801:	c9                   	leave  
  803802:	c3                   	ret    

00803803 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803803:	55                   	push   %ebp
  803804:	89 e5                	mov    %esp,%ebp
  803806:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803809:	e8 ce f8 ff ff       	call   8030dc <uheap_init>
	//==============================================================
	int size = 0;
  80380e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803815:	8b 45 08             	mov    0x8(%ebp),%eax
  803818:	83 ec 04             	sub    $0x4,%esp
  80381b:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80381e:	52                   	push   %edx
  80381f:	ff 75 0c             	pushl  0xc(%ebp)
  803822:	50                   	push   %eax
  803823:	e8 4e 03 00 00       	call   803b76 <sys_get_share_info>
  803828:	83 c4 10             	add    $0x10,%esp
  80382b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80382e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803832:	7f 0a                	jg     80383e <sget+0x3b>
  803834:	b8 00 00 00 00       	mov    $0x0,%eax
  803839:	e9 91 00 00 00       	jmp    8038cf <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80383e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803845:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803848:	89 c2                	mov    %eax,%edx
  80384a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80384d:	01 d0                	add    %edx,%eax
  80384f:	48                   	dec    %eax
  803850:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803853:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803856:	ba 00 00 00 00       	mov    $0x0,%edx
  80385b:	f7 75 f0             	divl   -0x10(%ebp)
  80385e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803861:	29 d0                	sub    %edx,%eax
  803863:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803866:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803869:	83 ec 0c             	sub    $0xc,%esp
  80386c:	50                   	push   %eax
  80386d:	e8 77 fa ff ff       	call   8032e9 <malloc>
  803872:	83 c4 10             	add    $0x10,%esp
  803875:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803878:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80387c:	75 07                	jne    803885 <sget+0x82>
  80387e:	b8 00 00 00 00       	mov    $0x0,%eax
  803883:	eb 4a                	jmp    8038cf <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  803885:	83 ec 08             	sub    $0x8,%esp
  803888:	ff 75 e8             	pushl  -0x18(%ebp)
  80388b:	ff 75 f4             	pushl  -0xc(%ebp)
  80388e:	e8 01 03 00 00       	call   803b94 <sys_get_shared_object>
  803893:	83 c4 10             	add    $0x10,%esp
  803896:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  803899:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80389d:	74 15                	je     8038b4 <sget+0xb1>
		free(va);
  80389f:	83 ec 0c             	sub    $0xc,%esp
  8038a2:	ff 75 e8             	pushl  -0x18(%ebp)
  8038a5:	e8 89 fc ff ff       	call   803533 <free>
  8038aa:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8038ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8038b2:	eb 1b                	jmp    8038cf <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8038b4:	83 ec 0c             	sub    $0xc,%esp
  8038b7:	ff 75 e8             	pushl  -0x18(%ebp)
  8038ba:	e8 5c f8 ff ff       	call   80311b <ugetindex>
  8038bf:	83 c4 10             	add    $0x10,%esp
  8038c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8038c5:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  8038cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8038cf:	c9                   	leave  
  8038d0:	c3                   	ret    

008038d1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8038d1:	55                   	push   %ebp
  8038d2:	89 e5                	mov    %esp,%ebp
  8038d4:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8038d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8038da:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8038dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038e0:	85 c0                	test   %eax,%eax
  8038e2:	79 6b                	jns    80394f <sfree+0x7e>
  8038e4:	a1 54 72 94 00       	mov    0x947254,%eax
  8038e9:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8038ec:	73 61                	jae    80394f <sfree+0x7e>
  8038ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038f1:	25 ff 0f 00 00       	and    $0xfff,%eax
  8038f6:	85 c0                	test   %eax,%eax
  8038f8:	75 55                	jne    80394f <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8038fa:	ff 75 08             	pushl  0x8(%ebp)
  8038fd:	e8 19 f8 ff ff       	call   80311b <ugetindex>
  803902:	83 c4 04             	add    $0x4,%esp
  803905:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  803908:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80390b:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803912:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803915:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803919:	74 37                	je     803952 <sfree+0x81>
  80391b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80391e:	83 ec 08             	sub    $0x8,%esp
  803921:	ff 75 08             	pushl  0x8(%ebp)
  803924:	50                   	push   %eax
  803925:	e8 87 02 00 00       	call   803bb1 <sys_delete_shared_object>
  80392a:	83 c4 10             	add    $0x10,%esp
  80392d:	85 c0                	test   %eax,%eax
  80392f:	75 21                	jne    803952 <sfree+0x81>
	Shared_ID[i]=0;
  803931:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803934:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  80393b:	00 00 00 00 
	free(virtual_address);
  80393f:	83 ec 0c             	sub    $0xc,%esp
  803942:	ff 75 08             	pushl  0x8(%ebp)
  803945:	e8 e9 fb ff ff       	call   803533 <free>
  80394a:	83 c4 10             	add    $0x10,%esp
  80394d:	eb 04                	jmp    803953 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80394f:	90                   	nop
  803950:	eb 01                	jmp    803953 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803952:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  803953:	c9                   	leave  
  803954:	c3                   	ret    

00803955 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803955:	55                   	push   %ebp
  803956:	89 e5                	mov    %esp,%ebp
  803958:	57                   	push   %edi
  803959:	56                   	push   %esi
  80395a:	53                   	push   %ebx
  80395b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80395e:	8b 45 08             	mov    0x8(%ebp),%eax
  803961:	8b 55 0c             	mov    0xc(%ebp),%edx
  803964:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803967:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80396a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80396d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803970:	cd 30                	int    $0x30
  803972:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803975:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803978:	83 c4 10             	add    $0x10,%esp
  80397b:	5b                   	pop    %ebx
  80397c:	5e                   	pop    %esi
  80397d:	5f                   	pop    %edi
  80397e:	5d                   	pop    %ebp
  80397f:	c3                   	ret    

00803980 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803980:	55                   	push   %ebp
  803981:	89 e5                	mov    %esp,%ebp
  803983:	83 ec 04             	sub    $0x4,%esp
  803986:	8b 45 10             	mov    0x10(%ebp),%eax
  803989:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80398c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80398f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803993:	8b 45 08             	mov    0x8(%ebp),%eax
  803996:	6a 00                	push   $0x0
  803998:	51                   	push   %ecx
  803999:	52                   	push   %edx
  80399a:	ff 75 0c             	pushl  0xc(%ebp)
  80399d:	50                   	push   %eax
  80399e:	6a 00                	push   $0x0
  8039a0:	e8 b0 ff ff ff       	call   803955 <syscall>
  8039a5:	83 c4 18             	add    $0x18,%esp
}
  8039a8:	90                   	nop
  8039a9:	c9                   	leave  
  8039aa:	c3                   	ret    

008039ab <sys_cgetc>:

int
sys_cgetc(void)
{
  8039ab:	55                   	push   %ebp
  8039ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8039ae:	6a 00                	push   $0x0
  8039b0:	6a 00                	push   $0x0
  8039b2:	6a 00                	push   $0x0
  8039b4:	6a 00                	push   $0x0
  8039b6:	6a 00                	push   $0x0
  8039b8:	6a 02                	push   $0x2
  8039ba:	e8 96 ff ff ff       	call   803955 <syscall>
  8039bf:	83 c4 18             	add    $0x18,%esp
}
  8039c2:	c9                   	leave  
  8039c3:	c3                   	ret    

008039c4 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8039c4:	55                   	push   %ebp
  8039c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8039c7:	6a 00                	push   $0x0
  8039c9:	6a 00                	push   $0x0
  8039cb:	6a 00                	push   $0x0
  8039cd:	6a 00                	push   $0x0
  8039cf:	6a 00                	push   $0x0
  8039d1:	6a 03                	push   $0x3
  8039d3:	e8 7d ff ff ff       	call   803955 <syscall>
  8039d8:	83 c4 18             	add    $0x18,%esp
}
  8039db:	90                   	nop
  8039dc:	c9                   	leave  
  8039dd:	c3                   	ret    

008039de <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8039de:	55                   	push   %ebp
  8039df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8039e1:	6a 00                	push   $0x0
  8039e3:	6a 00                	push   $0x0
  8039e5:	6a 00                	push   $0x0
  8039e7:	6a 00                	push   $0x0
  8039e9:	6a 00                	push   $0x0
  8039eb:	6a 04                	push   $0x4
  8039ed:	e8 63 ff ff ff       	call   803955 <syscall>
  8039f2:	83 c4 18             	add    $0x18,%esp
}
  8039f5:	90                   	nop
  8039f6:	c9                   	leave  
  8039f7:	c3                   	ret    

008039f8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8039f8:	55                   	push   %ebp
  8039f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8039fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039fe:	8b 45 08             	mov    0x8(%ebp),%eax
  803a01:	6a 00                	push   $0x0
  803a03:	6a 00                	push   $0x0
  803a05:	6a 00                	push   $0x0
  803a07:	52                   	push   %edx
  803a08:	50                   	push   %eax
  803a09:	6a 08                	push   $0x8
  803a0b:	e8 45 ff ff ff       	call   803955 <syscall>
  803a10:	83 c4 18             	add    $0x18,%esp
}
  803a13:	c9                   	leave  
  803a14:	c3                   	ret    

00803a15 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803a15:	55                   	push   %ebp
  803a16:	89 e5                	mov    %esp,%ebp
  803a18:	56                   	push   %esi
  803a19:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803a1a:	8b 75 18             	mov    0x18(%ebp),%esi
  803a1d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a20:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a23:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a26:	8b 45 08             	mov    0x8(%ebp),%eax
  803a29:	56                   	push   %esi
  803a2a:	53                   	push   %ebx
  803a2b:	51                   	push   %ecx
  803a2c:	52                   	push   %edx
  803a2d:	50                   	push   %eax
  803a2e:	6a 09                	push   $0x9
  803a30:	e8 20 ff ff ff       	call   803955 <syscall>
  803a35:	83 c4 18             	add    $0x18,%esp
}
  803a38:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803a3b:	5b                   	pop    %ebx
  803a3c:	5e                   	pop    %esi
  803a3d:	5d                   	pop    %ebp
  803a3e:	c3                   	ret    

00803a3f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803a3f:	55                   	push   %ebp
  803a40:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803a42:	6a 00                	push   $0x0
  803a44:	6a 00                	push   $0x0
  803a46:	6a 00                	push   $0x0
  803a48:	6a 00                	push   $0x0
  803a4a:	ff 75 08             	pushl  0x8(%ebp)
  803a4d:	6a 0a                	push   $0xa
  803a4f:	e8 01 ff ff ff       	call   803955 <syscall>
  803a54:	83 c4 18             	add    $0x18,%esp
}
  803a57:	c9                   	leave  
  803a58:	c3                   	ret    

00803a59 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803a59:	55                   	push   %ebp
  803a5a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803a5c:	6a 00                	push   $0x0
  803a5e:	6a 00                	push   $0x0
  803a60:	6a 00                	push   $0x0
  803a62:	ff 75 0c             	pushl  0xc(%ebp)
  803a65:	ff 75 08             	pushl  0x8(%ebp)
  803a68:	6a 0b                	push   $0xb
  803a6a:	e8 e6 fe ff ff       	call   803955 <syscall>
  803a6f:	83 c4 18             	add    $0x18,%esp
}
  803a72:	c9                   	leave  
  803a73:	c3                   	ret    

00803a74 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803a74:	55                   	push   %ebp
  803a75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803a77:	6a 00                	push   $0x0
  803a79:	6a 00                	push   $0x0
  803a7b:	6a 00                	push   $0x0
  803a7d:	6a 00                	push   $0x0
  803a7f:	6a 00                	push   $0x0
  803a81:	6a 0c                	push   $0xc
  803a83:	e8 cd fe ff ff       	call   803955 <syscall>
  803a88:	83 c4 18             	add    $0x18,%esp
}
  803a8b:	c9                   	leave  
  803a8c:	c3                   	ret    

00803a8d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803a8d:	55                   	push   %ebp
  803a8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803a90:	6a 00                	push   $0x0
  803a92:	6a 00                	push   $0x0
  803a94:	6a 00                	push   $0x0
  803a96:	6a 00                	push   $0x0
  803a98:	6a 00                	push   $0x0
  803a9a:	6a 0d                	push   $0xd
  803a9c:	e8 b4 fe ff ff       	call   803955 <syscall>
  803aa1:	83 c4 18             	add    $0x18,%esp
}
  803aa4:	c9                   	leave  
  803aa5:	c3                   	ret    

00803aa6 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803aa6:	55                   	push   %ebp
  803aa7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803aa9:	6a 00                	push   $0x0
  803aab:	6a 00                	push   $0x0
  803aad:	6a 00                	push   $0x0
  803aaf:	6a 00                	push   $0x0
  803ab1:	6a 00                	push   $0x0
  803ab3:	6a 0e                	push   $0xe
  803ab5:	e8 9b fe ff ff       	call   803955 <syscall>
  803aba:	83 c4 18             	add    $0x18,%esp
}
  803abd:	c9                   	leave  
  803abe:	c3                   	ret    

00803abf <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803abf:	55                   	push   %ebp
  803ac0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803ac2:	6a 00                	push   $0x0
  803ac4:	6a 00                	push   $0x0
  803ac6:	6a 00                	push   $0x0
  803ac8:	6a 00                	push   $0x0
  803aca:	6a 00                	push   $0x0
  803acc:	6a 0f                	push   $0xf
  803ace:	e8 82 fe ff ff       	call   803955 <syscall>
  803ad3:	83 c4 18             	add    $0x18,%esp
}
  803ad6:	c9                   	leave  
  803ad7:	c3                   	ret    

00803ad8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803ad8:	55                   	push   %ebp
  803ad9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803adb:	6a 00                	push   $0x0
  803add:	6a 00                	push   $0x0
  803adf:	6a 00                	push   $0x0
  803ae1:	6a 00                	push   $0x0
  803ae3:	ff 75 08             	pushl  0x8(%ebp)
  803ae6:	6a 10                	push   $0x10
  803ae8:	e8 68 fe ff ff       	call   803955 <syscall>
  803aed:	83 c4 18             	add    $0x18,%esp
}
  803af0:	c9                   	leave  
  803af1:	c3                   	ret    

00803af2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803af2:	55                   	push   %ebp
  803af3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803af5:	6a 00                	push   $0x0
  803af7:	6a 00                	push   $0x0
  803af9:	6a 00                	push   $0x0
  803afb:	6a 00                	push   $0x0
  803afd:	6a 00                	push   $0x0
  803aff:	6a 11                	push   $0x11
  803b01:	e8 4f fe ff ff       	call   803955 <syscall>
  803b06:	83 c4 18             	add    $0x18,%esp
}
  803b09:	90                   	nop
  803b0a:	c9                   	leave  
  803b0b:	c3                   	ret    

00803b0c <sys_cputc>:

void
sys_cputc(const char c)
{
  803b0c:	55                   	push   %ebp
  803b0d:	89 e5                	mov    %esp,%ebp
  803b0f:	83 ec 04             	sub    $0x4,%esp
  803b12:	8b 45 08             	mov    0x8(%ebp),%eax
  803b15:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803b18:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b1c:	6a 00                	push   $0x0
  803b1e:	6a 00                	push   $0x0
  803b20:	6a 00                	push   $0x0
  803b22:	6a 00                	push   $0x0
  803b24:	50                   	push   %eax
  803b25:	6a 01                	push   $0x1
  803b27:	e8 29 fe ff ff       	call   803955 <syscall>
  803b2c:	83 c4 18             	add    $0x18,%esp
}
  803b2f:	90                   	nop
  803b30:	c9                   	leave  
  803b31:	c3                   	ret    

00803b32 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803b32:	55                   	push   %ebp
  803b33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803b35:	6a 00                	push   $0x0
  803b37:	6a 00                	push   $0x0
  803b39:	6a 00                	push   $0x0
  803b3b:	6a 00                	push   $0x0
  803b3d:	6a 00                	push   $0x0
  803b3f:	6a 14                	push   $0x14
  803b41:	e8 0f fe ff ff       	call   803955 <syscall>
  803b46:	83 c4 18             	add    $0x18,%esp
}
  803b49:	90                   	nop
  803b4a:	c9                   	leave  
  803b4b:	c3                   	ret    

00803b4c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803b4c:	55                   	push   %ebp
  803b4d:	89 e5                	mov    %esp,%ebp
  803b4f:	83 ec 04             	sub    $0x4,%esp
  803b52:	8b 45 10             	mov    0x10(%ebp),%eax
  803b55:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803b58:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b5b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803b5f:	8b 45 08             	mov    0x8(%ebp),%eax
  803b62:	6a 00                	push   $0x0
  803b64:	51                   	push   %ecx
  803b65:	52                   	push   %edx
  803b66:	ff 75 0c             	pushl  0xc(%ebp)
  803b69:	50                   	push   %eax
  803b6a:	6a 15                	push   $0x15
  803b6c:	e8 e4 fd ff ff       	call   803955 <syscall>
  803b71:	83 c4 18             	add    $0x18,%esp
}
  803b74:	c9                   	leave  
  803b75:	c3                   	ret    

00803b76 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803b76:	55                   	push   %ebp
  803b77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803b79:	8b 55 10             	mov    0x10(%ebp),%edx
  803b7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b7f:	6a 00                	push   $0x0
  803b81:	6a 00                	push   $0x0
  803b83:	52                   	push   %edx
  803b84:	50                   	push   %eax
  803b85:	ff 75 08             	pushl  0x8(%ebp)
  803b88:	6a 16                	push   $0x16
  803b8a:	e8 c6 fd ff ff       	call   803955 <syscall>
  803b8f:	83 c4 18             	add    $0x18,%esp
}
  803b92:	c9                   	leave  
  803b93:	c3                   	ret    

00803b94 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803b94:	55                   	push   %ebp
  803b95:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803b97:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  803b9d:	6a 00                	push   $0x0
  803b9f:	6a 00                	push   $0x0
  803ba1:	6a 00                	push   $0x0
  803ba3:	52                   	push   %edx
  803ba4:	50                   	push   %eax
  803ba5:	6a 17                	push   $0x17
  803ba7:	e8 a9 fd ff ff       	call   803955 <syscall>
  803bac:	83 c4 18             	add    $0x18,%esp
}
  803baf:	c9                   	leave  
  803bb0:	c3                   	ret    

00803bb1 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803bb1:	55                   	push   %ebp
  803bb2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bb7:	8b 45 08             	mov    0x8(%ebp),%eax
  803bba:	6a 00                	push   $0x0
  803bbc:	6a 00                	push   $0x0
  803bbe:	6a 00                	push   $0x0
  803bc0:	52                   	push   %edx
  803bc1:	50                   	push   %eax
  803bc2:	6a 18                	push   $0x18
  803bc4:	e8 8c fd ff ff       	call   803955 <syscall>
  803bc9:	83 c4 18             	add    $0x18,%esp
}
  803bcc:	c9                   	leave  
  803bcd:	c3                   	ret    

00803bce <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803bce:	55                   	push   %ebp
  803bcf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  803bd4:	6a 00                	push   $0x0
  803bd6:	ff 75 14             	pushl  0x14(%ebp)
  803bd9:	ff 75 10             	pushl  0x10(%ebp)
  803bdc:	ff 75 0c             	pushl  0xc(%ebp)
  803bdf:	50                   	push   %eax
  803be0:	6a 19                	push   $0x19
  803be2:	e8 6e fd ff ff       	call   803955 <syscall>
  803be7:	83 c4 18             	add    $0x18,%esp
}
  803bea:	c9                   	leave  
  803beb:	c3                   	ret    

00803bec <sys_run_env>:

void sys_run_env(int32 envId)
{
  803bec:	55                   	push   %ebp
  803bed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803bef:	8b 45 08             	mov    0x8(%ebp),%eax
  803bf2:	6a 00                	push   $0x0
  803bf4:	6a 00                	push   $0x0
  803bf6:	6a 00                	push   $0x0
  803bf8:	6a 00                	push   $0x0
  803bfa:	50                   	push   %eax
  803bfb:	6a 1a                	push   $0x1a
  803bfd:	e8 53 fd ff ff       	call   803955 <syscall>
  803c02:	83 c4 18             	add    $0x18,%esp
}
  803c05:	90                   	nop
  803c06:	c9                   	leave  
  803c07:	c3                   	ret    

00803c08 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803c08:	55                   	push   %ebp
  803c09:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803c0b:	8b 45 08             	mov    0x8(%ebp),%eax
  803c0e:	6a 00                	push   $0x0
  803c10:	6a 00                	push   $0x0
  803c12:	6a 00                	push   $0x0
  803c14:	6a 00                	push   $0x0
  803c16:	50                   	push   %eax
  803c17:	6a 1b                	push   $0x1b
  803c19:	e8 37 fd ff ff       	call   803955 <syscall>
  803c1e:	83 c4 18             	add    $0x18,%esp
}
  803c21:	c9                   	leave  
  803c22:	c3                   	ret    

00803c23 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803c23:	55                   	push   %ebp
  803c24:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803c26:	6a 00                	push   $0x0
  803c28:	6a 00                	push   $0x0
  803c2a:	6a 00                	push   $0x0
  803c2c:	6a 00                	push   $0x0
  803c2e:	6a 00                	push   $0x0
  803c30:	6a 05                	push   $0x5
  803c32:	e8 1e fd ff ff       	call   803955 <syscall>
  803c37:	83 c4 18             	add    $0x18,%esp
}
  803c3a:	c9                   	leave  
  803c3b:	c3                   	ret    

00803c3c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803c3c:	55                   	push   %ebp
  803c3d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803c3f:	6a 00                	push   $0x0
  803c41:	6a 00                	push   $0x0
  803c43:	6a 00                	push   $0x0
  803c45:	6a 00                	push   $0x0
  803c47:	6a 00                	push   $0x0
  803c49:	6a 06                	push   $0x6
  803c4b:	e8 05 fd ff ff       	call   803955 <syscall>
  803c50:	83 c4 18             	add    $0x18,%esp
}
  803c53:	c9                   	leave  
  803c54:	c3                   	ret    

00803c55 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803c55:	55                   	push   %ebp
  803c56:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803c58:	6a 00                	push   $0x0
  803c5a:	6a 00                	push   $0x0
  803c5c:	6a 00                	push   $0x0
  803c5e:	6a 00                	push   $0x0
  803c60:	6a 00                	push   $0x0
  803c62:	6a 07                	push   $0x7
  803c64:	e8 ec fc ff ff       	call   803955 <syscall>
  803c69:	83 c4 18             	add    $0x18,%esp
}
  803c6c:	c9                   	leave  
  803c6d:	c3                   	ret    

00803c6e <sys_exit_env>:


void sys_exit_env(void)
{
  803c6e:	55                   	push   %ebp
  803c6f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803c71:	6a 00                	push   $0x0
  803c73:	6a 00                	push   $0x0
  803c75:	6a 00                	push   $0x0
  803c77:	6a 00                	push   $0x0
  803c79:	6a 00                	push   $0x0
  803c7b:	6a 1c                	push   $0x1c
  803c7d:	e8 d3 fc ff ff       	call   803955 <syscall>
  803c82:	83 c4 18             	add    $0x18,%esp
}
  803c85:	90                   	nop
  803c86:	c9                   	leave  
  803c87:	c3                   	ret    

00803c88 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803c88:	55                   	push   %ebp
  803c89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803c8b:	6a 00                	push   $0x0
  803c8d:	6a 00                	push   $0x0
  803c8f:	ff 75 10             	pushl  0x10(%ebp)
  803c92:	ff 75 0c             	pushl  0xc(%ebp)
  803c95:	ff 75 08             	pushl  0x8(%ebp)
  803c98:	6a 13                	push   $0x13
  803c9a:	e8 b6 fc ff ff       	call   803955 <syscall>
  803c9f:	83 c4 18             	add    $0x18,%esp
	return ;
  803ca2:	90                   	nop
}
  803ca3:	c9                   	leave  
  803ca4:	c3                   	ret    

00803ca5 <sys_rcr2>:
uint32 sys_rcr2()
{
  803ca5:	55                   	push   %ebp
  803ca6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803ca8:	6a 00                	push   $0x0
  803caa:	6a 00                	push   $0x0
  803cac:	6a 00                	push   $0x0
  803cae:	6a 00                	push   $0x0
  803cb0:	6a 00                	push   $0x0
  803cb2:	6a 1e                	push   $0x1e
  803cb4:	e8 9c fc ff ff       	call   803955 <syscall>
  803cb9:	83 c4 18             	add    $0x18,%esp
}
  803cbc:	c9                   	leave  
  803cbd:	c3                   	ret    

00803cbe <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803cbe:	55                   	push   %ebp
  803cbf:	89 e5                	mov    %esp,%ebp
  803cc1:	83 ec 04             	sub    $0x4,%esp
  803cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  803cc7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803cca:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803cce:	6a 00                	push   $0x0
  803cd0:	6a 00                	push   $0x0
  803cd2:	6a 00                	push   $0x0
  803cd4:	6a 00                	push   $0x0
  803cd6:	50                   	push   %eax
  803cd7:	6a 1f                	push   $0x1f
  803cd9:	e8 77 fc ff ff       	call   803955 <syscall>
  803cde:	83 c4 18             	add    $0x18,%esp
	return ;
  803ce1:	90                   	nop
}
  803ce2:	c9                   	leave  
  803ce3:	c3                   	ret    

00803ce4 <rsttst>:
void rsttst()
{
  803ce4:	55                   	push   %ebp
  803ce5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803ce7:	6a 00                	push   $0x0
  803ce9:	6a 00                	push   $0x0
  803ceb:	6a 00                	push   $0x0
  803ced:	6a 00                	push   $0x0
  803cef:	6a 00                	push   $0x0
  803cf1:	6a 21                	push   $0x21
  803cf3:	e8 5d fc ff ff       	call   803955 <syscall>
  803cf8:	83 c4 18             	add    $0x18,%esp
	return ;
  803cfb:	90                   	nop
}
  803cfc:	c9                   	leave  
  803cfd:	c3                   	ret    

00803cfe <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803cfe:	55                   	push   %ebp
  803cff:	89 e5                	mov    %esp,%ebp
  803d01:	83 ec 04             	sub    $0x4,%esp
  803d04:	8b 45 14             	mov    0x14(%ebp),%eax
  803d07:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803d0a:	8b 55 18             	mov    0x18(%ebp),%edx
  803d0d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803d11:	52                   	push   %edx
  803d12:	50                   	push   %eax
  803d13:	ff 75 10             	pushl  0x10(%ebp)
  803d16:	ff 75 0c             	pushl  0xc(%ebp)
  803d19:	ff 75 08             	pushl  0x8(%ebp)
  803d1c:	6a 20                	push   $0x20
  803d1e:	e8 32 fc ff ff       	call   803955 <syscall>
  803d23:	83 c4 18             	add    $0x18,%esp
	return ;
  803d26:	90                   	nop
}
  803d27:	c9                   	leave  
  803d28:	c3                   	ret    

00803d29 <chktst>:
void chktst(uint32 n)
{
  803d29:	55                   	push   %ebp
  803d2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803d2c:	6a 00                	push   $0x0
  803d2e:	6a 00                	push   $0x0
  803d30:	6a 00                	push   $0x0
  803d32:	6a 00                	push   $0x0
  803d34:	ff 75 08             	pushl  0x8(%ebp)
  803d37:	6a 22                	push   $0x22
  803d39:	e8 17 fc ff ff       	call   803955 <syscall>
  803d3e:	83 c4 18             	add    $0x18,%esp
	return ;
  803d41:	90                   	nop
}
  803d42:	c9                   	leave  
  803d43:	c3                   	ret    

00803d44 <inctst>:

void inctst()
{
  803d44:	55                   	push   %ebp
  803d45:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803d47:	6a 00                	push   $0x0
  803d49:	6a 00                	push   $0x0
  803d4b:	6a 00                	push   $0x0
  803d4d:	6a 00                	push   $0x0
  803d4f:	6a 00                	push   $0x0
  803d51:	6a 23                	push   $0x23
  803d53:	e8 fd fb ff ff       	call   803955 <syscall>
  803d58:	83 c4 18             	add    $0x18,%esp
	return ;
  803d5b:	90                   	nop
}
  803d5c:	c9                   	leave  
  803d5d:	c3                   	ret    

00803d5e <gettst>:
uint32 gettst()
{
  803d5e:	55                   	push   %ebp
  803d5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803d61:	6a 00                	push   $0x0
  803d63:	6a 00                	push   $0x0
  803d65:	6a 00                	push   $0x0
  803d67:	6a 00                	push   $0x0
  803d69:	6a 00                	push   $0x0
  803d6b:	6a 24                	push   $0x24
  803d6d:	e8 e3 fb ff ff       	call   803955 <syscall>
  803d72:	83 c4 18             	add    $0x18,%esp
}
  803d75:	c9                   	leave  
  803d76:	c3                   	ret    

00803d77 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803d77:	55                   	push   %ebp
  803d78:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803d7a:	6a 00                	push   $0x0
  803d7c:	6a 00                	push   $0x0
  803d7e:	6a 00                	push   $0x0
  803d80:	6a 00                	push   $0x0
  803d82:	6a 00                	push   $0x0
  803d84:	6a 25                	push   $0x25
  803d86:	e8 ca fb ff ff       	call   803955 <syscall>
  803d8b:	83 c4 18             	add    $0x18,%esp
  803d8e:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  803d93:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  803d98:	c9                   	leave  
  803d99:	c3                   	ret    

00803d9a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803d9a:	55                   	push   %ebp
  803d9b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803d9d:	8b 45 08             	mov    0x8(%ebp),%eax
  803da0:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803da5:	6a 00                	push   $0x0
  803da7:	6a 00                	push   $0x0
  803da9:	6a 00                	push   $0x0
  803dab:	6a 00                	push   $0x0
  803dad:	ff 75 08             	pushl  0x8(%ebp)
  803db0:	6a 26                	push   $0x26
  803db2:	e8 9e fb ff ff       	call   803955 <syscall>
  803db7:	83 c4 18             	add    $0x18,%esp
	return ;
  803dba:	90                   	nop
}
  803dbb:	c9                   	leave  
  803dbc:	c3                   	ret    

00803dbd <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803dbd:	55                   	push   %ebp
  803dbe:	89 e5                	mov    %esp,%ebp
  803dc0:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803dc1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803dc4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803dc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  803dca:	8b 45 08             	mov    0x8(%ebp),%eax
  803dcd:	6a 00                	push   $0x0
  803dcf:	53                   	push   %ebx
  803dd0:	51                   	push   %ecx
  803dd1:	52                   	push   %edx
  803dd2:	50                   	push   %eax
  803dd3:	6a 27                	push   $0x27
  803dd5:	e8 7b fb ff ff       	call   803955 <syscall>
  803dda:	83 c4 18             	add    $0x18,%esp
}
  803ddd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803de0:	c9                   	leave  
  803de1:	c3                   	ret    

00803de2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803de2:	55                   	push   %ebp
  803de3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803de5:	8b 55 0c             	mov    0xc(%ebp),%edx
  803de8:	8b 45 08             	mov    0x8(%ebp),%eax
  803deb:	6a 00                	push   $0x0
  803ded:	6a 00                	push   $0x0
  803def:	6a 00                	push   $0x0
  803df1:	52                   	push   %edx
  803df2:	50                   	push   %eax
  803df3:	6a 28                	push   $0x28
  803df5:	e8 5b fb ff ff       	call   803955 <syscall>
  803dfa:	83 c4 18             	add    $0x18,%esp
}
  803dfd:	c9                   	leave  
  803dfe:	c3                   	ret    

00803dff <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803dff:	55                   	push   %ebp
  803e00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803e02:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e05:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e08:	8b 45 08             	mov    0x8(%ebp),%eax
  803e0b:	6a 00                	push   $0x0
  803e0d:	51                   	push   %ecx
  803e0e:	ff 75 10             	pushl  0x10(%ebp)
  803e11:	52                   	push   %edx
  803e12:	50                   	push   %eax
  803e13:	6a 29                	push   $0x29
  803e15:	e8 3b fb ff ff       	call   803955 <syscall>
  803e1a:	83 c4 18             	add    $0x18,%esp
}
  803e1d:	c9                   	leave  
  803e1e:	c3                   	ret    

00803e1f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803e1f:	55                   	push   %ebp
  803e20:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803e22:	6a 00                	push   $0x0
  803e24:	6a 00                	push   $0x0
  803e26:	ff 75 10             	pushl  0x10(%ebp)
  803e29:	ff 75 0c             	pushl  0xc(%ebp)
  803e2c:	ff 75 08             	pushl  0x8(%ebp)
  803e2f:	6a 12                	push   $0x12
  803e31:	e8 1f fb ff ff       	call   803955 <syscall>
  803e36:	83 c4 18             	add    $0x18,%esp
	return ;
  803e39:	90                   	nop
}
  803e3a:	c9                   	leave  
  803e3b:	c3                   	ret    

00803e3c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803e3c:	55                   	push   %ebp
  803e3d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803e3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e42:	8b 45 08             	mov    0x8(%ebp),%eax
  803e45:	6a 00                	push   $0x0
  803e47:	6a 00                	push   $0x0
  803e49:	6a 00                	push   $0x0
  803e4b:	52                   	push   %edx
  803e4c:	50                   	push   %eax
  803e4d:	6a 2a                	push   $0x2a
  803e4f:	e8 01 fb ff ff       	call   803955 <syscall>
  803e54:	83 c4 18             	add    $0x18,%esp
	return;
  803e57:	90                   	nop
}
  803e58:	c9                   	leave  
  803e59:	c3                   	ret    

00803e5a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803e5a:	55                   	push   %ebp
  803e5b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803e5d:	6a 00                	push   $0x0
  803e5f:	6a 00                	push   $0x0
  803e61:	6a 00                	push   $0x0
  803e63:	6a 00                	push   $0x0
  803e65:	6a 00                	push   $0x0
  803e67:	6a 2b                	push   $0x2b
  803e69:	e8 e7 fa ff ff       	call   803955 <syscall>
  803e6e:	83 c4 18             	add    $0x18,%esp
}
  803e71:	c9                   	leave  
  803e72:	c3                   	ret    

00803e73 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803e73:	55                   	push   %ebp
  803e74:	89 e5                	mov    %esp,%ebp
  803e76:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803e79:	83 ec 04             	sub    $0x4,%esp
  803e7c:	68 28 60 80 00       	push   $0x806028
  803e81:	68 0a 01 00 00       	push   $0x10a
  803e86:	68 38 60 80 00       	push   $0x806038
  803e8b:	e8 99 e0 ff ff       	call   801f29 <_panic>

00803e90 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803e90:	55                   	push   %ebp
  803e91:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803e93:	6a 00                	push   $0x0
  803e95:	6a 00                	push   $0x0
  803e97:	6a 00                	push   $0x0
  803e99:	ff 75 0c             	pushl  0xc(%ebp)
  803e9c:	ff 75 08             	pushl  0x8(%ebp)
  803e9f:	6a 33                	push   $0x33
  803ea1:	e8 af fa ff ff       	call   803955 <syscall>
  803ea6:	83 c4 18             	add    $0x18,%esp
	return;
  803ea9:	90                   	nop
}
  803eaa:	c9                   	leave  
  803eab:	c3                   	ret    

00803eac <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803eac:	55                   	push   %ebp
  803ead:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803eaf:	6a 00                	push   $0x0
  803eb1:	6a 00                	push   $0x0
  803eb3:	6a 00                	push   $0x0
  803eb5:	ff 75 0c             	pushl  0xc(%ebp)
  803eb8:	ff 75 08             	pushl  0x8(%ebp)
  803ebb:	6a 34                	push   $0x34
  803ebd:	e8 93 fa ff ff       	call   803955 <syscall>
  803ec2:	83 c4 18             	add    $0x18,%esp
	return ;
  803ec5:	90                   	nop
}
  803ec6:	c9                   	leave  
  803ec7:	c3                   	ret    

00803ec8 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803ec8:	55                   	push   %ebp
  803ec9:	89 e5                	mov    %esp,%ebp
  803ecb:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803ece:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803ed5:	eb 36                	jmp    803f0d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803ed7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803eda:	c1 e0 04             	shl    $0x4,%eax
  803edd:	05 60 72 94 00       	add    $0x947260,%eax
  803ee2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ee8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803eeb:	c1 e0 04             	shl    $0x4,%eax
  803eee:	05 64 72 94 00       	add    $0x947264,%eax
  803ef3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ef9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803efc:	c1 e0 04             	shl    $0x4,%eax
  803eff:	05 6c 72 94 00       	add    $0x94726c,%eax
  803f04:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803f0a:	ff 45 fc             	incl   -0x4(%ebp)
  803f0d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803f11:	7e c4                	jle    803ed7 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803f13:	90                   	nop
  803f14:	c9                   	leave  
  803f15:	c3                   	ret    

00803f16 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803f16:	55                   	push   %ebp
  803f17:	89 e5                	mov    %esp,%ebp
  803f19:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f1c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803f23:	eb 24                	jmp    803f49 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803f25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f28:	c1 e0 04             	shl    $0x4,%eax
  803f2b:	05 6c 72 94 00       	add    $0x94726c,%eax
  803f30:	8b 00                	mov    (%eax),%eax
  803f32:	83 ec 04             	sub    $0x4,%esp
  803f35:	50                   	push   %eax
  803f36:	ff 75 f4             	pushl  -0xc(%ebp)
  803f39:	68 48 60 80 00       	push   $0x806048
  803f3e:	e8 b4 e2 ff ff       	call   8021f7 <cprintf>
  803f43:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f46:	ff 45 f4             	incl   -0xc(%ebp)
  803f49:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803f4d:	7e d6                	jle    803f25 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803f4f:	90                   	nop
  803f50:	c9                   	leave  
  803f51:	c3                   	ret    

00803f52 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803f52:	55                   	push   %ebp
  803f53:	89 e5                	mov    %esp,%ebp
  803f55:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803f58:	8b 45 08             	mov    0x8(%ebp),%eax
  803f5b:	83 e8 0a             	sub    $0xa,%eax
  803f5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803f61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803f64:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803f67:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803f6a:	8a 00                	mov    (%eax),%al
  803f6c:	0f b6 c0             	movzbl %al,%eax
  803f6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803f72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f75:	ba 01 00 00 00       	mov    $0x1,%edx
  803f7a:	88 c1                	mov    %al,%cl
  803f7c:	d3 e2                	shl    %cl,%edx
  803f7e:	89 d0                	mov    %edx,%eax

}
  803f80:	c9                   	leave  
  803f81:	c3                   	ret    

00803f82 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803f82:	55                   	push   %ebp
  803f83:	89 e5                	mov    %esp,%ebp
  803f85:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803f88:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803f8c:	75 0a                	jne    803f98 <alloc_block+0x16>
  803f8e:	b8 00 00 00 00       	mov    $0x0,%eax
  803f93:	e9 9e 04 00 00       	jmp    804436 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803f98:	8b 45 08             	mov    0x8(%ebp),%eax
  803f9b:	83 c0 0a             	add    $0xa,%eax
  803f9e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803fa1:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803fa8:	eb 1e                	jmp    803fc8 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803faa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fad:	ba 01 00 00 00       	mov    $0x1,%edx
  803fb2:	88 c1                	mov    %al,%cl
  803fb4:	d3 e2                	shl    %cl,%edx
  803fb6:	89 d0                	mov    %edx,%eax
  803fb8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803fbb:	72 08                	jb     803fc5 <alloc_block+0x43>
			level=i;
  803fbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fc0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803fc3:	eb 09                	jmp    803fce <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803fc5:	ff 45 f0             	incl   -0x10(%ebp)
  803fc8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803fcc:	7e dc                	jle    803faa <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803fce:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803fd5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803fd8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803fdb:	eb 23                	jmp    804000 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803fdd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fe0:	c1 e0 04             	shl    $0x4,%eax
  803fe3:	05 6c 72 94 00       	add    $0x94726c,%eax
  803fe8:	8b 00                	mov    (%eax),%eax
  803fea:	85 c0                	test   %eax,%eax
  803fec:	74 0f                	je     803ffd <alloc_block+0x7b>
			found = 1;
  803fee:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803ff5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ff8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803ffb:	eb 09                	jmp    804006 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803ffd:	ff 45 e4             	incl   -0x1c(%ebp)
  804000:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  804004:	7e d7                	jle    803fdd <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  804006:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80400a:	0f 85 4e 03 00 00    	jne    80435e <alloc_block+0x3dc>

		void *address = create_buddy_space();
  804010:	e8 57 f2 ff ff       	call   80326c <create_buddy_space>
  804015:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  804018:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80401c:	75 0a                	jne    804028 <alloc_block+0xa6>
  80401e:	b8 00 00 00 00       	mov    $0x0,%eax
  804023:	e9 0e 04 00 00       	jmp    804436 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  804028:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80402b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80402e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804031:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  804034:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804037:	05 00 08 00 00       	add    $0x800,%eax
  80403c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80403f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804042:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  804045:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804048:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80404c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80404f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  804052:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804055:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  804059:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80405c:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80405f:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804063:	75 14                	jne    804079 <alloc_block+0xf7>
  804065:	83 ec 04             	sub    $0x4,%esp
  804068:	68 58 60 80 00       	push   $0x806058
  80406d:	6a 5a                	push   $0x5a
  80406f:	68 7b 60 80 00       	push   $0x80607b
  804074:	e8 b0 de ff ff       	call   801f29 <_panic>
  804079:	8b 15 10 73 94 00    	mov    0x947310,%edx
  80407f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804082:	89 50 02             	mov    %edx,0x2(%eax)
  804085:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804088:	8b 40 02             	mov    0x2(%eax),%eax
  80408b:	85 c0                	test   %eax,%eax
  80408d:	74 0d                	je     80409c <alloc_block+0x11a>
  80408f:	a1 10 73 94 00       	mov    0x947310,%eax
  804094:	8b 55 cc             	mov    -0x34(%ebp),%edx
  804097:	89 50 06             	mov    %edx,0x6(%eax)
  80409a:	eb 08                	jmp    8040a4 <alloc_block+0x122>
  80409c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80409f:	a3 14 73 94 00       	mov    %eax,0x947314
  8040a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040a7:	a3 10 73 94 00       	mov    %eax,0x947310
  8040ac:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040af:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040b6:	a1 1c 73 94 00       	mov    0x94731c,%eax
  8040bb:	40                   	inc    %eax
  8040bc:	a3 1c 73 94 00       	mov    %eax,0x94731c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8040c1:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8040c5:	75 14                	jne    8040db <alloc_block+0x159>
  8040c7:	83 ec 04             	sub    $0x4,%esp
  8040ca:	68 58 60 80 00       	push   $0x806058
  8040cf:	6a 5b                	push   $0x5b
  8040d1:	68 7b 60 80 00       	push   $0x80607b
  8040d6:	e8 4e de ff ff       	call   801f29 <_panic>
  8040db:	8b 15 10 73 94 00    	mov    0x947310,%edx
  8040e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040e4:	89 50 02             	mov    %edx,0x2(%eax)
  8040e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040ea:	8b 40 02             	mov    0x2(%eax),%eax
  8040ed:	85 c0                	test   %eax,%eax
  8040ef:	74 0d                	je     8040fe <alloc_block+0x17c>
  8040f1:	a1 10 73 94 00       	mov    0x947310,%eax
  8040f6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8040f9:	89 50 06             	mov    %edx,0x6(%eax)
  8040fc:	eb 08                	jmp    804106 <alloc_block+0x184>
  8040fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804101:	a3 14 73 94 00       	mov    %eax,0x947314
  804106:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804109:	a3 10 73 94 00       	mov    %eax,0x947310
  80410e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804111:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804118:	a1 1c 73 94 00       	mov    0x94731c,%eax
  80411d:	40                   	inc    %eax
  80411e:	a3 1c 73 94 00       	mov    %eax,0x94731c
		first_free_level=BUDDY_UPPER_LEVEL;
  804123:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80412a:	e9 2f 02 00 00       	jmp    80435e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80412f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804132:	c1 e0 04             	shl    $0x4,%eax
  804135:	05 60 72 94 00       	add    $0x947260,%eax
  80413a:	8b 00                	mov    (%eax),%eax
  80413c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80413f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804143:	75 14                	jne    804159 <alloc_block+0x1d7>
  804145:	83 ec 04             	sub    $0x4,%esp
  804148:	68 93 60 80 00       	push   $0x806093
  80414d:	6a 62                	push   $0x62
  80414f:	68 7b 60 80 00       	push   $0x80607b
  804154:	e8 d0 dd ff ff       	call   801f29 <_panic>
  804159:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80415c:	8b 40 02             	mov    0x2(%eax),%eax
  80415f:	85 c0                	test   %eax,%eax
  804161:	74 11                	je     804174 <alloc_block+0x1f2>
  804163:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804166:	8b 40 02             	mov    0x2(%eax),%eax
  804169:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80416c:	8b 52 06             	mov    0x6(%edx),%edx
  80416f:	89 50 06             	mov    %edx,0x6(%eax)
  804172:	eb 14                	jmp    804188 <alloc_block+0x206>
  804174:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804177:	8b 40 06             	mov    0x6(%eax),%eax
  80417a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80417d:	c1 e2 04             	shl    $0x4,%edx
  804180:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804186:	89 02                	mov    %eax,(%edx)
  804188:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80418b:	8b 40 06             	mov    0x6(%eax),%eax
  80418e:	85 c0                	test   %eax,%eax
  804190:	74 11                	je     8041a3 <alloc_block+0x221>
  804192:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804195:	8b 40 06             	mov    0x6(%eax),%eax
  804198:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80419b:	8b 52 02             	mov    0x2(%edx),%edx
  80419e:	89 50 02             	mov    %edx,0x2(%eax)
  8041a1:	eb 14                	jmp    8041b7 <alloc_block+0x235>
  8041a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041a6:	8b 40 02             	mov    0x2(%eax),%eax
  8041a9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8041ac:	c1 e2 04             	shl    $0x4,%edx
  8041af:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8041b5:	89 02                	mov    %eax,(%edx)
  8041b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041ba:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041c4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041ce:	c1 e0 04             	shl    $0x4,%eax
  8041d1:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041d6:	8b 00                	mov    (%eax),%eax
  8041d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041de:	c1 e0 04             	shl    $0x4,%eax
  8041e1:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041e6:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8041e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041eb:	48                   	dec    %eax
  8041ec:	ba 01 00 00 00       	mov    $0x1,%edx
  8041f1:	88 c1                	mov    %al,%cl
  8041f3:	d3 e2                	shl    %cl,%edx
  8041f5:	89 d0                	mov    %edx,%eax
  8041f7:	89 c2                	mov    %eax,%edx
  8041f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041fc:	31 d0                	xor    %edx,%eax
  8041fe:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  804201:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804204:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  804207:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80420a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80420d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804210:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  804212:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804215:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  804219:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80421c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804220:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804223:	8d 50 ff             	lea    -0x1(%eax),%edx
  804226:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804229:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80422b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80422f:	75 14                	jne    804245 <alloc_block+0x2c3>
  804231:	83 ec 04             	sub    $0x4,%esp
  804234:	68 58 60 80 00       	push   $0x806058
  804239:	6a 69                	push   $0x69
  80423b:	68 7b 60 80 00       	push   $0x80607b
  804240:	e8 e4 dc ff ff       	call   801f29 <_panic>
  804245:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804248:	48                   	dec    %eax
  804249:	c1 e0 04             	shl    $0x4,%eax
  80424c:	05 60 72 94 00       	add    $0x947260,%eax
  804251:	8b 10                	mov    (%eax),%edx
  804253:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804256:	89 50 02             	mov    %edx,0x2(%eax)
  804259:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80425c:	8b 40 02             	mov    0x2(%eax),%eax
  80425f:	85 c0                	test   %eax,%eax
  804261:	74 16                	je     804279 <alloc_block+0x2f7>
  804263:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804266:	48                   	dec    %eax
  804267:	c1 e0 04             	shl    $0x4,%eax
  80426a:	05 60 72 94 00       	add    $0x947260,%eax
  80426f:	8b 00                	mov    (%eax),%eax
  804271:	8b 55 c0             	mov    -0x40(%ebp),%edx
  804274:	89 50 06             	mov    %edx,0x6(%eax)
  804277:	eb 12                	jmp    80428b <alloc_block+0x309>
  804279:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80427c:	48                   	dec    %eax
  80427d:	c1 e0 04             	shl    $0x4,%eax
  804280:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804286:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804289:	89 02                	mov    %eax,(%edx)
  80428b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80428e:	48                   	dec    %eax
  80428f:	c1 e0 04             	shl    $0x4,%eax
  804292:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804298:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80429b:	89 02                	mov    %eax,(%edx)
  80429d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042a0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042aa:	48                   	dec    %eax
  8042ab:	89 c2                	mov    %eax,%edx
  8042ad:	c1 e2 04             	shl    $0x4,%edx
  8042b0:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8042b6:	8b 12                	mov    (%edx),%edx
  8042b8:	42                   	inc    %edx
  8042b9:	c1 e0 04             	shl    $0x4,%eax
  8042bc:	05 6c 72 94 00       	add    $0x94726c,%eax
  8042c1:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8042c3:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8042c7:	75 14                	jne    8042dd <alloc_block+0x35b>
  8042c9:	83 ec 04             	sub    $0x4,%esp
  8042cc:	68 58 60 80 00       	push   $0x806058
  8042d1:	6a 6a                	push   $0x6a
  8042d3:	68 7b 60 80 00       	push   $0x80607b
  8042d8:	e8 4c dc ff ff       	call   801f29 <_panic>
  8042dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042e0:	48                   	dec    %eax
  8042e1:	c1 e0 04             	shl    $0x4,%eax
  8042e4:	05 60 72 94 00       	add    $0x947260,%eax
  8042e9:	8b 10                	mov    (%eax),%edx
  8042eb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042ee:	89 50 02             	mov    %edx,0x2(%eax)
  8042f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042f4:	8b 40 02             	mov    0x2(%eax),%eax
  8042f7:	85 c0                	test   %eax,%eax
  8042f9:	74 16                	je     804311 <alloc_block+0x38f>
  8042fb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042fe:	48                   	dec    %eax
  8042ff:	c1 e0 04             	shl    $0x4,%eax
  804302:	05 60 72 94 00       	add    $0x947260,%eax
  804307:	8b 00                	mov    (%eax),%eax
  804309:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80430c:	89 50 06             	mov    %edx,0x6(%eax)
  80430f:	eb 12                	jmp    804323 <alloc_block+0x3a1>
  804311:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804314:	48                   	dec    %eax
  804315:	c1 e0 04             	shl    $0x4,%eax
  804318:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  80431e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804321:	89 02                	mov    %eax,(%edx)
  804323:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804326:	48                   	dec    %eax
  804327:	c1 e0 04             	shl    $0x4,%eax
  80432a:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804330:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804333:	89 02                	mov    %eax,(%edx)
  804335:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804338:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80433f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804342:	48                   	dec    %eax
  804343:	89 c2                	mov    %eax,%edx
  804345:	c1 e2 04             	shl    $0x4,%edx
  804348:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80434e:	8b 12                	mov    (%edx),%edx
  804350:	42                   	inc    %edx
  804351:	c1 e0 04             	shl    $0x4,%eax
  804354:	05 6c 72 94 00       	add    $0x94726c,%eax
  804359:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80435b:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80435e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804361:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804364:	0f 87 c5 fd ff ff    	ja     80412f <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80436a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80436d:	c1 e0 04             	shl    $0x4,%eax
  804370:	05 60 72 94 00       	add    $0x947260,%eax
  804375:	8b 00                	mov    (%eax),%eax
  804377:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80437a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80437e:	75 14                	jne    804394 <alloc_block+0x412>
  804380:	83 ec 04             	sub    $0x4,%esp
  804383:	68 93 60 80 00       	push   $0x806093
  804388:	6a 6e                	push   $0x6e
  80438a:	68 7b 60 80 00       	push   $0x80607b
  80438f:	e8 95 db ff ff       	call   801f29 <_panic>
  804394:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804397:	8b 40 02             	mov    0x2(%eax),%eax
  80439a:	85 c0                	test   %eax,%eax
  80439c:	74 11                	je     8043af <alloc_block+0x42d>
  80439e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043a1:	8b 40 02             	mov    0x2(%eax),%eax
  8043a4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8043a7:	8b 52 06             	mov    0x6(%edx),%edx
  8043aa:	89 50 06             	mov    %edx,0x6(%eax)
  8043ad:	eb 14                	jmp    8043c3 <alloc_block+0x441>
  8043af:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043b2:	8b 40 06             	mov    0x6(%eax),%eax
  8043b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043b8:	c1 e2 04             	shl    $0x4,%edx
  8043bb:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8043c1:	89 02                	mov    %eax,(%edx)
  8043c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043c6:	8b 40 06             	mov    0x6(%eax),%eax
  8043c9:	85 c0                	test   %eax,%eax
  8043cb:	74 11                	je     8043de <alloc_block+0x45c>
  8043cd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043d0:	8b 40 06             	mov    0x6(%eax),%eax
  8043d3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8043d6:	8b 52 02             	mov    0x2(%edx),%edx
  8043d9:	89 50 02             	mov    %edx,0x2(%eax)
  8043dc:	eb 14                	jmp    8043f2 <alloc_block+0x470>
  8043de:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043e1:	8b 40 02             	mov    0x2(%eax),%eax
  8043e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043e7:	c1 e2 04             	shl    $0x4,%edx
  8043ea:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8043f0:	89 02                	mov    %eax,(%edx)
  8043f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043f5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8043fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043ff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804406:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804409:	c1 e0 04             	shl    $0x4,%eax
  80440c:	05 6c 72 94 00       	add    $0x94726c,%eax
  804411:	8b 00                	mov    (%eax),%eax
  804413:	8d 50 ff             	lea    -0x1(%eax),%edx
  804416:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804419:	c1 e0 04             	shl    $0x4,%eax
  80441c:	05 6c 72 94 00       	add    $0x94726c,%eax
  804421:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804423:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804426:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80442a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80442d:	83 c0 0a             	add    $0xa,%eax
  804430:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804433:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804436:	c9                   	leave  
  804437:	c3                   	ret    

00804438 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804438:	55                   	push   %ebp
  804439:	89 e5                	mov    %esp,%ebp
  80443b:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80443e:	8b 45 08             	mov    0x8(%ebp),%eax
  804441:	83 e8 0a             	sub    $0xa,%eax
  804444:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804447:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80444a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80444d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804450:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804454:	e9 1a 01 00 00       	jmp    804573 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804459:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80445c:	83 c0 0a             	add    $0xa,%eax
  80445f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804462:	ff 75 ec             	pushl  -0x14(%ebp)
  804465:	e8 e8 fa ff ff       	call   803f52 <get_block_size>
  80446a:	83 c4 04             	add    $0x4,%esp
  80446d:	33 45 f4             	xor    -0xc(%ebp),%eax
  804470:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804473:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804476:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804479:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80447c:	8a 40 01             	mov    0x1(%eax),%al
  80447f:	3c 01                	cmp    $0x1,%al
  804481:	0f 85 f9 00 00 00    	jne    804580 <free_block+0x148>
  804487:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80448a:	8a 10                	mov    (%eax),%dl
  80448c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80448f:	8a 00                	mov    (%eax),%al
  804491:	38 c2                	cmp    %al,%dl
  804493:	0f 85 e7 00 00 00    	jne    804580 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804499:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80449c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80449f:	73 06                	jae    8044a7 <free_block+0x6f>
  8044a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8044a7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8044ab:	75 17                	jne    8044c4 <free_block+0x8c>
  8044ad:	83 ec 04             	sub    $0x4,%esp
  8044b0:	68 93 60 80 00       	push   $0x806093
  8044b5:	68 83 00 00 00       	push   $0x83
  8044ba:	68 7b 60 80 00       	push   $0x80607b
  8044bf:	e8 65 da ff ff       	call   801f29 <_panic>
  8044c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044c7:	8b 40 02             	mov    0x2(%eax),%eax
  8044ca:	85 c0                	test   %eax,%eax
  8044cc:	74 11                	je     8044df <free_block+0xa7>
  8044ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044d1:	8b 40 02             	mov    0x2(%eax),%eax
  8044d4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8044d7:	8b 52 06             	mov    0x6(%edx),%edx
  8044da:	89 50 06             	mov    %edx,0x6(%eax)
  8044dd:	eb 19                	jmp    8044f8 <free_block+0xc0>
  8044df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044e2:	8a 00                	mov    (%eax),%al
  8044e4:	0f b6 d0             	movzbl %al,%edx
  8044e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044ea:	8b 40 06             	mov    0x6(%eax),%eax
  8044ed:	c1 e2 04             	shl    $0x4,%edx
  8044f0:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8044f6:	89 02                	mov    %eax,(%edx)
  8044f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044fb:	8b 40 06             	mov    0x6(%eax),%eax
  8044fe:	85 c0                	test   %eax,%eax
  804500:	74 11                	je     804513 <free_block+0xdb>
  804502:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804505:	8b 40 06             	mov    0x6(%eax),%eax
  804508:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80450b:	8b 52 02             	mov    0x2(%edx),%edx
  80450e:	89 50 02             	mov    %edx,0x2(%eax)
  804511:	eb 19                	jmp    80452c <free_block+0xf4>
  804513:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804516:	8a 00                	mov    (%eax),%al
  804518:	0f b6 d0             	movzbl %al,%edx
  80451b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80451e:	8b 40 02             	mov    0x2(%eax),%eax
  804521:	c1 e2 04             	shl    $0x4,%edx
  804524:	81 c2 60 72 94 00    	add    $0x947260,%edx
  80452a:	89 02                	mov    %eax,(%edx)
  80452c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80452f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804536:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804539:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804540:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804543:	8a 00                	mov    (%eax),%al
  804545:	0f b6 c0             	movzbl %al,%eax
  804548:	89 c2                	mov    %eax,%edx
  80454a:	c1 e2 04             	shl    $0x4,%edx
  80454d:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804553:	8b 12                	mov    (%edx),%edx
  804555:	4a                   	dec    %edx
  804556:	c1 e0 04             	shl    $0x4,%eax
  804559:	05 6c 72 94 00       	add    $0x94726c,%eax
  80455e:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804560:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804563:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804566:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804569:	8a 00                	mov    (%eax),%al
  80456b:	8d 50 01             	lea    0x1(%eax),%edx
  80456e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804571:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804573:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804576:	8a 00                	mov    (%eax),%al
  804578:	3c 0b                	cmp    $0xb,%al
  80457a:	0f 86 d9 fe ff ff    	jbe    804459 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804580:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804583:	8a 00                	mov    (%eax),%al
  804585:	3c 0b                	cmp    $0xb,%al
  804587:	76 1c                	jbe    8045a5 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804589:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80458c:	83 c0 0a             	add    $0xa,%eax
  80458f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804592:	83 ec 0c             	sub    $0xc,%esp
  804595:	ff 75 e0             	pushl  -0x20(%ebp)
  804598:	e8 19 ed ff ff       	call   8032b6 <delete_buddy_space>
  80459d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8045a0:	e9 af 00 00 00       	jmp    804654 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8045a5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8045a9:	75 17                	jne    8045c2 <free_block+0x18a>
  8045ab:	83 ec 04             	sub    $0x4,%esp
  8045ae:	68 58 60 80 00       	push   $0x806058
  8045b3:	68 8d 00 00 00       	push   $0x8d
  8045b8:	68 7b 60 80 00       	push   $0x80607b
  8045bd:	e8 67 d9 ff ff       	call   801f29 <_panic>
  8045c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045c5:	8a 00                	mov    (%eax),%al
  8045c7:	0f b6 c0             	movzbl %al,%eax
  8045ca:	c1 e0 04             	shl    $0x4,%eax
  8045cd:	05 60 72 94 00       	add    $0x947260,%eax
  8045d2:	8b 10                	mov    (%eax),%edx
  8045d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045d7:	89 50 02             	mov    %edx,0x2(%eax)
  8045da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045dd:	8b 40 02             	mov    0x2(%eax),%eax
  8045e0:	85 c0                	test   %eax,%eax
  8045e2:	74 1a                	je     8045fe <free_block+0x1c6>
  8045e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045e7:	8a 00                	mov    (%eax),%al
  8045e9:	0f b6 c0             	movzbl %al,%eax
  8045ec:	c1 e0 04             	shl    $0x4,%eax
  8045ef:	05 60 72 94 00       	add    $0x947260,%eax
  8045f4:	8b 00                	mov    (%eax),%eax
  8045f6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8045f9:	89 50 06             	mov    %edx,0x6(%eax)
  8045fc:	eb 16                	jmp    804614 <free_block+0x1dc>
  8045fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804601:	8a 00                	mov    (%eax),%al
  804603:	0f b6 c0             	movzbl %al,%eax
  804606:	c1 e0 04             	shl    $0x4,%eax
  804609:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  80460f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804612:	89 02                	mov    %eax,(%edx)
  804614:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804617:	8a 00                	mov    (%eax),%al
  804619:	0f b6 c0             	movzbl %al,%eax
  80461c:	c1 e0 04             	shl    $0x4,%eax
  80461f:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804625:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804628:	89 02                	mov    %eax,(%edx)
  80462a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80462d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804634:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804637:	8a 00                	mov    (%eax),%al
  804639:	0f b6 c0             	movzbl %al,%eax
  80463c:	89 c2                	mov    %eax,%edx
  80463e:	c1 e2 04             	shl    $0x4,%edx
  804641:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804647:	8b 12                	mov    (%edx),%edx
  804649:	42                   	inc    %edx
  80464a:	c1 e0 04             	shl    $0x4,%eax
  80464d:	05 6c 72 94 00       	add    $0x94726c,%eax
  804652:	89 10                	mov    %edx,(%eax)
}
  804654:	90                   	nop
  804655:	c9                   	leave  
  804656:	c3                   	ret    

00804657 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804657:	55                   	push   %ebp
  804658:	89 e5                	mov    %esp,%ebp
  80465a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80465d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804661:	75 13                	jne    804676 <realloc_block+0x1f>
  804663:	83 ec 0c             	sub    $0xc,%esp
  804666:	ff 75 0c             	pushl  0xc(%ebp)
  804669:	e8 14 f9 ff ff       	call   803f82 <alloc_block>
  80466e:	83 c4 10             	add    $0x10,%esp
  804671:	e9 a7 03 00 00       	jmp    804a1d <realloc_block+0x3c6>
	if(newSize==0){
  804676:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80467a:	75 18                	jne    804694 <realloc_block+0x3d>
		free_block(va);
  80467c:	83 ec 0c             	sub    $0xc,%esp
  80467f:	ff 75 08             	pushl  0x8(%ebp)
  804682:	e8 b1 fd ff ff       	call   804438 <free_block>
  804687:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80468a:	b8 00 00 00 00       	mov    $0x0,%eax
  80468f:	e9 89 03 00 00       	jmp    804a1d <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  804694:	8b 45 08             	mov    0x8(%ebp),%eax
  804697:	83 e8 0a             	sub    $0xa,%eax
  80469a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80469d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8046a0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8046a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8046a6:	83 c0 0a             	add    $0xa,%eax
  8046a9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8046ac:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8046b3:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8046ba:	eb 1e                	jmp    8046da <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8046bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046bf:	ba 01 00 00 00       	mov    $0x1,%edx
  8046c4:	88 c1                	mov    %al,%cl
  8046c6:	d3 e2                	shl    %cl,%edx
  8046c8:	89 d0                	mov    %edx,%eax
  8046ca:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8046cd:	72 08                	jb     8046d7 <realloc_block+0x80>
			needed_level=i;
  8046cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8046d5:	eb 09                	jmp    8046e0 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8046d7:	ff 45 f0             	incl   -0x10(%ebp)
  8046da:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8046de:	7e dc                	jle    8046bc <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8046e0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8046e4:	75 0a                	jne    8046f0 <realloc_block+0x99>
  8046e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8046eb:	e9 2d 03 00 00       	jmp    804a1d <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8046f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8046f3:	8a 00                	mov    (%eax),%al
  8046f5:	0f b6 c0             	movzbl %al,%eax
  8046f8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8046fb:	0f 8c 0b 01 00 00    	jl     80480c <realloc_block+0x1b5>
		while(cur->level>needed_level){
  804701:	e9 ed 00 00 00       	jmp    8047f3 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  804706:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804709:	8a 00                	mov    (%eax),%al
  80470b:	0f b6 c0             	movzbl %al,%eax
  80470e:	48                   	dec    %eax
  80470f:	ba 01 00 00 00       	mov    $0x1,%edx
  804714:	88 c1                	mov    %al,%cl
  804716:	d3 e2                	shl    %cl,%edx
  804718:	89 d0                	mov    %edx,%eax
  80471a:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80471d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  804720:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804723:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  804726:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804729:	8a 00                	mov    (%eax),%al
  80472b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80472e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804731:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  804733:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804736:	8a 10                	mov    (%eax),%dl
  804738:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80473b:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80473d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804740:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  804744:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804748:	75 17                	jne    804761 <realloc_block+0x10a>
  80474a:	83 ec 04             	sub    $0x4,%esp
  80474d:	68 58 60 80 00       	push   $0x806058
  804752:	68 b4 00 00 00       	push   $0xb4
  804757:	68 7b 60 80 00       	push   $0x80607b
  80475c:	e8 c8 d7 ff ff       	call   801f29 <_panic>
  804761:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804764:	8a 00                	mov    (%eax),%al
  804766:	0f b6 c0             	movzbl %al,%eax
  804769:	c1 e0 04             	shl    $0x4,%eax
  80476c:	05 60 72 94 00       	add    $0x947260,%eax
  804771:	8b 10                	mov    (%eax),%edx
  804773:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804776:	89 50 02             	mov    %edx,0x2(%eax)
  804779:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80477c:	8b 40 02             	mov    0x2(%eax),%eax
  80477f:	85 c0                	test   %eax,%eax
  804781:	74 1a                	je     80479d <realloc_block+0x146>
  804783:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804786:	8a 00                	mov    (%eax),%al
  804788:	0f b6 c0             	movzbl %al,%eax
  80478b:	c1 e0 04             	shl    $0x4,%eax
  80478e:	05 60 72 94 00       	add    $0x947260,%eax
  804793:	8b 00                	mov    (%eax),%eax
  804795:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804798:	89 50 06             	mov    %edx,0x6(%eax)
  80479b:	eb 16                	jmp    8047b3 <realloc_block+0x15c>
  80479d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047a0:	8a 00                	mov    (%eax),%al
  8047a2:	0f b6 c0             	movzbl %al,%eax
  8047a5:	c1 e0 04             	shl    $0x4,%eax
  8047a8:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8047ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047b1:	89 02                	mov    %eax,(%edx)
  8047b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047b6:	8a 00                	mov    (%eax),%al
  8047b8:	0f b6 c0             	movzbl %al,%eax
  8047bb:	c1 e0 04             	shl    $0x4,%eax
  8047be:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8047c4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047c7:	89 02                	mov    %eax,(%edx)
  8047c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047cc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8047d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047d6:	8a 00                	mov    (%eax),%al
  8047d8:	0f b6 c0             	movzbl %al,%eax
  8047db:	89 c2                	mov    %eax,%edx
  8047dd:	c1 e2 04             	shl    $0x4,%edx
  8047e0:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8047e6:	8b 12                	mov    (%edx),%edx
  8047e8:	42                   	inc    %edx
  8047e9:	c1 e0 04             	shl    $0x4,%eax
  8047ec:	05 6c 72 94 00       	add    $0x94726c,%eax
  8047f1:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8047f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8047f6:	8a 00                	mov    (%eax),%al
  8047f8:	0f b6 c0             	movzbl %al,%eax
  8047fb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8047fe:	0f 8f 02 ff ff ff    	jg     804706 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  804804:	8b 45 08             	mov    0x8(%ebp),%eax
  804807:	e9 11 02 00 00       	jmp    804a1d <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80480c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80480f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  804812:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804815:	8a 00                	mov    (%eax),%al
  804817:	0f b6 c0             	movzbl %al,%eax
  80481a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80481d:	eb 42                	jmp    804861 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80481f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804822:	ba 01 00 00 00       	mov    $0x1,%edx
  804827:	88 c1                	mov    %al,%cl
  804829:	d3 e2                	shl    %cl,%edx
  80482b:	89 d0                	mov    %edx,%eax
  80482d:	33 45 ec             	xor    -0x14(%ebp),%eax
  804830:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804833:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804836:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  804839:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80483c:	8a 40 01             	mov    0x1(%eax),%al
  80483f:	3c 01                	cmp    $0x1,%al
  804841:	75 26                	jne    804869 <realloc_block+0x212>
  804843:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804846:	8a 00                	mov    (%eax),%al
  804848:	0f b6 c0             	movzbl %al,%eax
  80484b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80484e:	75 19                	jne    804869 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  804850:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804853:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804856:	73 06                	jae    80485e <realloc_block+0x207>
  804858:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80485b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80485e:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  804861:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804864:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804867:	7c b6                	jl     80481f <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  804869:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80486c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80486f:	0f 85 56 01 00 00    	jne    8049cb <realloc_block+0x374>
		check_address=address;
  804875:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804878:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80487b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80487e:	8a 00                	mov    (%eax),%al
  804880:	0f b6 c0             	movzbl %al,%eax
  804883:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  804886:	e9 e4 00 00 00       	jmp    80496f <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80488b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80488e:	ba 01 00 00 00       	mov    $0x1,%edx
  804893:	88 c1                	mov    %al,%cl
  804895:	d3 e2                	shl    %cl,%edx
  804897:	89 d0                	mov    %edx,%eax
  804899:	33 45 ec             	xor    -0x14(%ebp),%eax
  80489c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80489f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8048a2:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8048a5:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8048a9:	75 17                	jne    8048c2 <realloc_block+0x26b>
  8048ab:	83 ec 04             	sub    $0x4,%esp
  8048ae:	68 93 60 80 00       	push   $0x806093
  8048b3:	68 ca 00 00 00       	push   $0xca
  8048b8:	68 7b 60 80 00       	push   $0x80607b
  8048bd:	e8 67 d6 ff ff       	call   801f29 <_panic>
  8048c2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048c5:	8b 40 02             	mov    0x2(%eax),%eax
  8048c8:	85 c0                	test   %eax,%eax
  8048ca:	74 11                	je     8048dd <realloc_block+0x286>
  8048cc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048cf:	8b 40 02             	mov    0x2(%eax),%eax
  8048d2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8048d5:	8b 52 06             	mov    0x6(%edx),%edx
  8048d8:	89 50 06             	mov    %edx,0x6(%eax)
  8048db:	eb 19                	jmp    8048f6 <realloc_block+0x29f>
  8048dd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048e0:	8a 00                	mov    (%eax),%al
  8048e2:	0f b6 d0             	movzbl %al,%edx
  8048e5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048e8:	8b 40 06             	mov    0x6(%eax),%eax
  8048eb:	c1 e2 04             	shl    $0x4,%edx
  8048ee:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8048f4:	89 02                	mov    %eax,(%edx)
  8048f6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048f9:	8b 40 06             	mov    0x6(%eax),%eax
  8048fc:	85 c0                	test   %eax,%eax
  8048fe:	74 11                	je     804911 <realloc_block+0x2ba>
  804900:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804903:	8b 40 06             	mov    0x6(%eax),%eax
  804906:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804909:	8b 52 02             	mov    0x2(%edx),%edx
  80490c:	89 50 02             	mov    %edx,0x2(%eax)
  80490f:	eb 19                	jmp    80492a <realloc_block+0x2d3>
  804911:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804914:	8a 00                	mov    (%eax),%al
  804916:	0f b6 d0             	movzbl %al,%edx
  804919:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80491c:	8b 40 02             	mov    0x2(%eax),%eax
  80491f:	c1 e2 04             	shl    $0x4,%edx
  804922:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804928:	89 02                	mov    %eax,(%edx)
  80492a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80492d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804934:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804937:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80493e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804941:	8a 00                	mov    (%eax),%al
  804943:	0f b6 c0             	movzbl %al,%eax
  804946:	89 c2                	mov    %eax,%edx
  804948:	c1 e2 04             	shl    $0x4,%edx
  80494b:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804951:	8b 12                	mov    (%edx),%edx
  804953:	4a                   	dec    %edx
  804954:	c1 e0 04             	shl    $0x4,%eax
  804957:	05 6c 72 94 00       	add    $0x94726c,%eax
  80495c:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80495e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804961:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804964:	73 06                	jae    80496c <realloc_block+0x315>
  804966:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804969:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80496c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80496f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804972:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804975:	0f 8c 10 ff ff ff    	jl     80488b <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80497b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80497e:	83 c0 0a             	add    $0xa,%eax
  804981:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804984:	8b 45 08             	mov    0x8(%ebp),%eax
  804987:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80498a:	74 23                	je     8049af <realloc_block+0x358>
  80498c:	83 ec 0c             	sub    $0xc,%esp
  80498f:	ff 75 08             	pushl  0x8(%ebp)
  804992:	e8 bb f5 ff ff       	call   803f52 <get_block_size>
  804997:	83 c4 10             	add    $0x10,%esp
  80499a:	83 e8 0a             	sub    $0xa,%eax
  80499d:	83 ec 04             	sub    $0x4,%esp
  8049a0:	50                   	push   %eax
  8049a1:	ff 75 08             	pushl  0x8(%ebp)
  8049a4:	ff 75 c0             	pushl  -0x40(%ebp)
  8049a7:	e8 2d e2 ff ff       	call   802bd9 <memmove>
  8049ac:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8049af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8049b2:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8049b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8049b8:	88 c2                	mov    %al,%dl
  8049ba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8049bd:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8049bf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8049c2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8049c6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8049c9:	eb 52                	jmp    804a1d <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8049cb:	83 ec 0c             	sub    $0xc,%esp
  8049ce:	ff 75 0c             	pushl  0xc(%ebp)
  8049d1:	e8 ac f5 ff ff       	call   803f82 <alloc_block>
  8049d6:	83 c4 10             	add    $0x10,%esp
  8049d9:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8049dc:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8049e0:	74 36                	je     804a18 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8049e2:	83 ec 0c             	sub    $0xc,%esp
  8049e5:	ff 75 08             	pushl  0x8(%ebp)
  8049e8:	e8 65 f5 ff ff       	call   803f52 <get_block_size>
  8049ed:	83 c4 10             	add    $0x10,%esp
  8049f0:	83 e8 0a             	sub    $0xa,%eax
  8049f3:	83 ec 04             	sub    $0x4,%esp
  8049f6:	50                   	push   %eax
  8049f7:	ff 75 08             	pushl  0x8(%ebp)
  8049fa:	ff 75 b8             	pushl  -0x48(%ebp)
  8049fd:	e8 5f e1 ff ff       	call   802b61 <memcpy>
  804a02:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  804a05:	83 ec 0c             	sub    $0xc,%esp
  804a08:	ff 75 08             	pushl  0x8(%ebp)
  804a0b:	e8 28 fa ff ff       	call   804438 <free_block>
  804a10:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  804a13:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804a16:	eb 05                	jmp    804a1d <realloc_block+0x3c6>
	}
	return NULL;
  804a18:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804a1d:	c9                   	leave  
  804a1e:	c3                   	ret    
  804a1f:	90                   	nop

00804a20 <__udivdi3>:
  804a20:	55                   	push   %ebp
  804a21:	57                   	push   %edi
  804a22:	56                   	push   %esi
  804a23:	53                   	push   %ebx
  804a24:	83 ec 1c             	sub    $0x1c,%esp
  804a27:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804a2b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804a2f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804a33:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804a37:	89 ca                	mov    %ecx,%edx
  804a39:	89 f8                	mov    %edi,%eax
  804a3b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804a3f:	85 f6                	test   %esi,%esi
  804a41:	75 2d                	jne    804a70 <__udivdi3+0x50>
  804a43:	39 cf                	cmp    %ecx,%edi
  804a45:	77 65                	ja     804aac <__udivdi3+0x8c>
  804a47:	89 fd                	mov    %edi,%ebp
  804a49:	85 ff                	test   %edi,%edi
  804a4b:	75 0b                	jne    804a58 <__udivdi3+0x38>
  804a4d:	b8 01 00 00 00       	mov    $0x1,%eax
  804a52:	31 d2                	xor    %edx,%edx
  804a54:	f7 f7                	div    %edi
  804a56:	89 c5                	mov    %eax,%ebp
  804a58:	31 d2                	xor    %edx,%edx
  804a5a:	89 c8                	mov    %ecx,%eax
  804a5c:	f7 f5                	div    %ebp
  804a5e:	89 c1                	mov    %eax,%ecx
  804a60:	89 d8                	mov    %ebx,%eax
  804a62:	f7 f5                	div    %ebp
  804a64:	89 cf                	mov    %ecx,%edi
  804a66:	89 fa                	mov    %edi,%edx
  804a68:	83 c4 1c             	add    $0x1c,%esp
  804a6b:	5b                   	pop    %ebx
  804a6c:	5e                   	pop    %esi
  804a6d:	5f                   	pop    %edi
  804a6e:	5d                   	pop    %ebp
  804a6f:	c3                   	ret    
  804a70:	39 ce                	cmp    %ecx,%esi
  804a72:	77 28                	ja     804a9c <__udivdi3+0x7c>
  804a74:	0f bd fe             	bsr    %esi,%edi
  804a77:	83 f7 1f             	xor    $0x1f,%edi
  804a7a:	75 40                	jne    804abc <__udivdi3+0x9c>
  804a7c:	39 ce                	cmp    %ecx,%esi
  804a7e:	72 0a                	jb     804a8a <__udivdi3+0x6a>
  804a80:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804a84:	0f 87 9e 00 00 00    	ja     804b28 <__udivdi3+0x108>
  804a8a:	b8 01 00 00 00       	mov    $0x1,%eax
  804a8f:	89 fa                	mov    %edi,%edx
  804a91:	83 c4 1c             	add    $0x1c,%esp
  804a94:	5b                   	pop    %ebx
  804a95:	5e                   	pop    %esi
  804a96:	5f                   	pop    %edi
  804a97:	5d                   	pop    %ebp
  804a98:	c3                   	ret    
  804a99:	8d 76 00             	lea    0x0(%esi),%esi
  804a9c:	31 ff                	xor    %edi,%edi
  804a9e:	31 c0                	xor    %eax,%eax
  804aa0:	89 fa                	mov    %edi,%edx
  804aa2:	83 c4 1c             	add    $0x1c,%esp
  804aa5:	5b                   	pop    %ebx
  804aa6:	5e                   	pop    %esi
  804aa7:	5f                   	pop    %edi
  804aa8:	5d                   	pop    %ebp
  804aa9:	c3                   	ret    
  804aaa:	66 90                	xchg   %ax,%ax
  804aac:	89 d8                	mov    %ebx,%eax
  804aae:	f7 f7                	div    %edi
  804ab0:	31 ff                	xor    %edi,%edi
  804ab2:	89 fa                	mov    %edi,%edx
  804ab4:	83 c4 1c             	add    $0x1c,%esp
  804ab7:	5b                   	pop    %ebx
  804ab8:	5e                   	pop    %esi
  804ab9:	5f                   	pop    %edi
  804aba:	5d                   	pop    %ebp
  804abb:	c3                   	ret    
  804abc:	bd 20 00 00 00       	mov    $0x20,%ebp
  804ac1:	89 eb                	mov    %ebp,%ebx
  804ac3:	29 fb                	sub    %edi,%ebx
  804ac5:	89 f9                	mov    %edi,%ecx
  804ac7:	d3 e6                	shl    %cl,%esi
  804ac9:	89 c5                	mov    %eax,%ebp
  804acb:	88 d9                	mov    %bl,%cl
  804acd:	d3 ed                	shr    %cl,%ebp
  804acf:	89 e9                	mov    %ebp,%ecx
  804ad1:	09 f1                	or     %esi,%ecx
  804ad3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804ad7:	89 f9                	mov    %edi,%ecx
  804ad9:	d3 e0                	shl    %cl,%eax
  804adb:	89 c5                	mov    %eax,%ebp
  804add:	89 d6                	mov    %edx,%esi
  804adf:	88 d9                	mov    %bl,%cl
  804ae1:	d3 ee                	shr    %cl,%esi
  804ae3:	89 f9                	mov    %edi,%ecx
  804ae5:	d3 e2                	shl    %cl,%edx
  804ae7:	8b 44 24 08          	mov    0x8(%esp),%eax
  804aeb:	88 d9                	mov    %bl,%cl
  804aed:	d3 e8                	shr    %cl,%eax
  804aef:	09 c2                	or     %eax,%edx
  804af1:	89 d0                	mov    %edx,%eax
  804af3:	89 f2                	mov    %esi,%edx
  804af5:	f7 74 24 0c          	divl   0xc(%esp)
  804af9:	89 d6                	mov    %edx,%esi
  804afb:	89 c3                	mov    %eax,%ebx
  804afd:	f7 e5                	mul    %ebp
  804aff:	39 d6                	cmp    %edx,%esi
  804b01:	72 19                	jb     804b1c <__udivdi3+0xfc>
  804b03:	74 0b                	je     804b10 <__udivdi3+0xf0>
  804b05:	89 d8                	mov    %ebx,%eax
  804b07:	31 ff                	xor    %edi,%edi
  804b09:	e9 58 ff ff ff       	jmp    804a66 <__udivdi3+0x46>
  804b0e:	66 90                	xchg   %ax,%ax
  804b10:	8b 54 24 08          	mov    0x8(%esp),%edx
  804b14:	89 f9                	mov    %edi,%ecx
  804b16:	d3 e2                	shl    %cl,%edx
  804b18:	39 c2                	cmp    %eax,%edx
  804b1a:	73 e9                	jae    804b05 <__udivdi3+0xe5>
  804b1c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804b1f:	31 ff                	xor    %edi,%edi
  804b21:	e9 40 ff ff ff       	jmp    804a66 <__udivdi3+0x46>
  804b26:	66 90                	xchg   %ax,%ax
  804b28:	31 c0                	xor    %eax,%eax
  804b2a:	e9 37 ff ff ff       	jmp    804a66 <__udivdi3+0x46>
  804b2f:	90                   	nop

00804b30 <__umoddi3>:
  804b30:	55                   	push   %ebp
  804b31:	57                   	push   %edi
  804b32:	56                   	push   %esi
  804b33:	53                   	push   %ebx
  804b34:	83 ec 1c             	sub    $0x1c,%esp
  804b37:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804b3b:	8b 74 24 34          	mov    0x34(%esp),%esi
  804b3f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804b43:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804b47:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804b4b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804b4f:	89 f3                	mov    %esi,%ebx
  804b51:	89 fa                	mov    %edi,%edx
  804b53:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804b57:	89 34 24             	mov    %esi,(%esp)
  804b5a:	85 c0                	test   %eax,%eax
  804b5c:	75 1a                	jne    804b78 <__umoddi3+0x48>
  804b5e:	39 f7                	cmp    %esi,%edi
  804b60:	0f 86 a2 00 00 00    	jbe    804c08 <__umoddi3+0xd8>
  804b66:	89 c8                	mov    %ecx,%eax
  804b68:	89 f2                	mov    %esi,%edx
  804b6a:	f7 f7                	div    %edi
  804b6c:	89 d0                	mov    %edx,%eax
  804b6e:	31 d2                	xor    %edx,%edx
  804b70:	83 c4 1c             	add    $0x1c,%esp
  804b73:	5b                   	pop    %ebx
  804b74:	5e                   	pop    %esi
  804b75:	5f                   	pop    %edi
  804b76:	5d                   	pop    %ebp
  804b77:	c3                   	ret    
  804b78:	39 f0                	cmp    %esi,%eax
  804b7a:	0f 87 ac 00 00 00    	ja     804c2c <__umoddi3+0xfc>
  804b80:	0f bd e8             	bsr    %eax,%ebp
  804b83:	83 f5 1f             	xor    $0x1f,%ebp
  804b86:	0f 84 ac 00 00 00    	je     804c38 <__umoddi3+0x108>
  804b8c:	bf 20 00 00 00       	mov    $0x20,%edi
  804b91:	29 ef                	sub    %ebp,%edi
  804b93:	89 fe                	mov    %edi,%esi
  804b95:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804b99:	89 e9                	mov    %ebp,%ecx
  804b9b:	d3 e0                	shl    %cl,%eax
  804b9d:	89 d7                	mov    %edx,%edi
  804b9f:	89 f1                	mov    %esi,%ecx
  804ba1:	d3 ef                	shr    %cl,%edi
  804ba3:	09 c7                	or     %eax,%edi
  804ba5:	89 e9                	mov    %ebp,%ecx
  804ba7:	d3 e2                	shl    %cl,%edx
  804ba9:	89 14 24             	mov    %edx,(%esp)
  804bac:	89 d8                	mov    %ebx,%eax
  804bae:	d3 e0                	shl    %cl,%eax
  804bb0:	89 c2                	mov    %eax,%edx
  804bb2:	8b 44 24 08          	mov    0x8(%esp),%eax
  804bb6:	d3 e0                	shl    %cl,%eax
  804bb8:	89 44 24 04          	mov    %eax,0x4(%esp)
  804bbc:	8b 44 24 08          	mov    0x8(%esp),%eax
  804bc0:	89 f1                	mov    %esi,%ecx
  804bc2:	d3 e8                	shr    %cl,%eax
  804bc4:	09 d0                	or     %edx,%eax
  804bc6:	d3 eb                	shr    %cl,%ebx
  804bc8:	89 da                	mov    %ebx,%edx
  804bca:	f7 f7                	div    %edi
  804bcc:	89 d3                	mov    %edx,%ebx
  804bce:	f7 24 24             	mull   (%esp)
  804bd1:	89 c6                	mov    %eax,%esi
  804bd3:	89 d1                	mov    %edx,%ecx
  804bd5:	39 d3                	cmp    %edx,%ebx
  804bd7:	0f 82 87 00 00 00    	jb     804c64 <__umoddi3+0x134>
  804bdd:	0f 84 91 00 00 00    	je     804c74 <__umoddi3+0x144>
  804be3:	8b 54 24 04          	mov    0x4(%esp),%edx
  804be7:	29 f2                	sub    %esi,%edx
  804be9:	19 cb                	sbb    %ecx,%ebx
  804beb:	89 d8                	mov    %ebx,%eax
  804bed:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804bf1:	d3 e0                	shl    %cl,%eax
  804bf3:	89 e9                	mov    %ebp,%ecx
  804bf5:	d3 ea                	shr    %cl,%edx
  804bf7:	09 d0                	or     %edx,%eax
  804bf9:	89 e9                	mov    %ebp,%ecx
  804bfb:	d3 eb                	shr    %cl,%ebx
  804bfd:	89 da                	mov    %ebx,%edx
  804bff:	83 c4 1c             	add    $0x1c,%esp
  804c02:	5b                   	pop    %ebx
  804c03:	5e                   	pop    %esi
  804c04:	5f                   	pop    %edi
  804c05:	5d                   	pop    %ebp
  804c06:	c3                   	ret    
  804c07:	90                   	nop
  804c08:	89 fd                	mov    %edi,%ebp
  804c0a:	85 ff                	test   %edi,%edi
  804c0c:	75 0b                	jne    804c19 <__umoddi3+0xe9>
  804c0e:	b8 01 00 00 00       	mov    $0x1,%eax
  804c13:	31 d2                	xor    %edx,%edx
  804c15:	f7 f7                	div    %edi
  804c17:	89 c5                	mov    %eax,%ebp
  804c19:	89 f0                	mov    %esi,%eax
  804c1b:	31 d2                	xor    %edx,%edx
  804c1d:	f7 f5                	div    %ebp
  804c1f:	89 c8                	mov    %ecx,%eax
  804c21:	f7 f5                	div    %ebp
  804c23:	89 d0                	mov    %edx,%eax
  804c25:	e9 44 ff ff ff       	jmp    804b6e <__umoddi3+0x3e>
  804c2a:	66 90                	xchg   %ax,%ax
  804c2c:	89 c8                	mov    %ecx,%eax
  804c2e:	89 f2                	mov    %esi,%edx
  804c30:	83 c4 1c             	add    $0x1c,%esp
  804c33:	5b                   	pop    %ebx
  804c34:	5e                   	pop    %esi
  804c35:	5f                   	pop    %edi
  804c36:	5d                   	pop    %ebp
  804c37:	c3                   	ret    
  804c38:	3b 04 24             	cmp    (%esp),%eax
  804c3b:	72 06                	jb     804c43 <__umoddi3+0x113>
  804c3d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804c41:	77 0f                	ja     804c52 <__umoddi3+0x122>
  804c43:	89 f2                	mov    %esi,%edx
  804c45:	29 f9                	sub    %edi,%ecx
  804c47:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804c4b:	89 14 24             	mov    %edx,(%esp)
  804c4e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804c52:	8b 44 24 04          	mov    0x4(%esp),%eax
  804c56:	8b 14 24             	mov    (%esp),%edx
  804c59:	83 c4 1c             	add    $0x1c,%esp
  804c5c:	5b                   	pop    %ebx
  804c5d:	5e                   	pop    %esi
  804c5e:	5f                   	pop    %edi
  804c5f:	5d                   	pop    %ebp
  804c60:	c3                   	ret    
  804c61:	8d 76 00             	lea    0x0(%esi),%esi
  804c64:	2b 04 24             	sub    (%esp),%eax
  804c67:	19 fa                	sbb    %edi,%edx
  804c69:	89 d1                	mov    %edx,%ecx
  804c6b:	89 c6                	mov    %eax,%esi
  804c6d:	e9 71 ff ff ff       	jmp    804be3 <__umoddi3+0xb3>
  804c72:	66 90                	xchg   %ax,%ax
  804c74:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804c78:	72 ea                	jb     804c64 <__umoddi3+0x134>
  804c7a:	89 d9                	mov    %ebx,%ecx
  804c7c:	e9 62 ff ff ff       	jmp    804be3 <__umoddi3+0xb3>
