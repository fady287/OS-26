
obj/user/tst_malloc_1:     file format elf32-i386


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
  800031:	e8 1c 19 00 00       	call   801952 <libmain>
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
  800067:	e8 f2 35 00 00       	call   80365e <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 35 36 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 ac 2e 00 00       	call   802f73 <malloc>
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
  8000df:	e8 7a 35 00 00       	call   80365e <sys_calculate_free_frames>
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
  800125:	68 e0 44 80 00       	push   $0x8044e0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 7d 1d 00 00       	call   801eae <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 70 35 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 45 80 00       	push   $0x80455c
  800150:	6a 0c                	push   $0xc
  800152:	e8 57 1d 00 00       	call   801eae <cprintf_colored>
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
  800174:	e8 e5 34 00 00       	call   80365e <sys_calculate_free_frames>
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
  8001b9:	e8 a0 34 00 00       	call   80365e <sys_calculate_free_frames>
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
  8001f8:	68 d4 45 80 00       	push   $0x8045d4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 aa 1c 00 00       	call   801eae <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 9d 34 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 60 46 80 00       	push   $0x804660
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 7d 1c 00 00       	call   801eae <cprintf_colored>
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
  800270:	e8 74 37 00 00       	call   8039e9 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 46 80 00       	push   $0x8046d8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 18 1c 00 00       	call   801eae <cprintf_colored>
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
  8002ae:	e8 ab 33 00 00       	call   80365e <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 ee 33 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 e8 2e 00 00       	call   8031b9 <free>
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
  8002fc:	e8 a8 33 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 47 80 00       	push   $0x804710
  800318:	6a 0c                	push   $0xc
  80031a:	e8 8f 1b 00 00       	call   801eae <cprintf_colored>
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
  8003b4:	68 5c 47 80 00       	push   $0x80475c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 ee 1a 00 00       	call   801eae <cprintf_colored>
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
  8003d8:	e8 0c 36 00 00       	call   8039e9 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 98 47 80 00       	push   $0x804798
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 b0 1a 00 00       	call   801eae <cprintf_colored>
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
  800414:	68 d0 47 80 00       	push   $0x8047d0
  800419:	6a 03                	push   $0x3
  80041b:	e8 8e 1a 00 00       	call   801eae <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 46 2b 00 00       	call   802f73 <malloc>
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
  800479:	68 1c 48 80 00       	push   $0x80481c
  80047e:	6a 03                	push   $0x3
  800480:	e8 29 1a 00 00       	call   801eae <cprintf_colored>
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
  800542:	68 4c 48 80 00       	push   $0x80484c
  800547:	6a 0c                	push   $0xc
  800549:	e8 60 19 00 00       	call   801eae <cprintf_colored>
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
  80061c:	68 4c 48 80 00       	push   $0x80484c
  800621:	6a 0c                	push   $0xc
  800623:	e8 86 18 00 00       	call   801eae <cprintf_colored>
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
  8006f6:	68 4c 48 80 00       	push   $0x80484c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 ac 17 00 00       	call   801eae <cprintf_colored>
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
  8007d0:	68 4c 48 80 00       	push   $0x80484c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 d2 16 00 00       	call   801eae <cprintf_colored>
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
  8008aa:	68 4c 48 80 00       	push   $0x80484c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 f8 15 00 00       	call   801eae <cprintf_colored>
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
  800984:	68 4c 48 80 00       	push   $0x80484c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 1e 15 00 00       	call   801eae <cprintf_colored>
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
  800a82:	68 4c 48 80 00       	push   $0x80484c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 20 14 00 00       	call   801eae <cprintf_colored>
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
  800b80:	68 4c 48 80 00       	push   $0x80484c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 22 13 00 00       	call   801eae <cprintf_colored>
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
  800c7e:	68 4c 48 80 00       	push   $0x80484c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 24 12 00 00       	call   801eae <cprintf_colored>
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
  800d7c:	68 4c 48 80 00       	push   $0x80484c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 26 11 00 00       	call   801eae <cprintf_colored>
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
  800e69:	68 4c 48 80 00       	push   $0x80484c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 39 10 00 00       	call   801eae <cprintf_colored>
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
  800f56:	68 4c 48 80 00       	push   $0x80484c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 4c 0f 00 00       	call   801eae <cprintf_colored>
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
  801043:	68 4c 48 80 00       	push   $0x80484c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 5f 0e 00 00       	call   801eae <cprintf_colored>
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
  801066:	68 9e 48 80 00       	push   $0x80489e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 3c 0e 00 00       	call   801eae <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 d3 25 00 00       	call   80365e <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 13 26 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 ad 1e 00 00       	call   802f73 <malloc>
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
  8010f0:	68 bc 48 80 00       	push   $0x8048bc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 b2 0d 00 00       	call   801eae <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 a5 25 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 48 80 00       	push   $0x8048f8
  801121:	6a 0c                	push   $0xc
  801123:	e8 86 0d 00 00       	call   801eae <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 2e 25 00 00       	call   80365e <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 49 80 00       	push   $0x804968
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 5a 0d 00 00       	call   801eae <cprintf_colored>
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
  80117e:	e8 f0 1d 00 00       	call   802f73 <malloc>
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
  801225:	68 b0 49 80 00       	push   $0x8049b0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 7d 0c 00 00       	call   801eae <cprintf_colored>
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
  801256:	e8 8e 27 00 00       	call   8039e9 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 4a 80 00       	push   $0x804a10
  801275:	6a 0c                	push   $0xc
  801277:	e8 32 0c 00 00       	call   801eae <cprintf_colored>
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
  801297:	e8 ac 14 00 00       	call   802748 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 a2 23 00 00       	call   80365e <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 e5 23 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 54 4a 80 00       	push   $0x804a54
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 bc 0b 00 00       	call   801eae <cprintf_colored>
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
  801339:	68 8c 4a 80 00       	push   $0x804a8c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 ab 4a 80 00       	push   $0x804aab
  801348:	e8 66 08 00 00       	call   801bb3 <_panic>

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
  801391:	68 c8 4a 80 00       	push   $0x804ac8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 ab 4a 80 00       	push   $0x804aab
  8013a0:	e8 0e 08 00 00       	call   801bb3 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 4a 80 00       	push   $0x804ae8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 fa 0a 00 00       	call   801eae <cprintf_colored>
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
  8013e3:	68 40 4b 80 00       	push   $0x804b40
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 bf 0a 00 00       	call   801eae <cprintf_colored>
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
  801420:	68 8c 4b 80 00       	push   $0x804b8c
  801425:	6a 03                	push   $0x3
  801427:	e8 82 0a 00 00       	call   801eae <cprintf_colored>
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
  80149f:	68 cc 4b 80 00       	push   $0x804bcc
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 03 0a 00 00       	call   801eae <cprintf_colored>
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
  80155a:	68 24 4c 80 00       	push   $0x804c24
  80155f:	6a 03                	push   $0x3
  801561:	e8 48 09 00 00       	call   801eae <cprintf_colored>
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
  8015fe:	68 4b 4c 80 00       	push   $0x804c4b
  801603:	6a 0c                	push   $0xc
  801605:	e8 a4 08 00 00       	call   801eae <cprintf_colored>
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
  80162b:	68 60 4c 80 00       	push   $0x804c60
  801630:	6a 03                	push   $0x3
  801632:	e8 77 08 00 00       	call   801eae <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 5c 20 00 00       	call   8036a9 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 8c 4c 80 00       	push   $0x804c8c
  801667:	6a 0c                	push   $0xc
  801669:	e8 40 08 00 00       	call   801eae <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 e5 1f 00 00       	call   80365e <sys_calculate_free_frames>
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
  8016cd:	68 f8 4c 80 00       	push   $0x804cf8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 d5 07 00 00       	call   801eae <cprintf_colored>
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
  8016f2:	81 ec d4 00 00 00    	sub    $0xd4,%esp
	printStats = 0;
  8016f8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016ff:	00 00 00 

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801702:	a1 38 62 94 00       	mov    0x946238,%eax
  801707:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  80170d:	a1 38 62 94 00       	mov    0x946238,%eax
  801712:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  801718:	39 c2                	cmp    %eax,%edx
  80171a:	72 14                	jb     801730 <_main+0x42>
			panic("InitialWSError1: Please increase the WS size");
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	68 50 4d 80 00       	push   $0x804d50
  801724:	6a 1a                	push   $0x1a
  801726:	68 7d 4d 80 00       	push   $0x804d7d
  80172b:	e8 83 04 00 00       	call   801bb3 <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/
	int eval = 0;
  801730:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool correct ;

	correct = 1;
  801737:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	//Create some areas in PAGE allocators
	cprintf_colored(TEXT_cyan,"%~\n1 Create some allocations\n");
  80173e:	83 ec 08             	sub    $0x8,%esp
  801741:	68 91 4d 80 00       	push   $0x804d91
  801746:	6a 03                	push   $0x3
  801748:	e8 61 07 00 00       	call   801eae <cprintf_colored>
  80174d:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_page_allocations();
  801750:	e8 b1 ec ff ff       	call   800406 <initial_page_allocations>
  801755:	89 45 f4             	mov    %eax,-0xc(%ebp)
		eval = ROUNDUP(eval * 70 / 100, 5); //rescale
  801758:	c7 45 e0 05 00 00 00 	movl   $0x5,-0x20(%ebp)
  80175f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801762:	89 d0                	mov    %edx,%eax
  801764:	c1 e0 02             	shl    $0x2,%eax
  801767:	01 d0                	add    %edx,%eax
  801769:	01 c0                	add    %eax,%eax
  80176b:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  801772:	89 d1                	mov    %edx,%ecx
  801774:	29 c1                	sub    %eax,%ecx
  801776:	b8 1f 85 eb 51       	mov    $0x51eb851f,%eax
  80177b:	f7 e9                	imul   %ecx
  80177d:	c1 fa 05             	sar    $0x5,%edx
  801780:	89 c8                	mov    %ecx,%eax
  801782:	c1 f8 1f             	sar    $0x1f,%eax
  801785:	29 c2                	sub    %eax,%edx
  801787:	89 d0                	mov    %edx,%eax
  801789:	89 c2                	mov    %eax,%edx
  80178b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80178e:	01 d0                	add    %edx,%eax
  801790:	48                   	dec    %eax
  801791:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801794:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801797:	ba 00 00 00 00       	mov    $0x0,%edx
  80179c:	f7 75 e0             	divl   -0x20(%ebp)
  80179f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a2:	29 d0                	sub    %edx,%eax
  8017a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}

	//2. Check BREAK
	correct = 1;
  8017a7:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n2. Check Page Allocator BREAK [10%]\n");
  8017ae:	83 ec 08             	sub    $0x8,%esp
  8017b1:	68 b0 4d 80 00       	push   $0x804db0
  8017b6:	6a 03                	push   $0x3
  8017b8:	e8 f1 06 00 00       	call   801eae <cprintf_colored>
  8017bd:	83 c4 10             	add    $0x10,%esp
	{
		uint32 allocSizes = PAGE_SIZE; /*since 1 page is preallocated for initial Buddy*/
  8017c0:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
		for (int i = 0; i < allocIndex; ++i)
  8017c7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017ce:	eb 30                	jmp    801800 <_main+0x112>
		{
			allocSizes += ROUNDUP(requestedSizes[i], PAGE_SIZE);
  8017d0:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8017d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017da:	8b 14 85 60 61 80 00 	mov    0x806160(,%eax,4),%edx
  8017e1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017e4:	01 d0                	add    %edx,%eax
  8017e6:	48                   	dec    %eax
  8017e7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8017ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017ed:	ba 00 00 00 00       	mov    $0x0,%edx
  8017f2:	f7 75 d8             	divl   -0x28(%ebp)
  8017f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017f8:	29 d0                	sub    %edx,%eax
  8017fa:	01 45 ec             	add    %eax,-0x14(%ebp)
	//2. Check BREAK
	correct = 1;
	cprintf_colored(TEXT_cyan,"%~\n2. Check Page Allocator BREAK [10%]\n");
	{
		uint32 allocSizes = PAGE_SIZE; /*since 1 page is preallocated for initial Buddy*/
		for (int i = 0; i < allocIndex; ++i)
  8017fd:	ff 45 e8             	incl   -0x18(%ebp)
  801800:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801805:	39 45 e8             	cmp    %eax,-0x18(%ebp)
  801808:	7c c6                	jl     8017d0 <_main+0xe2>
		{
			allocSizes += ROUNDUP(requestedSizes[i], PAGE_SIZE);
		}
		uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + allocSizes;
  80180a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80180d:	05 00 00 00 80       	add    $0x80000000,%eax
  801812:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if(uheapPageAllocBreak != expectedVA) {correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedVA, uheapPageAllocBreak);}
  801815:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80181a:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80181d:	74 1f                	je     80183e <_main+0x150>
  80181f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801826:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80182b:	50                   	push   %eax
  80182c:	ff 75 d0             	pushl  -0x30(%ebp)
  80182f:	68 d8 4d 80 00       	push   $0x804dd8
  801834:	6a 0c                	push   $0xc
  801836:	e8 73 06 00 00       	call   801eae <cprintf_colored>
  80183b:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 10;
  80183e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801842:	74 04                	je     801848 <_main+0x15a>
  801844:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	correct = 1;
  801848:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	//3. Check Content
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
  80184f:	8d 95 2c ff ff ff    	lea    -0xd4(%ebp),%edx
  801855:	b9 28 00 00 00       	mov    $0x28,%ecx
  80185a:	b8 00 00 00 00       	mov    $0x0,%eax
  80185f:	89 d7                	mov    %edx,%edi
  801861:	f3 ab                	rep stos %eax,%es:(%edi)
	cprintf_colored(TEXT_cyan,"%~\n3. Check Content [20%]\n");
  801863:	83 ec 08             	sub    $0x8,%esp
  801866:	68 10 4e 80 00       	push   $0x804e10
  80186b:	6a 03                	push   $0x3
  80186d:	e8 3c 06 00 00       	call   801eae <cprintf_colored>
  801872:	83 c4 10             	add    $0x10,%esp
	{
		for (int i = 0; i < allocIndex; ++i)
  801875:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80187c:	e9 97 00 00 00       	jmp    801918 <_main+0x22a>
		{
			char* ptr = (char*)ptr_allocations[i];
  801881:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801884:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80188b:	89 45 cc             	mov    %eax,-0x34(%ebp)
			sums[i] += ptr[0] ;
  80188e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801891:	8b 94 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%edx
  801898:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80189b:	8a 00                	mov    (%eax),%al
  80189d:	0f be c0             	movsbl %al,%eax
  8018a0:	01 c2                	add    %eax,%edx
  8018a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018a5:	89 94 85 2c ff ff ff 	mov    %edx,-0xd4(%ebp,%eax,4)
			sums[i] += ptr[lastIndices[i]] ;
  8018ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018af:	8b 94 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%edx
  8018b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018b9:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
  8018c0:	89 c1                	mov    %eax,%ecx
  8018c2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018c5:	01 c8                	add    %ecx,%eax
  8018c7:	8a 00                	mov    (%eax),%al
  8018c9:	0f be c0             	movsbl %al,%eax
  8018cc:	01 c2                	add    %eax,%edx
  8018ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018d1:	89 94 85 2c ff ff ff 	mov    %edx,-0xd4(%ebp,%eax,4)
			if (sums[i] != (maxByte + maxByte))
  8018d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018db:	8b 84 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%eax
  8018e2:	3d fe 00 00 00       	cmp    $0xfe,%eax
  8018e7:	74 2c                	je     801915 <_main+0x227>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in allocation#%d. Expected = %d, Actual = %d\n", i, maxByte + maxByte, sums[i]); }
  8018e9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018f3:	8b 84 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%eax
  8018fa:	83 ec 0c             	sub    $0xc,%esp
  8018fd:	50                   	push   %eax
  8018fe:	68 fe 00 00 00       	push   $0xfe
  801903:	ff 75 e4             	pushl  -0x1c(%ebp)
  801906:	68 2c 4e 80 00       	push   $0x804e2c
  80190b:	6a 0c                	push   $0xc
  80190d:	e8 9c 05 00 00       	call   801eae <cprintf_colored>
  801912:	83 c4 20             	add    $0x20,%esp

	//3. Check Content
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
	cprintf_colored(TEXT_cyan,"%~\n3. Check Content [20%]\n");
	{
		for (int i = 0; i < allocIndex; ++i)
  801915:	ff 45 e4             	incl   -0x1c(%ebp)
  801918:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  80191d:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801920:	0f 8c 5b ff ff ff    	jl     801881 <_main+0x193>
			sums[i] += ptr[lastIndices[i]] ;
			if (sums[i] != (maxByte + maxByte))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in allocation#%d. Expected = %d, Actual = %d\n", i, maxByte + maxByte, sums[i]); }
		}
	}
	if (correct) eval += 20;
  801926:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80192a:	74 04                	je     801930 <_main+0x242>
  80192c:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	correct = 1;
  801930:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest malloc (1) [PAGE ALLOCATOR] completed. Eval = %d\n", eval);
  801937:	83 ec 04             	sub    $0x4,%esp
  80193a:	ff 75 f4             	pushl  -0xc(%ebp)
  80193d:	68 6c 4e 80 00       	push   $0x804e6c
  801942:	6a 0a                	push   $0xa
  801944:	e8 65 05 00 00       	call   801eae <cprintf_colored>
  801949:	83 c4 10             	add    $0x10,%esp

	return;
  80194c:	90                   	nop
}
  80194d:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801950:	c9                   	leave  
  801951:	c3                   	ret    

00801952 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801952:	55                   	push   %ebp
  801953:	89 e5                	mov    %esp,%ebp
  801955:	57                   	push   %edi
  801956:	56                   	push   %esi
  801957:	53                   	push   %ebx
  801958:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80195e:	e8 c3 1e 00 00       	call   803826 <sys_getenvindex>
  801963:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801966:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801969:	89 d0                	mov    %edx,%eax
  80196b:	c1 e0 03             	shl    $0x3,%eax
  80196e:	01 d0                	add    %edx,%eax
  801970:	c1 e0 07             	shl    $0x7,%eax
  801973:	01 d0                	add    %edx,%eax
  801975:	c1 e0 02             	shl    $0x2,%eax
  801978:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80197d:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801982:	a1 38 62 94 00       	mov    0x946238,%eax
  801987:	8a 40 18             	mov    0x18(%eax),%al
  80198a:	84 c0                	test   %al,%al
  80198c:	74 0d                	je     80199b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80198e:	a1 38 62 94 00       	mov    0x946238,%eax
  801993:	83 c0 18             	add    $0x18,%eax
  801996:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80199b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80199f:	7e 0a                	jle    8019ab <libmain+0x59>
		binaryname = argv[0];
  8019a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a4:	8b 00                	mov    (%eax),%eax
  8019a6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  8019ab:	83 ec 08             	sub    $0x8,%esp
  8019ae:	ff 75 0c             	pushl  0xc(%ebp)
  8019b1:	ff 75 08             	pushl  0x8(%ebp)
  8019b4:	e8 35 fd ff ff       	call   8016ee <_main>
  8019b9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8019bc:	a1 00 60 80 00       	mov    0x806000,%eax
  8019c1:	85 c0                	test   %eax,%eax
  8019c3:	0f 84 b8 01 00 00    	je     801b81 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8019c9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8019cf:	bb e4 4f 80 00       	mov    $0x804fe4,%ebx
  8019d4:	ba 0e 00 00 00       	mov    $0xe,%edx
  8019d9:	89 c7                	mov    %eax,%edi
  8019db:	89 de                	mov    %ebx,%esi
  8019dd:	89 d1                	mov    %edx,%ecx
  8019df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8019e1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8019e7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8019ec:	b0 00                	mov    $0x0,%al
  8019ee:	89 d7                	mov    %edx,%edi
  8019f0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8019f2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8019f9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8019fc:	83 ec 08             	sub    $0x8,%esp
  8019ff:	50                   	push   %eax
  801a00:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801a06:	50                   	push   %eax
  801a07:	e8 1a 20 00 00       	call   803a26 <sys_utilities>
  801a0c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801a0f:	e8 9a 1b 00 00       	call   8035ae <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801a14:	83 ec 0c             	sub    $0xc,%esp
  801a17:	68 c0 4e 80 00       	push   $0x804ec0
  801a1c:	e8 60 04 00 00       	call   801e81 <cprintf>
  801a21:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801a24:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a27:	85 c0                	test   %eax,%eax
  801a29:	74 58                	je     801a83 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801a2b:	e8 14 20 00 00       	call   803a44 <sys_get_optimal_num_faults>
  801a30:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801a33:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801a39:	bb 48 50 80 00       	mov    $0x805048,%ebx
  801a3e:	ba 11 00 00 00       	mov    $0x11,%edx
  801a43:	89 c7                	mov    %eax,%edi
  801a45:	89 de                	mov    %ebx,%esi
  801a47:	89 d1                	mov    %edx,%ecx
  801a49:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801a4b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801a4e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801a53:	b0 00                	mov    $0x0,%al
  801a55:	89 d7                	mov    %edx,%edi
  801a57:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801a59:	83 ec 08             	sub    $0x8,%esp
  801a5c:	ff 75 dc             	pushl  -0x24(%ebp)
  801a5f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801a65:	50                   	push   %eax
  801a66:	e8 bb 1f 00 00       	call   803a26 <sys_utilities>
  801a6b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801a6e:	83 ec 08             	sub    $0x8,%esp
  801a71:	ff 75 dc             	pushl  -0x24(%ebp)
  801a74:	68 e8 4e 80 00       	push   $0x804ee8
  801a79:	e8 03 04 00 00       	call   801e81 <cprintf>
  801a7e:	83 c4 10             	add    $0x10,%esp
  801a81:	eb 59                	jmp    801adc <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801a83:	a1 38 62 94 00       	mov    0x946238,%eax
  801a88:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  801a8e:	a1 38 62 94 00       	mov    0x946238,%eax
  801a93:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801a99:	83 ec 04             	sub    $0x4,%esp
  801a9c:	52                   	push   %edx
  801a9d:	50                   	push   %eax
  801a9e:	68 0c 4f 80 00       	push   $0x804f0c
  801aa3:	e8 d9 03 00 00       	call   801e81 <cprintf>
  801aa8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801aab:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab0:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  801ab6:	a1 38 62 94 00       	mov    0x946238,%eax
  801abb:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  801ac1:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801acc:	51                   	push   %ecx
  801acd:	52                   	push   %edx
  801ace:	50                   	push   %eax
  801acf:	68 34 4f 80 00       	push   $0x804f34
  801ad4:	e8 a8 03 00 00       	call   801e81 <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801adc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae1:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801ae7:	83 ec 08             	sub    $0x8,%esp
  801aea:	50                   	push   %eax
  801aeb:	68 8c 4f 80 00       	push   $0x804f8c
  801af0:	e8 8c 03 00 00       	call   801e81 <cprintf>
  801af5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801af8:	83 ec 0c             	sub    $0xc,%esp
  801afb:	68 a0 4f 80 00       	push   $0x804fa0
  801b00:	e8 7c 03 00 00       	call   801e81 <cprintf>
  801b05:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b08:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b0f:	eb 29                	jmp    801b3a <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801b11:	a1 38 62 94 00       	mov    0x946238,%eax
  801b16:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b19:	81 c2 74 04 00 00    	add    $0x474,%edx
  801b1f:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  801b23:	83 ec 04             	sub    $0x4,%esp
  801b26:	50                   	push   %eax
  801b27:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b2a:	68 b7 4f 80 00       	push   $0x804fb7
  801b2f:	e8 4d 03 00 00       	call   801e81 <cprintf>
  801b34:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b37:	ff 45 e4             	incl   -0x1c(%ebp)
  801b3a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b3e:	7e d1                	jle    801b11 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801b40:	83 ec 0c             	sub    $0xc,%esp
  801b43:	68 c6 4f 80 00       	push   $0x804fc6
  801b48:	e8 34 03 00 00       	call   801e81 <cprintf>
  801b4d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801b50:	a1 38 62 94 00       	mov    0x946238,%eax
  801b55:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801b5b:	83 ec 08             	sub    $0x8,%esp
  801b5e:	50                   	push   %eax
  801b5f:	68 ca 4f 80 00       	push   $0x804fca
  801b64:	e8 18 03 00 00       	call   801e81 <cprintf>
  801b69:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801b6c:	83 ec 0c             	sub    $0xc,%esp
  801b6f:	68 c0 4e 80 00       	push   $0x804ec0
  801b74:	e8 08 03 00 00       	call   801e81 <cprintf>
  801b79:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801b7c:	e8 47 1a 00 00       	call   8035c8 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801b81:	e8 1f 00 00 00       	call   801ba5 <exit>
}
  801b86:	90                   	nop
  801b87:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801b8a:	5b                   	pop    %ebx
  801b8b:	5e                   	pop    %esi
  801b8c:	5f                   	pop    %edi
  801b8d:	5d                   	pop    %ebp
  801b8e:	c3                   	ret    

00801b8f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801b8f:	55                   	push   %ebp
  801b90:	89 e5                	mov    %esp,%ebp
  801b92:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801b95:	83 ec 0c             	sub    $0xc,%esp
  801b98:	6a 00                	push   $0x0
  801b9a:	e8 53 1c 00 00       	call   8037f2 <sys_destroy_env>
  801b9f:	83 c4 10             	add    $0x10,%esp
}
  801ba2:	90                   	nop
  801ba3:	c9                   	leave  
  801ba4:	c3                   	ret    

