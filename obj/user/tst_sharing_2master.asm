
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
  800067:	e8 19 3a 00 00       	call   803a85 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 5c 3a 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 33 32 00 00       	call   8032fa <malloc>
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
  8000df:	e8 a1 39 00 00       	call   803a85 <sys_calculate_free_frames>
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
  800134:	e8 97 39 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  800174:	e8 0c 39 00 00       	call   803a85 <sys_calculate_free_frames>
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
  8001b9:	e8 c7 38 00 00       	call   803a85 <sys_calculate_free_frames>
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
  800207:	e8 c4 38 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  800270:	e8 9b 3b 00 00       	call   803e10 <sys_check_WS_list>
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
  8002ae:	e8 d2 37 00 00       	call   803a85 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 15 38 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 73 32 00 00       	call   803544 <free>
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
  8002fc:	e8 cf 37 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  8003d8:	e8 33 3a 00 00       	call   803e10 <sys_check_WS_list>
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
  800428:	e8 cd 2e 00 00       	call   8032fa <malloc>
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
  801086:	e8 fa 29 00 00       	call   803a85 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 3a 2a 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 34 22 00 00       	call   8032fa <malloc>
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
  8010ff:	e8 cc 29 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  80112b:	e8 55 29 00 00       	call   803a85 <sys_calculate_free_frames>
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
  80117e:	e8 77 21 00 00       	call   8032fa <malloc>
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
  801256:	e8 b5 2b 00 00       	call   803e10 <sys_check_WS_list>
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
  8012b7:	e8 c9 27 00 00       	call   803a85 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 0c 28 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  801648:	e8 83 24 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  801674:	e8 0c 24 00 00       	call   803a85 <sys_calculate_free_frames>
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
  801780:	e8 00 23 00 00       	call   803a85 <sys_calculate_free_frames>
  801785:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801788:	e8 43 23 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
  80178d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	x = smalloc("x", 4, 0);
  801790:	83 ec 04             	sub    $0x4,%esp
  801793:	6a 00                	push   $0x0
  801795:	6a 04                	push   $0x4
  801797:	68 20 56 80 00       	push   $0x805620
  80179c:	e8 bd 1f 00 00       	call   80375e <smalloc>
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
  8017d2:	e8 ae 22 00 00       	call   803a85 <sys_calculate_free_frames>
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
  80180c:	e8 74 22 00 00       	call   803a85 <sys_calculate_free_frames>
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
  80182c:	e8 9f 22 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  80187a:	e8 06 22 00 00       	call   803a85 <sys_calculate_free_frames>
  80187f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801882:	e8 49 22 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
  801887:	89 45 e0             	mov    %eax,-0x20(%ebp)
	y = smalloc("y", 4, 0);
  80188a:	83 ec 04             	sub    $0x4,%esp
  80188d:	6a 00                	push   $0x0
  80188f:	6a 04                	push   $0x4
  801891:	68 44 57 80 00       	push   $0x805744
  801896:	e8 c3 1e 00 00       	call   80375e <smalloc>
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
  8018d1:	e8 af 21 00 00       	call   803a85 <sys_calculate_free_frames>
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
  801905:	e8 7b 21 00 00       	call   803a85 <sys_calculate_free_frames>
  80190a:	29 c3                	sub    %eax,%ebx
  80190c:	89 d8                	mov    %ebx,%eax
  80190e:	ff 75 d8             	pushl  -0x28(%ebp)
  801911:	50                   	push   %eax
  801912:	68 48 57 80 00       	push   $0x805748
  801917:	6a 0c                	push   $0xc
  801919:	e8 06 09 00 00       	call   802224 <cprintf_colored>
  80191e:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801921:	e8 aa 21 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  80196f:	e8 11 21 00 00       	call   803a85 <sys_calculate_free_frames>
  801974:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801977:	e8 54 21 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
  80197c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	z = smalloc("z", 4, 1);
  80197f:	83 ec 04             	sub    $0x4,%esp
  801982:	6a 01                	push   $0x1
  801984:	6a 04                	push   $0x4
  801986:	68 e1 57 80 00       	push   $0x8057e1
  80198b:	e8 ce 1d 00 00       	call   80375e <smalloc>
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
  8019c6:	e8 ba 20 00 00       	call   803a85 <sys_calculate_free_frames>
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
  8019fa:	e8 86 20 00 00       	call   803a85 <sys_calculate_free_frames>
  8019ff:	29 c3                	sub    %eax,%ebx
  801a01:	89 d8                	mov    %ebx,%eax
  801a03:	ff 75 d8             	pushl  -0x28(%ebp)
  801a06:	50                   	push   %eax
  801a07:	68 48 57 80 00       	push   $0x805748
  801a0c:	6a 0c                	push   $0xc
  801a0e:	e8 11 08 00 00       	call   802224 <cprintf_colored>
  801a13:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a16:	e8 b5 20 00 00       	call   803ad0 <sys_pf_calculate_allocated_pages>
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
  801ad9:	e8 01 21 00 00       	call   803bdf <sys_create_env>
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
  801b0d:	e8 cd 20 00 00       	call   803bdf <sys_create_env>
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
  801b41:	e8 99 20 00 00       	call   803bdf <sys_create_env>
  801b46:	83 c4 10             	add    $0x10,%esp
  801b49:	89 45 c0             	mov    %eax,-0x40(%ebp)

	//to check that the slave environments completed successfully
	rsttst();
  801b4c:	e8 a4 21 00 00       	call   803cf5 <rsttst>

	sys_run_env(id1);
  801b51:	83 ec 0c             	sub    $0xc,%esp
  801b54:	ff 75 c8             	pushl  -0x38(%ebp)
  801b57:	e8 a1 20 00 00       	call   803bfd <sys_run_env>
  801b5c:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id2);
  801b5f:	83 ec 0c             	sub    $0xc,%esp
  801b62:	ff 75 c4             	pushl  -0x3c(%ebp)
  801b65:	e8 93 20 00 00       	call   803bfd <sys_run_env>
  801b6a:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id3);
  801b6d:	83 ec 0c             	sub    $0xc,%esp
  801b70:	ff 75 c0             	pushl  -0x40(%ebp)
  801b73:	e8 85 20 00 00       	call   803bfd <sys_run_env>
  801b78:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environments completed successfully
	while (gettst()!=3) ;// panic("test failed");
  801b7b:	90                   	nop
  801b7c:	e8 ee 21 00 00       	call   803d6f <gettst>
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
  801bf3:	e8 e7 1f 00 00       	call   803bdf <sys_create_env>
  801bf8:	83 c4 10             	add    $0x10,%esp
  801bfb:	89 45 c8             	mov    %eax,-0x38(%ebp)

	sys_run_env(id1);
  801bfe:	83 ec 0c             	sub    $0xc,%esp
  801c01:	ff 75 c8             	pushl  -0x38(%ebp)
  801c04:	e8 f4 1f 00 00       	call   803bfd <sys_run_env>
  801c09:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environment edits the z variable
	while (gettst() != 4) ;
  801c0c:	90                   	nop
  801c0d:	e8 5d 21 00 00       	call   803d6f <gettst>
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
  801c4b:	e8 05 21 00 00       	call   803d55 <inctst>

	//to ensure that the slave environment attempt to edit the x variable
	while (gettst()!=6) ;// panic("test failed");
  801c50:	90                   	nop
  801c51:	e8 19 21 00 00       	call   803d6f <gettst>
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
  801cb8:	e8 90 1f 00 00       	call   803c4d <sys_getenvindex>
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
  801d61:	e8 e7 20 00 00       	call   803e4d <sys_utilities>
  801d66:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801d69:	e8 67 1c 00 00       	call   8039d5 <sys_lock_cons>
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
  801d85:	e8 e1 20 00 00       	call   803e6b <sys_get_optimal_num_faults>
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
  801dc0:	e8 88 20 00 00       	call   803e4d <sys_utilities>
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
  801ef2:	e8 f8 1a 00 00       	call   8039ef <sys_unlock_cons>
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
  801f10:	e8 04 1d 00 00       	call   803c19 <sys_destroy_env>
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
  801f21:	e8 59 1d 00 00       	call   803c7f <sys_exit_env>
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
  802162:	e8 2a 18 00 00       	call   803991 <sys_cputs>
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
  8021e0:	e8 ac 17 00 00       	call   803991 <sys_cputs>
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
  80226f:	e8 61 17 00 00       	call   8039d5 <sys_lock_cons>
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
  80228f:	e8 5b 17 00 00       	call   8039ef <sys_unlock_cons>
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
  8022d9:	e8 52 27 00 00       	call   804a30 <__udivdi3>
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
  802329:	e8 12 28 00 00       	call   804b40 <__umoddi3>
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
  8030eb:	e8 e9 0d 00 00       	call   803ed9 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8030f0:	e8 93 0c 00 00       	call   803d88 <sys_get_uheap_strategy>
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
  80327a:	e8 7b 00 00 00       	call   8032fa <malloc>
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  8032bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8032bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8032c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032c5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8032ca:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8032cd:	ff 75 08             	pushl  0x8(%ebp)
  8032d0:	e8 46 fe ff ff       	call   80311b <ugetindex>
  8032d5:	83 c4 04             	add    $0x4,%esp
  8032d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8032db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032de:	c7 04 85 c0 73 b4 00 	movl   $0x0,0xb473c0(,%eax,4)
  8032e5:	00 00 00 00 
	free(va);
  8032e9:	83 ec 0c             	sub    $0xc,%esp
  8032ec:	ff 75 08             	pushl  0x8(%ebp)
  8032ef:	e8 50 02 00 00       	call   803544 <free>
  8032f4:	83 c4 10             	add    $0x10,%esp
}
  8032f7:	90                   	nop
  8032f8:	c9                   	leave  
  8032f9:	c3                   	ret    

