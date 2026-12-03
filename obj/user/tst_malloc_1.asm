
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
  800067:	e8 f1 35 00 00       	call   80365d <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 34 36 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 ab 2e 00 00       	call   802f72 <malloc>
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
  8000df:	e8 79 35 00 00       	call   80365d <sys_calculate_free_frames>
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
  80012c:	e8 7c 1d 00 00       	call   801ead <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 6f 35 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 45 80 00       	push   $0x80455c
  800150:	6a 0c                	push   $0xc
  800152:	e8 56 1d 00 00       	call   801ead <cprintf_colored>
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
  800174:	e8 e4 34 00 00       	call   80365d <sys_calculate_free_frames>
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
  8001b9:	e8 9f 34 00 00       	call   80365d <sys_calculate_free_frames>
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
  8001ff:	e8 a9 1c 00 00       	call   801ead <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 9c 34 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 60 46 80 00       	push   $0x804660
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 7c 1c 00 00       	call   801ead <cprintf_colored>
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
  800270:	e8 73 37 00 00       	call   8039e8 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 46 80 00       	push   $0x8046d8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 17 1c 00 00       	call   801ead <cprintf_colored>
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
  8002ae:	e8 aa 33 00 00       	call   80365d <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 ed 33 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 e7 2e 00 00       	call   8031b8 <free>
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
  8002fc:	e8 a7 33 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 47 80 00       	push   $0x804710
  800318:	6a 0c                	push   $0xc
  80031a:	e8 8e 1b 00 00       	call   801ead <cprintf_colored>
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
  8003bb:	e8 ed 1a 00 00       	call   801ead <cprintf_colored>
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
  8003d8:	e8 0b 36 00 00       	call   8039e8 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 98 47 80 00       	push   $0x804798
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 af 1a 00 00       	call   801ead <cprintf_colored>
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
  80041b:	e8 8d 1a 00 00       	call   801ead <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 45 2b 00 00       	call   802f72 <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 48 62 94 00 00 	movl   $0x1000,0x946248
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
  800480:	e8 28 1a 00 00       	call   801ead <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 50 62 94 00 00 	movl   $0x0,0x946250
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
  8004e4:	a1 48 62 94 00       	mov    0x946248,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 50 62 94 00       	mov    0x946250,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 50 62 94 00       	mov    0x946250,%eax
  800516:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 50 62 94 00       	mov    0x946250,%eax
  80052e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800535:	a1 50 62 94 00       	mov    0x946250,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 4c 48 80 00       	push   $0x80484c
  800547:	6a 0c                	push   $0xc
  800549:	e8 5f 19 00 00       	call   801ead <cprintf_colored>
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
  800562:	c7 05 50 62 94 00 01 	movl   $0x1,0x946250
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
  8005be:	a1 48 62 94 00       	mov    0x946248,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 50 62 94 00       	mov    0x946250,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 50 62 94 00       	mov    0x946250,%eax
  8005f0:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 50 62 94 00       	mov    0x946250,%eax
  800608:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80060f:	a1 50 62 94 00       	mov    0x946250,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 4c 48 80 00       	push   $0x80484c
  800621:	6a 0c                	push   $0xc
  800623:	e8 85 18 00 00       	call   801ead <cprintf_colored>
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
  80063c:	c7 05 50 62 94 00 02 	movl   $0x2,0x946250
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
  800698:	a1 48 62 94 00       	mov    0x946248,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 50 62 94 00       	mov    0x946250,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 50 62 94 00       	mov    0x946250,%eax
  8006ca:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 50 62 94 00       	mov    0x946250,%eax
  8006e2:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8006e9:	a1 50 62 94 00       	mov    0x946250,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 4c 48 80 00       	push   $0x80484c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 ab 17 00 00       	call   801ead <cprintf_colored>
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
  800716:	c7 05 50 62 94 00 03 	movl   $0x3,0x946250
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
  800772:	a1 48 62 94 00       	mov    0x946248,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 50 62 94 00       	mov    0x946250,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 50 62 94 00       	mov    0x946250,%eax
  8007a4:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 50 62 94 00       	mov    0x946250,%eax
  8007bc:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8007c3:	a1 50 62 94 00       	mov    0x946250,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 4c 48 80 00       	push   $0x80484c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 d1 16 00 00       	call   801ead <cprintf_colored>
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
  8007f0:	c7 05 50 62 94 00 04 	movl   $0x4,0x946250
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
  80084c:	a1 48 62 94 00       	mov    0x946248,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 50 62 94 00       	mov    0x946250,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 50 62 94 00       	mov    0x946250,%eax
  80087e:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 50 62 94 00       	mov    0x946250,%eax
  800896:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80089d:	a1 50 62 94 00       	mov    0x946250,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 4c 48 80 00       	push   $0x80484c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 f7 15 00 00       	call   801ead <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 50 62 94 00 05 	movl   $0x5,0x946250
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
  800926:	a1 48 62 94 00       	mov    0x946248,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 50 62 94 00       	mov    0x946250,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 50 62 94 00       	mov    0x946250,%eax
  800958:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 50 62 94 00       	mov    0x946250,%eax
  800970:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800977:	a1 50 62 94 00       	mov    0x946250,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 4c 48 80 00       	push   $0x80484c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 1d 15 00 00       	call   801ead <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 50 62 94 00 06 	movl   $0x6,0x946250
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
  800a24:	a1 48 62 94 00       	mov    0x946248,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 50 62 94 00       	mov    0x946250,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 50 62 94 00       	mov    0x946250,%eax
  800a56:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 50 62 94 00       	mov    0x946250,%eax
  800a6e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800a75:	a1 50 62 94 00       	mov    0x946250,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 4c 48 80 00       	push   $0x80484c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 1f 14 00 00       	call   801ead <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 50 62 94 00 07 	movl   $0x7,0x946250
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
  800b22:	a1 48 62 94 00       	mov    0x946248,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 50 62 94 00       	mov    0x946250,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 50 62 94 00       	mov    0x946250,%eax
  800b54:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 50 62 94 00       	mov    0x946250,%eax
  800b6c:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800b73:	a1 50 62 94 00       	mov    0x946250,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 4c 48 80 00       	push   $0x80484c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 21 13 00 00       	call   801ead <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 50 62 94 00 08 	movl   $0x8,0x946250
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
  800c20:	a1 48 62 94 00       	mov    0x946248,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 50 62 94 00       	mov    0x946250,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 50 62 94 00       	mov    0x946250,%eax
  800c52:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 50 62 94 00       	mov    0x946250,%eax
  800c6a:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800c71:	a1 50 62 94 00       	mov    0x946250,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 4c 48 80 00       	push   $0x80484c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 23 12 00 00       	call   801ead <cprintf_colored>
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
  800c9e:	c7 05 50 62 94 00 09 	movl   $0x9,0x946250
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
  800d1e:	a1 48 62 94 00       	mov    0x946248,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 50 62 94 00       	mov    0x946250,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 50 62 94 00       	mov    0x946250,%eax
  800d50:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 50 62 94 00       	mov    0x946250,%eax
  800d68:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800d6f:	a1 50 62 94 00       	mov    0x946250,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 4c 48 80 00       	push   $0x80484c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 25 11 00 00       	call   801ead <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 50 62 94 00 0a 	movl   $0xa,0x946250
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
  800e0b:	a1 48 62 94 00       	mov    0x946248,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 50 62 94 00       	mov    0x946250,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 50 62 94 00       	mov    0x946250,%eax
  800e3d:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 50 62 94 00       	mov    0x946250,%eax
  800e55:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800e5c:	a1 50 62 94 00       	mov    0x946250,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 4c 48 80 00       	push   $0x80484c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 38 10 00 00       	call   801ead <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 50 62 94 00 0b 	movl   $0xb,0x946250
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
  800ef8:	a1 48 62 94 00       	mov    0x946248,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 50 62 94 00       	mov    0x946250,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 50 62 94 00       	mov    0x946250,%eax
  800f2a:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 50 62 94 00       	mov    0x946250,%eax
  800f42:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800f49:	a1 50 62 94 00       	mov    0x946250,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 4c 48 80 00       	push   $0x80484c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 4b 0f 00 00       	call   801ead <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 50 62 94 00 0c 	movl   $0xc,0x946250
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
  800fe5:	a1 48 62 94 00       	mov    0x946248,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 50 62 94 00       	mov    0x946250,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 50 62 94 00       	mov    0x946250,%eax
  801017:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 50 62 94 00       	mov    0x946250,%eax
  80102f:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  801036:	a1 50 62 94 00       	mov    0x946250,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 4c 48 80 00       	push   $0x80484c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 5e 0e 00 00       	call   801ead <cprintf_colored>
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
  80106d:	e8 3b 0e 00 00       	call   801ead <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 d2 25 00 00       	call   80365d <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 12 26 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 48 62 94 00       	mov    0x946248,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d 50 62 94 00    	mov    0x946250,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 ac 1e 00 00       	call   802f72 <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 60 80 00 	mov    %eax,0x806020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 50 62 94 00       	mov    0x946250,%eax
  8010d5:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 50 62 94 00       	mov    0x946250,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 bc 48 80 00       	push   $0x8048bc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 b1 0d 00 00       	call   801ead <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 a4 25 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 48 80 00       	push   $0x8048f8
  801121:	6a 0c                	push   $0xc
  801123:	e8 85 0d 00 00       	call   801ead <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 2d 25 00 00       	call   80365d <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 49 80 00       	push   $0x804968
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 59 0d 00 00       	call   801ead <cprintf_colored>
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
  80117e:	e8 ef 1d 00 00       	call   802f72 <malloc>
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
  80122c:	e8 7c 0c 00 00       	call   801ead <cprintf_colored>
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
  801256:	e8 8d 27 00 00       	call   8039e8 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 4a 80 00       	push   $0x804a10
  801275:	6a 0c                	push   $0xc
  801277:	e8 31 0c 00 00       	call   801ead <cprintf_colored>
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
  801297:	e8 ab 14 00 00       	call   802747 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 a1 23 00 00       	call   80365d <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 e4 23 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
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
  8012ed:	e8 bb 0b 00 00       	call   801ead <cprintf_colored>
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
  801348:	e8 65 08 00 00       	call   801bb2 <_panic>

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
  8013a0:	e8 0d 08 00 00       	call   801bb2 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 4a 80 00       	push   $0x804ae8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 f9 0a 00 00       	call   801ead <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 bc 62 94 00       	mov    0x9462bc,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 ac 62 94 00       	mov    0x9462ac,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 40 4b 80 00       	push   $0x804b40
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 be 0a 00 00       	call   801ead <cprintf_colored>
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
  801427:	e8 81 0a 00 00       	call   801ead <cprintf_colored>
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
  8014a6:	e8 02 0a 00 00       	call   801ead <cprintf_colored>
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
  801561:	e8 47 09 00 00       	call   801ead <cprintf_colored>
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
  801605:	e8 a3 08 00 00       	call   801ead <cprintf_colored>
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
  801632:	e8 76 08 00 00       	call   801ead <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 5b 20 00 00       	call   8036a8 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 8c 4c 80 00       	push   $0x804c8c
  801667:	6a 0c                	push   $0xc
  801669:	e8 3f 08 00 00       	call   801ead <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 e4 1f 00 00       	call   80365d <sys_calculate_free_frames>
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
  8016d4:	e8 d4 07 00 00       	call   801ead <cprintf_colored>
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
  801707:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80170d:	a1 38 62 94 00       	mov    0x946238,%eax
  801712:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801718:	39 c2                	cmp    %eax,%edx
  80171a:	72 14                	jb     801730 <_main+0x42>
			panic("InitialWSError1: Please increase the WS size");
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	68 50 4d 80 00       	push   $0x804d50
  801724:	6a 1a                	push   $0x1a
  801726:	68 7d 4d 80 00       	push   $0x804d7d
  80172b:	e8 82 04 00 00       	call   801bb2 <_panic>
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
  801748:	e8 60 07 00 00       	call   801ead <cprintf_colored>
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
  8017b8:	e8 f0 06 00 00       	call   801ead <cprintf_colored>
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
  801800:	a1 50 62 94 00       	mov    0x946250,%eax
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
  801815:	a1 54 62 94 00       	mov    0x946254,%eax
  80181a:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80181d:	74 1f                	je     80183e <_main+0x150>
  80181f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801826:	a1 54 62 94 00       	mov    0x946254,%eax
  80182b:	50                   	push   %eax
  80182c:	ff 75 d0             	pushl  -0x30(%ebp)
  80182f:	68 d8 4d 80 00       	push   $0x804dd8
  801834:	6a 0c                	push   $0xc
  801836:	e8 72 06 00 00       	call   801ead <cprintf_colored>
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
  80186d:	e8 3b 06 00 00       	call   801ead <cprintf_colored>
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
  80190d:	e8 9b 05 00 00       	call   801ead <cprintf_colored>
  801912:	83 c4 20             	add    $0x20,%esp

	//3. Check Content
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
	cprintf_colored(TEXT_cyan,"%~\n3. Check Content [20%]\n");
	{
		for (int i = 0; i < allocIndex; ++i)
  801915:	ff 45 e4             	incl   -0x1c(%ebp)
  801918:	a1 50 62 94 00       	mov    0x946250,%eax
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
  801944:	e8 64 05 00 00       	call   801ead <cprintf_colored>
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
  80195e:	e8 c2 1e 00 00       	call   803825 <sys_getenvindex>
  801963:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801966:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801969:	89 d0                	mov    %edx,%eax
  80196b:	c1 e0 03             	shl    $0x3,%eax
  80196e:	01 d0                	add    %edx,%eax
  801970:	c1 e0 07             	shl    $0x7,%eax
  801973:	29 d0                	sub    %edx,%eax
  801975:	c1 e0 02             	shl    $0x2,%eax
  801978:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80197d:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801982:	a1 38 62 94 00       	mov    0x946238,%eax
  801987:	8a 40 10             	mov    0x10(%eax),%al
  80198a:	84 c0                	test   %al,%al
  80198c:	74 0d                	je     80199b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80198e:	a1 38 62 94 00       	mov    0x946238,%eax
  801993:	83 c0 10             	add    $0x10,%eax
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
  8019c3:	0f 84 b7 01 00 00    	je     801b80 <libmain+0x22e>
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
  801a07:	e8 19 20 00 00       	call   803a25 <sys_utilities>
  801a0c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801a0f:	e8 99 1b 00 00       	call   8035ad <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801a14:	83 ec 0c             	sub    $0xc,%esp
  801a17:	68 c0 4e 80 00       	push   $0x804ec0
  801a1c:	e8 5f 04 00 00       	call   801e80 <cprintf>
  801a21:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801a24:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a27:	85 c0                	test   %eax,%eax
  801a29:	74 58                	je     801a83 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801a2b:	e8 13 20 00 00       	call   803a43 <sys_get_optimal_num_faults>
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
  801a66:	e8 ba 1f 00 00       	call   803a25 <sys_utilities>
  801a6b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801a6e:	83 ec 08             	sub    $0x8,%esp
  801a71:	ff 75 dc             	pushl  -0x24(%ebp)
  801a74:	68 e8 4e 80 00       	push   $0x804ee8
  801a79:	e8 02 04 00 00       	call   801e80 <cprintf>
  801a7e:	83 c4 10             	add    $0x10,%esp
  801a81:	eb 59                	jmp    801adc <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801a83:	a1 38 62 94 00       	mov    0x946238,%eax
  801a88:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801a8e:	a1 38 62 94 00       	mov    0x946238,%eax
  801a93:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801a99:	83 ec 04             	sub    $0x4,%esp
  801a9c:	52                   	push   %edx
  801a9d:	50                   	push   %eax
  801a9e:	68 0c 4f 80 00       	push   $0x804f0c
  801aa3:	e8 d8 03 00 00       	call   801e80 <cprintf>
  801aa8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801aab:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab0:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801ab6:	a1 38 62 94 00       	mov    0x946238,%eax
  801abb:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801ac1:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801acc:	51                   	push   %ecx
  801acd:	52                   	push   %edx
  801ace:	50                   	push   %eax
  801acf:	68 34 4f 80 00       	push   $0x804f34
  801ad4:	e8 a7 03 00 00       	call   801e80 <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801adc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801ae7:	83 ec 08             	sub    $0x8,%esp
  801aea:	50                   	push   %eax
  801aeb:	68 8c 4f 80 00       	push   $0x804f8c
  801af0:	e8 8b 03 00 00       	call   801e80 <cprintf>
  801af5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801af8:	83 ec 0c             	sub    $0xc,%esp
  801afb:	68 a0 4f 80 00       	push   $0x804fa0
  801b00:	e8 7b 03 00 00       	call   801e80 <cprintf>
  801b05:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b08:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b0f:	eb 28                	jmp    801b39 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801b11:	a1 38 62 94 00       	mov    0x946238,%eax
  801b16:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b19:	81 c2 74 04 00 00    	add    $0x474,%edx
  801b1f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801b22:	83 ec 04             	sub    $0x4,%esp
  801b25:	50                   	push   %eax
  801b26:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b29:	68 b7 4f 80 00       	push   $0x804fb7
  801b2e:	e8 4d 03 00 00       	call   801e80 <cprintf>
  801b33:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b36:	ff 45 e4             	incl   -0x1c(%ebp)
  801b39:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801b3d:	7e d2                	jle    801b11 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801b3f:	83 ec 0c             	sub    $0xc,%esp
  801b42:	68 c6 4f 80 00       	push   $0x804fc6
  801b47:	e8 34 03 00 00       	call   801e80 <cprintf>
  801b4c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801b4f:	a1 38 62 94 00       	mov    0x946238,%eax
  801b54:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801b5a:	83 ec 08             	sub    $0x8,%esp
  801b5d:	50                   	push   %eax
  801b5e:	68 ca 4f 80 00       	push   $0x804fca
  801b63:	e8 18 03 00 00       	call   801e80 <cprintf>
  801b68:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801b6b:	83 ec 0c             	sub    $0xc,%esp
  801b6e:	68 c0 4e 80 00       	push   $0x804ec0
  801b73:	e8 08 03 00 00       	call   801e80 <cprintf>
  801b78:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801b7b:	e8 47 1a 00 00       	call   8035c7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801b80:	e8 1f 00 00 00       	call   801ba4 <exit>
}
  801b85:	90                   	nop
  801b86:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801b89:	5b                   	pop    %ebx
  801b8a:	5e                   	pop    %esi
  801b8b:	5f                   	pop    %edi
  801b8c:	5d                   	pop    %ebp
  801b8d:	c3                   	ret    

00801b8e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801b8e:	55                   	push   %ebp
  801b8f:	89 e5                	mov    %esp,%ebp
  801b91:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801b94:	83 ec 0c             	sub    $0xc,%esp
  801b97:	6a 00                	push   $0x0
  801b99:	e8 53 1c 00 00       	call   8037f1 <sys_destroy_env>
  801b9e:	83 c4 10             	add    $0x10,%esp
}
  801ba1:	90                   	nop
  801ba2:	c9                   	leave  
  801ba3:	c3                   	ret    

00801ba4 <exit>:

void
exit(void)
{
  801ba4:	55                   	push   %ebp
  801ba5:	89 e5                	mov    %esp,%ebp
  801ba7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801baa:	e8 a8 1c 00 00       	call   803857 <sys_exit_env>
}
  801baf:	90                   	nop
  801bb0:	c9                   	leave  
  801bb1:	c3                   	ret    

00801bb2 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
  801bb5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801bb8:	8d 45 10             	lea    0x10(%ebp),%eax
  801bbb:	83 c0 04             	add    $0x4,%eax
  801bbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801bc1:	a1 28 63 94 00       	mov    0x946328,%eax
  801bc6:	85 c0                	test   %eax,%eax
  801bc8:	74 16                	je     801be0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801bca:	a1 28 63 94 00       	mov    0x946328,%eax
  801bcf:	83 ec 08             	sub    $0x8,%esp
  801bd2:	50                   	push   %eax
  801bd3:	68 ac 50 80 00       	push   $0x8050ac
  801bd8:	e8 a3 02 00 00       	call   801e80 <cprintf>
  801bdd:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801be0:	a1 04 60 80 00       	mov    0x806004,%eax
  801be5:	83 ec 0c             	sub    $0xc,%esp
  801be8:	ff 75 0c             	pushl  0xc(%ebp)
  801beb:	ff 75 08             	pushl  0x8(%ebp)
  801bee:	50                   	push   %eax
  801bef:	68 b4 50 80 00       	push   $0x8050b4
  801bf4:	6a 74                	push   $0x74
  801bf6:	e8 b2 02 00 00       	call   801ead <cprintf_colored>
  801bfb:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801bfe:	8b 45 10             	mov    0x10(%ebp),%eax
  801c01:	83 ec 08             	sub    $0x8,%esp
  801c04:	ff 75 f4             	pushl  -0xc(%ebp)
  801c07:	50                   	push   %eax
  801c08:	e8 04 02 00 00       	call   801e11 <vcprintf>
  801c0d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801c10:	83 ec 08             	sub    $0x8,%esp
  801c13:	6a 00                	push   $0x0
  801c15:	68 dc 50 80 00       	push   $0x8050dc
  801c1a:	e8 f2 01 00 00       	call   801e11 <vcprintf>
  801c1f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801c22:	e8 7d ff ff ff       	call   801ba4 <exit>

	// should not return here
	while (1) ;
  801c27:	eb fe                	jmp    801c27 <_panic+0x75>

