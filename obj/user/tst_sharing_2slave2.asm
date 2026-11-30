
obj/user/tst_sharing_2slave2:     file format elf32-i386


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
  800031:	e8 d4 19 00 00       	call   801a0a <libmain>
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
  800067:	e8 a9 36 00 00       	call   803715 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 ec 36 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  800074:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char *byteArr;

	//Allocate the required size
	requestedSizes[index] = size ;
  800077:	8b 45 08             	mov    0x8(%ebp),%eax
  80007a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80007d:	89 14 85 60 61 80 00 	mov    %edx,0x806160(,%eax,4)
	uint32 expectedNumOfFrames = ROUNDUP(requestedSizes[index], PAGE_SIZE) / PAGE_SIZE ;
  800084:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80008b:	8b 45 08             	mov    0x8(%ebp),%eax
  80008e:	8b 14 85 60 61 80 00 	mov    0x806160(,%eax,4),%edx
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
  8000b7:	8b 04 85 60 61 80 00 	mov    0x806160(,%eax,4),%eax
  8000be:	83 ec 0c             	sub    $0xc,%esp
  8000c1:	50                   	push   %eax
  8000c2:	e8 63 2f 00 00       	call   80302a <malloc>
  8000c7:	83 c4 10             	add    $0x10,%esp
  8000ca:	89 c2                	mov    %eax,%edx
  8000cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cf:	89 14 85 20 60 80 00 	mov    %edx,0x806020(,%eax,4)
	}

	//Check allocation in RAM & Page File
	expectedNumOfFrames = expectedNumOfTables ;
  8000d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8000d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 actualNumOfFrames = freeFrames - sys_calculate_free_frames();
  8000dc:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8000df:	e8 31 36 00 00       	call   803715 <sys_calculate_free_frames>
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
  800125:	68 80 45 80 00       	push   $0x804580
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 34 1e 00 00       	call   801f65 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 27 36 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 fc 45 80 00       	push   $0x8045fc
  800150:	6a 0c                	push   $0xc
  800152:	e8 0e 1e 00 00       	call   801f65 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp

	lastIndices[index] = (size)/sizeof(char) - 1;
  80015a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015d:	48                   	dec    %eax
  80015e:	89 c2                	mov    %eax,%edx
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	89 14 85 c0 60 80 00 	mov    %edx,0x8060c0(,%eax,4)
	if (writeData)
  80016a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80016e:	0f 84 25 01 00 00    	je     800299 <allocSpaceInPageAlloc+0x240>
	{
		//Write in first & last pages
		freeFrames = sys_calculate_free_frames() ;
  800174:	e8 9c 35 00 00       	call   803715 <sys_calculate_free_frames>
  800179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		byteArr = (char *) ptr_allocations[index];
  80017c:	8b 45 08             	mov    0x8(%ebp),%eax
  80017f:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800186:	89 45 d8             	mov    %eax,-0x28(%ebp)
		byteArr[0] = maxByte ;
  800189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018c:	c6 00 7f             	movb   $0x7f,(%eax)
		byteArr[lastIndices[index]] = maxByte ;
  80018f:	8b 45 08             	mov    0x8(%ebp),%eax
  800192:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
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
  8001b9:	e8 57 35 00 00       	call   803715 <sys_calculate_free_frames>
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
  8001f8:	68 74 46 80 00       	push   $0x804674
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 61 1d 00 00       	call   801f65 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 54 35 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 00 47 80 00       	push   $0x804700
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 34 1d 00 00       	call   801f65 <cprintf_colored>
  800231:	83 c4 10             	add    $0x10,%esp

		//Check WS
		uint32 expectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80023a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80023d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800242:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800245:	8b 45 08             	mov    0x8(%ebp),%eax
  800248:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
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
  800270:	e8 2b 38 00 00       	call   803aa0 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 78 47 80 00       	push   $0x804778
  80028f:	6a 0c                	push   $0xc
  800291:	e8 cf 1c 00 00       	call   801f65 <cprintf_colored>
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
  8002ae:	e8 62 34 00 00       	call   803715 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 a5 34 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 9f 2f 00 00       	call   803270 <free>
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
  8002eb:	8b 04 85 60 61 80 00 	mov    0x806160(,%eax,4),%eax
  8002f2:	3d 00 10 00 00       	cmp    $0x1000,%eax
  8002f7:	76 03                	jbe    8002fc <freeSpaceInPageAlloc+0x5b>
			expectedNumOfFrames++ ;
  8002f9:	ff 45 f0             	incl   -0x10(%ebp)
	}
	//Check allocation in RAM & Page File
	if ((usedDiskPages - sys_pf_calculate_allocated_pages()) != 0)
  8002fc:	e8 5f 34 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 b0 47 80 00       	push   $0x8047b0
  800318:	6a 0c                	push   $0xc
  80031a:	e8 46 1c 00 00       	call   801f65 <cprintf_colored>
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
  80032f:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800336:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80033c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80033f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800347:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80034a:	8b 45 08             	mov    0x8(%ebp),%eax
  80034d:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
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
  8003b4:	68 fc 47 80 00       	push   $0x8047fc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 a5 1b 00 00       	call   801f65 <cprintf_colored>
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
  8003d8:	e8 c3 36 00 00       	call   803aa0 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 38 48 80 00       	push   $0x804838
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 67 1b 00 00       	call   801f65 <cprintf_colored>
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
  800414:	68 70 48 80 00       	push   $0x804870
  800419:	6a 03                	push   $0x3
  80041b:	e8 45 1b 00 00       	call   801f65 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 fd 2b 00 00       	call   80302a <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 b8 62 ac 00 00 	movl   $0x1000,0xac62b8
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
  800479:	68 bc 48 80 00       	push   $0x8048bc
  80047e:	6a 03                	push   $0x3
  800480:	e8 e0 1a 00 00       	call   801f65 <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 d4 62 b4 00 00 	movl   $0x0,0xb462d4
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
  8004e4:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800516:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80052e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800535:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 ec 48 80 00       	push   $0x8048ec
  800547:	6a 0c                	push   $0xc
  800549:	e8 17 1a 00 00       	call   801f65 <cprintf_colored>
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
  800562:	c7 05 d4 62 b4 00 01 	movl   $0x1,0xb462d4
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
  8005be:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8005f0:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800608:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80060f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 ec 48 80 00       	push   $0x8048ec
  800621:	6a 0c                	push   $0xc
  800623:	e8 3d 19 00 00       	call   801f65 <cprintf_colored>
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
  80063c:	c7 05 d4 62 b4 00 02 	movl   $0x2,0xb462d4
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
  800698:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8006ca:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8006e2:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8006e9:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 ec 48 80 00       	push   $0x8048ec
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 63 18 00 00       	call   801f65 <cprintf_colored>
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
  800716:	c7 05 d4 62 b4 00 03 	movl   $0x3,0xb462d4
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
  800772:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8007a4:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8007bc:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8007c3:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 ec 48 80 00       	push   $0x8048ec
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 89 17 00 00       	call   801f65 <cprintf_colored>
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
  8007f0:	c7 05 d4 62 b4 00 04 	movl   $0x4,0xb462d4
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
  80084c:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80087e:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800896:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80089d:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 ec 48 80 00       	push   $0x8048ec
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 af 16 00 00       	call   801f65 <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 d4 62 b4 00 05 	movl   $0x5,0xb462d4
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
  800926:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800958:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800970:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800977:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 ec 48 80 00       	push   $0x8048ec
  800989:	6a 0c                	push   $0xc
  80098b:	e8 d5 15 00 00       	call   801f65 <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 d4 62 b4 00 06 	movl   $0x6,0xb462d4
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
  800a24:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800a56:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800a6e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800a75:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 ec 48 80 00       	push   $0x8048ec
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 d7 14 00 00       	call   801f65 <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 d4 62 b4 00 07 	movl   $0x7,0xb462d4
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
  800b22:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800b54:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800b6c:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800b73:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 ec 48 80 00       	push   $0x8048ec
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 d9 13 00 00       	call   801f65 <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 d4 62 b4 00 08 	movl   $0x8,0xb462d4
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
  800c20:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800c52:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800c6a:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800c71:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 ec 48 80 00       	push   $0x8048ec
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 db 12 00 00       	call   801f65 <cprintf_colored>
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
  800c9e:	c7 05 d4 62 b4 00 09 	movl   $0x9,0xb462d4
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
  800d1e:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800d50:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800d68:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800d6f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 ec 48 80 00       	push   $0x8048ec
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 dd 11 00 00       	call   801f65 <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 d4 62 b4 00 0a 	movl   $0xa,0xb462d4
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
  800e0b:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800e3d:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800e55:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800e5c:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 ec 48 80 00       	push   $0x8048ec
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 f0 10 00 00       	call   801f65 <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 d4 62 b4 00 0b 	movl   $0xb,0xb462d4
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
  800ef8:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800f2a:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800f42:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800f49:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 ec 48 80 00       	push   $0x8048ec
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 03 10 00 00       	call   801f65 <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 d4 62 b4 00 0c 	movl   $0xc,0xb462d4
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
  800fe5:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 b8 62 ac 00       	mov    %eax,0xac62b8
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801017:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80102f:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  801036:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 ec 48 80 00       	push   $0x8048ec
  801048:	6a 0c                	push   $0xc
  80104a:	e8 16 0f 00 00       	call   801f65 <cprintf_colored>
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
  801066:	68 3e 49 80 00       	push   $0x80493e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 f3 0e 00 00       	call   801f65 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 8a 26 00 00       	call   803715 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 ca 26 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 b8 62 ac 00       	mov    0xac62b8,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d d4 62 b4 00    	mov    0xb462d4,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 64 1f 00 00       	call   80302a <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 60 80 00 	mov    %eax,0x806020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8010d5:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 5c 49 80 00       	push   $0x80495c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 69 0e 00 00       	call   801f65 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 5c 26 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 98 49 80 00       	push   $0x804998
  801121:	6a 0c                	push   $0xc
  801123:	e8 3d 0e 00 00       	call   801f65 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 e5 25 00 00       	call   803715 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 08 4a 80 00       	push   $0x804a08
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 11 0e 00 00       	call   801f65 <cprintf_colored>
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
  80117e:	e8 a7 1e 00 00       	call   80302a <malloc>
  801183:	83 c4 10             	add    $0x10,%esp
  801186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		startBlockVAs[index] = va;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80118f:	89 14 85 00 62 80 00 	mov    %edx,0x806200(,%eax,4)
		levelOfEachAllocBlock[index] = level;
  801196:	8b 45 10             	mov    0x10(%ebp),%eax
  801199:	88 c2                	mov    %al,%dl
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	05 00 62 90 00       	add    $0x906200,%eax
  8011a3:	88 10                	mov    %dl,(%eax)
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011a5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8011ac:	eb 1a                	jmp    8011c8 <allocSpaceInBlockAlloc+0x5d>
	{
		startBlockVAs[index][i] = index;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8b 14 85 00 62 80 00 	mov    0x806200(,%eax,4),%edx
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
  8011d9:	8b 04 85 00 62 94 00 	mov    0x946200(,%eax,4),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	89 14 85 00 62 94 00 	mov    %edx,0x946200(,%eax,4)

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
  801225:	68 50 4a 80 00       	push   $0x804a50
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 34 0d 00 00       	call   801f65 <cprintf_colored>
  801231:	83 c4 20             	add    $0x20,%esp
	}

	//Check WS
	uint32 expectedVAs[1] = { ROUNDDOWN((uint32)(&(startBlockVAs[index][0])), PAGE_SIZE)} ;
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8b 04 85 00 62 80 00 	mov    0x806200(,%eax,4),%eax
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
  801256:	e8 45 28 00 00       	call   803aa0 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 b0 4a 80 00       	push   $0x804ab0
  801275:	6a 0c                	push   $0xc
  801277:	e8 e9 0c 00 00       	call   801f65 <cprintf_colored>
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
  801292:	68 00 62 94 00       	push   $0x946200
  801297:	e8 63 15 00 00       	call   8027ff <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 59 24 00 00       	call   803715 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 9c 24 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 f4 4a 80 00       	push   $0x804af4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 73 0c 00 00       	call   801f65 <cprintf_colored>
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
  801339:	68 2c 4b 80 00       	push   $0x804b2c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 4b 4b 80 00       	push   $0x804b4b
  801348:	e8 1d 09 00 00       	call   801c6a <_panic>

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
  801391:	68 68 4b 80 00       	push   $0x804b68
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 4b 4b 80 00       	push   $0x804b4b
  8013a0:	e8 c5 08 00 00       	call   801c6a <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 88 4b 80 00       	push   $0x804b88
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 b1 0b 00 00       	call   801f65 <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 3c 63 b4 00       	mov    0xb4633c,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 2c 63 b4 00       	mov    0xb4632c,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 e0 4b 80 00       	push   $0x804be0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 76 0b 00 00       	call   801f65 <cprintf_colored>
  8013ef:	83 c4 10             	add    $0x10,%esp
	}
	numOfAllocBlocksPerSize[4]++ ;
  8013f2:	a1 10 62 94 00       	mov    0x946210,%eax
  8013f7:	40                   	inc    %eax
  8013f8:	a3 10 62 94 00       	mov    %eax,0x946210
	numOfAllocBlocksPerSize[5]++ ;
  8013fd:	a1 14 62 94 00       	mov    0x946214,%eax
  801402:	40                   	inc    %eax
  801403:	a3 14 62 94 00       	mov    %eax,0x946214
	numOfAllocPages++;
  801408:	a1 30 62 94 00       	mov    0x946230,%eax
  80140d:	40                   	inc    %eax
  80140e:	a3 30 62 94 00       	mov    %eax,0x946230

	if (is_correct) eval += 10;
  801413:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801417:	74 04                	je     80141d <initial_block_allocations+0x199>
  801419:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	68 2c 4c 80 00       	push   $0x804c2c
  801425:	6a 03                	push   $0x3
  801427:	e8 39 0b 00 00       	call   801f65 <cprintf_colored>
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
  80149f:	68 6c 4c 80 00       	push   $0x804c6c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 ba 0a 00 00       	call   801f65 <cprintf_colored>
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
  8014e4:	a1 30 62 94 00       	mov    0x946230,%eax
  8014e9:	40                   	inc    %eax
  8014ea:	a3 30 62 94 00       	mov    %eax,0x946230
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
  801552:	a3 34 62 94 00       	mov    %eax,0x946234
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
  801557:	83 ec 08             	sub    $0x8,%esp
  80155a:	68 c4 4c 80 00       	push   $0x804cc4
  80155f:	6a 03                	push   $0x3
  801561:	e8 ff 09 00 00       	call   801f65 <cprintf_colored>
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
  801586:	05 00 62 90 00       	add    $0x906200,%eax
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
  8015ad:	8b 14 85 00 62 80 00 	mov    0x806200(,%eax,4),%edx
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
  8015fe:	68 eb 4c 80 00       	push   $0x804ceb
  801603:	6a 0c                	push   $0xc
  801605:	e8 5b 09 00 00       	call   801f65 <cprintf_colored>
  80160a:	83 c4 10             	add    $0x10,%esp
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
		is_correct = 1;
		for (int b = 0; b < numOfAllocBlocks; ++b)
  80160d:	ff 45 d8             	incl   -0x28(%ebp)
  801610:	a1 34 62 94 00       	mov    0x946234,%eax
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
  80162b:	68 00 4d 80 00       	push   $0x804d00
  801630:	6a 03                	push   $0x3
  801632:	e8 2e 09 00 00       	call   801f65 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 13 21 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 2c 4d 80 00       	push   $0x804d2c
  801667:	6a 0c                	push   $0xc
  801669:	e8 f7 08 00 00       	call   801f65 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 9c 20 00 00       	call   803715 <sys_calculate_free_frames>
  801679:	29 c3                	sub    %eax,%ebx
  80167b:	89 d8                	mov    %ebx,%eax
  80167d:	89 45 94             	mov    %eax,-0x6c(%ebp)
		int expected =(numOfAllocPages + expectedNumOfTables);
  801680:	a1 30 62 94 00       	mov    0x946230,%eax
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
  8016cd:	68 98 4d 80 00       	push   $0x804d98
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 8c 08 00 00       	call   801f65 <cprintf_colored>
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
  8016f3:	83 ec 30             	sub    $0x30,%esp
	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016f6:	a1 38 62 94 00       	mov    0x946238,%eax
  8016fb:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801701:	a1 38 62 94 00       	mov    0x946238,%eax
  801706:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170c:	39 c2                	cmp    %eax,%edx
  80170e:	72 14                	jb     801724 <_main+0x36>
			panic("InitialWSError1: Please increase the WS size");
  801710:	83 ec 04             	sub    $0x4,%esp
  801713:	68 f0 4d 80 00       	push   $0x804df0
  801718:	6a 0f                	push   $0xf
  80171a:	68 1d 4e 80 00       	push   $0x804e1d
  80171f:	e8 46 05 00 00       	call   801c6a <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801724:	c7 45 f0 00 00 00 80 	movl   $0x80000000,-0x10(%ebp)

	int extraPages = 2;
  80172b:	c7 45 f4 02 00 00 00 	movl   $0x2,-0xc(%ebp)
	int32 parentenvID = sys_getparentenvid();
  801732:	e8 bf 21 00 00       	call   8038f6 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int diff, expected;
	int freeFrames, usedDiskPages ;

	//GET: z then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 26 1f 00 00       	call   803665 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 d1 1f 00 00       	call   803715 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 14 20 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 38 4e 80 00       	push   $0x804e38
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 d5 1d 00 00       	call   803534 <sget>
  80175f:	83 c4 10             	add    $0x10,%esp
  801762:	89 45 e0             	mov    %eax,-0x20(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 0 * PAGE_SIZE);
  801765:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801768:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (z != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, z);
  80176b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80176e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801771:	74 1a                	je     80178d <_main+0x9f>
  801773:	83 ec 0c             	sub    $0xc,%esp
  801776:	ff 75 e0             	pushl  -0x20(%ebp)
  801779:	ff 75 dc             	pushl  -0x24(%ebp)
  80177c:	68 3c 4e 80 00       	push   $0x804e3c
  801781:	6a 26                	push   $0x26
  801783:	68 1d 4e 80 00       	push   $0x804e1d
  801788:	e8 dd 04 00 00       	call   801c6a <_panic>
		expected = 1 ; /* 1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 79 1f 00 00       	call   803715 <sys_calculate_free_frames>
  80179c:	29 c3                	sub    %eax,%ebx
  80179e:	89 d8                	mov    %ebx,%eax
  8017a0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: max of 1 page for Buddy (if any)*/))
  8017a3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8017a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a9:	01 d0                	add    %edx,%eax
  8017ab:	83 ec 04             	sub    $0x4,%esp
  8017ae:	50                   	push   %eax
  8017af:	ff 75 d8             	pushl  -0x28(%ebp)
  8017b2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8017b5:	e8 7e e8 ff ff       	call   800038 <inRange>
  8017ba:	83 c4 10             	add    $0x10,%esp
  8017bd:	85 c0                	test   %eax,%eax
  8017bf:	75 2b                	jne    8017ec <_main+0xfe>
			panic("Wrong allocation (current=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +2);
  8017c1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017c4:	8d 58 02             	lea    0x2(%eax),%ebx
  8017c7:	8b 75 e8             	mov    -0x18(%ebp),%esi
  8017ca:	e8 46 1f 00 00       	call   803715 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 b8 4e 80 00       	push   $0x804eb8
  8017e0:	6a 2a                	push   $0x2a
  8017e2:	68 1d 4e 80 00       	push   $0x804e1d
  8017e7:	e8 7e 04 00 00       	call   801c6a <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 6f 1f 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 56 4f 80 00       	push   $0x804f56
  8017fe:	6a 2b                	push   $0x2b
  801800:	68 1d 4e 80 00       	push   $0x804e1d
  801805:	e8 60 04 00 00       	call   801c6a <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80180a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80180d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801810:	01 d0                	add    %edx,%eax
  801812:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801815:	75 09                	jne    801820 <_main+0x132>
  801817:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80181e:	eb 15                	jmp    801835 <_main+0x147>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801820:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801823:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801826:	01 d0                	add    %edx,%eax
  801828:	48                   	dec    %eax
  801829:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80182c:	75 07                	jne    801835 <_main+0x147>
  80182e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}
	sys_unlock_cons();
  801835:	e8 45 1e 00 00       	call   80367f <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 26 1e 00 00       	call   803665 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 d1 1e 00 00       	call   803715 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 14 1f 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 73 4f 80 00       	push   $0x804f73
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 d5 1c 00 00       	call   803534 <sget>
  80185f:	83 c4 10             	add    $0x10,%esp
  801862:	89 45 d0             	mov    %eax,-0x30(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 1 * PAGE_SIZE);
  801865:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801868:	05 00 10 00 00       	add    $0x1000,%eax
  80186d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, x);
  801870:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801873:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801876:	74 1a                	je     801892 <_main+0x1a4>
  801878:	83 ec 0c             	sub    $0xc,%esp
  80187b:	ff 75 d0             	pushl  -0x30(%ebp)
  80187e:	ff 75 dc             	pushl  -0x24(%ebp)
  801881:	68 3c 4e 80 00       	push   $0x804e3c
  801886:	6a 37                	push   $0x37
  801888:	68 1d 4e 80 00       	push   $0x804e1d
  80188d:	e8 d8 03 00 00       	call   801c6a <_panic>
		expected = 0;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 74 1e 00 00       	call   803715 <sys_calculate_free_frames>
  8018a1:	29 c3                	sub    %eax,%ebx
  8018a3:	89 d8                	mov    %ebx,%eax
  8018a5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages))
  8018a8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ae:	01 d0                	add    %edx,%eax
  8018b0:	83 ec 04             	sub    $0x4,%esp
  8018b3:	50                   	push   %eax
  8018b4:	ff 75 d8             	pushl  -0x28(%ebp)
  8018b7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018ba:	e8 79 e7 ff ff       	call   800038 <inRange>
  8018bf:	83 c4 10             	add    $0x10,%esp
  8018c2:	85 c0                	test   %eax,%eax
  8018c4:	75 24                	jne    8018ea <_main+0x1fc>
			panic("Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);
  8018c6:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8018c9:	e8 47 1e 00 00       	call   803715 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 78 4f 80 00       	push   $0x804f78
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 1d 4e 80 00       	push   $0x804e1d
  8018e5:	e8 80 03 00 00       	call   801c6a <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 71 1e 00 00       	call   803760 <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 56 4f 80 00       	push   $0x804f56
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 1d 4e 80 00       	push   $0x804e1d
  801903:	e8 62 03 00 00       	call   801c6a <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801908:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80190b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80190e:	01 d0                	add    %edx,%eax
  801910:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801913:	75 09                	jne    80191e <_main+0x230>
  801915:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80191c:	eb 15                	jmp    801933 <_main+0x245>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  80191e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801921:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801924:	01 d0                	add    %edx,%eax
  801926:	48                   	dec    %eax
  801927:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80192a:	75 07                	jne    801933 <_main+0x245>
  80192c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}
	sys_unlock_cons();
  801933:	e8 47 1d 00 00       	call   80367f <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 0a             	cmp    $0xa,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 10 50 80 00       	push   $0x805010
  80194a:	6a 42                	push   $0x42
  80194c:	68 1d 4e 80 00       	push   $0x804e1d
  801951:	e8 14 03 00 00       	call   801c6a <_panic>

	//Edit the writable object
	*z = 50;
  801956:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801959:	c7 00 32 00 00 00    	movl   $0x32,(%eax)
	if (*z != 50) panic("Get(): Shared Variable is not created or got correctly") ;
  80195f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801962:	8b 00                	mov    (%eax),%eax
  801964:	83 f8 32             	cmp    $0x32,%eax
  801967:	74 14                	je     80197d <_main+0x28f>
  801969:	83 ec 04             	sub    $0x4,%esp
  80196c:	68 10 50 80 00       	push   $0x805010
  801971:	6a 46                	push   $0x46
  801973:	68 1d 4e 80 00       	push   $0x804e1d
  801978:	e8 ed 02 00 00       	call   801c6a <_panic>

	inctst();
  80197d:	e8 63 20 00 00       	call   8039e5 <inctst>

	//sync with master
	while (gettst() != 5) ;
  801982:	90                   	nop
  801983:	e8 77 20 00 00       	call   8039ff <gettst>
  801988:	83 f8 05             	cmp    $0x5,%eax
  80198b:	75 f6                	jne    801983 <_main+0x295>

	//Attempt to edit the ReadOnly object, it should panic
	sys_bypassPageFault(6);
  80198d:	83 ec 0c             	sub    $0xc,%esp
  801990:	6a 06                	push   $0x6
  801992:	e8 c8 1f 00 00       	call   80395f <sys_bypassPageFault>
  801997:	83 c4 10             	add    $0x10,%esp
	atomic_cprintf("Attempt to edit the ReadOnly object @ va = %x\n", x);
  80199a:	83 ec 08             	sub    $0x8,%esp
  80199d:	ff 75 d0             	pushl  -0x30(%ebp)
  8019a0:	68 48 50 80 00       	push   $0x805048
  8019a5:	e8 00 06 00 00       	call   801faa <atomic_cprintf>
  8019aa:	83 c4 10             	add    $0x10,%esp
	*x = 100;
  8019ad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b0:	c7 00 64 00 00 00    	movl   $0x64,(%eax)

	sys_bypassPageFault(0);
  8019b6:	83 ec 0c             	sub    $0xc,%esp
  8019b9:	6a 00                	push   $0x0
  8019bb:	e8 9f 1f 00 00       	call   80395f <sys_bypassPageFault>
  8019c0:	83 c4 10             	add    $0x10,%esp

	inctst();
  8019c3:	e8 1d 20 00 00       	call   8039e5 <inctst>
	if (*x == 100)
  8019c8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019cb:	8b 00                	mov    (%eax),%eax
  8019cd:	83 f8 64             	cmp    $0x64,%eax
  8019d0:	75 14                	jne    8019e6 <_main+0x2f8>
		panic("Test FAILED! it should not edit the variable x since it's a read-only!") ;
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	68 78 50 80 00       	push   $0x805078
  8019da:	6a 56                	push   $0x56
  8019dc:	68 1d 4e 80 00       	push   $0x804e1d
  8019e1:	e8 84 02 00 00       	call   801c6a <_panic>

	cprintf_colored(TEXT_green, "Slave2 completed.\n");
  8019e6:	83 ec 08             	sub    $0x8,%esp
  8019e9:	68 bf 50 80 00       	push   $0x8050bf
  8019ee:	6a 02                	push   $0x2
  8019f0:	e8 70 05 00 00       	call   801f65 <cprintf_colored>
  8019f5:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  8019f8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8019ff:	00 00 00 

	return;
  801a02:	90                   	nop
}
  801a03:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801a06:	5b                   	pop    %ebx
  801a07:	5e                   	pop    %esi
  801a08:	5d                   	pop    %ebp
  801a09:	c3                   	ret    