008032fa <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8032fa:	55                   	push   %ebp
  8032fb:	89 e5                	mov    %esp,%ebp
  8032fd:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803300:	e8 d7 fd ff ff       	call   8030dc <uheap_init>
	if (size == 0) return NULL ;
  803305:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803309:	75 0a                	jne    803315 <malloc+0x1b>
  80330b:	b8 00 00 00 00       	mov    $0x0,%eax
  803310:	e9 2d 02 00 00       	jmp    803542 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803315:	8b 45 08             	mov    0x8(%ebp),%eax
  803318:	83 c0 0a             	add    $0xa,%eax
  80331b:	3d 00 08 00 00       	cmp    $0x800,%eax
  803320:	77 13                	ja     803335 <malloc+0x3b>
  803322:	83 ec 0c             	sub    $0xc,%esp
  803325:	ff 75 08             	pushl  0x8(%ebp)
  803328:	e8 66 0c 00 00       	call   803f93 <alloc_block>
  80332d:	83 c4 10             	add    $0x10,%esp
  803330:	e9 0d 02 00 00       	jmp    803542 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  803335:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80333c:	8b 55 08             	mov    0x8(%ebp),%edx
  80333f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803342:	01 d0                	add    %edx,%eax
  803344:	48                   	dec    %eax
  803345:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803348:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80334b:	ba 00 00 00 00       	mov    $0x0,%edx
  803350:	f7 75 ec             	divl   -0x14(%ebp)
  803353:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803356:	29 d0                	sub    %edx,%eax
  803358:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80335b:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803362:	76 0a                	jbe    80336e <malloc+0x74>
  803364:	b8 00 00 00 00       	mov    $0x0,%eax
  803369:	e9 d4 01 00 00       	jmp    803542 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80336e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803375:	a1 08 70 80 00       	mov    0x807008,%eax
  80337a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80337d:	eb 4b                	jmp    8033ca <malloc+0xd0>
	{
		if(usz[cur] == size){
  80337f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803382:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803389:	3b 45 08             	cmp    0x8(%ebp),%eax
  80338c:	75 08                	jne    803396 <malloc+0x9c>
			mx = cur;
  80338e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803391:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803394:	eb 3d                	jmp    8033d3 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803396:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80339d:	74 18                	je     8033b7 <malloc+0xbd>
  80339f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033a2:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  8033a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ac:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8033b3:	39 c2                	cmp    %eax,%edx
  8033b5:	73 06                	jae    8033bd <malloc+0xc3>
  8033b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8033bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033c0:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8033c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033ca:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8033d1:	75 ac                	jne    80337f <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8033d3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8033da:	0f 84 a3 00 00 00    	je     803483 <malloc+0x189>
  8033e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033e3:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8033ea:	3b 45 08             	cmp    0x8(%ebp),%eax
  8033ed:	0f 86 90 00 00 00    	jbe    803483 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8033f3:	83 ec 0c             	sub    $0xc,%esp
  8033f6:	ff 75 f0             	pushl  -0x10(%ebp)
  8033f9:	e8 3c fd ff ff       	call   80313a <ugetaddr>
  8033fe:	83 c4 10             	add    $0x10,%esp
  803401:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803404:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803407:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80340e:	2b 45 08             	sub    0x8(%ebp),%eax
  803411:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803414:	8b 45 08             	mov    0x8(%ebp),%eax
  803417:	c1 e8 0c             	shr    $0xc,%eax
  80341a:	89 c2                	mov    %eax,%edx
  80341c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80341f:	01 d0                	add    %edx,%eax
  803421:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803424:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803427:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  80342e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  803431:	83 ec 0c             	sub    $0xc,%esp
  803434:	ff 75 f0             	pushl  -0x10(%ebp)
  803437:	e8 0e fd ff ff       	call   80314a <uremgap>
  80343c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80343f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803442:	8b 55 08             	mov    0x8(%ebp),%edx
  803445:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		usz[newadd] = newsz;
  80344c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80344f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803452:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uaddgap(prv, newadd);
  803459:	83 ec 08             	sub    $0x8,%esp
  80345c:	ff 75 dc             	pushl  -0x24(%ebp)
  80345f:	ff 75 d8             	pushl  -0x28(%ebp)
  803462:	e8 7f fd ff ff       	call   8031e6 <uaddgap>
  803467:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80346a:	83 ec 08             	sub    $0x8,%esp
  80346d:	ff 75 08             	pushl  0x8(%ebp)
  803470:	ff 75 e4             	pushl  -0x1c(%ebp)
  803473:	e8 45 0a 00 00       	call   803ebd <sys_allocate_user_mem>
  803478:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80347b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80347e:	e9 bf 00 00 00       	jmp    803542 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803483:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80348a:	74 51                	je     8034dd <malloc+0x1e3>
  80348c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80348f:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803496:	3b 45 08             	cmp    0x8(%ebp),%eax
  803499:	75 42                	jne    8034dd <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80349b:	83 ec 0c             	sub    $0xc,%esp
  80349e:	ff 75 f0             	pushl  -0x10(%ebp)
  8034a1:	e8 94 fc ff ff       	call   80313a <ugetaddr>
  8034a6:	83 c4 10             	add    $0x10,%esp
  8034a9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8034ac:	83 ec 0c             	sub    $0xc,%esp
  8034af:	ff 75 f0             	pushl  -0x10(%ebp)
  8034b2:	e8 93 fc ff ff       	call   80314a <uremgap>
  8034b7:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8034c0:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8034c7:	83 ec 08             	sub    $0x8,%esp
  8034ca:	ff 75 08             	pushl  0x8(%ebp)
  8034cd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034d0:	e8 e8 09 00 00       	call   803ebd <sys_allocate_user_mem>
  8034d5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8034d8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034db:	eb 65                	jmp    803542 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8034dd:	a1 54 72 94 00       	mov    0x947254,%eax
  8034e2:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8034e7:	29 c2                	sub    %eax,%edx
  8034e9:	89 d0                	mov    %edx,%eax
  8034eb:	3b 45 08             	cmp    0x8(%ebp),%eax
  8034ee:	73 07                	jae    8034f7 <malloc+0x1fd>
  8034f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8034f5:	eb 4b                	jmp    803542 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8034f7:	a1 54 72 94 00       	mov    0x947254,%eax
  8034fc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8034ff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803502:	83 ec 0c             	sub    $0xc,%esp
  803505:	50                   	push   %eax
  803506:	e8 10 fc ff ff       	call   80311b <ugetindex>
  80350b:	83 c4 10             	add    $0x10,%esp
  80350e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803511:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803514:	8b 55 08             	mov    0x8(%ebp),%edx
  803517:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
		uheapPageAllocBreak += size;
  80351e:	8b 15 54 72 94 00    	mov    0x947254,%edx
  803524:	8b 45 08             	mov    0x8(%ebp),%eax
  803527:	01 d0                	add    %edx,%eax
  803529:	a3 54 72 94 00       	mov    %eax,0x947254
		sys_allocate_user_mem(ret, size);
  80352e:	83 ec 08             	sub    $0x8,%esp
  803531:	ff 75 08             	pushl  0x8(%ebp)
  803534:	ff 75 d0             	pushl  -0x30(%ebp)
  803537:	e8 81 09 00 00       	call   803ebd <sys_allocate_user_mem>
  80353c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80353f:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803542:	c9                   	leave  
  803543:	c3                   	ret    

00803544 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803544:	55                   	push   %ebp
  803545:	89 e5                	mov    %esp,%ebp
  803547:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80354a:	8b 45 08             	mov    0x8(%ebp),%eax
  80354d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803550:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803553:	85 c0                	test   %eax,%eax
  803555:	0f 89 fd 01 00 00    	jns    803758 <free+0x214>
  80355b:	a1 54 72 94 00       	mov    0x947254,%eax
  803560:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803563:	0f 83 ef 01 00 00    	jae    803758 <free+0x214>
  803569:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80356d:	0f 84 e5 01 00 00    	je     803758 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803573:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803576:	50                   	push   %eax
  803577:	e8 9f fb ff ff       	call   80311b <ugetindex>
  80357c:	83 c4 04             	add    $0x4,%esp
  80357f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803582:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803585:	8b 04 85 c0 73 b4 00 	mov    0xb473c0(,%eax,4),%eax
  80358c:	85 c0                	test   %eax,%eax
  80358e:	74 13                	je     8035a3 <free+0x5f>
		free_block(virtual_address);
  803590:	83 ec 0c             	sub    $0xc,%esp
  803593:	ff 75 08             	pushl  0x8(%ebp)
  803596:	e8 ae 0e 00 00       	call   804449 <free_block>
  80359b:	83 c4 10             	add    $0x10,%esp
		return;
  80359e:	e9 b9 01 00 00       	jmp    80375c <free+0x218>
	}
	uint32 size = usz[index];
  8035a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035a6:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8035ad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8035b0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035b3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8035b6:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8035bd:	a1 08 70 80 00       	mov    0x807008,%eax
  8035c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8035c5:	eb 1b                	jmp    8035e2 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8035c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035ca:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8035cd:	73 1e                	jae    8035ed <free+0xa9>
  8035cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8035d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035d8:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  8035df:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8035e2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8035e9:	75 dc                	jne    8035c7 <free+0x83>
  8035eb:	eb 01                	jmp    8035ee <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8035ed:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8035ee:	83 ec 08             	sub    $0x8,%esp
  8035f1:	ff 75 e0             	pushl  -0x20(%ebp)
  8035f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8035f7:	e8 ea fb ff ff       	call   8031e6 <uaddgap>
  8035fc:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8035ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803602:	8b 04 85 80 73 a4 00 	mov    0xa47380(,%eax,4),%eax
  803609:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80360c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80360f:	8b 04 85 a0 73 ac 00 	mov    0xac73a0(,%eax,4),%eax
  803616:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803619:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803620:	74 55                	je     803677 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803622:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803625:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80362c:	c1 e8 0c             	shr    $0xc,%eax
  80362f:	89 c2                	mov    %eax,%edx
  803631:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803634:	01 d0                	add    %edx,%eax
  803636:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803639:	75 3c                	jne    803677 <free+0x133>
			usz[cur] += usz[nxt];
  80363b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80363e:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  803645:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803648:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80364f:	01 c2                	add    %eax,%edx
  803651:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803654:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[nxt] = 0;
  80365b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80365e:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  803665:	00 00 00 00 
			uremgap(nxt);
  803669:	83 ec 0c             	sub    $0xc,%esp
  80366c:	ff 75 dc             	pushl  -0x24(%ebp)
  80366f:	e8 d6 fa ff ff       	call   80314a <uremgap>
  803674:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803677:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80367e:	74 5b                	je     8036db <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  803680:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803683:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  80368a:	c1 e8 0c             	shr    $0xc,%eax
  80368d:	89 c2                	mov    %eax,%edx
  80368f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803692:	01 d0                	add    %edx,%eax
  803694:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803697:	75 42                	jne    8036db <free+0x197>
			usz[prv] += usz[cur];
  803699:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80369c:	8b 14 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%edx
  8036a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036a6:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  8036ad:	01 c2                	add    %eax,%edx
  8036af:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036b2:	89 14 85 60 73 9c 00 	mov    %edx,0x9c7360(,%eax,4)
			usz[cur] = 0;
  8036b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036bc:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  8036c3:	00 00 00 00 
			uremgap(cur);
  8036c7:	83 ec 0c             	sub    $0xc,%esp
  8036ca:	ff 75 e0             	pushl  -0x20(%ebp)
  8036cd:	e8 78 fa ff ff       	call   80314a <uremgap>
  8036d2:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8036d5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036d8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8036db:	83 ec 08             	sub    $0x8,%esp
  8036de:	ff 75 e4             	pushl  -0x1c(%ebp)
  8036e1:	ff 75 ec             	pushl  -0x14(%ebp)
  8036e4:	e8 b8 07 00 00       	call   803ea1 <sys_free_user_mem>
  8036e9:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8036ec:	eb 5c                	jmp    80374a <free+0x206>
		uint32 tmp = ULastGap;
  8036ee:	a1 0c 70 80 00       	mov    0x80700c,%eax
  8036f3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8036f6:	83 ec 0c             	sub    $0xc,%esp
  8036f9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8036fc:	e8 39 fa ff ff       	call   80313a <ugetaddr>
  803701:	83 c4 10             	add    $0x10,%esp
  803704:	89 c2                	mov    %eax,%edx
  803706:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803709:	8b 04 85 60 73 9c 00 	mov    0x9c7360(,%eax,4),%eax
  803710:	01 c2                	add    %eax,%edx
  803712:	a1 54 72 94 00       	mov    0x947254,%eax
  803717:	39 c2                	cmp    %eax,%edx
  803719:	75 40                	jne    80375b <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80371b:	83 ec 0c             	sub    $0xc,%esp
  80371e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803721:	e8 14 fa ff ff       	call   80313a <ugetaddr>
  803726:	83 c4 10             	add    $0x10,%esp
  803729:	a3 54 72 94 00       	mov    %eax,0x947254
		uremgap(tmp);
  80372e:	83 ec 0c             	sub    $0xc,%esp
  803731:	ff 75 d4             	pushl  -0x2c(%ebp)
  803734:	e8 11 fa ff ff       	call   80314a <uremgap>
  803739:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80373c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80373f:	c7 04 85 60 73 9c 00 	movl   $0x0,0x9c7360(,%eax,4)
  803746:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80374a:	a1 0c 70 80 00       	mov    0x80700c,%eax
  80374f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803754:	75 98                	jne    8036ee <free+0x1aa>
  803756:	eb 04                	jmp    80375c <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803758:	90                   	nop
  803759:	eb 01                	jmp    80375c <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80375b:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80375c:	c9                   	leave  
  80375d:	c3                   	ret    

0080375e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80375e:	55                   	push   %ebp
  80375f:	89 e5                	mov    %esp,%ebp
  803761:	83 ec 38             	sub    $0x38,%esp
  803764:	8b 45 10             	mov    0x10(%ebp),%eax
  803767:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80376a:	e8 6d f9 ff ff       	call   8030dc <uheap_init>
	if (size == 0) return NULL ;
  80376f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803773:	75 0a                	jne    80377f <smalloc+0x21>
  803775:	b8 00 00 00 00       	mov    $0x0,%eax
  80377a:	e9 93 00 00 00       	jmp    803812 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80377f:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803786:	8b 55 0c             	mov    0xc(%ebp),%edx
  803789:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80378c:	01 d0                	add    %edx,%eax
  80378e:	48                   	dec    %eax
  80378f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803792:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803795:	ba 00 00 00 00       	mov    $0x0,%edx
  80379a:	f7 75 f4             	divl   -0xc(%ebp)
  80379d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037a0:	29 d0                	sub    %edx,%eax
  8037a2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8037a5:	83 ec 0c             	sub    $0xc,%esp
  8037a8:	ff 75 ec             	pushl  -0x14(%ebp)
  8037ab:	e8 4a fb ff ff       	call   8032fa <malloc>
  8037b0:	83 c4 10             	add    $0x10,%esp
  8037b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8037b6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8037ba:	75 07                	jne    8037c3 <smalloc+0x65>
  8037bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8037c1:	eb 4f                	jmp    803812 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8037c3:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8037c7:	ff 75 e8             	pushl  -0x18(%ebp)
  8037ca:	50                   	push   %eax
  8037cb:	ff 75 0c             	pushl  0xc(%ebp)
  8037ce:	ff 75 08             	pushl  0x8(%ebp)
  8037d1:	e8 87 03 00 00       	call   803b5d <sys_create_shared_object>
  8037d6:	83 c4 10             	add    $0x10,%esp
  8037d9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8037dc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8037e0:	7f 15                	jg     8037f7 <smalloc+0x99>
		free(va);
  8037e2:	83 ec 0c             	sub    $0xc,%esp
  8037e5:	ff 75 e8             	pushl  -0x18(%ebp)
  8037e8:	e8 57 fd ff ff       	call   803544 <free>
  8037ed:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8037f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8037f5:	eb 1b                	jmp    803812 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8037f7:	83 ec 0c             	sub    $0xc,%esp
  8037fa:	ff 75 e8             	pushl  -0x18(%ebp)
  8037fd:	e8 19 f9 ff ff       	call   80311b <ugetindex>
  803802:	83 c4 10             	add    $0x10,%esp
  803805:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803808:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  80380f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803812:	c9                   	leave  
  803813:	c3                   	ret    

00803814 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803814:	55                   	push   %ebp
  803815:	89 e5                	mov    %esp,%ebp
  803817:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80381a:	e8 bd f8 ff ff       	call   8030dc <uheap_init>
	//==============================================================
	int size = 0;
  80381f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803826:	8b 45 08             	mov    0x8(%ebp),%eax
  803829:	83 ec 04             	sub    $0x4,%esp
  80382c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80382f:	52                   	push   %edx
  803830:	ff 75 0c             	pushl  0xc(%ebp)
  803833:	50                   	push   %eax
  803834:	e8 4e 03 00 00       	call   803b87 <sys_get_share_info>
  803839:	83 c4 10             	add    $0x10,%esp
  80383c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80383f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803843:	7f 0a                	jg     80384f <sget+0x3b>
  803845:	b8 00 00 00 00       	mov    $0x0,%eax
  80384a:	e9 91 00 00 00       	jmp    8038e0 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80384f:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803856:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803859:	89 c2                	mov    %eax,%edx
  80385b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80385e:	01 d0                	add    %edx,%eax
  803860:	48                   	dec    %eax
  803861:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803864:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803867:	ba 00 00 00 00       	mov    $0x0,%edx
  80386c:	f7 75 f0             	divl   -0x10(%ebp)
  80386f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803872:	29 d0                	sub    %edx,%eax
  803874:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803877:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80387a:	83 ec 0c             	sub    $0xc,%esp
  80387d:	50                   	push   %eax
  80387e:	e8 77 fa ff ff       	call   8032fa <malloc>
  803883:	83 c4 10             	add    $0x10,%esp
  803886:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803889:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80388d:	75 07                	jne    803896 <sget+0x82>
  80388f:	b8 00 00 00 00       	mov    $0x0,%eax
  803894:	eb 4a                	jmp    8038e0 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  803896:	83 ec 08             	sub    $0x8,%esp
  803899:	ff 75 e8             	pushl  -0x18(%ebp)
  80389c:	ff 75 f4             	pushl  -0xc(%ebp)
  80389f:	e8 01 03 00 00       	call   803ba5 <sys_get_shared_object>
  8038a4:	83 c4 10             	add    $0x10,%esp
  8038a7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8038aa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8038ae:	74 15                	je     8038c5 <sget+0xb1>
		free(va);
  8038b0:	83 ec 0c             	sub    $0xc,%esp
  8038b3:	ff 75 e8             	pushl  -0x18(%ebp)
  8038b6:	e8 89 fc ff ff       	call   803544 <free>
  8038bb:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8038be:	b8 00 00 00 00       	mov    $0x0,%eax
  8038c3:	eb 1b                	jmp    8038e0 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8038c5:	83 ec 0c             	sub    $0xc,%esp
  8038c8:	ff 75 e8             	pushl  -0x18(%ebp)
  8038cb:	e8 4b f8 ff ff       	call   80311b <ugetindex>
  8038d0:	83 c4 10             	add    $0x10,%esp
  8038d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8038d6:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
	return va;
  8038dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8038e0:	c9                   	leave  
  8038e1:	c3                   	ret    

008038e2 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8038e2:	55                   	push   %ebp
  8038e3:	89 e5                	mov    %esp,%ebp
  8038e5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8038e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8038eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8038ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8038f1:	85 c0                	test   %eax,%eax
  8038f3:	79 6b                	jns    803960 <sfree+0x7e>
  8038f5:	a1 54 72 94 00       	mov    0x947254,%eax
  8038fa:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8038fd:	73 61                	jae    803960 <sfree+0x7e>
  8038ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803902:	25 ff 0f 00 00       	and    $0xfff,%eax
  803907:	85 c0                	test   %eax,%eax
  803909:	75 55                	jne    803960 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  80390b:	ff 75 08             	pushl  0x8(%ebp)
  80390e:	e8 08 f8 ff ff       	call   80311b <ugetindex>
  803913:	83 c4 04             	add    $0x4,%esp
  803916:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  803919:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80391c:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803923:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803926:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80392a:	74 37                	je     803963 <sfree+0x81>
  80392c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80392f:	83 ec 08             	sub    $0x8,%esp
  803932:	ff 75 08             	pushl  0x8(%ebp)
  803935:	50                   	push   %eax
  803936:	e8 87 02 00 00       	call   803bc2 <sys_delete_shared_object>
  80393b:	83 c4 10             	add    $0x10,%esp
  80393e:	85 c0                	test   %eax,%eax
  803940:	75 21                	jne    803963 <sfree+0x81>
	Shared_ID[i]=0;
  803942:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803945:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  80394c:	00 00 00 00 
	free(virtual_address);
  803950:	83 ec 0c             	sub    $0xc,%esp
  803953:	ff 75 08             	pushl  0x8(%ebp)
  803956:	e8 e9 fb ff ff       	call   803544 <free>
  80395b:	83 c4 10             	add    $0x10,%esp
  80395e:	eb 04                	jmp    803964 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  803960:	90                   	nop
  803961:	eb 01                	jmp    803964 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  803963:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  803964:	c9                   	leave  
  803965:	c3                   	ret    

00803966 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803966:	55                   	push   %ebp
  803967:	89 e5                	mov    %esp,%ebp
  803969:	57                   	push   %edi
  80396a:	56                   	push   %esi
  80396b:	53                   	push   %ebx
  80396c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80396f:	8b 45 08             	mov    0x8(%ebp),%eax
  803972:	8b 55 0c             	mov    0xc(%ebp),%edx
  803975:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803978:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80397b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80397e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803981:	cd 30                	int    $0x30
  803983:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803986:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803989:	83 c4 10             	add    $0x10,%esp
  80398c:	5b                   	pop    %ebx
  80398d:	5e                   	pop    %esi
  80398e:	5f                   	pop    %edi
  80398f:	5d                   	pop    %ebp
  803990:	c3                   	ret    

00803991 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803991:	55                   	push   %ebp
  803992:	89 e5                	mov    %esp,%ebp
  803994:	83 ec 04             	sub    $0x4,%esp
  803997:	8b 45 10             	mov    0x10(%ebp),%eax
  80399a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80399d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8039a0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8039a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8039a7:	6a 00                	push   $0x0
  8039a9:	51                   	push   %ecx
  8039aa:	52                   	push   %edx
  8039ab:	ff 75 0c             	pushl  0xc(%ebp)
  8039ae:	50                   	push   %eax
  8039af:	6a 00                	push   $0x0
  8039b1:	e8 b0 ff ff ff       	call   803966 <syscall>
  8039b6:	83 c4 18             	add    $0x18,%esp
}
  8039b9:	90                   	nop
  8039ba:	c9                   	leave  
  8039bb:	c3                   	ret    