00801c29 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801c29:	55                   	push   %ebp
  801c2a:	89 e5                	mov    %esp,%ebp
  801c2c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801c2f:	a1 38 62 94 00       	mov    0x946238,%eax
  801c34:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c3d:	39 c2                	cmp    %eax,%edx
  801c3f:	74 14                	je     801c55 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801c41:	83 ec 04             	sub    $0x4,%esp
  801c44:	68 e0 50 80 00       	push   $0x8050e0
  801c49:	6a 26                	push   $0x26
  801c4b:	68 2c 51 80 00       	push   $0x80512c
  801c50:	e8 5d ff ff ff       	call   801bb2 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801c55:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801c5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c63:	e9 c5 00 00 00       	jmp    801d2d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801c68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c6b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c72:	8b 45 08             	mov    0x8(%ebp),%eax
  801c75:	01 d0                	add    %edx,%eax
  801c77:	8b 00                	mov    (%eax),%eax
  801c79:	85 c0                	test   %eax,%eax
  801c7b:	75 08                	jne    801c85 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801c7d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801c80:	e9 a5 00 00 00       	jmp    801d2a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801c85:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c8c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801c93:	eb 69                	jmp    801cfe <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801c95:	a1 38 62 94 00       	mov    0x946238,%eax
  801c9a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ca0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ca3:	89 d0                	mov    %edx,%eax
  801ca5:	01 c0                	add    %eax,%eax
  801ca7:	01 d0                	add    %edx,%eax
  801ca9:	c1 e0 03             	shl    $0x3,%eax
  801cac:	01 c8                	add    %ecx,%eax
  801cae:	8a 40 04             	mov    0x4(%eax),%al
  801cb1:	84 c0                	test   %al,%al
  801cb3:	75 46                	jne    801cfb <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cb5:	a1 38 62 94 00       	mov    0x946238,%eax
  801cba:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801cc0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801cc3:	89 d0                	mov    %edx,%eax
  801cc5:	01 c0                	add    %eax,%eax
  801cc7:	01 d0                	add    %edx,%eax
  801cc9:	c1 e0 03             	shl    $0x3,%eax
  801ccc:	01 c8                	add    %ecx,%eax
  801cce:	8b 00                	mov    (%eax),%eax
  801cd0:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801cd3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cd6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cdb:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801cdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ce0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cea:	01 c8                	add    %ecx,%eax
  801cec:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cee:	39 c2                	cmp    %eax,%edx
  801cf0:	75 09                	jne    801cfb <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801cf2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801cf9:	eb 15                	jmp    801d10 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cfb:	ff 45 e8             	incl   -0x18(%ebp)
  801cfe:	a1 38 62 94 00       	mov    0x946238,%eax
  801d03:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d09:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0c:	39 c2                	cmp    %eax,%edx
  801d0e:	77 85                	ja     801c95 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801d10:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d14:	75 14                	jne    801d2a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801d16:	83 ec 04             	sub    $0x4,%esp
  801d19:	68 38 51 80 00       	push   $0x805138
  801d1e:	6a 3a                	push   $0x3a
  801d20:	68 2c 51 80 00       	push   $0x80512c
  801d25:	e8 88 fe ff ff       	call   801bb2 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801d2a:	ff 45 f0             	incl   -0x10(%ebp)
  801d2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d30:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801d33:	0f 8c 2f ff ff ff    	jl     801c68 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801d39:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d40:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801d47:	eb 26                	jmp    801d6f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801d49:	a1 38 62 94 00       	mov    0x946238,%eax
  801d4e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801d54:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d57:	89 d0                	mov    %edx,%eax
  801d59:	01 c0                	add    %eax,%eax
  801d5b:	01 d0                	add    %edx,%eax
  801d5d:	c1 e0 03             	shl    $0x3,%eax
  801d60:	01 c8                	add    %ecx,%eax
  801d62:	8a 40 04             	mov    0x4(%eax),%al
  801d65:	3c 01                	cmp    $0x1,%al
  801d67:	75 03                	jne    801d6c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801d69:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d6c:	ff 45 e0             	incl   -0x20(%ebp)
  801d6f:	a1 38 62 94 00       	mov    0x946238,%eax
  801d74:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d7d:	39 c2                	cmp    %eax,%edx
  801d7f:	77 c8                	ja     801d49 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801d81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d84:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801d87:	74 14                	je     801d9d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801d89:	83 ec 04             	sub    $0x4,%esp
  801d8c:	68 8c 51 80 00       	push   $0x80518c
  801d91:	6a 44                	push   $0x44
  801d93:	68 2c 51 80 00       	push   $0x80512c
  801d98:	e8 15 fe ff ff       	call   801bb2 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801d9d:	90                   	nop
  801d9e:	c9                   	leave  
  801d9f:	c3                   	ret    

00801da0 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801da0:	55                   	push   %ebp
  801da1:	89 e5                	mov    %esp,%ebp
  801da3:	53                   	push   %ebx
  801da4:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801da7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801daa:	8b 00                	mov    (%eax),%eax
  801dac:	8d 48 01             	lea    0x1(%eax),%ecx
  801daf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801db2:	89 0a                	mov    %ecx,(%edx)
  801db4:	8b 55 08             	mov    0x8(%ebp),%edx
  801db7:	88 d1                	mov    %dl,%cl
  801db9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dbc:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801dc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc3:	8b 00                	mov    (%eax),%eax
  801dc5:	3d ff 00 00 00       	cmp    $0xff,%eax
  801dca:	75 30                	jne    801dfc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801dcc:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801dd2:	a0 40 62 94 00       	mov    0x946240,%al
  801dd7:	0f b6 c0             	movzbl %al,%eax
  801dda:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801ddd:	8b 09                	mov    (%ecx),%ecx
  801ddf:	89 cb                	mov    %ecx,%ebx
  801de1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801de4:	83 c1 08             	add    $0x8,%ecx
  801de7:	52                   	push   %edx
  801de8:	50                   	push   %eax
  801de9:	53                   	push   %ebx
  801dea:	51                   	push   %ecx
  801deb:	e8 79 17 00 00       	call   803569 <sys_cputs>
  801df0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801df3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801df6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801dfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dff:	8b 40 04             	mov    0x4(%eax),%eax
  801e02:	8d 50 01             	lea    0x1(%eax),%edx
  801e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e08:	89 50 04             	mov    %edx,0x4(%eax)
}
  801e0b:	90                   	nop
  801e0c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e0f:	c9                   	leave  
  801e10:	c3                   	ret    

00801e11 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801e11:	55                   	push   %ebp
  801e12:	89 e5                	mov    %esp,%ebp
  801e14:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801e1a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801e21:	00 00 00 
	b.cnt = 0;
  801e24:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801e2b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801e2e:	ff 75 0c             	pushl  0xc(%ebp)
  801e31:	ff 75 08             	pushl  0x8(%ebp)
  801e34:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e3a:	50                   	push   %eax
  801e3b:	68 a0 1d 80 00       	push   $0x801da0
  801e40:	e8 5a 02 00 00       	call   80209f <vprintfmt>
  801e45:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801e48:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801e4e:	a0 40 62 94 00       	mov    0x946240,%al
  801e53:	0f b6 c0             	movzbl %al,%eax
  801e56:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801e5c:	52                   	push   %edx
  801e5d:	50                   	push   %eax
  801e5e:	51                   	push   %ecx
  801e5f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e65:	83 c0 08             	add    $0x8,%eax
  801e68:	50                   	push   %eax
  801e69:	e8 fb 16 00 00       	call   803569 <sys_cputs>
  801e6e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801e71:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801e78:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801e7e:	c9                   	leave  
  801e7f:	c3                   	ret    

00801e80 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801e80:	55                   	push   %ebp
  801e81:	89 e5                	mov    %esp,%ebp
  801e83:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801e86:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801e8d:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e90:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e93:	8b 45 08             	mov    0x8(%ebp),%eax
  801e96:	83 ec 08             	sub    $0x8,%esp
  801e99:	ff 75 f4             	pushl  -0xc(%ebp)
  801e9c:	50                   	push   %eax
  801e9d:	e8 6f ff ff ff       	call   801e11 <vcprintf>
  801ea2:	83 c4 10             	add    $0x10,%esp
  801ea5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801ea8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801eab:	c9                   	leave  
  801eac:	c3                   	ret    

00801ead <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801ead:	55                   	push   %ebp
  801eae:	89 e5                	mov    %esp,%ebp
  801eb0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801eb3:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801eba:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebd:	c1 e0 08             	shl    $0x8,%eax
  801ec0:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801ec5:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ec8:	83 c0 04             	add    $0x4,%eax
  801ecb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801ece:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ed1:	83 ec 08             	sub    $0x8,%esp
  801ed4:	ff 75 f4             	pushl  -0xc(%ebp)
  801ed7:	50                   	push   %eax
  801ed8:	e8 34 ff ff ff       	call   801e11 <vcprintf>
  801edd:	83 c4 10             	add    $0x10,%esp
  801ee0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801ee3:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801eea:	07 00 00 

	return cnt;
  801eed:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ef0:	c9                   	leave  
  801ef1:	c3                   	ret    

00801ef2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801ef2:	55                   	push   %ebp
  801ef3:	89 e5                	mov    %esp,%ebp
  801ef5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801ef8:	e8 b0 16 00 00       	call   8035ad <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801efd:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f00:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801f03:	8b 45 08             	mov    0x8(%ebp),%eax
  801f06:	83 ec 08             	sub    $0x8,%esp
  801f09:	ff 75 f4             	pushl  -0xc(%ebp)
  801f0c:	50                   	push   %eax
  801f0d:	e8 ff fe ff ff       	call   801e11 <vcprintf>
  801f12:	83 c4 10             	add    $0x10,%esp
  801f15:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801f18:	e8 aa 16 00 00       	call   8035c7 <sys_unlock_cons>
	return cnt;
  801f1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f20:	c9                   	leave  
  801f21:	c3                   	ret    

00801f22 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801f22:	55                   	push   %ebp
  801f23:	89 e5                	mov    %esp,%ebp
  801f25:	53                   	push   %ebx
  801f26:	83 ec 14             	sub    $0x14,%esp
  801f29:	8b 45 10             	mov    0x10(%ebp),%eax
  801f2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801f2f:	8b 45 14             	mov    0x14(%ebp),%eax
  801f32:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801f35:	8b 45 18             	mov    0x18(%ebp),%eax
  801f38:	ba 00 00 00 00       	mov    $0x0,%edx
  801f3d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f40:	77 55                	ja     801f97 <printnum+0x75>
  801f42:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f45:	72 05                	jb     801f4c <printnum+0x2a>
  801f47:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801f4a:	77 4b                	ja     801f97 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801f4c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801f4f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801f52:	8b 45 18             	mov    0x18(%ebp),%eax
  801f55:	ba 00 00 00 00       	mov    $0x0,%edx
  801f5a:	52                   	push   %edx
  801f5b:	50                   	push   %eax
  801f5c:	ff 75 f4             	pushl  -0xc(%ebp)
  801f5f:	ff 75 f0             	pushl  -0x10(%ebp)
  801f62:	e8 f9 22 00 00       	call   804260 <__udivdi3>
  801f67:	83 c4 10             	add    $0x10,%esp
  801f6a:	83 ec 04             	sub    $0x4,%esp
  801f6d:	ff 75 20             	pushl  0x20(%ebp)
  801f70:	53                   	push   %ebx
  801f71:	ff 75 18             	pushl  0x18(%ebp)
  801f74:	52                   	push   %edx
  801f75:	50                   	push   %eax
  801f76:	ff 75 0c             	pushl  0xc(%ebp)
  801f79:	ff 75 08             	pushl  0x8(%ebp)
  801f7c:	e8 a1 ff ff ff       	call   801f22 <printnum>
  801f81:	83 c4 20             	add    $0x20,%esp
  801f84:	eb 1a                	jmp    801fa0 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801f86:	83 ec 08             	sub    $0x8,%esp
  801f89:	ff 75 0c             	pushl  0xc(%ebp)
  801f8c:	ff 75 20             	pushl  0x20(%ebp)
  801f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f92:	ff d0                	call   *%eax
  801f94:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801f97:	ff 4d 1c             	decl   0x1c(%ebp)
  801f9a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801f9e:	7f e6                	jg     801f86 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801fa0:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801fa3:	bb 00 00 00 00       	mov    $0x0,%ebx
  801fa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fae:	53                   	push   %ebx
  801faf:	51                   	push   %ecx
  801fb0:	52                   	push   %edx
  801fb1:	50                   	push   %eax
  801fb2:	e8 b9 23 00 00       	call   804370 <__umoddi3>
  801fb7:	83 c4 10             	add    $0x10,%esp
  801fba:	05 f4 53 80 00       	add    $0x8053f4,%eax
  801fbf:	8a 00                	mov    (%eax),%al
  801fc1:	0f be c0             	movsbl %al,%eax
  801fc4:	83 ec 08             	sub    $0x8,%esp
  801fc7:	ff 75 0c             	pushl  0xc(%ebp)
  801fca:	50                   	push   %eax
  801fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fce:	ff d0                	call   *%eax
  801fd0:	83 c4 10             	add    $0x10,%esp
}
  801fd3:	90                   	nop
  801fd4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fd7:	c9                   	leave  
  801fd8:	c3                   	ret    

00801fd9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801fd9:	55                   	push   %ebp
  801fda:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801fdc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801fe0:	7e 1c                	jle    801ffe <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801fe2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe5:	8b 00                	mov    (%eax),%eax
  801fe7:	8d 50 08             	lea    0x8(%eax),%edx
  801fea:	8b 45 08             	mov    0x8(%ebp),%eax
  801fed:	89 10                	mov    %edx,(%eax)
  801fef:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff2:	8b 00                	mov    (%eax),%eax
  801ff4:	83 e8 08             	sub    $0x8,%eax
  801ff7:	8b 50 04             	mov    0x4(%eax),%edx
  801ffa:	8b 00                	mov    (%eax),%eax
  801ffc:	eb 40                	jmp    80203e <getuint+0x65>
	else if (lflag)
  801ffe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802002:	74 1e                	je     802022 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802004:	8b 45 08             	mov    0x8(%ebp),%eax
  802007:	8b 00                	mov    (%eax),%eax
  802009:	8d 50 04             	lea    0x4(%eax),%edx
  80200c:	8b 45 08             	mov    0x8(%ebp),%eax
  80200f:	89 10                	mov    %edx,(%eax)
  802011:	8b 45 08             	mov    0x8(%ebp),%eax
  802014:	8b 00                	mov    (%eax),%eax
  802016:	83 e8 04             	sub    $0x4,%eax
  802019:	8b 00                	mov    (%eax),%eax
  80201b:	ba 00 00 00 00       	mov    $0x0,%edx
  802020:	eb 1c                	jmp    80203e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802022:	8b 45 08             	mov    0x8(%ebp),%eax
  802025:	8b 00                	mov    (%eax),%eax
  802027:	8d 50 04             	lea    0x4(%eax),%edx
  80202a:	8b 45 08             	mov    0x8(%ebp),%eax
  80202d:	89 10                	mov    %edx,(%eax)
  80202f:	8b 45 08             	mov    0x8(%ebp),%eax
  802032:	8b 00                	mov    (%eax),%eax
  802034:	83 e8 04             	sub    $0x4,%eax
  802037:	8b 00                	mov    (%eax),%eax
  802039:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80203e:	5d                   	pop    %ebp
  80203f:	c3                   	ret    

00802040 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802040:	55                   	push   %ebp
  802041:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802043:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802047:	7e 1c                	jle    802065 <getint+0x25>
		return va_arg(*ap, long long);
  802049:	8b 45 08             	mov    0x8(%ebp),%eax
  80204c:	8b 00                	mov    (%eax),%eax
  80204e:	8d 50 08             	lea    0x8(%eax),%edx
  802051:	8b 45 08             	mov    0x8(%ebp),%eax
  802054:	89 10                	mov    %edx,(%eax)
  802056:	8b 45 08             	mov    0x8(%ebp),%eax
  802059:	8b 00                	mov    (%eax),%eax
  80205b:	83 e8 08             	sub    $0x8,%eax
  80205e:	8b 50 04             	mov    0x4(%eax),%edx
  802061:	8b 00                	mov    (%eax),%eax
  802063:	eb 38                	jmp    80209d <getint+0x5d>
	else if (lflag)
  802065:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802069:	74 1a                	je     802085 <getint+0x45>
		return va_arg(*ap, long);
  80206b:	8b 45 08             	mov    0x8(%ebp),%eax
  80206e:	8b 00                	mov    (%eax),%eax
  802070:	8d 50 04             	lea    0x4(%eax),%edx
  802073:	8b 45 08             	mov    0x8(%ebp),%eax
  802076:	89 10                	mov    %edx,(%eax)
  802078:	8b 45 08             	mov    0x8(%ebp),%eax
  80207b:	8b 00                	mov    (%eax),%eax
  80207d:	83 e8 04             	sub    $0x4,%eax
  802080:	8b 00                	mov    (%eax),%eax
  802082:	99                   	cltd   
  802083:	eb 18                	jmp    80209d <getint+0x5d>
	else
		return va_arg(*ap, int);
  802085:	8b 45 08             	mov    0x8(%ebp),%eax
  802088:	8b 00                	mov    (%eax),%eax
  80208a:	8d 50 04             	lea    0x4(%eax),%edx
  80208d:	8b 45 08             	mov    0x8(%ebp),%eax
  802090:	89 10                	mov    %edx,(%eax)
  802092:	8b 45 08             	mov    0x8(%ebp),%eax
  802095:	8b 00                	mov    (%eax),%eax
  802097:	83 e8 04             	sub    $0x4,%eax
  80209a:	8b 00                	mov    (%eax),%eax
  80209c:	99                   	cltd   
}
  80209d:	5d                   	pop    %ebp
  80209e:	c3                   	ret    