00801a0a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801a0a:	55                   	push   %ebp
  801a0b:	89 e5                	mov    %esp,%ebp
  801a0d:	57                   	push   %edi
  801a0e:	56                   	push   %esi
  801a0f:	53                   	push   %ebx
  801a10:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801a16:	e8 c2 1e 00 00       	call   8038dd <sys_getenvindex>
  801a1b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801a1e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a21:	89 d0                	mov    %edx,%eax
  801a23:	c1 e0 03             	shl    $0x3,%eax
  801a26:	01 d0                	add    %edx,%eax
  801a28:	c1 e0 07             	shl    $0x7,%eax
  801a2b:	29 d0                	sub    %edx,%eax
  801a2d:	c1 e0 02             	shl    $0x2,%eax
  801a30:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801a35:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801a3a:	a1 38 62 94 00       	mov    0x946238,%eax
  801a3f:	8a 40 10             	mov    0x10(%eax),%al
  801a42:	84 c0                	test   %al,%al
  801a44:	74 0d                	je     801a53 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801a46:	a1 38 62 94 00       	mov    0x946238,%eax
  801a4b:	83 c0 10             	add    $0x10,%eax
  801a4e:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801a53:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a57:	7e 0a                	jle    801a63 <libmain+0x59>
		binaryname = argv[0];
  801a59:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a5c:	8b 00                	mov    (%eax),%eax
  801a5e:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801a63:	83 ec 08             	sub    $0x8,%esp
  801a66:	ff 75 0c             	pushl  0xc(%ebp)
  801a69:	ff 75 08             	pushl  0x8(%ebp)
  801a6c:	e8 7d fc ff ff       	call   8016ee <_main>
  801a71:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801a74:	a1 00 60 80 00       	mov    0x806000,%eax
  801a79:	85 c0                	test   %eax,%eax
  801a7b:	0f 84 b7 01 00 00    	je     801c38 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801a81:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801a87:	bb 10 52 80 00       	mov    $0x805210,%ebx
  801a8c:	ba 0e 00 00 00       	mov    $0xe,%edx
  801a91:	89 c7                	mov    %eax,%edi
  801a93:	89 de                	mov    %ebx,%esi
  801a95:	89 d1                	mov    %edx,%ecx
  801a97:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801a99:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801a9f:	b9 56 00 00 00       	mov    $0x56,%ecx
  801aa4:	b0 00                	mov    $0x0,%al
  801aa6:	89 d7                	mov    %edx,%edi
  801aa8:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801aaa:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801ab1:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801ab4:	83 ec 08             	sub    $0x8,%esp
  801ab7:	50                   	push   %eax
  801ab8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801abe:	50                   	push   %eax
  801abf:	e8 19 20 00 00       	call   803add <sys_utilities>
  801ac4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801ac7:	e8 99 1b 00 00       	call   803665 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801acc:	83 ec 0c             	sub    $0xc,%esp
  801acf:	68 ec 50 80 00       	push   $0x8050ec
  801ad4:	e8 5f 04 00 00       	call   801f38 <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801adc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801adf:	85 c0                	test   %eax,%eax
  801ae1:	74 58                	je     801b3b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ae3:	e8 13 20 00 00       	call   803afb <sys_get_optimal_num_faults>
  801ae8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801aeb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801af1:	bb 74 52 80 00       	mov    $0x805274,%ebx
  801af6:	ba 11 00 00 00       	mov    $0x11,%edx
  801afb:	89 c7                	mov    %eax,%edi
  801afd:	89 de                	mov    %ebx,%esi
  801aff:	89 d1                	mov    %edx,%ecx
  801b01:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b03:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801b06:	b9 53 00 00 00       	mov    $0x53,%ecx
  801b0b:	b0 00                	mov    $0x0,%al
  801b0d:	89 d7                	mov    %edx,%edi
  801b0f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801b11:	83 ec 08             	sub    $0x8,%esp
  801b14:	ff 75 dc             	pushl  -0x24(%ebp)
  801b17:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b1d:	50                   	push   %eax
  801b1e:	e8 ba 1f 00 00       	call   803add <sys_utilities>
  801b23:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b26:	83 ec 08             	sub    $0x8,%esp
  801b29:	ff 75 dc             	pushl  -0x24(%ebp)
  801b2c:	68 14 51 80 00       	push   $0x805114
  801b31:	e8 02 04 00 00       	call   801f38 <cprintf>
  801b36:	83 c4 10             	add    $0x10,%esp
  801b39:	eb 59                	jmp    801b94 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801b3b:	a1 38 62 94 00       	mov    0x946238,%eax
  801b40:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801b46:	a1 38 62 94 00       	mov    0x946238,%eax
  801b4b:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801b51:	83 ec 04             	sub    $0x4,%esp
  801b54:	52                   	push   %edx
  801b55:	50                   	push   %eax
  801b56:	68 38 51 80 00       	push   $0x805138
  801b5b:	e8 d8 03 00 00       	call   801f38 <cprintf>
  801b60:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801b63:	a1 38 62 94 00       	mov    0x946238,%eax
  801b68:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801b6e:	a1 38 62 94 00       	mov    0x946238,%eax
  801b73:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801b79:	a1 38 62 94 00       	mov    0x946238,%eax
  801b7e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801b84:	51                   	push   %ecx
  801b85:	52                   	push   %edx
  801b86:	50                   	push   %eax
  801b87:	68 60 51 80 00       	push   $0x805160
  801b8c:	e8 a7 03 00 00       	call   801f38 <cprintf>
  801b91:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801b94:	a1 38 62 94 00       	mov    0x946238,%eax
  801b99:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801b9f:	83 ec 08             	sub    $0x8,%esp
  801ba2:	50                   	push   %eax
  801ba3:	68 b8 51 80 00       	push   $0x8051b8
  801ba8:	e8 8b 03 00 00       	call   801f38 <cprintf>
  801bad:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801bb0:	83 ec 0c             	sub    $0xc,%esp
  801bb3:	68 cc 51 80 00       	push   $0x8051cc
  801bb8:	e8 7b 03 00 00       	call   801f38 <cprintf>
  801bbd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801bc0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801bc7:	eb 28                	jmp    801bf1 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801bc9:	a1 38 62 94 00       	mov    0x946238,%eax
  801bce:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801bd1:	81 c2 74 04 00 00    	add    $0x474,%edx
  801bd7:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801bda:	83 ec 04             	sub    $0x4,%esp
  801bdd:	50                   	push   %eax
  801bde:	ff 75 e4             	pushl  -0x1c(%ebp)
  801be1:	68 e3 51 80 00       	push   $0x8051e3
  801be6:	e8 4d 03 00 00       	call   801f38 <cprintf>
  801beb:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801bee:	ff 45 e4             	incl   -0x1c(%ebp)
  801bf1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801bf5:	7e d2                	jle    801bc9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801bf7:	83 ec 0c             	sub    $0xc,%esp
  801bfa:	68 f2 51 80 00       	push   $0x8051f2
  801bff:	e8 34 03 00 00       	call   801f38 <cprintf>
  801c04:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801c07:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801c12:	83 ec 08             	sub    $0x8,%esp
  801c15:	50                   	push   %eax
  801c16:	68 f6 51 80 00       	push   $0x8051f6
  801c1b:	e8 18 03 00 00       	call   801f38 <cprintf>
  801c20:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801c23:	83 ec 0c             	sub    $0xc,%esp
  801c26:	68 ec 50 80 00       	push   $0x8050ec
  801c2b:	e8 08 03 00 00       	call   801f38 <cprintf>
  801c30:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801c33:	e8 47 1a 00 00       	call   80367f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801c38:	e8 1f 00 00 00       	call   801c5c <exit>
}
  801c3d:	90                   	nop
  801c3e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801c41:	5b                   	pop    %ebx
  801c42:	5e                   	pop    %esi
  801c43:	5f                   	pop    %edi
  801c44:	5d                   	pop    %ebp
  801c45:	c3                   	ret    

00801c46 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801c46:	55                   	push   %ebp
  801c47:	89 e5                	mov    %esp,%ebp
  801c49:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801c4c:	83 ec 0c             	sub    $0xc,%esp
  801c4f:	6a 00                	push   $0x0
  801c51:	e8 53 1c 00 00       	call   8038a9 <sys_destroy_env>
  801c56:	83 c4 10             	add    $0x10,%esp
}
  801c59:	90                   	nop
  801c5a:	c9                   	leave  
  801c5b:	c3                   	ret    

00801c5c <exit>:

void
exit(void)
{
  801c5c:	55                   	push   %ebp
  801c5d:	89 e5                	mov    %esp,%ebp
  801c5f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801c62:	e8 a8 1c 00 00       	call   80390f <sys_exit_env>
}
  801c67:	90                   	nop
  801c68:	c9                   	leave  
  801c69:	c3                   	ret    

00801c6a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801c6a:	55                   	push   %ebp
  801c6b:	89 e5                	mov    %esp,%ebp
  801c6d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801c70:	8d 45 10             	lea    0x10(%ebp),%eax
  801c73:	83 c0 04             	add    $0x4,%eax
  801c76:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801c79:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801c7e:	85 c0                	test   %eax,%eax
  801c80:	74 16                	je     801c98 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801c82:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801c87:	83 ec 08             	sub    $0x8,%esp
  801c8a:	50                   	push   %eax
  801c8b:	68 d8 52 80 00       	push   $0x8052d8
  801c90:	e8 a3 02 00 00       	call   801f38 <cprintf>
  801c95:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801c98:	a1 04 60 80 00       	mov    0x806004,%eax
  801c9d:	83 ec 0c             	sub    $0xc,%esp
  801ca0:	ff 75 0c             	pushl  0xc(%ebp)
  801ca3:	ff 75 08             	pushl  0x8(%ebp)
  801ca6:	50                   	push   %eax
  801ca7:	68 e0 52 80 00       	push   $0x8052e0
  801cac:	6a 74                	push   $0x74
  801cae:	e8 b2 02 00 00       	call   801f65 <cprintf_colored>
  801cb3:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801cb6:	8b 45 10             	mov    0x10(%ebp),%eax
  801cb9:	83 ec 08             	sub    $0x8,%esp
  801cbc:	ff 75 f4             	pushl  -0xc(%ebp)
  801cbf:	50                   	push   %eax
  801cc0:	e8 04 02 00 00       	call   801ec9 <vcprintf>
  801cc5:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801cc8:	83 ec 08             	sub    $0x8,%esp
  801ccb:	6a 00                	push   $0x0
  801ccd:	68 08 53 80 00       	push   $0x805308
  801cd2:	e8 f2 01 00 00       	call   801ec9 <vcprintf>
  801cd7:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801cda:	e8 7d ff ff ff       	call   801c5c <exit>

	// should not return here
	while (1) ;
  801cdf:	eb fe                	jmp    801cdf <_panic+0x75>

00801ce1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801ce1:	55                   	push   %ebp
  801ce2:	89 e5                	mov    %esp,%ebp
  801ce4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801ce7:	a1 38 62 94 00       	mov    0x946238,%eax
  801cec:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801cf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf5:	39 c2                	cmp    %eax,%edx
  801cf7:	74 14                	je     801d0d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801cf9:	83 ec 04             	sub    $0x4,%esp
  801cfc:	68 0c 53 80 00       	push   $0x80530c
  801d01:	6a 26                	push   $0x26
  801d03:	68 58 53 80 00       	push   $0x805358
  801d08:	e8 5d ff ff ff       	call   801c6a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801d0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801d14:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d1b:	e9 c5 00 00 00       	jmp    801de5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801d20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d23:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2d:	01 d0                	add    %edx,%eax
  801d2f:	8b 00                	mov    (%eax),%eax
  801d31:	85 c0                	test   %eax,%eax
  801d33:	75 08                	jne    801d3d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801d35:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801d38:	e9 a5 00 00 00       	jmp    801de2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801d3d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d44:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801d4b:	eb 69                	jmp    801db6 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801d4d:	a1 38 62 94 00       	mov    0x946238,%eax
  801d52:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801d58:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d5b:	89 d0                	mov    %edx,%eax
  801d5d:	01 c0                	add    %eax,%eax
  801d5f:	01 d0                	add    %edx,%eax
  801d61:	c1 e0 03             	shl    $0x3,%eax
  801d64:	01 c8                	add    %ecx,%eax
  801d66:	8a 40 04             	mov    0x4(%eax),%al
  801d69:	84 c0                	test   %al,%al
  801d6b:	75 46                	jne    801db3 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801d6d:	a1 38 62 94 00       	mov    0x946238,%eax
  801d72:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801d78:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d7b:	89 d0                	mov    %edx,%eax
  801d7d:	01 c0                	add    %eax,%eax
  801d7f:	01 d0                	add    %edx,%eax
  801d81:	c1 e0 03             	shl    $0x3,%eax
  801d84:	01 c8                	add    %ecx,%eax
  801d86:	8b 00                	mov    (%eax),%eax
  801d88:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801d8b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801d8e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801d93:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801d95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d98:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801d9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801da2:	01 c8                	add    %ecx,%eax
  801da4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801da6:	39 c2                	cmp    %eax,%edx
  801da8:	75 09                	jne    801db3 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801daa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801db1:	eb 15                	jmp    801dc8 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801db3:	ff 45 e8             	incl   -0x18(%ebp)
  801db6:	a1 38 62 94 00       	mov    0x946238,%eax
  801dbb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801dc1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc4:	39 c2                	cmp    %eax,%edx
  801dc6:	77 85                	ja     801d4d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801dc8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801dcc:	75 14                	jne    801de2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801dce:	83 ec 04             	sub    $0x4,%esp
  801dd1:	68 64 53 80 00       	push   $0x805364
  801dd6:	6a 3a                	push   $0x3a
  801dd8:	68 58 53 80 00       	push   $0x805358
  801ddd:	e8 88 fe ff ff       	call   801c6a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801de2:	ff 45 f0             	incl   -0x10(%ebp)
  801de5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801deb:	0f 8c 2f ff ff ff    	jl     801d20 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801df1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801df8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801dff:	eb 26                	jmp    801e27 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e01:	a1 38 62 94 00       	mov    0x946238,%eax
  801e06:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e0c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e0f:	89 d0                	mov    %edx,%eax
  801e11:	01 c0                	add    %eax,%eax
  801e13:	01 d0                	add    %edx,%eax
  801e15:	c1 e0 03             	shl    $0x3,%eax
  801e18:	01 c8                	add    %ecx,%eax
  801e1a:	8a 40 04             	mov    0x4(%eax),%al
  801e1d:	3c 01                	cmp    $0x1,%al
  801e1f:	75 03                	jne    801e24 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801e21:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e24:	ff 45 e0             	incl   -0x20(%ebp)
  801e27:	a1 38 62 94 00       	mov    0x946238,%eax
  801e2c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801e32:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e35:	39 c2                	cmp    %eax,%edx
  801e37:	77 c8                	ja     801e01 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801e39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801e3f:	74 14                	je     801e55 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801e41:	83 ec 04             	sub    $0x4,%esp
  801e44:	68 b8 53 80 00       	push   $0x8053b8
  801e49:	6a 44                	push   $0x44
  801e4b:	68 58 53 80 00       	push   $0x805358
  801e50:	e8 15 fe ff ff       	call   801c6a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801e55:	90                   	nop
  801e56:	c9                   	leave  
  801e57:	c3                   	ret    

00801e58 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801e58:	55                   	push   %ebp
  801e59:	89 e5                	mov    %esp,%ebp
  801e5b:	53                   	push   %ebx
  801e5c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801e5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e62:	8b 00                	mov    (%eax),%eax
  801e64:	8d 48 01             	lea    0x1(%eax),%ecx
  801e67:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e6a:	89 0a                	mov    %ecx,(%edx)
  801e6c:	8b 55 08             	mov    0x8(%ebp),%edx
  801e6f:	88 d1                	mov    %dl,%cl
  801e71:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e74:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801e78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e7b:	8b 00                	mov    (%eax),%eax
  801e7d:	3d ff 00 00 00       	cmp    $0xff,%eax
  801e82:	75 30                	jne    801eb4 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801e84:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801e8a:	a0 40 62 94 00       	mov    0x946240,%al
  801e8f:	0f b6 c0             	movzbl %al,%eax
  801e92:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801e95:	8b 09                	mov    (%ecx),%ecx
  801e97:	89 cb                	mov    %ecx,%ebx
  801e99:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801e9c:	83 c1 08             	add    $0x8,%ecx
  801e9f:	52                   	push   %edx
  801ea0:	50                   	push   %eax
  801ea1:	53                   	push   %ebx
  801ea2:	51                   	push   %ecx
  801ea3:	e8 79 17 00 00       	call   803621 <sys_cputs>
  801ea8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801eab:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801eb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eb7:	8b 40 04             	mov    0x4(%eax),%eax
  801eba:	8d 50 01             	lea    0x1(%eax),%edx
  801ebd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ec0:	89 50 04             	mov    %edx,0x4(%eax)
}
  801ec3:	90                   	nop
  801ec4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ec7:	c9                   	leave  
  801ec8:	c3                   	ret    

00801ec9 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801ec9:	55                   	push   %ebp
  801eca:	89 e5                	mov    %esp,%ebp
  801ecc:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801ed2:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801ed9:	00 00 00 
	b.cnt = 0;
  801edc:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801ee3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801ee6:	ff 75 0c             	pushl  0xc(%ebp)
  801ee9:	ff 75 08             	pushl  0x8(%ebp)
  801eec:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801ef2:	50                   	push   %eax
  801ef3:	68 58 1e 80 00       	push   $0x801e58
  801ef8:	e8 5a 02 00 00       	call   802157 <vprintfmt>
  801efd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f00:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801f06:	a0 40 62 94 00       	mov    0x946240,%al
  801f0b:	0f b6 c0             	movzbl %al,%eax
  801f0e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801f14:	52                   	push   %edx
  801f15:	50                   	push   %eax
  801f16:	51                   	push   %ecx
  801f17:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f1d:	83 c0 08             	add    $0x8,%eax
  801f20:	50                   	push   %eax
  801f21:	e8 fb 16 00 00       	call   803621 <sys_cputs>
  801f26:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801f29:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801f30:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801f36:	c9                   	leave  
  801f37:	c3                   	ret    

00801f38 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801f38:	55                   	push   %ebp
  801f39:	89 e5                	mov    %esp,%ebp
  801f3b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f3e:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801f45:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f48:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f4e:	83 ec 08             	sub    $0x8,%esp
  801f51:	ff 75 f4             	pushl  -0xc(%ebp)
  801f54:	50                   	push   %eax
  801f55:	e8 6f ff ff ff       	call   801ec9 <vcprintf>
  801f5a:	83 c4 10             	add    $0x10,%esp
  801f5d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f63:	c9                   	leave  
  801f64:	c3                   	ret    

00801f65 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801f65:	55                   	push   %ebp
  801f66:	89 e5                	mov    %esp,%ebp
  801f68:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f6b:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801f72:	8b 45 08             	mov    0x8(%ebp),%eax
  801f75:	c1 e0 08             	shl    $0x8,%eax
  801f78:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801f7d:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f80:	83 c0 04             	add    $0x4,%eax
  801f83:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801f86:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f89:	83 ec 08             	sub    $0x8,%esp
  801f8c:	ff 75 f4             	pushl  -0xc(%ebp)
  801f8f:	50                   	push   %eax
  801f90:	e8 34 ff ff ff       	call   801ec9 <vcprintf>
  801f95:	83 c4 10             	add    $0x10,%esp
  801f98:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801f9b:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  801fa2:	07 00 00 

	return cnt;
  801fa5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fa8:	c9                   	leave  
  801fa9:	c3                   	ret    

00801faa <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801faa:	55                   	push   %ebp
  801fab:	89 e5                	mov    %esp,%ebp
  801fad:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801fb0:	e8 b0 16 00 00       	call   803665 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801fb5:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbe:	83 ec 08             	sub    $0x8,%esp
  801fc1:	ff 75 f4             	pushl  -0xc(%ebp)
  801fc4:	50                   	push   %eax
  801fc5:	e8 ff fe ff ff       	call   801ec9 <vcprintf>
  801fca:	83 c4 10             	add    $0x10,%esp
  801fcd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801fd0:	e8 aa 16 00 00       	call   80367f <sys_unlock_cons>
	return cnt;
  801fd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fd8:	c9                   	leave  
  801fd9:	c3                   	ret    

00801fda <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801fda:	55                   	push   %ebp
  801fdb:	89 e5                	mov    %esp,%ebp
  801fdd:	53                   	push   %ebx
  801fde:	83 ec 14             	sub    $0x14,%esp
  801fe1:	8b 45 10             	mov    0x10(%ebp),%eax
  801fe4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801fe7:	8b 45 14             	mov    0x14(%ebp),%eax
  801fea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801fed:	8b 45 18             	mov    0x18(%ebp),%eax
  801ff0:	ba 00 00 00 00       	mov    $0x0,%edx
  801ff5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801ff8:	77 55                	ja     80204f <printnum+0x75>
  801ffa:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801ffd:	72 05                	jb     802004 <printnum+0x2a>
  801fff:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802002:	77 4b                	ja     80204f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802004:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802007:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80200a:	8b 45 18             	mov    0x18(%ebp),%eax
  80200d:	ba 00 00 00 00       	mov    $0x0,%edx
  802012:	52                   	push   %edx
  802013:	50                   	push   %eax
  802014:	ff 75 f4             	pushl  -0xc(%ebp)
  802017:	ff 75 f0             	pushl  -0x10(%ebp)
  80201a:	e8 f9 22 00 00       	call   804318 <__udivdi3>
  80201f:	83 c4 10             	add    $0x10,%esp
  802022:	83 ec 04             	sub    $0x4,%esp
  802025:	ff 75 20             	pushl  0x20(%ebp)
  802028:	53                   	push   %ebx
  802029:	ff 75 18             	pushl  0x18(%ebp)
  80202c:	52                   	push   %edx
  80202d:	50                   	push   %eax
  80202e:	ff 75 0c             	pushl  0xc(%ebp)
  802031:	ff 75 08             	pushl  0x8(%ebp)
  802034:	e8 a1 ff ff ff       	call   801fda <printnum>
  802039:	83 c4 20             	add    $0x20,%esp
  80203c:	eb 1a                	jmp    802058 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80203e:	83 ec 08             	sub    $0x8,%esp
  802041:	ff 75 0c             	pushl  0xc(%ebp)
  802044:	ff 75 20             	pushl  0x20(%ebp)
  802047:	8b 45 08             	mov    0x8(%ebp),%eax
  80204a:	ff d0                	call   *%eax
  80204c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80204f:	ff 4d 1c             	decl   0x1c(%ebp)
  802052:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802056:	7f e6                	jg     80203e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802058:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80205b:	bb 00 00 00 00       	mov    $0x0,%ebx
  802060:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802063:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802066:	53                   	push   %ebx
  802067:	51                   	push   %ecx
  802068:	52                   	push   %edx
  802069:	50                   	push   %eax
  80206a:	e8 b9 23 00 00       	call   804428 <__umoddi3>
  80206f:	83 c4 10             	add    $0x10,%esp
  802072:	05 34 56 80 00       	add    $0x805634,%eax
  802077:	8a 00                	mov    (%eax),%al
  802079:	0f be c0             	movsbl %al,%eax
  80207c:	83 ec 08             	sub    $0x8,%esp
  80207f:	ff 75 0c             	pushl  0xc(%ebp)
  802082:	50                   	push   %eax
  802083:	8b 45 08             	mov    0x8(%ebp),%eax
  802086:	ff d0                	call   *%eax
  802088:	83 c4 10             	add    $0x10,%esp
}
  80208b:	90                   	nop
  80208c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802094:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802098:	7e 1c                	jle    8020b6 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80209a:	8b 45 08             	mov    0x8(%ebp),%eax
  80209d:	8b 00                	mov    (%eax),%eax
  80209f:	8d 50 08             	lea    0x8(%eax),%edx
  8020a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a5:	89 10                	mov    %edx,(%eax)
  8020a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020aa:	8b 00                	mov    (%eax),%eax
  8020ac:	83 e8 08             	sub    $0x8,%eax
  8020af:	8b 50 04             	mov    0x4(%eax),%edx
  8020b2:	8b 00                	mov    (%eax),%eax
  8020b4:	eb 40                	jmp    8020f6 <getuint+0x65>
	else if (lflag)
  8020b6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020ba:	74 1e                	je     8020da <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8020bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8020bf:	8b 00                	mov    (%eax),%eax
  8020c1:	8d 50 04             	lea    0x4(%eax),%edx
  8020c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c7:	89 10                	mov    %edx,(%eax)
  8020c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020cc:	8b 00                	mov    (%eax),%eax
  8020ce:	83 e8 04             	sub    $0x4,%eax
  8020d1:	8b 00                	mov    (%eax),%eax
  8020d3:	ba 00 00 00 00       	mov    $0x0,%edx
  8020d8:	eb 1c                	jmp    8020f6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8020da:	8b 45 08             	mov    0x8(%ebp),%eax
  8020dd:	8b 00                	mov    (%eax),%eax
  8020df:	8d 50 04             	lea    0x4(%eax),%edx
  8020e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e5:	89 10                	mov    %edx,(%eax)
  8020e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ea:	8b 00                	mov    (%eax),%eax
  8020ec:	83 e8 04             	sub    $0x4,%eax
  8020ef:	8b 00                	mov    (%eax),%eax
  8020f1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8020f6:	5d                   	pop    %ebp
  8020f7:	c3                   	ret    