008039bc <sys_cgetc>:

int
sys_cgetc(void)
{
  8039bc:	55                   	push   %ebp
  8039bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8039bf:	6a 00                	push   $0x0
  8039c1:	6a 00                	push   $0x0
  8039c3:	6a 00                	push   $0x0
  8039c5:	6a 00                	push   $0x0
  8039c7:	6a 00                	push   $0x0
  8039c9:	6a 02                	push   $0x2
  8039cb:	e8 96 ff ff ff       	call   803966 <syscall>
  8039d0:	83 c4 18             	add    $0x18,%esp
}
  8039d3:	c9                   	leave  
  8039d4:	c3                   	ret    

008039d5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8039d5:	55                   	push   %ebp
  8039d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8039d8:	6a 00                	push   $0x0
  8039da:	6a 00                	push   $0x0
  8039dc:	6a 00                	push   $0x0
  8039de:	6a 00                	push   $0x0
  8039e0:	6a 00                	push   $0x0
  8039e2:	6a 03                	push   $0x3
  8039e4:	e8 7d ff ff ff       	call   803966 <syscall>
  8039e9:	83 c4 18             	add    $0x18,%esp
}
  8039ec:	90                   	nop
  8039ed:	c9                   	leave  
  8039ee:	c3                   	ret    

008039ef <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8039ef:	55                   	push   %ebp
  8039f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8039f2:	6a 00                	push   $0x0
  8039f4:	6a 00                	push   $0x0
  8039f6:	6a 00                	push   $0x0
  8039f8:	6a 00                	push   $0x0
  8039fa:	6a 00                	push   $0x0
  8039fc:	6a 04                	push   $0x4
  8039fe:	e8 63 ff ff ff       	call   803966 <syscall>
  803a03:	83 c4 18             	add    $0x18,%esp
}
  803a06:	90                   	nop
  803a07:	c9                   	leave  
  803a08:	c3                   	ret    

00803a09 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803a09:	55                   	push   %ebp
  803a0a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803a0c:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  803a12:	6a 00                	push   $0x0
  803a14:	6a 00                	push   $0x0
  803a16:	6a 00                	push   $0x0
  803a18:	52                   	push   %edx
  803a19:	50                   	push   %eax
  803a1a:	6a 08                	push   $0x8
  803a1c:	e8 45 ff ff ff       	call   803966 <syscall>
  803a21:	83 c4 18             	add    $0x18,%esp
}
  803a24:	c9                   	leave  
  803a25:	c3                   	ret    

00803a26 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803a26:	55                   	push   %ebp
  803a27:	89 e5                	mov    %esp,%ebp
  803a29:	56                   	push   %esi
  803a2a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803a2b:	8b 75 18             	mov    0x18(%ebp),%esi
  803a2e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a31:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a34:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a37:	8b 45 08             	mov    0x8(%ebp),%eax
  803a3a:	56                   	push   %esi
  803a3b:	53                   	push   %ebx
  803a3c:	51                   	push   %ecx
  803a3d:	52                   	push   %edx
  803a3e:	50                   	push   %eax
  803a3f:	6a 09                	push   $0x9
  803a41:	e8 20 ff ff ff       	call   803966 <syscall>
  803a46:	83 c4 18             	add    $0x18,%esp
}
  803a49:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803a4c:	5b                   	pop    %ebx
  803a4d:	5e                   	pop    %esi
  803a4e:	5d                   	pop    %ebp
  803a4f:	c3                   	ret    

00803a50 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803a50:	55                   	push   %ebp
  803a51:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803a53:	6a 00                	push   $0x0
  803a55:	6a 00                	push   $0x0
  803a57:	6a 00                	push   $0x0
  803a59:	6a 00                	push   $0x0
  803a5b:	ff 75 08             	pushl  0x8(%ebp)
  803a5e:	6a 0a                	push   $0xa
  803a60:	e8 01 ff ff ff       	call   803966 <syscall>
  803a65:	83 c4 18             	add    $0x18,%esp
}
  803a68:	c9                   	leave  
  803a69:	c3                   	ret    

00803a6a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803a6a:	55                   	push   %ebp
  803a6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803a6d:	6a 00                	push   $0x0
  803a6f:	6a 00                	push   $0x0
  803a71:	6a 00                	push   $0x0
  803a73:	ff 75 0c             	pushl  0xc(%ebp)
  803a76:	ff 75 08             	pushl  0x8(%ebp)
  803a79:	6a 0b                	push   $0xb
  803a7b:	e8 e6 fe ff ff       	call   803966 <syscall>
  803a80:	83 c4 18             	add    $0x18,%esp
}
  803a83:	c9                   	leave  
  803a84:	c3                   	ret    

00803a85 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803a85:	55                   	push   %ebp
  803a86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803a88:	6a 00                	push   $0x0
  803a8a:	6a 00                	push   $0x0
  803a8c:	6a 00                	push   $0x0
  803a8e:	6a 00                	push   $0x0
  803a90:	6a 00                	push   $0x0
  803a92:	6a 0c                	push   $0xc
  803a94:	e8 cd fe ff ff       	call   803966 <syscall>
  803a99:	83 c4 18             	add    $0x18,%esp
}
  803a9c:	c9                   	leave  
  803a9d:	c3                   	ret    

00803a9e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803a9e:	55                   	push   %ebp
  803a9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803aa1:	6a 00                	push   $0x0
  803aa3:	6a 00                	push   $0x0
  803aa5:	6a 00                	push   $0x0
  803aa7:	6a 00                	push   $0x0
  803aa9:	6a 00                	push   $0x0
  803aab:	6a 0d                	push   $0xd
  803aad:	e8 b4 fe ff ff       	call   803966 <syscall>
  803ab2:	83 c4 18             	add    $0x18,%esp
}
  803ab5:	c9                   	leave  
  803ab6:	c3                   	ret    

00803ab7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803ab7:	55                   	push   %ebp
  803ab8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803aba:	6a 00                	push   $0x0
  803abc:	6a 00                	push   $0x0
  803abe:	6a 00                	push   $0x0
  803ac0:	6a 00                	push   $0x0
  803ac2:	6a 00                	push   $0x0
  803ac4:	6a 0e                	push   $0xe
  803ac6:	e8 9b fe ff ff       	call   803966 <syscall>
  803acb:	83 c4 18             	add    $0x18,%esp
}
  803ace:	c9                   	leave  
  803acf:	c3                   	ret    

00803ad0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803ad0:	55                   	push   %ebp
  803ad1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803ad3:	6a 00                	push   $0x0
  803ad5:	6a 00                	push   $0x0
  803ad7:	6a 00                	push   $0x0
  803ad9:	6a 00                	push   $0x0
  803adb:	6a 00                	push   $0x0
  803add:	6a 0f                	push   $0xf
  803adf:	e8 82 fe ff ff       	call   803966 <syscall>
  803ae4:	83 c4 18             	add    $0x18,%esp
}
  803ae7:	c9                   	leave  
  803ae8:	c3                   	ret    

00803ae9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803ae9:	55                   	push   %ebp
  803aea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803aec:	6a 00                	push   $0x0
  803aee:	6a 00                	push   $0x0
  803af0:	6a 00                	push   $0x0
  803af2:	6a 00                	push   $0x0
  803af4:	ff 75 08             	pushl  0x8(%ebp)
  803af7:	6a 10                	push   $0x10
  803af9:	e8 68 fe ff ff       	call   803966 <syscall>
  803afe:	83 c4 18             	add    $0x18,%esp
}
  803b01:	c9                   	leave  
  803b02:	c3                   	ret    

00803b03 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803b03:	55                   	push   %ebp
  803b04:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803b06:	6a 00                	push   $0x0
  803b08:	6a 00                	push   $0x0
  803b0a:	6a 00                	push   $0x0
  803b0c:	6a 00                	push   $0x0
  803b0e:	6a 00                	push   $0x0
  803b10:	6a 11                	push   $0x11
  803b12:	e8 4f fe ff ff       	call   803966 <syscall>
  803b17:	83 c4 18             	add    $0x18,%esp
}
  803b1a:	90                   	nop
  803b1b:	c9                   	leave  
  803b1c:	c3                   	ret    

00803b1d <sys_cputc>:

void
sys_cputc(const char c)
{
  803b1d:	55                   	push   %ebp
  803b1e:	89 e5                	mov    %esp,%ebp
  803b20:	83 ec 04             	sub    $0x4,%esp
  803b23:	8b 45 08             	mov    0x8(%ebp),%eax
  803b26:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803b29:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b2d:	6a 00                	push   $0x0
  803b2f:	6a 00                	push   $0x0
  803b31:	6a 00                	push   $0x0
  803b33:	6a 00                	push   $0x0
  803b35:	50                   	push   %eax
  803b36:	6a 01                	push   $0x1
  803b38:	e8 29 fe ff ff       	call   803966 <syscall>
  803b3d:	83 c4 18             	add    $0x18,%esp
}
  803b40:	90                   	nop
  803b41:	c9                   	leave  
  803b42:	c3                   	ret    

00803b43 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803b43:	55                   	push   %ebp
  803b44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803b46:	6a 00                	push   $0x0
  803b48:	6a 00                	push   $0x0
  803b4a:	6a 00                	push   $0x0
  803b4c:	6a 00                	push   $0x0
  803b4e:	6a 00                	push   $0x0
  803b50:	6a 14                	push   $0x14
  803b52:	e8 0f fe ff ff       	call   803966 <syscall>
  803b57:	83 c4 18             	add    $0x18,%esp
}
  803b5a:	90                   	nop
  803b5b:	c9                   	leave  
  803b5c:	c3                   	ret    

00803b5d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803b5d:	55                   	push   %ebp
  803b5e:	89 e5                	mov    %esp,%ebp
  803b60:	83 ec 04             	sub    $0x4,%esp
  803b63:	8b 45 10             	mov    0x10(%ebp),%eax
  803b66:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803b69:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b6c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803b70:	8b 45 08             	mov    0x8(%ebp),%eax
  803b73:	6a 00                	push   $0x0
  803b75:	51                   	push   %ecx
  803b76:	52                   	push   %edx
  803b77:	ff 75 0c             	pushl  0xc(%ebp)
  803b7a:	50                   	push   %eax
  803b7b:	6a 15                	push   $0x15
  803b7d:	e8 e4 fd ff ff       	call   803966 <syscall>
  803b82:	83 c4 18             	add    $0x18,%esp
}
  803b85:	c9                   	leave  
  803b86:	c3                   	ret    

00803b87 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803b87:	55                   	push   %ebp
  803b88:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803b8a:	8b 55 10             	mov    0x10(%ebp),%edx
  803b8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b90:	6a 00                	push   $0x0
  803b92:	6a 00                	push   $0x0
  803b94:	52                   	push   %edx
  803b95:	50                   	push   %eax
  803b96:	ff 75 08             	pushl  0x8(%ebp)
  803b99:	6a 16                	push   $0x16
  803b9b:	e8 c6 fd ff ff       	call   803966 <syscall>
  803ba0:	83 c4 18             	add    $0x18,%esp
}
  803ba3:	c9                   	leave  
  803ba4:	c3                   	ret    