00801ba5 <exit>:

void
exit(void)
{
  801ba5:	55                   	push   %ebp
  801ba6:	89 e5                	mov    %esp,%ebp
  801ba8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801bab:	e8 a8 1c 00 00       	call   803858 <sys_exit_env>
}
  801bb0:	90                   	nop
  801bb1:	c9                   	leave  
  801bb2:	c3                   	ret    

00801bb3 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801bb3:	55                   	push   %ebp
  801bb4:	89 e5                	mov    %esp,%ebp
  801bb6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801bb9:	8d 45 10             	lea    0x10(%ebp),%eax
  801bbc:	83 c0 04             	add    $0x4,%eax
  801bbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801bc2:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801bc7:	85 c0                	test   %eax,%eax
  801bc9:	74 16                	je     801be1 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801bcb:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801bd0:	83 ec 08             	sub    $0x8,%esp
  801bd3:	50                   	push   %eax
  801bd4:	68 ac 50 80 00       	push   $0x8050ac
  801bd9:	e8 a3 02 00 00       	call   801e81 <cprintf>
  801bde:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801be1:	a1 04 60 80 00       	mov    0x806004,%eax
  801be6:	83 ec 0c             	sub    $0xc,%esp
  801be9:	ff 75 0c             	pushl  0xc(%ebp)
  801bec:	ff 75 08             	pushl  0x8(%ebp)
  801bef:	50                   	push   %eax
  801bf0:	68 b4 50 80 00       	push   $0x8050b4
  801bf5:	6a 74                	push   $0x74
  801bf7:	e8 b2 02 00 00       	call   801eae <cprintf_colored>
  801bfc:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801bff:	8b 45 10             	mov    0x10(%ebp),%eax
  801c02:	83 ec 08             	sub    $0x8,%esp
  801c05:	ff 75 f4             	pushl  -0xc(%ebp)
  801c08:	50                   	push   %eax
  801c09:	e8 04 02 00 00       	call   801e12 <vcprintf>
  801c0e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801c11:	83 ec 08             	sub    $0x8,%esp
  801c14:	6a 00                	push   $0x0
  801c16:	68 dc 50 80 00       	push   $0x8050dc
  801c1b:	e8 f2 01 00 00       	call   801e12 <vcprintf>
  801c20:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801c23:	e8 7d ff ff ff       	call   801ba5 <exit>

	// should not return here
	while (1) ;
  801c28:	eb fe                	jmp    801c28 <_panic+0x75>

00801c2a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801c2a:	55                   	push   %ebp
  801c2b:	89 e5                	mov    %esp,%ebp
  801c2d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801c30:	a1 38 62 94 00       	mov    0x946238,%eax
  801c35:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c3e:	39 c2                	cmp    %eax,%edx
  801c40:	74 14                	je     801c56 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801c42:	83 ec 04             	sub    $0x4,%esp
  801c45:	68 e0 50 80 00       	push   $0x8050e0
  801c4a:	6a 26                	push   $0x26
  801c4c:	68 2c 51 80 00       	push   $0x80512c
  801c51:	e8 5d ff ff ff       	call   801bb3 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801c56:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801c5d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c64:	e9 c5 00 00 00       	jmp    801d2e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801c69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c6c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c73:	8b 45 08             	mov    0x8(%ebp),%eax
  801c76:	01 d0                	add    %edx,%eax
  801c78:	8b 00                	mov    (%eax),%eax
  801c7a:	85 c0                	test   %eax,%eax
  801c7c:	75 08                	jne    801c86 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801c7e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801c81:	e9 a5 00 00 00       	jmp    801d2b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801c86:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c8d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801c94:	eb 69                	jmp    801cff <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801c96:	a1 38 62 94 00       	mov    0x946238,%eax
  801c9b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ca1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ca4:	89 d0                	mov    %edx,%eax
  801ca6:	01 c0                	add    %eax,%eax
  801ca8:	01 d0                	add    %edx,%eax
  801caa:	c1 e0 03             	shl    $0x3,%eax
  801cad:	01 c8                	add    %ecx,%eax
  801caf:	8a 40 04             	mov    0x4(%eax),%al
  801cb2:	84 c0                	test   %al,%al
  801cb4:	75 46                	jne    801cfc <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cb6:	a1 38 62 94 00       	mov    0x946238,%eax
  801cbb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801cc1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801cc4:	89 d0                	mov    %edx,%eax
  801cc6:	01 c0                	add    %eax,%eax
  801cc8:	01 d0                	add    %edx,%eax
  801cca:	c1 e0 03             	shl    $0x3,%eax
  801ccd:	01 c8                	add    %ecx,%eax
  801ccf:	8b 00                	mov    (%eax),%eax
  801cd1:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801cd4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cd7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cdc:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801cde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ce1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ceb:	01 c8                	add    %ecx,%eax
  801ced:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cef:	39 c2                	cmp    %eax,%edx
  801cf1:	75 09                	jne    801cfc <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801cf3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801cfa:	eb 15                	jmp    801d11 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cfc:	ff 45 e8             	incl   -0x18(%ebp)
  801cff:	a1 38 62 94 00       	mov    0x946238,%eax
  801d04:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0d:	39 c2                	cmp    %eax,%edx
  801d0f:	77 85                	ja     801c96 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801d11:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d15:	75 14                	jne    801d2b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801d17:	83 ec 04             	sub    $0x4,%esp
  801d1a:	68 38 51 80 00       	push   $0x805138
  801d1f:	6a 3a                	push   $0x3a
  801d21:	68 2c 51 80 00       	push   $0x80512c
  801d26:	e8 88 fe ff ff       	call   801bb3 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801d2b:	ff 45 f0             	incl   -0x10(%ebp)
  801d2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d31:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801d34:	0f 8c 2f ff ff ff    	jl     801c69 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801d3a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d41:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801d48:	eb 26                	jmp    801d70 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801d4a:	a1 38 62 94 00       	mov    0x946238,%eax
  801d4f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d55:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d58:	89 d0                	mov    %edx,%eax
  801d5a:	01 c0                	add    %eax,%eax
  801d5c:	01 d0                	add    %edx,%eax
  801d5e:	c1 e0 03             	shl    $0x3,%eax
  801d61:	01 c8                	add    %ecx,%eax
  801d63:	8a 40 04             	mov    0x4(%eax),%al
  801d66:	3c 01                	cmp    $0x1,%al
  801d68:	75 03                	jne    801d6d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801d6a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d6d:	ff 45 e0             	incl   -0x20(%ebp)
  801d70:	a1 38 62 94 00       	mov    0x946238,%eax
  801d75:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d7e:	39 c2                	cmp    %eax,%edx
  801d80:	77 c8                	ja     801d4a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801d82:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d85:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801d88:	74 14                	je     801d9e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801d8a:	83 ec 04             	sub    $0x4,%esp
  801d8d:	68 8c 51 80 00       	push   $0x80518c
  801d92:	6a 44                	push   $0x44
  801d94:	68 2c 51 80 00       	push   $0x80512c
  801d99:	e8 15 fe ff ff       	call   801bb3 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801d9e:	90                   	nop
  801d9f:	c9                   	leave  
  801da0:	c3                   	ret    

00801da1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801da1:	55                   	push   %ebp
  801da2:	89 e5                	mov    %esp,%ebp
  801da4:	53                   	push   %ebx
  801da5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dab:	8b 00                	mov    (%eax),%eax
  801dad:	8d 48 01             	lea    0x1(%eax),%ecx
  801db0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801db3:	89 0a                	mov    %ecx,(%edx)
  801db5:	8b 55 08             	mov    0x8(%ebp),%edx
  801db8:	88 d1                	mov    %dl,%cl
  801dba:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dbd:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801dc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc4:	8b 00                	mov    (%eax),%eax
  801dc6:	3d ff 00 00 00       	cmp    $0xff,%eax
  801dcb:	75 30                	jne    801dfd <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801dcd:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801dd3:	a0 40 62 94 00       	mov    0x946240,%al
  801dd8:	0f b6 c0             	movzbl %al,%eax
  801ddb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801dde:	8b 09                	mov    (%ecx),%ecx
  801de0:	89 cb                	mov    %ecx,%ebx
  801de2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801de5:	83 c1 08             	add    $0x8,%ecx
  801de8:	52                   	push   %edx
  801de9:	50                   	push   %eax
  801dea:	53                   	push   %ebx
  801deb:	51                   	push   %ecx
  801dec:	e8 79 17 00 00       	call   80356a <sys_cputs>
  801df1:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801df4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801df7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801dfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e00:	8b 40 04             	mov    0x4(%eax),%eax
  801e03:	8d 50 01             	lea    0x1(%eax),%edx
  801e06:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e09:	89 50 04             	mov    %edx,0x4(%eax)
}
  801e0c:	90                   	nop
  801e0d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e10:	c9                   	leave  
  801e11:	c3                   	ret    

00801e12 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801e12:	55                   	push   %ebp
  801e13:	89 e5                	mov    %esp,%ebp
  801e15:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801e1b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801e22:	00 00 00 
	b.cnt = 0;
  801e25:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801e2c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801e2f:	ff 75 0c             	pushl  0xc(%ebp)
  801e32:	ff 75 08             	pushl  0x8(%ebp)
  801e35:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e3b:	50                   	push   %eax
  801e3c:	68 a1 1d 80 00       	push   $0x801da1
  801e41:	e8 5a 02 00 00       	call   8020a0 <vprintfmt>
  801e46:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801e49:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  801e4f:	a0 40 62 94 00       	mov    0x946240,%al
  801e54:	0f b6 c0             	movzbl %al,%eax
  801e57:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801e5d:	52                   	push   %edx
  801e5e:	50                   	push   %eax
  801e5f:	51                   	push   %ecx
  801e60:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e66:	83 c0 08             	add    $0x8,%eax
  801e69:	50                   	push   %eax
  801e6a:	e8 fb 16 00 00       	call   80356a <sys_cputs>
  801e6f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801e72:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801e79:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801e7f:	c9                   	leave  
  801e80:	c3                   	ret    

00801e81 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801e81:	55                   	push   %ebp
  801e82:	89 e5                	mov    %esp,%ebp
  801e84:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801e87:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801e8e:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e91:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e94:	8b 45 08             	mov    0x8(%ebp),%eax
  801e97:	83 ec 08             	sub    $0x8,%esp
  801e9a:	ff 75 f4             	pushl  -0xc(%ebp)
  801e9d:	50                   	push   %eax
  801e9e:	e8 6f ff ff ff       	call   801e12 <vcprintf>
  801ea3:	83 c4 10             	add    $0x10,%esp
  801ea6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801ea9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801eac:	c9                   	leave  
  801ead:	c3                   	ret    

00801eae <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801eae:	55                   	push   %ebp
  801eaf:	89 e5                	mov    %esp,%ebp
  801eb1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801eb4:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebe:	c1 e0 08             	shl    $0x8,%eax
  801ec1:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  801ec6:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ec9:	83 c0 04             	add    $0x4,%eax
  801ecc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801ecf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ed2:	83 ec 08             	sub    $0x8,%esp
  801ed5:	ff 75 f4             	pushl  -0xc(%ebp)
  801ed8:	50                   	push   %eax
  801ed9:	e8 34 ff ff ff       	call   801e12 <vcprintf>
  801ede:	83 c4 10             	add    $0x10,%esp
  801ee1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801ee4:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  801eeb:	07 00 00 

	return cnt;
  801eee:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ef1:	c9                   	leave  
  801ef2:	c3                   	ret    

00801ef3 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801ef3:	55                   	push   %ebp
  801ef4:	89 e5                	mov    %esp,%ebp
  801ef6:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801ef9:	e8 b0 16 00 00       	call   8035ae <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801efe:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f01:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801f04:	8b 45 08             	mov    0x8(%ebp),%eax
  801f07:	83 ec 08             	sub    $0x8,%esp
  801f0a:	ff 75 f4             	pushl  -0xc(%ebp)
  801f0d:	50                   	push   %eax
  801f0e:	e8 ff fe ff ff       	call   801e12 <vcprintf>
  801f13:	83 c4 10             	add    $0x10,%esp
  801f16:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801f19:	e8 aa 16 00 00       	call   8035c8 <sys_unlock_cons>
	return cnt;
  801f1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f21:	c9                   	leave  
  801f22:	c3                   	ret    

00801f23 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801f23:	55                   	push   %ebp
  801f24:	89 e5                	mov    %esp,%ebp
  801f26:	53                   	push   %ebx
  801f27:	83 ec 14             	sub    $0x14,%esp
  801f2a:	8b 45 10             	mov    0x10(%ebp),%eax
  801f2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801f30:	8b 45 14             	mov    0x14(%ebp),%eax
  801f33:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801f36:	8b 45 18             	mov    0x18(%ebp),%eax
  801f39:	ba 00 00 00 00       	mov    $0x0,%edx
  801f3e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f41:	77 55                	ja     801f98 <printnum+0x75>
  801f43:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f46:	72 05                	jb     801f4d <printnum+0x2a>
  801f48:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801f4b:	77 4b                	ja     801f98 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801f4d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801f50:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801f53:	8b 45 18             	mov    0x18(%ebp),%eax
  801f56:	ba 00 00 00 00       	mov    $0x0,%edx
  801f5b:	52                   	push   %edx
  801f5c:	50                   	push   %eax
  801f5d:	ff 75 f4             	pushl  -0xc(%ebp)
  801f60:	ff 75 f0             	pushl  -0x10(%ebp)
  801f63:	e8 f8 22 00 00       	call   804260 <__udivdi3>
  801f68:	83 c4 10             	add    $0x10,%esp
  801f6b:	83 ec 04             	sub    $0x4,%esp
  801f6e:	ff 75 20             	pushl  0x20(%ebp)
  801f71:	53                   	push   %ebx
  801f72:	ff 75 18             	pushl  0x18(%ebp)
  801f75:	52                   	push   %edx
  801f76:	50                   	push   %eax
  801f77:	ff 75 0c             	pushl  0xc(%ebp)
  801f7a:	ff 75 08             	pushl  0x8(%ebp)
  801f7d:	e8 a1 ff ff ff       	call   801f23 <printnum>
  801f82:	83 c4 20             	add    $0x20,%esp
  801f85:	eb 1a                	jmp    801fa1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801f87:	83 ec 08             	sub    $0x8,%esp
  801f8a:	ff 75 0c             	pushl  0xc(%ebp)
  801f8d:	ff 75 20             	pushl  0x20(%ebp)
  801f90:	8b 45 08             	mov    0x8(%ebp),%eax
  801f93:	ff d0                	call   *%eax
  801f95:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801f98:	ff 4d 1c             	decl   0x1c(%ebp)
  801f9b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801f9f:	7f e6                	jg     801f87 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801fa1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801fa4:	bb 00 00 00 00       	mov    $0x0,%ebx
  801fa9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801faf:	53                   	push   %ebx
  801fb0:	51                   	push   %ecx
  801fb1:	52                   	push   %edx
  801fb2:	50                   	push   %eax
  801fb3:	e8 b8 23 00 00       	call   804370 <__umoddi3>
  801fb8:	83 c4 10             	add    $0x10,%esp
  801fbb:	05 f4 53 80 00       	add    $0x8053f4,%eax
  801fc0:	8a 00                	mov    (%eax),%al
  801fc2:	0f be c0             	movsbl %al,%eax
  801fc5:	83 ec 08             	sub    $0x8,%esp
  801fc8:	ff 75 0c             	pushl  0xc(%ebp)
  801fcb:	50                   	push   %eax
  801fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcf:	ff d0                	call   *%eax
  801fd1:	83 c4 10             	add    $0x10,%esp
}
  801fd4:	90                   	nop
  801fd5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fd8:	c9                   	leave  
  801fd9:	c3                   	ret    

00801fda <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801fda:	55                   	push   %ebp
  801fdb:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801fdd:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801fe1:	7e 1c                	jle    801fff <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe6:	8b 00                	mov    (%eax),%eax
  801fe8:	8d 50 08             	lea    0x8(%eax),%edx
  801feb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fee:	89 10                	mov    %edx,(%eax)
  801ff0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff3:	8b 00                	mov    (%eax),%eax
  801ff5:	83 e8 08             	sub    $0x8,%eax
  801ff8:	8b 50 04             	mov    0x4(%eax),%edx
  801ffb:	8b 00                	mov    (%eax),%eax
  801ffd:	eb 40                	jmp    80203f <getuint+0x65>
	else if (lflag)
  801fff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802003:	74 1e                	je     802023 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802005:	8b 45 08             	mov    0x8(%ebp),%eax
  802008:	8b 00                	mov    (%eax),%eax
  80200a:	8d 50 04             	lea    0x4(%eax),%edx
  80200d:	8b 45 08             	mov    0x8(%ebp),%eax
  802010:	89 10                	mov    %edx,(%eax)
  802012:	8b 45 08             	mov    0x8(%ebp),%eax
  802015:	8b 00                	mov    (%eax),%eax
  802017:	83 e8 04             	sub    $0x4,%eax
  80201a:	8b 00                	mov    (%eax),%eax
  80201c:	ba 00 00 00 00       	mov    $0x0,%edx
  802021:	eb 1c                	jmp    80203f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802023:	8b 45 08             	mov    0x8(%ebp),%eax
  802026:	8b 00                	mov    (%eax),%eax
  802028:	8d 50 04             	lea    0x4(%eax),%edx
  80202b:	8b 45 08             	mov    0x8(%ebp),%eax
  80202e:	89 10                	mov    %edx,(%eax)
  802030:	8b 45 08             	mov    0x8(%ebp),%eax
  802033:	8b 00                	mov    (%eax),%eax
  802035:	83 e8 04             	sub    $0x4,%eax
  802038:	8b 00                	mov    (%eax),%eax
  80203a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80203f:	5d                   	pop    %ebp
  802040:	c3                   	ret    

00802041 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802041:	55                   	push   %ebp
  802042:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802044:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802048:	7e 1c                	jle    802066 <getint+0x25>
		return va_arg(*ap, long long);
  80204a:	8b 45 08             	mov    0x8(%ebp),%eax
  80204d:	8b 00                	mov    (%eax),%eax
  80204f:	8d 50 08             	lea    0x8(%eax),%edx
  802052:	8b 45 08             	mov    0x8(%ebp),%eax
  802055:	89 10                	mov    %edx,(%eax)
  802057:	8b 45 08             	mov    0x8(%ebp),%eax
  80205a:	8b 00                	mov    (%eax),%eax
  80205c:	83 e8 08             	sub    $0x8,%eax
  80205f:	8b 50 04             	mov    0x4(%eax),%edx
  802062:	8b 00                	mov    (%eax),%eax
  802064:	eb 38                	jmp    80209e <getint+0x5d>
	else if (lflag)
  802066:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80206a:	74 1a                	je     802086 <getint+0x45>
		return va_arg(*ap, long);
  80206c:	8b 45 08             	mov    0x8(%ebp),%eax
  80206f:	8b 00                	mov    (%eax),%eax
  802071:	8d 50 04             	lea    0x4(%eax),%edx
  802074:	8b 45 08             	mov    0x8(%ebp),%eax
  802077:	89 10                	mov    %edx,(%eax)
  802079:	8b 45 08             	mov    0x8(%ebp),%eax
  80207c:	8b 00                	mov    (%eax),%eax
  80207e:	83 e8 04             	sub    $0x4,%eax
  802081:	8b 00                	mov    (%eax),%eax
  802083:	99                   	cltd   
  802084:	eb 18                	jmp    80209e <getint+0x5d>
	else
		return va_arg(*ap, int);
  802086:	8b 45 08             	mov    0x8(%ebp),%eax
  802089:	8b 00                	mov    (%eax),%eax
  80208b:	8d 50 04             	lea    0x4(%eax),%edx
  80208e:	8b 45 08             	mov    0x8(%ebp),%eax
  802091:	89 10                	mov    %edx,(%eax)
  802093:	8b 45 08             	mov    0x8(%ebp),%eax
  802096:	8b 00                	mov    (%eax),%eax
  802098:	83 e8 04             	sub    $0x4,%eax
  80209b:	8b 00                	mov    (%eax),%eax
  80209d:	99                   	cltd   
}
  80209e:	5d                   	pop    %ebp
  80209f:	c3                   	ret    