008020f8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8020f8:	55                   	push   %ebp
  8020f9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8020fb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8020ff:	7e 1c                	jle    80211d <getint+0x25>
		return va_arg(*ap, long long);
  802101:	8b 45 08             	mov    0x8(%ebp),%eax
  802104:	8b 00                	mov    (%eax),%eax
  802106:	8d 50 08             	lea    0x8(%eax),%edx
  802109:	8b 45 08             	mov    0x8(%ebp),%eax
  80210c:	89 10                	mov    %edx,(%eax)
  80210e:	8b 45 08             	mov    0x8(%ebp),%eax
  802111:	8b 00                	mov    (%eax),%eax
  802113:	83 e8 08             	sub    $0x8,%eax
  802116:	8b 50 04             	mov    0x4(%eax),%edx
  802119:	8b 00                	mov    (%eax),%eax
  80211b:	eb 38                	jmp    802155 <getint+0x5d>
	else if (lflag)
  80211d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802121:	74 1a                	je     80213d <getint+0x45>
		return va_arg(*ap, long);
  802123:	8b 45 08             	mov    0x8(%ebp),%eax
  802126:	8b 00                	mov    (%eax),%eax
  802128:	8d 50 04             	lea    0x4(%eax),%edx
  80212b:	8b 45 08             	mov    0x8(%ebp),%eax
  80212e:	89 10                	mov    %edx,(%eax)
  802130:	8b 45 08             	mov    0x8(%ebp),%eax
  802133:	8b 00                	mov    (%eax),%eax
  802135:	83 e8 04             	sub    $0x4,%eax
  802138:	8b 00                	mov    (%eax),%eax
  80213a:	99                   	cltd   
  80213b:	eb 18                	jmp    802155 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80213d:	8b 45 08             	mov    0x8(%ebp),%eax
  802140:	8b 00                	mov    (%eax),%eax
  802142:	8d 50 04             	lea    0x4(%eax),%edx
  802145:	8b 45 08             	mov    0x8(%ebp),%eax
  802148:	89 10                	mov    %edx,(%eax)
  80214a:	8b 45 08             	mov    0x8(%ebp),%eax
  80214d:	8b 00                	mov    (%eax),%eax
  80214f:	83 e8 04             	sub    $0x4,%eax
  802152:	8b 00                	mov    (%eax),%eax
  802154:	99                   	cltd   
}
  802155:	5d                   	pop    %ebp
  802156:	c3                   	ret    

00802157 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802157:	55                   	push   %ebp
  802158:	89 e5                	mov    %esp,%ebp
  80215a:	56                   	push   %esi
  80215b:	53                   	push   %ebx
  80215c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80215f:	eb 17                	jmp    802178 <vprintfmt+0x21>
			if (ch == '\0')
  802161:	85 db                	test   %ebx,%ebx
  802163:	0f 84 c1 03 00 00    	je     80252a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802169:	83 ec 08             	sub    $0x8,%esp
  80216c:	ff 75 0c             	pushl  0xc(%ebp)
  80216f:	53                   	push   %ebx
  802170:	8b 45 08             	mov    0x8(%ebp),%eax
  802173:	ff d0                	call   *%eax
  802175:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802178:	8b 45 10             	mov    0x10(%ebp),%eax
  80217b:	8d 50 01             	lea    0x1(%eax),%edx
  80217e:	89 55 10             	mov    %edx,0x10(%ebp)
  802181:	8a 00                	mov    (%eax),%al
  802183:	0f b6 d8             	movzbl %al,%ebx
  802186:	83 fb 25             	cmp    $0x25,%ebx
  802189:	75 d6                	jne    802161 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80218b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80218f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802196:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80219d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8021a4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8021ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8021ae:	8d 50 01             	lea    0x1(%eax),%edx
  8021b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8021b4:	8a 00                	mov    (%eax),%al
  8021b6:	0f b6 d8             	movzbl %al,%ebx
  8021b9:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8021bc:	83 f8 5b             	cmp    $0x5b,%eax
  8021bf:	0f 87 3d 03 00 00    	ja     802502 <vprintfmt+0x3ab>
  8021c5:	8b 04 85 58 56 80 00 	mov    0x805658(,%eax,4),%eax
  8021cc:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8021ce:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8021d2:	eb d7                	jmp    8021ab <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8021d4:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8021d8:	eb d1                	jmp    8021ab <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8021da:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8021e1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8021e4:	89 d0                	mov    %edx,%eax
  8021e6:	c1 e0 02             	shl    $0x2,%eax
  8021e9:	01 d0                	add    %edx,%eax
  8021eb:	01 c0                	add    %eax,%eax
  8021ed:	01 d8                	add    %ebx,%eax
  8021ef:	83 e8 30             	sub    $0x30,%eax
  8021f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8021f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8021f8:	8a 00                	mov    (%eax),%al
  8021fa:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8021fd:	83 fb 2f             	cmp    $0x2f,%ebx
  802200:	7e 3e                	jle    802240 <vprintfmt+0xe9>
  802202:	83 fb 39             	cmp    $0x39,%ebx
  802205:	7f 39                	jg     802240 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802207:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80220a:	eb d5                	jmp    8021e1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80220c:	8b 45 14             	mov    0x14(%ebp),%eax
  80220f:	83 c0 04             	add    $0x4,%eax
  802212:	89 45 14             	mov    %eax,0x14(%ebp)
  802215:	8b 45 14             	mov    0x14(%ebp),%eax
  802218:	83 e8 04             	sub    $0x4,%eax
  80221b:	8b 00                	mov    (%eax),%eax
  80221d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802220:	eb 1f                	jmp    802241 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802222:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802226:	79 83                	jns    8021ab <vprintfmt+0x54>
				width = 0;
  802228:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80222f:	e9 77 ff ff ff       	jmp    8021ab <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802234:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80223b:	e9 6b ff ff ff       	jmp    8021ab <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802240:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802241:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802245:	0f 89 60 ff ff ff    	jns    8021ab <vprintfmt+0x54>
				width = precision, precision = -1;
  80224b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80224e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802251:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802258:	e9 4e ff ff ff       	jmp    8021ab <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80225d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802260:	e9 46 ff ff ff       	jmp    8021ab <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802265:	8b 45 14             	mov    0x14(%ebp),%eax
  802268:	83 c0 04             	add    $0x4,%eax
  80226b:	89 45 14             	mov    %eax,0x14(%ebp)
  80226e:	8b 45 14             	mov    0x14(%ebp),%eax
  802271:	83 e8 04             	sub    $0x4,%eax
  802274:	8b 00                	mov    (%eax),%eax
  802276:	83 ec 08             	sub    $0x8,%esp
  802279:	ff 75 0c             	pushl  0xc(%ebp)
  80227c:	50                   	push   %eax
  80227d:	8b 45 08             	mov    0x8(%ebp),%eax
  802280:	ff d0                	call   *%eax
  802282:	83 c4 10             	add    $0x10,%esp
			break;
  802285:	e9 9b 02 00 00       	jmp    802525 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80228a:	8b 45 14             	mov    0x14(%ebp),%eax
  80228d:	83 c0 04             	add    $0x4,%eax
  802290:	89 45 14             	mov    %eax,0x14(%ebp)
  802293:	8b 45 14             	mov    0x14(%ebp),%eax
  802296:	83 e8 04             	sub    $0x4,%eax
  802299:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80229b:	85 db                	test   %ebx,%ebx
  80229d:	79 02                	jns    8022a1 <vprintfmt+0x14a>
				err = -err;
  80229f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8022a1:	83 fb 64             	cmp    $0x64,%ebx
  8022a4:	7f 0b                	jg     8022b1 <vprintfmt+0x15a>
  8022a6:	8b 34 9d a0 54 80 00 	mov    0x8054a0(,%ebx,4),%esi
  8022ad:	85 f6                	test   %esi,%esi
  8022af:	75 19                	jne    8022ca <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8022b1:	53                   	push   %ebx
  8022b2:	68 45 56 80 00       	push   $0x805645
  8022b7:	ff 75 0c             	pushl  0xc(%ebp)
  8022ba:	ff 75 08             	pushl  0x8(%ebp)
  8022bd:	e8 70 02 00 00       	call   802532 <printfmt>
  8022c2:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8022c5:	e9 5b 02 00 00       	jmp    802525 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8022ca:	56                   	push   %esi
  8022cb:	68 4e 56 80 00       	push   $0x80564e
  8022d0:	ff 75 0c             	pushl  0xc(%ebp)
  8022d3:	ff 75 08             	pushl  0x8(%ebp)
  8022d6:	e8 57 02 00 00       	call   802532 <printfmt>
  8022db:	83 c4 10             	add    $0x10,%esp
			break;
  8022de:	e9 42 02 00 00       	jmp    802525 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8022e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8022e6:	83 c0 04             	add    $0x4,%eax
  8022e9:	89 45 14             	mov    %eax,0x14(%ebp)
  8022ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8022ef:	83 e8 04             	sub    $0x4,%eax
  8022f2:	8b 30                	mov    (%eax),%esi
  8022f4:	85 f6                	test   %esi,%esi
  8022f6:	75 05                	jne    8022fd <vprintfmt+0x1a6>
				p = "(null)";
  8022f8:	be 51 56 80 00       	mov    $0x805651,%esi
			if (width > 0 && padc != '-')
  8022fd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802301:	7e 6d                	jle    802370 <vprintfmt+0x219>
  802303:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802307:	74 67                	je     802370 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802309:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80230c:	83 ec 08             	sub    $0x8,%esp
  80230f:	50                   	push   %eax
  802310:	56                   	push   %esi
  802311:	e8 1e 03 00 00       	call   802634 <strnlen>
  802316:	83 c4 10             	add    $0x10,%esp
  802319:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80231c:	eb 16                	jmp    802334 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80231e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802322:	83 ec 08             	sub    $0x8,%esp
  802325:	ff 75 0c             	pushl  0xc(%ebp)
  802328:	50                   	push   %eax
  802329:	8b 45 08             	mov    0x8(%ebp),%eax
  80232c:	ff d0                	call   *%eax
  80232e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802331:	ff 4d e4             	decl   -0x1c(%ebp)
  802334:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802338:	7f e4                	jg     80231e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80233a:	eb 34                	jmp    802370 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80233c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802340:	74 1c                	je     80235e <vprintfmt+0x207>
  802342:	83 fb 1f             	cmp    $0x1f,%ebx
  802345:	7e 05                	jle    80234c <vprintfmt+0x1f5>
  802347:	83 fb 7e             	cmp    $0x7e,%ebx
  80234a:	7e 12                	jle    80235e <vprintfmt+0x207>
					putch('?', putdat);
  80234c:	83 ec 08             	sub    $0x8,%esp
  80234f:	ff 75 0c             	pushl  0xc(%ebp)
  802352:	6a 3f                	push   $0x3f
  802354:	8b 45 08             	mov    0x8(%ebp),%eax
  802357:	ff d0                	call   *%eax
  802359:	83 c4 10             	add    $0x10,%esp
  80235c:	eb 0f                	jmp    80236d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80235e:	83 ec 08             	sub    $0x8,%esp
  802361:	ff 75 0c             	pushl  0xc(%ebp)
  802364:	53                   	push   %ebx
  802365:	8b 45 08             	mov    0x8(%ebp),%eax
  802368:	ff d0                	call   *%eax
  80236a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80236d:	ff 4d e4             	decl   -0x1c(%ebp)
  802370:	89 f0                	mov    %esi,%eax
  802372:	8d 70 01             	lea    0x1(%eax),%esi
  802375:	8a 00                	mov    (%eax),%al
  802377:	0f be d8             	movsbl %al,%ebx
  80237a:	85 db                	test   %ebx,%ebx
  80237c:	74 24                	je     8023a2 <vprintfmt+0x24b>
  80237e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802382:	78 b8                	js     80233c <vprintfmt+0x1e5>
  802384:	ff 4d e0             	decl   -0x20(%ebp)
  802387:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80238b:	79 af                	jns    80233c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80238d:	eb 13                	jmp    8023a2 <vprintfmt+0x24b>
				putch(' ', putdat);
  80238f:	83 ec 08             	sub    $0x8,%esp
  802392:	ff 75 0c             	pushl  0xc(%ebp)
  802395:	6a 20                	push   $0x20
  802397:	8b 45 08             	mov    0x8(%ebp),%eax
  80239a:	ff d0                	call   *%eax
  80239c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80239f:	ff 4d e4             	decl   -0x1c(%ebp)
  8023a2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023a6:	7f e7                	jg     80238f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8023a8:	e9 78 01 00 00       	jmp    802525 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8023ad:	83 ec 08             	sub    $0x8,%esp
  8023b0:	ff 75 e8             	pushl  -0x18(%ebp)
  8023b3:	8d 45 14             	lea    0x14(%ebp),%eax
  8023b6:	50                   	push   %eax
  8023b7:	e8 3c fd ff ff       	call   8020f8 <getint>
  8023bc:	83 c4 10             	add    $0x10,%esp
  8023bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023c2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8023c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023cb:	85 d2                	test   %edx,%edx
  8023cd:	79 23                	jns    8023f2 <vprintfmt+0x29b>
				putch('-', putdat);
  8023cf:	83 ec 08             	sub    $0x8,%esp
  8023d2:	ff 75 0c             	pushl  0xc(%ebp)
  8023d5:	6a 2d                	push   $0x2d
  8023d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023da:	ff d0                	call   *%eax
  8023dc:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8023df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023e5:	f7 d8                	neg    %eax
  8023e7:	83 d2 00             	adc    $0x0,%edx
  8023ea:	f7 da                	neg    %edx
  8023ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023ef:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8023f2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8023f9:	e9 bc 00 00 00       	jmp    8024ba <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8023fe:	83 ec 08             	sub    $0x8,%esp
  802401:	ff 75 e8             	pushl  -0x18(%ebp)
  802404:	8d 45 14             	lea    0x14(%ebp),%eax
  802407:	50                   	push   %eax
  802408:	e8 84 fc ff ff       	call   802091 <getuint>
  80240d:	83 c4 10             	add    $0x10,%esp
  802410:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802413:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802416:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80241d:	e9 98 00 00 00       	jmp    8024ba <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802422:	83 ec 08             	sub    $0x8,%esp
  802425:	ff 75 0c             	pushl  0xc(%ebp)
  802428:	6a 58                	push   $0x58
  80242a:	8b 45 08             	mov    0x8(%ebp),%eax
  80242d:	ff d0                	call   *%eax
  80242f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802432:	83 ec 08             	sub    $0x8,%esp
  802435:	ff 75 0c             	pushl  0xc(%ebp)
  802438:	6a 58                	push   $0x58
  80243a:	8b 45 08             	mov    0x8(%ebp),%eax
  80243d:	ff d0                	call   *%eax
  80243f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802442:	83 ec 08             	sub    $0x8,%esp
  802445:	ff 75 0c             	pushl  0xc(%ebp)
  802448:	6a 58                	push   $0x58
  80244a:	8b 45 08             	mov    0x8(%ebp),%eax
  80244d:	ff d0                	call   *%eax
  80244f:	83 c4 10             	add    $0x10,%esp
			break;
  802452:	e9 ce 00 00 00       	jmp    802525 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802457:	83 ec 08             	sub    $0x8,%esp
  80245a:	ff 75 0c             	pushl  0xc(%ebp)
  80245d:	6a 30                	push   $0x30
  80245f:	8b 45 08             	mov    0x8(%ebp),%eax
  802462:	ff d0                	call   *%eax
  802464:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802467:	83 ec 08             	sub    $0x8,%esp
  80246a:	ff 75 0c             	pushl  0xc(%ebp)
  80246d:	6a 78                	push   $0x78
  80246f:	8b 45 08             	mov    0x8(%ebp),%eax
  802472:	ff d0                	call   *%eax
  802474:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802477:	8b 45 14             	mov    0x14(%ebp),%eax
  80247a:	83 c0 04             	add    $0x4,%eax
  80247d:	89 45 14             	mov    %eax,0x14(%ebp)
  802480:	8b 45 14             	mov    0x14(%ebp),%eax
  802483:	83 e8 04             	sub    $0x4,%eax
  802486:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802488:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80248b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802492:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802499:	eb 1f                	jmp    8024ba <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80249b:	83 ec 08             	sub    $0x8,%esp
  80249e:	ff 75 e8             	pushl  -0x18(%ebp)
  8024a1:	8d 45 14             	lea    0x14(%ebp),%eax
  8024a4:	50                   	push   %eax
  8024a5:	e8 e7 fb ff ff       	call   802091 <getuint>
  8024aa:	83 c4 10             	add    $0x10,%esp
  8024ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024b0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8024b3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8024ba:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8024be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024c1:	83 ec 04             	sub    $0x4,%esp
  8024c4:	52                   	push   %edx
  8024c5:	ff 75 e4             	pushl  -0x1c(%ebp)
  8024c8:	50                   	push   %eax
  8024c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8024cc:	ff 75 f0             	pushl  -0x10(%ebp)
  8024cf:	ff 75 0c             	pushl  0xc(%ebp)
  8024d2:	ff 75 08             	pushl  0x8(%ebp)
  8024d5:	e8 00 fb ff ff       	call   801fda <printnum>
  8024da:	83 c4 20             	add    $0x20,%esp
			break;
  8024dd:	eb 46                	jmp    802525 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8024df:	83 ec 08             	sub    $0x8,%esp
  8024e2:	ff 75 0c             	pushl  0xc(%ebp)
  8024e5:	53                   	push   %ebx
  8024e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e9:	ff d0                	call   *%eax
  8024eb:	83 c4 10             	add    $0x10,%esp
			break;
  8024ee:	eb 35                	jmp    802525 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8024f0:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  8024f7:	eb 2c                	jmp    802525 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8024f9:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802500:	eb 23                	jmp    802525 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802502:	83 ec 08             	sub    $0x8,%esp
  802505:	ff 75 0c             	pushl  0xc(%ebp)
  802508:	6a 25                	push   $0x25
  80250a:	8b 45 08             	mov    0x8(%ebp),%eax
  80250d:	ff d0                	call   *%eax
  80250f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802512:	ff 4d 10             	decl   0x10(%ebp)
  802515:	eb 03                	jmp    80251a <vprintfmt+0x3c3>
  802517:	ff 4d 10             	decl   0x10(%ebp)
  80251a:	8b 45 10             	mov    0x10(%ebp),%eax
  80251d:	48                   	dec    %eax
  80251e:	8a 00                	mov    (%eax),%al
  802520:	3c 25                	cmp    $0x25,%al
  802522:	75 f3                	jne    802517 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802524:	90                   	nop
		}
	}
  802525:	e9 35 fc ff ff       	jmp    80215f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80252a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80252b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80252e:	5b                   	pop    %ebx
  80252f:	5e                   	pop    %esi
  802530:	5d                   	pop    %ebp
  802531:	c3                   	ret    

00802532 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802532:	55                   	push   %ebp
  802533:	89 e5                	mov    %esp,%ebp
  802535:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802538:	8d 45 10             	lea    0x10(%ebp),%eax
  80253b:	83 c0 04             	add    $0x4,%eax
  80253e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802541:	8b 45 10             	mov    0x10(%ebp),%eax
  802544:	ff 75 f4             	pushl  -0xc(%ebp)
  802547:	50                   	push   %eax
  802548:	ff 75 0c             	pushl  0xc(%ebp)
  80254b:	ff 75 08             	pushl  0x8(%ebp)
  80254e:	e8 04 fc ff ff       	call   802157 <vprintfmt>
  802553:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802556:	90                   	nop
  802557:	c9                   	leave  
  802558:	c3                   	ret    

00802559 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802559:	55                   	push   %ebp
  80255a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80255c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80255f:	8b 40 08             	mov    0x8(%eax),%eax
  802562:	8d 50 01             	lea    0x1(%eax),%edx
  802565:	8b 45 0c             	mov    0xc(%ebp),%eax
  802568:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80256b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80256e:	8b 10                	mov    (%eax),%edx
  802570:	8b 45 0c             	mov    0xc(%ebp),%eax
  802573:	8b 40 04             	mov    0x4(%eax),%eax
  802576:	39 c2                	cmp    %eax,%edx
  802578:	73 12                	jae    80258c <sprintputch+0x33>
		*b->buf++ = ch;
  80257a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80257d:	8b 00                	mov    (%eax),%eax
  80257f:	8d 48 01             	lea    0x1(%eax),%ecx
  802582:	8b 55 0c             	mov    0xc(%ebp),%edx
  802585:	89 0a                	mov    %ecx,(%edx)
  802587:	8b 55 08             	mov    0x8(%ebp),%edx
  80258a:	88 10                	mov    %dl,(%eax)
}
  80258c:	90                   	nop
  80258d:	5d                   	pop    %ebp
  80258e:	c3                   	ret    

0080258f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80258f:	55                   	push   %ebp
  802590:	89 e5                	mov    %esp,%ebp
  802592:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802595:	8b 45 08             	mov    0x8(%ebp),%eax
  802598:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80259b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259e:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a4:	01 d0                	add    %edx,%eax
  8025a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8025b0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025b4:	74 06                	je     8025bc <vsnprintf+0x2d>
  8025b6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025ba:	7f 07                	jg     8025c3 <vsnprintf+0x34>
		return -E_INVAL;
  8025bc:	b8 03 00 00 00       	mov    $0x3,%eax
  8025c1:	eb 20                	jmp    8025e3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8025c3:	ff 75 14             	pushl  0x14(%ebp)
  8025c6:	ff 75 10             	pushl  0x10(%ebp)
  8025c9:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8025cc:	50                   	push   %eax
  8025cd:	68 59 25 80 00       	push   $0x802559
  8025d2:	e8 80 fb ff ff       	call   802157 <vprintfmt>
  8025d7:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8025da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025dd:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8025e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8025e3:	c9                   	leave  
  8025e4:	c3                   	ret    

008025e5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8025e5:	55                   	push   %ebp
  8025e6:	89 e5                	mov    %esp,%ebp
  8025e8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8025eb:	8d 45 10             	lea    0x10(%ebp),%eax
  8025ee:	83 c0 04             	add    $0x4,%eax
  8025f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8025f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8025f7:	ff 75 f4             	pushl  -0xc(%ebp)
  8025fa:	50                   	push   %eax
  8025fb:	ff 75 0c             	pushl  0xc(%ebp)
  8025fe:	ff 75 08             	pushl  0x8(%ebp)
  802601:	e8 89 ff ff ff       	call   80258f <vsnprintf>
  802606:	83 c4 10             	add    $0x10,%esp
  802609:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80260c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80260f:	c9                   	leave  
  802610:	c3                   	ret    