00803ba5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803ba5:	55                   	push   %ebp
  803ba6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803ba8:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bab:	8b 45 08             	mov    0x8(%ebp),%eax
  803bae:	6a 00                	push   $0x0
  803bb0:	6a 00                	push   $0x0
  803bb2:	6a 00                	push   $0x0
  803bb4:	52                   	push   %edx
  803bb5:	50                   	push   %eax
  803bb6:	6a 17                	push   $0x17
  803bb8:	e8 a9 fd ff ff       	call   803966 <syscall>
  803bbd:	83 c4 18             	add    $0x18,%esp
}
  803bc0:	c9                   	leave  
  803bc1:	c3                   	ret    

00803bc2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803bc2:	55                   	push   %ebp
  803bc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803bc5:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  803bcb:	6a 00                	push   $0x0
  803bcd:	6a 00                	push   $0x0
  803bcf:	6a 00                	push   $0x0
  803bd1:	52                   	push   %edx
  803bd2:	50                   	push   %eax
  803bd3:	6a 18                	push   $0x18
  803bd5:	e8 8c fd ff ff       	call   803966 <syscall>
  803bda:	83 c4 18             	add    $0x18,%esp
}
  803bdd:	c9                   	leave  
  803bde:	c3                   	ret    

00803bdf <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803bdf:	55                   	push   %ebp
  803be0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803be2:	8b 45 08             	mov    0x8(%ebp),%eax
  803be5:	6a 00                	push   $0x0
  803be7:	ff 75 14             	pushl  0x14(%ebp)
  803bea:	ff 75 10             	pushl  0x10(%ebp)
  803bed:	ff 75 0c             	pushl  0xc(%ebp)
  803bf0:	50                   	push   %eax
  803bf1:	6a 19                	push   $0x19
  803bf3:	e8 6e fd ff ff       	call   803966 <syscall>
  803bf8:	83 c4 18             	add    $0x18,%esp
}
  803bfb:	c9                   	leave  
  803bfc:	c3                   	ret    

00803bfd <sys_run_env>:

void sys_run_env(int32 envId)
{
  803bfd:	55                   	push   %ebp
  803bfe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803c00:	8b 45 08             	mov    0x8(%ebp),%eax
  803c03:	6a 00                	push   $0x0
  803c05:	6a 00                	push   $0x0
  803c07:	6a 00                	push   $0x0
  803c09:	6a 00                	push   $0x0
  803c0b:	50                   	push   %eax
  803c0c:	6a 1a                	push   $0x1a
  803c0e:	e8 53 fd ff ff       	call   803966 <syscall>
  803c13:	83 c4 18             	add    $0x18,%esp
}
  803c16:	90                   	nop
  803c17:	c9                   	leave  
  803c18:	c3                   	ret    

00803c19 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803c19:	55                   	push   %ebp
  803c1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803c1c:	8b 45 08             	mov    0x8(%ebp),%eax
  803c1f:	6a 00                	push   $0x0
  803c21:	6a 00                	push   $0x0
  803c23:	6a 00                	push   $0x0
  803c25:	6a 00                	push   $0x0
  803c27:	50                   	push   %eax
  803c28:	6a 1b                	push   $0x1b
  803c2a:	e8 37 fd ff ff       	call   803966 <syscall>
  803c2f:	83 c4 18             	add    $0x18,%esp
}
  803c32:	c9                   	leave  
  803c33:	c3                   	ret    

00803c34 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803c34:	55                   	push   %ebp
  803c35:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803c37:	6a 00                	push   $0x0
  803c39:	6a 00                	push   $0x0
  803c3b:	6a 00                	push   $0x0
  803c3d:	6a 00                	push   $0x0
  803c3f:	6a 00                	push   $0x0
  803c41:	6a 05                	push   $0x5
  803c43:	e8 1e fd ff ff       	call   803966 <syscall>
  803c48:	83 c4 18             	add    $0x18,%esp
}
  803c4b:	c9                   	leave  
  803c4c:	c3                   	ret    

00803c4d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803c4d:	55                   	push   %ebp
  803c4e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803c50:	6a 00                	push   $0x0
  803c52:	6a 00                	push   $0x0
  803c54:	6a 00                	push   $0x0
  803c56:	6a 00                	push   $0x0
  803c58:	6a 00                	push   $0x0
  803c5a:	6a 06                	push   $0x6
  803c5c:	e8 05 fd ff ff       	call   803966 <syscall>
  803c61:	83 c4 18             	add    $0x18,%esp
}
  803c64:	c9                   	leave  
  803c65:	c3                   	ret    

00803c66 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803c66:	55                   	push   %ebp
  803c67:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803c69:	6a 00                	push   $0x0
  803c6b:	6a 00                	push   $0x0
  803c6d:	6a 00                	push   $0x0
  803c6f:	6a 00                	push   $0x0
  803c71:	6a 00                	push   $0x0
  803c73:	6a 07                	push   $0x7
  803c75:	e8 ec fc ff ff       	call   803966 <syscall>
  803c7a:	83 c4 18             	add    $0x18,%esp
}
  803c7d:	c9                   	leave  
  803c7e:	c3                   	ret    

00803c7f <sys_exit_env>:


void sys_exit_env(void)
{
  803c7f:	55                   	push   %ebp
  803c80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803c82:	6a 00                	push   $0x0
  803c84:	6a 00                	push   $0x0
  803c86:	6a 00                	push   $0x0
  803c88:	6a 00                	push   $0x0
  803c8a:	6a 00                	push   $0x0
  803c8c:	6a 1c                	push   $0x1c
  803c8e:	e8 d3 fc ff ff       	call   803966 <syscall>
  803c93:	83 c4 18             	add    $0x18,%esp
}
  803c96:	90                   	nop
  803c97:	c9                   	leave  
  803c98:	c3                   	ret    

00803c99 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803c99:	55                   	push   %ebp
  803c9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803c9c:	6a 00                	push   $0x0
  803c9e:	6a 00                	push   $0x0
  803ca0:	ff 75 10             	pushl  0x10(%ebp)
  803ca3:	ff 75 0c             	pushl  0xc(%ebp)
  803ca6:	ff 75 08             	pushl  0x8(%ebp)
  803ca9:	6a 13                	push   $0x13
  803cab:	e8 b6 fc ff ff       	call   803966 <syscall>
  803cb0:	83 c4 18             	add    $0x18,%esp
	return ;
  803cb3:	90                   	nop
}
  803cb4:	c9                   	leave  
  803cb5:	c3                   	ret    

00803cb6 <sys_rcr2>:
uint32 sys_rcr2()
{
  803cb6:	55                   	push   %ebp
  803cb7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803cb9:	6a 00                	push   $0x0
  803cbb:	6a 00                	push   $0x0
  803cbd:	6a 00                	push   $0x0
  803cbf:	6a 00                	push   $0x0
  803cc1:	6a 00                	push   $0x0
  803cc3:	6a 1e                	push   $0x1e
  803cc5:	e8 9c fc ff ff       	call   803966 <syscall>
  803cca:	83 c4 18             	add    $0x18,%esp
}
  803ccd:	c9                   	leave  
  803cce:	c3                   	ret    

00803ccf <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803ccf:	55                   	push   %ebp
  803cd0:	89 e5                	mov    %esp,%ebp
  803cd2:	83 ec 04             	sub    $0x4,%esp
  803cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  803cd8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803cdb:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803cdf:	6a 00                	push   $0x0
  803ce1:	6a 00                	push   $0x0
  803ce3:	6a 00                	push   $0x0
  803ce5:	6a 00                	push   $0x0
  803ce7:	50                   	push   %eax
  803ce8:	6a 1f                	push   $0x1f
  803cea:	e8 77 fc ff ff       	call   803966 <syscall>
  803cef:	83 c4 18             	add    $0x18,%esp
	return ;
  803cf2:	90                   	nop
}
  803cf3:	c9                   	leave  
  803cf4:	c3                   	ret    

00803cf5 <rsttst>:
void rsttst()
{
  803cf5:	55                   	push   %ebp
  803cf6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803cf8:	6a 00                	push   $0x0
  803cfa:	6a 00                	push   $0x0
  803cfc:	6a 00                	push   $0x0
  803cfe:	6a 00                	push   $0x0
  803d00:	6a 00                	push   $0x0
  803d02:	6a 21                	push   $0x21
  803d04:	e8 5d fc ff ff       	call   803966 <syscall>
  803d09:	83 c4 18             	add    $0x18,%esp
	return ;
  803d0c:	90                   	nop
}
  803d0d:	c9                   	leave  
  803d0e:	c3                   	ret    

00803d0f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803d0f:	55                   	push   %ebp
  803d10:	89 e5                	mov    %esp,%ebp
  803d12:	83 ec 04             	sub    $0x4,%esp
  803d15:	8b 45 14             	mov    0x14(%ebp),%eax
  803d18:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803d1b:	8b 55 18             	mov    0x18(%ebp),%edx
  803d1e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803d22:	52                   	push   %edx
  803d23:	50                   	push   %eax
  803d24:	ff 75 10             	pushl  0x10(%ebp)
  803d27:	ff 75 0c             	pushl  0xc(%ebp)
  803d2a:	ff 75 08             	pushl  0x8(%ebp)
  803d2d:	6a 20                	push   $0x20
  803d2f:	e8 32 fc ff ff       	call   803966 <syscall>
  803d34:	83 c4 18             	add    $0x18,%esp
	return ;
  803d37:	90                   	nop
}
  803d38:	c9                   	leave  
  803d39:	c3                   	ret    

00803d3a <chktst>:
void chktst(uint32 n)
{
  803d3a:	55                   	push   %ebp
  803d3b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803d3d:	6a 00                	push   $0x0
  803d3f:	6a 00                	push   $0x0
  803d41:	6a 00                	push   $0x0
  803d43:	6a 00                	push   $0x0
  803d45:	ff 75 08             	pushl  0x8(%ebp)
  803d48:	6a 22                	push   $0x22
  803d4a:	e8 17 fc ff ff       	call   803966 <syscall>
  803d4f:	83 c4 18             	add    $0x18,%esp
	return ;
  803d52:	90                   	nop
}
  803d53:	c9                   	leave  
  803d54:	c3                   	ret    

00803d55 <inctst>:

void inctst()
{
  803d55:	55                   	push   %ebp
  803d56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803d58:	6a 00                	push   $0x0
  803d5a:	6a 00                	push   $0x0
  803d5c:	6a 00                	push   $0x0
  803d5e:	6a 00                	push   $0x0
  803d60:	6a 00                	push   $0x0
  803d62:	6a 23                	push   $0x23
  803d64:	e8 fd fb ff ff       	call   803966 <syscall>
  803d69:	83 c4 18             	add    $0x18,%esp
	return ;
  803d6c:	90                   	nop
}
  803d6d:	c9                   	leave  
  803d6e:	c3                   	ret    

00803d6f <gettst>:
uint32 gettst()
{
  803d6f:	55                   	push   %ebp
  803d70:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803d72:	6a 00                	push   $0x0
  803d74:	6a 00                	push   $0x0
  803d76:	6a 00                	push   $0x0
  803d78:	6a 00                	push   $0x0
  803d7a:	6a 00                	push   $0x0
  803d7c:	6a 24                	push   $0x24
  803d7e:	e8 e3 fb ff ff       	call   803966 <syscall>
  803d83:	83 c4 18             	add    $0x18,%esp
}
  803d86:	c9                   	leave  
  803d87:	c3                   	ret    

00803d88 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803d88:	55                   	push   %ebp
  803d89:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803d8b:	6a 00                	push   $0x0
  803d8d:	6a 00                	push   $0x0
  803d8f:	6a 00                	push   $0x0
  803d91:	6a 00                	push   $0x0
  803d93:	6a 00                	push   $0x0
  803d95:	6a 25                	push   $0x25
  803d97:	e8 ca fb ff ff       	call   803966 <syscall>
  803d9c:	83 c4 18             	add    $0x18,%esp
  803d9f:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  803da4:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  803da9:	c9                   	leave  
  803daa:	c3                   	ret    

00803dab <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803dab:	55                   	push   %ebp
  803dac:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803dae:	8b 45 08             	mov    0x8(%ebp),%eax
  803db1:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803db6:	6a 00                	push   $0x0
  803db8:	6a 00                	push   $0x0
  803dba:	6a 00                	push   $0x0
  803dbc:	6a 00                	push   $0x0
  803dbe:	ff 75 08             	pushl  0x8(%ebp)
  803dc1:	6a 26                	push   $0x26
  803dc3:	e8 9e fb ff ff       	call   803966 <syscall>
  803dc8:	83 c4 18             	add    $0x18,%esp
	return ;
  803dcb:	90                   	nop
}
  803dcc:	c9                   	leave  
  803dcd:	c3                   	ret    

00803dce <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803dce:	55                   	push   %ebp
  803dcf:	89 e5                	mov    %esp,%ebp
  803dd1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803dd2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803dd5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803dd8:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  803dde:	6a 00                	push   $0x0
  803de0:	53                   	push   %ebx
  803de1:	51                   	push   %ecx
  803de2:	52                   	push   %edx
  803de3:	50                   	push   %eax
  803de4:	6a 27                	push   $0x27
  803de6:	e8 7b fb ff ff       	call   803966 <syscall>
  803deb:	83 c4 18             	add    $0x18,%esp
}
  803dee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803df1:	c9                   	leave  
  803df2:	c3                   	ret    

00803df3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803df3:	55                   	push   %ebp
  803df4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803df6:	8b 55 0c             	mov    0xc(%ebp),%edx
  803df9:	8b 45 08             	mov    0x8(%ebp),%eax
  803dfc:	6a 00                	push   $0x0
  803dfe:	6a 00                	push   $0x0
  803e00:	6a 00                	push   $0x0
  803e02:	52                   	push   %edx
  803e03:	50                   	push   %eax
  803e04:	6a 28                	push   $0x28
  803e06:	e8 5b fb ff ff       	call   803966 <syscall>
  803e0b:	83 c4 18             	add    $0x18,%esp
}
  803e0e:	c9                   	leave  
  803e0f:	c3                   	ret    

00803e10 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803e10:	55                   	push   %ebp
  803e11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803e13:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803e16:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e19:	8b 45 08             	mov    0x8(%ebp),%eax
  803e1c:	6a 00                	push   $0x0
  803e1e:	51                   	push   %ecx
  803e1f:	ff 75 10             	pushl  0x10(%ebp)
  803e22:	52                   	push   %edx
  803e23:	50                   	push   %eax
  803e24:	6a 29                	push   $0x29
  803e26:	e8 3b fb ff ff       	call   803966 <syscall>
  803e2b:	83 c4 18             	add    $0x18,%esp
}
  803e2e:	c9                   	leave  
  803e2f:	c3                   	ret    