0080209f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80209f:	55                   	push   %ebp
  8020a0:	89 e5                	mov    %esp,%ebp
  8020a2:	56                   	push   %esi
  8020a3:	53                   	push   %ebx
  8020a4:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020a7:	eb 17                	jmp    8020c0 <vprintfmt+0x21>
			if (ch == '\0')
  8020a9:	85 db                	test   %ebx,%ebx
  8020ab:	0f 84 c1 03 00 00    	je     802472 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8020b1:	83 ec 08             	sub    $0x8,%esp
  8020b4:	ff 75 0c             	pushl  0xc(%ebp)
  8020b7:	53                   	push   %ebx
  8020b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020bb:	ff d0                	call   *%eax
  8020bd:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8020c3:	8d 50 01             	lea    0x1(%eax),%edx
  8020c6:	89 55 10             	mov    %edx,0x10(%ebp)
  8020c9:	8a 00                	mov    (%eax),%al
  8020cb:	0f b6 d8             	movzbl %al,%ebx
  8020ce:	83 fb 25             	cmp    $0x25,%ebx
  8020d1:	75 d6                	jne    8020a9 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8020d3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8020d7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8020de:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8020e5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8020ec:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8020f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8020f6:	8d 50 01             	lea    0x1(%eax),%edx
  8020f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8020fc:	8a 00                	mov    (%eax),%al
  8020fe:	0f b6 d8             	movzbl %al,%ebx
  802101:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802104:	83 f8 5b             	cmp    $0x5b,%eax
  802107:	0f 87 3d 03 00 00    	ja     80244a <vprintfmt+0x3ab>
  80210d:	8b 04 85 18 54 80 00 	mov    0x805418(,%eax,4),%eax
  802114:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802116:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80211a:	eb d7                	jmp    8020f3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80211c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802120:	eb d1                	jmp    8020f3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802122:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802129:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80212c:	89 d0                	mov    %edx,%eax
  80212e:	c1 e0 02             	shl    $0x2,%eax
  802131:	01 d0                	add    %edx,%eax
  802133:	01 c0                	add    %eax,%eax
  802135:	01 d8                	add    %ebx,%eax
  802137:	83 e8 30             	sub    $0x30,%eax
  80213a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80213d:	8b 45 10             	mov    0x10(%ebp),%eax
  802140:	8a 00                	mov    (%eax),%al
  802142:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802145:	83 fb 2f             	cmp    $0x2f,%ebx
  802148:	7e 3e                	jle    802188 <vprintfmt+0xe9>
  80214a:	83 fb 39             	cmp    $0x39,%ebx
  80214d:	7f 39                	jg     802188 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80214f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802152:	eb d5                	jmp    802129 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802154:	8b 45 14             	mov    0x14(%ebp),%eax
  802157:	83 c0 04             	add    $0x4,%eax
  80215a:	89 45 14             	mov    %eax,0x14(%ebp)
  80215d:	8b 45 14             	mov    0x14(%ebp),%eax
  802160:	83 e8 04             	sub    $0x4,%eax
  802163:	8b 00                	mov    (%eax),%eax
  802165:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802168:	eb 1f                	jmp    802189 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80216a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80216e:	79 83                	jns    8020f3 <vprintfmt+0x54>
				width = 0;
  802170:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802177:	e9 77 ff ff ff       	jmp    8020f3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80217c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802183:	e9 6b ff ff ff       	jmp    8020f3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802188:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802189:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80218d:	0f 89 60 ff ff ff    	jns    8020f3 <vprintfmt+0x54>
				width = precision, precision = -1;
  802193:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802196:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802199:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8021a0:	e9 4e ff ff ff       	jmp    8020f3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8021a5:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8021a8:	e9 46 ff ff ff       	jmp    8020f3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8021ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8021b0:	83 c0 04             	add    $0x4,%eax
  8021b3:	89 45 14             	mov    %eax,0x14(%ebp)
  8021b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8021b9:	83 e8 04             	sub    $0x4,%eax
  8021bc:	8b 00                	mov    (%eax),%eax
  8021be:	83 ec 08             	sub    $0x8,%esp
  8021c1:	ff 75 0c             	pushl  0xc(%ebp)
  8021c4:	50                   	push   %eax
  8021c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c8:	ff d0                	call   *%eax
  8021ca:	83 c4 10             	add    $0x10,%esp
			break;
  8021cd:	e9 9b 02 00 00       	jmp    80246d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8021d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8021d5:	83 c0 04             	add    $0x4,%eax
  8021d8:	89 45 14             	mov    %eax,0x14(%ebp)
  8021db:	8b 45 14             	mov    0x14(%ebp),%eax
  8021de:	83 e8 04             	sub    $0x4,%eax
  8021e1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8021e3:	85 db                	test   %ebx,%ebx
  8021e5:	79 02                	jns    8021e9 <vprintfmt+0x14a>
				err = -err;
  8021e7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8021e9:	83 fb 64             	cmp    $0x64,%ebx
  8021ec:	7f 0b                	jg     8021f9 <vprintfmt+0x15a>
  8021ee:	8b 34 9d 60 52 80 00 	mov    0x805260(,%ebx,4),%esi
  8021f5:	85 f6                	test   %esi,%esi
  8021f7:	75 19                	jne    802212 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8021f9:	53                   	push   %ebx
  8021fa:	68 05 54 80 00       	push   $0x805405
  8021ff:	ff 75 0c             	pushl  0xc(%ebp)
  802202:	ff 75 08             	pushl  0x8(%ebp)
  802205:	e8 70 02 00 00       	call   80247a <printfmt>
  80220a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80220d:	e9 5b 02 00 00       	jmp    80246d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802212:	56                   	push   %esi
  802213:	68 0e 54 80 00       	push   $0x80540e
  802218:	ff 75 0c             	pushl  0xc(%ebp)
  80221b:	ff 75 08             	pushl  0x8(%ebp)
  80221e:	e8 57 02 00 00       	call   80247a <printfmt>
  802223:	83 c4 10             	add    $0x10,%esp
			break;
  802226:	e9 42 02 00 00       	jmp    80246d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80222b:	8b 45 14             	mov    0x14(%ebp),%eax
  80222e:	83 c0 04             	add    $0x4,%eax
  802231:	89 45 14             	mov    %eax,0x14(%ebp)
  802234:	8b 45 14             	mov    0x14(%ebp),%eax
  802237:	83 e8 04             	sub    $0x4,%eax
  80223a:	8b 30                	mov    (%eax),%esi
  80223c:	85 f6                	test   %esi,%esi
  80223e:	75 05                	jne    802245 <vprintfmt+0x1a6>
				p = "(null)";
  802240:	be 11 54 80 00       	mov    $0x805411,%esi
			if (width > 0 && padc != '-')
  802245:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802249:	7e 6d                	jle    8022b8 <vprintfmt+0x219>
  80224b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80224f:	74 67                	je     8022b8 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802251:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802254:	83 ec 08             	sub    $0x8,%esp
  802257:	50                   	push   %eax
  802258:	56                   	push   %esi
  802259:	e8 1e 03 00 00       	call   80257c <strnlen>
  80225e:	83 c4 10             	add    $0x10,%esp
  802261:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802264:	eb 16                	jmp    80227c <vprintfmt+0x1dd>
					putch(padc, putdat);
  802266:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80226a:	83 ec 08             	sub    $0x8,%esp
  80226d:	ff 75 0c             	pushl  0xc(%ebp)
  802270:	50                   	push   %eax
  802271:	8b 45 08             	mov    0x8(%ebp),%eax
  802274:	ff d0                	call   *%eax
  802276:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802279:	ff 4d e4             	decl   -0x1c(%ebp)
  80227c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802280:	7f e4                	jg     802266 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802282:	eb 34                	jmp    8022b8 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802284:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802288:	74 1c                	je     8022a6 <vprintfmt+0x207>
  80228a:	83 fb 1f             	cmp    $0x1f,%ebx
  80228d:	7e 05                	jle    802294 <vprintfmt+0x1f5>
  80228f:	83 fb 7e             	cmp    $0x7e,%ebx
  802292:	7e 12                	jle    8022a6 <vprintfmt+0x207>
					putch('?', putdat);
  802294:	83 ec 08             	sub    $0x8,%esp
  802297:	ff 75 0c             	pushl  0xc(%ebp)
  80229a:	6a 3f                	push   $0x3f
  80229c:	8b 45 08             	mov    0x8(%ebp),%eax
  80229f:	ff d0                	call   *%eax
  8022a1:	83 c4 10             	add    $0x10,%esp
  8022a4:	eb 0f                	jmp    8022b5 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8022a6:	83 ec 08             	sub    $0x8,%esp
  8022a9:	ff 75 0c             	pushl  0xc(%ebp)
  8022ac:	53                   	push   %ebx
  8022ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b0:	ff d0                	call   *%eax
  8022b2:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8022b5:	ff 4d e4             	decl   -0x1c(%ebp)
  8022b8:	89 f0                	mov    %esi,%eax
  8022ba:	8d 70 01             	lea    0x1(%eax),%esi
  8022bd:	8a 00                	mov    (%eax),%al
  8022bf:	0f be d8             	movsbl %al,%ebx
  8022c2:	85 db                	test   %ebx,%ebx
  8022c4:	74 24                	je     8022ea <vprintfmt+0x24b>
  8022c6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022ca:	78 b8                	js     802284 <vprintfmt+0x1e5>
  8022cc:	ff 4d e0             	decl   -0x20(%ebp)
  8022cf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022d3:	79 af                	jns    802284 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8022d5:	eb 13                	jmp    8022ea <vprintfmt+0x24b>
				putch(' ', putdat);
  8022d7:	83 ec 08             	sub    $0x8,%esp
  8022da:	ff 75 0c             	pushl  0xc(%ebp)
  8022dd:	6a 20                	push   $0x20
  8022df:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e2:	ff d0                	call   *%eax
  8022e4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8022e7:	ff 4d e4             	decl   -0x1c(%ebp)
  8022ea:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022ee:	7f e7                	jg     8022d7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8022f0:	e9 78 01 00 00       	jmp    80246d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8022f5:	83 ec 08             	sub    $0x8,%esp
  8022f8:	ff 75 e8             	pushl  -0x18(%ebp)
  8022fb:	8d 45 14             	lea    0x14(%ebp),%eax
  8022fe:	50                   	push   %eax
  8022ff:	e8 3c fd ff ff       	call   802040 <getint>
  802304:	83 c4 10             	add    $0x10,%esp
  802307:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80230a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80230d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802310:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802313:	85 d2                	test   %edx,%edx
  802315:	79 23                	jns    80233a <vprintfmt+0x29b>
				putch('-', putdat);
  802317:	83 ec 08             	sub    $0x8,%esp
  80231a:	ff 75 0c             	pushl  0xc(%ebp)
  80231d:	6a 2d                	push   $0x2d
  80231f:	8b 45 08             	mov    0x8(%ebp),%eax
  802322:	ff d0                	call   *%eax
  802324:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802327:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80232a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80232d:	f7 d8                	neg    %eax
  80232f:	83 d2 00             	adc    $0x0,%edx
  802332:	f7 da                	neg    %edx
  802334:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802337:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80233a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802341:	e9 bc 00 00 00       	jmp    802402 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802346:	83 ec 08             	sub    $0x8,%esp
  802349:	ff 75 e8             	pushl  -0x18(%ebp)
  80234c:	8d 45 14             	lea    0x14(%ebp),%eax
  80234f:	50                   	push   %eax
  802350:	e8 84 fc ff ff       	call   801fd9 <getuint>
  802355:	83 c4 10             	add    $0x10,%esp
  802358:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80235b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80235e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802365:	e9 98 00 00 00       	jmp    802402 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80236a:	83 ec 08             	sub    $0x8,%esp
  80236d:	ff 75 0c             	pushl  0xc(%ebp)
  802370:	6a 58                	push   $0x58
  802372:	8b 45 08             	mov    0x8(%ebp),%eax
  802375:	ff d0                	call   *%eax
  802377:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80237a:	83 ec 08             	sub    $0x8,%esp
  80237d:	ff 75 0c             	pushl  0xc(%ebp)
  802380:	6a 58                	push   $0x58
  802382:	8b 45 08             	mov    0x8(%ebp),%eax
  802385:	ff d0                	call   *%eax
  802387:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80238a:	83 ec 08             	sub    $0x8,%esp
  80238d:	ff 75 0c             	pushl  0xc(%ebp)
  802390:	6a 58                	push   $0x58
  802392:	8b 45 08             	mov    0x8(%ebp),%eax
  802395:	ff d0                	call   *%eax
  802397:	83 c4 10             	add    $0x10,%esp
			break;
  80239a:	e9 ce 00 00 00       	jmp    80246d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80239f:	83 ec 08             	sub    $0x8,%esp
  8023a2:	ff 75 0c             	pushl  0xc(%ebp)
  8023a5:	6a 30                	push   $0x30
  8023a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023aa:	ff d0                	call   *%eax
  8023ac:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8023af:	83 ec 08             	sub    $0x8,%esp
  8023b2:	ff 75 0c             	pushl  0xc(%ebp)
  8023b5:	6a 78                	push   $0x78
  8023b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ba:	ff d0                	call   *%eax
  8023bc:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8023bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8023c2:	83 c0 04             	add    $0x4,%eax
  8023c5:	89 45 14             	mov    %eax,0x14(%ebp)
  8023c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8023cb:	83 e8 04             	sub    $0x4,%eax
  8023ce:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8023d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023d3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8023da:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8023e1:	eb 1f                	jmp    802402 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8023e3:	83 ec 08             	sub    $0x8,%esp
  8023e6:	ff 75 e8             	pushl  -0x18(%ebp)
  8023e9:	8d 45 14             	lea    0x14(%ebp),%eax
  8023ec:	50                   	push   %eax
  8023ed:	e8 e7 fb ff ff       	call   801fd9 <getuint>
  8023f2:	83 c4 10             	add    $0x10,%esp
  8023f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023f8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8023fb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802402:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802406:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802409:	83 ec 04             	sub    $0x4,%esp
  80240c:	52                   	push   %edx
  80240d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802410:	50                   	push   %eax
  802411:	ff 75 f4             	pushl  -0xc(%ebp)
  802414:	ff 75 f0             	pushl  -0x10(%ebp)
  802417:	ff 75 0c             	pushl  0xc(%ebp)
  80241a:	ff 75 08             	pushl  0x8(%ebp)
  80241d:	e8 00 fb ff ff       	call   801f22 <printnum>
  802422:	83 c4 20             	add    $0x20,%esp
			break;
  802425:	eb 46                	jmp    80246d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802427:	83 ec 08             	sub    $0x8,%esp
  80242a:	ff 75 0c             	pushl  0xc(%ebp)
  80242d:	53                   	push   %ebx
  80242e:	8b 45 08             	mov    0x8(%ebp),%eax
  802431:	ff d0                	call   *%eax
  802433:	83 c4 10             	add    $0x10,%esp
			break;
  802436:	eb 35                	jmp    80246d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802438:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80243f:	eb 2c                	jmp    80246d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802441:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802448:	eb 23                	jmp    80246d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80244a:	83 ec 08             	sub    $0x8,%esp
  80244d:	ff 75 0c             	pushl  0xc(%ebp)
  802450:	6a 25                	push   $0x25
  802452:	8b 45 08             	mov    0x8(%ebp),%eax
  802455:	ff d0                	call   *%eax
  802457:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80245a:	ff 4d 10             	decl   0x10(%ebp)
  80245d:	eb 03                	jmp    802462 <vprintfmt+0x3c3>
  80245f:	ff 4d 10             	decl   0x10(%ebp)
  802462:	8b 45 10             	mov    0x10(%ebp),%eax
  802465:	48                   	dec    %eax
  802466:	8a 00                	mov    (%eax),%al
  802468:	3c 25                	cmp    $0x25,%al
  80246a:	75 f3                	jne    80245f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80246c:	90                   	nop
		}
	}
  80246d:	e9 35 fc ff ff       	jmp    8020a7 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802472:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802473:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802476:	5b                   	pop    %ebx
  802477:	5e                   	pop    %esi
  802478:	5d                   	pop    %ebp
  802479:	c3                   	ret    

0080247a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80247a:	55                   	push   %ebp
  80247b:	89 e5                	mov    %esp,%ebp
  80247d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802480:	8d 45 10             	lea    0x10(%ebp),%eax
  802483:	83 c0 04             	add    $0x4,%eax
  802486:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802489:	8b 45 10             	mov    0x10(%ebp),%eax
  80248c:	ff 75 f4             	pushl  -0xc(%ebp)
  80248f:	50                   	push   %eax
  802490:	ff 75 0c             	pushl  0xc(%ebp)
  802493:	ff 75 08             	pushl  0x8(%ebp)
  802496:	e8 04 fc ff ff       	call   80209f <vprintfmt>
  80249b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80249e:	90                   	nop
  80249f:	c9                   	leave  
  8024a0:	c3                   	ret    

008024a1 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8024a1:	55                   	push   %ebp
  8024a2:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8024a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024a7:	8b 40 08             	mov    0x8(%eax),%eax
  8024aa:	8d 50 01             	lea    0x1(%eax),%edx
  8024ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024b0:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8024b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024b6:	8b 10                	mov    (%eax),%edx
  8024b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024bb:	8b 40 04             	mov    0x4(%eax),%eax
  8024be:	39 c2                	cmp    %eax,%edx
  8024c0:	73 12                	jae    8024d4 <sprintputch+0x33>
		*b->buf++ = ch;
  8024c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024c5:	8b 00                	mov    (%eax),%eax
  8024c7:	8d 48 01             	lea    0x1(%eax),%ecx
  8024ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024cd:	89 0a                	mov    %ecx,(%edx)
  8024cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8024d2:	88 10                	mov    %dl,(%eax)
}
  8024d4:	90                   	nop
  8024d5:	5d                   	pop    %ebp
  8024d6:	c3                   	ret    

008024d7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8024d7:	55                   	push   %ebp
  8024d8:	89 e5                	mov    %esp,%ebp
  8024da:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8024dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8024e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024e6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8024e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ec:	01 d0                	add    %edx,%eax
  8024ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024f1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8024f8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8024fc:	74 06                	je     802504 <vsnprintf+0x2d>
  8024fe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802502:	7f 07                	jg     80250b <vsnprintf+0x34>
		return -E_INVAL;
  802504:	b8 03 00 00 00       	mov    $0x3,%eax
  802509:	eb 20                	jmp    80252b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80250b:	ff 75 14             	pushl  0x14(%ebp)
  80250e:	ff 75 10             	pushl  0x10(%ebp)
  802511:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802514:	50                   	push   %eax
  802515:	68 a1 24 80 00       	push   $0x8024a1
  80251a:	e8 80 fb ff ff       	call   80209f <vprintfmt>
  80251f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802522:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802525:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802528:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80252b:	c9                   	leave  
  80252c:	c3                   	ret    

0080252d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80252d:	55                   	push   %ebp
  80252e:	89 e5                	mov    %esp,%ebp
  802530:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802533:	8d 45 10             	lea    0x10(%ebp),%eax
  802536:	83 c0 04             	add    $0x4,%eax
  802539:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80253c:	8b 45 10             	mov    0x10(%ebp),%eax
  80253f:	ff 75 f4             	pushl  -0xc(%ebp)
  802542:	50                   	push   %eax
  802543:	ff 75 0c             	pushl  0xc(%ebp)
  802546:	ff 75 08             	pushl  0x8(%ebp)
  802549:	e8 89 ff ff ff       	call   8024d7 <vsnprintf>
  80254e:	83 c4 10             	add    $0x10,%esp
  802551:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802554:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802557:	c9                   	leave  
  802558:	c3                   	ret    

00802559 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802559:	55                   	push   %ebp
  80255a:	89 e5                	mov    %esp,%ebp
  80255c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80255f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802566:	eb 06                	jmp    80256e <strlen+0x15>
		n++;
  802568:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80256b:	ff 45 08             	incl   0x8(%ebp)
  80256e:	8b 45 08             	mov    0x8(%ebp),%eax
  802571:	8a 00                	mov    (%eax),%al
  802573:	84 c0                	test   %al,%al
  802575:	75 f1                	jne    802568 <strlen+0xf>
		n++;
	return n;
  802577:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80257a:	c9                   	leave  
  80257b:	c3                   	ret    

0080257c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80257c:	55                   	push   %ebp
  80257d:	89 e5                	mov    %esp,%ebp
  80257f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802582:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802589:	eb 09                	jmp    802594 <strnlen+0x18>
		n++;
  80258b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80258e:	ff 45 08             	incl   0x8(%ebp)
  802591:	ff 4d 0c             	decl   0xc(%ebp)
  802594:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802598:	74 09                	je     8025a3 <strnlen+0x27>
  80259a:	8b 45 08             	mov    0x8(%ebp),%eax
  80259d:	8a 00                	mov    (%eax),%al
  80259f:	84 c0                	test   %al,%al
  8025a1:	75 e8                	jne    80258b <strnlen+0xf>
		n++;
	return n;
  8025a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025a6:	c9                   	leave  
  8025a7:	c3                   	ret    

008025a8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8025a8:	55                   	push   %ebp
  8025a9:	89 e5                	mov    %esp,%ebp
  8025ab:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8025ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8025b4:	90                   	nop
  8025b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b8:	8d 50 01             	lea    0x1(%eax),%edx
  8025bb:	89 55 08             	mov    %edx,0x8(%ebp)
  8025be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025c1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8025c4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8025c7:	8a 12                	mov    (%edx),%dl
  8025c9:	88 10                	mov    %dl,(%eax)
  8025cb:	8a 00                	mov    (%eax),%al
  8025cd:	84 c0                	test   %al,%al
  8025cf:	75 e4                	jne    8025b5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8025d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025d4:	c9                   	leave  
  8025d5:	c3                   	ret    

008025d6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8025d6:	55                   	push   %ebp
  8025d7:	89 e5                	mov    %esp,%ebp
  8025d9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8025dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025df:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8025e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8025e9:	eb 1f                	jmp    80260a <strncpy+0x34>
		*dst++ = *src;
  8025eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ee:	8d 50 01             	lea    0x1(%eax),%edx
  8025f1:	89 55 08             	mov    %edx,0x8(%ebp)
  8025f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025f7:	8a 12                	mov    (%edx),%dl
  8025f9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8025fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025fe:	8a 00                	mov    (%eax),%al
  802600:	84 c0                	test   %al,%al
  802602:	74 03                	je     802607 <strncpy+0x31>
			src++;
  802604:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802607:	ff 45 fc             	incl   -0x4(%ebp)
  80260a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80260d:	3b 45 10             	cmp    0x10(%ebp),%eax
  802610:	72 d9                	jb     8025eb <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802612:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802615:	c9                   	leave  
  802616:	c3                   	ret    

00802617 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802617:	55                   	push   %ebp
  802618:	89 e5                	mov    %esp,%ebp
  80261a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80261d:	8b 45 08             	mov    0x8(%ebp),%eax
  802620:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802623:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802627:	74 30                	je     802659 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802629:	eb 16                	jmp    802641 <strlcpy+0x2a>
			*dst++ = *src++;
  80262b:	8b 45 08             	mov    0x8(%ebp),%eax
  80262e:	8d 50 01             	lea    0x1(%eax),%edx
  802631:	89 55 08             	mov    %edx,0x8(%ebp)
  802634:	8b 55 0c             	mov    0xc(%ebp),%edx
  802637:	8d 4a 01             	lea    0x1(%edx),%ecx
  80263a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80263d:	8a 12                	mov    (%edx),%dl
  80263f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802641:	ff 4d 10             	decl   0x10(%ebp)
  802644:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802648:	74 09                	je     802653 <strlcpy+0x3c>
  80264a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80264d:	8a 00                	mov    (%eax),%al
  80264f:	84 c0                	test   %al,%al
  802651:	75 d8                	jne    80262b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802653:	8b 45 08             	mov    0x8(%ebp),%eax
  802656:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802659:	8b 55 08             	mov    0x8(%ebp),%edx
  80265c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80265f:	29 c2                	sub    %eax,%edx
  802661:	89 d0                	mov    %edx,%eax
}
  802663:	c9                   	leave  
  802664:	c3                   	ret    

00802665 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802665:	55                   	push   %ebp
  802666:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802668:	eb 06                	jmp    802670 <strcmp+0xb>
		p++, q++;
  80266a:	ff 45 08             	incl   0x8(%ebp)
  80266d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802670:	8b 45 08             	mov    0x8(%ebp),%eax
  802673:	8a 00                	mov    (%eax),%al
  802675:	84 c0                	test   %al,%al
  802677:	74 0e                	je     802687 <strcmp+0x22>
  802679:	8b 45 08             	mov    0x8(%ebp),%eax
  80267c:	8a 10                	mov    (%eax),%dl
  80267e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802681:	8a 00                	mov    (%eax),%al
  802683:	38 c2                	cmp    %al,%dl
  802685:	74 e3                	je     80266a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802687:	8b 45 08             	mov    0x8(%ebp),%eax
  80268a:	8a 00                	mov    (%eax),%al
  80268c:	0f b6 d0             	movzbl %al,%edx
  80268f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802692:	8a 00                	mov    (%eax),%al
  802694:	0f b6 c0             	movzbl %al,%eax
  802697:	29 c2                	sub    %eax,%edx
  802699:	89 d0                	mov    %edx,%eax
}
  80269b:	5d                   	pop    %ebp
  80269c:	c3                   	ret    