00802611 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802611:	55                   	push   %ebp
  802612:	89 e5                	mov    %esp,%ebp
  802614:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802617:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80261e:	eb 06                	jmp    802626 <strlen+0x15>
		n++;
  802620:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802623:	ff 45 08             	incl   0x8(%ebp)
  802626:	8b 45 08             	mov    0x8(%ebp),%eax
  802629:	8a 00                	mov    (%eax),%al
  80262b:	84 c0                	test   %al,%al
  80262d:	75 f1                	jne    802620 <strlen+0xf>
		n++;
	return n;
  80262f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802632:	c9                   	leave  
  802633:	c3                   	ret    

00802634 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802634:	55                   	push   %ebp
  802635:	89 e5                	mov    %esp,%ebp
  802637:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80263a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802641:	eb 09                	jmp    80264c <strnlen+0x18>
		n++;
  802643:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802646:	ff 45 08             	incl   0x8(%ebp)
  802649:	ff 4d 0c             	decl   0xc(%ebp)
  80264c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802650:	74 09                	je     80265b <strnlen+0x27>
  802652:	8b 45 08             	mov    0x8(%ebp),%eax
  802655:	8a 00                	mov    (%eax),%al
  802657:	84 c0                	test   %al,%al
  802659:	75 e8                	jne    802643 <strnlen+0xf>
		n++;
	return n;
  80265b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80265e:	c9                   	leave  
  80265f:	c3                   	ret    

00802660 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802660:	55                   	push   %ebp
  802661:	89 e5                	mov    %esp,%ebp
  802663:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802666:	8b 45 08             	mov    0x8(%ebp),%eax
  802669:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80266c:	90                   	nop
  80266d:	8b 45 08             	mov    0x8(%ebp),%eax
  802670:	8d 50 01             	lea    0x1(%eax),%edx
  802673:	89 55 08             	mov    %edx,0x8(%ebp)
  802676:	8b 55 0c             	mov    0xc(%ebp),%edx
  802679:	8d 4a 01             	lea    0x1(%edx),%ecx
  80267c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80267f:	8a 12                	mov    (%edx),%dl
  802681:	88 10                	mov    %dl,(%eax)
  802683:	8a 00                	mov    (%eax),%al
  802685:	84 c0                	test   %al,%al
  802687:	75 e4                	jne    80266d <strcpy+0xd>
		/* do nothing */;
	return ret;
  802689:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80268c:	c9                   	leave  
  80268d:	c3                   	ret    

0080268e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80268e:	55                   	push   %ebp
  80268f:	89 e5                	mov    %esp,%ebp
  802691:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802694:	8b 45 08             	mov    0x8(%ebp),%eax
  802697:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80269a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026a1:	eb 1f                	jmp    8026c2 <strncpy+0x34>
		*dst++ = *src;
  8026a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a6:	8d 50 01             	lea    0x1(%eax),%edx
  8026a9:	89 55 08             	mov    %edx,0x8(%ebp)
  8026ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026af:	8a 12                	mov    (%edx),%dl
  8026b1:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8026b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026b6:	8a 00                	mov    (%eax),%al
  8026b8:	84 c0                	test   %al,%al
  8026ba:	74 03                	je     8026bf <strncpy+0x31>
			src++;
  8026bc:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8026bf:	ff 45 fc             	incl   -0x4(%ebp)
  8026c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026c5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8026c8:	72 d9                	jb     8026a3 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8026ca:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8026cd:	c9                   	leave  
  8026ce:	c3                   	ret    

008026cf <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8026cf:	55                   	push   %ebp
  8026d0:	89 e5                	mov    %esp,%ebp
  8026d2:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8026d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8026db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026df:	74 30                	je     802711 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8026e1:	eb 16                	jmp    8026f9 <strlcpy+0x2a>
			*dst++ = *src++;
  8026e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e6:	8d 50 01             	lea    0x1(%eax),%edx
  8026e9:	89 55 08             	mov    %edx,0x8(%ebp)
  8026ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ef:	8d 4a 01             	lea    0x1(%edx),%ecx
  8026f2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8026f5:	8a 12                	mov    (%edx),%dl
  8026f7:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8026f9:	ff 4d 10             	decl   0x10(%ebp)
  8026fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802700:	74 09                	je     80270b <strlcpy+0x3c>
  802702:	8b 45 0c             	mov    0xc(%ebp),%eax
  802705:	8a 00                	mov    (%eax),%al
  802707:	84 c0                	test   %al,%al
  802709:	75 d8                	jne    8026e3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80270b:	8b 45 08             	mov    0x8(%ebp),%eax
  80270e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802711:	8b 55 08             	mov    0x8(%ebp),%edx
  802714:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802717:	29 c2                	sub    %eax,%edx
  802719:	89 d0                	mov    %edx,%eax
}
  80271b:	c9                   	leave  
  80271c:	c3                   	ret    

0080271d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802720:	eb 06                	jmp    802728 <strcmp+0xb>
		p++, q++;
  802722:	ff 45 08             	incl   0x8(%ebp)
  802725:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802728:	8b 45 08             	mov    0x8(%ebp),%eax
  80272b:	8a 00                	mov    (%eax),%al
  80272d:	84 c0                	test   %al,%al
  80272f:	74 0e                	je     80273f <strcmp+0x22>
  802731:	8b 45 08             	mov    0x8(%ebp),%eax
  802734:	8a 10                	mov    (%eax),%dl
  802736:	8b 45 0c             	mov    0xc(%ebp),%eax
  802739:	8a 00                	mov    (%eax),%al
  80273b:	38 c2                	cmp    %al,%dl
  80273d:	74 e3                	je     802722 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80273f:	8b 45 08             	mov    0x8(%ebp),%eax
  802742:	8a 00                	mov    (%eax),%al
  802744:	0f b6 d0             	movzbl %al,%edx
  802747:	8b 45 0c             	mov    0xc(%ebp),%eax
  80274a:	8a 00                	mov    (%eax),%al
  80274c:	0f b6 c0             	movzbl %al,%eax
  80274f:	29 c2                	sub    %eax,%edx
  802751:	89 d0                	mov    %edx,%eax
}
  802753:	5d                   	pop    %ebp
  802754:	c3                   	ret    

00802755 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802755:	55                   	push   %ebp
  802756:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802758:	eb 09                	jmp    802763 <strncmp+0xe>
		n--, p++, q++;
  80275a:	ff 4d 10             	decl   0x10(%ebp)
  80275d:	ff 45 08             	incl   0x8(%ebp)
  802760:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802763:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802767:	74 17                	je     802780 <strncmp+0x2b>
  802769:	8b 45 08             	mov    0x8(%ebp),%eax
  80276c:	8a 00                	mov    (%eax),%al
  80276e:	84 c0                	test   %al,%al
  802770:	74 0e                	je     802780 <strncmp+0x2b>
  802772:	8b 45 08             	mov    0x8(%ebp),%eax
  802775:	8a 10                	mov    (%eax),%dl
  802777:	8b 45 0c             	mov    0xc(%ebp),%eax
  80277a:	8a 00                	mov    (%eax),%al
  80277c:	38 c2                	cmp    %al,%dl
  80277e:	74 da                	je     80275a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802780:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802784:	75 07                	jne    80278d <strncmp+0x38>
		return 0;
  802786:	b8 00 00 00 00       	mov    $0x0,%eax
  80278b:	eb 14                	jmp    8027a1 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80278d:	8b 45 08             	mov    0x8(%ebp),%eax
  802790:	8a 00                	mov    (%eax),%al
  802792:	0f b6 d0             	movzbl %al,%edx
  802795:	8b 45 0c             	mov    0xc(%ebp),%eax
  802798:	8a 00                	mov    (%eax),%al
  80279a:	0f b6 c0             	movzbl %al,%eax
  80279d:	29 c2                	sub    %eax,%edx
  80279f:	89 d0                	mov    %edx,%eax
}
  8027a1:	5d                   	pop    %ebp
  8027a2:	c3                   	ret    

008027a3 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8027a3:	55                   	push   %ebp
  8027a4:	89 e5                	mov    %esp,%ebp
  8027a6:	83 ec 04             	sub    $0x4,%esp
  8027a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027af:	eb 12                	jmp    8027c3 <strchr+0x20>
		if (*s == c)
  8027b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b4:	8a 00                	mov    (%eax),%al
  8027b6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8027b9:	75 05                	jne    8027c0 <strchr+0x1d>
			return (char *) s;
  8027bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027be:	eb 11                	jmp    8027d1 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8027c0:	ff 45 08             	incl   0x8(%ebp)
  8027c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c6:	8a 00                	mov    (%eax),%al
  8027c8:	84 c0                	test   %al,%al
  8027ca:	75 e5                	jne    8027b1 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8027cc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8027d1:	c9                   	leave  
  8027d2:	c3                   	ret    

008027d3 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8027d3:	55                   	push   %ebp
  8027d4:	89 e5                	mov    %esp,%ebp
  8027d6:	83 ec 04             	sub    $0x4,%esp
  8027d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027dc:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027df:	eb 0d                	jmp    8027ee <strfind+0x1b>
		if (*s == c)
  8027e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e4:	8a 00                	mov    (%eax),%al
  8027e6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8027e9:	74 0e                	je     8027f9 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8027eb:	ff 45 08             	incl   0x8(%ebp)
  8027ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f1:	8a 00                	mov    (%eax),%al
  8027f3:	84 c0                	test   %al,%al
  8027f5:	75 ea                	jne    8027e1 <strfind+0xe>
  8027f7:	eb 01                	jmp    8027fa <strfind+0x27>
		if (*s == c)
			break;
  8027f9:	90                   	nop
	return (char *) s;
  8027fa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027fd:	c9                   	leave  
  8027fe:	c3                   	ret    

008027ff <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8027ff:	55                   	push   %ebp
  802800:	89 e5                	mov    %esp,%ebp
  802802:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802805:	8b 45 08             	mov    0x8(%ebp),%eax
  802808:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80280b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80280f:	76 63                	jbe    802874 <memset+0x75>
		uint64 data_block = c;
  802811:	8b 45 0c             	mov    0xc(%ebp),%eax
  802814:	99                   	cltd   
  802815:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802818:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80281b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80281e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802821:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802825:	c1 e0 08             	shl    $0x8,%eax
  802828:	09 45 f0             	or     %eax,-0x10(%ebp)
  80282b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80282e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802831:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802834:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802838:	c1 e0 10             	shl    $0x10,%eax
  80283b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80283e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802841:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802844:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802847:	89 c2                	mov    %eax,%edx
  802849:	b8 00 00 00 00       	mov    $0x0,%eax
  80284e:	09 45 f0             	or     %eax,-0x10(%ebp)
  802851:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802854:	eb 18                	jmp    80286e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802856:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802859:	8d 41 08             	lea    0x8(%ecx),%eax
  80285c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80285f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802862:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802865:	89 01                	mov    %eax,(%ecx)
  802867:	89 51 04             	mov    %edx,0x4(%ecx)
  80286a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80286e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802872:	77 e2                	ja     802856 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802874:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802878:	74 23                	je     80289d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80287a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80287d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802880:	eb 0e                	jmp    802890 <memset+0x91>
			*p8++ = (uint8)c;
  802882:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802885:	8d 50 01             	lea    0x1(%eax),%edx
  802888:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80288b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802890:	8b 45 10             	mov    0x10(%ebp),%eax
  802893:	8d 50 ff             	lea    -0x1(%eax),%edx
  802896:	89 55 10             	mov    %edx,0x10(%ebp)
  802899:	85 c0                	test   %eax,%eax
  80289b:	75 e5                	jne    802882 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80289d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028a0:	c9                   	leave  
  8028a1:	c3                   	ret    

008028a2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8028a2:	55                   	push   %ebp
  8028a3:	89 e5                	mov    %esp,%ebp
  8028a5:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8028a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8028ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8028b4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028b8:	76 24                	jbe    8028de <memcpy+0x3c>
		while(n >= 8){
  8028ba:	eb 1c                	jmp    8028d8 <memcpy+0x36>
			*d64 = *s64;
  8028bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028bf:	8b 50 04             	mov    0x4(%eax),%edx
  8028c2:	8b 00                	mov    (%eax),%eax
  8028c4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8028c7:	89 01                	mov    %eax,(%ecx)
  8028c9:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8028cc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8028d0:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8028d4:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8028d8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028dc:	77 de                	ja     8028bc <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8028de:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028e2:	74 31                	je     802915 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8028e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8028ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8028f0:	eb 16                	jmp    802908 <memcpy+0x66>
			*d8++ = *s8++;
  8028f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f5:	8d 50 01             	lea    0x1(%eax),%edx
  8028f8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8028fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028fe:	8d 4a 01             	lea    0x1(%edx),%ecx
  802901:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802904:	8a 12                	mov    (%edx),%dl
  802906:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802908:	8b 45 10             	mov    0x10(%ebp),%eax
  80290b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80290e:	89 55 10             	mov    %edx,0x10(%ebp)
  802911:	85 c0                	test   %eax,%eax
  802913:	75 dd                	jne    8028f2 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802915:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802918:	c9                   	leave  
  802919:	c3                   	ret    

0080291a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80291a:	55                   	push   %ebp
  80291b:	89 e5                	mov    %esp,%ebp
  80291d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802920:	8b 45 0c             	mov    0xc(%ebp),%eax
  802923:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802926:	8b 45 08             	mov    0x8(%ebp),%eax
  802929:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80292c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80292f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802932:	73 50                	jae    802984 <memmove+0x6a>
  802934:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802937:	8b 45 10             	mov    0x10(%ebp),%eax
  80293a:	01 d0                	add    %edx,%eax
  80293c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80293f:	76 43                	jbe    802984 <memmove+0x6a>
		s += n;
  802941:	8b 45 10             	mov    0x10(%ebp),%eax
  802944:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802947:	8b 45 10             	mov    0x10(%ebp),%eax
  80294a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80294d:	eb 10                	jmp    80295f <memmove+0x45>
			*--d = *--s;
  80294f:	ff 4d f8             	decl   -0x8(%ebp)
  802952:	ff 4d fc             	decl   -0x4(%ebp)
  802955:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802958:	8a 10                	mov    (%eax),%dl
  80295a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80295d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80295f:	8b 45 10             	mov    0x10(%ebp),%eax
  802962:	8d 50 ff             	lea    -0x1(%eax),%edx
  802965:	89 55 10             	mov    %edx,0x10(%ebp)
  802968:	85 c0                	test   %eax,%eax
  80296a:	75 e3                	jne    80294f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80296c:	eb 23                	jmp    802991 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80296e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802971:	8d 50 01             	lea    0x1(%eax),%edx
  802974:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802977:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80297a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80297d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802980:	8a 12                	mov    (%edx),%dl
  802982:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802984:	8b 45 10             	mov    0x10(%ebp),%eax
  802987:	8d 50 ff             	lea    -0x1(%eax),%edx
  80298a:	89 55 10             	mov    %edx,0x10(%ebp)
  80298d:	85 c0                	test   %eax,%eax
  80298f:	75 dd                	jne    80296e <memmove+0x54>
			*d++ = *s++;

	return dst;
  802991:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802994:	c9                   	leave  
  802995:	c3                   	ret    

00802996 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802996:	55                   	push   %ebp
  802997:	89 e5                	mov    %esp,%ebp
  802999:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80299c:	8b 45 08             	mov    0x8(%ebp),%eax
  80299f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8029a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029a5:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8029a8:	eb 2a                	jmp    8029d4 <memcmp+0x3e>
		if (*s1 != *s2)
  8029aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ad:	8a 10                	mov    (%eax),%dl
  8029af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029b2:	8a 00                	mov    (%eax),%al
  8029b4:	38 c2                	cmp    %al,%dl
  8029b6:	74 16                	je     8029ce <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8029b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029bb:	8a 00                	mov    (%eax),%al
  8029bd:	0f b6 d0             	movzbl %al,%edx
  8029c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029c3:	8a 00                	mov    (%eax),%al
  8029c5:	0f b6 c0             	movzbl %al,%eax
  8029c8:	29 c2                	sub    %eax,%edx
  8029ca:	89 d0                	mov    %edx,%eax
  8029cc:	eb 18                	jmp    8029e6 <memcmp+0x50>
		s1++, s2++;
  8029ce:	ff 45 fc             	incl   -0x4(%ebp)
  8029d1:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8029d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8029d7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029da:	89 55 10             	mov    %edx,0x10(%ebp)
  8029dd:	85 c0                	test   %eax,%eax
  8029df:	75 c9                	jne    8029aa <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8029e1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8029e6:	c9                   	leave  
  8029e7:	c3                   	ret    

008029e8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8029e8:	55                   	push   %ebp
  8029e9:	89 e5                	mov    %esp,%ebp
  8029eb:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8029ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8029f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8029f4:	01 d0                	add    %edx,%eax
  8029f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8029f9:	eb 15                	jmp    802a10 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8029fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fe:	8a 00                	mov    (%eax),%al
  802a00:	0f b6 d0             	movzbl %al,%edx
  802a03:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a06:	0f b6 c0             	movzbl %al,%eax
  802a09:	39 c2                	cmp    %eax,%edx
  802a0b:	74 0d                	je     802a1a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802a0d:	ff 45 08             	incl   0x8(%ebp)
  802a10:	8b 45 08             	mov    0x8(%ebp),%eax
  802a13:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802a16:	72 e3                	jb     8029fb <memfind+0x13>
  802a18:	eb 01                	jmp    802a1b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802a1a:	90                   	nop
	return (void *) s;
  802a1b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a1e:	c9                   	leave  
  802a1f:	c3                   	ret    

00802a20 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802a20:	55                   	push   %ebp
  802a21:	89 e5                	mov    %esp,%ebp
  802a23:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802a26:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802a2d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a34:	eb 03                	jmp    802a39 <strtol+0x19>
		s++;
  802a36:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a39:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3c:	8a 00                	mov    (%eax),%al
  802a3e:	3c 20                	cmp    $0x20,%al
  802a40:	74 f4                	je     802a36 <strtol+0x16>
  802a42:	8b 45 08             	mov    0x8(%ebp),%eax
  802a45:	8a 00                	mov    (%eax),%al
  802a47:	3c 09                	cmp    $0x9,%al
  802a49:	74 eb                	je     802a36 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4e:	8a 00                	mov    (%eax),%al
  802a50:	3c 2b                	cmp    $0x2b,%al
  802a52:	75 05                	jne    802a59 <strtol+0x39>
		s++;
  802a54:	ff 45 08             	incl   0x8(%ebp)
  802a57:	eb 13                	jmp    802a6c <strtol+0x4c>
	else if (*s == '-')
  802a59:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5c:	8a 00                	mov    (%eax),%al
  802a5e:	3c 2d                	cmp    $0x2d,%al
  802a60:	75 0a                	jne    802a6c <strtol+0x4c>
		s++, neg = 1;
  802a62:	ff 45 08             	incl   0x8(%ebp)
  802a65:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802a6c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a70:	74 06                	je     802a78 <strtol+0x58>
  802a72:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802a76:	75 20                	jne    802a98 <strtol+0x78>
  802a78:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7b:	8a 00                	mov    (%eax),%al
  802a7d:	3c 30                	cmp    $0x30,%al
  802a7f:	75 17                	jne    802a98 <strtol+0x78>
  802a81:	8b 45 08             	mov    0x8(%ebp),%eax
  802a84:	40                   	inc    %eax
  802a85:	8a 00                	mov    (%eax),%al
  802a87:	3c 78                	cmp    $0x78,%al
  802a89:	75 0d                	jne    802a98 <strtol+0x78>
		s += 2, base = 16;
  802a8b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802a8f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802a96:	eb 28                	jmp    802ac0 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802a98:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a9c:	75 15                	jne    802ab3 <strtol+0x93>
  802a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa1:	8a 00                	mov    (%eax),%al
  802aa3:	3c 30                	cmp    $0x30,%al
  802aa5:	75 0c                	jne    802ab3 <strtol+0x93>
		s++, base = 8;
  802aa7:	ff 45 08             	incl   0x8(%ebp)
  802aaa:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802ab1:	eb 0d                	jmp    802ac0 <strtol+0xa0>
	else if (base == 0)
  802ab3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ab7:	75 07                	jne    802ac0 <strtol+0xa0>
		base = 10;
  802ab9:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac3:	8a 00                	mov    (%eax),%al
  802ac5:	3c 2f                	cmp    $0x2f,%al
  802ac7:	7e 19                	jle    802ae2 <strtol+0xc2>
  802ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  802acc:	8a 00                	mov    (%eax),%al
  802ace:	3c 39                	cmp    $0x39,%al
  802ad0:	7f 10                	jg     802ae2 <strtol+0xc2>
			dig = *s - '0';
  802ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad5:	8a 00                	mov    (%eax),%al
  802ad7:	0f be c0             	movsbl %al,%eax
  802ada:	83 e8 30             	sub    $0x30,%eax
  802add:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ae0:	eb 42                	jmp    802b24 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802ae2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae5:	8a 00                	mov    (%eax),%al
  802ae7:	3c 60                	cmp    $0x60,%al
  802ae9:	7e 19                	jle    802b04 <strtol+0xe4>
  802aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  802aee:	8a 00                	mov    (%eax),%al
  802af0:	3c 7a                	cmp    $0x7a,%al
  802af2:	7f 10                	jg     802b04 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802af4:	8b 45 08             	mov    0x8(%ebp),%eax
  802af7:	8a 00                	mov    (%eax),%al
  802af9:	0f be c0             	movsbl %al,%eax
  802afc:	83 e8 57             	sub    $0x57,%eax
  802aff:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b02:	eb 20                	jmp    802b24 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b04:	8b 45 08             	mov    0x8(%ebp),%eax
  802b07:	8a 00                	mov    (%eax),%al
  802b09:	3c 40                	cmp    $0x40,%al
  802b0b:	7e 39                	jle    802b46 <strtol+0x126>
  802b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b10:	8a 00                	mov    (%eax),%al
  802b12:	3c 5a                	cmp    $0x5a,%al
  802b14:	7f 30                	jg     802b46 <strtol+0x126>
			dig = *s - 'A' + 10;
  802b16:	8b 45 08             	mov    0x8(%ebp),%eax
  802b19:	8a 00                	mov    (%eax),%al
  802b1b:	0f be c0             	movsbl %al,%eax
  802b1e:	83 e8 37             	sub    $0x37,%eax
  802b21:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802b24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b27:	3b 45 10             	cmp    0x10(%ebp),%eax
  802b2a:	7d 19                	jge    802b45 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802b2c:	ff 45 08             	incl   0x8(%ebp)
  802b2f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b32:	0f af 45 10          	imul   0x10(%ebp),%eax
  802b36:	89 c2                	mov    %eax,%edx
  802b38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b3b:	01 d0                	add    %edx,%eax
  802b3d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802b40:	e9 7b ff ff ff       	jmp    802ac0 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802b45:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802b46:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b4a:	74 08                	je     802b54 <strtol+0x134>
		*endptr = (char *) s;
  802b4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b4f:	8b 55 08             	mov    0x8(%ebp),%edx
  802b52:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802b54:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b58:	74 07                	je     802b61 <strtol+0x141>
  802b5a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5d:	f7 d8                	neg    %eax
  802b5f:	eb 03                	jmp    802b64 <strtol+0x144>
  802b61:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802b64:	c9                   	leave  
  802b65:	c3                   	ret    

00802b66 <ltostr>:

void
ltostr(long value, char *str)
{
  802b66:	55                   	push   %ebp
  802b67:	89 e5                	mov    %esp,%ebp
  802b69:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802b6c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802b73:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802b7a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b7e:	79 13                	jns    802b93 <ltostr+0x2d>
	{
		neg = 1;
  802b80:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802b87:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b8a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802b8d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802b90:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802b93:	8b 45 08             	mov    0x8(%ebp),%eax
  802b96:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802b9b:	99                   	cltd   
  802b9c:	f7 f9                	idiv   %ecx
  802b9e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802ba1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ba4:	8d 50 01             	lea    0x1(%eax),%edx
  802ba7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802baa:	89 c2                	mov    %eax,%edx
  802bac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802baf:	01 d0                	add    %edx,%eax
  802bb1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bb4:	83 c2 30             	add    $0x30,%edx
  802bb7:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802bb9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802bbc:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802bc1:	f7 e9                	imul   %ecx
  802bc3:	c1 fa 02             	sar    $0x2,%edx
  802bc6:	89 c8                	mov    %ecx,%eax
  802bc8:	c1 f8 1f             	sar    $0x1f,%eax
  802bcb:	29 c2                	sub    %eax,%edx
  802bcd:	89 d0                	mov    %edx,%eax
  802bcf:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802bd2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bd6:	75 bb                	jne    802b93 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802bd8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802bdf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802be2:	48                   	dec    %eax
  802be3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802be6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802bea:	74 3d                	je     802c29 <ltostr+0xc3>
		start = 1 ;
  802bec:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802bf3:	eb 34                	jmp    802c29 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802bf5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bfb:	01 d0                	add    %edx,%eax
  802bfd:	8a 00                	mov    (%eax),%al
  802bff:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c02:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c05:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c08:	01 c2                	add    %eax,%edx
  802c0a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c10:	01 c8                	add    %ecx,%eax
  802c12:	8a 00                	mov    (%eax),%al
  802c14:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802c16:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802c19:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c1c:	01 c2                	add    %eax,%edx
  802c1e:	8a 45 eb             	mov    -0x15(%ebp),%al
  802c21:	88 02                	mov    %al,(%edx)
		start++ ;
  802c23:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802c26:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802c29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c2c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c2f:	7c c4                	jl     802bf5 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802c31:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802c34:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c37:	01 d0                	add    %edx,%eax
  802c39:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802c3c:	90                   	nop
  802c3d:	c9                   	leave  
  802c3e:	c3                   	ret    

00802c3f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802c3f:	55                   	push   %ebp
  802c40:	89 e5                	mov    %esp,%ebp
  802c42:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802c45:	ff 75 08             	pushl  0x8(%ebp)
  802c48:	e8 c4 f9 ff ff       	call   802611 <strlen>
  802c4d:	83 c4 04             	add    $0x4,%esp
  802c50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802c53:	ff 75 0c             	pushl  0xc(%ebp)
  802c56:	e8 b6 f9 ff ff       	call   802611 <strlen>
  802c5b:	83 c4 04             	add    $0x4,%esp
  802c5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802c61:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802c68:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c6f:	eb 17                	jmp    802c88 <strcconcat+0x49>
		final[s] = str1[s] ;
  802c71:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c74:	8b 45 10             	mov    0x10(%ebp),%eax
  802c77:	01 c2                	add    %eax,%edx
  802c79:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c7f:	01 c8                	add    %ecx,%eax
  802c81:	8a 00                	mov    (%eax),%al
  802c83:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802c85:	ff 45 fc             	incl   -0x4(%ebp)
  802c88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c8b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c8e:	7c e1                	jl     802c71 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802c90:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802c97:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802c9e:	eb 1f                	jmp    802cbf <strcconcat+0x80>
		final[s++] = str2[i] ;
  802ca0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ca3:	8d 50 01             	lea    0x1(%eax),%edx
  802ca6:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802ca9:	89 c2                	mov    %eax,%edx
  802cab:	8b 45 10             	mov    0x10(%ebp),%eax
  802cae:	01 c2                	add    %eax,%edx
  802cb0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802cb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cb6:	01 c8                	add    %ecx,%eax
  802cb8:	8a 00                	mov    (%eax),%al
  802cba:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802cbc:	ff 45 f8             	incl   -0x8(%ebp)
  802cbf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cc2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802cc5:	7c d9                	jl     802ca0 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802cc7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cca:	8b 45 10             	mov    0x10(%ebp),%eax
  802ccd:	01 d0                	add    %edx,%eax
  802ccf:	c6 00 00             	movb   $0x0,(%eax)
}
  802cd2:	90                   	nop
  802cd3:	c9                   	leave  
  802cd4:	c3                   	ret    

00802cd5 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802cd5:	55                   	push   %ebp
  802cd6:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802cd8:	8b 45 14             	mov    0x14(%ebp),%eax
  802cdb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802ce1:	8b 45 14             	mov    0x14(%ebp),%eax
  802ce4:	8b 00                	mov    (%eax),%eax
  802ce6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ced:	8b 45 10             	mov    0x10(%ebp),%eax
  802cf0:	01 d0                	add    %edx,%eax
  802cf2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802cf8:	eb 0c                	jmp    802d06 <strsplit+0x31>
			*string++ = 0;
  802cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfd:	8d 50 01             	lea    0x1(%eax),%edx
  802d00:	89 55 08             	mov    %edx,0x8(%ebp)
  802d03:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d06:	8b 45 08             	mov    0x8(%ebp),%eax
  802d09:	8a 00                	mov    (%eax),%al
  802d0b:	84 c0                	test   %al,%al
  802d0d:	74 18                	je     802d27 <strsplit+0x52>
  802d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d12:	8a 00                	mov    (%eax),%al
  802d14:	0f be c0             	movsbl %al,%eax
  802d17:	50                   	push   %eax
  802d18:	ff 75 0c             	pushl  0xc(%ebp)
  802d1b:	e8 83 fa ff ff       	call   8027a3 <strchr>
  802d20:	83 c4 08             	add    $0x8,%esp
  802d23:	85 c0                	test   %eax,%eax
  802d25:	75 d3                	jne    802cfa <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802d27:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2a:	8a 00                	mov    (%eax),%al
  802d2c:	84 c0                	test   %al,%al
  802d2e:	74 5a                	je     802d8a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802d30:	8b 45 14             	mov    0x14(%ebp),%eax
  802d33:	8b 00                	mov    (%eax),%eax
  802d35:	83 f8 0f             	cmp    $0xf,%eax
  802d38:	75 07                	jne    802d41 <strsplit+0x6c>
		{
			return 0;
  802d3a:	b8 00 00 00 00       	mov    $0x0,%eax
  802d3f:	eb 66                	jmp    802da7 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802d41:	8b 45 14             	mov    0x14(%ebp),%eax
  802d44:	8b 00                	mov    (%eax),%eax
  802d46:	8d 48 01             	lea    0x1(%eax),%ecx
  802d49:	8b 55 14             	mov    0x14(%ebp),%edx
  802d4c:	89 0a                	mov    %ecx,(%edx)
  802d4e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d55:	8b 45 10             	mov    0x10(%ebp),%eax
  802d58:	01 c2                	add    %eax,%edx
  802d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d5f:	eb 03                	jmp    802d64 <strsplit+0x8f>
			string++;
  802d61:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d64:	8b 45 08             	mov    0x8(%ebp),%eax
  802d67:	8a 00                	mov    (%eax),%al
  802d69:	84 c0                	test   %al,%al
  802d6b:	74 8b                	je     802cf8 <strsplit+0x23>
  802d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d70:	8a 00                	mov    (%eax),%al
  802d72:	0f be c0             	movsbl %al,%eax
  802d75:	50                   	push   %eax
  802d76:	ff 75 0c             	pushl  0xc(%ebp)
  802d79:	e8 25 fa ff ff       	call   8027a3 <strchr>
  802d7e:	83 c4 08             	add    $0x8,%esp
  802d81:	85 c0                	test   %eax,%eax
  802d83:	74 dc                	je     802d61 <strsplit+0x8c>
			string++;
	}
  802d85:	e9 6e ff ff ff       	jmp    802cf8 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802d8a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802d8b:	8b 45 14             	mov    0x14(%ebp),%eax
  802d8e:	8b 00                	mov    (%eax),%eax
  802d90:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d97:	8b 45 10             	mov    0x10(%ebp),%eax
  802d9a:	01 d0                	add    %edx,%eax
  802d9c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802da2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802da7:	c9                   	leave  
  802da8:	c3                   	ret    

00802da9 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802da9:	55                   	push   %ebp
  802daa:	89 e5                	mov    %esp,%ebp
  802dac:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802daf:	8b 45 08             	mov    0x8(%ebp),%eax
  802db2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802db5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802dbc:	eb 4a                	jmp    802e08 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802dbe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc4:	01 c2                	add    %eax,%edx
  802dc6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dcc:	01 c8                	add    %ecx,%eax
  802dce:	8a 00                	mov    (%eax),%al
  802dd0:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802dd2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802dd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd8:	01 d0                	add    %edx,%eax
  802dda:	8a 00                	mov    (%eax),%al
  802ddc:	3c 40                	cmp    $0x40,%al
  802dde:	7e 25                	jle    802e05 <str2lower+0x5c>
  802de0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802de3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de6:	01 d0                	add    %edx,%eax
  802de8:	8a 00                	mov    (%eax),%al
  802dea:	3c 5a                	cmp    $0x5a,%al
  802dec:	7f 17                	jg     802e05 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802dee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802df1:	8b 45 08             	mov    0x8(%ebp),%eax
  802df4:	01 d0                	add    %edx,%eax
  802df6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802df9:	8b 55 08             	mov    0x8(%ebp),%edx
  802dfc:	01 ca                	add    %ecx,%edx
  802dfe:	8a 12                	mov    (%edx),%dl
  802e00:	83 c2 20             	add    $0x20,%edx
  802e03:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e05:	ff 45 fc             	incl   -0x4(%ebp)
  802e08:	ff 75 0c             	pushl  0xc(%ebp)
  802e0b:	e8 01 f8 ff ff       	call   802611 <strlen>
  802e10:	83 c4 04             	add    $0x4,%esp
  802e13:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802e16:	7f a6                	jg     802dbe <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802e18:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e1b:	c9                   	leave  
  802e1c:	c3                   	ret    

00802e1d <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802e1d:	55                   	push   %ebp
  802e1e:	89 e5                	mov    %esp,%ebp
  802e20:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802e23:	a1 10 60 80 00       	mov    0x806010,%eax
  802e28:	85 c0                	test   %eax,%eax
  802e2a:	74 2d                	je     802e59 <uheap_init+0x3c>
	{
		buddy_init();
  802e2c:	e8 38 0d 00 00       	call   803b69 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802e31:	e8 e2 0b 00 00       	call   803a18 <sys_get_uheap_strategy>
  802e36:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802e3b:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802e42:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802e45:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802e4c:	00 00 80 
		__firstTimeFlag = 0;
  802e4f:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802e56:	00 00 00 
	}
}
  802e59:	90                   	nop
  802e5a:	c9                   	leave  
  802e5b:	c3                   	ret    

00802e5c <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802e5c:	55                   	push   %ebp
  802e5d:	89 e5                	mov    %esp,%ebp
  802e5f:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802e62:	8b 45 08             	mov    0x8(%ebp),%eax
  802e65:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802e68:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e6b:	05 00 00 00 80       	add    $0x80000000,%eax
  802e70:	c1 e8 0c             	shr    $0xc,%eax
  802e73:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802e76:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e79:	c9                   	leave  
  802e7a:	c3                   	ret    

00802e7b <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802e7b:	55                   	push   %ebp
  802e7c:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e81:	05 00 00 08 00       	add    $0x80000,%eax
  802e86:	c1 e0 0c             	shl    $0xc,%eax
}
  802e89:	5d                   	pop    %ebp
  802e8a:	c3                   	ret    