00803e30 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803e30:	55                   	push   %ebp
  803e31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803e33:	6a 00                	push   $0x0
  803e35:	6a 00                	push   $0x0
  803e37:	ff 75 10             	pushl  0x10(%ebp)
  803e3a:	ff 75 0c             	pushl  0xc(%ebp)
  803e3d:	ff 75 08             	pushl  0x8(%ebp)
  803e40:	6a 12                	push   $0x12
  803e42:	e8 1f fb ff ff       	call   803966 <syscall>
  803e47:	83 c4 18             	add    $0x18,%esp
	return ;
  803e4a:	90                   	nop
}
  803e4b:	c9                   	leave  
  803e4c:	c3                   	ret    

00803e4d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803e4d:	55                   	push   %ebp
  803e4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803e50:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e53:	8b 45 08             	mov    0x8(%ebp),%eax
  803e56:	6a 00                	push   $0x0
  803e58:	6a 00                	push   $0x0
  803e5a:	6a 00                	push   $0x0
  803e5c:	52                   	push   %edx
  803e5d:	50                   	push   %eax
  803e5e:	6a 2a                	push   $0x2a
  803e60:	e8 01 fb ff ff       	call   803966 <syscall>
  803e65:	83 c4 18             	add    $0x18,%esp
	return;
  803e68:	90                   	nop
}
  803e69:	c9                   	leave  
  803e6a:	c3                   	ret    

00803e6b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803e6b:	55                   	push   %ebp
  803e6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803e6e:	6a 00                	push   $0x0
  803e70:	6a 00                	push   $0x0
  803e72:	6a 00                	push   $0x0
  803e74:	6a 00                	push   $0x0
  803e76:	6a 00                	push   $0x0
  803e78:	6a 2b                	push   $0x2b
  803e7a:	e8 e7 fa ff ff       	call   803966 <syscall>
  803e7f:	83 c4 18             	add    $0x18,%esp
}
  803e82:	c9                   	leave  
  803e83:	c3                   	ret    

00803e84 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803e84:	55                   	push   %ebp
  803e85:	89 e5                	mov    %esp,%ebp
  803e87:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803e8a:	83 ec 04             	sub    $0x4,%esp
  803e8d:	68 28 60 80 00       	push   $0x806028
  803e92:	68 0a 01 00 00       	push   $0x10a
  803e97:	68 38 60 80 00       	push   $0x806038
  803e9c:	e8 88 e0 ff ff       	call   801f29 <_panic>

00803ea1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803ea1:	55                   	push   %ebp
  803ea2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803ea4:	6a 00                	push   $0x0
  803ea6:	6a 00                	push   $0x0
  803ea8:	6a 00                	push   $0x0
  803eaa:	ff 75 0c             	pushl  0xc(%ebp)
  803ead:	ff 75 08             	pushl  0x8(%ebp)
  803eb0:	6a 33                	push   $0x33
  803eb2:	e8 af fa ff ff       	call   803966 <syscall>
  803eb7:	83 c4 18             	add    $0x18,%esp
	return;
  803eba:	90                   	nop
}
  803ebb:	c9                   	leave  
  803ebc:	c3                   	ret    

00803ebd <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803ebd:	55                   	push   %ebp
  803ebe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803ec0:	6a 00                	push   $0x0
  803ec2:	6a 00                	push   $0x0
  803ec4:	6a 00                	push   $0x0
  803ec6:	ff 75 0c             	pushl  0xc(%ebp)
  803ec9:	ff 75 08             	pushl  0x8(%ebp)
  803ecc:	6a 34                	push   $0x34
  803ece:	e8 93 fa ff ff       	call   803966 <syscall>
  803ed3:	83 c4 18             	add    $0x18,%esp
	return ;
  803ed6:	90                   	nop
}
  803ed7:	c9                   	leave  
  803ed8:	c3                   	ret    

00803ed9 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803ed9:	55                   	push   %ebp
  803eda:	89 e5                	mov    %esp,%ebp
  803edc:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803edf:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803ee6:	eb 36                	jmp    803f1e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803ee8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803eeb:	c1 e0 04             	shl    $0x4,%eax
  803eee:	05 60 72 94 00       	add    $0x947260,%eax
  803ef3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ef9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803efc:	c1 e0 04             	shl    $0x4,%eax
  803eff:	05 64 72 94 00       	add    $0x947264,%eax
  803f04:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803f0a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803f0d:	c1 e0 04             	shl    $0x4,%eax
  803f10:	05 6c 72 94 00       	add    $0x94726c,%eax
  803f15:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803f1b:	ff 45 fc             	incl   -0x4(%ebp)
  803f1e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803f22:	7e c4                	jle    803ee8 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803f24:	90                   	nop
  803f25:	c9                   	leave  
  803f26:	c3                   	ret    

00803f27 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803f27:	55                   	push   %ebp
  803f28:	89 e5                	mov    %esp,%ebp
  803f2a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f2d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803f34:	eb 24                	jmp    803f5a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803f36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f39:	c1 e0 04             	shl    $0x4,%eax
  803f3c:	05 6c 72 94 00       	add    $0x94726c,%eax
  803f41:	8b 00                	mov    (%eax),%eax
  803f43:	83 ec 04             	sub    $0x4,%esp
  803f46:	50                   	push   %eax
  803f47:	ff 75 f4             	pushl  -0xc(%ebp)
  803f4a:	68 48 60 80 00       	push   $0x806048
  803f4f:	e8 a3 e2 ff ff       	call   8021f7 <cprintf>
  803f54:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803f57:	ff 45 f4             	incl   -0xc(%ebp)
  803f5a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803f5e:	7e d6                	jle    803f36 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803f60:	90                   	nop
  803f61:	c9                   	leave  
  803f62:	c3                   	ret    

00803f63 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803f63:	55                   	push   %ebp
  803f64:	89 e5                	mov    %esp,%ebp
  803f66:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803f69:	8b 45 08             	mov    0x8(%ebp),%eax
  803f6c:	83 e8 0a             	sub    $0xa,%eax
  803f6f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803f72:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803f75:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803f78:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803f7b:	8a 00                	mov    (%eax),%al
  803f7d:	0f b6 c0             	movzbl %al,%eax
  803f80:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803f83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f86:	ba 01 00 00 00       	mov    $0x1,%edx
  803f8b:	88 c1                	mov    %al,%cl
  803f8d:	d3 e2                	shl    %cl,%edx
  803f8f:	89 d0                	mov    %edx,%eax

}
  803f91:	c9                   	leave  
  803f92:	c3                   	ret    

00803f93 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803f93:	55                   	push   %ebp
  803f94:	89 e5                	mov    %esp,%ebp
  803f96:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803f99:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803f9d:	75 0a                	jne    803fa9 <alloc_block+0x16>
  803f9f:	b8 00 00 00 00       	mov    $0x0,%eax
  803fa4:	e9 9e 04 00 00       	jmp    804447 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  803fac:	83 c0 0a             	add    $0xa,%eax
  803faf:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803fb2:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803fb9:	eb 1e                	jmp    803fd9 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803fbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fbe:	ba 01 00 00 00       	mov    $0x1,%edx
  803fc3:	88 c1                	mov    %al,%cl
  803fc5:	d3 e2                	shl    %cl,%edx
  803fc7:	89 d0                	mov    %edx,%eax
  803fc9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803fcc:	72 08                	jb     803fd6 <alloc_block+0x43>
			level=i;
  803fce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803fd4:	eb 09                	jmp    803fdf <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803fd6:	ff 45 f0             	incl   -0x10(%ebp)
  803fd9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803fdd:	7e dc                	jle    803fbb <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803fdf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803fe6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803fe9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803fec:	eb 23                	jmp    804011 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803fee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ff1:	c1 e0 04             	shl    $0x4,%eax
  803ff4:	05 6c 72 94 00       	add    $0x94726c,%eax
  803ff9:	8b 00                	mov    (%eax),%eax
  803ffb:	85 c0                	test   %eax,%eax
  803ffd:	74 0f                	je     80400e <alloc_block+0x7b>
			found = 1;
  803fff:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  804006:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804009:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80400c:	eb 09                	jmp    804017 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80400e:	ff 45 e4             	incl   -0x1c(%ebp)
  804011:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  804015:	7e d7                	jle    803fee <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  804017:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80401b:	0f 85 4e 03 00 00    	jne    80436f <alloc_block+0x3dc>

		void *address = create_buddy_space();
  804021:	e8 46 f2 ff ff       	call   80326c <create_buddy_space>
  804026:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  804029:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80402d:	75 0a                	jne    804039 <alloc_block+0xa6>
  80402f:	b8 00 00 00 00       	mov    $0x0,%eax
  804034:	e9 0e 04 00 00       	jmp    804447 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  804039:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80403c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80403f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804042:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  804045:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804048:	05 00 08 00 00       	add    $0x800,%eax
  80404d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  804050:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804053:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  804056:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804059:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80405d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804060:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  804063:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804066:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80406a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80406d:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  804070:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  804074:	75 14                	jne    80408a <alloc_block+0xf7>
  804076:	83 ec 04             	sub    $0x4,%esp
  804079:	68 58 60 80 00       	push   $0x806058
  80407e:	6a 5a                	push   $0x5a
  804080:	68 7b 60 80 00       	push   $0x80607b
  804085:	e8 9f de ff ff       	call   801f29 <_panic>
  80408a:	8b 15 10 73 94 00    	mov    0x947310,%edx
  804090:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804093:	89 50 02             	mov    %edx,0x2(%eax)
  804096:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804099:	8b 40 02             	mov    0x2(%eax),%eax
  80409c:	85 c0                	test   %eax,%eax
  80409e:	74 0d                	je     8040ad <alloc_block+0x11a>
  8040a0:	a1 10 73 94 00       	mov    0x947310,%eax
  8040a5:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8040a8:	89 50 06             	mov    %edx,0x6(%eax)
  8040ab:	eb 08                	jmp    8040b5 <alloc_block+0x122>
  8040ad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040b0:	a3 14 73 94 00       	mov    %eax,0x947314
  8040b5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040b8:	a3 10 73 94 00       	mov    %eax,0x947310
  8040bd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040c7:	a1 1c 73 94 00       	mov    0x94731c,%eax
  8040cc:	40                   	inc    %eax
  8040cd:	a3 1c 73 94 00       	mov    %eax,0x94731c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8040d2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8040d6:	75 14                	jne    8040ec <alloc_block+0x159>
  8040d8:	83 ec 04             	sub    $0x4,%esp
  8040db:	68 58 60 80 00       	push   $0x806058
  8040e0:	6a 5b                	push   $0x5b
  8040e2:	68 7b 60 80 00       	push   $0x80607b
  8040e7:	e8 3d de ff ff       	call   801f29 <_panic>
  8040ec:	8b 15 10 73 94 00    	mov    0x947310,%edx
  8040f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040f5:	89 50 02             	mov    %edx,0x2(%eax)
  8040f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040fb:	8b 40 02             	mov    0x2(%eax),%eax
  8040fe:	85 c0                	test   %eax,%eax
  804100:	74 0d                	je     80410f <alloc_block+0x17c>
  804102:	a1 10 73 94 00       	mov    0x947310,%eax
  804107:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80410a:	89 50 06             	mov    %edx,0x6(%eax)
  80410d:	eb 08                	jmp    804117 <alloc_block+0x184>
  80410f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804112:	a3 14 73 94 00       	mov    %eax,0x947314
  804117:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80411a:	a3 10 73 94 00       	mov    %eax,0x947310
  80411f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804122:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804129:	a1 1c 73 94 00       	mov    0x94731c,%eax
  80412e:	40                   	inc    %eax
  80412f:	a3 1c 73 94 00       	mov    %eax,0x94731c
		first_free_level=BUDDY_UPPER_LEVEL;
  804134:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80413b:	e9 2f 02 00 00       	jmp    80436f <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  804140:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804143:	c1 e0 04             	shl    $0x4,%eax
  804146:	05 60 72 94 00       	add    $0x947260,%eax
  80414b:	8b 00                	mov    (%eax),%eax
  80414d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804150:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804154:	75 14                	jne    80416a <alloc_block+0x1d7>
  804156:	83 ec 04             	sub    $0x4,%esp
  804159:	68 93 60 80 00       	push   $0x806093
  80415e:	6a 62                	push   $0x62
  804160:	68 7b 60 80 00       	push   $0x80607b
  804165:	e8 bf dd ff ff       	call   801f29 <_panic>
  80416a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80416d:	8b 40 02             	mov    0x2(%eax),%eax
  804170:	85 c0                	test   %eax,%eax
  804172:	74 11                	je     804185 <alloc_block+0x1f2>
  804174:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804177:	8b 40 02             	mov    0x2(%eax),%eax
  80417a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80417d:	8b 52 06             	mov    0x6(%edx),%edx
  804180:	89 50 06             	mov    %edx,0x6(%eax)
  804183:	eb 14                	jmp    804199 <alloc_block+0x206>
  804185:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804188:	8b 40 06             	mov    0x6(%eax),%eax
  80418b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80418e:	c1 e2 04             	shl    $0x4,%edx
  804191:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804197:	89 02                	mov    %eax,(%edx)
  804199:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80419c:	8b 40 06             	mov    0x6(%eax),%eax
  80419f:	85 c0                	test   %eax,%eax
  8041a1:	74 11                	je     8041b4 <alloc_block+0x221>
  8041a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041a6:	8b 40 06             	mov    0x6(%eax),%eax
  8041a9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8041ac:	8b 52 02             	mov    0x2(%edx),%edx
  8041af:	89 50 02             	mov    %edx,0x2(%eax)
  8041b2:	eb 14                	jmp    8041c8 <alloc_block+0x235>
  8041b4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041b7:	8b 40 02             	mov    0x2(%eax),%eax
  8041ba:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8041bd:	c1 e2 04             	shl    $0x4,%edx
  8041c0:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8041c6:	89 02                	mov    %eax,(%edx)
  8041c8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041cb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041d2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041d5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041df:	c1 e0 04             	shl    $0x4,%eax
  8041e2:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041e7:	8b 00                	mov    (%eax),%eax
  8041e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041ef:	c1 e0 04             	shl    $0x4,%eax
  8041f2:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041f7:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8041f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041fc:	48                   	dec    %eax
  8041fd:	ba 01 00 00 00       	mov    $0x1,%edx
  804202:	88 c1                	mov    %al,%cl
  804204:	d3 e2                	shl    %cl,%edx
  804206:	89 d0                	mov    %edx,%eax
  804208:	89 c2                	mov    %eax,%edx
  80420a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80420d:	31 d0                	xor    %edx,%eax
  80420f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  804212:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804215:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  804218:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80421b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80421e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804221:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  804223:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804226:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80422a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80422d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804231:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804234:	8d 50 ff             	lea    -0x1(%eax),%edx
  804237:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80423a:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80423c:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804240:	75 14                	jne    804256 <alloc_block+0x2c3>
  804242:	83 ec 04             	sub    $0x4,%esp
  804245:	68 58 60 80 00       	push   $0x806058
  80424a:	6a 69                	push   $0x69
  80424c:	68 7b 60 80 00       	push   $0x80607b
  804251:	e8 d3 dc ff ff       	call   801f29 <_panic>
  804256:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804259:	48                   	dec    %eax
  80425a:	c1 e0 04             	shl    $0x4,%eax
  80425d:	05 60 72 94 00       	add    $0x947260,%eax
  804262:	8b 10                	mov    (%eax),%edx
  804264:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804267:	89 50 02             	mov    %edx,0x2(%eax)
  80426a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80426d:	8b 40 02             	mov    0x2(%eax),%eax
  804270:	85 c0                	test   %eax,%eax
  804272:	74 16                	je     80428a <alloc_block+0x2f7>
  804274:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804277:	48                   	dec    %eax
  804278:	c1 e0 04             	shl    $0x4,%eax
  80427b:	05 60 72 94 00       	add    $0x947260,%eax
  804280:	8b 00                	mov    (%eax),%eax
  804282:	8b 55 c0             	mov    -0x40(%ebp),%edx
  804285:	89 50 06             	mov    %edx,0x6(%eax)
  804288:	eb 12                	jmp    80429c <alloc_block+0x309>
  80428a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80428d:	48                   	dec    %eax
  80428e:	c1 e0 04             	shl    $0x4,%eax
  804291:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804297:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80429a:	89 02                	mov    %eax,(%edx)
  80429c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80429f:	48                   	dec    %eax
  8042a0:	c1 e0 04             	shl    $0x4,%eax
  8042a3:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8042a9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042ac:	89 02                	mov    %eax,(%edx)
  8042ae:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042b1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042bb:	48                   	dec    %eax
  8042bc:	89 c2                	mov    %eax,%edx
  8042be:	c1 e2 04             	shl    $0x4,%edx
  8042c1:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8042c7:	8b 12                	mov    (%edx),%edx
  8042c9:	42                   	inc    %edx
  8042ca:	c1 e0 04             	shl    $0x4,%eax
  8042cd:	05 6c 72 94 00       	add    $0x94726c,%eax
  8042d2:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8042d4:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8042d8:	75 14                	jne    8042ee <alloc_block+0x35b>
  8042da:	83 ec 04             	sub    $0x4,%esp
  8042dd:	68 58 60 80 00       	push   $0x806058
  8042e2:	6a 6a                	push   $0x6a
  8042e4:	68 7b 60 80 00       	push   $0x80607b
  8042e9:	e8 3b dc ff ff       	call   801f29 <_panic>
  8042ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042f1:	48                   	dec    %eax
  8042f2:	c1 e0 04             	shl    $0x4,%eax
  8042f5:	05 60 72 94 00       	add    $0x947260,%eax
  8042fa:	8b 10                	mov    (%eax),%edx
  8042fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8042ff:	89 50 02             	mov    %edx,0x2(%eax)
  804302:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804305:	8b 40 02             	mov    0x2(%eax),%eax
  804308:	85 c0                	test   %eax,%eax
  80430a:	74 16                	je     804322 <alloc_block+0x38f>
  80430c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80430f:	48                   	dec    %eax
  804310:	c1 e0 04             	shl    $0x4,%eax
  804313:	05 60 72 94 00       	add    $0x947260,%eax
  804318:	8b 00                	mov    (%eax),%eax
  80431a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80431d:	89 50 06             	mov    %edx,0x6(%eax)
  804320:	eb 12                	jmp    804334 <alloc_block+0x3a1>
  804322:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804325:	48                   	dec    %eax
  804326:	c1 e0 04             	shl    $0x4,%eax
  804329:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  80432f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804332:	89 02                	mov    %eax,(%edx)
  804334:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804337:	48                   	dec    %eax
  804338:	c1 e0 04             	shl    $0x4,%eax
  80433b:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804341:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804344:	89 02                	mov    %eax,(%edx)
  804346:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804349:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804350:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804353:	48                   	dec    %eax
  804354:	89 c2                	mov    %eax,%edx
  804356:	c1 e2 04             	shl    $0x4,%edx
  804359:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  80435f:	8b 12                	mov    (%edx),%edx
  804361:	42                   	inc    %edx
  804362:	c1 e0 04             	shl    $0x4,%eax
  804365:	05 6c 72 94 00       	add    $0x94726c,%eax
  80436a:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80436c:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80436f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804372:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804375:	0f 87 c5 fd ff ff    	ja     804140 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80437b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80437e:	c1 e0 04             	shl    $0x4,%eax
  804381:	05 60 72 94 00       	add    $0x947260,%eax
  804386:	8b 00                	mov    (%eax),%eax
  804388:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80438b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80438f:	75 14                	jne    8043a5 <alloc_block+0x412>
  804391:	83 ec 04             	sub    $0x4,%esp
  804394:	68 93 60 80 00       	push   $0x806093
  804399:	6a 6e                	push   $0x6e
  80439b:	68 7b 60 80 00       	push   $0x80607b
  8043a0:	e8 84 db ff ff       	call   801f29 <_panic>
  8043a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043a8:	8b 40 02             	mov    0x2(%eax),%eax
  8043ab:	85 c0                	test   %eax,%eax
  8043ad:	74 11                	je     8043c0 <alloc_block+0x42d>
  8043af:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043b2:	8b 40 02             	mov    0x2(%eax),%eax
  8043b5:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8043b8:	8b 52 06             	mov    0x6(%edx),%edx
  8043bb:	89 50 06             	mov    %edx,0x6(%eax)
  8043be:	eb 14                	jmp    8043d4 <alloc_block+0x441>
  8043c0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043c3:	8b 40 06             	mov    0x6(%eax),%eax
  8043c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043c9:	c1 e2 04             	shl    $0x4,%edx
  8043cc:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8043d2:	89 02                	mov    %eax,(%edx)
  8043d4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043d7:	8b 40 06             	mov    0x6(%eax),%eax
  8043da:	85 c0                	test   %eax,%eax
  8043dc:	74 11                	je     8043ef <alloc_block+0x45c>
  8043de:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043e1:	8b 40 06             	mov    0x6(%eax),%eax
  8043e4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8043e7:	8b 52 02             	mov    0x2(%edx),%edx
  8043ea:	89 50 02             	mov    %edx,0x2(%eax)
  8043ed:	eb 14                	jmp    804403 <alloc_block+0x470>
  8043ef:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043f2:	8b 40 02             	mov    0x2(%eax),%eax
  8043f5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8043f8:	c1 e2 04             	shl    $0x4,%edx
  8043fb:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804401:	89 02                	mov    %eax,(%edx)
  804403:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804406:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80440d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804410:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804417:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80441a:	c1 e0 04             	shl    $0x4,%eax
  80441d:	05 6c 72 94 00       	add    $0x94726c,%eax
  804422:	8b 00                	mov    (%eax),%eax
  804424:	8d 50 ff             	lea    -0x1(%eax),%edx
  804427:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80442a:	c1 e0 04             	shl    $0x4,%eax
  80442d:	05 6c 72 94 00       	add    $0x94726c,%eax
  804432:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804434:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804437:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80443b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80443e:	83 c0 0a             	add    $0xa,%eax
  804441:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804444:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804447:	c9                   	leave  
  804448:	c3                   	ret    