0080269d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80269d:	55                   	push   %ebp
  80269e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8026a0:	eb 09                	jmp    8026ab <strncmp+0xe>
		n--, p++, q++;
  8026a2:	ff 4d 10             	decl   0x10(%ebp)
  8026a5:	ff 45 08             	incl   0x8(%ebp)
  8026a8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8026ab:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026af:	74 17                	je     8026c8 <strncmp+0x2b>
  8026b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b4:	8a 00                	mov    (%eax),%al
  8026b6:	84 c0                	test   %al,%al
  8026b8:	74 0e                	je     8026c8 <strncmp+0x2b>
  8026ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bd:	8a 10                	mov    (%eax),%dl
  8026bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026c2:	8a 00                	mov    (%eax),%al
  8026c4:	38 c2                	cmp    %al,%dl
  8026c6:	74 da                	je     8026a2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8026c8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026cc:	75 07                	jne    8026d5 <strncmp+0x38>
		return 0;
  8026ce:	b8 00 00 00 00       	mov    $0x0,%eax
  8026d3:	eb 14                	jmp    8026e9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8026d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d8:	8a 00                	mov    (%eax),%al
  8026da:	0f b6 d0             	movzbl %al,%edx
  8026dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026e0:	8a 00                	mov    (%eax),%al
  8026e2:	0f b6 c0             	movzbl %al,%eax
  8026e5:	29 c2                	sub    %eax,%edx
  8026e7:	89 d0                	mov    %edx,%eax
}
  8026e9:	5d                   	pop    %ebp
  8026ea:	c3                   	ret    

008026eb <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8026eb:	55                   	push   %ebp
  8026ec:	89 e5                	mov    %esp,%ebp
  8026ee:	83 ec 04             	sub    $0x4,%esp
  8026f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026f4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8026f7:	eb 12                	jmp    80270b <strchr+0x20>
		if (*s == c)
  8026f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fc:	8a 00                	mov    (%eax),%al
  8026fe:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802701:	75 05                	jne    802708 <strchr+0x1d>
			return (char *) s;
  802703:	8b 45 08             	mov    0x8(%ebp),%eax
  802706:	eb 11                	jmp    802719 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802708:	ff 45 08             	incl   0x8(%ebp)
  80270b:	8b 45 08             	mov    0x8(%ebp),%eax
  80270e:	8a 00                	mov    (%eax),%al
  802710:	84 c0                	test   %al,%al
  802712:	75 e5                	jne    8026f9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802714:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802719:	c9                   	leave  
  80271a:	c3                   	ret    

0080271b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80271b:	55                   	push   %ebp
  80271c:	89 e5                	mov    %esp,%ebp
  80271e:	83 ec 04             	sub    $0x4,%esp
  802721:	8b 45 0c             	mov    0xc(%ebp),%eax
  802724:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802727:	eb 0d                	jmp    802736 <strfind+0x1b>
		if (*s == c)
  802729:	8b 45 08             	mov    0x8(%ebp),%eax
  80272c:	8a 00                	mov    (%eax),%al
  80272e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802731:	74 0e                	je     802741 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802733:	ff 45 08             	incl   0x8(%ebp)
  802736:	8b 45 08             	mov    0x8(%ebp),%eax
  802739:	8a 00                	mov    (%eax),%al
  80273b:	84 c0                	test   %al,%al
  80273d:	75 ea                	jne    802729 <strfind+0xe>
  80273f:	eb 01                	jmp    802742 <strfind+0x27>
		if (*s == c)
			break;
  802741:	90                   	nop
	return (char *) s;
  802742:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802745:	c9                   	leave  
  802746:	c3                   	ret    

00802747 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802747:	55                   	push   %ebp
  802748:	89 e5                	mov    %esp,%ebp
  80274a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80274d:	8b 45 08             	mov    0x8(%ebp),%eax
  802750:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802753:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802757:	76 63                	jbe    8027bc <memset+0x75>
		uint64 data_block = c;
  802759:	8b 45 0c             	mov    0xc(%ebp),%eax
  80275c:	99                   	cltd   
  80275d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802760:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802763:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802766:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802769:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80276d:	c1 e0 08             	shl    $0x8,%eax
  802770:	09 45 f0             	or     %eax,-0x10(%ebp)
  802773:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802776:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802779:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80277c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802780:	c1 e0 10             	shl    $0x10,%eax
  802783:	09 45 f0             	or     %eax,-0x10(%ebp)
  802786:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802789:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80278f:	89 c2                	mov    %eax,%edx
  802791:	b8 00 00 00 00       	mov    $0x0,%eax
  802796:	09 45 f0             	or     %eax,-0x10(%ebp)
  802799:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80279c:	eb 18                	jmp    8027b6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80279e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8027a1:	8d 41 08             	lea    0x8(%ecx),%eax
  8027a4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8027a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027aa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ad:	89 01                	mov    %eax,(%ecx)
  8027af:	89 51 04             	mov    %edx,0x4(%ecx)
  8027b2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8027b6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8027ba:	77 e2                	ja     80279e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8027bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027c0:	74 23                	je     8027e5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8027c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027c8:	eb 0e                	jmp    8027d8 <memset+0x91>
			*p8++ = (uint8)c;
  8027ca:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027cd:	8d 50 01             	lea    0x1(%eax),%edx
  8027d0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8027d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027db:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027de:	89 55 10             	mov    %edx,0x10(%ebp)
  8027e1:	85 c0                	test   %eax,%eax
  8027e3:	75 e5                	jne    8027ca <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8027e5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027e8:	c9                   	leave  
  8027e9:	c3                   	ret    

008027ea <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8027ea:	55                   	push   %ebp
  8027eb:	89 e5                	mov    %esp,%ebp
  8027ed:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8027f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8027f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8027fc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802800:	76 24                	jbe    802826 <memcpy+0x3c>
		while(n >= 8){
  802802:	eb 1c                	jmp    802820 <memcpy+0x36>
			*d64 = *s64;
  802804:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802807:	8b 50 04             	mov    0x4(%eax),%edx
  80280a:	8b 00                	mov    (%eax),%eax
  80280c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80280f:	89 01                	mov    %eax,(%ecx)
  802811:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802814:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802818:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80281c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802820:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802824:	77 de                	ja     802804 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802826:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80282a:	74 31                	je     80285d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80282c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80282f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802832:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802835:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802838:	eb 16                	jmp    802850 <memcpy+0x66>
			*d8++ = *s8++;
  80283a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283d:	8d 50 01             	lea    0x1(%eax),%edx
  802840:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802843:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802846:	8d 4a 01             	lea    0x1(%edx),%ecx
  802849:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80284c:	8a 12                	mov    (%edx),%dl
  80284e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802850:	8b 45 10             	mov    0x10(%ebp),%eax
  802853:	8d 50 ff             	lea    -0x1(%eax),%edx
  802856:	89 55 10             	mov    %edx,0x10(%ebp)
  802859:	85 c0                	test   %eax,%eax
  80285b:	75 dd                	jne    80283a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80285d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802860:	c9                   	leave  
  802861:	c3                   	ret    

00802862 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802862:	55                   	push   %ebp
  802863:	89 e5                	mov    %esp,%ebp
  802865:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802868:	8b 45 0c             	mov    0xc(%ebp),%eax
  80286b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80286e:	8b 45 08             	mov    0x8(%ebp),%eax
  802871:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802874:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802877:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80287a:	73 50                	jae    8028cc <memmove+0x6a>
  80287c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80287f:	8b 45 10             	mov    0x10(%ebp),%eax
  802882:	01 d0                	add    %edx,%eax
  802884:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802887:	76 43                	jbe    8028cc <memmove+0x6a>
		s += n;
  802889:	8b 45 10             	mov    0x10(%ebp),%eax
  80288c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80288f:	8b 45 10             	mov    0x10(%ebp),%eax
  802892:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802895:	eb 10                	jmp    8028a7 <memmove+0x45>
			*--d = *--s;
  802897:	ff 4d f8             	decl   -0x8(%ebp)
  80289a:	ff 4d fc             	decl   -0x4(%ebp)
  80289d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a0:	8a 10                	mov    (%eax),%dl
  8028a2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028a5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8028a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8028aa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028ad:	89 55 10             	mov    %edx,0x10(%ebp)
  8028b0:	85 c0                	test   %eax,%eax
  8028b2:	75 e3                	jne    802897 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8028b4:	eb 23                	jmp    8028d9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8028b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028b9:	8d 50 01             	lea    0x1(%eax),%edx
  8028bc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8028bf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8028c2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8028c5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8028c8:	8a 12                	mov    (%edx),%dl
  8028ca:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8028cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8028cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028d2:	89 55 10             	mov    %edx,0x10(%ebp)
  8028d5:	85 c0                	test   %eax,%eax
  8028d7:	75 dd                	jne    8028b6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8028d9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028dc:	c9                   	leave  
  8028dd:	c3                   	ret    

008028de <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8028de:	55                   	push   %ebp
  8028df:	89 e5                	mov    %esp,%ebp
  8028e1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8028e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8028ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ed:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8028f0:	eb 2a                	jmp    80291c <memcmp+0x3e>
		if (*s1 != *s2)
  8028f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f5:	8a 10                	mov    (%eax),%dl
  8028f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028fa:	8a 00                	mov    (%eax),%al
  8028fc:	38 c2                	cmp    %al,%dl
  8028fe:	74 16                	je     802916 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802900:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802903:	8a 00                	mov    (%eax),%al
  802905:	0f b6 d0             	movzbl %al,%edx
  802908:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80290b:	8a 00                	mov    (%eax),%al
  80290d:	0f b6 c0             	movzbl %al,%eax
  802910:	29 c2                	sub    %eax,%edx
  802912:	89 d0                	mov    %edx,%eax
  802914:	eb 18                	jmp    80292e <memcmp+0x50>
		s1++, s2++;
  802916:	ff 45 fc             	incl   -0x4(%ebp)
  802919:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80291c:	8b 45 10             	mov    0x10(%ebp),%eax
  80291f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802922:	89 55 10             	mov    %edx,0x10(%ebp)
  802925:	85 c0                	test   %eax,%eax
  802927:	75 c9                	jne    8028f2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802929:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80292e:	c9                   	leave  
  80292f:	c3                   	ret    

00802930 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802930:	55                   	push   %ebp
  802931:	89 e5                	mov    %esp,%ebp
  802933:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802936:	8b 55 08             	mov    0x8(%ebp),%edx
  802939:	8b 45 10             	mov    0x10(%ebp),%eax
  80293c:	01 d0                	add    %edx,%eax
  80293e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802941:	eb 15                	jmp    802958 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802943:	8b 45 08             	mov    0x8(%ebp),%eax
  802946:	8a 00                	mov    (%eax),%al
  802948:	0f b6 d0             	movzbl %al,%edx
  80294b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80294e:	0f b6 c0             	movzbl %al,%eax
  802951:	39 c2                	cmp    %eax,%edx
  802953:	74 0d                	je     802962 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802955:	ff 45 08             	incl   0x8(%ebp)
  802958:	8b 45 08             	mov    0x8(%ebp),%eax
  80295b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80295e:	72 e3                	jb     802943 <memfind+0x13>
  802960:	eb 01                	jmp    802963 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802962:	90                   	nop
	return (void *) s;
  802963:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802966:	c9                   	leave  
  802967:	c3                   	ret    

00802968 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802968:	55                   	push   %ebp
  802969:	89 e5                	mov    %esp,%ebp
  80296b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80296e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802975:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80297c:	eb 03                	jmp    802981 <strtol+0x19>
		s++;
  80297e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802981:	8b 45 08             	mov    0x8(%ebp),%eax
  802984:	8a 00                	mov    (%eax),%al
  802986:	3c 20                	cmp    $0x20,%al
  802988:	74 f4                	je     80297e <strtol+0x16>
  80298a:	8b 45 08             	mov    0x8(%ebp),%eax
  80298d:	8a 00                	mov    (%eax),%al
  80298f:	3c 09                	cmp    $0x9,%al
  802991:	74 eb                	je     80297e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802993:	8b 45 08             	mov    0x8(%ebp),%eax
  802996:	8a 00                	mov    (%eax),%al
  802998:	3c 2b                	cmp    $0x2b,%al
  80299a:	75 05                	jne    8029a1 <strtol+0x39>
		s++;
  80299c:	ff 45 08             	incl   0x8(%ebp)
  80299f:	eb 13                	jmp    8029b4 <strtol+0x4c>
	else if (*s == '-')
  8029a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a4:	8a 00                	mov    (%eax),%al
  8029a6:	3c 2d                	cmp    $0x2d,%al
  8029a8:	75 0a                	jne    8029b4 <strtol+0x4c>
		s++, neg = 1;
  8029aa:	ff 45 08             	incl   0x8(%ebp)
  8029ad:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8029b4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029b8:	74 06                	je     8029c0 <strtol+0x58>
  8029ba:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8029be:	75 20                	jne    8029e0 <strtol+0x78>
  8029c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c3:	8a 00                	mov    (%eax),%al
  8029c5:	3c 30                	cmp    $0x30,%al
  8029c7:	75 17                	jne    8029e0 <strtol+0x78>
  8029c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029cc:	40                   	inc    %eax
  8029cd:	8a 00                	mov    (%eax),%al
  8029cf:	3c 78                	cmp    $0x78,%al
  8029d1:	75 0d                	jne    8029e0 <strtol+0x78>
		s += 2, base = 16;
  8029d3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8029d7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8029de:	eb 28                	jmp    802a08 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8029e0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029e4:	75 15                	jne    8029fb <strtol+0x93>
  8029e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e9:	8a 00                	mov    (%eax),%al
  8029eb:	3c 30                	cmp    $0x30,%al
  8029ed:	75 0c                	jne    8029fb <strtol+0x93>
		s++, base = 8;
  8029ef:	ff 45 08             	incl   0x8(%ebp)
  8029f2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8029f9:	eb 0d                	jmp    802a08 <strtol+0xa0>
	else if (base == 0)
  8029fb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029ff:	75 07                	jne    802a08 <strtol+0xa0>
		base = 10;
  802a01:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802a08:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0b:	8a 00                	mov    (%eax),%al
  802a0d:	3c 2f                	cmp    $0x2f,%al
  802a0f:	7e 19                	jle    802a2a <strtol+0xc2>
  802a11:	8b 45 08             	mov    0x8(%ebp),%eax
  802a14:	8a 00                	mov    (%eax),%al
  802a16:	3c 39                	cmp    $0x39,%al
  802a18:	7f 10                	jg     802a2a <strtol+0xc2>
			dig = *s - '0';
  802a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1d:	8a 00                	mov    (%eax),%al
  802a1f:	0f be c0             	movsbl %al,%eax
  802a22:	83 e8 30             	sub    $0x30,%eax
  802a25:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a28:	eb 42                	jmp    802a6c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802a2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2d:	8a 00                	mov    (%eax),%al
  802a2f:	3c 60                	cmp    $0x60,%al
  802a31:	7e 19                	jle    802a4c <strtol+0xe4>
  802a33:	8b 45 08             	mov    0x8(%ebp),%eax
  802a36:	8a 00                	mov    (%eax),%al
  802a38:	3c 7a                	cmp    $0x7a,%al
  802a3a:	7f 10                	jg     802a4c <strtol+0xe4>
			dig = *s - 'a' + 10;
  802a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3f:	8a 00                	mov    (%eax),%al
  802a41:	0f be c0             	movsbl %al,%eax
  802a44:	83 e8 57             	sub    $0x57,%eax
  802a47:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a4a:	eb 20                	jmp    802a6c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4f:	8a 00                	mov    (%eax),%al
  802a51:	3c 40                	cmp    $0x40,%al
  802a53:	7e 39                	jle    802a8e <strtol+0x126>
  802a55:	8b 45 08             	mov    0x8(%ebp),%eax
  802a58:	8a 00                	mov    (%eax),%al
  802a5a:	3c 5a                	cmp    $0x5a,%al
  802a5c:	7f 30                	jg     802a8e <strtol+0x126>
			dig = *s - 'A' + 10;
  802a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a61:	8a 00                	mov    (%eax),%al
  802a63:	0f be c0             	movsbl %al,%eax
  802a66:	83 e8 37             	sub    $0x37,%eax
  802a69:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802a6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a6f:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a72:	7d 19                	jge    802a8d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802a74:	ff 45 08             	incl   0x8(%ebp)
  802a77:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a7a:	0f af 45 10          	imul   0x10(%ebp),%eax
  802a7e:	89 c2                	mov    %eax,%edx
  802a80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a83:	01 d0                	add    %edx,%eax
  802a85:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802a88:	e9 7b ff ff ff       	jmp    802a08 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802a8d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802a8e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802a92:	74 08                	je     802a9c <strtol+0x134>
		*endptr = (char *) s;
  802a94:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a97:	8b 55 08             	mov    0x8(%ebp),%edx
  802a9a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802a9c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802aa0:	74 07                	je     802aa9 <strtol+0x141>
  802aa2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa5:	f7 d8                	neg    %eax
  802aa7:	eb 03                	jmp    802aac <strtol+0x144>
  802aa9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802aac:	c9                   	leave  
  802aad:	c3                   	ret    

00802aae <ltostr>:

void
ltostr(long value, char *str)
{
  802aae:	55                   	push   %ebp
  802aaf:	89 e5                	mov    %esp,%ebp
  802ab1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ab4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802abb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ac2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ac6:	79 13                	jns    802adb <ltostr+0x2d>
	{
		neg = 1;
  802ac8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802acf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ad5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802ad8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802adb:	8b 45 08             	mov    0x8(%ebp),%eax
  802ade:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802ae3:	99                   	cltd   
  802ae4:	f7 f9                	idiv   %ecx
  802ae6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802ae9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aec:	8d 50 01             	lea    0x1(%eax),%edx
  802aef:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802af2:	89 c2                	mov    %eax,%edx
  802af4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af7:	01 d0                	add    %edx,%eax
  802af9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802afc:	83 c2 30             	add    $0x30,%edx
  802aff:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802b01:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802b04:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802b09:	f7 e9                	imul   %ecx
  802b0b:	c1 fa 02             	sar    $0x2,%edx
  802b0e:	89 c8                	mov    %ecx,%eax
  802b10:	c1 f8 1f             	sar    $0x1f,%eax
  802b13:	29 c2                	sub    %eax,%edx
  802b15:	89 d0                	mov    %edx,%eax
  802b17:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802b1a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b1e:	75 bb                	jne    802adb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802b20:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802b27:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b2a:	48                   	dec    %eax
  802b2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802b2e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b32:	74 3d                	je     802b71 <ltostr+0xc3>
		start = 1 ;
  802b34:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802b3b:	eb 34                	jmp    802b71 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802b3d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b40:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b43:	01 d0                	add    %edx,%eax
  802b45:	8a 00                	mov    (%eax),%al
  802b47:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802b4a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b50:	01 c2                	add    %eax,%edx
  802b52:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802b55:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b58:	01 c8                	add    %ecx,%eax
  802b5a:	8a 00                	mov    (%eax),%al
  802b5c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802b5e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b61:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b64:	01 c2                	add    %eax,%edx
  802b66:	8a 45 eb             	mov    -0x15(%ebp),%al
  802b69:	88 02                	mov    %al,(%edx)
		start++ ;
  802b6b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802b6e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802b71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b74:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b77:	7c c4                	jl     802b3d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802b79:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802b7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b7f:	01 d0                	add    %edx,%eax
  802b81:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802b84:	90                   	nop
  802b85:	c9                   	leave  
  802b86:	c3                   	ret    

00802b87 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802b87:	55                   	push   %ebp
  802b88:	89 e5                	mov    %esp,%ebp
  802b8a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802b8d:	ff 75 08             	pushl  0x8(%ebp)
  802b90:	e8 c4 f9 ff ff       	call   802559 <strlen>
  802b95:	83 c4 04             	add    $0x4,%esp
  802b98:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802b9b:	ff 75 0c             	pushl  0xc(%ebp)
  802b9e:	e8 b6 f9 ff ff       	call   802559 <strlen>
  802ba3:	83 c4 04             	add    $0x4,%esp
  802ba6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802ba9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802bb0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802bb7:	eb 17                	jmp    802bd0 <strcconcat+0x49>
		final[s] = str1[s] ;
  802bb9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bbc:	8b 45 10             	mov    0x10(%ebp),%eax
  802bbf:	01 c2                	add    %eax,%edx
  802bc1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc7:	01 c8                	add    %ecx,%eax
  802bc9:	8a 00                	mov    (%eax),%al
  802bcb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802bcd:	ff 45 fc             	incl   -0x4(%ebp)
  802bd0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bd3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bd6:	7c e1                	jl     802bb9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802bd8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802bdf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802be6:	eb 1f                	jmp    802c07 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802be8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802beb:	8d 50 01             	lea    0x1(%eax),%edx
  802bee:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802bf1:	89 c2                	mov    %eax,%edx
  802bf3:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf6:	01 c2                	add    %eax,%edx
  802bf8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802bfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bfe:	01 c8                	add    %ecx,%eax
  802c00:	8a 00                	mov    (%eax),%al
  802c02:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802c04:	ff 45 f8             	incl   -0x8(%ebp)
  802c07:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c0a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c0d:	7c d9                	jl     802be8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802c0f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c12:	8b 45 10             	mov    0x10(%ebp),%eax
  802c15:	01 d0                	add    %edx,%eax
  802c17:	c6 00 00             	movb   $0x0,(%eax)
}
  802c1a:	90                   	nop
  802c1b:	c9                   	leave  
  802c1c:	c3                   	ret    

00802c1d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802c1d:	55                   	push   %ebp
  802c1e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802c20:	8b 45 14             	mov    0x14(%ebp),%eax
  802c23:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802c29:	8b 45 14             	mov    0x14(%ebp),%eax
  802c2c:	8b 00                	mov    (%eax),%eax
  802c2e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c35:	8b 45 10             	mov    0x10(%ebp),%eax
  802c38:	01 d0                	add    %edx,%eax
  802c3a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c40:	eb 0c                	jmp    802c4e <strsplit+0x31>
			*string++ = 0;
  802c42:	8b 45 08             	mov    0x8(%ebp),%eax
  802c45:	8d 50 01             	lea    0x1(%eax),%edx
  802c48:	89 55 08             	mov    %edx,0x8(%ebp)
  802c4b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c4e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c51:	8a 00                	mov    (%eax),%al
  802c53:	84 c0                	test   %al,%al
  802c55:	74 18                	je     802c6f <strsplit+0x52>
  802c57:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5a:	8a 00                	mov    (%eax),%al
  802c5c:	0f be c0             	movsbl %al,%eax
  802c5f:	50                   	push   %eax
  802c60:	ff 75 0c             	pushl  0xc(%ebp)
  802c63:	e8 83 fa ff ff       	call   8026eb <strchr>
  802c68:	83 c4 08             	add    $0x8,%esp
  802c6b:	85 c0                	test   %eax,%eax
  802c6d:	75 d3                	jne    802c42 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c72:	8a 00                	mov    (%eax),%al
  802c74:	84 c0                	test   %al,%al
  802c76:	74 5a                	je     802cd2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802c78:	8b 45 14             	mov    0x14(%ebp),%eax
  802c7b:	8b 00                	mov    (%eax),%eax
  802c7d:	83 f8 0f             	cmp    $0xf,%eax
  802c80:	75 07                	jne    802c89 <strsplit+0x6c>
		{
			return 0;
  802c82:	b8 00 00 00 00       	mov    $0x0,%eax
  802c87:	eb 66                	jmp    802cef <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802c89:	8b 45 14             	mov    0x14(%ebp),%eax
  802c8c:	8b 00                	mov    (%eax),%eax
  802c8e:	8d 48 01             	lea    0x1(%eax),%ecx
  802c91:	8b 55 14             	mov    0x14(%ebp),%edx
  802c94:	89 0a                	mov    %ecx,(%edx)
  802c96:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c9d:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca0:	01 c2                	add    %eax,%edx
  802ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802ca7:	eb 03                	jmp    802cac <strsplit+0x8f>
			string++;
  802ca9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802cac:	8b 45 08             	mov    0x8(%ebp),%eax
  802caf:	8a 00                	mov    (%eax),%al
  802cb1:	84 c0                	test   %al,%al
  802cb3:	74 8b                	je     802c40 <strsplit+0x23>
  802cb5:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb8:	8a 00                	mov    (%eax),%al
  802cba:	0f be c0             	movsbl %al,%eax
  802cbd:	50                   	push   %eax
  802cbe:	ff 75 0c             	pushl  0xc(%ebp)
  802cc1:	e8 25 fa ff ff       	call   8026eb <strchr>
  802cc6:	83 c4 08             	add    $0x8,%esp
  802cc9:	85 c0                	test   %eax,%eax
  802ccb:	74 dc                	je     802ca9 <strsplit+0x8c>
			string++;
	}
  802ccd:	e9 6e ff ff ff       	jmp    802c40 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802cd2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802cd3:	8b 45 14             	mov    0x14(%ebp),%eax
  802cd6:	8b 00                	mov    (%eax),%eax
  802cd8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802cdf:	8b 45 10             	mov    0x10(%ebp),%eax
  802ce2:	01 d0                	add    %edx,%eax
  802ce4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802cea:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802cef:	c9                   	leave  
  802cf0:	c3                   	ret    

00802cf1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802cf1:	55                   	push   %ebp
  802cf2:	89 e5                	mov    %esp,%ebp
  802cf4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802cfd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d04:	eb 4a                	jmp    802d50 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802d06:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d09:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0c:	01 c2                	add    %eax,%edx
  802d0e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d11:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d14:	01 c8                	add    %ecx,%eax
  802d16:	8a 00                	mov    (%eax),%al
  802d18:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802d1a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d20:	01 d0                	add    %edx,%eax
  802d22:	8a 00                	mov    (%eax),%al
  802d24:	3c 40                	cmp    $0x40,%al
  802d26:	7e 25                	jle    802d4d <str2lower+0x5c>
  802d28:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d2e:	01 d0                	add    %edx,%eax
  802d30:	8a 00                	mov    (%eax),%al
  802d32:	3c 5a                	cmp    $0x5a,%al
  802d34:	7f 17                	jg     802d4d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802d36:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d39:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3c:	01 d0                	add    %edx,%eax
  802d3e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d41:	8b 55 08             	mov    0x8(%ebp),%edx
  802d44:	01 ca                	add    %ecx,%edx
  802d46:	8a 12                	mov    (%edx),%dl
  802d48:	83 c2 20             	add    $0x20,%edx
  802d4b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802d4d:	ff 45 fc             	incl   -0x4(%ebp)
  802d50:	ff 75 0c             	pushl  0xc(%ebp)
  802d53:	e8 01 f8 ff ff       	call   802559 <strlen>
  802d58:	83 c4 04             	add    $0x4,%esp
  802d5b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d5e:	7f a6                	jg     802d06 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802d60:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d63:	c9                   	leave  
  802d64:	c3                   	ret    

00802d65 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802d65:	55                   	push   %ebp
  802d66:	89 e5                	mov    %esp,%ebp
  802d68:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802d6b:	a1 10 60 80 00       	mov    0x806010,%eax
  802d70:	85 c0                	test   %eax,%eax
  802d72:	74 2d                	je     802da1 <uheap_init+0x3c>
	{
		buddy_init();
  802d74:	e8 38 0d 00 00       	call   803ab1 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802d79:	e8 e2 0b 00 00       	call   803960 <sys_get_uheap_strategy>
  802d7e:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802d83:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802d8a:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802d8d:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802d94:	00 00 80 
		__firstTimeFlag = 0;
  802d97:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  802d9e:	00 00 00 
	}
}
  802da1:	90                   	nop
  802da2:	c9                   	leave  
  802da3:	c3                   	ret    

00802da4 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  802da4:	55                   	push   %ebp
  802da5:	89 e5                	mov    %esp,%ebp
  802da7:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802daa:	8b 45 08             	mov    0x8(%ebp),%eax
  802dad:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802db0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802db3:	05 00 00 00 80       	add    $0x80000000,%eax
  802db8:	c1 e8 0c             	shr    $0xc,%eax
  802dbb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802dbe:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802dc1:	c9                   	leave  
  802dc2:	c3                   	ret    

00802dc3 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  802dc3:	55                   	push   %ebp
  802dc4:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  802dc6:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc9:	05 00 00 08 00       	add    $0x80000,%eax
  802dce:	c1 e0 0c             	shl    $0xc,%eax
}
  802dd1:	5d                   	pop    %ebp
  802dd2:	c3                   	ret    