008020a0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8020a0:	55                   	push   %ebp
  8020a1:	89 e5                	mov    %esp,%ebp
  8020a3:	56                   	push   %esi
  8020a4:	53                   	push   %ebx
  8020a5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020a8:	eb 17                	jmp    8020c1 <vprintfmt+0x21>
			if (ch == '\0')
  8020aa:	85 db                	test   %ebx,%ebx
  8020ac:	0f 84 c1 03 00 00    	je     802473 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8020b2:	83 ec 08             	sub    $0x8,%esp
  8020b5:	ff 75 0c             	pushl  0xc(%ebp)
  8020b8:	53                   	push   %ebx
  8020b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020bc:	ff d0                	call   *%eax
  8020be:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8020c4:	8d 50 01             	lea    0x1(%eax),%edx
  8020c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8020ca:	8a 00                	mov    (%eax),%al
  8020cc:	0f b6 d8             	movzbl %al,%ebx
  8020cf:	83 fb 25             	cmp    $0x25,%ebx
  8020d2:	75 d6                	jne    8020aa <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8020d4:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8020d8:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8020df:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8020e6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8020ed:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8020f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8020f7:	8d 50 01             	lea    0x1(%eax),%edx
  8020fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8020fd:	8a 00                	mov    (%eax),%al
  8020ff:	0f b6 d8             	movzbl %al,%ebx
  802102:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802105:	83 f8 5b             	cmp    $0x5b,%eax
  802108:	0f 87 3d 03 00 00    	ja     80244b <vprintfmt+0x3ab>
  80210e:	8b 04 85 18 54 80 00 	mov    0x805418(,%eax,4),%eax
  802115:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802117:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80211b:	eb d7                	jmp    8020f4 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80211d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802121:	eb d1                	jmp    8020f4 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802123:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80212a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80212d:	89 d0                	mov    %edx,%eax
  80212f:	c1 e0 02             	shl    $0x2,%eax
  802132:	01 d0                	add    %edx,%eax
  802134:	01 c0                	add    %eax,%eax
  802136:	01 d8                	add    %ebx,%eax
  802138:	83 e8 30             	sub    $0x30,%eax
  80213b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80213e:	8b 45 10             	mov    0x10(%ebp),%eax
  802141:	8a 00                	mov    (%eax),%al
  802143:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802146:	83 fb 2f             	cmp    $0x2f,%ebx
  802149:	7e 3e                	jle    802189 <vprintfmt+0xe9>
  80214b:	83 fb 39             	cmp    $0x39,%ebx
  80214e:	7f 39                	jg     802189 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802150:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802153:	eb d5                	jmp    80212a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802155:	8b 45 14             	mov    0x14(%ebp),%eax
  802158:	83 c0 04             	add    $0x4,%eax
  80215b:	89 45 14             	mov    %eax,0x14(%ebp)
  80215e:	8b 45 14             	mov    0x14(%ebp),%eax
  802161:	83 e8 04             	sub    $0x4,%eax
  802164:	8b 00                	mov    (%eax),%eax
  802166:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802169:	eb 1f                	jmp    80218a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80216b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80216f:	79 83                	jns    8020f4 <vprintfmt+0x54>
				width = 0;
  802171:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802178:	e9 77 ff ff ff       	jmp    8020f4 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80217d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802184:	e9 6b ff ff ff       	jmp    8020f4 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802189:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80218a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80218e:	0f 89 60 ff ff ff    	jns    8020f4 <vprintfmt+0x54>
				width = precision, precision = -1;
  802194:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802197:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80219a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8021a1:	e9 4e ff ff ff       	jmp    8020f4 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8021a6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8021a9:	e9 46 ff ff ff       	jmp    8020f4 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8021ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8021b1:	83 c0 04             	add    $0x4,%eax
  8021b4:	89 45 14             	mov    %eax,0x14(%ebp)
  8021b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8021ba:	83 e8 04             	sub    $0x4,%eax
  8021bd:	8b 00                	mov    (%eax),%eax
  8021bf:	83 ec 08             	sub    $0x8,%esp
  8021c2:	ff 75 0c             	pushl  0xc(%ebp)
  8021c5:	50                   	push   %eax
  8021c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c9:	ff d0                	call   *%eax
  8021cb:	83 c4 10             	add    $0x10,%esp
			break;
  8021ce:	e9 9b 02 00 00       	jmp    80246e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8021d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8021d6:	83 c0 04             	add    $0x4,%eax
  8021d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8021dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8021df:	83 e8 04             	sub    $0x4,%eax
  8021e2:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8021e4:	85 db                	test   %ebx,%ebx
  8021e6:	79 02                	jns    8021ea <vprintfmt+0x14a>
				err = -err;
  8021e8:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8021ea:	83 fb 64             	cmp    $0x64,%ebx
  8021ed:	7f 0b                	jg     8021fa <vprintfmt+0x15a>
  8021ef:	8b 34 9d 60 52 80 00 	mov    0x805260(,%ebx,4),%esi
  8021f6:	85 f6                	test   %esi,%esi
  8021f8:	75 19                	jne    802213 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8021fa:	53                   	push   %ebx
  8021fb:	68 05 54 80 00       	push   $0x805405
  802200:	ff 75 0c             	pushl  0xc(%ebp)
  802203:	ff 75 08             	pushl  0x8(%ebp)
  802206:	e8 70 02 00 00       	call   80247b <printfmt>
  80220b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80220e:	e9 5b 02 00 00       	jmp    80246e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802213:	56                   	push   %esi
  802214:	68 0e 54 80 00       	push   $0x80540e
  802219:	ff 75 0c             	pushl  0xc(%ebp)
  80221c:	ff 75 08             	pushl  0x8(%ebp)
  80221f:	e8 57 02 00 00       	call   80247b <printfmt>
  802224:	83 c4 10             	add    $0x10,%esp
			break;
  802227:	e9 42 02 00 00       	jmp    80246e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80222c:	8b 45 14             	mov    0x14(%ebp),%eax
  80222f:	83 c0 04             	add    $0x4,%eax
  802232:	89 45 14             	mov    %eax,0x14(%ebp)
  802235:	8b 45 14             	mov    0x14(%ebp),%eax
  802238:	83 e8 04             	sub    $0x4,%eax
  80223b:	8b 30                	mov    (%eax),%esi
  80223d:	85 f6                	test   %esi,%esi
  80223f:	75 05                	jne    802246 <vprintfmt+0x1a6>
				p = "(null)";
  802241:	be 11 54 80 00       	mov    $0x805411,%esi
			if (width > 0 && padc != '-')
  802246:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80224a:	7e 6d                	jle    8022b9 <vprintfmt+0x219>
  80224c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802250:	74 67                	je     8022b9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802252:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802255:	83 ec 08             	sub    $0x8,%esp
  802258:	50                   	push   %eax
  802259:	56                   	push   %esi
  80225a:	e8 1e 03 00 00       	call   80257d <strnlen>
  80225f:	83 c4 10             	add    $0x10,%esp
  802262:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802265:	eb 16                	jmp    80227d <vprintfmt+0x1dd>
					putch(padc, putdat);
  802267:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80226b:	83 ec 08             	sub    $0x8,%esp
  80226e:	ff 75 0c             	pushl  0xc(%ebp)
  802271:	50                   	push   %eax
  802272:	8b 45 08             	mov    0x8(%ebp),%eax
  802275:	ff d0                	call   *%eax
  802277:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80227a:	ff 4d e4             	decl   -0x1c(%ebp)
  80227d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802281:	7f e4                	jg     802267 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802283:	eb 34                	jmp    8022b9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802285:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802289:	74 1c                	je     8022a7 <vprintfmt+0x207>
  80228b:	83 fb 1f             	cmp    $0x1f,%ebx
  80228e:	7e 05                	jle    802295 <vprintfmt+0x1f5>
  802290:	83 fb 7e             	cmp    $0x7e,%ebx
  802293:	7e 12                	jle    8022a7 <vprintfmt+0x207>
					putch('?', putdat);
  802295:	83 ec 08             	sub    $0x8,%esp
  802298:	ff 75 0c             	pushl  0xc(%ebp)
  80229b:	6a 3f                	push   $0x3f
  80229d:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a0:	ff d0                	call   *%eax
  8022a2:	83 c4 10             	add    $0x10,%esp
  8022a5:	eb 0f                	jmp    8022b6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8022a7:	83 ec 08             	sub    $0x8,%esp
  8022aa:	ff 75 0c             	pushl  0xc(%ebp)
  8022ad:	53                   	push   %ebx
  8022ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b1:	ff d0                	call   *%eax
  8022b3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8022b6:	ff 4d e4             	decl   -0x1c(%ebp)
  8022b9:	89 f0                	mov    %esi,%eax
  8022bb:	8d 70 01             	lea    0x1(%eax),%esi
  8022be:	8a 00                	mov    (%eax),%al
  8022c0:	0f be d8             	movsbl %al,%ebx
  8022c3:	85 db                	test   %ebx,%ebx
  8022c5:	74 24                	je     8022eb <vprintfmt+0x24b>
  8022c7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022cb:	78 b8                	js     802285 <vprintfmt+0x1e5>
  8022cd:	ff 4d e0             	decl   -0x20(%ebp)
  8022d0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022d4:	79 af                	jns    802285 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8022d6:	eb 13                	jmp    8022eb <vprintfmt+0x24b>
				putch(' ', putdat);
  8022d8:	83 ec 08             	sub    $0x8,%esp
  8022db:	ff 75 0c             	pushl  0xc(%ebp)
  8022de:	6a 20                	push   $0x20
  8022e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e3:	ff d0                	call   *%eax
  8022e5:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8022e8:	ff 4d e4             	decl   -0x1c(%ebp)
  8022eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022ef:	7f e7                	jg     8022d8 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8022f1:	e9 78 01 00 00       	jmp    80246e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8022f6:	83 ec 08             	sub    $0x8,%esp
  8022f9:	ff 75 e8             	pushl  -0x18(%ebp)
  8022fc:	8d 45 14             	lea    0x14(%ebp),%eax
  8022ff:	50                   	push   %eax
  802300:	e8 3c fd ff ff       	call   802041 <getint>
  802305:	83 c4 10             	add    $0x10,%esp
  802308:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80230b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80230e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802311:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802314:	85 d2                	test   %edx,%edx
  802316:	79 23                	jns    80233b <vprintfmt+0x29b>
				putch('-', putdat);
  802318:	83 ec 08             	sub    $0x8,%esp
  80231b:	ff 75 0c             	pushl  0xc(%ebp)
  80231e:	6a 2d                	push   $0x2d
  802320:	8b 45 08             	mov    0x8(%ebp),%eax
  802323:	ff d0                	call   *%eax
  802325:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802328:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80232b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80232e:	f7 d8                	neg    %eax
  802330:	83 d2 00             	adc    $0x0,%edx
  802333:	f7 da                	neg    %edx
  802335:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802338:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80233b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802342:	e9 bc 00 00 00       	jmp    802403 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802347:	83 ec 08             	sub    $0x8,%esp
  80234a:	ff 75 e8             	pushl  -0x18(%ebp)
  80234d:	8d 45 14             	lea    0x14(%ebp),%eax
  802350:	50                   	push   %eax
  802351:	e8 84 fc ff ff       	call   801fda <getuint>
  802356:	83 c4 10             	add    $0x10,%esp
  802359:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80235c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80235f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802366:	e9 98 00 00 00       	jmp    802403 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80236b:	83 ec 08             	sub    $0x8,%esp
  80236e:	ff 75 0c             	pushl  0xc(%ebp)
  802371:	6a 58                	push   $0x58
  802373:	8b 45 08             	mov    0x8(%ebp),%eax
  802376:	ff d0                	call   *%eax
  802378:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80237b:	83 ec 08             	sub    $0x8,%esp
  80237e:	ff 75 0c             	pushl  0xc(%ebp)
  802381:	6a 58                	push   $0x58
  802383:	8b 45 08             	mov    0x8(%ebp),%eax
  802386:	ff d0                	call   *%eax
  802388:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80238b:	83 ec 08             	sub    $0x8,%esp
  80238e:	ff 75 0c             	pushl  0xc(%ebp)
  802391:	6a 58                	push   $0x58
  802393:	8b 45 08             	mov    0x8(%ebp),%eax
  802396:	ff d0                	call   *%eax
  802398:	83 c4 10             	add    $0x10,%esp
			break;
  80239b:	e9 ce 00 00 00       	jmp    80246e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8023a0:	83 ec 08             	sub    $0x8,%esp
  8023a3:	ff 75 0c             	pushl  0xc(%ebp)
  8023a6:	6a 30                	push   $0x30
  8023a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ab:	ff d0                	call   *%eax
  8023ad:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8023b0:	83 ec 08             	sub    $0x8,%esp
  8023b3:	ff 75 0c             	pushl  0xc(%ebp)
  8023b6:	6a 78                	push   $0x78
  8023b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023bb:	ff d0                	call   *%eax
  8023bd:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8023c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8023c3:	83 c0 04             	add    $0x4,%eax
  8023c6:	89 45 14             	mov    %eax,0x14(%ebp)
  8023c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8023cc:	83 e8 04             	sub    $0x4,%eax
  8023cf:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8023d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023d4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8023db:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8023e2:	eb 1f                	jmp    802403 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8023e4:	83 ec 08             	sub    $0x8,%esp
  8023e7:	ff 75 e8             	pushl  -0x18(%ebp)
  8023ea:	8d 45 14             	lea    0x14(%ebp),%eax
  8023ed:	50                   	push   %eax
  8023ee:	e8 e7 fb ff ff       	call   801fda <getuint>
  8023f3:	83 c4 10             	add    $0x10,%esp
  8023f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023f9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8023fc:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802403:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802407:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80240a:	83 ec 04             	sub    $0x4,%esp
  80240d:	52                   	push   %edx
  80240e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802411:	50                   	push   %eax
  802412:	ff 75 f4             	pushl  -0xc(%ebp)
  802415:	ff 75 f0             	pushl  -0x10(%ebp)
  802418:	ff 75 0c             	pushl  0xc(%ebp)
  80241b:	ff 75 08             	pushl  0x8(%ebp)
  80241e:	e8 00 fb ff ff       	call   801f23 <printnum>
  802423:	83 c4 20             	add    $0x20,%esp
			break;
  802426:	eb 46                	jmp    80246e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802428:	83 ec 08             	sub    $0x8,%esp
  80242b:	ff 75 0c             	pushl  0xc(%ebp)
  80242e:	53                   	push   %ebx
  80242f:	8b 45 08             	mov    0x8(%ebp),%eax
  802432:	ff d0                	call   *%eax
  802434:	83 c4 10             	add    $0x10,%esp
			break;
  802437:	eb 35                	jmp    80246e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802439:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802440:	eb 2c                	jmp    80246e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802442:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802449:	eb 23                	jmp    80246e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80244b:	83 ec 08             	sub    $0x8,%esp
  80244e:	ff 75 0c             	pushl  0xc(%ebp)
  802451:	6a 25                	push   $0x25
  802453:	8b 45 08             	mov    0x8(%ebp),%eax
  802456:	ff d0                	call   *%eax
  802458:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80245b:	ff 4d 10             	decl   0x10(%ebp)
  80245e:	eb 03                	jmp    802463 <vprintfmt+0x3c3>
  802460:	ff 4d 10             	decl   0x10(%ebp)
  802463:	8b 45 10             	mov    0x10(%ebp),%eax
  802466:	48                   	dec    %eax
  802467:	8a 00                	mov    (%eax),%al
  802469:	3c 25                	cmp    $0x25,%al
  80246b:	75 f3                	jne    802460 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80246d:	90                   	nop
		}
	}
  80246e:	e9 35 fc ff ff       	jmp    8020a8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802473:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802474:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802477:	5b                   	pop    %ebx
  802478:	5e                   	pop    %esi
  802479:	5d                   	pop    %ebp
  80247a:	c3                   	ret    

0080247b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80247b:	55                   	push   %ebp
  80247c:	89 e5                	mov    %esp,%ebp
  80247e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802481:	8d 45 10             	lea    0x10(%ebp),%eax
  802484:	83 c0 04             	add    $0x4,%eax
  802487:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80248a:	8b 45 10             	mov    0x10(%ebp),%eax
  80248d:	ff 75 f4             	pushl  -0xc(%ebp)
  802490:	50                   	push   %eax
  802491:	ff 75 0c             	pushl  0xc(%ebp)
  802494:	ff 75 08             	pushl  0x8(%ebp)
  802497:	e8 04 fc ff ff       	call   8020a0 <vprintfmt>
  80249c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80249f:	90                   	nop
  8024a0:	c9                   	leave  
  8024a1:	c3                   	ret    

008024a2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8024a2:	55                   	push   %ebp
  8024a3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8024a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024a8:	8b 40 08             	mov    0x8(%eax),%eax
  8024ab:	8d 50 01             	lea    0x1(%eax),%edx
  8024ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024b1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8024b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024b7:	8b 10                	mov    (%eax),%edx
  8024b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024bc:	8b 40 04             	mov    0x4(%eax),%eax
  8024bf:	39 c2                	cmp    %eax,%edx
  8024c1:	73 12                	jae    8024d5 <sprintputch+0x33>
		*b->buf++ = ch;
  8024c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024c6:	8b 00                	mov    (%eax),%eax
  8024c8:	8d 48 01             	lea    0x1(%eax),%ecx
  8024cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024ce:	89 0a                	mov    %ecx,(%edx)
  8024d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8024d3:	88 10                	mov    %dl,(%eax)
}
  8024d5:	90                   	nop
  8024d6:	5d                   	pop    %ebp
  8024d7:	c3                   	ret    

008024d8 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8024d8:	55                   	push   %ebp
  8024d9:	89 e5                	mov    %esp,%ebp
  8024db:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8024de:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e1:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8024e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024e7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ed:	01 d0                	add    %edx,%eax
  8024ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024f2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8024f9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8024fd:	74 06                	je     802505 <vsnprintf+0x2d>
  8024ff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802503:	7f 07                	jg     80250c <vsnprintf+0x34>
		return -E_INVAL;
  802505:	b8 03 00 00 00       	mov    $0x3,%eax
  80250a:	eb 20                	jmp    80252c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80250c:	ff 75 14             	pushl  0x14(%ebp)
  80250f:	ff 75 10             	pushl  0x10(%ebp)
  802512:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802515:	50                   	push   %eax
  802516:	68 a2 24 80 00       	push   $0x8024a2
  80251b:	e8 80 fb ff ff       	call   8020a0 <vprintfmt>
  802520:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802523:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802526:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802529:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80252c:	c9                   	leave  
  80252d:	c3                   	ret    

0080252e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80252e:	55                   	push   %ebp
  80252f:	89 e5                	mov    %esp,%ebp
  802531:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802534:	8d 45 10             	lea    0x10(%ebp),%eax
  802537:	83 c0 04             	add    $0x4,%eax
  80253a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80253d:	8b 45 10             	mov    0x10(%ebp),%eax
  802540:	ff 75 f4             	pushl  -0xc(%ebp)
  802543:	50                   	push   %eax
  802544:	ff 75 0c             	pushl  0xc(%ebp)
  802547:	ff 75 08             	pushl  0x8(%ebp)
  80254a:	e8 89 ff ff ff       	call   8024d8 <vsnprintf>
  80254f:	83 c4 10             	add    $0x10,%esp
  802552:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802555:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802558:	c9                   	leave  
  802559:	c3                   	ret    

0080255a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80255a:	55                   	push   %ebp
  80255b:	89 e5                	mov    %esp,%ebp
  80255d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802560:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802567:	eb 06                	jmp    80256f <strlen+0x15>
		n++;
  802569:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80256c:	ff 45 08             	incl   0x8(%ebp)
  80256f:	8b 45 08             	mov    0x8(%ebp),%eax
  802572:	8a 00                	mov    (%eax),%al
  802574:	84 c0                	test   %al,%al
  802576:	75 f1                	jne    802569 <strlen+0xf>
		n++;
	return n;
  802578:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80257b:	c9                   	leave  
  80257c:	c3                   	ret    

0080257d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80257d:	55                   	push   %ebp
  80257e:	89 e5                	mov    %esp,%ebp
  802580:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802583:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80258a:	eb 09                	jmp    802595 <strnlen+0x18>
		n++;
  80258c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80258f:	ff 45 08             	incl   0x8(%ebp)
  802592:	ff 4d 0c             	decl   0xc(%ebp)
  802595:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802599:	74 09                	je     8025a4 <strnlen+0x27>
  80259b:	8b 45 08             	mov    0x8(%ebp),%eax
  80259e:	8a 00                	mov    (%eax),%al
  8025a0:	84 c0                	test   %al,%al
  8025a2:	75 e8                	jne    80258c <strnlen+0xf>
		n++;
	return n;
  8025a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025a7:	c9                   	leave  
  8025a8:	c3                   	ret    

008025a9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8025a9:	55                   	push   %ebp
  8025aa:	89 e5                	mov    %esp,%ebp
  8025ac:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8025af:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8025b5:	90                   	nop
  8025b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b9:	8d 50 01             	lea    0x1(%eax),%edx
  8025bc:	89 55 08             	mov    %edx,0x8(%ebp)
  8025bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025c2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8025c5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8025c8:	8a 12                	mov    (%edx),%dl
  8025ca:	88 10                	mov    %dl,(%eax)
  8025cc:	8a 00                	mov    (%eax),%al
  8025ce:	84 c0                	test   %al,%al
  8025d0:	75 e4                	jne    8025b6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8025d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025d5:	c9                   	leave  
  8025d6:	c3                   	ret    

008025d7 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8025d7:	55                   	push   %ebp
  8025d8:	89 e5                	mov    %esp,%ebp
  8025da:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8025dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8025e3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8025ea:	eb 1f                	jmp    80260b <strncpy+0x34>
		*dst++ = *src;
  8025ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ef:	8d 50 01             	lea    0x1(%eax),%edx
  8025f2:	89 55 08             	mov    %edx,0x8(%ebp)
  8025f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025f8:	8a 12                	mov    (%edx),%dl
  8025fa:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8025fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ff:	8a 00                	mov    (%eax),%al
  802601:	84 c0                	test   %al,%al
  802603:	74 03                	je     802608 <strncpy+0x31>
			src++;
  802605:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802608:	ff 45 fc             	incl   -0x4(%ebp)
  80260b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80260e:	3b 45 10             	cmp    0x10(%ebp),%eax
  802611:	72 d9                	jb     8025ec <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802613:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802616:	c9                   	leave  
  802617:	c3                   	ret    

00802618 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802618:	55                   	push   %ebp
  802619:	89 e5                	mov    %esp,%ebp
  80261b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80261e:	8b 45 08             	mov    0x8(%ebp),%eax
  802621:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802624:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802628:	74 30                	je     80265a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80262a:	eb 16                	jmp    802642 <strlcpy+0x2a>
			*dst++ = *src++;
  80262c:	8b 45 08             	mov    0x8(%ebp),%eax
  80262f:	8d 50 01             	lea    0x1(%eax),%edx
  802632:	89 55 08             	mov    %edx,0x8(%ebp)
  802635:	8b 55 0c             	mov    0xc(%ebp),%edx
  802638:	8d 4a 01             	lea    0x1(%edx),%ecx
  80263b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80263e:	8a 12                	mov    (%edx),%dl
  802640:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802642:	ff 4d 10             	decl   0x10(%ebp)
  802645:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802649:	74 09                	je     802654 <strlcpy+0x3c>
  80264b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80264e:	8a 00                	mov    (%eax),%al
  802650:	84 c0                	test   %al,%al
  802652:	75 d8                	jne    80262c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802654:	8b 45 08             	mov    0x8(%ebp),%eax
  802657:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80265a:	8b 55 08             	mov    0x8(%ebp),%edx
  80265d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802660:	29 c2                	sub    %eax,%edx
  802662:	89 d0                	mov    %edx,%eax
}
  802664:	c9                   	leave  
  802665:	c3                   	ret    

00802666 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802666:	55                   	push   %ebp
  802667:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802669:	eb 06                	jmp    802671 <strcmp+0xb>
		p++, q++;
  80266b:	ff 45 08             	incl   0x8(%ebp)
  80266e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802671:	8b 45 08             	mov    0x8(%ebp),%eax
  802674:	8a 00                	mov    (%eax),%al
  802676:	84 c0                	test   %al,%al
  802678:	74 0e                	je     802688 <strcmp+0x22>
  80267a:	8b 45 08             	mov    0x8(%ebp),%eax
  80267d:	8a 10                	mov    (%eax),%dl
  80267f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802682:	8a 00                	mov    (%eax),%al
  802684:	38 c2                	cmp    %al,%dl
  802686:	74 e3                	je     80266b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802688:	8b 45 08             	mov    0x8(%ebp),%eax
  80268b:	8a 00                	mov    (%eax),%al
  80268d:	0f b6 d0             	movzbl %al,%edx
  802690:	8b 45 0c             	mov    0xc(%ebp),%eax
  802693:	8a 00                	mov    (%eax),%al
  802695:	0f b6 c0             	movzbl %al,%eax
  802698:	29 c2                	sub    %eax,%edx
  80269a:	89 d0                	mov    %edx,%eax
}
  80269c:	5d                   	pop    %ebp
  80269d:	c3                   	ret    