00804449 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804449:	55                   	push   %ebp
  80444a:	89 e5                	mov    %esp,%ebp
  80444c:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80444f:	8b 45 08             	mov    0x8(%ebp),%eax
  804452:	83 e8 0a             	sub    $0xa,%eax
  804455:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804458:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80445b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80445e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804461:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804465:	e9 1a 01 00 00       	jmp    804584 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80446a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80446d:	83 c0 0a             	add    $0xa,%eax
  804470:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804473:	ff 75 ec             	pushl  -0x14(%ebp)
  804476:	e8 e8 fa ff ff       	call   803f63 <get_block_size>
  80447b:	83 c4 04             	add    $0x4,%esp
  80447e:	33 45 f4             	xor    -0xc(%ebp),%eax
  804481:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804484:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804487:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80448a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80448d:	8a 40 01             	mov    0x1(%eax),%al
  804490:	3c 01                	cmp    $0x1,%al
  804492:	0f 85 f9 00 00 00    	jne    804591 <free_block+0x148>
  804498:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80449b:	8a 10                	mov    (%eax),%dl
  80449d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044a0:	8a 00                	mov    (%eax),%al
  8044a2:	38 c2                	cmp    %al,%dl
  8044a4:	0f 85 e7 00 00 00    	jne    804591 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8044aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044ad:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8044b0:	73 06                	jae    8044b8 <free_block+0x6f>
  8044b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8044b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8044b8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8044bc:	75 17                	jne    8044d5 <free_block+0x8c>
  8044be:	83 ec 04             	sub    $0x4,%esp
  8044c1:	68 93 60 80 00       	push   $0x806093
  8044c6:	68 83 00 00 00       	push   $0x83
  8044cb:	68 7b 60 80 00       	push   $0x80607b
  8044d0:	e8 54 da ff ff       	call   801f29 <_panic>
  8044d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044d8:	8b 40 02             	mov    0x2(%eax),%eax
  8044db:	85 c0                	test   %eax,%eax
  8044dd:	74 11                	je     8044f0 <free_block+0xa7>
  8044df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044e2:	8b 40 02             	mov    0x2(%eax),%eax
  8044e5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8044e8:	8b 52 06             	mov    0x6(%edx),%edx
  8044eb:	89 50 06             	mov    %edx,0x6(%eax)
  8044ee:	eb 19                	jmp    804509 <free_block+0xc0>
  8044f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044f3:	8a 00                	mov    (%eax),%al
  8044f5:	0f b6 d0             	movzbl %al,%edx
  8044f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044fb:	8b 40 06             	mov    0x6(%eax),%eax
  8044fe:	c1 e2 04             	shl    $0x4,%edx
  804501:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804507:	89 02                	mov    %eax,(%edx)
  804509:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80450c:	8b 40 06             	mov    0x6(%eax),%eax
  80450f:	85 c0                	test   %eax,%eax
  804511:	74 11                	je     804524 <free_block+0xdb>
  804513:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804516:	8b 40 06             	mov    0x6(%eax),%eax
  804519:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80451c:	8b 52 02             	mov    0x2(%edx),%edx
  80451f:	89 50 02             	mov    %edx,0x2(%eax)
  804522:	eb 19                	jmp    80453d <free_block+0xf4>
  804524:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804527:	8a 00                	mov    (%eax),%al
  804529:	0f b6 d0             	movzbl %al,%edx
  80452c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80452f:	8b 40 02             	mov    0x2(%eax),%eax
  804532:	c1 e2 04             	shl    $0x4,%edx
  804535:	81 c2 60 72 94 00    	add    $0x947260,%edx
  80453b:	89 02                	mov    %eax,(%edx)
  80453d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804540:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804547:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80454a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804551:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804554:	8a 00                	mov    (%eax),%al
  804556:	0f b6 c0             	movzbl %al,%eax
  804559:	89 c2                	mov    %eax,%edx
  80455b:	c1 e2 04             	shl    $0x4,%edx
  80455e:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804564:	8b 12                	mov    (%edx),%edx
  804566:	4a                   	dec    %edx
  804567:	c1 e0 04             	shl    $0x4,%eax
  80456a:	05 6c 72 94 00       	add    $0x94726c,%eax
  80456f:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804571:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804574:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804577:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80457a:	8a 00                	mov    (%eax),%al
  80457c:	8d 50 01             	lea    0x1(%eax),%edx
  80457f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804582:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804584:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804587:	8a 00                	mov    (%eax),%al
  804589:	3c 0b                	cmp    $0xb,%al
  80458b:	0f 86 d9 fe ff ff    	jbe    80446a <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804591:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804594:	8a 00                	mov    (%eax),%al
  804596:	3c 0b                	cmp    $0xb,%al
  804598:	76 1c                	jbe    8045b6 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80459a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80459d:	83 c0 0a             	add    $0xa,%eax
  8045a0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8045a3:	83 ec 0c             	sub    $0xc,%esp
  8045a6:	ff 75 e0             	pushl  -0x20(%ebp)
  8045a9:	e8 08 ed ff ff       	call   8032b6 <delete_buddy_space>
  8045ae:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8045b1:	e9 af 00 00 00       	jmp    804665 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8045b6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8045ba:	75 17                	jne    8045d3 <free_block+0x18a>
  8045bc:	83 ec 04             	sub    $0x4,%esp
  8045bf:	68 58 60 80 00       	push   $0x806058
  8045c4:	68 8d 00 00 00       	push   $0x8d
  8045c9:	68 7b 60 80 00       	push   $0x80607b
  8045ce:	e8 56 d9 ff ff       	call   801f29 <_panic>
  8045d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045d6:	8a 00                	mov    (%eax),%al
  8045d8:	0f b6 c0             	movzbl %al,%eax
  8045db:	c1 e0 04             	shl    $0x4,%eax
  8045de:	05 60 72 94 00       	add    $0x947260,%eax
  8045e3:	8b 10                	mov    (%eax),%edx
  8045e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045e8:	89 50 02             	mov    %edx,0x2(%eax)
  8045eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045ee:	8b 40 02             	mov    0x2(%eax),%eax
  8045f1:	85 c0                	test   %eax,%eax
  8045f3:	74 1a                	je     80460f <free_block+0x1c6>
  8045f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045f8:	8a 00                	mov    (%eax),%al
  8045fa:	0f b6 c0             	movzbl %al,%eax
  8045fd:	c1 e0 04             	shl    $0x4,%eax
  804600:	05 60 72 94 00       	add    $0x947260,%eax
  804605:	8b 00                	mov    (%eax),%eax
  804607:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80460a:	89 50 06             	mov    %edx,0x6(%eax)
  80460d:	eb 16                	jmp    804625 <free_block+0x1dc>
  80460f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804612:	8a 00                	mov    (%eax),%al
  804614:	0f b6 c0             	movzbl %al,%eax
  804617:	c1 e0 04             	shl    $0x4,%eax
  80461a:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804620:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804623:	89 02                	mov    %eax,(%edx)
  804625:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804628:	8a 00                	mov    (%eax),%al
  80462a:	0f b6 c0             	movzbl %al,%eax
  80462d:	c1 e0 04             	shl    $0x4,%eax
  804630:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804636:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804639:	89 02                	mov    %eax,(%edx)
  80463b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80463e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804645:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804648:	8a 00                	mov    (%eax),%al
  80464a:	0f b6 c0             	movzbl %al,%eax
  80464d:	89 c2                	mov    %eax,%edx
  80464f:	c1 e2 04             	shl    $0x4,%edx
  804652:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804658:	8b 12                	mov    (%edx),%edx
  80465a:	42                   	inc    %edx
  80465b:	c1 e0 04             	shl    $0x4,%eax
  80465e:	05 6c 72 94 00       	add    $0x94726c,%eax
  804663:	89 10                	mov    %edx,(%eax)
}
  804665:	90                   	nop
  804666:	c9                   	leave  
  804667:	c3                   	ret    