00802dd3 <uremgap>:

void uremgap(uint32 curgap)
{
  802dd3:	55                   	push   %ebp
  802dd4:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  802dd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd9:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802de0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802de5:	74 1d                	je     802e04 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  802de7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dea:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802df1:	8b 55 08             	mov    0x8(%ebp),%edx
  802df4:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  802dfb:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  802e02:	eb 0f                	jmp    802e13 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  802e04:	8b 45 08             	mov    0x8(%ebp),%eax
  802e07:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802e0e:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  802e13:	8b 45 08             	mov    0x8(%ebp),%eax
  802e16:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802e1d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802e22:	74 1d                	je     802e41 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  802e24:	8b 45 08             	mov    0x8(%ebp),%eax
  802e27:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  802e2e:	8b 55 08             	mov    0x8(%ebp),%edx
  802e31:	8b 14 95 60 63 9c 00 	mov    0x9c6360(,%edx,4),%edx
  802e38:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
  802e3f:	eb 0f                	jmp    802e50 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  802e41:	8b 45 08             	mov    0x8(%ebp),%eax
  802e44:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802e4b:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  802e50:	8b 45 08             	mov    0x8(%ebp),%eax
  802e53:	c7 04 85 60 63 9c 00 	movl   $0xa0000000,0x9c6360(,%eax,4)
  802e5a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  802e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e61:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  802e68:	00 00 00 a0 
}
  802e6c:	90                   	nop
  802e6d:	5d                   	pop    %ebp
  802e6e:	c3                   	ret    

00802e6f <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802e6f:	55                   	push   %ebp
  802e70:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802e72:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e75:	8b 55 08             	mov    0x8(%ebp),%edx
  802e78:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)

    if (idxafter == UMAXXING)
  802e7f:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  802e86:	75 1a                	jne    802ea2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  802e88:	8b 15 08 60 80 00    	mov    0x806008,%edx
  802e8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e91:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
        UFirstGap = curgap;
  802e98:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e9b:	a3 08 60 80 00       	mov    %eax,0x806008
  802ea0:	eb 21                	jmp    802ec3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea5:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  802eac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eaf:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
        unext[idxafter] = curgap;
  802eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb9:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ebc:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  802ec3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ec6:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802ecd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802ed2:	74 16                	je     802eea <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802ed4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ed7:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  802ede:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ee1:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    else
        ULastGap = curgap;
}
  802ee8:	eb 08                	jmp    802ef2 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802eea:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eed:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  802ef2:	90                   	nop
  802ef3:	5d                   	pop    %ebp
  802ef4:	c3                   	ret    

00802ef5 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802ef5:	55                   	push   %ebp
  802ef6:	89 e5                	mov    %esp,%ebp
  802ef8:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802efb:	83 ec 0c             	sub    $0xc,%esp
  802efe:	68 00 10 00 00       	push   $0x1000
  802f03:	e8 6a 00 00 00       	call   802f72 <malloc>
  802f08:	83 c4 10             	add    $0x10,%esp
  802f0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  802f0e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f12:	75 07                	jne    802f1b <create_buddy_space+0x26>
  802f14:	b8 00 00 00 00       	mov    $0x0,%eax
  802f19:	eb 22                	jmp    802f3d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802f1b:	83 ec 0c             	sub    $0xc,%esp
  802f1e:	ff 75 f4             	pushl  -0xc(%ebp)
  802f21:	e8 7e fe ff ff       	call   802da4 <ugetindex>
  802f26:	83 c4 10             	add    $0x10,%esp
  802f29:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802f2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f2f:	c7 04 85 a0 63 ac 00 	movl   $0x1,0xac63a0(,%eax,4)
  802f36:	01 00 00 00 
	return va;
  802f3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f3d:	c9                   	leave  
  802f3e:	c3                   	ret    

00802f3f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802f3f:	55                   	push   %ebp
  802f40:	89 e5                	mov    %esp,%ebp
  802f42:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802f45:	ff 75 08             	pushl  0x8(%ebp)
  802f48:	e8 57 fe ff ff       	call   802da4 <ugetindex>
  802f4d:	83 c4 04             	add    $0x4,%esp
  802f50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  802f53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f56:	c7 04 85 a0 63 ac 00 	movl   $0x0,0xac63a0(,%eax,4)
  802f5d:	00 00 00 00 
	free(va);
  802f61:	83 ec 0c             	sub    $0xc,%esp
  802f64:	ff 75 08             	pushl  0x8(%ebp)
  802f67:	e8 4c 02 00 00       	call   8031b8 <free>
  802f6c:	83 c4 10             	add    $0x10,%esp
}
  802f6f:	90                   	nop
  802f70:	c9                   	leave  
  802f71:	c3                   	ret    

00802f72 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802f72:	55                   	push   %ebp
  802f73:	89 e5                	mov    %esp,%ebp
  802f75:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802f78:	e8 e8 fd ff ff       	call   802d65 <uheap_init>
	if (size == 0) return NULL ;
  802f7d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f81:	75 0a                	jne    802f8d <malloc+0x1b>
  802f83:	b8 00 00 00 00       	mov    $0x0,%eax
  802f88:	e9 29 02 00 00       	jmp    8031b6 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802f8d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  802f94:	77 13                	ja     802fa9 <malloc+0x37>
  802f96:	83 ec 0c             	sub    $0xc,%esp
  802f99:	ff 75 08             	pushl  0x8(%ebp)
  802f9c:	e8 ca 0b 00 00       	call   803b6b <alloc_block>
  802fa1:	83 c4 10             	add    $0x10,%esp
  802fa4:	e9 0d 02 00 00       	jmp    8031b6 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802fa9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802fb0:	76 0a                	jbe    802fbc <malloc+0x4a>
  802fb2:	b8 00 00 00 00       	mov    $0x0,%eax
  802fb7:	e9 fa 01 00 00       	jmp    8031b6 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802fbc:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802fc3:	8b 55 08             	mov    0x8(%ebp),%edx
  802fc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc9:	01 d0                	add    %edx,%eax
  802fcb:	48                   	dec    %eax
  802fcc:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802fcf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fd2:	ba 00 00 00 00       	mov    $0x0,%edx
  802fd7:	f7 75 ec             	divl   -0x14(%ebp)
  802fda:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fdd:	29 d0                	sub    %edx,%eax
  802fdf:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  802fe2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802fe9:	a1 08 60 80 00       	mov    0x806008,%eax
  802fee:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ff1:	eb 4b                	jmp    80303e <malloc+0xcc>
	{
		if(usz[cur] == size){
  802ff3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff6:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802ffd:	3b 45 08             	cmp    0x8(%ebp),%eax
  803000:	75 08                	jne    80300a <malloc+0x98>
			mx = cur;
  803002:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803005:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803008:	eb 3d                	jmp    803047 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80300a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803011:	74 18                	je     80302b <malloc+0xb9>
  803013:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803016:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  80301d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803020:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803027:	39 c2                	cmp    %eax,%edx
  803029:	73 06                	jae    803031 <malloc+0xbf>
  80302b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803031:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803034:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80303b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80303e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803045:	75 ac                	jne    802ff3 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  803047:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80304e:	0f 84 a3 00 00 00    	je     8030f7 <malloc+0x185>
  803054:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803057:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80305e:	3b 45 08             	cmp    0x8(%ebp),%eax
  803061:	0f 86 90 00 00 00    	jbe    8030f7 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  803067:	83 ec 0c             	sub    $0xc,%esp
  80306a:	ff 75 f0             	pushl  -0x10(%ebp)
  80306d:	e8 51 fd ff ff       	call   802dc3 <ugetaddr>
  803072:	83 c4 10             	add    $0x10,%esp
  803075:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  803078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307b:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803082:	2b 45 08             	sub    0x8(%ebp),%eax
  803085:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  803088:	8b 45 08             	mov    0x8(%ebp),%eax
  80308b:	c1 e8 0c             	shr    $0xc,%eax
  80308e:	89 c2                	mov    %eax,%edx
  803090:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803093:	01 d0                	add    %edx,%eax
  803095:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  803098:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80309b:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8030a2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8030a5:	83 ec 0c             	sub    $0xc,%esp
  8030a8:	ff 75 f0             	pushl  -0x10(%ebp)
  8030ab:	e8 23 fd ff ff       	call   802dd3 <uremgap>
  8030b0:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8030b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b6:	8b 55 08             	mov    0x8(%ebp),%edx
  8030b9:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		usz[newadd] = newsz;
  8030c0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030c3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8030c6:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		uaddgap(prv, newadd);
  8030cd:	83 ec 08             	sub    $0x8,%esp
  8030d0:	ff 75 dc             	pushl  -0x24(%ebp)
  8030d3:	ff 75 d8             	pushl  -0x28(%ebp)
  8030d6:	e8 94 fd ff ff       	call   802e6f <uaddgap>
  8030db:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8030de:	83 ec 08             	sub    $0x8,%esp
  8030e1:	ff 75 08             	pushl  0x8(%ebp)
  8030e4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8030e7:	e8 a9 09 00 00       	call   803a95 <sys_allocate_user_mem>
  8030ec:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8030ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030f2:	e9 bf 00 00 00       	jmp    8031b6 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8030f7:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8030fe:	74 51                	je     803151 <malloc+0x1df>
  803100:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803103:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80310a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80310d:	75 42                	jne    803151 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80310f:	83 ec 0c             	sub    $0xc,%esp
  803112:	ff 75 f0             	pushl  -0x10(%ebp)
  803115:	e8 a9 fc ff ff       	call   802dc3 <ugetaddr>
  80311a:	83 c4 10             	add    $0x10,%esp
  80311d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803120:	83 ec 0c             	sub    $0xc,%esp
  803123:	ff 75 f0             	pushl  -0x10(%ebp)
  803126:	e8 a8 fc ff ff       	call   802dd3 <uremgap>
  80312b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80312e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803131:	8b 55 08             	mov    0x8(%ebp),%edx
  803134:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80313b:	83 ec 08             	sub    $0x8,%esp
  80313e:	ff 75 08             	pushl  0x8(%ebp)
  803141:	ff 75 d4             	pushl  -0x2c(%ebp)
  803144:	e8 4c 09 00 00       	call   803a95 <sys_allocate_user_mem>
  803149:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80314c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80314f:	eb 65                	jmp    8031b6 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803151:	a1 54 62 94 00       	mov    0x946254,%eax
  803156:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80315b:	29 c2                	sub    %eax,%edx
  80315d:	89 d0                	mov    %edx,%eax
  80315f:	3b 45 08             	cmp    0x8(%ebp),%eax
  803162:	73 07                	jae    80316b <malloc+0x1f9>
  803164:	b8 00 00 00 00       	mov    $0x0,%eax
  803169:	eb 4b                	jmp    8031b6 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  80316b:	a1 54 62 94 00       	mov    0x946254,%eax
  803170:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  803173:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803176:	83 ec 0c             	sub    $0xc,%esp
  803179:	50                   	push   %eax
  80317a:	e8 25 fc ff ff       	call   802da4 <ugetindex>
  80317f:	83 c4 10             	add    $0x10,%esp
  803182:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  803185:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803188:	8b 55 08             	mov    0x8(%ebp),%edx
  80318b:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		uheapPageAllocBreak += size;
  803192:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803198:	8b 45 08             	mov    0x8(%ebp),%eax
  80319b:	01 d0                	add    %edx,%eax
  80319d:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  8031a2:	83 ec 08             	sub    $0x8,%esp
  8031a5:	ff 75 08             	pushl  0x8(%ebp)
  8031a8:	ff 75 d0             	pushl  -0x30(%ebp)
  8031ab:	e8 e5 08 00 00       	call   803a95 <sys_allocate_user_mem>
  8031b0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8031b3:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8031b6:	c9                   	leave  
  8031b7:	c3                   	ret    

008031b8 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8031b8:	55                   	push   %ebp
  8031b9:	89 e5                	mov    %esp,%ebp
  8031bb:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8031be:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8031c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031c7:	85 c0                	test   %eax,%eax
  8031c9:	0f 89 fd 01 00 00    	jns    8033cc <free+0x214>
  8031cf:	a1 54 62 94 00       	mov    0x946254,%eax
  8031d4:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8031d7:	0f 83 ef 01 00 00    	jae    8033cc <free+0x214>
  8031dd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031e1:	0f 84 e5 01 00 00    	je     8033cc <free+0x214>
	uint32 index = ugetindex((void*)va);
  8031e7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8031ea:	50                   	push   %eax
  8031eb:	e8 b4 fb ff ff       	call   802da4 <ugetindex>
  8031f0:	83 c4 04             	add    $0x4,%esp
  8031f3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8031f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031f9:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  803200:	85 c0                	test   %eax,%eax
  803202:	74 13                	je     803217 <free+0x5f>
		free_block(virtual_address);
  803204:	83 ec 0c             	sub    $0xc,%esp
  803207:	ff 75 08             	pushl  0x8(%ebp)
  80320a:	e8 12 0e 00 00       	call   804021 <free_block>
  80320f:	83 c4 10             	add    $0x10,%esp
		return;
  803212:	e9 b9 01 00 00       	jmp    8033d0 <free+0x218>
	}
	uint32 size = usz[index];
  803217:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80321a:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803221:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  803224:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803227:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80322a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803231:	a1 08 60 80 00       	mov    0x806008,%eax
  803236:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803239:	eb 1b                	jmp    803256 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80323b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80323e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803241:	73 1e                	jae    803261 <free+0xa9>
  803243:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803246:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803249:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80324c:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803253:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803256:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80325d:	75 dc                	jne    80323b <free+0x83>
  80325f:	eb 01                	jmp    803262 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803261:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803262:	83 ec 08             	sub    $0x8,%esp
  803265:	ff 75 e0             	pushl  -0x20(%ebp)
  803268:	ff 75 f0             	pushl  -0x10(%ebp)
  80326b:	e8 ff fb ff ff       	call   802e6f <uaddgap>
  803270:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  803273:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803276:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80327d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803280:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803283:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  80328a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80328d:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  803294:	74 55                	je     8032eb <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  803296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803299:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032a0:	c1 e8 0c             	shr    $0xc,%eax
  8032a3:	89 c2                	mov    %eax,%edx
  8032a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a8:	01 d0                	add    %edx,%eax
  8032aa:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8032ad:	75 3c                	jne    8032eb <free+0x133>
			usz[cur] += usz[nxt];
  8032af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b2:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  8032b9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8032bc:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032c3:	01 c2                	add    %eax,%edx
  8032c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032c8:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			usz[nxt] = 0;
  8032cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8032d2:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8032d9:	00 00 00 00 
			uremgap(nxt);
  8032dd:	83 ec 0c             	sub    $0xc,%esp
  8032e0:	ff 75 dc             	pushl  -0x24(%ebp)
  8032e3:	e8 eb fa ff ff       	call   802dd3 <uremgap>
  8032e8:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8032eb:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8032f2:	74 5b                	je     80334f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8032f4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032f7:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032fe:	c1 e8 0c             	shr    $0xc,%eax
  803301:	89 c2                	mov    %eax,%edx
  803303:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803306:	01 d0                	add    %edx,%eax
  803308:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80330b:	75 42                	jne    80334f <free+0x197>
			usz[prv] += usz[cur];
  80330d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803310:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  803317:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80331a:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803321:	01 c2                	add    %eax,%edx
  803323:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803326:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			usz[cur] = 0;
  80332d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803330:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803337:	00 00 00 00 
			uremgap(cur);
  80333b:	83 ec 0c             	sub    $0xc,%esp
  80333e:	ff 75 e0             	pushl  -0x20(%ebp)
  803341:	e8 8d fa ff ff       	call   802dd3 <uremgap>
  803346:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803349:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80334c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80334f:	83 ec 08             	sub    $0x8,%esp
  803352:	ff 75 e4             	pushl  -0x1c(%ebp)
  803355:	ff 75 ec             	pushl  -0x14(%ebp)
  803358:	e8 1c 07 00 00       	call   803a79 <sys_free_user_mem>
  80335d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803360:	eb 5c                	jmp    8033be <free+0x206>
		uint32 tmp = ULastGap;
  803362:	a1 0c 60 80 00       	mov    0x80600c,%eax
  803367:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80336a:	83 ec 0c             	sub    $0xc,%esp
  80336d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803370:	e8 4e fa ff ff       	call   802dc3 <ugetaddr>
  803375:	83 c4 10             	add    $0x10,%esp
  803378:	89 c2                	mov    %eax,%edx
  80337a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80337d:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803384:	01 c2                	add    %eax,%edx
  803386:	a1 54 62 94 00       	mov    0x946254,%eax
  80338b:	39 c2                	cmp    %eax,%edx
  80338d:	75 40                	jne    8033cf <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80338f:	83 ec 0c             	sub    $0xc,%esp
  803392:	ff 75 d4             	pushl  -0x2c(%ebp)
  803395:	e8 29 fa ff ff       	call   802dc3 <ugetaddr>
  80339a:	83 c4 10             	add    $0x10,%esp
  80339d:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  8033a2:	83 ec 0c             	sub    $0xc,%esp
  8033a5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8033a8:	e8 26 fa ff ff       	call   802dd3 <uremgap>
  8033ad:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8033b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8033b3:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8033ba:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8033be:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8033c3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8033c8:	75 98                	jne    803362 <free+0x1aa>
  8033ca:	eb 04                	jmp    8033d0 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8033cc:	90                   	nop
  8033cd:	eb 01                	jmp    8033d0 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8033cf:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8033d0:	c9                   	leave  
  8033d1:	c3                   	ret    

008033d2 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8033d2:	55                   	push   %ebp
  8033d3:	89 e5                	mov    %esp,%ebp
  8033d5:	83 ec 38             	sub    $0x38,%esp
  8033d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8033db:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033de:	e8 82 f9 ff ff       	call   802d65 <uheap_init>
	if (size == 0) return NULL ;
  8033e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033e7:	75 0a                	jne    8033f3 <smalloc+0x21>
  8033e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ee:	e9 87 00 00 00       	jmp    80347a <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8033f3:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8033fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8033fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803400:	01 d0                	add    %edx,%eax
  803402:	48                   	dec    %eax
  803403:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803406:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803409:	ba 00 00 00 00       	mov    $0x0,%edx
  80340e:	f7 75 f4             	divl   -0xc(%ebp)
  803411:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803414:	29 d0                	sub    %edx,%eax
  803416:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803419:	83 ec 0c             	sub    $0xc,%esp
  80341c:	ff 75 ec             	pushl  -0x14(%ebp)
  80341f:	e8 4e fb ff ff       	call   802f72 <malloc>
  803424:	83 c4 10             	add    $0x10,%esp
  803427:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80342a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80342e:	75 07                	jne    803437 <smalloc+0x65>
  803430:	b8 00 00 00 00       	mov    $0x0,%eax
  803435:	eb 43                	jmp    80347a <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803437:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80343b:	ff 75 e8             	pushl  -0x18(%ebp)
  80343e:	50                   	push   %eax
  80343f:	ff 75 0c             	pushl  0xc(%ebp)
  803442:	ff 75 08             	pushl  0x8(%ebp)
  803445:	e8 eb 02 00 00       	call   803735 <sys_create_shared_object>
  80344a:	83 c4 10             	add    $0x10,%esp
  80344d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803450:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  803454:	74 0c                	je     803462 <smalloc+0x90>
  803456:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80345a:	74 06                	je     803462 <smalloc+0x90>
  80345c:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803460:	75 15                	jne    803477 <smalloc+0xa5>
		free(va);
  803462:	83 ec 0c             	sub    $0xc,%esp
  803465:	ff 75 e8             	pushl  -0x18(%ebp)
  803468:	e8 4b fd ff ff       	call   8031b8 <free>
  80346d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803470:	b8 00 00 00 00       	mov    $0x0,%eax
  803475:	eb 03                	jmp    80347a <smalloc+0xa8>
	}
	return va;
  803477:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80347a:	c9                   	leave  
  80347b:	c3                   	ret    