00802e8b <uremgap>:

void uremgap(uint32 curgap)
{
  802e8b:	55                   	push   %ebp
  802e8c:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e91:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e98:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e9d:	74 1d                	je     802ebc <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea2:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802ea9:	8b 55 08             	mov    0x8(%ebp),%edx
  802eac:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802eb3:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802eba:	eb 0f                	jmp    802ecb <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  802ebf:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802ec6:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  802ece:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802ed5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802eda:	74 1d                	je     802ef9 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802edc:	8b 45 08             	mov    0x8(%ebp),%eax
  802edf:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802ee6:	8b 55 08             	mov    0x8(%ebp),%edx
  802ee9:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802ef0:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802ef7:	eb 0f                	jmp    802f08 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  802efc:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f03:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802f08:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0b:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802f12:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802f16:	8b 45 08             	mov    0x8(%ebp),%eax
  802f19:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802f20:	00 00 00 a0 
}
  802f24:	90                   	nop
  802f25:	5d                   	pop    %ebp
  802f26:	c3                   	ret    

00802f27 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802f27:	55                   	push   %ebp
  802f28:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802f2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f2d:	8b 55 08             	mov    0x8(%ebp),%edx
  802f30:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802f37:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802f3e:	75 1a                	jne    802f5a <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802f40:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802f46:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f49:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802f50:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f53:	a3 08 60 80 00       	mov    %eax,0x806008
  802f58:	eb 21                	jmp    802f7b <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f5d:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802f64:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f67:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f71:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f74:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802f7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f7e:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f85:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802f8a:	74 16                	je     802fa2 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802f8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f8f:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802f96:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f99:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802fa0:	eb 08                	jmp    802faa <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802fa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fa5:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802faa:	90                   	nop
  802fab:	5d                   	pop    %ebp
  802fac:	c3                   	ret    

00802fad <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802fad:	55                   	push   %ebp
  802fae:	89 e5                	mov    %esp,%ebp
  802fb0:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802fb3:	83 ec 0c             	sub    $0xc,%esp
  802fb6:	68 00 10 00 00       	push   $0x1000
  802fbb:	e8 6a 00 00 00       	call   80302a <malloc>
  802fc0:	83 c4 10             	add    $0x10,%esp
  802fc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802fc6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802fca:	75 07                	jne    802fd3 <create_buddy_space+0x26>
  802fcc:	b8 00 00 00 00       	mov    $0x0,%eax
  802fd1:	eb 22                	jmp    802ff5 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802fd3:	83 ec 0c             	sub    $0xc,%esp
  802fd6:	ff 75 f4             	pushl  -0xc(%ebp)
  802fd9:	e8 7e fe ff ff       	call   802e5c <ugetindex>
  802fde:	83 c4 10             	add    $0x10,%esp
  802fe1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802fe4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe7:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  802fee:	01 00 00 00 
	return va;
  802ff2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802ff5:	c9                   	leave  
  802ff6:	c3                   	ret    

00802ff7 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802ff7:	55                   	push   %ebp
  802ff8:	89 e5                	mov    %esp,%ebp
  802ffa:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802ffd:	ff 75 08             	pushl  0x8(%ebp)
  803000:	e8 57 fe ff ff       	call   802e5c <ugetindex>
  803005:	83 c4 04             	add    $0x4,%esp
  803008:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80300b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80300e:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  803015:	00 00 00 00 
	free(va);
  803019:	83 ec 0c             	sub    $0xc,%esp
  80301c:	ff 75 08             	pushl  0x8(%ebp)
  80301f:	e8 4c 02 00 00       	call   803270 <free>
  803024:	83 c4 10             	add    $0x10,%esp
}
  803027:	90                   	nop
  803028:	c9                   	leave  
  803029:	c3                   	ret    

0080302a <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80302a:	55                   	push   %ebp
  80302b:	89 e5                	mov    %esp,%ebp
  80302d:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803030:	e8 e8 fd ff ff       	call   802e1d <uheap_init>
	if (size == 0) return NULL ;
  803035:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803039:	75 0a                	jne    803045 <malloc+0x1b>
  80303b:	b8 00 00 00 00       	mov    $0x0,%eax
  803040:	e9 29 02 00 00       	jmp    80326e <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  803045:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80304c:	77 13                	ja     803061 <malloc+0x37>
  80304e:	83 ec 0c             	sub    $0xc,%esp
  803051:	ff 75 08             	pushl  0x8(%ebp)
  803054:	e8 ca 0b 00 00       	call   803c23 <alloc_block>
  803059:	83 c4 10             	add    $0x10,%esp
  80305c:	e9 0d 02 00 00       	jmp    80326e <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803061:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803068:	76 0a                	jbe    803074 <malloc+0x4a>
  80306a:	b8 00 00 00 00       	mov    $0x0,%eax
  80306f:	e9 fa 01 00 00       	jmp    80326e <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803074:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80307b:	8b 55 08             	mov    0x8(%ebp),%edx
  80307e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803081:	01 d0                	add    %edx,%eax
  803083:	48                   	dec    %eax
  803084:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803087:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80308a:	ba 00 00 00 00       	mov    $0x0,%edx
  80308f:	f7 75 ec             	divl   -0x14(%ebp)
  803092:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803095:	29 d0                	sub    %edx,%eax
  803097:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80309a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8030a1:	a1 08 60 80 00       	mov    0x806008,%eax
  8030a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8030a9:	eb 4b                	jmp    8030f6 <malloc+0xcc>
	{
		if(usz[cur] == size){
  8030ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ae:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8030b5:	3b 45 08             	cmp    0x8(%ebp),%eax
  8030b8:	75 08                	jne    8030c2 <malloc+0x98>
			mx = cur;
  8030ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8030c0:	eb 3d                	jmp    8030ff <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8030c2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8030c9:	74 18                	je     8030e3 <malloc+0xb9>
  8030cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ce:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8030d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030d8:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8030df:	39 c2                	cmp    %eax,%edx
  8030e1:	73 06                	jae    8030e9 <malloc+0xbf>
  8030e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8030e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ec:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8030f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8030f6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8030fd:	75 ac                	jne    8030ab <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8030ff:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803106:	0f 84 a3 00 00 00    	je     8031af <malloc+0x185>
  80310c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80310f:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803116:	3b 45 08             	cmp    0x8(%ebp),%eax
  803119:	0f 86 90 00 00 00    	jbe    8031af <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80311f:	83 ec 0c             	sub    $0xc,%esp
  803122:	ff 75 f0             	pushl  -0x10(%ebp)
  803125:	e8 51 fd ff ff       	call   802e7b <ugetaddr>
  80312a:	83 c4 10             	add    $0x10,%esp
  80312d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803130:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803133:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80313a:	2b 45 08             	sub    0x8(%ebp),%eax
  80313d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803140:	8b 45 08             	mov    0x8(%ebp),%eax
  803143:	c1 e8 0c             	shr    $0xc,%eax
  803146:	89 c2                	mov    %eax,%edx
  803148:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314b:	01 d0                	add    %edx,%eax
  80314d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803150:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803153:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80315a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80315d:	83 ec 0c             	sub    $0xc,%esp
  803160:	ff 75 f0             	pushl  -0x10(%ebp)
  803163:	e8 23 fd ff ff       	call   802e8b <uremgap>
  803168:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80316b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316e:	8b 55 08             	mov    0x8(%ebp),%edx
  803171:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  803178:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80317b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80317e:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  803185:	83 ec 08             	sub    $0x8,%esp
  803188:	ff 75 dc             	pushl  -0x24(%ebp)
  80318b:	ff 75 d8             	pushl  -0x28(%ebp)
  80318e:	e8 94 fd ff ff       	call   802f27 <uaddgap>
  803193:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803196:	83 ec 08             	sub    $0x8,%esp
  803199:	ff 75 08             	pushl  0x8(%ebp)
  80319c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80319f:	e8 a9 09 00 00       	call   803b4d <sys_allocate_user_mem>
  8031a4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8031a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031aa:	e9 bf 00 00 00       	jmp    80326e <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8031af:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8031b6:	74 51                	je     803209 <malloc+0x1df>
  8031b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031bb:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8031c2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8031c5:	75 42                	jne    803209 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8031c7:	83 ec 0c             	sub    $0xc,%esp
  8031ca:	ff 75 f0             	pushl  -0x10(%ebp)
  8031cd:	e8 a9 fc ff ff       	call   802e7b <ugetaddr>
  8031d2:	83 c4 10             	add    $0x10,%esp
  8031d5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8031d8:	83 ec 0c             	sub    $0xc,%esp
  8031db:	ff 75 f0             	pushl  -0x10(%ebp)
  8031de:	e8 a8 fc ff ff       	call   802e8b <uremgap>
  8031e3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8031e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8031ec:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8031f3:	83 ec 08             	sub    $0x8,%esp
  8031f6:	ff 75 08             	pushl  0x8(%ebp)
  8031f9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8031fc:	e8 4c 09 00 00       	call   803b4d <sys_allocate_user_mem>
  803201:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803204:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803207:	eb 65                	jmp    80326e <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803209:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80320e:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803213:	29 c2                	sub    %eax,%edx
  803215:	89 d0                	mov    %edx,%eax
  803217:	3b 45 08             	cmp    0x8(%ebp),%eax
  80321a:	73 07                	jae    803223 <malloc+0x1f9>
  80321c:	b8 00 00 00 00       	mov    $0x0,%eax
  803221:	eb 4b                	jmp    80326e <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  803223:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803228:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80322b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80322e:	83 ec 0c             	sub    $0xc,%esp
  803231:	50                   	push   %eax
  803232:	e8 25 fc ff ff       	call   802e5c <ugetindex>
  803237:	83 c4 10             	add    $0x10,%esp
  80323a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80323d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803240:	8b 55 08             	mov    0x8(%ebp),%edx
  803243:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  80324a:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  803250:	8b 45 08             	mov    0x8(%ebp),%eax
  803253:	01 d0                	add    %edx,%eax
  803255:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  80325a:	83 ec 08             	sub    $0x8,%esp
  80325d:	ff 75 08             	pushl  0x8(%ebp)
  803260:	ff 75 d0             	pushl  -0x30(%ebp)
  803263:	e8 e5 08 00 00       	call   803b4d <sys_allocate_user_mem>
  803268:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80326b:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80326e:	c9                   	leave  
  80326f:	c3                   	ret    

00803270 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803270:	55                   	push   %ebp
  803271:	89 e5                	mov    %esp,%ebp
  803273:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803276:	8b 45 08             	mov    0x8(%ebp),%eax
  803279:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80327c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80327f:	85 c0                	test   %eax,%eax
  803281:	0f 89 fd 01 00 00    	jns    803484 <free+0x214>
  803287:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80328c:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80328f:	0f 83 ef 01 00 00    	jae    803484 <free+0x214>
  803295:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803299:	0f 84 e5 01 00 00    	je     803484 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80329f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a2:	50                   	push   %eax
  8032a3:	e8 b4 fb ff ff       	call   802e5c <ugetindex>
  8032a8:	83 c4 04             	add    $0x4,%esp
  8032ab:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8032ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032b1:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  8032b8:	85 c0                	test   %eax,%eax
  8032ba:	74 13                	je     8032cf <free+0x5f>
		free_block(virtual_address);
  8032bc:	83 ec 0c             	sub    $0xc,%esp
  8032bf:	ff 75 08             	pushl  0x8(%ebp)
  8032c2:	e8 12 0e 00 00       	call   8040d9 <free_block>
  8032c7:	83 c4 10             	add    $0x10,%esp
		return;
  8032ca:	e9 b9 01 00 00       	jmp    803488 <free+0x218>
	}
	uint32 size = usz[index];
  8032cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032d2:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032d9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8032dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032df:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8032e2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8032e9:	a1 08 60 80 00       	mov    0x806008,%eax
  8032ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8032f1:	eb 1b                	jmp    80330e <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8032f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032f6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8032f9:	73 1e                	jae    803319 <free+0xa9>
  8032fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803301:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803304:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80330b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80330e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803315:	75 dc                	jne    8032f3 <free+0x83>
  803317:	eb 01                	jmp    80331a <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803319:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80331a:	83 ec 08             	sub    $0x8,%esp
  80331d:	ff 75 e0             	pushl  -0x20(%ebp)
  803320:	ff 75 f0             	pushl  -0x10(%ebp)
  803323:	e8 ff fb ff ff       	call   802f27 <uaddgap>
  803328:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80332b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80332e:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803335:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803338:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80333b:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803342:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  803345:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80334c:	74 55                	je     8033a3 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80334e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803351:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803358:	c1 e8 0c             	shr    $0xc,%eax
  80335b:	89 c2                	mov    %eax,%edx
  80335d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803360:	01 d0                	add    %edx,%eax
  803362:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803365:	75 3c                	jne    8033a3 <free+0x133>
			usz[cur] += usz[nxt];
  803367:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80336a:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803371:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803374:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80337b:	01 c2                	add    %eax,%edx
  80337d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803380:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  803387:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80338a:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803391:	00 00 00 00 
			uremgap(nxt);
  803395:	83 ec 0c             	sub    $0xc,%esp
  803398:	ff 75 dc             	pushl  -0x24(%ebp)
  80339b:	e8 eb fa ff ff       	call   802e8b <uremgap>
  8033a0:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8033a3:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8033aa:	74 5b                	je     803407 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8033ac:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033af:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033b6:	c1 e8 0c             	shr    $0xc,%eax
  8033b9:	89 c2                	mov    %eax,%edx
  8033bb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033be:	01 d0                	add    %edx,%eax
  8033c0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8033c3:	75 42                	jne    803407 <free+0x197>
			usz[prv] += usz[cur];
  8033c5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033c8:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8033cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033d2:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8033d9:	01 c2                	add    %eax,%edx
  8033db:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033de:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  8033e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033e8:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8033ef:	00 00 00 00 
			uremgap(cur);
  8033f3:	83 ec 0c             	sub    $0xc,%esp
  8033f6:	ff 75 e0             	pushl  -0x20(%ebp)
  8033f9:	e8 8d fa ff ff       	call   802e8b <uremgap>
  8033fe:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803401:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803404:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803407:	83 ec 08             	sub    $0x8,%esp
  80340a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80340d:	ff 75 ec             	pushl  -0x14(%ebp)
  803410:	e8 1c 07 00 00       	call   803b31 <sys_free_user_mem>
  803415:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803418:	eb 5c                	jmp    803476 <free+0x206>
		uint32 tmp = ULastGap;
  80341a:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80341f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803422:	83 ec 0c             	sub    $0xc,%esp
  803425:	ff 75 d4             	pushl  -0x2c(%ebp)
  803428:	e8 4e fa ff ff       	call   802e7b <ugetaddr>
  80342d:	83 c4 10             	add    $0x10,%esp
  803430:	89 c2                	mov    %eax,%edx
  803432:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803435:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80343c:	01 c2                	add    %eax,%edx
  80343e:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803443:	39 c2                	cmp    %eax,%edx
  803445:	75 40                	jne    803487 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803447:	83 ec 0c             	sub    $0xc,%esp
  80344a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80344d:	e8 29 fa ff ff       	call   802e7b <ugetaddr>
  803452:	83 c4 10             	add    $0x10,%esp
  803455:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  80345a:	83 ec 0c             	sub    $0xc,%esp
  80345d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803460:	e8 26 fa ff ff       	call   802e8b <uremgap>
  803465:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  803468:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80346b:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803472:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803476:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80347b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803480:	75 98                	jne    80341a <free+0x1aa>
  803482:	eb 04                	jmp    803488 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803484:	90                   	nop
  803485:	eb 01                	jmp    803488 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803487:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  803488:	c9                   	leave  
  803489:	c3                   	ret    

0080348a <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80348a:	55                   	push   %ebp
  80348b:	89 e5                	mov    %esp,%ebp
  80348d:	83 ec 38             	sub    $0x38,%esp
  803490:	8b 45 10             	mov    0x10(%ebp),%eax
  803493:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803496:	e8 82 f9 ff ff       	call   802e1d <uheap_init>
	if (size == 0) return NULL ;
  80349b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80349f:	75 0a                	jne    8034ab <smalloc+0x21>
  8034a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8034a6:	e9 87 00 00 00       	jmp    803532 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8034ab:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8034b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8034b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034b8:	01 d0                	add    %edx,%eax
  8034ba:	48                   	dec    %eax
  8034bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8034be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034c1:	ba 00 00 00 00       	mov    $0x0,%edx
  8034c6:	f7 75 f4             	divl   -0xc(%ebp)
  8034c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034cc:	29 d0                	sub    %edx,%eax
  8034ce:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8034d1:	83 ec 0c             	sub    $0xc,%esp
  8034d4:	ff 75 ec             	pushl  -0x14(%ebp)
  8034d7:	e8 4e fb ff ff       	call   80302a <malloc>
  8034dc:	83 c4 10             	add    $0x10,%esp
  8034df:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8034e2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8034e6:	75 07                	jne    8034ef <smalloc+0x65>
  8034e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8034ed:	eb 43                	jmp    803532 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8034ef:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8034f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8034f6:	50                   	push   %eax
  8034f7:	ff 75 0c             	pushl  0xc(%ebp)
  8034fa:	ff 75 08             	pushl  0x8(%ebp)
  8034fd:	e8 eb 02 00 00       	call   8037ed <sys_create_shared_object>
  803502:	83 c4 10             	add    $0x10,%esp
  803505:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803508:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80350c:	74 0c                	je     80351a <smalloc+0x90>
  80350e:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803512:	74 06                	je     80351a <smalloc+0x90>
  803514:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803518:	75 15                	jne    80352f <smalloc+0xa5>
		free(va);
  80351a:	83 ec 0c             	sub    $0xc,%esp
  80351d:	ff 75 e8             	pushl  -0x18(%ebp)
  803520:	e8 4b fd ff ff       	call   803270 <free>
  803525:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803528:	b8 00 00 00 00       	mov    $0x0,%eax
  80352d:	eb 03                	jmp    803532 <smalloc+0xa8>
	}
	return va;
  80352f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803532:	c9                   	leave  
  803533:	c3                   	ret    