00804668 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804668:	55                   	push   %ebp
  804669:	89 e5                	mov    %esp,%ebp
  80466b:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80466e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804672:	75 13                	jne    804687 <realloc_block+0x1f>
  804674:	83 ec 0c             	sub    $0xc,%esp
  804677:	ff 75 0c             	pushl  0xc(%ebp)
  80467a:	e8 14 f9 ff ff       	call   803f93 <alloc_block>
  80467f:	83 c4 10             	add    $0x10,%esp
  804682:	e9 a7 03 00 00       	jmp    804a2e <realloc_block+0x3c6>
	if(newSize==0){
  804687:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80468b:	75 18                	jne    8046a5 <realloc_block+0x3d>
		free_block(va);
  80468d:	83 ec 0c             	sub    $0xc,%esp
  804690:	ff 75 08             	pushl  0x8(%ebp)
  804693:	e8 b1 fd ff ff       	call   804449 <free_block>
  804698:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80469b:	b8 00 00 00 00       	mov    $0x0,%eax
  8046a0:	e9 89 03 00 00       	jmp    804a2e <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8046a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8046a8:	83 e8 0a             	sub    $0xa,%eax
  8046ab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8046ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8046b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8046b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8046b7:	83 c0 0a             	add    $0xa,%eax
  8046ba:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8046bd:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8046c4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8046cb:	eb 1e                	jmp    8046eb <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8046cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046d0:	ba 01 00 00 00       	mov    $0x1,%edx
  8046d5:	88 c1                	mov    %al,%cl
  8046d7:	d3 e2                	shl    %cl,%edx
  8046d9:	89 d0                	mov    %edx,%eax
  8046db:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8046de:	72 08                	jb     8046e8 <realloc_block+0x80>
			needed_level=i;
  8046e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8046e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8046e6:	eb 09                	jmp    8046f1 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8046e8:	ff 45 f0             	incl   -0x10(%ebp)
  8046eb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8046ef:	7e dc                	jle    8046cd <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8046f1:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8046f5:	75 0a                	jne    804701 <realloc_block+0x99>
  8046f7:	b8 00 00 00 00       	mov    $0x0,%eax
  8046fc:	e9 2d 03 00 00       	jmp    804a2e <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  804701:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804704:	8a 00                	mov    (%eax),%al
  804706:	0f b6 c0             	movzbl %al,%eax
  804709:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80470c:	0f 8c 0b 01 00 00    	jl     80481d <realloc_block+0x1b5>
		while(cur->level>needed_level){
  804712:	e9 ed 00 00 00       	jmp    804804 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  804717:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80471a:	8a 00                	mov    (%eax),%al
  80471c:	0f b6 c0             	movzbl %al,%eax
  80471f:	48                   	dec    %eax
  804720:	ba 01 00 00 00       	mov    $0x1,%edx
  804725:	88 c1                	mov    %al,%cl
  804727:	d3 e2                	shl    %cl,%edx
  804729:	89 d0                	mov    %edx,%eax
  80472b:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80472e:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  804731:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804734:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  804737:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80473a:	8a 00                	mov    (%eax),%al
  80473c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80473f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804742:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  804744:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804747:	8a 10                	mov    (%eax),%dl
  804749:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80474c:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80474e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804751:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  804755:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804759:	75 17                	jne    804772 <realloc_block+0x10a>
  80475b:	83 ec 04             	sub    $0x4,%esp
  80475e:	68 58 60 80 00       	push   $0x806058
  804763:	68 b4 00 00 00       	push   $0xb4
  804768:	68 7b 60 80 00       	push   $0x80607b
  80476d:	e8 b7 d7 ff ff       	call   801f29 <_panic>
  804772:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804775:	8a 00                	mov    (%eax),%al
  804777:	0f b6 c0             	movzbl %al,%eax
  80477a:	c1 e0 04             	shl    $0x4,%eax
  80477d:	05 60 72 94 00       	add    $0x947260,%eax
  804782:	8b 10                	mov    (%eax),%edx
  804784:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804787:	89 50 02             	mov    %edx,0x2(%eax)
  80478a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80478d:	8b 40 02             	mov    0x2(%eax),%eax
  804790:	85 c0                	test   %eax,%eax
  804792:	74 1a                	je     8047ae <realloc_block+0x146>
  804794:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804797:	8a 00                	mov    (%eax),%al
  804799:	0f b6 c0             	movzbl %al,%eax
  80479c:	c1 e0 04             	shl    $0x4,%eax
  80479f:	05 60 72 94 00       	add    $0x947260,%eax
  8047a4:	8b 00                	mov    (%eax),%eax
  8047a6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8047a9:	89 50 06             	mov    %edx,0x6(%eax)
  8047ac:	eb 16                	jmp    8047c4 <realloc_block+0x15c>
  8047ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047b1:	8a 00                	mov    (%eax),%al
  8047b3:	0f b6 c0             	movzbl %al,%eax
  8047b6:	c1 e0 04             	shl    $0x4,%eax
  8047b9:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  8047bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047c2:	89 02                	mov    %eax,(%edx)
  8047c4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047c7:	8a 00                	mov    (%eax),%al
  8047c9:	0f b6 c0             	movzbl %al,%eax
  8047cc:	c1 e0 04             	shl    $0x4,%eax
  8047cf:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  8047d5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047d8:	89 02                	mov    %eax,(%edx)
  8047da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047dd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8047e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8047e7:	8a 00                	mov    (%eax),%al
  8047e9:	0f b6 c0             	movzbl %al,%eax
  8047ec:	89 c2                	mov    %eax,%edx
  8047ee:	c1 e2 04             	shl    $0x4,%edx
  8047f1:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  8047f7:	8b 12                	mov    (%edx),%edx
  8047f9:	42                   	inc    %edx
  8047fa:	c1 e0 04             	shl    $0x4,%eax
  8047fd:	05 6c 72 94 00       	add    $0x94726c,%eax
  804802:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  804804:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804807:	8a 00                	mov    (%eax),%al
  804809:	0f b6 c0             	movzbl %al,%eax
  80480c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80480f:	0f 8f 02 ff ff ff    	jg     804717 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  804815:	8b 45 08             	mov    0x8(%ebp),%eax
  804818:	e9 11 02 00 00       	jmp    804a2e <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80481d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804820:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  804823:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804826:	8a 00                	mov    (%eax),%al
  804828:	0f b6 c0             	movzbl %al,%eax
  80482b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80482e:	eb 42                	jmp    804872 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  804830:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804833:	ba 01 00 00 00       	mov    $0x1,%edx
  804838:	88 c1                	mov    %al,%cl
  80483a:	d3 e2                	shl    %cl,%edx
  80483c:	89 d0                	mov    %edx,%eax
  80483e:	33 45 ec             	xor    -0x14(%ebp),%eax
  804841:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  804844:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804847:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80484a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80484d:	8a 40 01             	mov    0x1(%eax),%al
  804850:	3c 01                	cmp    $0x1,%al
  804852:	75 26                	jne    80487a <realloc_block+0x212>
  804854:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804857:	8a 00                	mov    (%eax),%al
  804859:	0f b6 c0             	movzbl %al,%eax
  80485c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80485f:	75 19                	jne    80487a <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  804861:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804864:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804867:	73 06                	jae    80486f <realloc_block+0x207>
  804869:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80486c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80486f:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  804872:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804875:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804878:	7c b6                	jl     804830 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  80487a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80487d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804880:	0f 85 56 01 00 00    	jne    8049dc <realloc_block+0x374>
		check_address=address;
  804886:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804889:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80488c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80488f:	8a 00                	mov    (%eax),%al
  804891:	0f b6 c0             	movzbl %al,%eax
  804894:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  804897:	e9 e4 00 00 00       	jmp    804980 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80489c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80489f:	ba 01 00 00 00       	mov    $0x1,%edx
  8048a4:	88 c1                	mov    %al,%cl
  8048a6:	d3 e2                	shl    %cl,%edx
  8048a8:	89 d0                	mov    %edx,%eax
  8048aa:	33 45 ec             	xor    -0x14(%ebp),%eax
  8048ad:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8048b0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8048b3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8048b6:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8048ba:	75 17                	jne    8048d3 <realloc_block+0x26b>
  8048bc:	83 ec 04             	sub    $0x4,%esp
  8048bf:	68 93 60 80 00       	push   $0x806093
  8048c4:	68 ca 00 00 00       	push   $0xca
  8048c9:	68 7b 60 80 00       	push   $0x80607b
  8048ce:	e8 56 d6 ff ff       	call   801f29 <_panic>
  8048d3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048d6:	8b 40 02             	mov    0x2(%eax),%eax
  8048d9:	85 c0                	test   %eax,%eax
  8048db:	74 11                	je     8048ee <realloc_block+0x286>
  8048dd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048e0:	8b 40 02             	mov    0x2(%eax),%eax
  8048e3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8048e6:	8b 52 06             	mov    0x6(%edx),%edx
  8048e9:	89 50 06             	mov    %edx,0x6(%eax)
  8048ec:	eb 19                	jmp    804907 <realloc_block+0x29f>
  8048ee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048f1:	8a 00                	mov    (%eax),%al
  8048f3:	0f b6 d0             	movzbl %al,%edx
  8048f6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8048f9:	8b 40 06             	mov    0x6(%eax),%eax
  8048fc:	c1 e2 04             	shl    $0x4,%edx
  8048ff:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804905:	89 02                	mov    %eax,(%edx)
  804907:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80490a:	8b 40 06             	mov    0x6(%eax),%eax
  80490d:	85 c0                	test   %eax,%eax
  80490f:	74 11                	je     804922 <realloc_block+0x2ba>
  804911:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804914:	8b 40 06             	mov    0x6(%eax),%eax
  804917:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80491a:	8b 52 02             	mov    0x2(%edx),%edx
  80491d:	89 50 02             	mov    %edx,0x2(%eax)
  804920:	eb 19                	jmp    80493b <realloc_block+0x2d3>
  804922:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804925:	8a 00                	mov    (%eax),%al
  804927:	0f b6 d0             	movzbl %al,%edx
  80492a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80492d:	8b 40 02             	mov    0x2(%eax),%eax
  804930:	c1 e2 04             	shl    $0x4,%edx
  804933:	81 c2 60 72 94 00    	add    $0x947260,%edx
  804939:	89 02                	mov    %eax,(%edx)
  80493b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80493e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804945:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804948:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80494f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804952:	8a 00                	mov    (%eax),%al
  804954:	0f b6 c0             	movzbl %al,%eax
  804957:	89 c2                	mov    %eax,%edx
  804959:	c1 e2 04             	shl    $0x4,%edx
  80495c:	81 c2 6c 72 94 00    	add    $0x94726c,%edx
  804962:	8b 12                	mov    (%edx),%edx
  804964:	4a                   	dec    %edx
  804965:	c1 e0 04             	shl    $0x4,%eax
  804968:	05 6c 72 94 00       	add    $0x94726c,%eax
  80496d:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80496f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804972:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804975:	73 06                	jae    80497d <realloc_block+0x315>
  804977:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80497a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80497d:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  804980:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804983:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804986:	0f 8c 10 ff ff ff    	jl     80489c <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80498c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80498f:	83 c0 0a             	add    $0xa,%eax
  804992:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  804995:	8b 45 08             	mov    0x8(%ebp),%eax
  804998:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80499b:	74 23                	je     8049c0 <realloc_block+0x358>
  80499d:	83 ec 0c             	sub    $0xc,%esp
  8049a0:	ff 75 08             	pushl  0x8(%ebp)
  8049a3:	e8 bb f5 ff ff       	call   803f63 <get_block_size>
  8049a8:	83 c4 10             	add    $0x10,%esp
  8049ab:	83 e8 0a             	sub    $0xa,%eax
  8049ae:	83 ec 04             	sub    $0x4,%esp
  8049b1:	50                   	push   %eax
  8049b2:	ff 75 08             	pushl  0x8(%ebp)
  8049b5:	ff 75 c0             	pushl  -0x40(%ebp)
  8049b8:	e8 1c e2 ff ff       	call   802bd9 <memmove>
  8049bd:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8049c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8049c3:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8049c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8049c9:	88 c2                	mov    %al,%dl
  8049cb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8049ce:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8049d0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8049d3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8049d7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8049da:	eb 52                	jmp    804a2e <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8049dc:	83 ec 0c             	sub    $0xc,%esp
  8049df:	ff 75 0c             	pushl  0xc(%ebp)
  8049e2:	e8 ac f5 ff ff       	call   803f93 <alloc_block>
  8049e7:	83 c4 10             	add    $0x10,%esp
  8049ea:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8049ed:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8049f1:	74 36                	je     804a29 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8049f3:	83 ec 0c             	sub    $0xc,%esp
  8049f6:	ff 75 08             	pushl  0x8(%ebp)
  8049f9:	e8 65 f5 ff ff       	call   803f63 <get_block_size>
  8049fe:	83 c4 10             	add    $0x10,%esp
  804a01:	83 e8 0a             	sub    $0xa,%eax
  804a04:	83 ec 04             	sub    $0x4,%esp
  804a07:	50                   	push   %eax
  804a08:	ff 75 08             	pushl  0x8(%ebp)
  804a0b:	ff 75 b8             	pushl  -0x48(%ebp)
  804a0e:	e8 4e e1 ff ff       	call   802b61 <memcpy>
  804a13:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  804a16:	83 ec 0c             	sub    $0xc,%esp
  804a19:	ff 75 08             	pushl  0x8(%ebp)
  804a1c:	e8 28 fa ff ff       	call   804449 <free_block>
  804a21:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  804a24:	8b 45 b8             	mov    -0x48(%ebp),%eax
  804a27:	eb 05                	jmp    804a2e <realloc_block+0x3c6>
	}
	return NULL;
  804a29:	b8 00 00 00 00       	mov    $0x0,%eax

}
  804a2e:	c9                   	leave  
  804a2f:	c3                   	ret    