0080347c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80347c:	55                   	push   %ebp
  80347d:	89 e5                	mov    %esp,%ebp
  80347f:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803482:	e8 de f8 ff ff       	call   802d65 <uheap_init>
	//==============================================================
	int size = 0;
  803487:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80348e:	8b 45 08             	mov    0x8(%ebp),%eax
  803491:	83 ec 04             	sub    $0x4,%esp
  803494:	8d 55 e0             	lea    -0x20(%ebp),%edx
  803497:	52                   	push   %edx
  803498:	ff 75 0c             	pushl  0xc(%ebp)
  80349b:	50                   	push   %eax
  80349c:	e8 be 02 00 00       	call   80375f <sys_get_share_info>
  8034a1:	83 c4 10             	add    $0x10,%esp
  8034a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8034a7:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8034ab:	75 07                	jne    8034b4 <sget+0x38>
  8034ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8034b2:	eb 6b                	jmp    80351f <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8034b4:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8034bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034be:	89 c2                	mov    %eax,%edx
  8034c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034c3:	01 d0                	add    %edx,%eax
  8034c5:	48                   	dec    %eax
  8034c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8034c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034cc:	ba 00 00 00 00       	mov    $0x0,%edx
  8034d1:	f7 75 f0             	divl   -0x10(%ebp)
  8034d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034d7:	29 d0                	sub    %edx,%eax
  8034d9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8034dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034df:	83 ec 0c             	sub    $0xc,%esp
  8034e2:	50                   	push   %eax
  8034e3:	e8 8a fa ff ff       	call   802f72 <malloc>
  8034e8:	83 c4 10             	add    $0x10,%esp
  8034eb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8034ee:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8034f2:	75 07                	jne    8034fb <sget+0x7f>
  8034f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8034f9:	eb 24                	jmp    80351f <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8034fb:	83 ec 08             	sub    $0x8,%esp
  8034fe:	ff 75 e8             	pushl  -0x18(%ebp)
  803501:	ff 75 f4             	pushl  -0xc(%ebp)
  803504:	e8 74 02 00 00       	call   80377d <sys_get_shared_object>
  803509:	83 c4 10             	add    $0x10,%esp
  80350c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80350f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803513:	75 05                	jne    80351a <sget+0x9e>
  803515:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803518:	eb 05                	jmp    80351f <sget+0xa3>
	else return NULL;
  80351a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80351f:	c9                   	leave  
  803520:	c3                   	ret    

00803521 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803521:	55                   	push   %ebp
  803522:	89 e5                	mov    %esp,%ebp
  803524:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803527:	83 ec 04             	sub    $0x4,%esp
  80352a:	68 88 55 80 00       	push   $0x805588
  80352f:	68 10 01 00 00       	push   $0x110
  803534:	68 ac 55 80 00       	push   $0x8055ac
  803539:	e8 74 e6 ff ff       	call   801bb2 <_panic>

0080353e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80353e:	55                   	push   %ebp
  80353f:	89 e5                	mov    %esp,%ebp
  803541:	57                   	push   %edi
  803542:	56                   	push   %esi
  803543:	53                   	push   %ebx
  803544:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803547:	8b 45 08             	mov    0x8(%ebp),%eax
  80354a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80354d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803550:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803553:	8b 7d 18             	mov    0x18(%ebp),%edi
  803556:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803559:	cd 30                	int    $0x30
  80355b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80355e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803561:	83 c4 10             	add    $0x10,%esp
  803564:	5b                   	pop    %ebx
  803565:	5e                   	pop    %esi
  803566:	5f                   	pop    %edi
  803567:	5d                   	pop    %ebp
  803568:	c3                   	ret    

00803569 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803569:	55                   	push   %ebp
  80356a:	89 e5                	mov    %esp,%ebp
  80356c:	83 ec 04             	sub    $0x4,%esp
  80356f:	8b 45 10             	mov    0x10(%ebp),%eax
  803572:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803575:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803578:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80357c:	8b 45 08             	mov    0x8(%ebp),%eax
  80357f:	6a 00                	push   $0x0
  803581:	51                   	push   %ecx
  803582:	52                   	push   %edx
  803583:	ff 75 0c             	pushl  0xc(%ebp)
  803586:	50                   	push   %eax
  803587:	6a 00                	push   $0x0
  803589:	e8 b0 ff ff ff       	call   80353e <syscall>
  80358e:	83 c4 18             	add    $0x18,%esp
}
  803591:	90                   	nop
  803592:	c9                   	leave  
  803593:	c3                   	ret    

00803594 <sys_cgetc>:

int
sys_cgetc(void)
{
  803594:	55                   	push   %ebp
  803595:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803597:	6a 00                	push   $0x0
  803599:	6a 00                	push   $0x0
  80359b:	6a 00                	push   $0x0
  80359d:	6a 00                	push   $0x0
  80359f:	6a 00                	push   $0x0
  8035a1:	6a 02                	push   $0x2
  8035a3:	e8 96 ff ff ff       	call   80353e <syscall>
  8035a8:	83 c4 18             	add    $0x18,%esp
}
  8035ab:	c9                   	leave  
  8035ac:	c3                   	ret    

008035ad <sys_lock_cons>:

void sys_lock_cons(void)
{
  8035ad:	55                   	push   %ebp
  8035ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8035b0:	6a 00                	push   $0x0
  8035b2:	6a 00                	push   $0x0
  8035b4:	6a 00                	push   $0x0
  8035b6:	6a 00                	push   $0x0
  8035b8:	6a 00                	push   $0x0
  8035ba:	6a 03                	push   $0x3
  8035bc:	e8 7d ff ff ff       	call   80353e <syscall>
  8035c1:	83 c4 18             	add    $0x18,%esp
}
  8035c4:	90                   	nop
  8035c5:	c9                   	leave  
  8035c6:	c3                   	ret    

008035c7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8035c7:	55                   	push   %ebp
  8035c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8035ca:	6a 00                	push   $0x0
  8035cc:	6a 00                	push   $0x0
  8035ce:	6a 00                	push   $0x0
  8035d0:	6a 00                	push   $0x0
  8035d2:	6a 00                	push   $0x0
  8035d4:	6a 04                	push   $0x4
  8035d6:	e8 63 ff ff ff       	call   80353e <syscall>
  8035db:	83 c4 18             	add    $0x18,%esp
}
  8035de:	90                   	nop
  8035df:	c9                   	leave  
  8035e0:	c3                   	ret    

008035e1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8035e1:	55                   	push   %ebp
  8035e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8035e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8035ea:	6a 00                	push   $0x0
  8035ec:	6a 00                	push   $0x0
  8035ee:	6a 00                	push   $0x0
  8035f0:	52                   	push   %edx
  8035f1:	50                   	push   %eax
  8035f2:	6a 08                	push   $0x8
  8035f4:	e8 45 ff ff ff       	call   80353e <syscall>
  8035f9:	83 c4 18             	add    $0x18,%esp
}
  8035fc:	c9                   	leave  
  8035fd:	c3                   	ret    

008035fe <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8035fe:	55                   	push   %ebp
  8035ff:	89 e5                	mov    %esp,%ebp
  803601:	56                   	push   %esi
  803602:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803603:	8b 75 18             	mov    0x18(%ebp),%esi
  803606:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803609:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80360c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80360f:	8b 45 08             	mov    0x8(%ebp),%eax
  803612:	56                   	push   %esi
  803613:	53                   	push   %ebx
  803614:	51                   	push   %ecx
  803615:	52                   	push   %edx
  803616:	50                   	push   %eax
  803617:	6a 09                	push   $0x9
  803619:	e8 20 ff ff ff       	call   80353e <syscall>
  80361e:	83 c4 18             	add    $0x18,%esp
}
  803621:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803624:	5b                   	pop    %ebx
  803625:	5e                   	pop    %esi
  803626:	5d                   	pop    %ebp
  803627:	c3                   	ret    

00803628 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803628:	55                   	push   %ebp
  803629:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80362b:	6a 00                	push   $0x0
  80362d:	6a 00                	push   $0x0
  80362f:	6a 00                	push   $0x0
  803631:	6a 00                	push   $0x0
  803633:	ff 75 08             	pushl  0x8(%ebp)
  803636:	6a 0a                	push   $0xa
  803638:	e8 01 ff ff ff       	call   80353e <syscall>
  80363d:	83 c4 18             	add    $0x18,%esp
}
  803640:	c9                   	leave  
  803641:	c3                   	ret    

00803642 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803642:	55                   	push   %ebp
  803643:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803645:	6a 00                	push   $0x0
  803647:	6a 00                	push   $0x0
  803649:	6a 00                	push   $0x0
  80364b:	ff 75 0c             	pushl  0xc(%ebp)
  80364e:	ff 75 08             	pushl  0x8(%ebp)
  803651:	6a 0b                	push   $0xb
  803653:	e8 e6 fe ff ff       	call   80353e <syscall>
  803658:	83 c4 18             	add    $0x18,%esp
}
  80365b:	c9                   	leave  
  80365c:	c3                   	ret    

0080365d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80365d:	55                   	push   %ebp
  80365e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803660:	6a 00                	push   $0x0
  803662:	6a 00                	push   $0x0
  803664:	6a 00                	push   $0x0
  803666:	6a 00                	push   $0x0
  803668:	6a 00                	push   $0x0
  80366a:	6a 0c                	push   $0xc
  80366c:	e8 cd fe ff ff       	call   80353e <syscall>
  803671:	83 c4 18             	add    $0x18,%esp
}
  803674:	c9                   	leave  
  803675:	c3                   	ret    

00803676 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803676:	55                   	push   %ebp
  803677:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803679:	6a 00                	push   $0x0
  80367b:	6a 00                	push   $0x0
  80367d:	6a 00                	push   $0x0
  80367f:	6a 00                	push   $0x0
  803681:	6a 00                	push   $0x0
  803683:	6a 0d                	push   $0xd
  803685:	e8 b4 fe ff ff       	call   80353e <syscall>
  80368a:	83 c4 18             	add    $0x18,%esp
}
  80368d:	c9                   	leave  
  80368e:	c3                   	ret    

0080368f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80368f:	55                   	push   %ebp
  803690:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803692:	6a 00                	push   $0x0
  803694:	6a 00                	push   $0x0
  803696:	6a 00                	push   $0x0
  803698:	6a 00                	push   $0x0
  80369a:	6a 00                	push   $0x0
  80369c:	6a 0e                	push   $0xe
  80369e:	e8 9b fe ff ff       	call   80353e <syscall>
  8036a3:	83 c4 18             	add    $0x18,%esp
}
  8036a6:	c9                   	leave  
  8036a7:	c3                   	ret    

008036a8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8036a8:	55                   	push   %ebp
  8036a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8036ab:	6a 00                	push   $0x0
  8036ad:	6a 00                	push   $0x0
  8036af:	6a 00                	push   $0x0
  8036b1:	6a 00                	push   $0x0
  8036b3:	6a 00                	push   $0x0
  8036b5:	6a 0f                	push   $0xf
  8036b7:	e8 82 fe ff ff       	call   80353e <syscall>
  8036bc:	83 c4 18             	add    $0x18,%esp
}
  8036bf:	c9                   	leave  
  8036c0:	c3                   	ret    

008036c1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8036c1:	55                   	push   %ebp
  8036c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8036c4:	6a 00                	push   $0x0
  8036c6:	6a 00                	push   $0x0
  8036c8:	6a 00                	push   $0x0
  8036ca:	6a 00                	push   $0x0
  8036cc:	ff 75 08             	pushl  0x8(%ebp)
  8036cf:	6a 10                	push   $0x10
  8036d1:	e8 68 fe ff ff       	call   80353e <syscall>
  8036d6:	83 c4 18             	add    $0x18,%esp
}
  8036d9:	c9                   	leave  
  8036da:	c3                   	ret    

008036db <sys_scarce_memory>:

void sys_scarce_memory()
{
  8036db:	55                   	push   %ebp
  8036dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8036de:	6a 00                	push   $0x0
  8036e0:	6a 00                	push   $0x0
  8036e2:	6a 00                	push   $0x0
  8036e4:	6a 00                	push   $0x0
  8036e6:	6a 00                	push   $0x0
  8036e8:	6a 11                	push   $0x11
  8036ea:	e8 4f fe ff ff       	call   80353e <syscall>
  8036ef:	83 c4 18             	add    $0x18,%esp
}
  8036f2:	90                   	nop
  8036f3:	c9                   	leave  
  8036f4:	c3                   	ret    

008036f5 <sys_cputc>:

void
sys_cputc(const char c)
{
  8036f5:	55                   	push   %ebp
  8036f6:	89 e5                	mov    %esp,%ebp
  8036f8:	83 ec 04             	sub    $0x4,%esp
  8036fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8036fe:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803701:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803705:	6a 00                	push   $0x0
  803707:	6a 00                	push   $0x0
  803709:	6a 00                	push   $0x0
  80370b:	6a 00                	push   $0x0
  80370d:	50                   	push   %eax
  80370e:	6a 01                	push   $0x1
  803710:	e8 29 fe ff ff       	call   80353e <syscall>
  803715:	83 c4 18             	add    $0x18,%esp
}
  803718:	90                   	nop
  803719:	c9                   	leave  
  80371a:	c3                   	ret    

0080371b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80371b:	55                   	push   %ebp
  80371c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80371e:	6a 00                	push   $0x0
  803720:	6a 00                	push   $0x0
  803722:	6a 00                	push   $0x0
  803724:	6a 00                	push   $0x0
  803726:	6a 00                	push   $0x0
  803728:	6a 14                	push   $0x14
  80372a:	e8 0f fe ff ff       	call   80353e <syscall>
  80372f:	83 c4 18             	add    $0x18,%esp
}
  803732:	90                   	nop
  803733:	c9                   	leave  
  803734:	c3                   	ret    

00803735 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803735:	55                   	push   %ebp
  803736:	89 e5                	mov    %esp,%ebp
  803738:	83 ec 04             	sub    $0x4,%esp
  80373b:	8b 45 10             	mov    0x10(%ebp),%eax
  80373e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803741:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803744:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803748:	8b 45 08             	mov    0x8(%ebp),%eax
  80374b:	6a 00                	push   $0x0
  80374d:	51                   	push   %ecx
  80374e:	52                   	push   %edx
  80374f:	ff 75 0c             	pushl  0xc(%ebp)
  803752:	50                   	push   %eax
  803753:	6a 15                	push   $0x15
  803755:	e8 e4 fd ff ff       	call   80353e <syscall>
  80375a:	83 c4 18             	add    $0x18,%esp
}
  80375d:	c9                   	leave  
  80375e:	c3                   	ret    

0080375f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80375f:	55                   	push   %ebp
  803760:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803762:	8b 55 10             	mov    0x10(%ebp),%edx
  803765:	8b 45 0c             	mov    0xc(%ebp),%eax
  803768:	6a 00                	push   $0x0
  80376a:	6a 00                	push   $0x0
  80376c:	52                   	push   %edx
  80376d:	50                   	push   %eax
  80376e:	ff 75 08             	pushl  0x8(%ebp)
  803771:	6a 16                	push   $0x16
  803773:	e8 c6 fd ff ff       	call   80353e <syscall>
  803778:	83 c4 18             	add    $0x18,%esp
}
  80377b:	c9                   	leave  
  80377c:	c3                   	ret    

0080377d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80377d:	55                   	push   %ebp
  80377e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803780:	8b 55 0c             	mov    0xc(%ebp),%edx
  803783:	8b 45 08             	mov    0x8(%ebp),%eax
  803786:	6a 00                	push   $0x0
  803788:	6a 00                	push   $0x0
  80378a:	6a 00                	push   $0x0
  80378c:	52                   	push   %edx
  80378d:	50                   	push   %eax
  80378e:	6a 17                	push   $0x17
  803790:	e8 a9 fd ff ff       	call   80353e <syscall>
  803795:	83 c4 18             	add    $0x18,%esp
}
  803798:	c9                   	leave  
  803799:	c3                   	ret    