0080269e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80269e:	55                   	push   %ebp
  80269f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8026a1:	eb 09                	jmp    8026ac <strncmp+0xe>
		n--, p++, q++;
  8026a3:	ff 4d 10             	decl   0x10(%ebp)
  8026a6:	ff 45 08             	incl   0x8(%ebp)
  8026a9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8026ac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026b0:	74 17                	je     8026c9 <strncmp+0x2b>
  8026b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b5:	8a 00                	mov    (%eax),%al
  8026b7:	84 c0                	test   %al,%al
  8026b9:	74 0e                	je     8026c9 <strncmp+0x2b>
  8026bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026be:	8a 10                	mov    (%eax),%dl
  8026c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026c3:	8a 00                	mov    (%eax),%al
  8026c5:	38 c2                	cmp    %al,%dl
  8026c7:	74 da                	je     8026a3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8026c9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026cd:	75 07                	jne    8026d6 <strncmp+0x38>
		return 0;
  8026cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8026d4:	eb 14                	jmp    8026ea <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8026d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d9:	8a 00                	mov    (%eax),%al
  8026db:	0f b6 d0             	movzbl %al,%edx
  8026de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026e1:	8a 00                	mov    (%eax),%al
  8026e3:	0f b6 c0             	movzbl %al,%eax
  8026e6:	29 c2                	sub    %eax,%edx
  8026e8:	89 d0                	mov    %edx,%eax
}
  8026ea:	5d                   	pop    %ebp
  8026eb:	c3                   	ret    

008026ec <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8026ec:	55                   	push   %ebp
  8026ed:	89 e5                	mov    %esp,%ebp
  8026ef:	83 ec 04             	sub    $0x4,%esp
  8026f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026f5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8026f8:	eb 12                	jmp    80270c <strchr+0x20>
		if (*s == c)
  8026fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fd:	8a 00                	mov    (%eax),%al
  8026ff:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802702:	75 05                	jne    802709 <strchr+0x1d>
			return (char *) s;
  802704:	8b 45 08             	mov    0x8(%ebp),%eax
  802707:	eb 11                	jmp    80271a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802709:	ff 45 08             	incl   0x8(%ebp)
  80270c:	8b 45 08             	mov    0x8(%ebp),%eax
  80270f:	8a 00                	mov    (%eax),%al
  802711:	84 c0                	test   %al,%al
  802713:	75 e5                	jne    8026fa <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802715:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80271a:	c9                   	leave  
  80271b:	c3                   	ret    

0080271c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80271c:	55                   	push   %ebp
  80271d:	89 e5                	mov    %esp,%ebp
  80271f:	83 ec 04             	sub    $0x4,%esp
  802722:	8b 45 0c             	mov    0xc(%ebp),%eax
  802725:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802728:	eb 0d                	jmp    802737 <strfind+0x1b>
		if (*s == c)
  80272a:	8b 45 08             	mov    0x8(%ebp),%eax
  80272d:	8a 00                	mov    (%eax),%al
  80272f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802732:	74 0e                	je     802742 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802734:	ff 45 08             	incl   0x8(%ebp)
  802737:	8b 45 08             	mov    0x8(%ebp),%eax
  80273a:	8a 00                	mov    (%eax),%al
  80273c:	84 c0                	test   %al,%al
  80273e:	75 ea                	jne    80272a <strfind+0xe>
  802740:	eb 01                	jmp    802743 <strfind+0x27>
		if (*s == c)
			break;
  802742:	90                   	nop
	return (char *) s;
  802743:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802746:	c9                   	leave  
  802747:	c3                   	ret    

00802748 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802748:	55                   	push   %ebp
  802749:	89 e5                	mov    %esp,%ebp
  80274b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80274e:	8b 45 08             	mov    0x8(%ebp),%eax
  802751:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802754:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802758:	76 63                	jbe    8027bd <memset+0x75>
		uint64 data_block = c;
  80275a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80275d:	99                   	cltd   
  80275e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802761:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802764:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802767:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80276a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80276e:	c1 e0 08             	shl    $0x8,%eax
  802771:	09 45 f0             	or     %eax,-0x10(%ebp)
  802774:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802777:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80277a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80277d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802781:	c1 e0 10             	shl    $0x10,%eax
  802784:	09 45 f0             	or     %eax,-0x10(%ebp)
  802787:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80278a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802790:	89 c2                	mov    %eax,%edx
  802792:	b8 00 00 00 00       	mov    $0x0,%eax
  802797:	09 45 f0             	or     %eax,-0x10(%ebp)
  80279a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80279d:	eb 18                	jmp    8027b7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80279f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8027a2:	8d 41 08             	lea    0x8(%ecx),%eax
  8027a5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8027a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ae:	89 01                	mov    %eax,(%ecx)
  8027b0:	89 51 04             	mov    %edx,0x4(%ecx)
  8027b3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8027b7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8027bb:	77 e2                	ja     80279f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8027bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027c1:	74 23                	je     8027e6 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8027c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027c9:	eb 0e                	jmp    8027d9 <memset+0x91>
			*p8++ = (uint8)c;
  8027cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027ce:	8d 50 01             	lea    0x1(%eax),%edx
  8027d1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d7:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8027d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8027dc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027df:	89 55 10             	mov    %edx,0x10(%ebp)
  8027e2:	85 c0                	test   %eax,%eax
  8027e4:	75 e5                	jne    8027cb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8027e6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027e9:	c9                   	leave  
  8027ea:	c3                   	ret    

008027eb <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8027eb:	55                   	push   %ebp
  8027ec:	89 e5                	mov    %esp,%ebp
  8027ee:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8027f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8027f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8027fd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802801:	76 24                	jbe    802827 <memcpy+0x3c>
		while(n >= 8){
  802803:	eb 1c                	jmp    802821 <memcpy+0x36>
			*d64 = *s64;
  802805:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802808:	8b 50 04             	mov    0x4(%eax),%edx
  80280b:	8b 00                	mov    (%eax),%eax
  80280d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802810:	89 01                	mov    %eax,(%ecx)
  802812:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802815:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802819:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80281d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802821:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802825:	77 de                	ja     802805 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802827:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80282b:	74 31                	je     80285e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80282d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802830:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802833:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802836:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802839:	eb 16                	jmp    802851 <memcpy+0x66>
			*d8++ = *s8++;
  80283b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283e:	8d 50 01             	lea    0x1(%eax),%edx
  802841:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802844:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802847:	8d 4a 01             	lea    0x1(%edx),%ecx
  80284a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80284d:	8a 12                	mov    (%edx),%dl
  80284f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802851:	8b 45 10             	mov    0x10(%ebp),%eax
  802854:	8d 50 ff             	lea    -0x1(%eax),%edx
  802857:	89 55 10             	mov    %edx,0x10(%ebp)
  80285a:	85 c0                	test   %eax,%eax
  80285c:	75 dd                	jne    80283b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80285e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802861:	c9                   	leave  
  802862:	c3                   	ret    

00802863 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802863:	55                   	push   %ebp
  802864:	89 e5                	mov    %esp,%ebp
  802866:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802869:	8b 45 0c             	mov    0xc(%ebp),%eax
  80286c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80286f:	8b 45 08             	mov    0x8(%ebp),%eax
  802872:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802875:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802878:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80287b:	73 50                	jae    8028cd <memmove+0x6a>
  80287d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802880:	8b 45 10             	mov    0x10(%ebp),%eax
  802883:	01 d0                	add    %edx,%eax
  802885:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802888:	76 43                	jbe    8028cd <memmove+0x6a>
		s += n;
  80288a:	8b 45 10             	mov    0x10(%ebp),%eax
  80288d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802890:	8b 45 10             	mov    0x10(%ebp),%eax
  802893:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802896:	eb 10                	jmp    8028a8 <memmove+0x45>
			*--d = *--s;
  802898:	ff 4d f8             	decl   -0x8(%ebp)
  80289b:	ff 4d fc             	decl   -0x4(%ebp)
  80289e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a1:	8a 10                	mov    (%eax),%dl
  8028a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028a6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8028a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8028ab:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028ae:	89 55 10             	mov    %edx,0x10(%ebp)
  8028b1:	85 c0                	test   %eax,%eax
  8028b3:	75 e3                	jne    802898 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8028b5:	eb 23                	jmp    8028da <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8028b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028ba:	8d 50 01             	lea    0x1(%eax),%edx
  8028bd:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8028c0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8028c3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8028c6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8028c9:	8a 12                	mov    (%edx),%dl
  8028cb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8028cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8028d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028d3:	89 55 10             	mov    %edx,0x10(%ebp)
  8028d6:	85 c0                	test   %eax,%eax
  8028d8:	75 dd                	jne    8028b7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8028da:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028dd:	c9                   	leave  
  8028de:	c3                   	ret    

008028df <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8028df:	55                   	push   %ebp
  8028e0:	89 e5                	mov    %esp,%ebp
  8028e2:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8028e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8028eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ee:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8028f1:	eb 2a                	jmp    80291d <memcmp+0x3e>
		if (*s1 != *s2)
  8028f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f6:	8a 10                	mov    (%eax),%dl
  8028f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028fb:	8a 00                	mov    (%eax),%al
  8028fd:	38 c2                	cmp    %al,%dl
  8028ff:	74 16                	je     802917 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802901:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802904:	8a 00                	mov    (%eax),%al
  802906:	0f b6 d0             	movzbl %al,%edx
  802909:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80290c:	8a 00                	mov    (%eax),%al
  80290e:	0f b6 c0             	movzbl %al,%eax
  802911:	29 c2                	sub    %eax,%edx
  802913:	89 d0                	mov    %edx,%eax
  802915:	eb 18                	jmp    80292f <memcmp+0x50>
		s1++, s2++;
  802917:	ff 45 fc             	incl   -0x4(%ebp)
  80291a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80291d:	8b 45 10             	mov    0x10(%ebp),%eax
  802920:	8d 50 ff             	lea    -0x1(%eax),%edx
  802923:	89 55 10             	mov    %edx,0x10(%ebp)
  802926:	85 c0                	test   %eax,%eax
  802928:	75 c9                	jne    8028f3 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80292a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80292f:	c9                   	leave  
  802930:	c3                   	ret    

00802931 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802931:	55                   	push   %ebp
  802932:	89 e5                	mov    %esp,%ebp
  802934:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802937:	8b 55 08             	mov    0x8(%ebp),%edx
  80293a:	8b 45 10             	mov    0x10(%ebp),%eax
  80293d:	01 d0                	add    %edx,%eax
  80293f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802942:	eb 15                	jmp    802959 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802944:	8b 45 08             	mov    0x8(%ebp),%eax
  802947:	8a 00                	mov    (%eax),%al
  802949:	0f b6 d0             	movzbl %al,%edx
  80294c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80294f:	0f b6 c0             	movzbl %al,%eax
  802952:	39 c2                	cmp    %eax,%edx
  802954:	74 0d                	je     802963 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802956:	ff 45 08             	incl   0x8(%ebp)
  802959:	8b 45 08             	mov    0x8(%ebp),%eax
  80295c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80295f:	72 e3                	jb     802944 <memfind+0x13>
  802961:	eb 01                	jmp    802964 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802963:	90                   	nop
	return (void *) s;
  802964:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802967:	c9                   	leave  
  802968:	c3                   	ret    

00802969 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802969:	55                   	push   %ebp
  80296a:	89 e5                	mov    %esp,%ebp
  80296c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80296f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802976:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80297d:	eb 03                	jmp    802982 <strtol+0x19>
		s++;
  80297f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802982:	8b 45 08             	mov    0x8(%ebp),%eax
  802985:	8a 00                	mov    (%eax),%al
  802987:	3c 20                	cmp    $0x20,%al
  802989:	74 f4                	je     80297f <strtol+0x16>
  80298b:	8b 45 08             	mov    0x8(%ebp),%eax
  80298e:	8a 00                	mov    (%eax),%al
  802990:	3c 09                	cmp    $0x9,%al
  802992:	74 eb                	je     80297f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802994:	8b 45 08             	mov    0x8(%ebp),%eax
  802997:	8a 00                	mov    (%eax),%al
  802999:	3c 2b                	cmp    $0x2b,%al
  80299b:	75 05                	jne    8029a2 <strtol+0x39>
		s++;
  80299d:	ff 45 08             	incl   0x8(%ebp)
  8029a0:	eb 13                	jmp    8029b5 <strtol+0x4c>
	else if (*s == '-')
  8029a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a5:	8a 00                	mov    (%eax),%al
  8029a7:	3c 2d                	cmp    $0x2d,%al
  8029a9:	75 0a                	jne    8029b5 <strtol+0x4c>
		s++, neg = 1;
  8029ab:	ff 45 08             	incl   0x8(%ebp)
  8029ae:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8029b5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029b9:	74 06                	je     8029c1 <strtol+0x58>
  8029bb:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8029bf:	75 20                	jne    8029e1 <strtol+0x78>
  8029c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c4:	8a 00                	mov    (%eax),%al
  8029c6:	3c 30                	cmp    $0x30,%al
  8029c8:	75 17                	jne    8029e1 <strtol+0x78>
  8029ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8029cd:	40                   	inc    %eax
  8029ce:	8a 00                	mov    (%eax),%al
  8029d0:	3c 78                	cmp    $0x78,%al
  8029d2:	75 0d                	jne    8029e1 <strtol+0x78>
		s += 2, base = 16;
  8029d4:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8029d8:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8029df:	eb 28                	jmp    802a09 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8029e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029e5:	75 15                	jne    8029fc <strtol+0x93>
  8029e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ea:	8a 00                	mov    (%eax),%al
  8029ec:	3c 30                	cmp    $0x30,%al
  8029ee:	75 0c                	jne    8029fc <strtol+0x93>
		s++, base = 8;
  8029f0:	ff 45 08             	incl   0x8(%ebp)
  8029f3:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8029fa:	eb 0d                	jmp    802a09 <strtol+0xa0>
	else if (base == 0)
  8029fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a00:	75 07                	jne    802a09 <strtol+0xa0>
		base = 10;
  802a02:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802a09:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0c:	8a 00                	mov    (%eax),%al
  802a0e:	3c 2f                	cmp    $0x2f,%al
  802a10:	7e 19                	jle    802a2b <strtol+0xc2>
  802a12:	8b 45 08             	mov    0x8(%ebp),%eax
  802a15:	8a 00                	mov    (%eax),%al
  802a17:	3c 39                	cmp    $0x39,%al
  802a19:	7f 10                	jg     802a2b <strtol+0xc2>
			dig = *s - '0';
  802a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1e:	8a 00                	mov    (%eax),%al
  802a20:	0f be c0             	movsbl %al,%eax
  802a23:	83 e8 30             	sub    $0x30,%eax
  802a26:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a29:	eb 42                	jmp    802a6d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2e:	8a 00                	mov    (%eax),%al
  802a30:	3c 60                	cmp    $0x60,%al
  802a32:	7e 19                	jle    802a4d <strtol+0xe4>
  802a34:	8b 45 08             	mov    0x8(%ebp),%eax
  802a37:	8a 00                	mov    (%eax),%al
  802a39:	3c 7a                	cmp    $0x7a,%al
  802a3b:	7f 10                	jg     802a4d <strtol+0xe4>
			dig = *s - 'a' + 10;
  802a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a40:	8a 00                	mov    (%eax),%al
  802a42:	0f be c0             	movsbl %al,%eax
  802a45:	83 e8 57             	sub    $0x57,%eax
  802a48:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a4b:	eb 20                	jmp    802a6d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802a4d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a50:	8a 00                	mov    (%eax),%al
  802a52:	3c 40                	cmp    $0x40,%al
  802a54:	7e 39                	jle    802a8f <strtol+0x126>
  802a56:	8b 45 08             	mov    0x8(%ebp),%eax
  802a59:	8a 00                	mov    (%eax),%al
  802a5b:	3c 5a                	cmp    $0x5a,%al
  802a5d:	7f 30                	jg     802a8f <strtol+0x126>
			dig = *s - 'A' + 10;
  802a5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a62:	8a 00                	mov    (%eax),%al
  802a64:	0f be c0             	movsbl %al,%eax
  802a67:	83 e8 37             	sub    $0x37,%eax
  802a6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802a6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a70:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a73:	7d 19                	jge    802a8e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802a75:	ff 45 08             	incl   0x8(%ebp)
  802a78:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a7b:	0f af 45 10          	imul   0x10(%ebp),%eax
  802a7f:	89 c2                	mov    %eax,%edx
  802a81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a84:	01 d0                	add    %edx,%eax
  802a86:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802a89:	e9 7b ff ff ff       	jmp    802a09 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802a8e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802a8f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802a93:	74 08                	je     802a9d <strtol+0x134>
		*endptr = (char *) s;
  802a95:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a98:	8b 55 08             	mov    0x8(%ebp),%edx
  802a9b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802a9d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802aa1:	74 07                	je     802aaa <strtol+0x141>
  802aa3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa6:	f7 d8                	neg    %eax
  802aa8:	eb 03                	jmp    802aad <strtol+0x144>
  802aaa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802aad:	c9                   	leave  
  802aae:	c3                   	ret    

00802aaf <ltostr>:

void
ltostr(long value, char *str)
{
  802aaf:	55                   	push   %ebp
  802ab0:	89 e5                	mov    %esp,%ebp
  802ab2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ab5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802abc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ac3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ac7:	79 13                	jns    802adc <ltostr+0x2d>
	{
		neg = 1;
  802ac9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802ad0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad3:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ad6:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802ad9:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802adc:	8b 45 08             	mov    0x8(%ebp),%eax
  802adf:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802ae4:	99                   	cltd   
  802ae5:	f7 f9                	idiv   %ecx
  802ae7:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802aea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aed:	8d 50 01             	lea    0x1(%eax),%edx
  802af0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802af3:	89 c2                	mov    %eax,%edx
  802af5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af8:	01 d0                	add    %edx,%eax
  802afa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802afd:	83 c2 30             	add    $0x30,%edx
  802b00:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802b02:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802b05:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802b0a:	f7 e9                	imul   %ecx
  802b0c:	c1 fa 02             	sar    $0x2,%edx
  802b0f:	89 c8                	mov    %ecx,%eax
  802b11:	c1 f8 1f             	sar    $0x1f,%eax
  802b14:	29 c2                	sub    %eax,%edx
  802b16:	89 d0                	mov    %edx,%eax
  802b18:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802b1b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b1f:	75 bb                	jne    802adc <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802b21:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802b28:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b2b:	48                   	dec    %eax
  802b2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802b2f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b33:	74 3d                	je     802b72 <ltostr+0xc3>
		start = 1 ;
  802b35:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802b3c:	eb 34                	jmp    802b72 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802b3e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b41:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b44:	01 d0                	add    %edx,%eax
  802b46:	8a 00                	mov    (%eax),%al
  802b48:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802b4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b51:	01 c2                	add    %eax,%edx
  802b53:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802b56:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b59:	01 c8                	add    %ecx,%eax
  802b5b:	8a 00                	mov    (%eax),%al
  802b5d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802b5f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b62:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b65:	01 c2                	add    %eax,%edx
  802b67:	8a 45 eb             	mov    -0x15(%ebp),%al
  802b6a:	88 02                	mov    %al,(%edx)
		start++ ;
  802b6c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802b6f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802b72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b75:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b78:	7c c4                	jl     802b3e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802b7a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802b7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b80:	01 d0                	add    %edx,%eax
  802b82:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802b85:	90                   	nop
  802b86:	c9                   	leave  
  802b87:	c3                   	ret    

00802b88 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802b88:	55                   	push   %ebp
  802b89:	89 e5                	mov    %esp,%ebp
  802b8b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802b8e:	ff 75 08             	pushl  0x8(%ebp)
  802b91:	e8 c4 f9 ff ff       	call   80255a <strlen>
  802b96:	83 c4 04             	add    $0x4,%esp
  802b99:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802b9c:	ff 75 0c             	pushl  0xc(%ebp)
  802b9f:	e8 b6 f9 ff ff       	call   80255a <strlen>
  802ba4:	83 c4 04             	add    $0x4,%esp
  802ba7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802baa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802bb1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802bb8:	eb 17                	jmp    802bd1 <strcconcat+0x49>
		final[s] = str1[s] ;
  802bba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bbd:	8b 45 10             	mov    0x10(%ebp),%eax
  802bc0:	01 c2                	add    %eax,%edx
  802bc2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bc5:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc8:	01 c8                	add    %ecx,%eax
  802bca:	8a 00                	mov    (%eax),%al
  802bcc:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802bce:	ff 45 fc             	incl   -0x4(%ebp)
  802bd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bd4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bd7:	7c e1                	jl     802bba <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802bd9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802be0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802be7:	eb 1f                	jmp    802c08 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802be9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bec:	8d 50 01             	lea    0x1(%eax),%edx
  802bef:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802bf2:	89 c2                	mov    %eax,%edx
  802bf4:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf7:	01 c2                	add    %eax,%edx
  802bf9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802bfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bff:	01 c8                	add    %ecx,%eax
  802c01:	8a 00                	mov    (%eax),%al
  802c03:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802c05:	ff 45 f8             	incl   -0x8(%ebp)
  802c08:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c0b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c0e:	7c d9                	jl     802be9 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802c10:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c13:	8b 45 10             	mov    0x10(%ebp),%eax
  802c16:	01 d0                	add    %edx,%eax
  802c18:	c6 00 00             	movb   $0x0,(%eax)
}
  802c1b:	90                   	nop
  802c1c:	c9                   	leave  
  802c1d:	c3                   	ret    

00802c1e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802c1e:	55                   	push   %ebp
  802c1f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802c21:	8b 45 14             	mov    0x14(%ebp),%eax
  802c24:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802c2a:	8b 45 14             	mov    0x14(%ebp),%eax
  802c2d:	8b 00                	mov    (%eax),%eax
  802c2f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c36:	8b 45 10             	mov    0x10(%ebp),%eax
  802c39:	01 d0                	add    %edx,%eax
  802c3b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c41:	eb 0c                	jmp    802c4f <strsplit+0x31>
			*string++ = 0;
  802c43:	8b 45 08             	mov    0x8(%ebp),%eax
  802c46:	8d 50 01             	lea    0x1(%eax),%edx
  802c49:	89 55 08             	mov    %edx,0x8(%ebp)
  802c4c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c4f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c52:	8a 00                	mov    (%eax),%al
  802c54:	84 c0                	test   %al,%al
  802c56:	74 18                	je     802c70 <strsplit+0x52>
  802c58:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5b:	8a 00                	mov    (%eax),%al
  802c5d:	0f be c0             	movsbl %al,%eax
  802c60:	50                   	push   %eax
  802c61:	ff 75 0c             	pushl  0xc(%ebp)
  802c64:	e8 83 fa ff ff       	call   8026ec <strchr>
  802c69:	83 c4 08             	add    $0x8,%esp
  802c6c:	85 c0                	test   %eax,%eax
  802c6e:	75 d3                	jne    802c43 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802c70:	8b 45 08             	mov    0x8(%ebp),%eax
  802c73:	8a 00                	mov    (%eax),%al
  802c75:	84 c0                	test   %al,%al
  802c77:	74 5a                	je     802cd3 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802c79:	8b 45 14             	mov    0x14(%ebp),%eax
  802c7c:	8b 00                	mov    (%eax),%eax
  802c7e:	83 f8 0f             	cmp    $0xf,%eax
  802c81:	75 07                	jne    802c8a <strsplit+0x6c>
		{
			return 0;
  802c83:	b8 00 00 00 00       	mov    $0x0,%eax
  802c88:	eb 66                	jmp    802cf0 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802c8a:	8b 45 14             	mov    0x14(%ebp),%eax
  802c8d:	8b 00                	mov    (%eax),%eax
  802c8f:	8d 48 01             	lea    0x1(%eax),%ecx
  802c92:	8b 55 14             	mov    0x14(%ebp),%edx
  802c95:	89 0a                	mov    %ecx,(%edx)
  802c97:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c9e:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca1:	01 c2                	add    %eax,%edx
  802ca3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802ca8:	eb 03                	jmp    802cad <strsplit+0x8f>
			string++;
  802caa:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802cad:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb0:	8a 00                	mov    (%eax),%al
  802cb2:	84 c0                	test   %al,%al
  802cb4:	74 8b                	je     802c41 <strsplit+0x23>
  802cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb9:	8a 00                	mov    (%eax),%al
  802cbb:	0f be c0             	movsbl %al,%eax
  802cbe:	50                   	push   %eax
  802cbf:	ff 75 0c             	pushl  0xc(%ebp)
  802cc2:	e8 25 fa ff ff       	call   8026ec <strchr>
  802cc7:	83 c4 08             	add    $0x8,%esp
  802cca:	85 c0                	test   %eax,%eax
  802ccc:	74 dc                	je     802caa <strsplit+0x8c>
			string++;
	}
  802cce:	e9 6e ff ff ff       	jmp    802c41 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802cd3:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802cd4:	8b 45 14             	mov    0x14(%ebp),%eax
  802cd7:	8b 00                	mov    (%eax),%eax
  802cd9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ce0:	8b 45 10             	mov    0x10(%ebp),%eax
  802ce3:	01 d0                	add    %edx,%eax
  802ce5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802ceb:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802cf0:	c9                   	leave  
  802cf1:	c3                   	ret    

00802cf2 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802cf2:	55                   	push   %ebp
  802cf3:	89 e5                	mov    %esp,%ebp
  802cf5:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802cfe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d05:	eb 4a                	jmp    802d51 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802d07:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0d:	01 c2                	add    %eax,%edx
  802d0f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d12:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d15:	01 c8                	add    %ecx,%eax
  802d17:	8a 00                	mov    (%eax),%al
  802d19:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802d1b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d21:	01 d0                	add    %edx,%eax
  802d23:	8a 00                	mov    (%eax),%al
  802d25:	3c 40                	cmp    $0x40,%al
  802d27:	7e 25                	jle    802d4e <str2lower+0x5c>
  802d29:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d2f:	01 d0                	add    %edx,%eax
  802d31:	8a 00                	mov    (%eax),%al
  802d33:	3c 5a                	cmp    $0x5a,%al
  802d35:	7f 17                	jg     802d4e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802d37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3d:	01 d0                	add    %edx,%eax
  802d3f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d42:	8b 55 08             	mov    0x8(%ebp),%edx
  802d45:	01 ca                	add    %ecx,%edx
  802d47:	8a 12                	mov    (%edx),%dl
  802d49:	83 c2 20             	add    $0x20,%edx
  802d4c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802d4e:	ff 45 fc             	incl   -0x4(%ebp)
  802d51:	ff 75 0c             	pushl  0xc(%ebp)
  802d54:	e8 01 f8 ff ff       	call   80255a <strlen>
  802d59:	83 c4 04             	add    $0x4,%esp
  802d5c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d5f:	7f a6                	jg     802d07 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802d61:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d64:	c9                   	leave  
  802d65:	c3                   	ret    

00802d66 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802d66:	55                   	push   %ebp
  802d67:	89 e5                	mov    %esp,%ebp
  802d69:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802d6c:	a1 10 60 80 00       	mov    0x806010,%eax
  802d71:	85 c0                	test   %eax,%eax
  802d73:	74 2d                	je     802da2 <uheap_init+0x3c>
	{
		buddy_init();
  802d75:	e8 38 0d 00 00       	call   803ab2 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802d7a:	e8 e2 0b 00 00       	call   803961 <sys_get_uheap_strategy>
  802d7f:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  802d84:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  802d8b:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802d8e:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  802d95:	00 00 80 
		__firstTimeFlag = 0;
  802d98:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802d9f:	00 00 00 
	}
}
  802da2:	90                   	nop
  802da3:	c9                   	leave  
  802da4:	c3                   	ret    

00802da5 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802da5:	55                   	push   %ebp
  802da6:	89 e5                	mov    %esp,%ebp
  802da8:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802dab:	8b 45 08             	mov    0x8(%ebp),%eax
  802dae:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802db1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802db4:	05 00 00 00 80       	add    $0x80000000,%eax
  802db9:	c1 e8 0c             	shr    $0xc,%eax
  802dbc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802dbf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802dc2:	c9                   	leave  
  802dc3:	c3                   	ret    

00802dc4 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802dc4:	55                   	push   %ebp
  802dc5:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dca:	05 00 00 08 00       	add    $0x80000,%eax
  802dcf:	c1 e0 0c             	shl    $0xc,%eax
}
  802dd2:	5d                   	pop    %ebp
  802dd3:	c3                   	ret    