00803534 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803534:	55                   	push   %ebp
  803535:	89 e5                	mov    %esp,%ebp
  803537:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80353a:	e8 de f8 ff ff       	call   802e1d <uheap_init>
	//==============================================================
	int size = 0;
  80353f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  803546:	8b 45 08             	mov    0x8(%ebp),%eax
  803549:	83 ec 04             	sub    $0x4,%esp
  80354c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80354f:	52                   	push   %edx
  803550:	ff 75 0c             	pushl  0xc(%ebp)
  803553:	50                   	push   %eax
  803554:	e8 be 02 00 00       	call   803817 <sys_get_share_info>
  803559:	83 c4 10             	add    $0x10,%esp
  80355c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80355f:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803563:	75 07                	jne    80356c <sget+0x38>
  803565:	b8 00 00 00 00       	mov    $0x0,%eax
  80356a:	eb 6b                	jmp    8035d7 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80356c:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803573:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803576:	89 c2                	mov    %eax,%edx
  803578:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80357b:	01 d0                	add    %edx,%eax
  80357d:	48                   	dec    %eax
  80357e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803581:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803584:	ba 00 00 00 00       	mov    $0x0,%edx
  803589:	f7 75 f0             	divl   -0x10(%ebp)
  80358c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80358f:	29 d0                	sub    %edx,%eax
  803591:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803594:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803597:	83 ec 0c             	sub    $0xc,%esp
  80359a:	50                   	push   %eax
  80359b:	e8 8a fa ff ff       	call   80302a <malloc>
  8035a0:	83 c4 10             	add    $0x10,%esp
  8035a3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8035a6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8035aa:	75 07                	jne    8035b3 <sget+0x7f>
  8035ac:	b8 00 00 00 00       	mov    $0x0,%eax
  8035b1:	eb 24                	jmp    8035d7 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8035b3:	83 ec 08             	sub    $0x8,%esp
  8035b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8035b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8035bc:	e8 74 02 00 00       	call   803835 <sys_get_shared_object>
  8035c1:	83 c4 10             	add    $0x10,%esp
  8035c4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8035c7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8035cb:	75 05                	jne    8035d2 <sget+0x9e>
  8035cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035d0:	eb 05                	jmp    8035d7 <sget+0xa3>
	else return NULL;
  8035d2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8035d7:	c9                   	leave  
  8035d8:	c3                   	ret    

008035d9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8035d9:	55                   	push   %ebp
  8035da:	89 e5                	mov    %esp,%ebp
  8035dc:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8035df:	83 ec 04             	sub    $0x4,%esp
  8035e2:	68 c8 57 80 00       	push   $0x8057c8
  8035e7:	68 0b 01 00 00       	push   $0x10b
  8035ec:	68 ec 57 80 00       	push   $0x8057ec
  8035f1:	e8 74 e6 ff ff       	call   801c6a <_panic>

008035f6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8035f6:	55                   	push   %ebp
  8035f7:	89 e5                	mov    %esp,%ebp
  8035f9:	57                   	push   %edi
  8035fa:	56                   	push   %esi
  8035fb:	53                   	push   %ebx
  8035fc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8035ff:	8b 45 08             	mov    0x8(%ebp),%eax
  803602:	8b 55 0c             	mov    0xc(%ebp),%edx
  803605:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803608:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80360b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80360e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803611:	cd 30                	int    $0x30
  803613:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803616:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803619:	83 c4 10             	add    $0x10,%esp
  80361c:	5b                   	pop    %ebx
  80361d:	5e                   	pop    %esi
  80361e:	5f                   	pop    %edi
  80361f:	5d                   	pop    %ebp
  803620:	c3                   	ret    

00803621 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803621:	55                   	push   %ebp
  803622:	89 e5                	mov    %esp,%ebp
  803624:	83 ec 04             	sub    $0x4,%esp
  803627:	8b 45 10             	mov    0x10(%ebp),%eax
  80362a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80362d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803630:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803634:	8b 45 08             	mov    0x8(%ebp),%eax
  803637:	6a 00                	push   $0x0
  803639:	51                   	push   %ecx
  80363a:	52                   	push   %edx
  80363b:	ff 75 0c             	pushl  0xc(%ebp)
  80363e:	50                   	push   %eax
  80363f:	6a 00                	push   $0x0
  803641:	e8 b0 ff ff ff       	call   8035f6 <syscall>
  803646:	83 c4 18             	add    $0x18,%esp
}
  803649:	90                   	nop
  80364a:	c9                   	leave  
  80364b:	c3                   	ret    

0080364c <sys_cgetc>:

int
sys_cgetc(void)
{
  80364c:	55                   	push   %ebp
  80364d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80364f:	6a 00                	push   $0x0
  803651:	6a 00                	push   $0x0
  803653:	6a 00                	push   $0x0
  803655:	6a 00                	push   $0x0
  803657:	6a 00                	push   $0x0
  803659:	6a 02                	push   $0x2
  80365b:	e8 96 ff ff ff       	call   8035f6 <syscall>
  803660:	83 c4 18             	add    $0x18,%esp
}
  803663:	c9                   	leave  
  803664:	c3                   	ret    

00803665 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803665:	55                   	push   %ebp
  803666:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803668:	6a 00                	push   $0x0
  80366a:	6a 00                	push   $0x0
  80366c:	6a 00                	push   $0x0
  80366e:	6a 00                	push   $0x0
  803670:	6a 00                	push   $0x0
  803672:	6a 03                	push   $0x3
  803674:	e8 7d ff ff ff       	call   8035f6 <syscall>
  803679:	83 c4 18             	add    $0x18,%esp
}
  80367c:	90                   	nop
  80367d:	c9                   	leave  
  80367e:	c3                   	ret    

0080367f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80367f:	55                   	push   %ebp
  803680:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803682:	6a 00                	push   $0x0
  803684:	6a 00                	push   $0x0
  803686:	6a 00                	push   $0x0
  803688:	6a 00                	push   $0x0
  80368a:	6a 00                	push   $0x0
  80368c:	6a 04                	push   $0x4
  80368e:	e8 63 ff ff ff       	call   8035f6 <syscall>
  803693:	83 c4 18             	add    $0x18,%esp
}
  803696:	90                   	nop
  803697:	c9                   	leave  
  803698:	c3                   	ret    

00803699 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803699:	55                   	push   %ebp
  80369a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80369c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80369f:	8b 45 08             	mov    0x8(%ebp),%eax
  8036a2:	6a 00                	push   $0x0
  8036a4:	6a 00                	push   $0x0
  8036a6:	6a 00                	push   $0x0
  8036a8:	52                   	push   %edx
  8036a9:	50                   	push   %eax
  8036aa:	6a 08                	push   $0x8
  8036ac:	e8 45 ff ff ff       	call   8035f6 <syscall>
  8036b1:	83 c4 18             	add    $0x18,%esp
}
  8036b4:	c9                   	leave  
  8036b5:	c3                   	ret    

008036b6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8036b6:	55                   	push   %ebp
  8036b7:	89 e5                	mov    %esp,%ebp
  8036b9:	56                   	push   %esi
  8036ba:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8036bb:	8b 75 18             	mov    0x18(%ebp),%esi
  8036be:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8036c1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8036c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8036ca:	56                   	push   %esi
  8036cb:	53                   	push   %ebx
  8036cc:	51                   	push   %ecx
  8036cd:	52                   	push   %edx
  8036ce:	50                   	push   %eax
  8036cf:	6a 09                	push   $0x9
  8036d1:	e8 20 ff ff ff       	call   8035f6 <syscall>
  8036d6:	83 c4 18             	add    $0x18,%esp
}
  8036d9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8036dc:	5b                   	pop    %ebx
  8036dd:	5e                   	pop    %esi
  8036de:	5d                   	pop    %ebp
  8036df:	c3                   	ret    

008036e0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8036e0:	55                   	push   %ebp
  8036e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8036e3:	6a 00                	push   $0x0
  8036e5:	6a 00                	push   $0x0
  8036e7:	6a 00                	push   $0x0
  8036e9:	6a 00                	push   $0x0
  8036eb:	ff 75 08             	pushl  0x8(%ebp)
  8036ee:	6a 0a                	push   $0xa
  8036f0:	e8 01 ff ff ff       	call   8035f6 <syscall>
  8036f5:	83 c4 18             	add    $0x18,%esp
}
  8036f8:	c9                   	leave  
  8036f9:	c3                   	ret    

008036fa <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8036fa:	55                   	push   %ebp
  8036fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8036fd:	6a 00                	push   $0x0
  8036ff:	6a 00                	push   $0x0
  803701:	6a 00                	push   $0x0
  803703:	ff 75 0c             	pushl  0xc(%ebp)
  803706:	ff 75 08             	pushl  0x8(%ebp)
  803709:	6a 0b                	push   $0xb
  80370b:	e8 e6 fe ff ff       	call   8035f6 <syscall>
  803710:	83 c4 18             	add    $0x18,%esp
}
  803713:	c9                   	leave  
  803714:	c3                   	ret    

00803715 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803715:	55                   	push   %ebp
  803716:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803718:	6a 00                	push   $0x0
  80371a:	6a 00                	push   $0x0
  80371c:	6a 00                	push   $0x0
  80371e:	6a 00                	push   $0x0
  803720:	6a 00                	push   $0x0
  803722:	6a 0c                	push   $0xc
  803724:	e8 cd fe ff ff       	call   8035f6 <syscall>
  803729:	83 c4 18             	add    $0x18,%esp
}
  80372c:	c9                   	leave  
  80372d:	c3                   	ret    

0080372e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80372e:	55                   	push   %ebp
  80372f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803731:	6a 00                	push   $0x0
  803733:	6a 00                	push   $0x0
  803735:	6a 00                	push   $0x0
  803737:	6a 00                	push   $0x0
  803739:	6a 00                	push   $0x0
  80373b:	6a 0d                	push   $0xd
  80373d:	e8 b4 fe ff ff       	call   8035f6 <syscall>
  803742:	83 c4 18             	add    $0x18,%esp
}
  803745:	c9                   	leave  
  803746:	c3                   	ret    

00803747 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803747:	55                   	push   %ebp
  803748:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80374a:	6a 00                	push   $0x0
  80374c:	6a 00                	push   $0x0
  80374e:	6a 00                	push   $0x0
  803750:	6a 00                	push   $0x0
  803752:	6a 00                	push   $0x0
  803754:	6a 0e                	push   $0xe
  803756:	e8 9b fe ff ff       	call   8035f6 <syscall>
  80375b:	83 c4 18             	add    $0x18,%esp
}
  80375e:	c9                   	leave  
  80375f:	c3                   	ret    

00803760 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803760:	55                   	push   %ebp
  803761:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803763:	6a 00                	push   $0x0
  803765:	6a 00                	push   $0x0
  803767:	6a 00                	push   $0x0
  803769:	6a 00                	push   $0x0
  80376b:	6a 00                	push   $0x0
  80376d:	6a 0f                	push   $0xf
  80376f:	e8 82 fe ff ff       	call   8035f6 <syscall>
  803774:	83 c4 18             	add    $0x18,%esp
}
  803777:	c9                   	leave  
  803778:	c3                   	ret    

00803779 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803779:	55                   	push   %ebp
  80377a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80377c:	6a 00                	push   $0x0
  80377e:	6a 00                	push   $0x0
  803780:	6a 00                	push   $0x0
  803782:	6a 00                	push   $0x0
  803784:	ff 75 08             	pushl  0x8(%ebp)
  803787:	6a 10                	push   $0x10
  803789:	e8 68 fe ff ff       	call   8035f6 <syscall>
  80378e:	83 c4 18             	add    $0x18,%esp
}
  803791:	c9                   	leave  
  803792:	c3                   	ret    

00803793 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803793:	55                   	push   %ebp
  803794:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803796:	6a 00                	push   $0x0
  803798:	6a 00                	push   $0x0
  80379a:	6a 00                	push   $0x0
  80379c:	6a 00                	push   $0x0
  80379e:	6a 00                	push   $0x0
  8037a0:	6a 11                	push   $0x11
  8037a2:	e8 4f fe ff ff       	call   8035f6 <syscall>
  8037a7:	83 c4 18             	add    $0x18,%esp
}
  8037aa:	90                   	nop
  8037ab:	c9                   	leave  
  8037ac:	c3                   	ret    

008037ad <sys_cputc>:

void
sys_cputc(const char c)
{
  8037ad:	55                   	push   %ebp
  8037ae:	89 e5                	mov    %esp,%ebp
  8037b0:	83 ec 04             	sub    $0x4,%esp
  8037b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8037b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8037b9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8037bd:	6a 00                	push   $0x0
  8037bf:	6a 00                	push   $0x0
  8037c1:	6a 00                	push   $0x0
  8037c3:	6a 00                	push   $0x0
  8037c5:	50                   	push   %eax
  8037c6:	6a 01                	push   $0x1
  8037c8:	e8 29 fe ff ff       	call   8035f6 <syscall>
  8037cd:	83 c4 18             	add    $0x18,%esp
}
  8037d0:	90                   	nop
  8037d1:	c9                   	leave  
  8037d2:	c3                   	ret    

008037d3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8037d3:	55                   	push   %ebp
  8037d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8037d6:	6a 00                	push   $0x0
  8037d8:	6a 00                	push   $0x0
  8037da:	6a 00                	push   $0x0
  8037dc:	6a 00                	push   $0x0
  8037de:	6a 00                	push   $0x0
  8037e0:	6a 14                	push   $0x14
  8037e2:	e8 0f fe ff ff       	call   8035f6 <syscall>
  8037e7:	83 c4 18             	add    $0x18,%esp
}
  8037ea:	90                   	nop
  8037eb:	c9                   	leave  
  8037ec:	c3                   	ret    

008037ed <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8037ed:	55                   	push   %ebp
  8037ee:	89 e5                	mov    %esp,%ebp
  8037f0:	83 ec 04             	sub    $0x4,%esp
  8037f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8037f6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8037f9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8037fc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803800:	8b 45 08             	mov    0x8(%ebp),%eax
  803803:	6a 00                	push   $0x0
  803805:	51                   	push   %ecx
  803806:	52                   	push   %edx
  803807:	ff 75 0c             	pushl  0xc(%ebp)
  80380a:	50                   	push   %eax
  80380b:	6a 15                	push   $0x15
  80380d:	e8 e4 fd ff ff       	call   8035f6 <syscall>
  803812:	83 c4 18             	add    $0x18,%esp
}
  803815:	c9                   	leave  
  803816:	c3                   	ret    

00803817 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803817:	55                   	push   %ebp
  803818:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80381a:	8b 55 10             	mov    0x10(%ebp),%edx
  80381d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803820:	6a 00                	push   $0x0
  803822:	6a 00                	push   $0x0
  803824:	52                   	push   %edx
  803825:	50                   	push   %eax
  803826:	ff 75 08             	pushl  0x8(%ebp)
  803829:	6a 16                	push   $0x16
  80382b:	e8 c6 fd ff ff       	call   8035f6 <syscall>
  803830:	83 c4 18             	add    $0x18,%esp
}
  803833:	c9                   	leave  
  803834:	c3                   	ret    

00803835 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803835:	55                   	push   %ebp
  803836:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803838:	8b 55 0c             	mov    0xc(%ebp),%edx
  80383b:	8b 45 08             	mov    0x8(%ebp),%eax
  80383e:	6a 00                	push   $0x0
  803840:	6a 00                	push   $0x0
  803842:	6a 00                	push   $0x0
  803844:	52                   	push   %edx
  803845:	50                   	push   %eax
  803846:	6a 17                	push   $0x17
  803848:	e8 a9 fd ff ff       	call   8035f6 <syscall>
  80384d:	83 c4 18             	add    $0x18,%esp
}
  803850:	c9                   	leave  
  803851:	c3                   	ret    

00803852 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803852:	55                   	push   %ebp
  803853:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803855:	8b 55 0c             	mov    0xc(%ebp),%edx
  803858:	8b 45 08             	mov    0x8(%ebp),%eax
  80385b:	6a 00                	push   $0x0
  80385d:	6a 00                	push   $0x0
  80385f:	6a 00                	push   $0x0
  803861:	52                   	push   %edx
  803862:	50                   	push   %eax
  803863:	6a 18                	push   $0x18
  803865:	e8 8c fd ff ff       	call   8035f6 <syscall>
  80386a:	83 c4 18             	add    $0x18,%esp
}
  80386d:	c9                   	leave  
  80386e:	c3                   	ret    

0080386f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80386f:	55                   	push   %ebp
  803870:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803872:	8b 45 08             	mov    0x8(%ebp),%eax
  803875:	6a 00                	push   $0x0
  803877:	ff 75 14             	pushl  0x14(%ebp)
  80387a:	ff 75 10             	pushl  0x10(%ebp)
  80387d:	ff 75 0c             	pushl  0xc(%ebp)
  803880:	50                   	push   %eax
  803881:	6a 19                	push   $0x19
  803883:	e8 6e fd ff ff       	call   8035f6 <syscall>
  803888:	83 c4 18             	add    $0x18,%esp
}
  80388b:	c9                   	leave  
  80388c:	c3                   	ret    

0080388d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80388d:	55                   	push   %ebp
  80388e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803890:	8b 45 08             	mov    0x8(%ebp),%eax
  803893:	6a 00                	push   $0x0
  803895:	6a 00                	push   $0x0
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	50                   	push   %eax
  80389c:	6a 1a                	push   $0x1a
  80389e:	e8 53 fd ff ff       	call   8035f6 <syscall>
  8038a3:	83 c4 18             	add    $0x18,%esp
}
  8038a6:	90                   	nop
  8038a7:	c9                   	leave  
  8038a8:	c3                   	ret    

008038a9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8038a9:	55                   	push   %ebp
  8038aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8038ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8038af:	6a 00                	push   $0x0
  8038b1:	6a 00                	push   $0x0
  8038b3:	6a 00                	push   $0x0
  8038b5:	6a 00                	push   $0x0
  8038b7:	50                   	push   %eax
  8038b8:	6a 1b                	push   $0x1b
  8038ba:	e8 37 fd ff ff       	call   8035f6 <syscall>
  8038bf:	83 c4 18             	add    $0x18,%esp
}
  8038c2:	c9                   	leave  
  8038c3:	c3                   	ret    

008038c4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8038c4:	55                   	push   %ebp
  8038c5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8038c7:	6a 00                	push   $0x0
  8038c9:	6a 00                	push   $0x0
  8038cb:	6a 00                	push   $0x0
  8038cd:	6a 00                	push   $0x0
  8038cf:	6a 00                	push   $0x0
  8038d1:	6a 05                	push   $0x5
  8038d3:	e8 1e fd ff ff       	call   8035f6 <syscall>
  8038d8:	83 c4 18             	add    $0x18,%esp
}
  8038db:	c9                   	leave  
  8038dc:	c3                   	ret    

008038dd <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8038dd:	55                   	push   %ebp
  8038de:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8038e0:	6a 00                	push   $0x0
  8038e2:	6a 00                	push   $0x0
  8038e4:	6a 00                	push   $0x0
  8038e6:	6a 00                	push   $0x0
  8038e8:	6a 00                	push   $0x0
  8038ea:	6a 06                	push   $0x6
  8038ec:	e8 05 fd ff ff       	call   8035f6 <syscall>
  8038f1:	83 c4 18             	add    $0x18,%esp
}
  8038f4:	c9                   	leave  
  8038f5:	c3                   	ret    

008038f6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8038f6:	55                   	push   %ebp
  8038f7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8038f9:	6a 00                	push   $0x0
  8038fb:	6a 00                	push   $0x0
  8038fd:	6a 00                	push   $0x0
  8038ff:	6a 00                	push   $0x0
  803901:	6a 00                	push   $0x0
  803903:	6a 07                	push   $0x7
  803905:	e8 ec fc ff ff       	call   8035f6 <syscall>
  80390a:	83 c4 18             	add    $0x18,%esp
}
  80390d:	c9                   	leave  
  80390e:	c3                   	ret    

0080390f <sys_exit_env>:


void sys_exit_env(void)
{
  80390f:	55                   	push   %ebp
  803910:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803912:	6a 00                	push   $0x0
  803914:	6a 00                	push   $0x0
  803916:	6a 00                	push   $0x0
  803918:	6a 00                	push   $0x0
  80391a:	6a 00                	push   $0x0
  80391c:	6a 1c                	push   $0x1c
  80391e:	e8 d3 fc ff ff       	call   8035f6 <syscall>
  803923:	83 c4 18             	add    $0x18,%esp
}
  803926:	90                   	nop
  803927:	c9                   	leave  
  803928:	c3                   	ret    

00803929 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803929:	55                   	push   %ebp
  80392a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80392c:	6a 00                	push   $0x0
  80392e:	6a 00                	push   $0x0
  803930:	ff 75 10             	pushl  0x10(%ebp)
  803933:	ff 75 0c             	pushl  0xc(%ebp)
  803936:	ff 75 08             	pushl  0x8(%ebp)
  803939:	6a 13                	push   $0x13
  80393b:	e8 b6 fc ff ff       	call   8035f6 <syscall>
  803940:	83 c4 18             	add    $0x18,%esp
	return ;
  803943:	90                   	nop
}
  803944:	c9                   	leave  
  803945:	c3                   	ret    

00803946 <sys_rcr2>:
uint32 sys_rcr2()
{
  803946:	55                   	push   %ebp
  803947:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803949:	6a 00                	push   $0x0
  80394b:	6a 00                	push   $0x0
  80394d:	6a 00                	push   $0x0
  80394f:	6a 00                	push   $0x0
  803951:	6a 00                	push   $0x0
  803953:	6a 1e                	push   $0x1e
  803955:	e8 9c fc ff ff       	call   8035f6 <syscall>
  80395a:	83 c4 18             	add    $0x18,%esp
}
  80395d:	c9                   	leave  
  80395e:	c3                   	ret    