0080379a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80379a:	55                   	push   %ebp
  80379b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80379d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8037a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8037a3:	6a 00                	push   $0x0
  8037a5:	6a 00                	push   $0x0
  8037a7:	6a 00                	push   $0x0
  8037a9:	52                   	push   %edx
  8037aa:	50                   	push   %eax
  8037ab:	6a 18                	push   $0x18
  8037ad:	e8 8c fd ff ff       	call   80353e <syscall>
  8037b2:	83 c4 18             	add    $0x18,%esp
}
  8037b5:	c9                   	leave  
  8037b6:	c3                   	ret    

008037b7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8037b7:	55                   	push   %ebp
  8037b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8037ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8037bd:	6a 00                	push   $0x0
  8037bf:	ff 75 14             	pushl  0x14(%ebp)
  8037c2:	ff 75 10             	pushl  0x10(%ebp)
  8037c5:	ff 75 0c             	pushl  0xc(%ebp)
  8037c8:	50                   	push   %eax
  8037c9:	6a 19                	push   $0x19
  8037cb:	e8 6e fd ff ff       	call   80353e <syscall>
  8037d0:	83 c4 18             	add    $0x18,%esp
}
  8037d3:	c9                   	leave  
  8037d4:	c3                   	ret    

008037d5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8037d5:	55                   	push   %ebp
  8037d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8037d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8037db:	6a 00                	push   $0x0
  8037dd:	6a 00                	push   $0x0
  8037df:	6a 00                	push   $0x0
  8037e1:	6a 00                	push   $0x0
  8037e3:	50                   	push   %eax
  8037e4:	6a 1a                	push   $0x1a
  8037e6:	e8 53 fd ff ff       	call   80353e <syscall>
  8037eb:	83 c4 18             	add    $0x18,%esp
}
  8037ee:	90                   	nop
  8037ef:	c9                   	leave  
  8037f0:	c3                   	ret    

008037f1 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8037f1:	55                   	push   %ebp
  8037f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8037f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8037f7:	6a 00                	push   $0x0
  8037f9:	6a 00                	push   $0x0
  8037fb:	6a 00                	push   $0x0
  8037fd:	6a 00                	push   $0x0
  8037ff:	50                   	push   %eax
  803800:	6a 1b                	push   $0x1b
  803802:	e8 37 fd ff ff       	call   80353e <syscall>
  803807:	83 c4 18             	add    $0x18,%esp
}
  80380a:	c9                   	leave  
  80380b:	c3                   	ret    

0080380c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80380c:	55                   	push   %ebp
  80380d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80380f:	6a 00                	push   $0x0
  803811:	6a 00                	push   $0x0
  803813:	6a 00                	push   $0x0
  803815:	6a 00                	push   $0x0
  803817:	6a 00                	push   $0x0
  803819:	6a 05                	push   $0x5
  80381b:	e8 1e fd ff ff       	call   80353e <syscall>
  803820:	83 c4 18             	add    $0x18,%esp
}
  803823:	c9                   	leave  
  803824:	c3                   	ret    

00803825 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803825:	55                   	push   %ebp
  803826:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803828:	6a 00                	push   $0x0
  80382a:	6a 00                	push   $0x0
  80382c:	6a 00                	push   $0x0
  80382e:	6a 00                	push   $0x0
  803830:	6a 00                	push   $0x0
  803832:	6a 06                	push   $0x6
  803834:	e8 05 fd ff ff       	call   80353e <syscall>
  803839:	83 c4 18             	add    $0x18,%esp
}
  80383c:	c9                   	leave  
  80383d:	c3                   	ret    

0080383e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80383e:	55                   	push   %ebp
  80383f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803841:	6a 00                	push   $0x0
  803843:	6a 00                	push   $0x0
  803845:	6a 00                	push   $0x0
  803847:	6a 00                	push   $0x0
  803849:	6a 00                	push   $0x0
  80384b:	6a 07                	push   $0x7
  80384d:	e8 ec fc ff ff       	call   80353e <syscall>
  803852:	83 c4 18             	add    $0x18,%esp
}
  803855:	c9                   	leave  
  803856:	c3                   	ret    

00803857 <sys_exit_env>:


void sys_exit_env(void)
{
  803857:	55                   	push   %ebp
  803858:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80385a:	6a 00                	push   $0x0
  80385c:	6a 00                	push   $0x0
  80385e:	6a 00                	push   $0x0
  803860:	6a 00                	push   $0x0
  803862:	6a 00                	push   $0x0
  803864:	6a 1c                	push   $0x1c
  803866:	e8 d3 fc ff ff       	call   80353e <syscall>
  80386b:	83 c4 18             	add    $0x18,%esp
}
  80386e:	90                   	nop
  80386f:	c9                   	leave  
  803870:	c3                   	ret    

00803871 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803871:	55                   	push   %ebp
  803872:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803874:	6a 00                	push   $0x0
  803876:	6a 00                	push   $0x0
  803878:	ff 75 10             	pushl  0x10(%ebp)
  80387b:	ff 75 0c             	pushl  0xc(%ebp)
  80387e:	ff 75 08             	pushl  0x8(%ebp)
  803881:	6a 13                	push   $0x13
  803883:	e8 b6 fc ff ff       	call   80353e <syscall>
  803888:	83 c4 18             	add    $0x18,%esp
	return ;
  80388b:	90                   	nop
}
  80388c:	c9                   	leave  
  80388d:	c3                   	ret    

0080388e <sys_rcr2>:
uint32 sys_rcr2()
{
  80388e:	55                   	push   %ebp
  80388f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803891:	6a 00                	push   $0x0
  803893:	6a 00                	push   $0x0
  803895:	6a 00                	push   $0x0
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	6a 1e                	push   $0x1e
  80389d:	e8 9c fc ff ff       	call   80353e <syscall>
  8038a2:	83 c4 18             	add    $0x18,%esp
}
  8038a5:	c9                   	leave  
  8038a6:	c3                   	ret    

008038a7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8038a7:	55                   	push   %ebp
  8038a8:	89 e5                	mov    %esp,%ebp
  8038aa:	83 ec 04             	sub    $0x4,%esp
  8038ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8038b0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8038b3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8038b7:	6a 00                	push   $0x0
  8038b9:	6a 00                	push   $0x0
  8038bb:	6a 00                	push   $0x0
  8038bd:	6a 00                	push   $0x0
  8038bf:	50                   	push   %eax
  8038c0:	6a 1f                	push   $0x1f
  8038c2:	e8 77 fc ff ff       	call   80353e <syscall>
  8038c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8038ca:	90                   	nop
}
  8038cb:	c9                   	leave  
  8038cc:	c3                   	ret    

008038cd <rsttst>:
void rsttst()
{
  8038cd:	55                   	push   %ebp
  8038ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8038d0:	6a 00                	push   $0x0
  8038d2:	6a 00                	push   $0x0
  8038d4:	6a 00                	push   $0x0
  8038d6:	6a 00                	push   $0x0
  8038d8:	6a 00                	push   $0x0
  8038da:	6a 21                	push   $0x21
  8038dc:	e8 5d fc ff ff       	call   80353e <syscall>
  8038e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8038e4:	90                   	nop
}
  8038e5:	c9                   	leave  
  8038e6:	c3                   	ret    

008038e7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8038e7:	55                   	push   %ebp
  8038e8:	89 e5                	mov    %esp,%ebp
  8038ea:	83 ec 04             	sub    $0x4,%esp
  8038ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8038f0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8038f3:	8b 55 18             	mov    0x18(%ebp),%edx
  8038f6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8038fa:	52                   	push   %edx
  8038fb:	50                   	push   %eax
  8038fc:	ff 75 10             	pushl  0x10(%ebp)
  8038ff:	ff 75 0c             	pushl  0xc(%ebp)
  803902:	ff 75 08             	pushl  0x8(%ebp)
  803905:	6a 20                	push   $0x20
  803907:	e8 32 fc ff ff       	call   80353e <syscall>
  80390c:	83 c4 18             	add    $0x18,%esp
	return ;
  80390f:	90                   	nop
}
  803910:	c9                   	leave  
  803911:	c3                   	ret    

00803912 <chktst>:
void chktst(uint32 n)
{
  803912:	55                   	push   %ebp
  803913:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803915:	6a 00                	push   $0x0
  803917:	6a 00                	push   $0x0
  803919:	6a 00                	push   $0x0
  80391b:	6a 00                	push   $0x0
  80391d:	ff 75 08             	pushl  0x8(%ebp)
  803920:	6a 22                	push   $0x22
  803922:	e8 17 fc ff ff       	call   80353e <syscall>
  803927:	83 c4 18             	add    $0x18,%esp
	return ;
  80392a:	90                   	nop
}
  80392b:	c9                   	leave  
  80392c:	c3                   	ret    

0080392d <inctst>:

void inctst()
{
  80392d:	55                   	push   %ebp
  80392e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803930:	6a 00                	push   $0x0
  803932:	6a 00                	push   $0x0
  803934:	6a 00                	push   $0x0
  803936:	6a 00                	push   $0x0
  803938:	6a 00                	push   $0x0
  80393a:	6a 23                	push   $0x23
  80393c:	e8 fd fb ff ff       	call   80353e <syscall>
  803941:	83 c4 18             	add    $0x18,%esp
	return ;
  803944:	90                   	nop
}
  803945:	c9                   	leave  
  803946:	c3                   	ret    

00803947 <gettst>:
uint32 gettst()
{
  803947:	55                   	push   %ebp
  803948:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80394a:	6a 00                	push   $0x0
  80394c:	6a 00                	push   $0x0
  80394e:	6a 00                	push   $0x0
  803950:	6a 00                	push   $0x0
  803952:	6a 00                	push   $0x0
  803954:	6a 24                	push   $0x24
  803956:	e8 e3 fb ff ff       	call   80353e <syscall>
  80395b:	83 c4 18             	add    $0x18,%esp
}
  80395e:	c9                   	leave  
  80395f:	c3                   	ret    

00803960 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803960:	55                   	push   %ebp
  803961:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803963:	6a 00                	push   $0x0
  803965:	6a 00                	push   $0x0
  803967:	6a 00                	push   $0x0
  803969:	6a 00                	push   $0x0
  80396b:	6a 00                	push   $0x0
  80396d:	6a 25                	push   $0x25
  80396f:	e8 ca fb ff ff       	call   80353e <syscall>
  803974:	83 c4 18             	add    $0x18,%esp
  803977:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  80397c:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803981:	c9                   	leave  
  803982:	c3                   	ret    

00803983 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803983:	55                   	push   %ebp
  803984:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803986:	8b 45 08             	mov    0x8(%ebp),%eax
  803989:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80398e:	6a 00                	push   $0x0
  803990:	6a 00                	push   $0x0
  803992:	6a 00                	push   $0x0
  803994:	6a 00                	push   $0x0
  803996:	ff 75 08             	pushl  0x8(%ebp)
  803999:	6a 26                	push   $0x26
  80399b:	e8 9e fb ff ff       	call   80353e <syscall>
  8039a0:	83 c4 18             	add    $0x18,%esp
	return ;
  8039a3:	90                   	nop
}
  8039a4:	c9                   	leave  
  8039a5:	c3                   	ret    

008039a6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8039a6:	55                   	push   %ebp
  8039a7:	89 e5                	mov    %esp,%ebp
  8039a9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8039aa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8039ad:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8039b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8039b6:	6a 00                	push   $0x0
  8039b8:	53                   	push   %ebx
  8039b9:	51                   	push   %ecx
  8039ba:	52                   	push   %edx
  8039bb:	50                   	push   %eax
  8039bc:	6a 27                	push   $0x27
  8039be:	e8 7b fb ff ff       	call   80353e <syscall>
  8039c3:	83 c4 18             	add    $0x18,%esp
}
  8039c6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8039c9:	c9                   	leave  
  8039ca:	c3                   	ret    

008039cb <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8039cb:	55                   	push   %ebp
  8039cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8039ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8039d4:	6a 00                	push   $0x0
  8039d6:	6a 00                	push   $0x0
  8039d8:	6a 00                	push   $0x0
  8039da:	52                   	push   %edx
  8039db:	50                   	push   %eax
  8039dc:	6a 28                	push   $0x28
  8039de:	e8 5b fb ff ff       	call   80353e <syscall>
  8039e3:	83 c4 18             	add    $0x18,%esp
}
  8039e6:	c9                   	leave  
  8039e7:	c3                   	ret    

008039e8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8039e8:	55                   	push   %ebp
  8039e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8039eb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8039ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f4:	6a 00                	push   $0x0
  8039f6:	51                   	push   %ecx
  8039f7:	ff 75 10             	pushl  0x10(%ebp)
  8039fa:	52                   	push   %edx
  8039fb:	50                   	push   %eax
  8039fc:	6a 29                	push   $0x29
  8039fe:	e8 3b fb ff ff       	call   80353e <syscall>
  803a03:	83 c4 18             	add    $0x18,%esp
}
  803a06:	c9                   	leave  
  803a07:	c3                   	ret    

00803a08 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803a08:	55                   	push   %ebp
  803a09:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803a0b:	6a 00                	push   $0x0
  803a0d:	6a 00                	push   $0x0
  803a0f:	ff 75 10             	pushl  0x10(%ebp)
  803a12:	ff 75 0c             	pushl  0xc(%ebp)
  803a15:	ff 75 08             	pushl  0x8(%ebp)
  803a18:	6a 12                	push   $0x12
  803a1a:	e8 1f fb ff ff       	call   80353e <syscall>
  803a1f:	83 c4 18             	add    $0x18,%esp
	return ;
  803a22:	90                   	nop
}
  803a23:	c9                   	leave  
  803a24:	c3                   	ret    

00803a25 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803a25:	55                   	push   %ebp
  803a26:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803a28:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  803a2e:	6a 00                	push   $0x0
  803a30:	6a 00                	push   $0x0
  803a32:	6a 00                	push   $0x0
  803a34:	52                   	push   %edx
  803a35:	50                   	push   %eax
  803a36:	6a 2a                	push   $0x2a
  803a38:	e8 01 fb ff ff       	call   80353e <syscall>
  803a3d:	83 c4 18             	add    $0x18,%esp
	return;
  803a40:	90                   	nop
}
  803a41:	c9                   	leave  
  803a42:	c3                   	ret    

00803a43 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803a43:	55                   	push   %ebp
  803a44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803a46:	6a 00                	push   $0x0
  803a48:	6a 00                	push   $0x0
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	6a 00                	push   $0x0
  803a50:	6a 2b                	push   $0x2b
  803a52:	e8 e7 fa ff ff       	call   80353e <syscall>
  803a57:	83 c4 18             	add    $0x18,%esp
}
  803a5a:	c9                   	leave  
  803a5b:	c3                   	ret    

00803a5c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803a5c:	55                   	push   %ebp
  803a5d:	89 e5                	mov    %esp,%ebp
  803a5f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803a62:	83 ec 04             	sub    $0x4,%esp
  803a65:	68 b8 55 80 00       	push   $0x8055b8
  803a6a:	68 0a 01 00 00       	push   $0x10a
  803a6f:	68 c8 55 80 00       	push   $0x8055c8
  803a74:	e8 39 e1 ff ff       	call   801bb2 <_panic>

00803a79 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803a79:	55                   	push   %ebp
  803a7a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803a7c:	6a 00                	push   $0x0
  803a7e:	6a 00                	push   $0x0
  803a80:	6a 00                	push   $0x0
  803a82:	ff 75 0c             	pushl  0xc(%ebp)
  803a85:	ff 75 08             	pushl  0x8(%ebp)
  803a88:	6a 33                	push   $0x33
  803a8a:	e8 af fa ff ff       	call   80353e <syscall>
  803a8f:	83 c4 18             	add    $0x18,%esp
	return;
  803a92:	90                   	nop
}
  803a93:	c9                   	leave  
  803a94:	c3                   	ret    

00803a95 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803a95:	55                   	push   %ebp
  803a96:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803a98:	6a 00                	push   $0x0
  803a9a:	6a 00                	push   $0x0
  803a9c:	6a 00                	push   $0x0
  803a9e:	ff 75 0c             	pushl  0xc(%ebp)
  803aa1:	ff 75 08             	pushl  0x8(%ebp)
  803aa4:	6a 34                	push   $0x34
  803aa6:	e8 93 fa ff ff       	call   80353e <syscall>
  803aab:	83 c4 18             	add    $0x18,%esp
	return ;
  803aae:	90                   	nop
}
  803aaf:	c9                   	leave  
  803ab0:	c3                   	ret    

00803ab1 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803ab1:	55                   	push   %ebp
  803ab2:	89 e5                	mov    %esp,%ebp
  803ab4:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803ab7:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803abe:	eb 36                	jmp    803af6 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803ac0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ac3:	c1 e0 04             	shl    $0x4,%eax
  803ac6:	05 60 62 94 00       	add    $0x946260,%eax
  803acb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ad1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ad4:	c1 e0 04             	shl    $0x4,%eax
  803ad7:	05 64 62 94 00       	add    $0x946264,%eax
  803adc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ae2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ae5:	c1 e0 04             	shl    $0x4,%eax
  803ae8:	05 6c 62 94 00       	add    $0x94626c,%eax
  803aed:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803af3:	ff 45 fc             	incl   -0x4(%ebp)
  803af6:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803afa:	7e c4                	jle    803ac0 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803afc:	90                   	nop
  803afd:	c9                   	leave  
  803afe:	c3                   	ret    

00803aff <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803aff:	55                   	push   %ebp
  803b00:	89 e5                	mov    %esp,%ebp
  803b02:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b05:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803b0c:	eb 24                	jmp    803b32 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803b0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b11:	c1 e0 04             	shl    $0x4,%eax
  803b14:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b19:	8b 00                	mov    (%eax),%eax
  803b1b:	83 ec 04             	sub    $0x4,%esp
  803b1e:	50                   	push   %eax
  803b1f:	ff 75 f4             	pushl  -0xc(%ebp)
  803b22:	68 d8 55 80 00       	push   $0x8055d8
  803b27:	e8 54 e3 ff ff       	call   801e80 <cprintf>
  803b2c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b2f:	ff 45 f4             	incl   -0xc(%ebp)
  803b32:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803b36:	7e d6                	jle    803b0e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803b38:	90                   	nop
  803b39:	c9                   	leave  
  803b3a:	c3                   	ret    

00803b3b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803b3b:	55                   	push   %ebp
  803b3c:	89 e5                	mov    %esp,%ebp
  803b3e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803b41:	8b 45 08             	mov    0x8(%ebp),%eax
  803b44:	83 e8 0a             	sub    $0xa,%eax
  803b47:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803b4a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b4d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803b50:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803b53:	8a 00                	mov    (%eax),%al
  803b55:	0f b6 c0             	movzbl %al,%eax
  803b58:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803b5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b5e:	ba 01 00 00 00       	mov    $0x1,%edx
  803b63:	88 c1                	mov    %al,%cl
  803b65:	d3 e2                	shl    %cl,%edx
  803b67:	89 d0                	mov    %edx,%eax

}
  803b69:	c9                   	leave  
  803b6a:	c3                   	ret    