00802dd4 <uremgap>:

void uremgap(uint32 curgap)
{
  802dd4:	55                   	push   %ebp
  802dd5:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dda:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802de1:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802de6:	74 1d                	je     802e05 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802de8:	8b 45 08             	mov    0x8(%ebp),%eax
  802deb:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802df2:	8b 55 08             	mov    0x8(%ebp),%edx
  802df5:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  802dfc:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  802e03:	eb 0f                	jmp    802e14 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802e05:	8b 45 08             	mov    0x8(%ebp),%eax
  802e08:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802e0f:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802e14:	8b 45 08             	mov    0x8(%ebp),%eax
  802e17:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802e1e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e23:	74 1d                	je     802e42 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802e25:	8b 45 08             	mov    0x8(%ebp),%eax
  802e28:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  802e2f:	8b 55 08             	mov    0x8(%ebp),%edx
  802e32:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  802e39:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  802e40:	eb 0f                	jmp    802e51 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802e42:	8b 45 08             	mov    0x8(%ebp),%eax
  802e45:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802e4c:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802e51:	8b 45 08             	mov    0x8(%ebp),%eax
  802e54:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  802e5b:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e62:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  802e69:	00 00 00 a0 
}
  802e6d:	90                   	nop
  802e6e:	5d                   	pop    %ebp
  802e6f:	c3                   	ret    

00802e70 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802e70:	55                   	push   %ebp
  802e71:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802e73:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e76:	8b 55 08             	mov    0x8(%ebp),%edx
  802e79:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  802e80:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802e87:	75 1a                	jne    802ea3 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802e89:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802e8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e92:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  802e99:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e9c:	a3 08 60 80 00       	mov    %eax,0x806008
  802ea1:	eb 21                	jmp    802ec4 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802ea3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea6:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  802ead:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb0:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  802eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  802eba:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ebd:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802ec4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ec7:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802ece:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802ed3:	74 16                	je     802eeb <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802ed5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ed8:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  802edf:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ee2:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  802ee9:	eb 08                	jmp    802ef3 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802eeb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eee:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802ef3:	90                   	nop
  802ef4:	5d                   	pop    %ebp
  802ef5:	c3                   	ret    

00802ef6 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802ef6:	55                   	push   %ebp
  802ef7:	89 e5                	mov    %esp,%ebp
  802ef9:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802efc:	83 ec 0c             	sub    $0xc,%esp
  802eff:	68 00 10 00 00       	push   $0x1000
  802f04:	e8 6a 00 00 00       	call   802f73 <malloc>
  802f09:	83 c4 10             	add    $0x10,%esp
  802f0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802f0f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f13:	75 07                	jne    802f1c <create_buddy_space+0x26>
  802f15:	b8 00 00 00 00       	mov    $0x0,%eax
  802f1a:	eb 22                	jmp    802f3e <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802f1c:	83 ec 0c             	sub    $0xc,%esp
  802f1f:	ff 75 f4             	pushl  -0xc(%ebp)
  802f22:	e8 7e fe ff ff       	call   802da5 <ugetindex>
  802f27:	83 c4 10             	add    $0x10,%esp
  802f2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802f2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f30:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  802f37:	01 00 00 00 
	return va;
  802f3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f3e:	c9                   	leave  
  802f3f:	c3                   	ret    

00802f40 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802f40:	55                   	push   %ebp
  802f41:	89 e5                	mov    %esp,%ebp
  802f43:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802f46:	ff 75 08             	pushl  0x8(%ebp)
  802f49:	e8 57 fe ff ff       	call   802da5 <ugetindex>
  802f4e:	83 c4 04             	add    $0x4,%esp
  802f51:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802f54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f57:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  802f5e:	00 00 00 00 
	free(va);
  802f62:	83 ec 0c             	sub    $0xc,%esp
  802f65:	ff 75 08             	pushl  0x8(%ebp)
  802f68:	e8 4c 02 00 00       	call   8031b9 <free>
  802f6d:	83 c4 10             	add    $0x10,%esp
}
  802f70:	90                   	nop
  802f71:	c9                   	leave  
  802f72:	c3                   	ret    

00802f73 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802f73:	55                   	push   %ebp
  802f74:	89 e5                	mov    %esp,%ebp
  802f76:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802f79:	e8 e8 fd ff ff       	call   802d66 <uheap_init>
	if (size == 0) return NULL ;
  802f7e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f82:	75 0a                	jne    802f8e <malloc+0x1b>
  802f84:	b8 00 00 00 00       	mov    $0x0,%eax
  802f89:	e9 29 02 00 00       	jmp    8031b7 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802f8e:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802f95:	77 13                	ja     802faa <malloc+0x37>
  802f97:	83 ec 0c             	sub    $0xc,%esp
  802f9a:	ff 75 08             	pushl  0x8(%ebp)
  802f9d:	e8 ca 0b 00 00       	call   803b6c <alloc_block>
  802fa2:	83 c4 10             	add    $0x10,%esp
  802fa5:	e9 0d 02 00 00       	jmp    8031b7 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802faa:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802fb1:	76 0a                	jbe    802fbd <malloc+0x4a>
  802fb3:	b8 00 00 00 00       	mov    $0x0,%eax
  802fb8:	e9 fa 01 00 00       	jmp    8031b7 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802fbd:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802fc4:	8b 55 08             	mov    0x8(%ebp),%edx
  802fc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fca:	01 d0                	add    %edx,%eax
  802fcc:	48                   	dec    %eax
  802fcd:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802fd0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fd3:	ba 00 00 00 00       	mov    $0x0,%edx
  802fd8:	f7 75 ec             	divl   -0x14(%ebp)
  802fdb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fde:	29 d0                	sub    %edx,%eax
  802fe0:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  802fe3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802fea:	a1 08 60 80 00       	mov    0x806008,%eax
  802fef:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ff2:	eb 4b                	jmp    80303f <malloc+0xcc>
	{
		if(usz[cur] == size){
  802ff4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff7:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  802ffe:	3b 45 08             	cmp    0x8(%ebp),%eax
  803001:	75 08                	jne    80300b <malloc+0x98>
			mx = cur;
  803003:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803006:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803009:	eb 3d                	jmp    803048 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80300b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803012:	74 18                	je     80302c <malloc+0xb9>
  803014:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803017:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80301e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803021:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803028:	39 c2                	cmp    %eax,%edx
  80302a:	73 06                	jae    803032 <malloc+0xbf>
  80302c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803032:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803035:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80303c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80303f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803046:	75 ac                	jne    802ff4 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803048:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80304f:	0f 84 a3 00 00 00    	je     8030f8 <malloc+0x185>
  803055:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803058:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80305f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803062:	0f 86 90 00 00 00    	jbe    8030f8 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  803068:	83 ec 0c             	sub    $0xc,%esp
  80306b:	ff 75 f0             	pushl  -0x10(%ebp)
  80306e:	e8 51 fd ff ff       	call   802dc4 <ugetaddr>
  803073:	83 c4 10             	add    $0x10,%esp
  803076:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803079:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307c:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803083:	2b 45 08             	sub    0x8(%ebp),%eax
  803086:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803089:	8b 45 08             	mov    0x8(%ebp),%eax
  80308c:	c1 e8 0c             	shr    $0xc,%eax
  80308f:	89 c2                	mov    %eax,%edx
  803091:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803094:	01 d0                	add    %edx,%eax
  803096:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803099:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80309c:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8030a3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8030a6:	83 ec 0c             	sub    $0xc,%esp
  8030a9:	ff 75 f0             	pushl  -0x10(%ebp)
  8030ac:	e8 23 fd ff ff       	call   802dd4 <uremgap>
  8030b1:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8030b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b7:	8b 55 08             	mov    0x8(%ebp),%edx
  8030ba:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  8030c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030c4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8030c7:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  8030ce:	83 ec 08             	sub    $0x8,%esp
  8030d1:	ff 75 dc             	pushl  -0x24(%ebp)
  8030d4:	ff 75 d8             	pushl  -0x28(%ebp)
  8030d7:	e8 94 fd ff ff       	call   802e70 <uaddgap>
  8030dc:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8030df:	83 ec 08             	sub    $0x8,%esp
  8030e2:	ff 75 08             	pushl  0x8(%ebp)
  8030e5:	ff 75 e4             	pushl  -0x1c(%ebp)
  8030e8:	e8 a9 09 00 00       	call   803a96 <sys_allocate_user_mem>
  8030ed:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8030f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030f3:	e9 bf 00 00 00       	jmp    8031b7 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8030f8:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8030ff:	74 51                	je     803152 <malloc+0x1df>
  803101:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803104:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80310b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80310e:	75 42                	jne    803152 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803110:	83 ec 0c             	sub    $0xc,%esp
  803113:	ff 75 f0             	pushl  -0x10(%ebp)
  803116:	e8 a9 fc ff ff       	call   802dc4 <ugetaddr>
  80311b:	83 c4 10             	add    $0x10,%esp
  80311e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803121:	83 ec 0c             	sub    $0xc,%esp
  803124:	ff 75 f0             	pushl  -0x10(%ebp)
  803127:	e8 a8 fc ff ff       	call   802dd4 <uremgap>
  80312c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80312f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803132:	8b 55 08             	mov    0x8(%ebp),%edx
  803135:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80313c:	83 ec 08             	sub    $0x8,%esp
  80313f:	ff 75 08             	pushl  0x8(%ebp)
  803142:	ff 75 d4             	pushl  -0x2c(%ebp)
  803145:	e8 4c 09 00 00       	call   803a96 <sys_allocate_user_mem>
  80314a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80314d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803150:	eb 65                	jmp    8031b7 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803152:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803157:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80315c:	29 c2                	sub    %eax,%edx
  80315e:	89 d0                	mov    %edx,%eax
  803160:	3b 45 08             	cmp    0x8(%ebp),%eax
  803163:	73 07                	jae    80316c <malloc+0x1f9>
  803165:	b8 00 00 00 00       	mov    $0x0,%eax
  80316a:	eb 4b                	jmp    8031b7 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80316c:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803171:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  803174:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803177:	83 ec 0c             	sub    $0xc,%esp
  80317a:	50                   	push   %eax
  80317b:	e8 25 fc ff ff       	call   802da5 <ugetindex>
  803180:	83 c4 10             	add    $0x10,%esp
  803183:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803186:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803189:	8b 55 08             	mov    0x8(%ebp),%edx
  80318c:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  803193:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  803199:	8b 45 08             	mov    0x8(%ebp),%eax
  80319c:	01 d0                	add    %edx,%eax
  80319e:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8031a3:	83 ec 08             	sub    $0x8,%esp
  8031a6:	ff 75 08             	pushl  0x8(%ebp)
  8031a9:	ff 75 d0             	pushl  -0x30(%ebp)
  8031ac:	e8 e5 08 00 00       	call   803a96 <sys_allocate_user_mem>
  8031b1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8031b4:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8031b7:	c9                   	leave  
  8031b8:	c3                   	ret    

008031b9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8031b9:	55                   	push   %ebp
  8031ba:	89 e5                	mov    %esp,%ebp
  8031bc:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8031bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8031c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031c8:	85 c0                	test   %eax,%eax
  8031ca:	0f 89 fd 01 00 00    	jns    8033cd <free+0x214>
  8031d0:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8031d5:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8031d8:	0f 83 ef 01 00 00    	jae    8033cd <free+0x214>
  8031de:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031e2:	0f 84 e5 01 00 00    	je     8033cd <free+0x214>
	uint32 index = ugetindex((void*)va);
  8031e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031eb:	50                   	push   %eax
  8031ec:	e8 b4 fb ff ff       	call   802da5 <ugetindex>
  8031f1:	83 c4 04             	add    $0x4,%esp
  8031f4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8031f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031fa:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803201:	85 c0                	test   %eax,%eax
  803203:	74 13                	je     803218 <free+0x5f>
		free_block(virtual_address);
  803205:	83 ec 0c             	sub    $0xc,%esp
  803208:	ff 75 08             	pushl  0x8(%ebp)
  80320b:	e8 12 0e 00 00       	call   804022 <free_block>
  803210:	83 c4 10             	add    $0x10,%esp
		return;
  803213:	e9 b9 01 00 00       	jmp    8033d1 <free+0x218>
	}
	uint32 size = usz[index];
  803218:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80321b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803222:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803225:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803228:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80322b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803232:	a1 08 60 80 00       	mov    0x806008,%eax
  803237:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80323a:	eb 1b                	jmp    803257 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80323c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80323f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803242:	73 1e                	jae    803262 <free+0xa9>
  803244:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803247:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80324a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80324d:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803254:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803257:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80325e:	75 dc                	jne    80323c <free+0x83>
  803260:	eb 01                	jmp    803263 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803262:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803263:	83 ec 08             	sub    $0x8,%esp
  803266:	ff 75 e0             	pushl  -0x20(%ebp)
  803269:	ff 75 f0             	pushl  -0x10(%ebp)
  80326c:	e8 ff fb ff ff       	call   802e70 <uaddgap>
  803271:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  803274:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803277:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80327e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803281:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803284:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  80328b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80328e:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803295:	74 55                	je     8032ec <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803297:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80329a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032a1:	c1 e8 0c             	shr    $0xc,%eax
  8032a4:	89 c2                	mov    %eax,%edx
  8032a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a9:	01 d0                	add    %edx,%eax
  8032ab:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8032ae:	75 3c                	jne    8032ec <free+0x133>
			usz[cur] += usz[nxt];
  8032b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b3:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8032ba:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8032bd:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032c4:	01 c2                	add    %eax,%edx
  8032c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032c9:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  8032d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8032d3:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8032da:	00 00 00 00 
			uremgap(nxt);
  8032de:	83 ec 0c             	sub    $0xc,%esp
  8032e1:	ff 75 dc             	pushl  -0x24(%ebp)
  8032e4:	e8 eb fa ff ff       	call   802dd4 <uremgap>
  8032e9:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8032ec:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8032f3:	74 5b                	je     803350 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8032f5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032f8:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8032ff:	c1 e8 0c             	shr    $0xc,%eax
  803302:	89 c2                	mov    %eax,%edx
  803304:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803307:	01 d0                	add    %edx,%eax
  803309:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80330c:	75 42                	jne    803350 <free+0x197>
			usz[prv] += usz[cur];
  80330e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803311:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803318:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80331b:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803322:	01 c2                	add    %eax,%edx
  803324:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803327:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  80332e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803331:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  803338:	00 00 00 00 
			uremgap(cur);
  80333c:	83 ec 0c             	sub    $0xc,%esp
  80333f:	ff 75 e0             	pushl  -0x20(%ebp)
  803342:	e8 8d fa ff ff       	call   802dd4 <uremgap>
  803347:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80334a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80334d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803350:	83 ec 08             	sub    $0x8,%esp
  803353:	ff 75 e4             	pushl  -0x1c(%ebp)
  803356:	ff 75 ec             	pushl  -0x14(%ebp)
  803359:	e8 1c 07 00 00       	call   803a7a <sys_free_user_mem>
  80335e:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803361:	eb 5c                	jmp    8033bf <free+0x206>
		uint32 tmp = ULastGap;
  803363:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803368:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80336b:	83 ec 0c             	sub    $0xc,%esp
  80336e:	ff 75 d4             	pushl  -0x2c(%ebp)
  803371:	e8 4e fa ff ff       	call   802dc4 <ugetaddr>
  803376:	83 c4 10             	add    $0x10,%esp
  803379:	89 c2                	mov    %eax,%edx
  80337b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80337e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803385:	01 c2                	add    %eax,%edx
  803387:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80338c:	39 c2                	cmp    %eax,%edx
  80338e:	75 40                	jne    8033d0 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  803390:	83 ec 0c             	sub    $0xc,%esp
  803393:	ff 75 d4             	pushl  -0x2c(%ebp)
  803396:	e8 29 fa ff ff       	call   802dc4 <ugetaddr>
  80339b:	83 c4 10             	add    $0x10,%esp
  80339e:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8033a3:	83 ec 0c             	sub    $0xc,%esp
  8033a6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8033a9:	e8 26 fa ff ff       	call   802dd4 <uremgap>
  8033ae:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8033b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033b4:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8033bb:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8033bf:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8033c4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8033c9:	75 98                	jne    803363 <free+0x1aa>
  8033cb:	eb 04                	jmp    8033d1 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8033cd:	90                   	nop
  8033ce:	eb 01                	jmp    8033d1 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8033d0:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8033d1:	c9                   	leave  
  8033d2:	c3                   	ret    

008033d3 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8033d3:	55                   	push   %ebp
  8033d4:	89 e5                	mov    %esp,%ebp
  8033d6:	83 ec 38             	sub    $0x38,%esp
  8033d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8033dc:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033df:	e8 82 f9 ff ff       	call   802d66 <uheap_init>
	if (size == 0) return NULL ;
  8033e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033e8:	75 0a                	jne    8033f4 <smalloc+0x21>
  8033ea:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ef:	e9 87 00 00 00       	jmp    80347b <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8033f4:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8033fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8033fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803401:	01 d0                	add    %edx,%eax
  803403:	48                   	dec    %eax
  803404:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803407:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340a:	ba 00 00 00 00       	mov    $0x0,%edx
  80340f:	f7 75 f4             	divl   -0xc(%ebp)
  803412:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803415:	29 d0                	sub    %edx,%eax
  803417:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80341a:	83 ec 0c             	sub    $0xc,%esp
  80341d:	ff 75 ec             	pushl  -0x14(%ebp)
  803420:	e8 4e fb ff ff       	call   802f73 <malloc>
  803425:	83 c4 10             	add    $0x10,%esp
  803428:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80342b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80342f:	75 07                	jne    803438 <smalloc+0x65>
  803431:	b8 00 00 00 00       	mov    $0x0,%eax
  803436:	eb 43                	jmp    80347b <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803438:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80343c:	ff 75 e8             	pushl  -0x18(%ebp)
  80343f:	50                   	push   %eax
  803440:	ff 75 0c             	pushl  0xc(%ebp)
  803443:	ff 75 08             	pushl  0x8(%ebp)
  803446:	e8 eb 02 00 00       	call   803736 <sys_create_shared_object>
  80344b:	83 c4 10             	add    $0x10,%esp
  80344e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803451:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803455:	74 0c                	je     803463 <smalloc+0x90>
  803457:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80345b:	74 06                	je     803463 <smalloc+0x90>
  80345d:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803461:	75 15                	jne    803478 <smalloc+0xa5>
		free(va);
  803463:	83 ec 0c             	sub    $0xc,%esp
  803466:	ff 75 e8             	pushl  -0x18(%ebp)
  803469:	e8 4b fd ff ff       	call   8031b9 <free>
  80346e:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803471:	b8 00 00 00 00       	mov    $0x0,%eax
  803476:	eb 03                	jmp    80347b <smalloc+0xa8>
	}
	return va;
  803478:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80347b:	c9                   	leave  
  80347c:	c3                   	ret    