0080395f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80395f:	55                   	push   %ebp
  803960:	89 e5                	mov    %esp,%ebp
  803962:	83 ec 04             	sub    $0x4,%esp
  803965:	8b 45 08             	mov    0x8(%ebp),%eax
  803968:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80396b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80396f:	6a 00                	push   $0x0
  803971:	6a 00                	push   $0x0
  803973:	6a 00                	push   $0x0
  803975:	6a 00                	push   $0x0
  803977:	50                   	push   %eax
  803978:	6a 1f                	push   $0x1f
  80397a:	e8 77 fc ff ff       	call   8035f6 <syscall>
  80397f:	83 c4 18             	add    $0x18,%esp
	return ;
  803982:	90                   	nop
}
  803983:	c9                   	leave  
  803984:	c3                   	ret    

00803985 <rsttst>:
void rsttst()
{
  803985:	55                   	push   %ebp
  803986:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803988:	6a 00                	push   $0x0
  80398a:	6a 00                	push   $0x0
  80398c:	6a 00                	push   $0x0
  80398e:	6a 00                	push   $0x0
  803990:	6a 00                	push   $0x0
  803992:	6a 21                	push   $0x21
  803994:	e8 5d fc ff ff       	call   8035f6 <syscall>
  803999:	83 c4 18             	add    $0x18,%esp
	return ;
  80399c:	90                   	nop
}
  80399d:	c9                   	leave  
  80399e:	c3                   	ret    

0080399f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80399f:	55                   	push   %ebp
  8039a0:	89 e5                	mov    %esp,%ebp
  8039a2:	83 ec 04             	sub    $0x4,%esp
  8039a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8039a8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8039ab:	8b 55 18             	mov    0x18(%ebp),%edx
  8039ae:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8039b2:	52                   	push   %edx
  8039b3:	50                   	push   %eax
  8039b4:	ff 75 10             	pushl  0x10(%ebp)
  8039b7:	ff 75 0c             	pushl  0xc(%ebp)
  8039ba:	ff 75 08             	pushl  0x8(%ebp)
  8039bd:	6a 20                	push   $0x20
  8039bf:	e8 32 fc ff ff       	call   8035f6 <syscall>
  8039c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8039c7:	90                   	nop
}
  8039c8:	c9                   	leave  
  8039c9:	c3                   	ret    

008039ca <chktst>:
void chktst(uint32 n)
{
  8039ca:	55                   	push   %ebp
  8039cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8039cd:	6a 00                	push   $0x0
  8039cf:	6a 00                	push   $0x0
  8039d1:	6a 00                	push   $0x0
  8039d3:	6a 00                	push   $0x0
  8039d5:	ff 75 08             	pushl  0x8(%ebp)
  8039d8:	6a 22                	push   $0x22
  8039da:	e8 17 fc ff ff       	call   8035f6 <syscall>
  8039df:	83 c4 18             	add    $0x18,%esp
	return ;
  8039e2:	90                   	nop
}
  8039e3:	c9                   	leave  
  8039e4:	c3                   	ret    

008039e5 <inctst>:

void inctst()
{
  8039e5:	55                   	push   %ebp
  8039e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8039e8:	6a 00                	push   $0x0
  8039ea:	6a 00                	push   $0x0
  8039ec:	6a 00                	push   $0x0
  8039ee:	6a 00                	push   $0x0
  8039f0:	6a 00                	push   $0x0
  8039f2:	6a 23                	push   $0x23
  8039f4:	e8 fd fb ff ff       	call   8035f6 <syscall>
  8039f9:	83 c4 18             	add    $0x18,%esp
	return ;
  8039fc:	90                   	nop
}
  8039fd:	c9                   	leave  
  8039fe:	c3                   	ret    

008039ff <gettst>:
uint32 gettst()
{
  8039ff:	55                   	push   %ebp
  803a00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803a02:	6a 00                	push   $0x0
  803a04:	6a 00                	push   $0x0
  803a06:	6a 00                	push   $0x0
  803a08:	6a 00                	push   $0x0
  803a0a:	6a 00                	push   $0x0
  803a0c:	6a 24                	push   $0x24
  803a0e:	e8 e3 fb ff ff       	call   8035f6 <syscall>
  803a13:	83 c4 18             	add    $0x18,%esp
}
  803a16:	c9                   	leave  
  803a17:	c3                   	ret    

00803a18 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803a18:	55                   	push   %ebp
  803a19:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803a1b:	6a 00                	push   $0x0
  803a1d:	6a 00                	push   $0x0
  803a1f:	6a 00                	push   $0x0
  803a21:	6a 00                	push   $0x0
  803a23:	6a 00                	push   $0x0
  803a25:	6a 25                	push   $0x25
  803a27:	e8 ca fb ff ff       	call   8035f6 <syscall>
  803a2c:	83 c4 18             	add    $0x18,%esp
  803a2f:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803a34:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803a39:	c9                   	leave  
  803a3a:	c3                   	ret    

00803a3b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803a3b:	55                   	push   %ebp
  803a3c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  803a41:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803a46:	6a 00                	push   $0x0
  803a48:	6a 00                	push   $0x0
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	ff 75 08             	pushl  0x8(%ebp)
  803a51:	6a 26                	push   $0x26
  803a53:	e8 9e fb ff ff       	call   8035f6 <syscall>
  803a58:	83 c4 18             	add    $0x18,%esp
	return ;
  803a5b:	90                   	nop
}
  803a5c:	c9                   	leave  
  803a5d:	c3                   	ret    

00803a5e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803a5e:	55                   	push   %ebp
  803a5f:	89 e5                	mov    %esp,%ebp
  803a61:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803a62:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a65:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a68:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  803a6e:	6a 00                	push   $0x0
  803a70:	53                   	push   %ebx
  803a71:	51                   	push   %ecx
  803a72:	52                   	push   %edx
  803a73:	50                   	push   %eax
  803a74:	6a 27                	push   $0x27
  803a76:	e8 7b fb ff ff       	call   8035f6 <syscall>
  803a7b:	83 c4 18             	add    $0x18,%esp
}
  803a7e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803a81:	c9                   	leave  
  803a82:	c3                   	ret    

00803a83 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803a83:	55                   	push   %ebp
  803a84:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803a86:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a89:	8b 45 08             	mov    0x8(%ebp),%eax
  803a8c:	6a 00                	push   $0x0
  803a8e:	6a 00                	push   $0x0
  803a90:	6a 00                	push   $0x0
  803a92:	52                   	push   %edx
  803a93:	50                   	push   %eax
  803a94:	6a 28                	push   $0x28
  803a96:	e8 5b fb ff ff       	call   8035f6 <syscall>
  803a9b:	83 c4 18             	add    $0x18,%esp
}
  803a9e:	c9                   	leave  
  803a9f:	c3                   	ret    

00803aa0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803aa0:	55                   	push   %ebp
  803aa1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803aa3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803aa6:	8b 55 0c             	mov    0xc(%ebp),%edx
  803aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  803aac:	6a 00                	push   $0x0
  803aae:	51                   	push   %ecx
  803aaf:	ff 75 10             	pushl  0x10(%ebp)
  803ab2:	52                   	push   %edx
  803ab3:	50                   	push   %eax
  803ab4:	6a 29                	push   $0x29
  803ab6:	e8 3b fb ff ff       	call   8035f6 <syscall>
  803abb:	83 c4 18             	add    $0x18,%esp
}
  803abe:	c9                   	leave  
  803abf:	c3                   	ret    

00803ac0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803ac0:	55                   	push   %ebp
  803ac1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803ac3:	6a 00                	push   $0x0
  803ac5:	6a 00                	push   $0x0
  803ac7:	ff 75 10             	pushl  0x10(%ebp)
  803aca:	ff 75 0c             	pushl  0xc(%ebp)
  803acd:	ff 75 08             	pushl  0x8(%ebp)
  803ad0:	6a 12                	push   $0x12
  803ad2:	e8 1f fb ff ff       	call   8035f6 <syscall>
  803ad7:	83 c4 18             	add    $0x18,%esp
	return ;
  803ada:	90                   	nop
}
  803adb:	c9                   	leave  
  803adc:	c3                   	ret    

00803add <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803add:	55                   	push   %ebp
  803ade:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803ae0:	8b 55 0c             	mov    0xc(%ebp),%edx
  803ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  803ae6:	6a 00                	push   $0x0
  803ae8:	6a 00                	push   $0x0
  803aea:	6a 00                	push   $0x0
  803aec:	52                   	push   %edx
  803aed:	50                   	push   %eax
  803aee:	6a 2a                	push   $0x2a
  803af0:	e8 01 fb ff ff       	call   8035f6 <syscall>
  803af5:	83 c4 18             	add    $0x18,%esp
	return;
  803af8:	90                   	nop
}
  803af9:	c9                   	leave  
  803afa:	c3                   	ret    

00803afb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803afb:	55                   	push   %ebp
  803afc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803afe:	6a 00                	push   $0x0
  803b00:	6a 00                	push   $0x0
  803b02:	6a 00                	push   $0x0
  803b04:	6a 00                	push   $0x0
  803b06:	6a 00                	push   $0x0
  803b08:	6a 2b                	push   $0x2b
  803b0a:	e8 e7 fa ff ff       	call   8035f6 <syscall>
  803b0f:	83 c4 18             	add    $0x18,%esp
}
  803b12:	c9                   	leave  
  803b13:	c3                   	ret    

00803b14 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803b14:	55                   	push   %ebp
  803b15:	89 e5                	mov    %esp,%ebp
  803b17:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803b1a:	83 ec 04             	sub    $0x4,%esp
  803b1d:	68 f8 57 80 00       	push   $0x8057f8
  803b22:	68 0a 01 00 00       	push   $0x10a
  803b27:	68 08 58 80 00       	push   $0x805808
  803b2c:	e8 39 e1 ff ff       	call   801c6a <_panic>

00803b31 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803b31:	55                   	push   %ebp
  803b32:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803b34:	6a 00                	push   $0x0
  803b36:	6a 00                	push   $0x0
  803b38:	6a 00                	push   $0x0
  803b3a:	ff 75 0c             	pushl  0xc(%ebp)
  803b3d:	ff 75 08             	pushl  0x8(%ebp)
  803b40:	6a 33                	push   $0x33
  803b42:	e8 af fa ff ff       	call   8035f6 <syscall>
  803b47:	83 c4 18             	add    $0x18,%esp
	return;
  803b4a:	90                   	nop
}
  803b4b:	c9                   	leave  
  803b4c:	c3                   	ret    

00803b4d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803b4d:	55                   	push   %ebp
  803b4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803b50:	6a 00                	push   $0x0
  803b52:	6a 00                	push   $0x0
  803b54:	6a 00                	push   $0x0
  803b56:	ff 75 0c             	pushl  0xc(%ebp)
  803b59:	ff 75 08             	pushl  0x8(%ebp)
  803b5c:	6a 34                	push   $0x34
  803b5e:	e8 93 fa ff ff       	call   8035f6 <syscall>
  803b63:	83 c4 18             	add    $0x18,%esp
	return ;
  803b66:	90                   	nop
}
  803b67:	c9                   	leave  
  803b68:	c3                   	ret    

00803b69 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803b69:	55                   	push   %ebp
  803b6a:	89 e5                	mov    %esp,%ebp
  803b6c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803b6f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803b76:	eb 36                	jmp    803bae <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803b78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b7b:	c1 e0 04             	shl    $0x4,%eax
  803b7e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803b83:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b8c:	c1 e0 04             	shl    $0x4,%eax
  803b8f:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803b94:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b9d:	c1 e0 04             	shl    $0x4,%eax
  803ba0:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ba5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803bab:	ff 45 fc             	incl   -0x4(%ebp)
  803bae:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803bb2:	7e c4                	jle    803b78 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803bb4:	90                   	nop
  803bb5:	c9                   	leave  
  803bb6:	c3                   	ret    

00803bb7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803bb7:	55                   	push   %ebp
  803bb8:	89 e5                	mov    %esp,%ebp
  803bba:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803bbd:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803bc4:	eb 24                	jmp    803bea <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803bc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bc9:	c1 e0 04             	shl    $0x4,%eax
  803bcc:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803bd1:	8b 00                	mov    (%eax),%eax
  803bd3:	83 ec 04             	sub    $0x4,%esp
  803bd6:	50                   	push   %eax
  803bd7:	ff 75 f4             	pushl  -0xc(%ebp)
  803bda:	68 18 58 80 00       	push   $0x805818
  803bdf:	e8 54 e3 ff ff       	call   801f38 <cprintf>
  803be4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803be7:	ff 45 f4             	incl   -0xc(%ebp)
  803bea:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803bee:	7e d6                	jle    803bc6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803bf0:	90                   	nop
  803bf1:	c9                   	leave  
  803bf2:	c3                   	ret    

00803bf3 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803bf3:	55                   	push   %ebp
  803bf4:	89 e5                	mov    %esp,%ebp
  803bf6:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  803bfc:	83 e8 0a             	sub    $0xa,%eax
  803bff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803c02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803c05:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803c08:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803c0b:	8a 00                	mov    (%eax),%al
  803c0d:	0f b6 c0             	movzbl %al,%eax
  803c10:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803c13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c16:	ba 01 00 00 00       	mov    $0x1,%edx
  803c1b:	88 c1                	mov    %al,%cl
  803c1d:	d3 e2                	shl    %cl,%edx
  803c1f:	89 d0                	mov    %edx,%eax

}
  803c21:	c9                   	leave  
  803c22:	c3                   	ret    

00803c23 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803c23:	55                   	push   %ebp
  803c24:	89 e5                	mov    %esp,%ebp
  803c26:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803c29:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803c2d:	75 0a                	jne    803c39 <alloc_block+0x16>
  803c2f:	b8 00 00 00 00       	mov    $0x0,%eax
  803c34:	e9 9e 04 00 00       	jmp    8040d7 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803c39:	8b 45 08             	mov    0x8(%ebp),%eax
  803c3c:	83 c0 0a             	add    $0xa,%eax
  803c3f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803c42:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803c49:	eb 1e                	jmp    803c69 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803c4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c4e:	ba 01 00 00 00       	mov    $0x1,%edx
  803c53:	88 c1                	mov    %al,%cl
  803c55:	d3 e2                	shl    %cl,%edx
  803c57:	89 d0                	mov    %edx,%eax
  803c59:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803c5c:	72 08                	jb     803c66 <alloc_block+0x43>
			level=i;
  803c5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c61:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803c64:	eb 09                	jmp    803c6f <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803c66:	ff 45 f0             	incl   -0x10(%ebp)
  803c69:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803c6d:	7e dc                	jle    803c4b <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803c6f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803c76:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c79:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803c7c:	eb 23                	jmp    803ca1 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803c7e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c81:	c1 e0 04             	shl    $0x4,%eax
  803c84:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803c89:	8b 00                	mov    (%eax),%eax
  803c8b:	85 c0                	test   %eax,%eax
  803c8d:	74 0f                	je     803c9e <alloc_block+0x7b>
			found = 1;
  803c8f:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803c96:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c99:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803c9c:	eb 09                	jmp    803ca7 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803c9e:	ff 45 e4             	incl   -0x1c(%ebp)
  803ca1:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803ca5:	7e d7                	jle    803c7e <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803ca7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803cab:	0f 85 4e 03 00 00    	jne    803fff <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803cb1:	e8 f7 f2 ff ff       	call   802fad <create_buddy_space>
  803cb6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803cb9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803cbd:	75 0a                	jne    803cc9 <alloc_block+0xa6>
  803cbf:	b8 00 00 00 00       	mov    $0x0,%eax
  803cc4:	e9 0e 04 00 00       	jmp    8040d7 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803cc9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803ccc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803ccf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803cd2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803cd5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803cd8:	05 00 08 00 00       	add    $0x800,%eax
  803cdd:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803ce0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803ce3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803ce6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ce9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803ced:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cf0:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803cf3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cf6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803cfa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cfd:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803d00:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803d04:	75 14                	jne    803d1a <alloc_block+0xf7>
  803d06:	83 ec 04             	sub    $0x4,%esp
  803d09:	68 28 58 80 00       	push   $0x805828
  803d0e:	6a 5a                	push   $0x5a
  803d10:	68 4b 58 80 00       	push   $0x80584b
  803d15:	e8 50 df ff ff       	call   801c6a <_panic>
  803d1a:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803d20:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d23:	89 50 02             	mov    %edx,0x2(%eax)
  803d26:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d29:	8b 40 02             	mov    0x2(%eax),%eax
  803d2c:	85 c0                	test   %eax,%eax
  803d2e:	74 0d                	je     803d3d <alloc_block+0x11a>
  803d30:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803d35:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803d38:	89 50 06             	mov    %edx,0x6(%eax)
  803d3b:	eb 08                	jmp    803d45 <alloc_block+0x122>
  803d3d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d40:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803d45:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d48:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803d4d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d50:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d57:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803d5c:	40                   	inc    %eax
  803d5d:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803d62:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803d66:	75 14                	jne    803d7c <alloc_block+0x159>
  803d68:	83 ec 04             	sub    $0x4,%esp
  803d6b:	68 28 58 80 00       	push   $0x805828
  803d70:	6a 5b                	push   $0x5b
  803d72:	68 4b 58 80 00       	push   $0x80584b
  803d77:	e8 ee de ff ff       	call   801c6a <_panic>
  803d7c:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803d82:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d85:	89 50 02             	mov    %edx,0x2(%eax)
  803d88:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d8b:	8b 40 02             	mov    0x2(%eax),%eax
  803d8e:	85 c0                	test   %eax,%eax
  803d90:	74 0d                	je     803d9f <alloc_block+0x17c>
  803d92:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803d97:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803d9a:	89 50 06             	mov    %edx,0x6(%eax)
  803d9d:	eb 08                	jmp    803da7 <alloc_block+0x184>
  803d9f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803da2:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803da7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803daa:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803daf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803db2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803db9:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803dbe:	40                   	inc    %eax
  803dbf:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803dc4:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803dcb:	e9 2f 02 00 00       	jmp    803fff <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803dd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dd3:	c1 e0 04             	shl    $0x4,%eax
  803dd6:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ddb:	8b 00                	mov    (%eax),%eax
  803ddd:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803de0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803de4:	75 14                	jne    803dfa <alloc_block+0x1d7>
  803de6:	83 ec 04             	sub    $0x4,%esp
  803de9:	68 63 58 80 00       	push   $0x805863
  803dee:	6a 62                	push   $0x62
  803df0:	68 4b 58 80 00       	push   $0x80584b
  803df5:	e8 70 de ff ff       	call   801c6a <_panic>
  803dfa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803dfd:	8b 40 02             	mov    0x2(%eax),%eax
  803e00:	85 c0                	test   %eax,%eax
  803e02:	74 11                	je     803e15 <alloc_block+0x1f2>
  803e04:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e07:	8b 40 02             	mov    0x2(%eax),%eax
  803e0a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e0d:	8b 52 06             	mov    0x6(%edx),%edx
  803e10:	89 50 06             	mov    %edx,0x6(%eax)
  803e13:	eb 14                	jmp    803e29 <alloc_block+0x206>
  803e15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e18:	8b 40 06             	mov    0x6(%eax),%eax
  803e1b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803e1e:	c1 e2 04             	shl    $0x4,%edx
  803e21:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803e27:	89 02                	mov    %eax,(%edx)
  803e29:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e2c:	8b 40 06             	mov    0x6(%eax),%eax
  803e2f:	85 c0                	test   %eax,%eax
  803e31:	74 11                	je     803e44 <alloc_block+0x221>
  803e33:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e36:	8b 40 06             	mov    0x6(%eax),%eax
  803e39:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803e3c:	8b 52 02             	mov    0x2(%edx),%edx
  803e3f:	89 50 02             	mov    %edx,0x2(%eax)
  803e42:	eb 14                	jmp    803e58 <alloc_block+0x235>
  803e44:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e47:	8b 40 02             	mov    0x2(%eax),%eax
  803e4a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803e4d:	c1 e2 04             	shl    $0x4,%edx
  803e50:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803e56:	89 02                	mov    %eax,(%edx)
  803e58:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e5b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803e62:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e65:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e6f:	c1 e0 04             	shl    $0x4,%eax
  803e72:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e77:	8b 00                	mov    (%eax),%eax
  803e79:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e7f:	c1 e0 04             	shl    $0x4,%eax
  803e82:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803e87:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803e89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e8c:	48                   	dec    %eax
  803e8d:	ba 01 00 00 00       	mov    $0x1,%edx
  803e92:	88 c1                	mov    %al,%cl
  803e94:	d3 e2                	shl    %cl,%edx
  803e96:	89 d0                	mov    %edx,%eax
  803e98:	89 c2                	mov    %eax,%edx
  803e9a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e9d:	31 d0                	xor    %edx,%eax
  803e9f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803ea2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803ea5:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803ea8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eab:	8d 50 ff             	lea    -0x1(%eax),%edx
  803eae:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803eb1:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803eb3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803eb6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803eba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ebd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803ec1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ec4:	8d 50 ff             	lea    -0x1(%eax),%edx
  803ec7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803eca:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803ecc:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803ed0:	75 14                	jne    803ee6 <alloc_block+0x2c3>
  803ed2:	83 ec 04             	sub    $0x4,%esp
  803ed5:	68 28 58 80 00       	push   $0x805828
  803eda:	6a 69                	push   $0x69
  803edc:	68 4b 58 80 00       	push   $0x80584b
  803ee1:	e8 84 dd ff ff       	call   801c6a <_panic>
  803ee6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ee9:	48                   	dec    %eax
  803eea:	c1 e0 04             	shl    $0x4,%eax
  803eed:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ef2:	8b 10                	mov    (%eax),%edx
  803ef4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ef7:	89 50 02             	mov    %edx,0x2(%eax)
  803efa:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803efd:	8b 40 02             	mov    0x2(%eax),%eax
  803f00:	85 c0                	test   %eax,%eax
  803f02:	74 16                	je     803f1a <alloc_block+0x2f7>
  803f04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f07:	48                   	dec    %eax
  803f08:	c1 e0 04             	shl    $0x4,%eax
  803f0b:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f10:	8b 00                	mov    (%eax),%eax
  803f12:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803f15:	89 50 06             	mov    %edx,0x6(%eax)
  803f18:	eb 12                	jmp    803f2c <alloc_block+0x309>
  803f1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f1d:	48                   	dec    %eax
  803f1e:	c1 e0 04             	shl    $0x4,%eax
  803f21:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803f27:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f2a:	89 02                	mov    %eax,(%edx)
  803f2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f2f:	48                   	dec    %eax
  803f30:	c1 e0 04             	shl    $0x4,%eax
  803f33:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803f39:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f3c:	89 02                	mov    %eax,(%edx)
  803f3e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803f41:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f4b:	48                   	dec    %eax
  803f4c:	89 c2                	mov    %eax,%edx
  803f4e:	c1 e2 04             	shl    $0x4,%edx
  803f51:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803f57:	8b 12                	mov    (%edx),%edx
  803f59:	42                   	inc    %edx
  803f5a:	c1 e0 04             	shl    $0x4,%eax
  803f5d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f62:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803f64:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803f68:	75 14                	jne    803f7e <alloc_block+0x35b>
  803f6a:	83 ec 04             	sub    $0x4,%esp
  803f6d:	68 28 58 80 00       	push   $0x805828
  803f72:	6a 6a                	push   $0x6a
  803f74:	68 4b 58 80 00       	push   $0x80584b
  803f79:	e8 ec dc ff ff       	call   801c6a <_panic>
  803f7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f81:	48                   	dec    %eax
  803f82:	c1 e0 04             	shl    $0x4,%eax
  803f85:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f8a:	8b 10                	mov    (%eax),%edx
  803f8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f8f:	89 50 02             	mov    %edx,0x2(%eax)
  803f92:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f95:	8b 40 02             	mov    0x2(%eax),%eax
  803f98:	85 c0                	test   %eax,%eax
  803f9a:	74 16                	je     803fb2 <alloc_block+0x38f>
  803f9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f9f:	48                   	dec    %eax
  803fa0:	c1 e0 04             	shl    $0x4,%eax
  803fa3:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803fa8:	8b 00                	mov    (%eax),%eax
  803faa:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803fad:	89 50 06             	mov    %edx,0x6(%eax)
  803fb0:	eb 12                	jmp    803fc4 <alloc_block+0x3a1>
  803fb2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fb5:	48                   	dec    %eax
  803fb6:	c1 e0 04             	shl    $0x4,%eax
  803fb9:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803fbf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fc2:	89 02                	mov    %eax,(%edx)
  803fc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fc7:	48                   	dec    %eax
  803fc8:	c1 e0 04             	shl    $0x4,%eax
  803fcb:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803fd1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fd4:	89 02                	mov    %eax,(%edx)
  803fd6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fd9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803fe0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803fe3:	48                   	dec    %eax
  803fe4:	89 c2                	mov    %eax,%edx
  803fe6:	c1 e2 04             	shl    $0x4,%edx
  803fe9:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803fef:	8b 12                	mov    (%edx),%edx
  803ff1:	42                   	inc    %edx
  803ff2:	c1 e0 04             	shl    $0x4,%eax
  803ff5:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ffa:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803ffc:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803fff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804002:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804005:	0f 87 c5 fd ff ff    	ja     803dd0 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80400b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80400e:	c1 e0 04             	shl    $0x4,%eax
  804011:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804016:	8b 00                	mov    (%eax),%eax
  804018:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80401b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80401f:	75 14                	jne    804035 <alloc_block+0x412>
  804021:	83 ec 04             	sub    $0x4,%esp
  804024:	68 63 58 80 00       	push   $0x805863
  804029:	6a 6e                	push   $0x6e
  80402b:	68 4b 58 80 00       	push   $0x80584b
  804030:	e8 35 dc ff ff       	call   801c6a <_panic>
  804035:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804038:	8b 40 02             	mov    0x2(%eax),%eax
  80403b:	85 c0                	test   %eax,%eax
  80403d:	74 11                	je     804050 <alloc_block+0x42d>
  80403f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804042:	8b 40 02             	mov    0x2(%eax),%eax
  804045:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804048:	8b 52 06             	mov    0x6(%edx),%edx
  80404b:	89 50 06             	mov    %edx,0x6(%eax)
  80404e:	eb 14                	jmp    804064 <alloc_block+0x441>
  804050:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804053:	8b 40 06             	mov    0x6(%eax),%eax
  804056:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804059:	c1 e2 04             	shl    $0x4,%edx
  80405c:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804062:	89 02                	mov    %eax,(%edx)
  804064:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804067:	8b 40 06             	mov    0x6(%eax),%eax
  80406a:	85 c0                	test   %eax,%eax
  80406c:	74 11                	je     80407f <alloc_block+0x45c>
  80406e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804071:	8b 40 06             	mov    0x6(%eax),%eax
  804074:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804077:	8b 52 02             	mov    0x2(%edx),%edx
  80407a:	89 50 02             	mov    %edx,0x2(%eax)
  80407d:	eb 14                	jmp    804093 <alloc_block+0x470>
  80407f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804082:	8b 40 02             	mov    0x2(%eax),%eax
  804085:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804088:	c1 e2 04             	shl    $0x4,%edx
  80408b:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804091:	89 02                	mov    %eax,(%edx)
  804093:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804096:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80409d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040a0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040aa:	c1 e0 04             	shl    $0x4,%eax
  8040ad:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040b2:	8b 00                	mov    (%eax),%eax
  8040b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8040b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040ba:	c1 e0 04             	shl    $0x4,%eax
  8040bd:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8040c2:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8040c4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040c7:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8040cb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8040ce:	83 c0 0a             	add    $0xa,%eax
  8040d1:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8040d4:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8040d7:	c9                   	leave  
  8040d8:	c3                   	ret    