00803b6b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803b6b:	55                   	push   %ebp
  803b6c:	89 e5                	mov    %esp,%ebp
  803b6e:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803b71:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803b75:	75 0a                	jne    803b81 <alloc_block+0x16>
  803b77:	b8 00 00 00 00       	mov    $0x0,%eax
  803b7c:	e9 9e 04 00 00       	jmp    80401f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803b81:	8b 45 08             	mov    0x8(%ebp),%eax
  803b84:	83 c0 0a             	add    $0xa,%eax
  803b87:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803b8a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803b91:	eb 1e                	jmp    803bb1 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803b93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b96:	ba 01 00 00 00       	mov    $0x1,%edx
  803b9b:	88 c1                	mov    %al,%cl
  803b9d:	d3 e2                	shl    %cl,%edx
  803b9f:	89 d0                	mov    %edx,%eax
  803ba1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803ba4:	72 08                	jb     803bae <alloc_block+0x43>
			level=i;
  803ba6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ba9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803bac:	eb 09                	jmp    803bb7 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803bae:	ff 45 f0             	incl   -0x10(%ebp)
  803bb1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803bb5:	7e dc                	jle    803b93 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803bb7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803bbe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bc1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803bc4:	eb 23                	jmp    803be9 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803bc6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803bc9:	c1 e0 04             	shl    $0x4,%eax
  803bcc:	05 6c 62 94 00       	add    $0x94626c,%eax
  803bd1:	8b 00                	mov    (%eax),%eax
  803bd3:	85 c0                	test   %eax,%eax
  803bd5:	74 0f                	je     803be6 <alloc_block+0x7b>
			found = 1;
  803bd7:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803bde:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803be1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803be4:	eb 09                	jmp    803bef <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803be6:	ff 45 e4             	incl   -0x1c(%ebp)
  803be9:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803bed:	7e d7                	jle    803bc6 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803bef:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803bf3:	0f 85 4e 03 00 00    	jne    803f47 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803bf9:	e8 f7 f2 ff ff       	call   802ef5 <create_buddy_space>
  803bfe:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803c01:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803c05:	75 0a                	jne    803c11 <alloc_block+0xa6>
  803c07:	b8 00 00 00 00       	mov    $0x0,%eax
  803c0c:	e9 0e 04 00 00       	jmp    80401f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803c11:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c14:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803c17:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c1a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803c1d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803c20:	05 00 08 00 00       	add    $0x800,%eax
  803c25:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803c28:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803c2b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803c2e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c31:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803c35:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c38:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803c3b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c3e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803c42:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c45:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803c48:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803c4c:	75 14                	jne    803c62 <alloc_block+0xf7>
  803c4e:	83 ec 04             	sub    $0x4,%esp
  803c51:	68 e8 55 80 00       	push   $0x8055e8
  803c56:	6a 5a                	push   $0x5a
  803c58:	68 0b 56 80 00       	push   $0x80560b
  803c5d:	e8 50 df ff ff       	call   801bb2 <_panic>
  803c62:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803c68:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c6b:	89 50 02             	mov    %edx,0x2(%eax)
  803c6e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c71:	8b 40 02             	mov    0x2(%eax),%eax
  803c74:	85 c0                	test   %eax,%eax
  803c76:	74 0d                	je     803c85 <alloc_block+0x11a>
  803c78:	a1 10 63 94 00       	mov    0x946310,%eax
  803c7d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803c80:	89 50 06             	mov    %edx,0x6(%eax)
  803c83:	eb 08                	jmp    803c8d <alloc_block+0x122>
  803c85:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c88:	a3 14 63 94 00       	mov    %eax,0x946314
  803c8d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c90:	a3 10 63 94 00       	mov    %eax,0x946310
  803c95:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803c98:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c9f:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803ca4:	40                   	inc    %eax
  803ca5:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  803caa:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803cae:	75 14                	jne    803cc4 <alloc_block+0x159>
  803cb0:	83 ec 04             	sub    $0x4,%esp
  803cb3:	68 e8 55 80 00       	push   $0x8055e8
  803cb8:	6a 5b                	push   $0x5b
  803cba:	68 0b 56 80 00       	push   $0x80560b
  803cbf:	e8 ee de ff ff       	call   801bb2 <_panic>
  803cc4:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803cca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ccd:	89 50 02             	mov    %edx,0x2(%eax)
  803cd0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cd3:	8b 40 02             	mov    0x2(%eax),%eax
  803cd6:	85 c0                	test   %eax,%eax
  803cd8:	74 0d                	je     803ce7 <alloc_block+0x17c>
  803cda:	a1 10 63 94 00       	mov    0x946310,%eax
  803cdf:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803ce2:	89 50 06             	mov    %edx,0x6(%eax)
  803ce5:	eb 08                	jmp    803cef <alloc_block+0x184>
  803ce7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cea:	a3 14 63 94 00       	mov    %eax,0x946314
  803cef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cf2:	a3 10 63 94 00       	mov    %eax,0x946310
  803cf7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cfa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d01:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803d06:	40                   	inc    %eax
  803d07:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  803d0c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  803d13:	e9 2f 02 00 00       	jmp    803f47 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  803d18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d1b:	c1 e0 04             	shl    $0x4,%eax
  803d1e:	05 60 62 94 00       	add    $0x946260,%eax
  803d23:	8b 00                	mov    (%eax),%eax
  803d25:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  803d28:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803d2c:	75 14                	jne    803d42 <alloc_block+0x1d7>
  803d2e:	83 ec 04             	sub    $0x4,%esp
  803d31:	68 23 56 80 00       	push   $0x805623
  803d36:	6a 62                	push   $0x62
  803d38:	68 0b 56 80 00       	push   $0x80560b
  803d3d:	e8 70 de ff ff       	call   801bb2 <_panic>
  803d42:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d45:	8b 40 02             	mov    0x2(%eax),%eax
  803d48:	85 c0                	test   %eax,%eax
  803d4a:	74 11                	je     803d5d <alloc_block+0x1f2>
  803d4c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d4f:	8b 40 02             	mov    0x2(%eax),%eax
  803d52:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d55:	8b 52 06             	mov    0x6(%edx),%edx
  803d58:	89 50 06             	mov    %edx,0x6(%eax)
  803d5b:	eb 14                	jmp    803d71 <alloc_block+0x206>
  803d5d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d60:	8b 40 06             	mov    0x6(%eax),%eax
  803d63:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803d66:	c1 e2 04             	shl    $0x4,%edx
  803d69:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803d6f:	89 02                	mov    %eax,(%edx)
  803d71:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d74:	8b 40 06             	mov    0x6(%eax),%eax
  803d77:	85 c0                	test   %eax,%eax
  803d79:	74 11                	je     803d8c <alloc_block+0x221>
  803d7b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d7e:	8b 40 06             	mov    0x6(%eax),%eax
  803d81:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803d84:	8b 52 02             	mov    0x2(%edx),%edx
  803d87:	89 50 02             	mov    %edx,0x2(%eax)
  803d8a:	eb 14                	jmp    803da0 <alloc_block+0x235>
  803d8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d8f:	8b 40 02             	mov    0x2(%eax),%eax
  803d92:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803d95:	c1 e2 04             	shl    $0x4,%edx
  803d98:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803d9e:	89 02                	mov    %eax,(%edx)
  803da0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803da3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803daa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803dad:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803db4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803db7:	c1 e0 04             	shl    $0x4,%eax
  803dba:	05 6c 62 94 00       	add    $0x94626c,%eax
  803dbf:	8b 00                	mov    (%eax),%eax
  803dc1:	8d 50 ff             	lea    -0x1(%eax),%edx
  803dc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dc7:	c1 e0 04             	shl    $0x4,%eax
  803dca:	05 6c 62 94 00       	add    $0x94626c,%eax
  803dcf:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803dd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803dd4:	48                   	dec    %eax
  803dd5:	ba 01 00 00 00       	mov    $0x1,%edx
  803dda:	88 c1                	mov    %al,%cl
  803ddc:	d3 e2                	shl    %cl,%edx
  803dde:	89 d0                	mov    %edx,%eax
  803de0:	89 c2                	mov    %eax,%edx
  803de2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803de5:	31 d0                	xor    %edx,%eax
  803de7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803dea:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803ded:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803df0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803df3:	8d 50 ff             	lea    -0x1(%eax),%edx
  803df6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803df9:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803dfb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803dfe:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803e02:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e05:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803e09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e0c:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e0f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803e12:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803e14:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803e18:	75 14                	jne    803e2e <alloc_block+0x2c3>
  803e1a:	83 ec 04             	sub    $0x4,%esp
  803e1d:	68 e8 55 80 00       	push   $0x8055e8
  803e22:	6a 69                	push   $0x69
  803e24:	68 0b 56 80 00       	push   $0x80560b
  803e29:	e8 84 dd ff ff       	call   801bb2 <_panic>
  803e2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e31:	48                   	dec    %eax
  803e32:	c1 e0 04             	shl    $0x4,%eax
  803e35:	05 60 62 94 00       	add    $0x946260,%eax
  803e3a:	8b 10                	mov    (%eax),%edx
  803e3c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e3f:	89 50 02             	mov    %edx,0x2(%eax)
  803e42:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e45:	8b 40 02             	mov    0x2(%eax),%eax
  803e48:	85 c0                	test   %eax,%eax
  803e4a:	74 16                	je     803e62 <alloc_block+0x2f7>
  803e4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e4f:	48                   	dec    %eax
  803e50:	c1 e0 04             	shl    $0x4,%eax
  803e53:	05 60 62 94 00       	add    $0x946260,%eax
  803e58:	8b 00                	mov    (%eax),%eax
  803e5a:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803e5d:	89 50 06             	mov    %edx,0x6(%eax)
  803e60:	eb 12                	jmp    803e74 <alloc_block+0x309>
  803e62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e65:	48                   	dec    %eax
  803e66:	c1 e0 04             	shl    $0x4,%eax
  803e69:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803e6f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e72:	89 02                	mov    %eax,(%edx)
  803e74:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e77:	48                   	dec    %eax
  803e78:	c1 e0 04             	shl    $0x4,%eax
  803e7b:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803e81:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e84:	89 02                	mov    %eax,(%edx)
  803e86:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803e89:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e90:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e93:	48                   	dec    %eax
  803e94:	89 c2                	mov    %eax,%edx
  803e96:	c1 e2 04             	shl    $0x4,%edx
  803e99:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  803e9f:	8b 12                	mov    (%edx),%edx
  803ea1:	42                   	inc    %edx
  803ea2:	c1 e0 04             	shl    $0x4,%eax
  803ea5:	05 6c 62 94 00       	add    $0x94626c,%eax
  803eaa:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803eac:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803eb0:	75 14                	jne    803ec6 <alloc_block+0x35b>
  803eb2:	83 ec 04             	sub    $0x4,%esp
  803eb5:	68 e8 55 80 00       	push   $0x8055e8
  803eba:	6a 6a                	push   $0x6a
  803ebc:	68 0b 56 80 00       	push   $0x80560b
  803ec1:	e8 ec dc ff ff       	call   801bb2 <_panic>
  803ec6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ec9:	48                   	dec    %eax
  803eca:	c1 e0 04             	shl    $0x4,%eax
  803ecd:	05 60 62 94 00       	add    $0x946260,%eax
  803ed2:	8b 10                	mov    (%eax),%edx
  803ed4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803ed7:	89 50 02             	mov    %edx,0x2(%eax)
  803eda:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803edd:	8b 40 02             	mov    0x2(%eax),%eax
  803ee0:	85 c0                	test   %eax,%eax
  803ee2:	74 16                	je     803efa <alloc_block+0x38f>
  803ee4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ee7:	48                   	dec    %eax
  803ee8:	c1 e0 04             	shl    $0x4,%eax
  803eeb:	05 60 62 94 00       	add    $0x946260,%eax
  803ef0:	8b 00                	mov    (%eax),%eax
  803ef2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803ef5:	89 50 06             	mov    %edx,0x6(%eax)
  803ef8:	eb 12                	jmp    803f0c <alloc_block+0x3a1>
  803efa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803efd:	48                   	dec    %eax
  803efe:	c1 e0 04             	shl    $0x4,%eax
  803f01:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803f07:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f0a:	89 02                	mov    %eax,(%edx)
  803f0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f0f:	48                   	dec    %eax
  803f10:	c1 e0 04             	shl    $0x4,%eax
  803f13:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803f19:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f1c:	89 02                	mov    %eax,(%edx)
  803f1e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803f21:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f2b:	48                   	dec    %eax
  803f2c:	89 c2                	mov    %eax,%edx
  803f2e:	c1 e2 04             	shl    $0x4,%edx
  803f31:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  803f37:	8b 12                	mov    (%edx),%edx
  803f39:	42                   	inc    %edx
  803f3a:	c1 e0 04             	shl    $0x4,%eax
  803f3d:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f42:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803f44:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803f47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f4a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803f4d:	0f 87 c5 fd ff ff    	ja     803d18 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803f53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f56:	c1 e0 04             	shl    $0x4,%eax
  803f59:	05 60 62 94 00       	add    $0x946260,%eax
  803f5e:	8b 00                	mov    (%eax),%eax
  803f60:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803f63:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803f67:	75 14                	jne    803f7d <alloc_block+0x412>
  803f69:	83 ec 04             	sub    $0x4,%esp
  803f6c:	68 23 56 80 00       	push   $0x805623
  803f71:	6a 6e                	push   $0x6e
  803f73:	68 0b 56 80 00       	push   $0x80560b
  803f78:	e8 35 dc ff ff       	call   801bb2 <_panic>
  803f7d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f80:	8b 40 02             	mov    0x2(%eax),%eax
  803f83:	85 c0                	test   %eax,%eax
  803f85:	74 11                	je     803f98 <alloc_block+0x42d>
  803f87:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f8a:	8b 40 02             	mov    0x2(%eax),%eax
  803f8d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803f90:	8b 52 06             	mov    0x6(%edx),%edx
  803f93:	89 50 06             	mov    %edx,0x6(%eax)
  803f96:	eb 14                	jmp    803fac <alloc_block+0x441>
  803f98:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803f9b:	8b 40 06             	mov    0x6(%eax),%eax
  803f9e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803fa1:	c1 e2 04             	shl    $0x4,%edx
  803fa4:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803faa:	89 02                	mov    %eax,(%edx)
  803fac:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803faf:	8b 40 06             	mov    0x6(%eax),%eax
  803fb2:	85 c0                	test   %eax,%eax
  803fb4:	74 11                	je     803fc7 <alloc_block+0x45c>
  803fb6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fb9:	8b 40 06             	mov    0x6(%eax),%eax
  803fbc:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803fbf:	8b 52 02             	mov    0x2(%edx),%edx
  803fc2:	89 50 02             	mov    %edx,0x2(%eax)
  803fc5:	eb 14                	jmp    803fdb <alloc_block+0x470>
  803fc7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fca:	8b 40 02             	mov    0x2(%eax),%eax
  803fcd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803fd0:	c1 e2 04             	shl    $0x4,%edx
  803fd3:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803fd9:	89 02                	mov    %eax,(%edx)
  803fdb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fde:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803fe5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803fe8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803fef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ff2:	c1 e0 04             	shl    $0x4,%eax
  803ff5:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ffa:	8b 00                	mov    (%eax),%eax
  803ffc:	8d 50 ff             	lea    -0x1(%eax),%edx
  803fff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804002:	c1 e0 04             	shl    $0x4,%eax
  804005:	05 6c 62 94 00       	add    $0x94626c,%eax
  80400a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80400c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80400f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  804013:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804016:	83 c0 0a             	add    $0xa,%eax
  804019:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80401c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80401f:	c9                   	leave  
  804020:	c3                   	ret    

00804021 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804021:	55                   	push   %ebp
  804022:	89 e5                	mov    %esp,%ebp
  804024:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804027:	8b 45 08             	mov    0x8(%ebp),%eax
  80402a:	83 e8 0a             	sub    $0xa,%eax
  80402d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  804030:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804033:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804036:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804039:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80403d:	e9 1a 01 00 00       	jmp    80415c <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804042:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804045:	83 c0 0a             	add    $0xa,%eax
  804048:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80404b:	ff 75 ec             	pushl  -0x14(%ebp)
  80404e:	e8 e8 fa ff ff       	call   803b3b <get_block_size>
  804053:	83 c4 04             	add    $0x4,%esp
  804056:	33 45 f4             	xor    -0xc(%ebp),%eax
  804059:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80405c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80405f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  804062:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804065:	8a 40 01             	mov    0x1(%eax),%al
  804068:	3c 01                	cmp    $0x1,%al
  80406a:	0f 85 f9 00 00 00    	jne    804169 <free_block+0x148>
  804070:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804073:	8a 10                	mov    (%eax),%dl
  804075:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804078:	8a 00                	mov    (%eax),%al
  80407a:	38 c2                	cmp    %al,%dl
  80407c:	0f 85 e7 00 00 00    	jne    804169 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  804082:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804085:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804088:	73 06                	jae    804090 <free_block+0x6f>
  80408a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80408d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  804090:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  804094:	75 17                	jne    8040ad <free_block+0x8c>
  804096:	83 ec 04             	sub    $0x4,%esp
  804099:	68 23 56 80 00       	push   $0x805623
  80409e:	68 83 00 00 00       	push   $0x83
  8040a3:	68 0b 56 80 00       	push   $0x80560b
  8040a8:	e8 05 db ff ff       	call   801bb2 <_panic>
  8040ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040b0:	8b 40 02             	mov    0x2(%eax),%eax
  8040b3:	85 c0                	test   %eax,%eax
  8040b5:	74 11                	je     8040c8 <free_block+0xa7>
  8040b7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ba:	8b 40 02             	mov    0x2(%eax),%eax
  8040bd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040c0:	8b 52 06             	mov    0x6(%edx),%edx
  8040c3:	89 50 06             	mov    %edx,0x6(%eax)
  8040c6:	eb 19                	jmp    8040e1 <free_block+0xc0>
  8040c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040cb:	8a 00                	mov    (%eax),%al
  8040cd:	0f b6 d0             	movzbl %al,%edx
  8040d0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040d3:	8b 40 06             	mov    0x6(%eax),%eax
  8040d6:	c1 e2 04             	shl    $0x4,%edx
  8040d9:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8040df:	89 02                	mov    %eax,(%edx)
  8040e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040e4:	8b 40 06             	mov    0x6(%eax),%eax
  8040e7:	85 c0                	test   %eax,%eax
  8040e9:	74 11                	je     8040fc <free_block+0xdb>
  8040eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ee:	8b 40 06             	mov    0x6(%eax),%eax
  8040f1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040f4:	8b 52 02             	mov    0x2(%edx),%edx
  8040f7:	89 50 02             	mov    %edx,0x2(%eax)
  8040fa:	eb 19                	jmp    804115 <free_block+0xf4>
  8040fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040ff:	8a 00                	mov    (%eax),%al
  804101:	0f b6 d0             	movzbl %al,%edx
  804104:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804107:	8b 40 02             	mov    0x2(%eax),%eax
  80410a:	c1 e2 04             	shl    $0x4,%edx
  80410d:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804113:	89 02                	mov    %eax,(%edx)
  804115:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804118:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80411f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804122:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804129:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80412c:	8a 00                	mov    (%eax),%al
  80412e:	0f b6 c0             	movzbl %al,%eax
  804131:	89 c2                	mov    %eax,%edx
  804133:	c1 e2 04             	shl    $0x4,%edx
  804136:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80413c:	8b 12                	mov    (%edx),%edx
  80413e:	4a                   	dec    %edx
  80413f:	c1 e0 04             	shl    $0x4,%eax
  804142:	05 6c 62 94 00       	add    $0x94626c,%eax
  804147:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  804149:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80414c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80414f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804152:	8a 00                	mov    (%eax),%al
  804154:	8d 50 01             	lea    0x1(%eax),%edx
  804157:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80415a:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80415c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80415f:	8a 00                	mov    (%eax),%al
  804161:	3c 0b                	cmp    $0xb,%al
  804163:	0f 86 d9 fe ff ff    	jbe    804042 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  804169:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80416c:	8a 00                	mov    (%eax),%al
  80416e:	3c 0b                	cmp    $0xb,%al
  804170:	76 1c                	jbe    80418e <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  804172:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804175:	83 c0 0a             	add    $0xa,%eax
  804178:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80417b:	83 ec 0c             	sub    $0xc,%esp
  80417e:	ff 75 e0             	pushl  -0x20(%ebp)
  804181:	e8 b9 ed ff ff       	call   802f3f <delete_buddy_space>
  804186:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  804189:	e9 af 00 00 00       	jmp    80423d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80418e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  804192:	75 17                	jne    8041ab <free_block+0x18a>
  804194:	83 ec 04             	sub    $0x4,%esp
  804197:	68 e8 55 80 00       	push   $0x8055e8
  80419c:	68 8d 00 00 00       	push   $0x8d
  8041a1:	68 0b 56 80 00       	push   $0x80560b
  8041a6:	e8 07 da ff ff       	call   801bb2 <_panic>
  8041ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041ae:	8a 00                	mov    (%eax),%al
  8041b0:	0f b6 c0             	movzbl %al,%eax
  8041b3:	c1 e0 04             	shl    $0x4,%eax
  8041b6:	05 60 62 94 00       	add    $0x946260,%eax
  8041bb:	8b 10                	mov    (%eax),%edx
  8041bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041c0:	89 50 02             	mov    %edx,0x2(%eax)
  8041c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041c6:	8b 40 02             	mov    0x2(%eax),%eax
  8041c9:	85 c0                	test   %eax,%eax
  8041cb:	74 1a                	je     8041e7 <free_block+0x1c6>
  8041cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041d0:	8a 00                	mov    (%eax),%al
  8041d2:	0f b6 c0             	movzbl %al,%eax
  8041d5:	c1 e0 04             	shl    $0x4,%eax
  8041d8:	05 60 62 94 00       	add    $0x946260,%eax
  8041dd:	8b 00                	mov    (%eax),%eax
  8041df:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8041e2:	89 50 06             	mov    %edx,0x6(%eax)
  8041e5:	eb 16                	jmp    8041fd <free_block+0x1dc>
  8041e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041ea:	8a 00                	mov    (%eax),%al
  8041ec:	0f b6 c0             	movzbl %al,%eax
  8041ef:	c1 e0 04             	shl    $0x4,%eax
  8041f2:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8041f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041fb:	89 02                	mov    %eax,(%edx)
  8041fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804200:	8a 00                	mov    (%eax),%al
  804202:	0f b6 c0             	movzbl %al,%eax
  804205:	c1 e0 04             	shl    $0x4,%eax
  804208:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80420e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804211:	89 02                	mov    %eax,(%edx)
  804213:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804216:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80421d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804220:	8a 00                	mov    (%eax),%al
  804222:	0f b6 c0             	movzbl %al,%eax
  804225:	89 c2                	mov    %eax,%edx
  804227:	c1 e2 04             	shl    $0x4,%edx
  80422a:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804230:	8b 12                	mov    (%edx),%edx
  804232:	42                   	inc    %edx
  804233:	c1 e0 04             	shl    $0x4,%eax
  804236:	05 6c 62 94 00       	add    $0x94626c,%eax
  80423b:	89 10                	mov    %edx,(%eax)
}
  80423d:	90                   	nop
  80423e:	c9                   	leave  
  80423f:	c3                   	ret    

00804240 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804240:	55                   	push   %ebp
  804241:	89 e5                	mov    %esp,%ebp
  804243:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804246:	83 ec 04             	sub    $0x4,%esp
  804249:	68 44 56 80 00       	push   $0x805644
  80424e:	68 9c 00 00 00       	push   $0x9c
  804253:	68 0b 56 80 00       	push   $0x80560b
  804258:	e8 55 d9 ff ff       	call   801bb2 <_panic>
  80425d:	66 90                	xchg   %ax,%ax
  80425f:	90                   	nop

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