0080347d <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80347d:	55                   	push   %ebp
  80347e:	89 e5                	mov    %esp,%ebp
  803480:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803483:	e8 de f8 ff ff       	call   802d66 <uheap_init>
	//==============================================================
	int size = 0;
  803488:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80348f:	8b 45 08             	mov    0x8(%ebp),%eax
  803492:	83 ec 04             	sub    $0x4,%esp
  803495:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803498:	52                   	push   %edx
  803499:	ff 75 0c             	pushl  0xc(%ebp)
  80349c:	50                   	push   %eax
  80349d:	e8 be 02 00 00       	call   803760 <sys_get_share_info>
  8034a2:	83 c4 10             	add    $0x10,%esp
  8034a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8034a8:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8034ac:	75 07                	jne    8034b5 <sget+0x38>
  8034ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8034b3:	eb 6b                	jmp    803520 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8034b5:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8034bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034bf:	89 c2                	mov    %eax,%edx
  8034c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034c4:	01 d0                	add    %edx,%eax
  8034c6:	48                   	dec    %eax
  8034c7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8034ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034cd:	ba 00 00 00 00       	mov    $0x0,%edx
  8034d2:	f7 75 f0             	divl   -0x10(%ebp)
  8034d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034d8:	29 d0                	sub    %edx,%eax
  8034da:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8034dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034e0:	83 ec 0c             	sub    $0xc,%esp
  8034e3:	50                   	push   %eax
  8034e4:	e8 8a fa ff ff       	call   802f73 <malloc>
  8034e9:	83 c4 10             	add    $0x10,%esp
  8034ec:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8034ef:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8034f3:	75 07                	jne    8034fc <sget+0x7f>
  8034f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8034fa:	eb 24                	jmp    803520 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8034fc:	83 ec 08             	sub    $0x8,%esp
  8034ff:	ff 75 e8             	pushl  -0x18(%ebp)
  803502:	ff 75 f4             	pushl  -0xc(%ebp)
  803505:	e8 74 02 00 00       	call   80377e <sys_get_shared_object>
  80350a:	83 c4 10             	add    $0x10,%esp
  80350d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803510:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803514:	75 05                	jne    80351b <sget+0x9e>
  803516:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803519:	eb 05                	jmp    803520 <sget+0xa3>
	else return NULL;
  80351b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803520:	c9                   	leave  
  803521:	c3                   	ret    

00803522 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803522:	55                   	push   %ebp
  803523:	89 e5                	mov    %esp,%ebp
  803525:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803528:	83 ec 04             	sub    $0x4,%esp
  80352b:	68 88 55 80 00       	push   $0x805588
  803530:	68 0b 01 00 00       	push   $0x10b
  803535:	68 ac 55 80 00       	push   $0x8055ac
  80353a:	e8 74 e6 ff ff       	call   801bb3 <_panic>

0080353f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80353f:	55                   	push   %ebp
  803540:	89 e5                	mov    %esp,%ebp
  803542:	57                   	push   %edi
  803543:	56                   	push   %esi
  803544:	53                   	push   %ebx
  803545:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803548:	8b 45 08             	mov    0x8(%ebp),%eax
  80354b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80354e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803551:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803554:	8b 7d 18             	mov    0x18(%ebp),%edi
  803557:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80355a:	cd 30                	int    $0x30
  80355c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80355f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803562:	83 c4 10             	add    $0x10,%esp
  803565:	5b                   	pop    %ebx
  803566:	5e                   	pop    %esi
  803567:	5f                   	pop    %edi
  803568:	5d                   	pop    %ebp
  803569:	c3                   	ret    

0080356a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80356a:	55                   	push   %ebp
  80356b:	89 e5                	mov    %esp,%ebp
  80356d:	83 ec 04             	sub    $0x4,%esp
  803570:	8b 45 10             	mov    0x10(%ebp),%eax
  803573:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803576:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803579:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80357d:	8b 45 08             	mov    0x8(%ebp),%eax
  803580:	6a 00                	push   $0x0
  803582:	51                   	push   %ecx
  803583:	52                   	push   %edx
  803584:	ff 75 0c             	pushl  0xc(%ebp)
  803587:	50                   	push   %eax
  803588:	6a 00                	push   $0x0
  80358a:	e8 b0 ff ff ff       	call   80353f <syscall>
  80358f:	83 c4 18             	add    $0x18,%esp
}
  803592:	90                   	nop
  803593:	c9                   	leave  
  803594:	c3                   	ret    

00803595 <sys_cgetc>:

int
sys_cgetc(void)
{
  803595:	55                   	push   %ebp
  803596:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803598:	6a 00                	push   $0x0
  80359a:	6a 00                	push   $0x0
  80359c:	6a 00                	push   $0x0
  80359e:	6a 00                	push   $0x0
  8035a0:	6a 00                	push   $0x0
  8035a2:	6a 02                	push   $0x2
  8035a4:	e8 96 ff ff ff       	call   80353f <syscall>
  8035a9:	83 c4 18             	add    $0x18,%esp
}
  8035ac:	c9                   	leave  
  8035ad:	c3                   	ret    

008035ae <sys_lock_cons>:

void sys_lock_cons(void)
{
  8035ae:	55                   	push   %ebp
  8035af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8035b1:	6a 00                	push   $0x0
  8035b3:	6a 00                	push   $0x0
  8035b5:	6a 00                	push   $0x0
  8035b7:	6a 00                	push   $0x0
  8035b9:	6a 00                	push   $0x0
  8035bb:	6a 03                	push   $0x3
  8035bd:	e8 7d ff ff ff       	call   80353f <syscall>
  8035c2:	83 c4 18             	add    $0x18,%esp
}
  8035c5:	90                   	nop
  8035c6:	c9                   	leave  
  8035c7:	c3                   	ret    

008035c8 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8035c8:	55                   	push   %ebp
  8035c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8035cb:	6a 00                	push   $0x0
  8035cd:	6a 00                	push   $0x0
  8035cf:	6a 00                	push   $0x0
  8035d1:	6a 00                	push   $0x0
  8035d3:	6a 00                	push   $0x0
  8035d5:	6a 04                	push   $0x4
  8035d7:	e8 63 ff ff ff       	call   80353f <syscall>
  8035dc:	83 c4 18             	add    $0x18,%esp
}
  8035df:	90                   	nop
  8035e0:	c9                   	leave  
  8035e1:	c3                   	ret    

008035e2 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8035e2:	55                   	push   %ebp
  8035e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8035e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8035eb:	6a 00                	push   $0x0
  8035ed:	6a 00                	push   $0x0
  8035ef:	6a 00                	push   $0x0
  8035f1:	52                   	push   %edx
  8035f2:	50                   	push   %eax
  8035f3:	6a 08                	push   $0x8
  8035f5:	e8 45 ff ff ff       	call   80353f <syscall>
  8035fa:	83 c4 18             	add    $0x18,%esp
}
  8035fd:	c9                   	leave  
  8035fe:	c3                   	ret    

008035ff <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8035ff:	55                   	push   %ebp
  803600:	89 e5                	mov    %esp,%ebp
  803602:	56                   	push   %esi
  803603:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803604:	8b 75 18             	mov    0x18(%ebp),%esi
  803607:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80360a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80360d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803610:	8b 45 08             	mov    0x8(%ebp),%eax
  803613:	56                   	push   %esi
  803614:	53                   	push   %ebx
  803615:	51                   	push   %ecx
  803616:	52                   	push   %edx
  803617:	50                   	push   %eax
  803618:	6a 09                	push   $0x9
  80361a:	e8 20 ff ff ff       	call   80353f <syscall>
  80361f:	83 c4 18             	add    $0x18,%esp
}
  803622:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803625:	5b                   	pop    %ebx
  803626:	5e                   	pop    %esi
  803627:	5d                   	pop    %ebp
  803628:	c3                   	ret    

00803629 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803629:	55                   	push   %ebp
  80362a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80362c:	6a 00                	push   $0x0
  80362e:	6a 00                	push   $0x0
  803630:	6a 00                	push   $0x0
  803632:	6a 00                	push   $0x0
  803634:	ff 75 08             	pushl  0x8(%ebp)
  803637:	6a 0a                	push   $0xa
  803639:	e8 01 ff ff ff       	call   80353f <syscall>
  80363e:	83 c4 18             	add    $0x18,%esp
}
  803641:	c9                   	leave  
  803642:	c3                   	ret    

00803643 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803643:	55                   	push   %ebp
  803644:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803646:	6a 00                	push   $0x0
  803648:	6a 00                	push   $0x0
  80364a:	6a 00                	push   $0x0
  80364c:	ff 75 0c             	pushl  0xc(%ebp)
  80364f:	ff 75 08             	pushl  0x8(%ebp)
  803652:	6a 0b                	push   $0xb
  803654:	e8 e6 fe ff ff       	call   80353f <syscall>
  803659:	83 c4 18             	add    $0x18,%esp
}
  80365c:	c9                   	leave  
  80365d:	c3                   	ret    

0080365e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80365e:	55                   	push   %ebp
  80365f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803661:	6a 00                	push   $0x0
  803663:	6a 00                	push   $0x0
  803665:	6a 00                	push   $0x0
  803667:	6a 00                	push   $0x0
  803669:	6a 00                	push   $0x0
  80366b:	6a 0c                	push   $0xc
  80366d:	e8 cd fe ff ff       	call   80353f <syscall>
  803672:	83 c4 18             	add    $0x18,%esp
}
  803675:	c9                   	leave  
  803676:	c3                   	ret    

00803677 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803677:	55                   	push   %ebp
  803678:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80367a:	6a 00                	push   $0x0
  80367c:	6a 00                	push   $0x0
  80367e:	6a 00                	push   $0x0
  803680:	6a 00                	push   $0x0
  803682:	6a 00                	push   $0x0
  803684:	6a 0d                	push   $0xd
  803686:	e8 b4 fe ff ff       	call   80353f <syscall>
  80368b:	83 c4 18             	add    $0x18,%esp
}
  80368e:	c9                   	leave  
  80368f:	c3                   	ret    

00803690 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803690:	55                   	push   %ebp
  803691:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803693:	6a 00                	push   $0x0
  803695:	6a 00                	push   $0x0
  803697:	6a 00                	push   $0x0
  803699:	6a 00                	push   $0x0
  80369b:	6a 00                	push   $0x0
  80369d:	6a 0e                	push   $0xe
  80369f:	e8 9b fe ff ff       	call   80353f <syscall>
  8036a4:	83 c4 18             	add    $0x18,%esp
}
  8036a7:	c9                   	leave  
  8036a8:	c3                   	ret    

008036a9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8036a9:	55                   	push   %ebp
  8036aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8036ac:	6a 00                	push   $0x0
  8036ae:	6a 00                	push   $0x0
  8036b0:	6a 00                	push   $0x0
  8036b2:	6a 00                	push   $0x0
  8036b4:	6a 00                	push   $0x0
  8036b6:	6a 0f                	push   $0xf
  8036b8:	e8 82 fe ff ff       	call   80353f <syscall>
  8036bd:	83 c4 18             	add    $0x18,%esp
}
  8036c0:	c9                   	leave  
  8036c1:	c3                   	ret    

008036c2 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8036c2:	55                   	push   %ebp
  8036c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8036c5:	6a 00                	push   $0x0
  8036c7:	6a 00                	push   $0x0
  8036c9:	6a 00                	push   $0x0
  8036cb:	6a 00                	push   $0x0
  8036cd:	ff 75 08             	pushl  0x8(%ebp)
  8036d0:	6a 10                	push   $0x10
  8036d2:	e8 68 fe ff ff       	call   80353f <syscall>
  8036d7:	83 c4 18             	add    $0x18,%esp
}
  8036da:	c9                   	leave  
  8036db:	c3                   	ret    

008036dc <sys_scarce_memory>:

void sys_scarce_memory()
{
  8036dc:	55                   	push   %ebp
  8036dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8036df:	6a 00                	push   $0x0
  8036e1:	6a 00                	push   $0x0
  8036e3:	6a 00                	push   $0x0
  8036e5:	6a 00                	push   $0x0
  8036e7:	6a 00                	push   $0x0
  8036e9:	6a 11                	push   $0x11
  8036eb:	e8 4f fe ff ff       	call   80353f <syscall>
  8036f0:	83 c4 18             	add    $0x18,%esp
}
  8036f3:	90                   	nop
  8036f4:	c9                   	leave  
  8036f5:	c3                   	ret    

008036f6 <sys_cputc>:

void
sys_cputc(const char c)
{
  8036f6:	55                   	push   %ebp
  8036f7:	89 e5                	mov    %esp,%ebp
  8036f9:	83 ec 04             	sub    $0x4,%esp
  8036fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8036ff:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803702:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803706:	6a 00                	push   $0x0
  803708:	6a 00                	push   $0x0
  80370a:	6a 00                	push   $0x0
  80370c:	6a 00                	push   $0x0
  80370e:	50                   	push   %eax
  80370f:	6a 01                	push   $0x1
  803711:	e8 29 fe ff ff       	call   80353f <syscall>
  803716:	83 c4 18             	add    $0x18,%esp
}
  803719:	90                   	nop
  80371a:	c9                   	leave  
  80371b:	c3                   	ret    

0080371c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80371c:	55                   	push   %ebp
  80371d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80371f:	6a 00                	push   $0x0
  803721:	6a 00                	push   $0x0
  803723:	6a 00                	push   $0x0
  803725:	6a 00                	push   $0x0
  803727:	6a 00                	push   $0x0
  803729:	6a 14                	push   $0x14
  80372b:	e8 0f fe ff ff       	call   80353f <syscall>
  803730:	83 c4 18             	add    $0x18,%esp
}
  803733:	90                   	nop
  803734:	c9                   	leave  
  803735:	c3                   	ret    

00803736 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803736:	55                   	push   %ebp
  803737:	89 e5                	mov    %esp,%ebp
  803739:	83 ec 04             	sub    $0x4,%esp
  80373c:	8b 45 10             	mov    0x10(%ebp),%eax
  80373f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803742:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803745:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803749:	8b 45 08             	mov    0x8(%ebp),%eax
  80374c:	6a 00                	push   $0x0
  80374e:	51                   	push   %ecx
  80374f:	52                   	push   %edx
  803750:	ff 75 0c             	pushl  0xc(%ebp)
  803753:	50                   	push   %eax
  803754:	6a 15                	push   $0x15
  803756:	e8 e4 fd ff ff       	call   80353f <syscall>
  80375b:	83 c4 18             	add    $0x18,%esp
}
  80375e:	c9                   	leave  
  80375f:	c3                   	ret    

00803760 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803760:	55                   	push   %ebp
  803761:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803763:	8b 55 10             	mov    0x10(%ebp),%edx
  803766:	8b 45 0c             	mov    0xc(%ebp),%eax
  803769:	6a 00                	push   $0x0
  80376b:	6a 00                	push   $0x0
  80376d:	52                   	push   %edx
  80376e:	50                   	push   %eax
  80376f:	ff 75 08             	pushl  0x8(%ebp)
  803772:	6a 16                	push   $0x16
  803774:	e8 c6 fd ff ff       	call   80353f <syscall>
  803779:	83 c4 18             	add    $0x18,%esp
}
  80377c:	c9                   	leave  
  80377d:	c3                   	ret    

0080377e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80377e:	55                   	push   %ebp
  80377f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803781:	8b 55 0c             	mov    0xc(%ebp),%edx
  803784:	8b 45 08             	mov    0x8(%ebp),%eax
  803787:	6a 00                	push   $0x0
  803789:	6a 00                	push   $0x0
  80378b:	6a 00                	push   $0x0
  80378d:	52                   	push   %edx
  80378e:	50                   	push   %eax
  80378f:	6a 17                	push   $0x17
  803791:	e8 a9 fd ff ff       	call   80353f <syscall>
  803796:	83 c4 18             	add    $0x18,%esp
}
  803799:	c9                   	leave  
  80379a:	c3                   	ret    

0080379b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80379b:	55                   	push   %ebp
  80379c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80379e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8037a4:	6a 00                	push   $0x0
  8037a6:	6a 00                	push   $0x0
  8037a8:	6a 00                	push   $0x0
  8037aa:	52                   	push   %edx
  8037ab:	50                   	push   %eax
  8037ac:	6a 18                	push   $0x18
  8037ae:	e8 8c fd ff ff       	call   80353f <syscall>
  8037b3:	83 c4 18             	add    $0x18,%esp
}
  8037b6:	c9                   	leave  
  8037b7:	c3                   	ret    

008037b8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8037b8:	55                   	push   %ebp
  8037b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8037bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8037be:	6a 00                	push   $0x0
  8037c0:	ff 75 14             	pushl  0x14(%ebp)
  8037c3:	ff 75 10             	pushl  0x10(%ebp)
  8037c6:	ff 75 0c             	pushl  0xc(%ebp)
  8037c9:	50                   	push   %eax
  8037ca:	6a 19                	push   $0x19
  8037cc:	e8 6e fd ff ff       	call   80353f <syscall>
  8037d1:	83 c4 18             	add    $0x18,%esp
}
  8037d4:	c9                   	leave  
  8037d5:	c3                   	ret    

008037d6 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8037d6:	55                   	push   %ebp
  8037d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8037d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8037dc:	6a 00                	push   $0x0
  8037de:	6a 00                	push   $0x0
  8037e0:	6a 00                	push   $0x0
  8037e2:	6a 00                	push   $0x0
  8037e4:	50                   	push   %eax
  8037e5:	6a 1a                	push   $0x1a
  8037e7:	e8 53 fd ff ff       	call   80353f <syscall>
  8037ec:	83 c4 18             	add    $0x18,%esp
}
  8037ef:	90                   	nop
  8037f0:	c9                   	leave  
  8037f1:	c3                   	ret    

008037f2 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8037f2:	55                   	push   %ebp
  8037f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8037f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8037f8:	6a 00                	push   $0x0
  8037fa:	6a 00                	push   $0x0
  8037fc:	6a 00                	push   $0x0
  8037fe:	6a 00                	push   $0x0
  803800:	50                   	push   %eax
  803801:	6a 1b                	push   $0x1b
  803803:	e8 37 fd ff ff       	call   80353f <syscall>
  803808:	83 c4 18             	add    $0x18,%esp
}
  80380b:	c9                   	leave  
  80380c:	c3                   	ret    

0080380d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80380d:	55                   	push   %ebp
  80380e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803810:	6a 00                	push   $0x0
  803812:	6a 00                	push   $0x0
  803814:	6a 00                	push   $0x0
  803816:	6a 00                	push   $0x0
  803818:	6a 00                	push   $0x0
  80381a:	6a 05                	push   $0x5
  80381c:	e8 1e fd ff ff       	call   80353f <syscall>
  803821:	83 c4 18             	add    $0x18,%esp
}
  803824:	c9                   	leave  
  803825:	c3                   	ret    

00803826 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803826:	55                   	push   %ebp
  803827:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803829:	6a 00                	push   $0x0
  80382b:	6a 00                	push   $0x0
  80382d:	6a 00                	push   $0x0
  80382f:	6a 00                	push   $0x0
  803831:	6a 00                	push   $0x0
  803833:	6a 06                	push   $0x6
  803835:	e8 05 fd ff ff       	call   80353f <syscall>
  80383a:	83 c4 18             	add    $0x18,%esp
}
  80383d:	c9                   	leave  
  80383e:	c3                   	ret    

0080383f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80383f:	55                   	push   %ebp
  803840:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803842:	6a 00                	push   $0x0
  803844:	6a 00                	push   $0x0
  803846:	6a 00                	push   $0x0
  803848:	6a 00                	push   $0x0
  80384a:	6a 00                	push   $0x0
  80384c:	6a 07                	push   $0x7
  80384e:	e8 ec fc ff ff       	call   80353f <syscall>
  803853:	83 c4 18             	add    $0x18,%esp
}
  803856:	c9                   	leave  
  803857:	c3                   	ret    

00803858 <sys_exit_env>:


void sys_exit_env(void)
{
  803858:	55                   	push   %ebp
  803859:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80385b:	6a 00                	push   $0x0
  80385d:	6a 00                	push   $0x0
  80385f:	6a 00                	push   $0x0
  803861:	6a 00                	push   $0x0
  803863:	6a 00                	push   $0x0
  803865:	6a 1c                	push   $0x1c
  803867:	e8 d3 fc ff ff       	call   80353f <syscall>
  80386c:	83 c4 18             	add    $0x18,%esp
}
  80386f:	90                   	nop
  803870:	c9                   	leave  
  803871:	c3                   	ret    

00803872 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803872:	55                   	push   %ebp
  803873:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803875:	6a 00                	push   $0x0
  803877:	6a 00                	push   $0x0
  803879:	ff 75 10             	pushl  0x10(%ebp)
  80387c:	ff 75 0c             	pushl  0xc(%ebp)
  80387f:	ff 75 08             	pushl  0x8(%ebp)
  803882:	6a 13                	push   $0x13
  803884:	e8 b6 fc ff ff       	call   80353f <syscall>
  803889:	83 c4 18             	add    $0x18,%esp
	return ;
  80388c:	90                   	nop
}
  80388d:	c9                   	leave  
  80388e:	c3                   	ret    

0080388f <sys_rcr2>:
uint32 sys_rcr2()
{
  80388f:	55                   	push   %ebp
  803890:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803892:	6a 00                	push   $0x0
  803894:	6a 00                	push   $0x0
  803896:	6a 00                	push   $0x0
  803898:	6a 00                	push   $0x0
  80389a:	6a 00                	push   $0x0
  80389c:	6a 1e                	push   $0x1e
  80389e:	e8 9c fc ff ff       	call   80353f <syscall>
  8038a3:	83 c4 18             	add    $0x18,%esp
}
  8038a6:	c9                   	leave  
  8038a7:	c3                   	ret    

008038a8 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8038a8:	55                   	push   %ebp
  8038a9:	89 e5                	mov    %esp,%ebp
  8038ab:	83 ec 04             	sub    $0x4,%esp
  8038ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8038b1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8038b4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8038b8:	6a 00                	push   $0x0
  8038ba:	6a 00                	push   $0x0
  8038bc:	6a 00                	push   $0x0
  8038be:	6a 00                	push   $0x0
  8038c0:	50                   	push   %eax
  8038c1:	6a 1f                	push   $0x1f
  8038c3:	e8 77 fc ff ff       	call   80353f <syscall>
  8038c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8038cb:	90                   	nop
}
  8038cc:	c9                   	leave  
  8038cd:	c3                   	ret    

008038ce <rsttst>:
void rsttst()
{
  8038ce:	55                   	push   %ebp
  8038cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8038d1:	6a 00                	push   $0x0
  8038d3:	6a 00                	push   $0x0
  8038d5:	6a 00                	push   $0x0
  8038d7:	6a 00                	push   $0x0
  8038d9:	6a 00                	push   $0x0
  8038db:	6a 21                	push   $0x21
  8038dd:	e8 5d fc ff ff       	call   80353f <syscall>
  8038e2:	83 c4 18             	add    $0x18,%esp
	return ;
  8038e5:	90                   	nop
}
  8038e6:	c9                   	leave  
  8038e7:	c3                   	ret    

008038e8 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8038e8:	55                   	push   %ebp
  8038e9:	89 e5                	mov    %esp,%ebp
  8038eb:	83 ec 04             	sub    $0x4,%esp
  8038ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8038f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8038f4:	8b 55 18             	mov    0x18(%ebp),%edx
  8038f7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8038fb:	52                   	push   %edx
  8038fc:	50                   	push   %eax
  8038fd:	ff 75 10             	pushl  0x10(%ebp)
  803900:	ff 75 0c             	pushl  0xc(%ebp)
  803903:	ff 75 08             	pushl  0x8(%ebp)
  803906:	6a 20                	push   $0x20
  803908:	e8 32 fc ff ff       	call   80353f <syscall>
  80390d:	83 c4 18             	add    $0x18,%esp
	return ;
  803910:	90                   	nop
}
  803911:	c9                   	leave  
  803912:	c3                   	ret    

00803913 <chktst>:
void chktst(uint32 n)
{
  803913:	55                   	push   %ebp
  803914:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803916:	6a 00                	push   $0x0
  803918:	6a 00                	push   $0x0
  80391a:	6a 00                	push   $0x0
  80391c:	6a 00                	push   $0x0
  80391e:	ff 75 08             	pushl  0x8(%ebp)
  803921:	6a 22                	push   $0x22
  803923:	e8 17 fc ff ff       	call   80353f <syscall>
  803928:	83 c4 18             	add    $0x18,%esp
	return ;
  80392b:	90                   	nop
}
  80392c:	c9                   	leave  
  80392d:	c3                   	ret    