008040d9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8040d9:	55                   	push   %ebp
  8040da:	89 e5                	mov    %esp,%ebp
  8040dc:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8040df:	8b 45 08             	mov    0x8(%ebp),%eax
  8040e2:	83 e8 0a             	sub    $0xa,%eax
  8040e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8040e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8040ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040f1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8040f5:	e9 1a 01 00 00       	jmp    804214 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8040fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040fd:	83 c0 0a             	add    $0xa,%eax
  804100:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  804103:	ff 75 ec             	pushl  -0x14(%ebp)
  804106:	e8 e8 fa ff ff       	call   803bf3 <get_block_size>
  80410b:	83 c4 04             	add    $0x4,%esp
  80410e:	33 45 f4             	xor    -0xc(%ebp),%eax
  804111:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  804114:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804117:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80411a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80411d:	8a 40 01             	mov    0x1(%eax),%al
  804120:	3c 01                	cmp    $0x1,%al
  804122:	0f 85 f9 00 00 00    	jne    804221 <free_block+0x148>
  804128:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80412b:	8a 10                	mov    (%eax),%dl
  80412d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804130:	8a 00                	mov    (%eax),%al
  804132:	38 c2                	cmp    %al,%dl
  804134:	0f 85 e7 00 00 00    	jne    804221 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80413a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80413d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804140:	73 06                	jae    804148 <free_block+0x6f>
  804142:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804145:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804148:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80414c:	75 17                	jne    804165 <free_block+0x8c>
  80414e:	83 ec 04             	sub    $0x4,%esp
  804151:	68 63 58 80 00       	push   $0x805863
  804156:	68 83 00 00 00       	push   $0x83
  80415b:	68 4b 58 80 00       	push   $0x80584b
  804160:	e8 05 db ff ff       	call   801c6a <_panic>
  804165:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804168:	8b 40 02             	mov    0x2(%eax),%eax
  80416b:	85 c0                	test   %eax,%eax
  80416d:	74 11                	je     804180 <free_block+0xa7>
  80416f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804172:	8b 40 02             	mov    0x2(%eax),%eax
  804175:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804178:	8b 52 06             	mov    0x6(%edx),%edx
  80417b:	89 50 06             	mov    %edx,0x6(%eax)
  80417e:	eb 19                	jmp    804199 <free_block+0xc0>
  804180:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804183:	8a 00                	mov    (%eax),%al
  804185:	0f b6 d0             	movzbl %al,%edx
  804188:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80418b:	8b 40 06             	mov    0x6(%eax),%eax
  80418e:	c1 e2 04             	shl    $0x4,%edx
  804191:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  804197:	89 02                	mov    %eax,(%edx)
  804199:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80419c:	8b 40 06             	mov    0x6(%eax),%eax
  80419f:	85 c0                	test   %eax,%eax
  8041a1:	74 11                	je     8041b4 <free_block+0xdb>
  8041a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041a6:	8b 40 06             	mov    0x6(%eax),%eax
  8041a9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8041ac:	8b 52 02             	mov    0x2(%edx),%edx
  8041af:	89 50 02             	mov    %edx,0x2(%eax)
  8041b2:	eb 19                	jmp    8041cd <free_block+0xf4>
  8041b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041b7:	8a 00                	mov    (%eax),%al
  8041b9:	0f b6 d0             	movzbl %al,%edx
  8041bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041bf:	8b 40 02             	mov    0x2(%eax),%eax
  8041c2:	c1 e2 04             	shl    $0x4,%edx
  8041c5:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8041cb:	89 02                	mov    %eax,(%edx)
  8041cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041d0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041da:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8041e4:	8a 00                	mov    (%eax),%al
  8041e6:	0f b6 c0             	movzbl %al,%eax
  8041e9:	89 c2                	mov    %eax,%edx
  8041eb:	c1 e2 04             	shl    $0x4,%edx
  8041ee:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8041f4:	8b 12                	mov    (%edx),%edx
  8041f6:	4a                   	dec    %edx
  8041f7:	c1 e0 04             	shl    $0x4,%eax
  8041fa:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8041ff:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804201:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804204:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804207:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80420a:	8a 00                	mov    (%eax),%al
  80420c:	8d 50 01             	lea    0x1(%eax),%edx
  80420f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804212:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804214:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804217:	8a 00                	mov    (%eax),%al
  804219:	3c 0b                	cmp    $0xb,%al
  80421b:	0f 86 d9 fe ff ff    	jbe    8040fa <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804221:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804224:	8a 00                	mov    (%eax),%al
  804226:	3c 0b                	cmp    $0xb,%al
  804228:	76 1c                	jbe    804246 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80422a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80422d:	83 c0 0a             	add    $0xa,%eax
  804230:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  804233:	83 ec 0c             	sub    $0xc,%esp
  804236:	ff 75 e0             	pushl  -0x20(%ebp)
  804239:	e8 b9 ed ff ff       	call   802ff7 <delete_buddy_space>
  80423e:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804241:	e9 af 00 00 00       	jmp    8042f5 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  804246:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80424a:	75 17                	jne    804263 <free_block+0x18a>
  80424c:	83 ec 04             	sub    $0x4,%esp
  80424f:	68 28 58 80 00       	push   $0x805828
  804254:	68 8d 00 00 00       	push   $0x8d
  804259:	68 4b 58 80 00       	push   $0x80584b
  80425e:	e8 07 da ff ff       	call   801c6a <_panic>
  804263:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804266:	8a 00                	mov    (%eax),%al
  804268:	0f b6 c0             	movzbl %al,%eax
  80426b:	c1 e0 04             	shl    $0x4,%eax
  80426e:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804273:	8b 10                	mov    (%eax),%edx
  804275:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804278:	89 50 02             	mov    %edx,0x2(%eax)
  80427b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80427e:	8b 40 02             	mov    0x2(%eax),%eax
  804281:	85 c0                	test   %eax,%eax
  804283:	74 1a                	je     80429f <free_block+0x1c6>
  804285:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804288:	8a 00                	mov    (%eax),%al
  80428a:	0f b6 c0             	movzbl %al,%eax
  80428d:	c1 e0 04             	shl    $0x4,%eax
  804290:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804295:	8b 00                	mov    (%eax),%eax
  804297:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80429a:	89 50 06             	mov    %edx,0x6(%eax)
  80429d:	eb 16                	jmp    8042b5 <free_block+0x1dc>
  80429f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042a2:	8a 00                	mov    (%eax),%al
  8042a4:	0f b6 c0             	movzbl %al,%eax
  8042a7:	c1 e0 04             	shl    $0x4,%eax
  8042aa:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  8042b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042b3:	89 02                	mov    %eax,(%edx)
  8042b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042b8:	8a 00                	mov    (%eax),%al
  8042ba:	0f b6 c0             	movzbl %al,%eax
  8042bd:	c1 e0 04             	shl    $0x4,%eax
  8042c0:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  8042c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042c9:	89 02                	mov    %eax,(%edx)
  8042cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042ce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8042d8:	8a 00                	mov    (%eax),%al
  8042da:	0f b6 c0             	movzbl %al,%eax
  8042dd:	89 c2                	mov    %eax,%edx
  8042df:	c1 e2 04             	shl    $0x4,%edx
  8042e2:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8042e8:	8b 12                	mov    (%edx),%edx
  8042ea:	42                   	inc    %edx
  8042eb:	c1 e0 04             	shl    $0x4,%eax
  8042ee:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8042f3:	89 10                	mov    %edx,(%eax)
}
  8042f5:	90                   	nop
  8042f6:	c9                   	leave  
  8042f7:	c3                   	ret    

008042f8 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8042f8:	55                   	push   %ebp
  8042f9:	89 e5                	mov    %esp,%ebp
  8042fb:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8042fe:	83 ec 04             	sub    $0x4,%esp
  804301:	68 84 58 80 00       	push   $0x805884
  804306:	68 9c 00 00 00       	push   $0x9c
  80430b:	68 4b 58 80 00       	push   $0x80584b
  804310:	e8 55 d9 ff ff       	call   801c6a <_panic>
  804315:	66 90                	xchg   %ax,%ax
  804317:	90                   	nop

00804318 <__udivdi3>:
  804318:	55                   	push   %ebp
  804319:	57                   	push   %edi
  80431a:	56                   	push   %esi
  80431b:	53                   	push   %ebx
  80431c:	83 ec 1c             	sub    $0x1c,%esp
  80431f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804323:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804327:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80432b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80432f:	89 ca                	mov    %ecx,%edx
  804331:	89 f8                	mov    %edi,%eax
  804333:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804337:	85 f6                	test   %esi,%esi
  804339:	75 2d                	jne    804368 <__udivdi3+0x50>
  80433b:	39 cf                	cmp    %ecx,%edi
  80433d:	77 65                	ja     8043a4 <__udivdi3+0x8c>
  80433f:	89 fd                	mov    %edi,%ebp
  804341:	85 ff                	test   %edi,%edi
  804343:	75 0b                	jne    804350 <__udivdi3+0x38>
  804345:	b8 01 00 00 00       	mov    $0x1,%eax
  80434a:	31 d2                	xor    %edx,%edx
  80434c:	f7 f7                	div    %edi
  80434e:	89 c5                	mov    %eax,%ebp
  804350:	31 d2                	xor    %edx,%edx
  804352:	89 c8                	mov    %ecx,%eax
  804354:	f7 f5                	div    %ebp
  804356:	89 c1                	mov    %eax,%ecx
  804358:	89 d8                	mov    %ebx,%eax
  80435a:	f7 f5                	div    %ebp
  80435c:	89 cf                	mov    %ecx,%edi
  80435e:	89 fa                	mov    %edi,%edx
  804360:	83 c4 1c             	add    $0x1c,%esp
  804363:	5b                   	pop    %ebx
  804364:	5e                   	pop    %esi
  804365:	5f                   	pop    %edi
  804366:	5d                   	pop    %ebp
  804367:	c3                   	ret    
  804368:	39 ce                	cmp    %ecx,%esi
  80436a:	77 28                	ja     804394 <__udivdi3+0x7c>
  80436c:	0f bd fe             	bsr    %esi,%edi
  80436f:	83 f7 1f             	xor    $0x1f,%edi
  804372:	75 40                	jne    8043b4 <__udivdi3+0x9c>
  804374:	39 ce                	cmp    %ecx,%esi
  804376:	72 0a                	jb     804382 <__udivdi3+0x6a>
  804378:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80437c:	0f 87 9e 00 00 00    	ja     804420 <__udivdi3+0x108>
  804382:	b8 01 00 00 00       	mov    $0x1,%eax
  804387:	89 fa                	mov    %edi,%edx
  804389:	83 c4 1c             	add    $0x1c,%esp
  80438c:	5b                   	pop    %ebx
  80438d:	5e                   	pop    %esi
  80438e:	5f                   	pop    %edi
  80438f:	5d                   	pop    %ebp
  804390:	c3                   	ret    
  804391:	8d 76 00             	lea    0x0(%esi),%esi
  804394:	31 ff                	xor    %edi,%edi
  804396:	31 c0                	xor    %eax,%eax
  804398:	89 fa                	mov    %edi,%edx
  80439a:	83 c4 1c             	add    $0x1c,%esp
  80439d:	5b                   	pop    %ebx
  80439e:	5e                   	pop    %esi
  80439f:	5f                   	pop    %edi
  8043a0:	5d                   	pop    %ebp
  8043a1:	c3                   	ret    
  8043a2:	66 90                	xchg   %ax,%ax
  8043a4:	89 d8                	mov    %ebx,%eax
  8043a6:	f7 f7                	div    %edi
  8043a8:	31 ff                	xor    %edi,%edi
  8043aa:	89 fa                	mov    %edi,%edx
  8043ac:	83 c4 1c             	add    $0x1c,%esp
  8043af:	5b                   	pop    %ebx
  8043b0:	5e                   	pop    %esi
  8043b1:	5f                   	pop    %edi
  8043b2:	5d                   	pop    %ebp
  8043b3:	c3                   	ret    
  8043b4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8043b9:	89 eb                	mov    %ebp,%ebx
  8043bb:	29 fb                	sub    %edi,%ebx
  8043bd:	89 f9                	mov    %edi,%ecx
  8043bf:	d3 e6                	shl    %cl,%esi
  8043c1:	89 c5                	mov    %eax,%ebp
  8043c3:	88 d9                	mov    %bl,%cl
  8043c5:	d3 ed                	shr    %cl,%ebp
  8043c7:	89 e9                	mov    %ebp,%ecx
  8043c9:	09 f1                	or     %esi,%ecx
  8043cb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8043cf:	89 f9                	mov    %edi,%ecx
  8043d1:	d3 e0                	shl    %cl,%eax
  8043d3:	89 c5                	mov    %eax,%ebp
  8043d5:	89 d6                	mov    %edx,%esi
  8043d7:	88 d9                	mov    %bl,%cl
  8043d9:	d3 ee                	shr    %cl,%esi
  8043db:	89 f9                	mov    %edi,%ecx
  8043dd:	d3 e2                	shl    %cl,%edx
  8043df:	8b 44 24 08          	mov    0x8(%esp),%eax
  8043e3:	88 d9                	mov    %bl,%cl
  8043e5:	d3 e8                	shr    %cl,%eax
  8043e7:	09 c2                	or     %eax,%edx
  8043e9:	89 d0                	mov    %edx,%eax
  8043eb:	89 f2                	mov    %esi,%edx
  8043ed:	f7 74 24 0c          	divl   0xc(%esp)
  8043f1:	89 d6                	mov    %edx,%esi
  8043f3:	89 c3                	mov    %eax,%ebx
  8043f5:	f7 e5                	mul    %ebp
  8043f7:	39 d6                	cmp    %edx,%esi
  8043f9:	72 19                	jb     804414 <__udivdi3+0xfc>
  8043fb:	74 0b                	je     804408 <__udivdi3+0xf0>
  8043fd:	89 d8                	mov    %ebx,%eax
  8043ff:	31 ff                	xor    %edi,%edi
  804401:	e9 58 ff ff ff       	jmp    80435e <__udivdi3+0x46>
  804406:	66 90                	xchg   %ax,%ax
  804408:	8b 54 24 08          	mov    0x8(%esp),%edx
  80440c:	89 f9                	mov    %edi,%ecx
  80440e:	d3 e2                	shl    %cl,%edx
  804410:	39 c2                	cmp    %eax,%edx
  804412:	73 e9                	jae    8043fd <__udivdi3+0xe5>
  804414:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804417:	31 ff                	xor    %edi,%edi
  804419:	e9 40 ff ff ff       	jmp    80435e <__udivdi3+0x46>
  80441e:	66 90                	xchg   %ax,%ax
  804420:	31 c0                	xor    %eax,%eax
  804422:	e9 37 ff ff ff       	jmp    80435e <__udivdi3+0x46>
  804427:	90                   	nop

00804428 <__umoddi3>:
  804428:	55                   	push   %ebp
  804429:	57                   	push   %edi
  80442a:	56                   	push   %esi
  80442b:	53                   	push   %ebx
  80442c:	83 ec 1c             	sub    $0x1c,%esp
  80442f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804433:	8b 74 24 34          	mov    0x34(%esp),%esi
  804437:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80443b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80443f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804443:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804447:	89 f3                	mov    %esi,%ebx
  804449:	89 fa                	mov    %edi,%edx
  80444b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80444f:	89 34 24             	mov    %esi,(%esp)
  804452:	85 c0                	test   %eax,%eax
  804454:	75 1a                	jne    804470 <__umoddi3+0x48>
  804456:	39 f7                	cmp    %esi,%edi
  804458:	0f 86 a2 00 00 00    	jbe    804500 <__umoddi3+0xd8>
  80445e:	89 c8                	mov    %ecx,%eax
  804460:	89 f2                	mov    %esi,%edx
  804462:	f7 f7                	div    %edi
  804464:	89 d0                	mov    %edx,%eax
  804466:	31 d2                	xor    %edx,%edx
  804468:	83 c4 1c             	add    $0x1c,%esp
  80446b:	5b                   	pop    %ebx
  80446c:	5e                   	pop    %esi
  80446d:	5f                   	pop    %edi
  80446e:	5d                   	pop    %ebp
  80446f:	c3                   	ret    
  804470:	39 f0                	cmp    %esi,%eax
  804472:	0f 87 ac 00 00 00    	ja     804524 <__umoddi3+0xfc>
  804478:	0f bd e8             	bsr    %eax,%ebp
  80447b:	83 f5 1f             	xor    $0x1f,%ebp
  80447e:	0f 84 ac 00 00 00    	je     804530 <__umoddi3+0x108>
  804484:	bf 20 00 00 00       	mov    $0x20,%edi
  804489:	29 ef                	sub    %ebp,%edi
  80448b:	89 fe                	mov    %edi,%esi
  80448d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804491:	89 e9                	mov    %ebp,%ecx
  804493:	d3 e0                	shl    %cl,%eax
  804495:	89 d7                	mov    %edx,%edi
  804497:	89 f1                	mov    %esi,%ecx
  804499:	d3 ef                	shr    %cl,%edi
  80449b:	09 c7                	or     %eax,%edi
  80449d:	89 e9                	mov    %ebp,%ecx
  80449f:	d3 e2                	shl    %cl,%edx
  8044a1:	89 14 24             	mov    %edx,(%esp)
  8044a4:	89 d8                	mov    %ebx,%eax
  8044a6:	d3 e0                	shl    %cl,%eax
  8044a8:	89 c2                	mov    %eax,%edx
  8044aa:	8b 44 24 08          	mov    0x8(%esp),%eax
  8044ae:	d3 e0                	shl    %cl,%eax
  8044b0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8044b4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8044b8:	89 f1                	mov    %esi,%ecx
  8044ba:	d3 e8                	shr    %cl,%eax
  8044bc:	09 d0                	or     %edx,%eax
  8044be:	d3 eb                	shr    %cl,%ebx
  8044c0:	89 da                	mov    %ebx,%edx
  8044c2:	f7 f7                	div    %edi
  8044c4:	89 d3                	mov    %edx,%ebx
  8044c6:	f7 24 24             	mull   (%esp)
  8044c9:	89 c6                	mov    %eax,%esi
  8044cb:	89 d1                	mov    %edx,%ecx
  8044cd:	39 d3                	cmp    %edx,%ebx
  8044cf:	0f 82 87 00 00 00    	jb     80455c <__umoddi3+0x134>
  8044d5:	0f 84 91 00 00 00    	je     80456c <__umoddi3+0x144>
  8044db:	8b 54 24 04          	mov    0x4(%esp),%edx
  8044df:	29 f2                	sub    %esi,%edx
  8044e1:	19 cb                	sbb    %ecx,%ebx
  8044e3:	89 d8                	mov    %ebx,%eax
  8044e5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8044e9:	d3 e0                	shl    %cl,%eax
  8044eb:	89 e9                	mov    %ebp,%ecx
  8044ed:	d3 ea                	shr    %cl,%edx
  8044ef:	09 d0                	or     %edx,%eax
  8044f1:	89 e9                	mov    %ebp,%ecx
  8044f3:	d3 eb                	shr    %cl,%ebx
  8044f5:	89 da                	mov    %ebx,%edx
  8044f7:	83 c4 1c             	add    $0x1c,%esp
  8044fa:	5b                   	pop    %ebx
  8044fb:	5e                   	pop    %esi
  8044fc:	5f                   	pop    %edi
  8044fd:	5d                   	pop    %ebp
  8044fe:	c3                   	ret    
  8044ff:	90                   	nop
  804500:	89 fd                	mov    %edi,%ebp
  804502:	85 ff                	test   %edi,%edi
  804504:	75 0b                	jne    804511 <__umoddi3+0xe9>
  804506:	b8 01 00 00 00       	mov    $0x1,%eax
  80450b:	31 d2                	xor    %edx,%edx
  80450d:	f7 f7                	div    %edi
  80450f:	89 c5                	mov    %eax,%ebp
  804511:	89 f0                	mov    %esi,%eax
  804513:	31 d2                	xor    %edx,%edx
  804515:	f7 f5                	div    %ebp
  804517:	89 c8                	mov    %ecx,%eax
  804519:	f7 f5                	div    %ebp
  80451b:	89 d0                	mov    %edx,%eax
  80451d:	e9 44 ff ff ff       	jmp    804466 <__umoddi3+0x3e>
  804522:	66 90                	xchg   %ax,%ax
  804524:	89 c8                	mov    %ecx,%eax
  804526:	89 f2                	mov    %esi,%edx
  804528:	83 c4 1c             	add    $0x1c,%esp
  80452b:	5b                   	pop    %ebx
  80452c:	5e                   	pop    %esi
  80452d:	5f                   	pop    %edi
  80452e:	5d                   	pop    %ebp
  80452f:	c3                   	ret    
  804530:	3b 04 24             	cmp    (%esp),%eax
  804533:	72 06                	jb     80453b <__umoddi3+0x113>
  804535:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804539:	77 0f                	ja     80454a <__umoddi3+0x122>
  80453b:	89 f2                	mov    %esi,%edx
  80453d:	29 f9                	sub    %edi,%ecx
  80453f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804543:	89 14 24             	mov    %edx,(%esp)
  804546:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80454a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80454e:	8b 14 24             	mov    (%esp),%edx
  804551:	83 c4 1c             	add    $0x1c,%esp
  804554:	5b                   	pop    %ebx
  804555:	5e                   	pop    %esi
  804556:	5f                   	pop    %edi
  804557:	5d                   	pop    %ebp
  804558:	c3                   	ret    
  804559:	8d 76 00             	lea    0x0(%esi),%esi
  80455c:	2b 04 24             	sub    (%esp),%eax
  80455f:	19 fa                	sbb    %edi,%edx
  804561:	89 d1                	mov    %edx,%ecx
  804563:	89 c6                	mov    %eax,%esi
  804565:	e9 71 ff ff ff       	jmp    8044db <__umoddi3+0xb3>
  80456a:	66 90                	xchg   %ax,%ax
  80456c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804570:	72 ea                	jb     80455c <__umoddi3+0x134>
  804572:	89 d9                	mov    %ebx,%ecx
  804574:	e9 62 ff ff ff       	jmp    8044db <__umoddi3+0xb3>