00804a30 <__udivdi3>:
  804a30:	55                   	push   %ebp
  804a31:	57                   	push   %edi
  804a32:	56                   	push   %esi
  804a33:	53                   	push   %ebx
  804a34:	83 ec 1c             	sub    $0x1c,%esp
  804a37:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804a3b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804a3f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804a43:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804a47:	89 ca                	mov    %ecx,%edx
  804a49:	89 f8                	mov    %edi,%eax
  804a4b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804a4f:	85 f6                	test   %esi,%esi
  804a51:	75 2d                	jne    804a80 <__udivdi3+0x50>
  804a53:	39 cf                	cmp    %ecx,%edi
  804a55:	77 65                	ja     804abc <__udivdi3+0x8c>
  804a57:	89 fd                	mov    %edi,%ebp
  804a59:	85 ff                	test   %edi,%edi
  804a5b:	75 0b                	jne    804a68 <__udivdi3+0x38>
  804a5d:	b8 01 00 00 00       	mov    $0x1,%eax
  804a62:	31 d2                	xor    %edx,%edx
  804a64:	f7 f7                	div    %edi
  804a66:	89 c5                	mov    %eax,%ebp
  804a68:	31 d2                	xor    %edx,%edx
  804a6a:	89 c8                	mov    %ecx,%eax
  804a6c:	f7 f5                	div    %ebp
  804a6e:	89 c1                	mov    %eax,%ecx
  804a70:	89 d8                	mov    %ebx,%eax
  804a72:	f7 f5                	div    %ebp
  804a74:	89 cf                	mov    %ecx,%edi
  804a76:	89 fa                	mov    %edi,%edx
  804a78:	83 c4 1c             	add    $0x1c,%esp
  804a7b:	5b                   	pop    %ebx
  804a7c:	5e                   	pop    %esi
  804a7d:	5f                   	pop    %edi
  804a7e:	5d                   	pop    %ebp
  804a7f:	c3                   	ret    
  804a80:	39 ce                	cmp    %ecx,%esi
  804a82:	77 28                	ja     804aac <__udivdi3+0x7c>
  804a84:	0f bd fe             	bsr    %esi,%edi
  804a87:	83 f7 1f             	xor    $0x1f,%edi
  804a8a:	75 40                	jne    804acc <__udivdi3+0x9c>
  804a8c:	39 ce                	cmp    %ecx,%esi
  804a8e:	72 0a                	jb     804a9a <__udivdi3+0x6a>
  804a90:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804a94:	0f 87 9e 00 00 00    	ja     804b38 <__udivdi3+0x108>
  804a9a:	b8 01 00 00 00       	mov    $0x1,%eax
  804a9f:	89 fa                	mov    %edi,%edx
  804aa1:	83 c4 1c             	add    $0x1c,%esp
  804aa4:	5b                   	pop    %ebx
  804aa5:	5e                   	pop    %esi
  804aa6:	5f                   	pop    %edi
  804aa7:	5d                   	pop    %ebp
  804aa8:	c3                   	ret    
  804aa9:	8d 76 00             	lea    0x0(%esi),%esi
  804aac:	31 ff                	xor    %edi,%edi
  804aae:	31 c0                	xor    %eax,%eax
  804ab0:	89 fa                	mov    %edi,%edx
  804ab2:	83 c4 1c             	add    $0x1c,%esp
  804ab5:	5b                   	pop    %ebx
  804ab6:	5e                   	pop    %esi
  804ab7:	5f                   	pop    %edi
  804ab8:	5d                   	pop    %ebp
  804ab9:	c3                   	ret    
  804aba:	66 90                	xchg   %ax,%ax
  804abc:	89 d8                	mov    %ebx,%eax
  804abe:	f7 f7                	div    %edi
  804ac0:	31 ff                	xor    %edi,%edi
  804ac2:	89 fa                	mov    %edi,%edx
  804ac4:	83 c4 1c             	add    $0x1c,%esp
  804ac7:	5b                   	pop    %ebx
  804ac8:	5e                   	pop    %esi
  804ac9:	5f                   	pop    %edi
  804aca:	5d                   	pop    %ebp
  804acb:	c3                   	ret    
  804acc:	bd 20 00 00 00       	mov    $0x20,%ebp
  804ad1:	89 eb                	mov    %ebp,%ebx
  804ad3:	29 fb                	sub    %edi,%ebx
  804ad5:	89 f9                	mov    %edi,%ecx
  804ad7:	d3 e6                	shl    %cl,%esi
  804ad9:	89 c5                	mov    %eax,%ebp
  804adb:	88 d9                	mov    %bl,%cl
  804add:	d3 ed                	shr    %cl,%ebp
  804adf:	89 e9                	mov    %ebp,%ecx
  804ae1:	09 f1                	or     %esi,%ecx
  804ae3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804ae7:	89 f9                	mov    %edi,%ecx
  804ae9:	d3 e0                	shl    %cl,%eax
  804aeb:	89 c5                	mov    %eax,%ebp
  804aed:	89 d6                	mov    %edx,%esi
  804aef:	88 d9                	mov    %bl,%cl
  804af1:	d3 ee                	shr    %cl,%esi
  804af3:	89 f9                	mov    %edi,%ecx
  804af5:	d3 e2                	shl    %cl,%edx
  804af7:	8b 44 24 08          	mov    0x8(%esp),%eax
  804afb:	88 d9                	mov    %bl,%cl
  804afd:	d3 e8                	shr    %cl,%eax
  804aff:	09 c2                	or     %eax,%edx
  804b01:	89 d0                	mov    %edx,%eax
  804b03:	89 f2                	mov    %esi,%edx
  804b05:	f7 74 24 0c          	divl   0xc(%esp)
  804b09:	89 d6                	mov    %edx,%esi
  804b0b:	89 c3                	mov    %eax,%ebx
  804b0d:	f7 e5                	mul    %ebp
  804b0f:	39 d6                	cmp    %edx,%esi
  804b11:	72 19                	jb     804b2c <__udivdi3+0xfc>
  804b13:	74 0b                	je     804b20 <__udivdi3+0xf0>
  804b15:	89 d8                	mov    %ebx,%eax
  804b17:	31 ff                	xor    %edi,%edi
  804b19:	e9 58 ff ff ff       	jmp    804a76 <__udivdi3+0x46>
  804b1e:	66 90                	xchg   %ax,%ax
  804b20:	8b 54 24 08          	mov    0x8(%esp),%edx
  804b24:	89 f9                	mov    %edi,%ecx
  804b26:	d3 e2                	shl    %cl,%edx
  804b28:	39 c2                	cmp    %eax,%edx
  804b2a:	73 e9                	jae    804b15 <__udivdi3+0xe5>
  804b2c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804b2f:	31 ff                	xor    %edi,%edi
  804b31:	e9 40 ff ff ff       	jmp    804a76 <__udivdi3+0x46>
  804b36:	66 90                	xchg   %ax,%ax
  804b38:	31 c0                	xor    %eax,%eax
  804b3a:	e9 37 ff ff ff       	jmp    804a76 <__udivdi3+0x46>
  804b3f:	90                   	nop

00804b40 <__umoddi3>:
  804b40:	55                   	push   %ebp
  804b41:	57                   	push   %edi
  804b42:	56                   	push   %esi
  804b43:	53                   	push   %ebx
  804b44:	83 ec 1c             	sub    $0x1c,%esp
  804b47:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804b4b:	8b 74 24 34          	mov    0x34(%esp),%esi
  804b4f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804b53:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804b57:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804b5b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804b5f:	89 f3                	mov    %esi,%ebx
  804b61:	89 fa                	mov    %edi,%edx
  804b63:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804b67:	89 34 24             	mov    %esi,(%esp)
  804b6a:	85 c0                	test   %eax,%eax
  804b6c:	75 1a                	jne    804b88 <__umoddi3+0x48>
  804b6e:	39 f7                	cmp    %esi,%edi
  804b70:	0f 86 a2 00 00 00    	jbe    804c18 <__umoddi3+0xd8>
  804b76:	89 c8                	mov    %ecx,%eax
  804b78:	89 f2                	mov    %esi,%edx
  804b7a:	f7 f7                	div    %edi
  804b7c:	89 d0                	mov    %edx,%eax
  804b7e:	31 d2                	xor    %edx,%edx
  804b80:	83 c4 1c             	add    $0x1c,%esp
  804b83:	5b                   	pop    %ebx
  804b84:	5e                   	pop    %esi
  804b85:	5f                   	pop    %edi
  804b86:	5d                   	pop    %ebp
  804b87:	c3                   	ret    
  804b88:	39 f0                	cmp    %esi,%eax
  804b8a:	0f 87 ac 00 00 00    	ja     804c3c <__umoddi3+0xfc>
  804b90:	0f bd e8             	bsr    %eax,%ebp
  804b93:	83 f5 1f             	xor    $0x1f,%ebp
  804b96:	0f 84 ac 00 00 00    	je     804c48 <__umoddi3+0x108>
  804b9c:	bf 20 00 00 00       	mov    $0x20,%edi
  804ba1:	29 ef                	sub    %ebp,%edi
  804ba3:	89 fe                	mov    %edi,%esi
  804ba5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804ba9:	89 e9                	mov    %ebp,%ecx
  804bab:	d3 e0                	shl    %cl,%eax
  804bad:	89 d7                	mov    %edx,%edi
  804baf:	89 f1                	mov    %esi,%ecx
  804bb1:	d3 ef                	shr    %cl,%edi
  804bb3:	09 c7                	or     %eax,%edi
  804bb5:	89 e9                	mov    %ebp,%ecx
  804bb7:	d3 e2                	shl    %cl,%edx
  804bb9:	89 14 24             	mov    %edx,(%esp)
  804bbc:	89 d8                	mov    %ebx,%eax
  804bbe:	d3 e0                	shl    %cl,%eax
  804bc0:	89 c2                	mov    %eax,%edx
  804bc2:	8b 44 24 08          	mov    0x8(%esp),%eax
  804bc6:	d3 e0                	shl    %cl,%eax
  804bc8:	89 44 24 04          	mov    %eax,0x4(%esp)
  804bcc:	8b 44 24 08          	mov    0x8(%esp),%eax
  804bd0:	89 f1                	mov    %esi,%ecx
  804bd2:	d3 e8                	shr    %cl,%eax
  804bd4:	09 d0                	or     %edx,%eax
  804bd6:	d3 eb                	shr    %cl,%ebx
  804bd8:	89 da                	mov    %ebx,%edx
  804bda:	f7 f7                	div    %edi
  804bdc:	89 d3                	mov    %edx,%ebx
  804bde:	f7 24 24             	mull   (%esp)
  804be1:	89 c6                	mov    %eax,%esi
  804be3:	89 d1                	mov    %edx,%ecx
  804be5:	39 d3                	cmp    %edx,%ebx
  804be7:	0f 82 87 00 00 00    	jb     804c74 <__umoddi3+0x134>
  804bed:	0f 84 91 00 00 00    	je     804c84 <__umoddi3+0x144>
  804bf3:	8b 54 24 04          	mov    0x4(%esp),%edx
  804bf7:	29 f2                	sub    %esi,%edx
  804bf9:	19 cb                	sbb    %ecx,%ebx
  804bfb:	89 d8                	mov    %ebx,%eax
  804bfd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804c01:	d3 e0                	shl    %cl,%eax
  804c03:	89 e9                	mov    %ebp,%ecx
  804c05:	d3 ea                	shr    %cl,%edx
  804c07:	09 d0                	or     %edx,%eax
  804c09:	89 e9                	mov    %ebp,%ecx
  804c0b:	d3 eb                	shr    %cl,%ebx
  804c0d:	89 da                	mov    %ebx,%edx
  804c0f:	83 c4 1c             	add    $0x1c,%esp
  804c12:	5b                   	pop    %ebx
  804c13:	5e                   	pop    %esi
  804c14:	5f                   	pop    %edi
  804c15:	5d                   	pop    %ebp
  804c16:	c3                   	ret    
  804c17:	90                   	nop
  804c18:	89 fd                	mov    %edi,%ebp
  804c1a:	85 ff                	test   %edi,%edi
  804c1c:	75 0b                	jne    804c29 <__umoddi3+0xe9>
  804c1e:	b8 01 00 00 00       	mov    $0x1,%eax
  804c23:	31 d2                	xor    %edx,%edx
  804c25:	f7 f7                	div    %edi
  804c27:	89 c5                	mov    %eax,%ebp
  804c29:	89 f0                	mov    %esi,%eax
  804c2b:	31 d2                	xor    %edx,%edx
  804c2d:	f7 f5                	div    %ebp
  804c2f:	89 c8                	mov    %ecx,%eax
  804c31:	f7 f5                	div    %ebp
  804c33:	89 d0                	mov    %edx,%eax
  804c35:	e9 44 ff ff ff       	jmp    804b7e <__umoddi3+0x3e>
  804c3a:	66 90                	xchg   %ax,%ax
  804c3c:	89 c8                	mov    %ecx,%eax
  804c3e:	89 f2                	mov    %esi,%edx
  804c40:	83 c4 1c             	add    $0x1c,%esp
  804c43:	5b                   	pop    %ebx
  804c44:	5e                   	pop    %esi
  804c45:	5f                   	pop    %edi
  804c46:	5d                   	pop    %ebp
  804c47:	c3                   	ret    
  804c48:	3b 04 24             	cmp    (%esp),%eax
  804c4b:	72 06                	jb     804c53 <__umoddi3+0x113>
  804c4d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804c51:	77 0f                	ja     804c62 <__umoddi3+0x122>
  804c53:	89 f2                	mov    %esi,%edx
  804c55:	29 f9                	sub    %edi,%ecx
  804c57:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804c5b:	89 14 24             	mov    %edx,(%esp)
  804c5e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804c62:	8b 44 24 04          	mov    0x4(%esp),%eax
  804c66:	8b 14 24             	mov    (%esp),%edx
  804c69:	83 c4 1c             	add    $0x1c,%esp
  804c6c:	5b                   	pop    %ebx
  804c6d:	5e                   	pop    %esi
  804c6e:	5f                   	pop    %edi
  804c6f:	5d                   	pop    %ebp
  804c70:	c3                   	ret    
  804c71:	8d 76 00             	lea    0x0(%esi),%esi
  804c74:	2b 04 24             	sub    (%esp),%eax
  804c77:	19 fa                	sbb    %edi,%edx
  804c79:	89 d1                	mov    %edx,%ecx
  804c7b:	89 c6                	mov    %eax,%esi
  804c7d:	e9 71 ff ff ff       	jmp    804bf3 <__umoddi3+0xb3>
  804c82:	66 90                	xchg   %ax,%ax
  804c84:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804c88:	72 ea                	jb     804c74 <__umoddi3+0x134>
  804c8a:	89 d9                	mov    %ebx,%ecx
  804c8c:	e9 62 ff ff ff       	jmp    804bf3 <__umoddi3+0xb3>