0080392e <inctst>:

void inctst()
{
  80392e:	55                   	push   %ebp
  80392f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803931:	6a 00                	push   $0x0
  803933:	6a 00                	push   $0x0
  803935:	6a 00                	push   $0x0
  803937:	6a 00                	push   $0x0
  803939:	6a 00                	push   $0x0
  80393b:	6a 23                	push   $0x23
  80393d:	e8 fd fb ff ff       	call   80353f <syscall>
  803942:	83 c4 18             	add    $0x18,%esp
	return ;
  803945:	90                   	nop
}
  803946:	c9                   	leave  
  803947:	c3                   	ret    

00803948 <gettst>:
uint32 gettst()
{
  803948:	55                   	push   %ebp
  803949:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80394b:	6a 00                	push   $0x0
  80394d:	6a 00                	push   $0x0
  80394f:	6a 00                	push   $0x0
  803951:	6a 00                	push   $0x0
  803953:	6a 00                	push   $0x0
  803955:	6a 24                	push   $0x24
  803957:	e8 e3 fb ff ff       	call   80353f <syscall>
  80395c:	83 c4 18             	add    $0x18,%esp
}
  80395f:	c9                   	leave  
  803960:	c3                   	ret    

00803961 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803961:	55                   	push   %ebp
  803962:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803964:	6a 00                	push   $0x0
  803966:	6a 00                	push   $0x0
  803968:	6a 00                	push   $0x0
  80396a:	6a 00                	push   $0x0
  80396c:	6a 00                	push   $0x0
  80396e:	6a 25                	push   $0x25
  803970:	e8 ca fb ff ff       	call   80353f <syscall>
  803975:	83 c4 18             	add    $0x18,%esp
  803978:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  80397d:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
}
  803982:	c9                   	leave  
  803983:	c3                   	ret    

00803984 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803984:	55                   	push   %ebp
  803985:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803987:	8b 45 08             	mov    0x8(%ebp),%eax
  80398a:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80398f:	6a 00                	push   $0x0
  803991:	6a 00                	push   $0x0
  803993:	6a 00                	push   $0x0
  803995:	6a 00                	push   $0x0
  803997:	ff 75 08             	pushl  0x8(%ebp)
  80399a:	6a 26                	push   $0x26
  80399c:	e8 9e fb ff ff       	call   80353f <syscall>
  8039a1:	83 c4 18             	add    $0x18,%esp
	return ;
  8039a4:	90                   	nop
}
  8039a5:	c9                   	leave  
  8039a6:	c3                   	ret    

008039a7 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8039a7:	55                   	push   %ebp
  8039a8:	89 e5                	mov    %esp,%ebp
  8039aa:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8039ab:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8039ae:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8039b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8039b7:	6a 00                	push   $0x0
  8039b9:	53                   	push   %ebx
  8039ba:	51                   	push   %ecx
  8039bb:	52                   	push   %edx
  8039bc:	50                   	push   %eax
  8039bd:	6a 27                	push   $0x27
  8039bf:	e8 7b fb ff ff       	call   80353f <syscall>
  8039c4:	83 c4 18             	add    $0x18,%esp
}
  8039c7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8039ca:	c9                   	leave  
  8039cb:	c3                   	ret    

008039cc <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8039cc:	55                   	push   %ebp
  8039cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8039cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8039d5:	6a 00                	push   $0x0
  8039d7:	6a 00                	push   $0x0
  8039d9:	6a 00                	push   $0x0
  8039db:	52                   	push   %edx
  8039dc:	50                   	push   %eax
  8039dd:	6a 28                	push   $0x28
  8039df:	e8 5b fb ff ff       	call   80353f <syscall>
  8039e4:	83 c4 18             	add    $0x18,%esp
}
  8039e7:	c9                   	leave  
  8039e8:	c3                   	ret    

008039e9 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8039e9:	55                   	push   %ebp
  8039ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8039ec:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8039ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f5:	6a 00                	push   $0x0
  8039f7:	51                   	push   %ecx
  8039f8:	ff 75 10             	pushl  0x10(%ebp)
  8039fb:	52                   	push   %edx
  8039fc:	50                   	push   %eax
  8039fd:	6a 29                	push   $0x29
  8039ff:	e8 3b fb ff ff       	call   80353f <syscall>
  803a04:	83 c4 18             	add    $0x18,%esp
}
  803a07:	c9                   	leave  
  803a08:	c3                   	ret    

00803a09 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803a09:	55                   	push   %ebp
  803a0a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803a0c:	6a 00                	push   $0x0
  803a0e:	6a 00                	push   $0x0
  803a10:	ff 75 10             	pushl  0x10(%ebp)
  803a13:	ff 75 0c             	pushl  0xc(%ebp)
  803a16:	ff 75 08             	pushl  0x8(%ebp)
  803a19:	6a 12                	push   $0x12
  803a1b:	e8 1f fb ff ff       	call   80353f <syscall>
  803a20:	83 c4 18             	add    $0x18,%esp
	return ;
  803a23:	90                   	nop
}
  803a24:	c9                   	leave  
  803a25:	c3                   	ret    

00803a26 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803a26:	55                   	push   %ebp
  803a27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803a29:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  803a2f:	6a 00                	push   $0x0
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	52                   	push   %edx
  803a36:	50                   	push   %eax
  803a37:	6a 2a                	push   $0x2a
  803a39:	e8 01 fb ff ff       	call   80353f <syscall>
  803a3e:	83 c4 18             	add    $0x18,%esp
	return;
  803a41:	90                   	nop
}
  803a42:	c9                   	leave  
  803a43:	c3                   	ret    

00803a44 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803a44:	55                   	push   %ebp
  803a45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803a47:	6a 00                	push   $0x0
  803a49:	6a 00                	push   $0x0
  803a4b:	6a 00                	push   $0x0
  803a4d:	6a 00                	push   $0x0
  803a4f:	6a 00                	push   $0x0
  803a51:	6a 2b                	push   $0x2b
  803a53:	e8 e7 fa ff ff       	call   80353f <syscall>
  803a58:	83 c4 18             	add    $0x18,%esp
}
  803a5b:	c9                   	leave  
  803a5c:	c3                   	ret    

00803a5d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803a5d:	55                   	push   %ebp
  803a5e:	89 e5                	mov    %esp,%ebp
  803a60:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803a63:	83 ec 04             	sub    $0x4,%esp
  803a66:	68 b8 55 80 00       	push   $0x8055b8
  803a6b:	68 0a 01 00 00       	push   $0x10a
  803a70:	68 c8 55 80 00       	push   $0x8055c8
  803a75:	e8 39 e1 ff ff       	call   801bb3 <_panic>

00803a7a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803a7a:	55                   	push   %ebp
  803a7b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803a7d:	6a 00                	push   $0x0
  803a7f:	6a 00                	push   $0x0
  803a81:	6a 00                	push   $0x0
  803a83:	ff 75 0c             	pushl  0xc(%ebp)
  803a86:	ff 75 08             	pushl  0x8(%ebp)
  803a89:	6a 33                	push   $0x33
  803a8b:	e8 af fa ff ff       	call   80353f <syscall>
  803a90:	83 c4 18             	add    $0x18,%esp
	return;
  803a93:	90                   	nop
}
  803a94:	c9                   	leave  
  803a95:	c3                   	ret    

00803a96 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803a96:	55                   	push   %ebp
  803a97:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803a99:	6a 00                	push   $0x0
  803a9b:	6a 00                	push   $0x0
  803a9d:	6a 00                	push   $0x0
  803a9f:	ff 75 0c             	pushl  0xc(%ebp)
  803aa2:	ff 75 08             	pushl  0x8(%ebp)
  803aa5:	6a 34                	push   $0x34
  803aa7:	e8 93 fa ff ff       	call   80353f <syscall>
  803aac:	83 c4 18             	add    $0x18,%esp
	return ;
  803aaf:	90                   	nop
}
  803ab0:	c9                   	leave  
  803ab1:	c3                   	ret    

00803ab2 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803ab2:	55                   	push   %ebp
  803ab3:	89 e5                	mov    %esp,%ebp
  803ab5:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803ab8:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803abf:	eb 36                	jmp    803af7 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803ac1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ac4:	c1 e0 04             	shl    $0x4,%eax
  803ac7:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803acc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ad2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ad5:	c1 e0 04             	shl    $0x4,%eax
  803ad8:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803add:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ae3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ae6:	c1 e0 04             	shl    $0x4,%eax
  803ae9:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803aee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803af4:	ff 45 fc             	incl   -0x4(%ebp)
  803af7:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803afb:	7e c4                	jle    803ac1 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803afd:	90                   	nop
  803afe:	c9                   	leave  
  803aff:	c3                   	ret    

00803b00 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803b00:	55                   	push   %ebp
  803b01:	89 e5                	mov    %esp,%ebp
  803b03:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b06:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803b0d:	eb 24                	jmp    803b33 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803b0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b12:	c1 e0 04             	shl    $0x4,%eax
  803b15:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803b1a:	8b 00                	mov    (%eax),%eax
  803b1c:	83 ec 04             	sub    $0x4,%esp
  803b1f:	50                   	push   %eax
  803b20:	ff 75 f4             	pushl  -0xc(%ebp)
  803b23:	68 d8 55 80 00       	push   $0x8055d8
  803b28:	e8 54 e3 ff ff       	call   801e81 <cprintf>
  803b2d:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b30:	ff 45 f4             	incl   -0xc(%ebp)
  803b33:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803b37:	7e d6                	jle    803b0f <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803b39:	90                   	nop
  803b3a:	c9                   	leave  
  803b3b:	c3                   	ret    

00803b3c <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803b3c:	55                   	push   %ebp
  803b3d:	89 e5                	mov    %esp,%ebp
  803b3f:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803b42:	8b 45 08             	mov    0x8(%ebp),%eax
  803b45:	83 e8 0a             	sub    $0xa,%eax
  803b48:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803b4b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b4e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803b51:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803b54:	8a 00                	mov    (%eax),%al
  803b56:	0f b6 c0             	movzbl %al,%eax
  803b59:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803b5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b5f:	ba 01 00 00 00       	mov    $0x1,%edx
  803b64:	88 c1                	mov    %al,%cl
  803b66:	d3 e2                	shl    %cl,%edx
  803b68:	89 d0                	mov    %edx,%eax

}
  803b6a:	c9                   	leave  
  803b6b:	c3                   	ret    

00803b6c <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803b6c:	55                   	push   %ebp
  803b6d:	89 e5                	mov    %esp,%ebp
  803b6f:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803b72:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803b76:	75 0a                	jne    803b82 <alloc_block+0x16>
  803b78:	b8 00 00 00 00       	mov    $0x0,%eax
  803b7d:	e9 9e 04 00 00       	jmp    804020 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803b82:	8b 45 08             	mov    0x8(%ebp),%eax
  803b85:	83 c0 0a             	add    $0xa,%eax
  803b88:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803b8b:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803b92:	eb 1e                	jmp    803bb2 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803b94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b97:	ba 01 00 00 00       	mov    $0x1,%edx
  803b9c:	88 c1                	mov    %al,%cl
  803b9e:	d3 e2                	shl    %cl,%edx
  803ba0:	89 d0                	mov    %edx,%eax
  803ba2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ba5:	72 08                	jb     803baf <alloc_block+0x43>
			level=i;
  803ba7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803baa:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803bad:	eb 09                	jmp    803bb8 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803baf:	ff 45 f0             	incl   -0x10(%ebp)
  803bb2:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803bb6:	7e dc                	jle    803b94 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803bb8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803bbf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bc2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803bc5:	eb 23                	jmp    803bea <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803bc7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803bca:	c1 e0 04             	shl    $0x4,%eax
  803bcd:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803bd2:	8b 00                	mov    (%eax),%eax
  803bd4:	85 c0                	test   %eax,%eax
  803bd6:	74 0f                	je     803be7 <alloc_block+0x7b>
			found = 1;
  803bd8:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803bdf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803be2:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803be5:	eb 09                	jmp    803bf0 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803be7:	ff 45 e4             	incl   -0x1c(%ebp)
  803bea:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803bee:	7e d7                	jle    803bc7 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803bf0:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803bf4:	0f 85 4e 03 00 00    	jne    803f48 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803bfa:	e8 f7 f2 ff ff       	call   802ef6 <create_buddy_space>
  803bff:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803c02:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803c06:	75 0a                	jne    803c12 <alloc_block+0xa6>
  803c08:	b8 00 00 00 00       	mov    $0x0,%eax
  803c0d:	e9 0e 04 00 00       	jmp    804020 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803c12:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c15:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803c18:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c1b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803c1e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803c21:	05 00 08 00 00       	add    $0x800,%eax
  803c26:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803c29:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803c2c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803c2f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c32:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803c36:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c39:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803c3c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c3f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803c43:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c46:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803c49:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803c4d:	75 14                	jne    803c63 <alloc_block+0xf7>
  803c4f:	83 ec 04             	sub    $0x4,%esp
  803c52:	68 e8 55 80 00       	push   $0x8055e8
  803c57:	6a 5a                	push   $0x5a
  803c59:	68 0b 56 80 00       	push   $0x80560b
  803c5e:	e8 50 df ff ff       	call   801bb3 <_panic>
  803c63:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803c69:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c6c:	89 50 02             	mov    %edx,0x2(%eax)
  803c6f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c72:	8b 40 02             	mov    0x2(%eax),%eax
  803c75:	85 c0                	test   %eax,%eax
  803c77:	74 0d                	je     803c86 <alloc_block+0x11a>
  803c79:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803c7e:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803c81:	89 50 06             	mov    %edx,0x6(%eax)
  803c84:	eb 08                	jmp    803c8e <alloc_block+0x122>
  803c86:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c89:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803c8e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c91:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803c96:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c99:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ca0:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803ca5:	40                   	inc    %eax
  803ca6:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803cab:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803caf:	75 14                	jne    803cc5 <alloc_block+0x159>
  803cb1:	83 ec 04             	sub    $0x4,%esp
  803cb4:	68 e8 55 80 00       	push   $0x8055e8
  803cb9:	6a 5b                	push   $0x5b
  803cbb:	68 0b 56 80 00       	push   $0x80560b
  803cc0:	e8 ee de ff ff       	call   801bb3 <_panic>
  803cc5:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  803ccb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cce:	89 50 02             	mov    %edx,0x2(%eax)
  803cd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cd4:	8b 40 02             	mov    0x2(%eax),%eax
  803cd7:	85 c0                	test   %eax,%eax
  803cd9:	74 0d                	je     803ce8 <alloc_block+0x17c>
  803cdb:	a1 90 63 b4 00       	mov    0xb46390,%eax
  803ce0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803ce3:	89 50 06             	mov    %edx,0x6(%eax)
  803ce6:	eb 08                	jmp    803cf0 <alloc_block+0x184>
  803ce8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ceb:	a3 94 63 b4 00       	mov    %eax,0xb46394
  803cf0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cf3:	a3 90 63 b4 00       	mov    %eax,0xb46390
  803cf8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cfb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d02:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  803d07:	40                   	inc    %eax
  803d08:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  803d0d:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803d14:	e9 2f 02 00 00       	jmp    803f48 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803d19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d1c:	c1 e0 04             	shl    $0x4,%eax
  803d1f:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803d24:	8b 00                	mov    (%eax),%eax
  803d26:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803d29:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803d2d:	75 14                	jne    803d43 <alloc_block+0x1d7>
  803d2f:	83 ec 04             	sub    $0x4,%esp
  803d32:	68 23 56 80 00       	push   $0x805623
  803d37:	6a 62                	push   $0x62
  803d39:	68 0b 56 80 00       	push   $0x80560b
  803d3e:	e8 70 de ff ff       	call   801bb3 <_panic>
  803d43:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d46:	8b 40 02             	mov    0x2(%eax),%eax
  803d49:	85 c0                	test   %eax,%eax
  803d4b:	74 11                	je     803d5e <alloc_block+0x1f2>
  803d4d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d50:	8b 40 02             	mov    0x2(%eax),%eax
  803d53:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d56:	8b 52 06             	mov    0x6(%edx),%edx
  803d59:	89 50 06             	mov    %edx,0x6(%eax)
  803d5c:	eb 14                	jmp    803d72 <alloc_block+0x206>
  803d5e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d61:	8b 40 06             	mov    0x6(%eax),%eax
  803d64:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803d67:	c1 e2 04             	shl    $0x4,%edx
  803d6a:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803d70:	89 02                	mov    %eax,(%edx)
  803d72:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d75:	8b 40 06             	mov    0x6(%eax),%eax
  803d78:	85 c0                	test   %eax,%eax
  803d7a:	74 11                	je     803d8d <alloc_block+0x221>
  803d7c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d7f:	8b 40 06             	mov    0x6(%eax),%eax
  803d82:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d85:	8b 52 02             	mov    0x2(%edx),%edx
  803d88:	89 50 02             	mov    %edx,0x2(%eax)
  803d8b:	eb 14                	jmp    803da1 <alloc_block+0x235>
  803d8d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d90:	8b 40 02             	mov    0x2(%eax),%eax
  803d93:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803d96:	c1 e2 04             	shl    $0x4,%edx
  803d99:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803d9f:	89 02                	mov    %eax,(%edx)
  803da1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803da4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803dab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803dae:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803db5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803db8:	c1 e0 04             	shl    $0x4,%eax
  803dbb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803dc0:	8b 00                	mov    (%eax),%eax
  803dc2:	8d 50 ff             	lea    -0x1(%eax),%edx
  803dc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dc8:	c1 e0 04             	shl    $0x4,%eax
  803dcb:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803dd0:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803dd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dd5:	48                   	dec    %eax
  803dd6:	ba 01 00 00 00       	mov    $0x1,%edx
  803ddb:	88 c1                	mov    %al,%cl
  803ddd:	d3 e2                	shl    %cl,%edx
  803ddf:	89 d0                	mov    %edx,%eax
  803de1:	89 c2                	mov    %eax,%edx
  803de3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803de6:	31 d0                	xor    %edx,%eax
  803de8:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803deb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803dee:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803df1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803df4:	8d 50 ff             	lea    -0x1(%eax),%edx
  803df7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dfa:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803dfc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dff:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803e03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e06:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803e0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e0d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e13:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803e15:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803e19:	75 14                	jne    803e2f <alloc_block+0x2c3>
  803e1b:	83 ec 04             	sub    $0x4,%esp
  803e1e:	68 e8 55 80 00       	push   $0x8055e8
  803e23:	6a 69                	push   $0x69
  803e25:	68 0b 56 80 00       	push   $0x80560b
  803e2a:	e8 84 dd ff ff       	call   801bb3 <_panic>
  803e2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e32:	48                   	dec    %eax
  803e33:	c1 e0 04             	shl    $0x4,%eax
  803e36:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e3b:	8b 10                	mov    (%eax),%edx
  803e3d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e40:	89 50 02             	mov    %edx,0x2(%eax)
  803e43:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e46:	8b 40 02             	mov    0x2(%eax),%eax
  803e49:	85 c0                	test   %eax,%eax
  803e4b:	74 16                	je     803e63 <alloc_block+0x2f7>
  803e4d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e50:	48                   	dec    %eax
  803e51:	c1 e0 04             	shl    $0x4,%eax
  803e54:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803e59:	8b 00                	mov    (%eax),%eax
  803e5b:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803e5e:	89 50 06             	mov    %edx,0x6(%eax)
  803e61:	eb 12                	jmp    803e75 <alloc_block+0x309>
  803e63:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e66:	48                   	dec    %eax
  803e67:	c1 e0 04             	shl    $0x4,%eax
  803e6a:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803e70:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e73:	89 02                	mov    %eax,(%edx)
  803e75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e78:	48                   	dec    %eax
  803e79:	c1 e0 04             	shl    $0x4,%eax
  803e7c:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803e82:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e85:	89 02                	mov    %eax,(%edx)
  803e87:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e8a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e94:	48                   	dec    %eax
  803e95:	89 c2                	mov    %eax,%edx
  803e97:	c1 e2 04             	shl    $0x4,%edx
  803e9a:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803ea0:	8b 12                	mov    (%edx),%edx
  803ea2:	42                   	inc    %edx
  803ea3:	c1 e0 04             	shl    $0x4,%eax
  803ea6:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803eab:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803ead:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803eb1:	75 14                	jne    803ec7 <alloc_block+0x35b>
  803eb3:	83 ec 04             	sub    $0x4,%esp
  803eb6:	68 e8 55 80 00       	push   $0x8055e8
  803ebb:	6a 6a                	push   $0x6a
  803ebd:	68 0b 56 80 00       	push   $0x80560b
  803ec2:	e8 ec dc ff ff       	call   801bb3 <_panic>
  803ec7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803eca:	48                   	dec    %eax
  803ecb:	c1 e0 04             	shl    $0x4,%eax
  803ece:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ed3:	8b 10                	mov    (%eax),%edx
  803ed5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ed8:	89 50 02             	mov    %edx,0x2(%eax)
  803edb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ede:	8b 40 02             	mov    0x2(%eax),%eax
  803ee1:	85 c0                	test   %eax,%eax
  803ee3:	74 16                	je     803efb <alloc_block+0x38f>
  803ee5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ee8:	48                   	dec    %eax
  803ee9:	c1 e0 04             	shl    $0x4,%eax
  803eec:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ef1:	8b 00                	mov    (%eax),%eax
  803ef3:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803ef6:	89 50 06             	mov    %edx,0x6(%eax)
  803ef9:	eb 12                	jmp    803f0d <alloc_block+0x3a1>
  803efb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803efe:	48                   	dec    %eax
  803eff:	c1 e0 04             	shl    $0x4,%eax
  803f02:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  803f08:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f0b:	89 02                	mov    %eax,(%edx)
  803f0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f10:	48                   	dec    %eax
  803f11:	c1 e0 04             	shl    $0x4,%eax
  803f14:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  803f1a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f1d:	89 02                	mov    %eax,(%edx)
  803f1f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f22:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f29:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f2c:	48                   	dec    %eax
  803f2d:	89 c2                	mov    %eax,%edx
  803f2f:	c1 e2 04             	shl    $0x4,%edx
  803f32:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  803f38:	8b 12                	mov    (%edx),%edx
  803f3a:	42                   	inc    %edx
  803f3b:	c1 e0 04             	shl    $0x4,%eax
  803f3e:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f43:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803f45:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803f48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f4b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803f4e:	0f 87 c5 fd ff ff    	ja     803d19 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803f54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f57:	c1 e0 04             	shl    $0x4,%eax
  803f5a:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803f5f:	8b 00                	mov    (%eax),%eax
  803f61:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803f64:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803f68:	75 14                	jne    803f7e <alloc_block+0x412>
  803f6a:	83 ec 04             	sub    $0x4,%esp
  803f6d:	68 23 56 80 00       	push   $0x805623
  803f72:	6a 6e                	push   $0x6e
  803f74:	68 0b 56 80 00       	push   $0x80560b
  803f79:	e8 35 dc ff ff       	call   801bb3 <_panic>
  803f7e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f81:	8b 40 02             	mov    0x2(%eax),%eax
  803f84:	85 c0                	test   %eax,%eax
  803f86:	74 11                	je     803f99 <alloc_block+0x42d>
  803f88:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f8b:	8b 40 02             	mov    0x2(%eax),%eax
  803f8e:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803f91:	8b 52 06             	mov    0x6(%edx),%edx
  803f94:	89 50 06             	mov    %edx,0x6(%eax)
  803f97:	eb 14                	jmp    803fad <alloc_block+0x441>
  803f99:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f9c:	8b 40 06             	mov    0x6(%eax),%eax
  803f9f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803fa2:	c1 e2 04             	shl    $0x4,%edx
  803fa5:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  803fab:	89 02                	mov    %eax,(%edx)
  803fad:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fb0:	8b 40 06             	mov    0x6(%eax),%eax
  803fb3:	85 c0                	test   %eax,%eax
  803fb5:	74 11                	je     803fc8 <alloc_block+0x45c>
  803fb7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fba:	8b 40 06             	mov    0x6(%eax),%eax
  803fbd:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803fc0:	8b 52 02             	mov    0x2(%edx),%edx
  803fc3:	89 50 02             	mov    %edx,0x2(%eax)
  803fc6:	eb 14                	jmp    803fdc <alloc_block+0x470>
  803fc8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fcb:	8b 40 02             	mov    0x2(%eax),%eax
  803fce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803fd1:	c1 e2 04             	shl    $0x4,%edx
  803fd4:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  803fda:	89 02                	mov    %eax,(%edx)
  803fdc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fdf:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803fe6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fe9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ff0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ff3:	c1 e0 04             	shl    $0x4,%eax
  803ff6:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803ffb:	8b 00                	mov    (%eax),%eax
  803ffd:	8d 50 ff             	lea    -0x1(%eax),%edx
  804000:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804003:	c1 e0 04             	shl    $0x4,%eax
  804006:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80400b:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80400d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804010:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804014:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804017:	83 c0 0a             	add    $0xa,%eax
  80401a:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80401d:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804020:	c9                   	leave  
  804021:	c3                   	ret    

00804022 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804022:	55                   	push   %ebp
  804023:	89 e5                	mov    %esp,%ebp
  804025:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804028:	8b 45 08             	mov    0x8(%ebp),%eax
  80402b:	83 e8 0a             	sub    $0xa,%eax
  80402e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804031:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804034:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804037:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80403a:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80403e:	e9 1a 01 00 00       	jmp    80415d <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804043:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804046:	83 c0 0a             	add    $0xa,%eax
  804049:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80404c:	ff 75 ec             	pushl  -0x14(%ebp)
  80404f:	e8 e8 fa ff ff       	call   803b3c <get_block_size>
  804054:	83 c4 04             	add    $0x4,%esp
  804057:	33 45 f4             	xor    -0xc(%ebp),%eax
  80405a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80405d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804060:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804063:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804066:	8a 40 01             	mov    0x1(%eax),%al
  804069:	3c 01                	cmp    $0x1,%al
  80406b:	0f 85 f9 00 00 00    	jne    80416a <free_block+0x148>
  804071:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804074:	8a 10                	mov    (%eax),%dl
  804076:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804079:	8a 00                	mov    (%eax),%al
  80407b:	38 c2                	cmp    %al,%dl
  80407d:	0f 85 e7 00 00 00    	jne    80416a <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804083:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804086:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804089:	73 06                	jae    804091 <free_block+0x6f>
  80408b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80408e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804091:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804095:	75 17                	jne    8040ae <free_block+0x8c>
  804097:	83 ec 04             	sub    $0x4,%esp
  80409a:	68 23 56 80 00       	push   $0x805623
  80409f:	68 83 00 00 00       	push   $0x83
  8040a4:	68 0b 56 80 00       	push   $0x80560b
  8040a9:	e8 05 db ff ff       	call   801bb3 <_panic>
  8040ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040b1:	8b 40 02             	mov    0x2(%eax),%eax
  8040b4:	85 c0                	test   %eax,%eax
  8040b6:	74 11                	je     8040c9 <free_block+0xa7>
  8040b8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040bb:	8b 40 02             	mov    0x2(%eax),%eax
  8040be:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040c1:	8b 52 06             	mov    0x6(%edx),%edx
  8040c4:	89 50 06             	mov    %edx,0x6(%eax)
  8040c7:	eb 19                	jmp    8040e2 <free_block+0xc0>
  8040c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040cc:	8a 00                	mov    (%eax),%al
  8040ce:	0f b6 d0             	movzbl %al,%edx
  8040d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040d4:	8b 40 06             	mov    0x6(%eax),%eax
  8040d7:	c1 e2 04             	shl    $0x4,%edx
  8040da:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
  8040e0:	89 02                	mov    %eax,(%edx)
  8040e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040e5:	8b 40 06             	mov    0x6(%eax),%eax
  8040e8:	85 c0                	test   %eax,%eax
  8040ea:	74 11                	je     8040fd <free_block+0xdb>
  8040ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ef:	8b 40 06             	mov    0x6(%eax),%eax
  8040f2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040f5:	8b 52 02             	mov    0x2(%edx),%edx
  8040f8:	89 50 02             	mov    %edx,0x2(%eax)
  8040fb:	eb 19                	jmp    804116 <free_block+0xf4>
  8040fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804100:	8a 00                	mov    (%eax),%al
  804102:	0f b6 d0             	movzbl %al,%edx
  804105:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804108:	8b 40 02             	mov    0x2(%eax),%eax
  80410b:	c1 e2 04             	shl    $0x4,%edx
  80410e:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  804114:	89 02                	mov    %eax,(%edx)
  804116:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804119:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804120:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804123:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80412a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80412d:	8a 00                	mov    (%eax),%al
  80412f:	0f b6 c0             	movzbl %al,%eax
  804132:	89 c2                	mov    %eax,%edx
  804134:	c1 e2 04             	shl    $0x4,%edx
  804137:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80413d:	8b 12                	mov    (%edx),%edx
  80413f:	4a                   	dec    %edx
  804140:	c1 e0 04             	shl    $0x4,%eax
  804143:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804148:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80414a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80414d:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  804150:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804153:	8a 00                	mov    (%eax),%al
  804155:	8d 50 01             	lea    0x1(%eax),%edx
  804158:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80415b:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80415d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804160:	8a 00                	mov    (%eax),%al
  804162:	3c 0b                	cmp    $0xb,%al
  804164:	0f 86 d9 fe ff ff    	jbe    804043 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80416a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80416d:	8a 00                	mov    (%eax),%al
  80416f:	3c 0b                	cmp    $0xb,%al
  804171:	76 1c                	jbe    80418f <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804173:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804176:	83 c0 0a             	add    $0xa,%eax
  804179:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80417c:	83 ec 0c             	sub    $0xc,%esp
  80417f:	ff 75 e0             	pushl  -0x20(%ebp)
  804182:	e8 b9 ed ff ff       	call   802f40 <delete_buddy_space>
  804187:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80418a:	e9 af 00 00 00       	jmp    80423e <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80418f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804193:	75 17                	jne    8041ac <free_block+0x18a>
  804195:	83 ec 04             	sub    $0x4,%esp
  804198:	68 e8 55 80 00       	push   $0x8055e8
  80419d:	68 8d 00 00 00       	push   $0x8d
  8041a2:	68 0b 56 80 00       	push   $0x80560b
  8041a7:	e8 07 da ff ff       	call   801bb3 <_panic>
  8041ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041af:	8a 00                	mov    (%eax),%al
  8041b1:	0f b6 c0             	movzbl %al,%eax
  8041b4:	c1 e0 04             	shl    $0x4,%eax
  8041b7:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041bc:	8b 10                	mov    (%eax),%edx
  8041be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041c1:	89 50 02             	mov    %edx,0x2(%eax)
  8041c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041c7:	8b 40 02             	mov    0x2(%eax),%eax
  8041ca:	85 c0                	test   %eax,%eax
  8041cc:	74 1a                	je     8041e8 <free_block+0x1c6>
  8041ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041d1:	8a 00                	mov    (%eax),%al
  8041d3:	0f b6 c0             	movzbl %al,%eax
  8041d6:	c1 e0 04             	shl    $0x4,%eax
  8041d9:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8041de:	8b 00                	mov    (%eax),%eax
  8041e0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8041e3:	89 50 06             	mov    %edx,0x6(%eax)
  8041e6:	eb 16                	jmp    8041fe <free_block+0x1dc>
  8041e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041eb:	8a 00                	mov    (%eax),%al
  8041ed:	0f b6 c0             	movzbl %al,%eax
  8041f0:	c1 e0 04             	shl    $0x4,%eax
  8041f3:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  8041f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041fc:	89 02                	mov    %eax,(%edx)
  8041fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804201:	8a 00                	mov    (%eax),%al
  804203:	0f b6 c0             	movzbl %al,%eax
  804206:	c1 e0 04             	shl    $0x4,%eax
  804209:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  80420f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804212:	89 02                	mov    %eax,(%edx)
  804214:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804217:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80421e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804221:	8a 00                	mov    (%eax),%al
  804223:	0f b6 c0             	movzbl %al,%eax
  804226:	89 c2                	mov    %eax,%edx
  804228:	c1 e2 04             	shl    $0x4,%edx
  80422b:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804231:	8b 12                	mov    (%edx),%edx
  804233:	42                   	inc    %edx
  804234:	c1 e0 04             	shl    $0x4,%eax
  804237:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  80423c:	89 10                	mov    %edx,(%eax)
}
  80423e:	90                   	nop
  80423f:	c9                   	leave  
  804240:	c3                   	ret    

00804241 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804241:	55                   	push   %ebp
  804242:	89 e5                	mov    %esp,%ebp
  804244:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804247:	83 ec 04             	sub    $0x4,%esp
  80424a:	68 44 56 80 00       	push   $0x805644
  80424f:	68 9c 00 00 00       	push   $0x9c
  804254:	68 0b 56 80 00       	push   $0x80560b
  804259:	e8 55 d9 ff ff       	call   801bb3 <_panic>
  80425e:	66 90                	xchg   %ax,%ax

00804260 <__udivdi3>:
  804260:	55                   	push   %ebp
  804261:	57                   	push   %edi
  804262:	56                   	push   %esi
  804263:	53                   	push   %ebx
  804264:	83 ec 1c             	sub    $0x1c,%esp
  804267:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80426b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80426f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804273:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804277:	89 ca                	mov    %ecx,%edx
  804279:	89 f8                	mov    %edi,%eax
  80427b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80427f:	85 f6                	test   %esi,%esi
  804281:	75 2d                	jne    8042b0 <__udivdi3+0x50>
  804283:	39 cf                	cmp    %ecx,%edi
  804285:	77 65                	ja     8042ec <__udivdi3+0x8c>
  804287:	89 fd                	mov    %edi,%ebp
  804289:	85 ff                	test   %edi,%edi
  80428b:	75 0b                	jne    804298 <__udivdi3+0x38>
  80428d:	b8 01 00 00 00       	mov    $0x1,%eax
  804292:	31 d2                	xor    %edx,%edx
  804294:	f7 f7                	div    %edi
  804296:	89 c5                	mov    %eax,%ebp
  804298:	31 d2                	xor    %edx,%edx
  80429a:	89 c8                	mov    %ecx,%eax
  80429c:	f7 f5                	div    %ebp
  80429e:	89 c1                	mov    %eax,%ecx
  8042a0:	89 d8                	mov    %ebx,%eax
  8042a2:	f7 f5                	div    %ebp
  8042a4:	89 cf                	mov    %ecx,%edi
  8042a6:	89 fa                	mov    %edi,%edx
  8042a8:	83 c4 1c             	add    $0x1c,%esp
  8042ab:	5b                   	pop    %ebx
  8042ac:	5e                   	pop    %esi
  8042ad:	5f                   	pop    %edi
  8042ae:	5d                   	pop    %ebp
  8042af:	c3                   	ret    
  8042b0:	39 ce                	cmp    %ecx,%esi
  8042b2:	77 28                	ja     8042dc <__udivdi3+0x7c>
  8042b4:	0f bd fe             	bsr    %esi,%edi
  8042b7:	83 f7 1f             	xor    $0x1f,%edi
  8042ba:	75 40                	jne    8042fc <__udivdi3+0x9c>
  8042bc:	39 ce                	cmp    %ecx,%esi
  8042be:	72 0a                	jb     8042ca <__udivdi3+0x6a>
  8042c0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8042c4:	0f 87 9e 00 00 00    	ja     804368 <__udivdi3+0x108>
  8042ca:	b8 01 00 00 00       	mov    $0x1,%eax
  8042cf:	89 fa                	mov    %edi,%edx
  8042d1:	83 c4 1c             	add    $0x1c,%esp
  8042d4:	5b                   	pop    %ebx
  8042d5:	5e                   	pop    %esi
  8042d6:	5f                   	pop    %edi
  8042d7:	5d                   	pop    %ebp
  8042d8:	c3                   	ret    
  8042d9:	8d 76 00             	lea    0x0(%esi),%esi
  8042dc:	31 ff                	xor    %edi,%edi
  8042de:	31 c0                	xor    %eax,%eax
  8042e0:	89 fa                	mov    %edi,%edx
  8042e2:	83 c4 1c             	add    $0x1c,%esp
  8042e5:	5b                   	pop    %ebx
  8042e6:	5e                   	pop    %esi
  8042e7:	5f                   	pop    %edi
  8042e8:	5d                   	pop    %ebp
  8042e9:	c3                   	ret    
  8042ea:	66 90                	xchg   %ax,%ax
  8042ec:	89 d8                	mov    %ebx,%eax
  8042ee:	f7 f7                	div    %edi
  8042f0:	31 ff                	xor    %edi,%edi
  8042f2:	89 fa                	mov    %edi,%edx
  8042f4:	83 c4 1c             	add    $0x1c,%esp
  8042f7:	5b                   	pop    %ebx
  8042f8:	5e                   	pop    %esi
  8042f9:	5f                   	pop    %edi
  8042fa:	5d                   	pop    %ebp
  8042fb:	c3                   	ret    
  8042fc:	bd 20 00 00 00       	mov    $0x20,%ebp
  804301:	89 eb                	mov    %ebp,%ebx
  804303:	29 fb                	sub    %edi,%ebx
  804305:	89 f9                	mov    %edi,%ecx
  804307:	d3 e6                	shl    %cl,%esi
  804309:	89 c5                	mov    %eax,%ebp
  80430b:	88 d9                	mov    %bl,%cl
  80430d:	d3 ed                	shr    %cl,%ebp
  80430f:	89 e9                	mov    %ebp,%ecx
  804311:	09 f1                	or     %esi,%ecx
  804313:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804317:	89 f9                	mov    %edi,%ecx
  804319:	d3 e0                	shl    %cl,%eax
  80431b:	89 c5                	mov    %eax,%ebp
  80431d:	89 d6                	mov    %edx,%esi
  80431f:	88 d9                	mov    %bl,%cl
  804321:	d3 ee                	shr    %cl,%esi
  804323:	89 f9                	mov    %edi,%ecx
  804325:	d3 e2                	shl    %cl,%edx
  804327:	8b 44 24 08          	mov    0x8(%esp),%eax
  80432b:	88 d9                	mov    %bl,%cl
  80432d:	d3 e8                	shr    %cl,%eax
  80432f:	09 c2                	or     %eax,%edx
  804331:	89 d0                	mov    %edx,%eax
  804333:	89 f2                	mov    %esi,%edx
  804335:	f7 74 24 0c          	divl   0xc(%esp)
  804339:	89 d6                	mov    %edx,%esi
  80433b:	89 c3                	mov    %eax,%ebx
  80433d:	f7 e5                	mul    %ebp
  80433f:	39 d6                	cmp    %edx,%esi
  804341:	72 19                	jb     80435c <__udivdi3+0xfc>
  804343:	74 0b                	je     804350 <__udivdi3+0xf0>
  804345:	89 d8                	mov    %ebx,%eax
  804347:	31 ff                	xor    %edi,%edi
  804349:	e9 58 ff ff ff       	jmp    8042a6 <__udivdi3+0x46>
  80434e:	66 90                	xchg   %ax,%ax
  804350:	8b 54 24 08          	mov    0x8(%esp),%edx
  804354:	89 f9                	mov    %edi,%ecx
  804356:	d3 e2                	shl    %cl,%edx
  804358:	39 c2                	cmp    %eax,%edx
  80435a:	73 e9                	jae    804345 <__udivdi3+0xe5>
  80435c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80435f:	31 ff                	xor    %edi,%edi
  804361:	e9 40 ff ff ff       	jmp    8042a6 <__udivdi3+0x46>
  804366:	66 90                	xchg   %ax,%ax
  804368:	31 c0                	xor    %eax,%eax
  80436a:	e9 37 ff ff ff       	jmp    8042a6 <__udivdi3+0x46>
  80436f:	90                   	nop

00804370 <__umoddi3>:
  804370:	55                   	push   %ebp
  804371:	57                   	push   %edi
  804372:	56                   	push   %esi
  804373:	53                   	push   %ebx
  804374:	83 ec 1c             	sub    $0x1c,%esp
  804377:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80437b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80437f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804383:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804387:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80438b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80438f:	89 f3                	mov    %esi,%ebx
  804391:	89 fa                	mov    %edi,%edx
  804393:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804397:	89 34 24             	mov    %esi,(%esp)
  80439a:	85 c0                	test   %eax,%eax
  80439c:	75 1a                	jne    8043b8 <__umoddi3+0x48>
  80439e:	39 f7                	cmp    %esi,%edi
  8043a0:	0f 86 a2 00 00 00    	jbe    804448 <__umoddi3+0xd8>
  8043a6:	89 c8                	mov    %ecx,%eax
  8043a8:	89 f2                	mov    %esi,%edx
  8043aa:	f7 f7                	div    %edi
  8043ac:	89 d0                	mov    %edx,%eax
  8043ae:	31 d2                	xor    %edx,%edx
  8043b0:	83 c4 1c             	add    $0x1c,%esp
  8043b3:	5b                   	pop    %ebx
  8043b4:	5e                   	pop    %esi
  8043b5:	5f                   	pop    %edi
  8043b6:	5d                   	pop    %ebp
  8043b7:	c3                   	ret    
  8043b8:	39 f0                	cmp    %esi,%eax
  8043ba:	0f 87 ac 00 00 00    	ja     80446c <__umoddi3+0xfc>
  8043c0:	0f bd e8             	bsr    %eax,%ebp
  8043c3:	83 f5 1f             	xor    $0x1f,%ebp
  8043c6:	0f 84 ac 00 00 00    	je     804478 <__umoddi3+0x108>
  8043cc:	bf 20 00 00 00       	mov    $0x20,%edi
  8043d1:	29 ef                	sub    %ebp,%edi
  8043d3:	89 fe                	mov    %edi,%esi
  8043d5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8043d9:	89 e9                	mov    %ebp,%ecx
  8043db:	d3 e0                	shl    %cl,%eax
  8043dd:	89 d7                	mov    %edx,%edi
  8043df:	89 f1                	mov    %esi,%ecx
  8043e1:	d3 ef                	shr    %cl,%edi
  8043e3:	09 c7                	or     %eax,%edi
  8043e5:	89 e9                	mov    %ebp,%ecx
  8043e7:	d3 e2                	shl    %cl,%edx
  8043e9:	89 14 24             	mov    %edx,(%esp)
  8043ec:	89 d8                	mov    %ebx,%eax
  8043ee:	d3 e0                	shl    %cl,%eax
  8043f0:	89 c2                	mov    %eax,%edx
  8043f2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8043f6:	d3 e0                	shl    %cl,%eax
  8043f8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8043fc:	8b 44 24 08          	mov    0x8(%esp),%eax
  804400:	89 f1                	mov    %esi,%ecx
  804402:	d3 e8                	shr    %cl,%eax
  804404:	09 d0                	or     %edx,%eax
  804406:	d3 eb                	shr    %cl,%ebx
  804408:	89 da                	mov    %ebx,%edx
  80440a:	f7 f7                	div    %edi
  80440c:	89 d3                	mov    %edx,%ebx
  80440e:	f7 24 24             	mull   (%esp)
  804411:	89 c6                	mov    %eax,%esi
  804413:	89 d1                	mov    %edx,%ecx
  804415:	39 d3                	cmp    %edx,%ebx
  804417:	0f 82 87 00 00 00    	jb     8044a4 <__umoddi3+0x134>
  80441d:	0f 84 91 00 00 00    	je     8044b4 <__umoddi3+0x144>
  804423:	8b 54 24 04          	mov    0x4(%esp),%edx
  804427:	29 f2                	sub    %esi,%edx
  804429:	19 cb                	sbb    %ecx,%ebx
  80442b:	89 d8                	mov    %ebx,%eax
  80442d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804431:	d3 e0                	shl    %cl,%eax
  804433:	89 e9                	mov    %ebp,%ecx
  804435:	d3 ea                	shr    %cl,%edx
  804437:	09 d0                	or     %edx,%eax
  804439:	89 e9                	mov    %ebp,%ecx
  80443b:	d3 eb                	shr    %cl,%ebx
  80443d:	89 da                	mov    %ebx,%edx
  80443f:	83 c4 1c             	add    $0x1c,%esp
  804442:	5b                   	pop    %ebx
  804443:	5e                   	pop    %esi
  804444:	5f                   	pop    %edi
  804445:	5d                   	pop    %ebp
  804446:	c3                   	ret    
  804447:	90                   	nop
  804448:	89 fd                	mov    %edi,%ebp
  80444a:	85 ff                	test   %edi,%edi
  80444c:	75 0b                	jne    804459 <__umoddi3+0xe9>
  80444e:	b8 01 00 00 00       	mov    $0x1,%eax
  804453:	31 d2                	xor    %edx,%edx
  804455:	f7 f7                	div    %edi
  804457:	89 c5                	mov    %eax,%ebp
  804459:	89 f0                	mov    %esi,%eax
  80445b:	31 d2                	xor    %edx,%edx
  80445d:	f7 f5                	div    %ebp
  80445f:	89 c8                	mov    %ecx,%eax
  804461:	f7 f5                	div    %ebp
  804463:	89 d0                	mov    %edx,%eax
  804465:	e9 44 ff ff ff       	jmp    8043ae <__umoddi3+0x3e>
  80446a:	66 90                	xchg   %ax,%ax
  80446c:	89 c8                	mov    %ecx,%eax
  80446e:	89 f2                	mov    %esi,%edx
  804470:	83 c4 1c             	add    $0x1c,%esp
  804473:	5b                   	pop    %ebx
  804474:	5e                   	pop    %esi
  804475:	5f                   	pop    %edi
  804476:	5d                   	pop    %ebp
  804477:	c3                   	ret    
  804478:	3b 04 24             	cmp    (%esp),%eax
  80447b:	72 06                	jb     804483 <__umoddi3+0x113>
  80447d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804481:	77 0f                	ja     804492 <__umoddi3+0x122>
  804483:	89 f2                	mov    %esi,%edx
  804485:	29 f9                	sub    %edi,%ecx
  804487:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80448b:	89 14 24             	mov    %edx,(%esp)
  80448e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804492:	8b 44 24 04          	mov    0x4(%esp),%eax
  804496:	8b 14 24             	mov    (%esp),%edx
  804499:	83 c4 1c             	add    $0x1c,%esp
  80449c:	5b                   	pop    %ebx
  80449d:	5e                   	pop    %esi
  80449e:	5f                   	pop    %edi
  80449f:	5d                   	pop    %ebp
  8044a0:	c3                   	ret    
  8044a1:	8d 76 00             	lea    0x0(%esi),%esi
  8044a4:	2b 04 24             	sub    (%esp),%eax
  8044a7:	19 fa                	sbb    %edi,%edx
  8044a9:	89 d1                	mov    %edx,%ecx
  8044ab:	89 c6                	mov    %eax,%esi
  8044ad:	e9 71 ff ff ff       	jmp    804423 <__umoddi3+0xb3>
  8044b2:	66 90                	xchg   %ax,%ax
  8044b4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8044b8:	72 ea                	jb     8044a4 <__umoddi3+0x134>
  8044ba:	89 d9                	mov    %ebx,%ecx
  8044bc:	e9 62 ff ff ff       	jmp    804423 <__umoddi3+0xb3>
