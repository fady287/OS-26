
obj/user/tst_malloc_2:     file format elf32-i386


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
  800031:	e8 33 1d 00 00       	call   801d69 <libmain>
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
  8000c2:	e8 c2 32 00 00       	call   803389 <malloc>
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
  800125:	68 e0 48 80 00       	push   $0x8048e0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 93 21 00 00       	call   8022c4 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 86 39 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 49 80 00       	push   $0x80495c
  800150:	6a 0c                	push   $0xc
  800152:	e8 6d 21 00 00       	call   8022c4 <cprintf_colored>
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
  800174:	e8 fb 38 00 00       	call   803a74 <sys_calculate_free_frames>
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
  8001f8:	68 d4 49 80 00       	push   $0x8049d4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c0 20 00 00       	call   8022c4 <cprintf_colored>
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
  800225:	68 60 4a 80 00       	push   $0x804a60
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 93 20 00 00       	call   8022c4 <cprintf_colored>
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
  800270:	e8 8a 3b 00 00       	call   803dff <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 4a 80 00       	push   $0x804ad8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 2e 20 00 00       	call   8022c4 <cprintf_colored>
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
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 fe 32 00 00       	call   8035cf <free>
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
  8002fc:	e8 be 37 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 4b 80 00       	push   $0x804b10
  800318:	6a 0c                	push   $0xc
  80031a:	e8 a5 1f 00 00       	call   8022c4 <cprintf_colored>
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
  8003b4:	68 5c 4b 80 00       	push   $0x804b5c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 04 1f 00 00       	call   8022c4 <cprintf_colored>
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
  8003f2:	68 98 4b 80 00       	push   $0x804b98
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 c6 1e 00 00       	call   8022c4 <cprintf_colored>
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
  800414:	68 d0 4b 80 00       	push   $0x804bd0
  800419:	6a 03                	push   $0x3
  80041b:	e8 a4 1e 00 00       	call   8022c4 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 5c 2f 00 00       	call   803389 <malloc>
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
  800479:	68 1c 4c 80 00       	push   $0x804c1c
  80047e:	6a 03                	push   $0x3
  800480:	e8 3f 1e 00 00       	call   8022c4 <cprintf_colored>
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
  800542:	68 4c 4c 80 00       	push   $0x804c4c
  800547:	6a 0c                	push   $0xc
  800549:	e8 76 1d 00 00       	call   8022c4 <cprintf_colored>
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
  80061c:	68 4c 4c 80 00       	push   $0x804c4c
  800621:	6a 0c                	push   $0xc
  800623:	e8 9c 1c 00 00       	call   8022c4 <cprintf_colored>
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
  8006f6:	68 4c 4c 80 00       	push   $0x804c4c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 c2 1b 00 00       	call   8022c4 <cprintf_colored>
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
  8007d0:	68 4c 4c 80 00       	push   $0x804c4c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 e8 1a 00 00       	call   8022c4 <cprintf_colored>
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
  8008aa:	68 4c 4c 80 00       	push   $0x804c4c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 0e 1a 00 00       	call   8022c4 <cprintf_colored>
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
  800984:	68 4c 4c 80 00       	push   $0x804c4c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 34 19 00 00       	call   8022c4 <cprintf_colored>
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
  800a82:	68 4c 4c 80 00       	push   $0x804c4c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 36 18 00 00       	call   8022c4 <cprintf_colored>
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
  800b80:	68 4c 4c 80 00       	push   $0x804c4c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 38 17 00 00       	call   8022c4 <cprintf_colored>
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
  800c7e:	68 4c 4c 80 00       	push   $0x804c4c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 3a 16 00 00       	call   8022c4 <cprintf_colored>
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
  800d7c:	68 4c 4c 80 00       	push   $0x804c4c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 3c 15 00 00       	call   8022c4 <cprintf_colored>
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
  800e69:	68 4c 4c 80 00       	push   $0x804c4c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 4f 14 00 00       	call   8022c4 <cprintf_colored>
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
  800f56:	68 4c 4c 80 00       	push   $0x804c4c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 62 13 00 00       	call   8022c4 <cprintf_colored>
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
  801043:	68 4c 4c 80 00       	push   $0x804c4c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 75 12 00 00       	call   8022c4 <cprintf_colored>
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
  801066:	68 9e 4c 80 00       	push   $0x804c9e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 52 12 00 00       	call   8022c4 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 d4 62 b4 00 0d 	movl   $0xd,0xb462d4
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
  8010c1:	e8 c3 22 00 00       	call   803389 <malloc>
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
  8010f0:	68 bc 4c 80 00       	push   $0x804cbc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 c8 11 00 00       	call   8022c4 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 bb 29 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 4c 80 00       	push   $0x804cf8
  801121:	6a 0c                	push   $0xc
  801123:	e8 9c 11 00 00       	call   8022c4 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 44 29 00 00       	call   803a74 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 d4 62 b4 00       	mov    0xb462d4,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 4d 80 00       	push   $0x804d68
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 70 11 00 00       	call   8022c4 <cprintf_colored>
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
  80117e:	e8 06 22 00 00       	call   803389 <malloc>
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
  801225:	68 b0 4d 80 00       	push   $0x804db0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 93 10 00 00       	call   8022c4 <cprintf_colored>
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
  801256:	e8 a4 2b 00 00       	call   803dff <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 4e 80 00       	push   $0x804e10
  801275:	6a 0c                	push   $0xc
  801277:	e8 48 10 00 00       	call   8022c4 <cprintf_colored>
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
  801297:	e8 c2 18 00 00       	call   802b5e <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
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
  8012e6:	68 54 4e 80 00       	push   $0x804e54
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 d2 0f 00 00       	call   8022c4 <cprintf_colored>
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
  801339:	68 8c 4e 80 00       	push   $0x804e8c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 ab 4e 80 00       	push   $0x804eab
  801348:	e8 7c 0c 00 00       	call   801fc9 <_panic>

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
  801391:	68 c8 4e 80 00       	push   $0x804ec8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 ab 4e 80 00       	push   $0x804eab
  8013a0:	e8 24 0c 00 00       	call   801fc9 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 4e 80 00       	push   $0x804ee8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 10 0f 00 00       	call   8022c4 <cprintf_colored>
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
  8013e3:	68 40 4f 80 00       	push   $0x804f40
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 d5 0e 00 00       	call   8022c4 <cprintf_colored>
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
  801420:	68 8c 4f 80 00       	push   $0x804f8c
  801425:	6a 03                	push   $0x3
  801427:	e8 98 0e 00 00       	call   8022c4 <cprintf_colored>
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
  80149f:	68 cc 4f 80 00       	push   $0x804fcc
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 19 0e 00 00       	call   8022c4 <cprintf_colored>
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
  80155a:	68 24 50 80 00       	push   $0x805024
  80155f:	6a 03                	push   $0x3
  801561:	e8 5e 0d 00 00       	call   8022c4 <cprintf_colored>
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
  8015fe:	68 4b 50 80 00       	push   $0x80504b
  801603:	6a 0c                	push   $0xc
  801605:	e8 ba 0c 00 00       	call   8022c4 <cprintf_colored>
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
  80162b:	68 60 50 80 00       	push   $0x805060
  801630:	6a 03                	push   $0x3
  801632:	e8 8d 0c 00 00       	call   8022c4 <cprintf_colored>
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
  801662:	68 8c 50 80 00       	push   $0x80508c
  801667:	6a 0c                	push   $0xc
  801669:	e8 56 0c 00 00       	call   8022c4 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 fb 23 00 00       	call   803a74 <sys_calculate_free_frames>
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
  8016cd:	68 f8 50 80 00       	push   $0x8050f8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 eb 0b 00 00       	call   8022c4 <cprintf_colored>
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
#define sizeOfMetaData 8

extern volatile bool printStats;

void _main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	53                   	push   %ebx
  8016f2:	81 ec c4 00 00 00    	sub    $0xc4,%esp
	printStats = 0;
  8016f8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016ff:	00 00 00 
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
  80171f:	68 50 51 80 00       	push   $0x805150
  801724:	6a 16                	push   $0x16
  801726:	68 7d 51 80 00       	push   $0x80517d
  80172b:	e8 99 08 00 00       	call   801fc9 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif

	//1. Alloc some spaces
	int eval = 0;
  801730:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~1. Alloc some spaces [50%]\n");
  801737:	83 ec 08             	sub    $0x8,%esp
  80173a:	68 91 51 80 00       	push   $0x805191
  80173f:	6a 03                	push   $0x3
  801741:	e8 7e 0b 00 00       	call   8022c4 <cprintf_colored>
  801746:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_block_allocations();
  801749:	e8 36 fb ff ff       	call   801284 <initial_block_allocations>
  80174e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		eval = ROUNDUP(eval * 50 / 100, 5); //rescale
  801751:	c7 45 cc 05 00 00 00 	movl   $0x5,-0x34(%ebp)
  801758:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80175b:	89 d0                	mov    %edx,%eax
  80175d:	c1 e0 02             	shl    $0x2,%eax
  801760:	01 d0                	add    %edx,%eax
  801762:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801769:	01 d0                	add    %edx,%eax
  80176b:	01 c0                	add    %eax,%eax
  80176d:	89 c1                	mov    %eax,%ecx
  80176f:	b8 1f 85 eb 51       	mov    $0x51eb851f,%eax
  801774:	f7 e9                	imul   %ecx
  801776:	c1 fa 05             	sar    $0x5,%edx
  801779:	89 c8                	mov    %ecx,%eax
  80177b:	c1 f8 1f             	sar    $0x1f,%eax
  80177e:	29 c2                	sub    %eax,%edx
  801780:	89 d0                	mov    %edx,%eax
  801782:	89 c2                	mov    %eax,%edx
  801784:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801787:	01 d0                	add    %edx,%eax
  801789:	48                   	dec    %eax
  80178a:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80178d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801790:	ba 00 00 00 00       	mov    $0x0,%edx
  801795:	f7 75 cc             	divl   -0x34(%ebp)
  801798:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80179b:	29 d0                	sub    %edx,%eax
  80179d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	//2. Fill-up the remaining pages using the 2KB block
	void *va;
	int is_correct;
	cprintf_colored(TEXT_cyan,"%~2. Fill-up the remaining pages using the 2KB block [15%]\n");
  8017a0:	83 ec 08             	sub    $0x8,%esp
  8017a3:	68 b0 51 80 00       	push   $0x8051b0
  8017a8:	6a 03                	push   $0x3
  8017aa:	e8 15 0b 00 00       	call   8022c4 <cprintf_colored>
  8017af:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8017b2:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8017b9:	e8 b6 22 00 00       	call   803a74 <sys_calculate_free_frames>
  8017be:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8017c1:	e8 f9 22 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  8017c6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		int remainPagesInWS = myEnv->page_WS_max_size - LIST_SIZE(&(myEnv->page_WS_active_list)) ;
  8017c9:	a1 38 62 94 00       	mov    0x946238,%eax
  8017ce:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8017d4:	a1 38 62 94 00       	mov    0x946238,%eax
  8017d9:	8b 80 90 00 00 00    	mov    0x90(%eax),%eax
  8017df:	29 c2                	sub    %eax,%edx
  8017e1:	89 d0                	mov    %edx,%eax
  8017e3:	89 45 bc             	mov    %eax,-0x44(%ebp)
		int requiredNumOf2KBBlks = MIN(remainPagesInWS, ((USER_HEAP_MAX-USER_HEAP_START)/PAGE_SIZE - numOfAllocPages)) * 2;
  8017e6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8017e9:	89 45 b8             	mov    %eax,-0x48(%ebp)
  8017ec:	a1 30 62 94 00       	mov    0x946230,%eax
  8017f1:	ba 00 00 02 00       	mov    $0x20000,%edx
  8017f6:	29 c2                	sub    %eax,%edx
  8017f8:	89 d0                	mov    %edx,%eax
  8017fa:	89 45 b4             	mov    %eax,-0x4c(%ebp)
  8017fd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801800:	8b 55 b4             	mov    -0x4c(%ebp),%edx
  801803:	39 d0                	cmp    %edx,%eax
  801805:	76 02                	jbe    801809 <_main+0x11b>
  801807:	89 d0                	mov    %edx,%eax
  801809:	01 c0                	add    %eax,%eax
  80180b:	89 45 b0             	mov    %eax,-0x50(%ebp)
		int curIndex = BUDDY_UPPER_LEVEL;
  80180e:	c7 45 ac 0b 00 00 00 	movl   $0xb,-0x54(%ebp)
		int curSize = DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE;
  801815:	c7 45 a8 f6 07 00 00 	movl   $0x7f6,-0x58(%ebp)
		//allocate the remaining 2KB block from last level
		{
			va = malloc(curSize);
  80181c:	8b 45 a8             	mov    -0x58(%ebp),%eax
  80181f:	83 ec 0c             	sub    $0xc,%esp
  801822:	50                   	push   %eax
  801823:	e8 61 1b 00 00       	call   803389 <malloc>
  801828:	83 c4 10             	add    $0x10,%esp
  80182b:	89 45 a4             	mov    %eax,-0x5c(%ebp)
		}
		numOfAllocBlocksPerSize[curIndex]++ ;
  80182e:	8b 45 ac             	mov    -0x54(%ebp),%eax
  801831:	8b 04 85 00 62 94 00 	mov    0x946200(,%eax,4),%eax
  801838:	8d 50 01             	lea    0x1(%eax),%edx
  80183b:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80183e:	89 14 85 00 62 94 00 	mov    %edx,0x946200(,%eax,4)
		//Fill-up the remaining pages in WS with 2KB alloc's
		{
			//malloc((USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE);
		}
		uint32 currentVA = USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
  801845:	a1 30 62 94 00       	mov    0x946230,%eax
  80184a:	c1 e0 0c             	shl    $0xc,%eax
  80184d:	05 00 00 00 80       	add    $0x80000000,%eax
  801852:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int progressBarStep = requiredNumOf2KBBlks / 20 ;
  801855:	8b 4d b0             	mov    -0x50(%ebp),%ecx
  801858:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80185d:	f7 e9                	imul   %ecx
  80185f:	c1 fa 03             	sar    $0x3,%edx
  801862:	89 c8                	mov    %ecx,%eax
  801864:	c1 f8 1f             	sar    $0x1f,%eax
  801867:	29 c2                	sub    %eax,%edx
  801869:	89 d0                	mov    %edx,%eax
  80186b:	89 45 a0             	mov    %eax,-0x60(%ebp)
		cprintf("%~\n\n>>>>>>>>>>>requiredNumOf2KBBlks = %d\n20#: ", requiredNumOf2KBBlks);
  80186e:	83 ec 08             	sub    $0x8,%esp
  801871:	ff 75 b0             	pushl  -0x50(%ebp)
  801874:	68 ec 51 80 00       	push   $0x8051ec
  801879:	e8 19 0a 00 00       	call   802297 <cprintf>
  80187e:	83 c4 10             	add    $0x10,%esp
		for (int i = 1; i <= requiredNumOf2KBBlks; ++i)
  801881:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
  801888:	e9 b2 00 00 00       	jmp    80193f <_main+0x251>
		{
			if (i % progressBarStep == 0)
  80188d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801890:	99                   	cltd   
  801891:	f7 7d a0             	idivl  -0x60(%ebp)
  801894:	89 d0                	mov    %edx,%eax
  801896:	85 c0                	test   %eax,%eax
  801898:	75 10                	jne    8018aa <_main+0x1bc>
				cprintf("%~#");
  80189a:	83 ec 0c             	sub    $0xc,%esp
  80189d:	68 1b 52 80 00       	push   $0x80521b
  8018a2:	e8 f0 09 00 00       	call   802297 <cprintf>
  8018a7:	83 c4 10             	add    $0x10,%esp
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  8018aa:	8b 45 a8             	mov    -0x58(%ebp),%eax
  8018ad:	83 ec 0c             	sub    $0xc,%esp
  8018b0:	50                   	push   %eax
  8018b1:	e8 d3 1a 00 00       	call   803389 <malloc>
  8018b6:	83 c4 10             	add    $0x10,%esp
  8018b9:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}
			numOfAllocBlocksPerSize[curIndex]++ ;
  8018bc:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8018bf:	8b 04 85 00 62 94 00 	mov    0x946200(,%eax,4),%eax
  8018c6:	8d 50 01             	lea    0x1(%eax),%edx
  8018c9:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8018cc:	89 14 85 00 62 94 00 	mov    %edx,0x946200(,%eax,4)

			uint32 expectedVA = currentVA ;
  8018d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018d6:	89 45 9c             	mov    %eax,-0x64(%ebp)
			if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  8018d9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018dd:	74 41                	je     801920 <_main+0x232>
  8018df:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  8018e2:	89 45 98             	mov    %eax,-0x68(%ebp)
  8018e5:	8b 45 98             	mov    -0x68(%ebp),%eax
  8018e8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8018ed:	3b 45 9c             	cmp    -0x64(%ebp),%eax
  8018f0:	74 2e                	je     801920 <_main+0x232>
			{
				is_correct = 0;
  8018f2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
				cprintf_colored(TEXT_TESTERR_CLR, "Block Alloc #2.%d: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n", i, expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  8018f9:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  8018fc:	89 45 94             	mov    %eax,-0x6c(%ebp)
  8018ff:	8b 45 94             	mov    -0x6c(%ebp),%eax
  801902:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801907:	83 ec 0c             	sub    $0xc,%esp
  80190a:	50                   	push   %eax
  80190b:	ff 75 9c             	pushl  -0x64(%ebp)
  80190e:	ff 75 e8             	pushl  -0x18(%ebp)
  801911:	68 20 52 80 00       	push   $0x805220
  801916:	6a 0c                	push   $0xc
  801918:	e8 a7 09 00 00       	call   8022c4 <cprintf_colored>
  80191d:	83 c4 20             	add    $0x20,%esp
			}
			if (i%2 == 0)
  801920:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801923:	83 e0 01             	and    $0x1,%eax
  801926:	85 c0                	test   %eax,%eax
  801928:	75 12                	jne    80193c <_main+0x24e>
			{
				numOfAllocPages++;
  80192a:	a1 30 62 94 00       	mov    0x946230,%eax
  80192f:	40                   	inc    %eax
  801930:	a3 30 62 94 00       	mov    %eax,0x946230
				currentVA += PAGE_SIZE;
  801935:	81 45 ec 00 10 00 00 	addl   $0x1000,-0x14(%ebp)
			//malloc((USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE);
		}
		uint32 currentVA = USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
		int progressBarStep = requiredNumOf2KBBlks / 20 ;
		cprintf("%~\n\n>>>>>>>>>>>requiredNumOf2KBBlks = %d\n20#: ", requiredNumOf2KBBlks);
		for (int i = 1; i <= requiredNumOf2KBBlks; ++i)
  80193c:	ff 45 e8             	incl   -0x18(%ebp)
  80193f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801942:	3b 45 b0             	cmp    -0x50(%ebp),%eax
  801945:	0f 8e 42 ff ff ff    	jle    80188d <_main+0x19f>
			{
				numOfAllocPages++;
				currentVA += PAGE_SIZE;
			}
		}
		cprintf("%~\n");
  80194b:	83 ec 0c             	sub    $0xc,%esp
  80194e:	68 6f 52 80 00       	push   $0x80526f
  801953:	e8 3f 09 00 00       	call   802297 <cprintf>
  801958:	83 c4 10             	add    $0x10,%esp
		//Fill-up the remaining pages in UHEAP with one BIG alloc
		uint32 oneBigAllocSize = (USER_HEAP_MAX-USER_HEAP_START) - numOfAllocPages*PAGE_SIZE ;
  80195b:	a1 30 62 94 00       	mov    0x946230,%eax
  801960:	c1 e0 0c             	shl    $0xc,%eax
  801963:	ba 00 00 00 20       	mov    $0x20000000,%edx
  801968:	29 c2                	sub    %eax,%edx
  80196a:	89 d0                	mov    %edx,%eax
  80196c:	89 45 90             	mov    %eax,-0x70(%ebp)
		{
			malloc(oneBigAllocSize);
  80196f:	83 ec 0c             	sub    $0xc,%esp
  801972:	ff 75 90             	pushl  -0x70(%ebp)
  801975:	e8 0f 1a 00 00       	call   803389 <malloc>
  80197a:	83 c4 10             	add    $0x10,%esp
		}
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  80197d:	e8 3d 21 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801982:	89 45 8c             	mov    %eax,-0x74(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801985:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801988:	3b 45 8c             	cmp    -0x74(%ebp),%eax
  80198b:	74 19                	je     8019a6 <_main+0x2b8>
  80198d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801994:	83 ec 08             	sub    $0x8,%esp
  801997:	68 8c 50 80 00       	push   $0x80508c
  80199c:	6a 0c                	push   $0xc
  80199e:	e8 21 09 00 00       	call   8022c4 <cprintf_colored>
  8019a3:	83 c4 10             	add    $0x10,%esp

		if (is_correct) eval += 10;
  8019a6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019aa:	74 04                	je     8019b0 <_main+0x2c2>
  8019ac:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		is_correct = 1;
  8019b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	}

	//3: Allocate the single remaining block from each level*/
	cprintf_colored(TEXT_cyan, "%~\n3: Allocate the single remaining block from each level\n\n") ;
  8019b7:	83 ec 08             	sub    $0x8,%esp
  8019ba:	68 74 52 80 00       	push   $0x805274
  8019bf:	6a 03                	push   $0x3
  8019c1:	e8 fe 08 00 00       	call   8022c4 <cprintf_colored>
  8019c6:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8019c9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  8019d0:	e8 9f 20 00 00       	call   803a74 <sys_calculate_free_frames>
  8019d5:	89 45 88             	mov    %eax,-0x78(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8019d8:	e8 e2 20 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  8019dd:	89 45 84             	mov    %eax,-0x7c(%ebp)
		uint32 expectedVA = USER_HEAP_START ;
  8019e0:	c7 45 e4 00 00 00 80 	movl   $0x80000000,-0x1c(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l < BUDDY_UPPER_LEVEL; ++l) //block from last level already allocated in prev step
  8019e7:	c7 45 e0 04 00 00 00 	movl   $0x4,-0x20(%ebp)
  8019ee:	e9 94 00 00 00       	jmp    801a87 <_main+0x399>
		{
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
  8019f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8019fb:	88 c1                	mov    %al,%cl
  8019fd:	d3 e2                	shl    %cl,%edx
  8019ff:	89 d0                	mov    %edx,%eax
  801a01:	83 e8 0a             	sub    $0xa,%eax
  801a04:	89 45 80             	mov    %eax,-0x80(%ebp)
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  801a07:	8b 45 80             	mov    -0x80(%ebp),%eax
  801a0a:	83 ec 0c             	sub    $0xc,%esp
  801a0d:	50                   	push   %eax
  801a0e:	e8 76 19 00 00       	call   803389 <malloc>
  801a13:	83 c4 10             	add    $0x10,%esp
  801a16:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}

			numOfAllocBlocksPerSize[l]++ ;
  801a19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a1c:	8b 04 85 00 62 94 00 	mov    0x946200(,%eax,4),%eax
  801a23:	8d 50 01             	lea    0x1(%eax),%edx
  801a26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a29:	89 14 85 00 62 94 00 	mov    %edx,0x946200(,%eax,4)

			expectedVA += PAGE_SIZE;
  801a30:	81 45 e4 00 10 00 00 	addl   $0x1000,-0x1c(%ebp)
			if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  801a37:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a3b:	74 47                	je     801a84 <_main+0x396>
  801a3d:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801a40:	89 85 7c ff ff ff    	mov    %eax,-0x84(%ebp)
  801a46:	8b 85 7c ff ff ff    	mov    -0x84(%ebp),%eax
  801a4c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a51:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a54:	74 2e                	je     801a84 <_main+0x396>
			{
				is_correct = 0;
  801a56:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #3: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  801a5d:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801a60:	89 85 78 ff ff ff    	mov    %eax,-0x88(%ebp)
  801a66:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  801a6c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801a71:	50                   	push   %eax
  801a72:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a75:	68 b0 52 80 00       	push   $0x8052b0
  801a7a:	6a 0c                	push   $0xc
  801a7c:	e8 43 08 00 00       	call   8022c4 <cprintf_colored>
  801a81:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
		int freeFrames = (int)sys_calculate_free_frames() ;
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
		uint32 expectedVA = USER_HEAP_START ;
		for (int l = BUDDY_LOWER_LEVEL; l < BUDDY_UPPER_LEVEL; ++l) //block from last level already allocated in prev step
  801a84:	ff 45 e0             	incl   -0x20(%ebp)
  801a87:	83 7d e0 0a          	cmpl   $0xa,-0x20(%ebp)
  801a8b:	0f 8e 62 ff ff ff    	jle    8019f3 <_main+0x305>
			{
				is_correct = 0;
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #3: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
			}
		}
		int expectedNumOfAllocPages = 0;
  801a91:	c7 85 74 ff ff ff 00 	movl   $0x0,-0x8c(%ebp)
  801a98:	00 00 00 
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801a9b:	e8 1f 20 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801aa0:	89 85 70 ff ff ff    	mov    %eax,-0x90(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801aa6:	8b 45 84             	mov    -0x7c(%ebp),%eax
  801aa9:	3b 85 70 ff ff ff    	cmp    -0x90(%ebp),%eax
  801aaf:	74 19                	je     801aca <_main+0x3dc>
  801ab1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ab8:	83 ec 08             	sub    $0x8,%esp
  801abb:	68 00 53 80 00       	push   $0x805300
  801ac0:	6a 0c                	push   $0xc
  801ac2:	e8 fd 07 00 00       	call   8022c4 <cprintf_colored>
  801ac7:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801aca:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801acd:	e8 a2 1f 00 00       	call   803a74 <sys_calculate_free_frames>
  801ad2:	29 c3                	sub    %eax,%ebx
  801ad4:	89 da                	mov    %ebx,%edx
  801ad6:	8b 85 74 ff ff ff    	mov    -0x8c(%ebp),%eax
  801adc:	39 c2                	cmp    %eax,%edx
  801ade:	74 29                	je     801b09 <_main+0x41b>
  801ae0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ae7:	8b 5d 88             	mov    -0x78(%ebp),%ebx
  801aea:	e8 85 1f 00 00       	call   803a74 <sys_calculate_free_frames>
  801aef:	29 c3                	sub    %eax,%ebx
  801af1:	89 d8                	mov    %ebx,%eax
  801af3:	50                   	push   %eax
  801af4:	ff b5 74 ff ff ff    	pushl  -0x8c(%ebp)
  801afa:	68 6c 53 80 00       	push   $0x80536c
  801aff:	6a 0c                	push   $0xc
  801b01:	e8 be 07 00 00       	call   8022c4 <cprintf_colored>
  801b06:	83 c4 10             	add    $0x10,%esp
		if (is_correct) eval += 10;
  801b09:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b0d:	74 04                	je     801b13 <_main+0x425>
  801b0f:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	}

	//4. Run out-of-heap memory
	cprintf_colored(TEXT_cyan,"%~4. Run out-of-heap memory [15%]\n");
  801b13:	83 ec 08             	sub    $0x8,%esp
  801b16:	68 c0 53 80 00       	push   $0x8053c0
  801b1b:	6a 03                	push   $0x3
  801b1d:	e8 a2 07 00 00       	call   8022c4 <cprintf_colored>
  801b22:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801b25:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801b2c:	e8 43 1f 00 00       	call   803a74 <sys_calculate_free_frames>
  801b31:	89 85 6c ff ff ff    	mov    %eax,-0x94(%ebp)
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  801b37:	e8 83 1f 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801b3c:	89 85 68 ff ff ff    	mov    %eax,-0x98(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801b42:	c7 45 dc 04 00 00 00 	movl   $0x4,-0x24(%ebp)
  801b49:	e9 8c 00 00 00       	jmp    801bda <_main+0x4ec>
		{
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
  801b4e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b51:	ba 01 00 00 00       	mov    $0x1,%edx
  801b56:	88 c1                	mov    %al,%cl
  801b58:	d3 e2                	shl    %cl,%edx
  801b5a:	89 d0                	mov    %edx,%eax
  801b5c:	83 e8 0a             	sub    $0xa,%eax
  801b5f:	89 85 64 ff ff ff    	mov    %eax,-0x9c(%ebp)
			//allocate a new block with the curSize
			{
				va = malloc(curSize);
  801b65:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
  801b6b:	83 ec 0c             	sub    $0xc,%esp
  801b6e:	50                   	push   %eax
  801b6f:	e8 15 18 00 00       	call   803389 <malloc>
  801b74:	83 c4 10             	add    $0x10,%esp
  801b77:	89 45 a4             	mov    %eax,-0x5c(%ebp)
			}
			//cprintf("va = kmalloc(%d) => %x\n", curSize, va);
			uint32 expectedVA = 0;
  801b7a:	c7 85 60 ff ff ff 00 	movl   $0x0,-0xa0(%ebp)
  801b81:	00 00 00 
			if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  801b84:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b88:	74 4d                	je     801bd7 <_main+0x4e9>
  801b8a:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801b8d:	89 85 5c ff ff ff    	mov    %eax,-0xa4(%ebp)
  801b93:	8b 85 5c ff ff ff    	mov    -0xa4(%ebp),%eax
  801b99:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801b9e:	3b 85 60 ff ff ff    	cmp    -0xa0(%ebp),%eax
  801ba4:	74 31                	je     801bd7 <_main+0x4e9>
			{
				is_correct = 0;
  801ba6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #4: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  801bad:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  801bb0:	89 85 58 ff ff ff    	mov    %eax,-0xa8(%ebp)
  801bb6:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  801bbc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801bc1:	50                   	push   %eax
  801bc2:	ff b5 60 ff ff ff    	pushl  -0xa0(%ebp)
  801bc8:	68 e4 53 80 00       	push   $0x8053e4
  801bcd:	6a 0c                	push   $0xc
  801bcf:	e8 f0 06 00 00       	call   8022c4 <cprintf_colored>
  801bd4:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_cyan,"%~4. Run out-of-heap memory [15%]\n");
	{
		is_correct = 1;
		int freeFrames = (int)sys_calculate_free_frames() ;
		int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801bd7:	ff 45 dc             	incl   -0x24(%ebp)
  801bda:	83 7d dc 0b          	cmpl   $0xb,-0x24(%ebp)
  801bde:	0f 8e 6a ff ff ff    	jle    801b4e <_main+0x460>
				is_correct = 0;
				cprintf_colored(TEXT_TESTERR_CLR, "%~Block Alloc #4: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n",  expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
			}
		}

		int expectedNumOfAllocPages = 0;
  801be4:	c7 85 54 ff ff ff 00 	movl   $0x0,-0xac(%ebp)
  801beb:	00 00 00 
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801bee:	e8 cc 1e 00 00       	call   803abf <sys_pf_calculate_allocated_pages>
  801bf3:	89 85 50 ff ff ff    	mov    %eax,-0xb0(%ebp)
		if ((usedDiskPagesBefore - usedDiskPagesAfter) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801bf9:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  801bff:	3b 85 50 ff ff ff    	cmp    -0xb0(%ebp),%eax
  801c05:	74 19                	je     801c20 <_main+0x532>
  801c07:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c0e:	83 ec 08             	sub    $0x8,%esp
  801c11:	68 8c 50 80 00       	push   $0x80508c
  801c16:	6a 0c                	push   $0xc
  801c18:	e8 a7 06 00 00       	call   8022c4 <cprintf_colored>
  801c1d:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) != expectedNumOfAllocPages) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Wrong allocation: invalid number of allocated pages! Expected = %d, Actual = %d\n", expectedNumOfAllocPages, freeFrames - sys_calculate_free_frames()); }
  801c20:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c26:	e8 49 1e 00 00       	call   803a74 <sys_calculate_free_frames>
  801c2b:	29 c3                	sub    %eax,%ebx
  801c2d:	89 da                	mov    %ebx,%edx
  801c2f:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  801c35:	39 c2                	cmp    %eax,%edx
  801c37:	74 2c                	je     801c65 <_main+0x577>
  801c39:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c40:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
  801c46:	e8 29 1e 00 00       	call   803a74 <sys_calculate_free_frames>
  801c4b:	29 c3                	sub    %eax,%ebx
  801c4d:	89 d8                	mov    %ebx,%eax
  801c4f:	50                   	push   %eax
  801c50:	ff b5 54 ff ff ff    	pushl  -0xac(%ebp)
  801c56:	68 34 54 80 00       	push   $0x805434
  801c5b:	6a 0c                	push   $0xc
  801c5d:	e8 62 06 00 00       	call   8022c4 <cprintf_colored>
  801c62:	83 c4 10             	add    $0x10,%esp
		if (is_correct) eval += 20;
  801c65:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c69:	74 04                	je     801c6f <_main+0x581>
  801c6b:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	//5. Check Permissions
	cprintf_colored(TEXT_cyan,"%~\n5. Check permissions of allocated spaces in BLOCK ALLOCATOR [10%]\n");
  801c6f:	83 ec 08             	sub    $0x8,%esp
  801c72:	68 88 54 80 00       	push   $0x805488
  801c77:	6a 03                	push   $0x3
  801c79:	e8 46 06 00 00       	call   8022c4 <cprintf_colored>
  801c7e:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801c81:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		uint32 lastAllocAddress = (uint32)ptr_allocations[8] + 2*Mega ;
  801c88:	a1 40 60 80 00       	mov    0x806040,%eax
  801c8d:	05 00 00 20 00       	add    $0x200000,%eax
  801c92:	89 85 4c ff ff ff    	mov    %eax,-0xb4(%ebp)
		uint64 va;
		uint32 endVA = 	USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;
  801c98:	a1 30 62 94 00       	mov    0x946230,%eax
  801c9d:	c1 e0 0c             	shl    $0xc,%eax
  801ca0:	05 00 00 00 80       	add    $0x80000000,%eax
  801ca5:	89 85 48 ff ff ff    	mov    %eax,-0xb8(%ebp)

		for (va = USER_HEAP_START; va < endVA; va+=PAGE_SIZE)
  801cab:	c7 45 d0 00 00 00 80 	movl   $0x80000000,-0x30(%ebp)
  801cb2:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
  801cb9:	eb 6b                	jmp    801d26 <_main+0x638>
		{
			unsigned int * table;
			uint32 perm = vpt[VPN(va)] & 0xFFF;
  801cbb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cbe:	c1 e8 0c             	shr    $0xc,%eax
  801cc1:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  801cc8:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ccd:	89 85 44 ff ff ff    	mov    %eax,-0xbc(%ebp)
			if ((perm & PERM_USER) != PERM_USER || (perm & PERM_WRITEABLE) != PERM_WRITEABLE || (perm & PERM_UHPAGE) != PERM_UHPAGE)
  801cd3:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  801cd9:	83 e0 04             	and    $0x4,%eax
  801cdc:	85 c0                	test   %eax,%eax
  801cde:	74 1c                	je     801cfc <_main+0x60e>
  801ce0:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  801ce6:	83 e0 02             	and    $0x2,%eax
  801ce9:	85 c0                	test   %eax,%eax
  801ceb:	74 0f                	je     801cfc <_main+0x60e>
  801ced:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  801cf3:	25 00 04 00 00       	and    $0x400,%eax
  801cf8:	85 c0                	test   %eax,%eax
  801cfa:	75 1f                	jne    801d1b <_main+0x62d>
			{
				if (is_correct)
  801cfc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d00:	74 19                	je     801d1b <_main+0x62d>
				{
					is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Block Alloc #5: Wrong permissions: pages should be mapped with user permission, writeable & marked as user heap\n");
  801d02:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d09:	83 ec 08             	sub    $0x8,%esp
  801d0c:	68 d0 54 80 00       	push   $0x8054d0
  801d11:	6a 0c                	push   $0xc
  801d13:	e8 ac 05 00 00       	call   8022c4 <cprintf_colored>
  801d18:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
		uint32 lastAllocAddress = (uint32)ptr_allocations[8] + 2*Mega ;
		uint64 va;
		uint32 endVA = 	USER_HEAP_START + numOfAllocPages*PAGE_SIZE ;

		for (va = USER_HEAP_START; va < endVA; va+=PAGE_SIZE)
  801d1b:	81 45 d0 00 10 00 00 	addl   $0x1000,-0x30(%ebp)
  801d22:	83 55 d4 00          	adcl   $0x0,-0x2c(%ebp)
  801d26:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  801d2c:	ba 00 00 00 00       	mov    $0x0,%edx
  801d31:	3b 55 d4             	cmp    -0x2c(%ebp),%edx
  801d34:	77 85                	ja     801cbb <_main+0x5cd>
  801d36:	3b 55 d4             	cmp    -0x2c(%ebp),%edx
  801d39:	72 09                	jb     801d44 <_main+0x656>
  801d3b:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801d3e:	0f 87 77 ff ff ff    	ja     801cbb <_main+0x5cd>
				{
					is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~Block Alloc #5: Wrong permissions: pages should be mapped with user permission, writeable & marked as user heap\n");
				}
			}
		}
		if (is_correct) eval += 10;
  801d44:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d48:	74 04                	je     801d4e <_main+0x660>
  801d4a:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	}

	cprintf_colored(TEXT_light_green,"%~\nTest malloc Block Alloc Completed. Evaluation = %d%\n", eval);
  801d4e:	83 ec 04             	sub    $0x4,%esp
  801d51:	ff 75 f4             	pushl  -0xc(%ebp)
  801d54:	68 44 55 80 00       	push   $0x805544
  801d59:	6a 0a                	push   $0xa
  801d5b:	e8 64 05 00 00       	call   8022c4 <cprintf_colored>
  801d60:	83 c4 10             	add    $0x10,%esp
}
  801d63:	90                   	nop
  801d64:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d67:	c9                   	leave  
  801d68:	c3                   	ret    

00801d69 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801d69:	55                   	push   %ebp
  801d6a:	89 e5                	mov    %esp,%ebp
  801d6c:	57                   	push   %edi
  801d6d:	56                   	push   %esi
  801d6e:	53                   	push   %ebx
  801d6f:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801d75:	e8 c2 1e 00 00       	call   803c3c <sys_getenvindex>
  801d7a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801d7d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d80:	89 d0                	mov    %edx,%eax
  801d82:	c1 e0 03             	shl    $0x3,%eax
  801d85:	01 d0                	add    %edx,%eax
  801d87:	c1 e0 07             	shl    $0x7,%eax
  801d8a:	29 d0                	sub    %edx,%eax
  801d8c:	c1 e0 02             	shl    $0x2,%eax
  801d8f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801d94:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d99:	a1 38 62 94 00       	mov    0x946238,%eax
  801d9e:	8a 40 10             	mov    0x10(%eax),%al
  801da1:	84 c0                	test   %al,%al
  801da3:	74 0d                	je     801db2 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801da5:	a1 38 62 94 00       	mov    0x946238,%eax
  801daa:	83 c0 10             	add    $0x10,%eax
  801dad:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801db2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801db6:	7e 0a                	jle    801dc2 <libmain+0x59>
		binaryname = argv[0];
  801db8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbb:	8b 00                	mov    (%eax),%eax
  801dbd:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801dc2:	83 ec 08             	sub    $0x8,%esp
  801dc5:	ff 75 0c             	pushl  0xc(%ebp)
  801dc8:	ff 75 08             	pushl  0x8(%ebp)
  801dcb:	e8 1e f9 ff ff       	call   8016ee <_main>
  801dd0:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dd3:	a1 00 60 80 00       	mov    0x806000,%eax
  801dd8:	85 c0                	test   %eax,%eax
  801dda:	0f 84 b7 01 00 00    	je     801f97 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801de0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801de6:	bb b8 56 80 00       	mov    $0x8056b8,%ebx
  801deb:	ba 0e 00 00 00       	mov    $0xe,%edx
  801df0:	89 c7                	mov    %eax,%edi
  801df2:	89 de                	mov    %ebx,%esi
  801df4:	89 d1                	mov    %edx,%ecx
  801df6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801df8:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801dfe:	b9 56 00 00 00       	mov    $0x56,%ecx
  801e03:	b0 00                	mov    $0x0,%al
  801e05:	89 d7                	mov    %edx,%edi
  801e07:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801e09:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801e10:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801e13:	83 ec 08             	sub    $0x8,%esp
  801e16:	50                   	push   %eax
  801e17:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801e1d:	50                   	push   %eax
  801e1e:	e8 19 20 00 00       	call   803e3c <sys_utilities>
  801e23:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e26:	e8 99 1b 00 00       	call   8039c4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e2b:	83 ec 0c             	sub    $0xc,%esp
  801e2e:	68 94 55 80 00       	push   $0x805594
  801e33:	e8 5f 04 00 00       	call   802297 <cprintf>
  801e38:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e3e:	85 c0                	test   %eax,%eax
  801e40:	74 58                	je     801e9a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e42:	e8 13 20 00 00       	call   803e5a <sys_get_optimal_num_faults>
  801e47:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e4a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e50:	bb 1c 57 80 00       	mov    $0x80571c,%ebx
  801e55:	ba 11 00 00 00       	mov    $0x11,%edx
  801e5a:	89 c7                	mov    %eax,%edi
  801e5c:	89 de                	mov    %ebx,%esi
  801e5e:	89 d1                	mov    %edx,%ecx
  801e60:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801e62:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801e65:	b9 53 00 00 00       	mov    $0x53,%ecx
  801e6a:	b0 00                	mov    $0x0,%al
  801e6c:	89 d7                	mov    %edx,%edi
  801e6e:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801e70:	83 ec 08             	sub    $0x8,%esp
  801e73:	ff 75 dc             	pushl  -0x24(%ebp)
  801e76:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e7c:	50                   	push   %eax
  801e7d:	e8 ba 1f 00 00       	call   803e3c <sys_utilities>
  801e82:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e85:	83 ec 08             	sub    $0x8,%esp
  801e88:	ff 75 dc             	pushl  -0x24(%ebp)
  801e8b:	68 bc 55 80 00       	push   $0x8055bc
  801e90:	e8 02 04 00 00       	call   802297 <cprintf>
  801e95:	83 c4 10             	add    $0x10,%esp
  801e98:	eb 59                	jmp    801ef3 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e9a:	a1 38 62 94 00       	mov    0x946238,%eax
  801e9f:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801ea5:	a1 38 62 94 00       	mov    0x946238,%eax
  801eaa:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801eb0:	83 ec 04             	sub    $0x4,%esp
  801eb3:	52                   	push   %edx
  801eb4:	50                   	push   %eax
  801eb5:	68 e0 55 80 00       	push   $0x8055e0
  801eba:	e8 d8 03 00 00       	call   802297 <cprintf>
  801ebf:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801ec2:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec7:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801ecd:	a1 38 62 94 00       	mov    0x946238,%eax
  801ed2:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801ed8:	a1 38 62 94 00       	mov    0x946238,%eax
  801edd:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801ee3:	51                   	push   %ecx
  801ee4:	52                   	push   %edx
  801ee5:	50                   	push   %eax
  801ee6:	68 08 56 80 00       	push   $0x805608
  801eeb:	e8 a7 03 00 00       	call   802297 <cprintf>
  801ef0:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801ef3:	a1 38 62 94 00       	mov    0x946238,%eax
  801ef8:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801efe:	83 ec 08             	sub    $0x8,%esp
  801f01:	50                   	push   %eax
  801f02:	68 60 56 80 00       	push   $0x805660
  801f07:	e8 8b 03 00 00       	call   802297 <cprintf>
  801f0c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801f0f:	83 ec 0c             	sub    $0xc,%esp
  801f12:	68 74 56 80 00       	push   $0x805674
  801f17:	e8 7b 03 00 00       	call   802297 <cprintf>
  801f1c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f1f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f26:	eb 28                	jmp    801f50 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f28:	a1 38 62 94 00       	mov    0x946238,%eax
  801f2d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f30:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f36:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801f39:	83 ec 04             	sub    $0x4,%esp
  801f3c:	50                   	push   %eax
  801f3d:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f40:	68 8b 56 80 00       	push   $0x80568b
  801f45:	e8 4d 03 00 00       	call   802297 <cprintf>
  801f4a:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f4d:	ff 45 e4             	incl   -0x1c(%ebp)
  801f50:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801f54:	7e d2                	jle    801f28 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f56:	83 ec 0c             	sub    $0xc,%esp
  801f59:	68 9a 56 80 00       	push   $0x80569a
  801f5e:	e8 34 03 00 00       	call   802297 <cprintf>
  801f63:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801f66:	a1 38 62 94 00       	mov    0x946238,%eax
  801f6b:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801f71:	83 ec 08             	sub    $0x8,%esp
  801f74:	50                   	push   %eax
  801f75:	68 9e 56 80 00       	push   $0x80569e
  801f7a:	e8 18 03 00 00       	call   802297 <cprintf>
  801f7f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f82:	83 ec 0c             	sub    $0xc,%esp
  801f85:	68 94 55 80 00       	push   $0x805594
  801f8a:	e8 08 03 00 00       	call   802297 <cprintf>
  801f8f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f92:	e8 47 1a 00 00       	call   8039de <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801f97:	e8 1f 00 00 00       	call   801fbb <exit>
}
  801f9c:	90                   	nop
  801f9d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801fa0:	5b                   	pop    %ebx
  801fa1:	5e                   	pop    %esi
  801fa2:	5f                   	pop    %edi
  801fa3:	5d                   	pop    %ebp
  801fa4:	c3                   	ret    

00801fa5 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801fa5:	55                   	push   %ebp
  801fa6:	89 e5                	mov    %esp,%ebp
  801fa8:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801fab:	83 ec 0c             	sub    $0xc,%esp
  801fae:	6a 00                	push   $0x0
  801fb0:	e8 53 1c 00 00       	call   803c08 <sys_destroy_env>
  801fb5:	83 c4 10             	add    $0x10,%esp
}
  801fb8:	90                   	nop
  801fb9:	c9                   	leave  
  801fba:	c3                   	ret    

00801fbb <exit>:

void
exit(void)
{
  801fbb:	55                   	push   %ebp
  801fbc:	89 e5                	mov    %esp,%ebp
  801fbe:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fc1:	e8 a8 1c 00 00       	call   803c6e <sys_exit_env>
}
  801fc6:	90                   	nop
  801fc7:	c9                   	leave  
  801fc8:	c3                   	ret    

00801fc9 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fc9:	55                   	push   %ebp
  801fca:	89 e5                	mov    %esp,%ebp
  801fcc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fcf:	8d 45 10             	lea    0x10(%ebp),%eax
  801fd2:	83 c0 04             	add    $0x4,%eax
  801fd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801fd8:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fdd:	85 c0                	test   %eax,%eax
  801fdf:	74 16                	je     801ff7 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801fe1:	a1 a8 63 b4 00       	mov    0xb463a8,%eax
  801fe6:	83 ec 08             	sub    $0x8,%esp
  801fe9:	50                   	push   %eax
  801fea:	68 80 57 80 00       	push   $0x805780
  801fef:	e8 a3 02 00 00       	call   802297 <cprintf>
  801ff4:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801ff7:	a1 04 60 80 00       	mov    0x806004,%eax
  801ffc:	83 ec 0c             	sub    $0xc,%esp
  801fff:	ff 75 0c             	pushl  0xc(%ebp)
  802002:	ff 75 08             	pushl  0x8(%ebp)
  802005:	50                   	push   %eax
  802006:	68 88 57 80 00       	push   $0x805788
  80200b:	6a 74                	push   $0x74
  80200d:	e8 b2 02 00 00       	call   8022c4 <cprintf_colored>
  802012:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802015:	8b 45 10             	mov    0x10(%ebp),%eax
  802018:	83 ec 08             	sub    $0x8,%esp
  80201b:	ff 75 f4             	pushl  -0xc(%ebp)
  80201e:	50                   	push   %eax
  80201f:	e8 04 02 00 00       	call   802228 <vcprintf>
  802024:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802027:	83 ec 08             	sub    $0x8,%esp
  80202a:	6a 00                	push   $0x0
  80202c:	68 b0 57 80 00       	push   $0x8057b0
  802031:	e8 f2 01 00 00       	call   802228 <vcprintf>
  802036:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802039:	e8 7d ff ff ff       	call   801fbb <exit>

	// should not return here
	while (1) ;
  80203e:	eb fe                	jmp    80203e <_panic+0x75>

00802040 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802040:	55                   	push   %ebp
  802041:	89 e5                	mov    %esp,%ebp
  802043:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802046:	a1 38 62 94 00       	mov    0x946238,%eax
  80204b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802051:	8b 45 0c             	mov    0xc(%ebp),%eax
  802054:	39 c2                	cmp    %eax,%edx
  802056:	74 14                	je     80206c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802058:	83 ec 04             	sub    $0x4,%esp
  80205b:	68 b4 57 80 00       	push   $0x8057b4
  802060:	6a 26                	push   $0x26
  802062:	68 00 58 80 00       	push   $0x805800
  802067:	e8 5d ff ff ff       	call   801fc9 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80206c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802073:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80207a:	e9 c5 00 00 00       	jmp    802144 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80207f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802082:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802089:	8b 45 08             	mov    0x8(%ebp),%eax
  80208c:	01 d0                	add    %edx,%eax
  80208e:	8b 00                	mov    (%eax),%eax
  802090:	85 c0                	test   %eax,%eax
  802092:	75 08                	jne    80209c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802094:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802097:	e9 a5 00 00 00       	jmp    802141 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80209c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020a3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020aa:	eb 69                	jmp    802115 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8020ac:	a1 38 62 94 00       	mov    0x946238,%eax
  8020b1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020b7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020ba:	89 d0                	mov    %edx,%eax
  8020bc:	01 c0                	add    %eax,%eax
  8020be:	01 d0                	add    %edx,%eax
  8020c0:	c1 e0 03             	shl    $0x3,%eax
  8020c3:	01 c8                	add    %ecx,%eax
  8020c5:	8a 40 04             	mov    0x4(%eax),%al
  8020c8:	84 c0                	test   %al,%al
  8020ca:	75 46                	jne    802112 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020cc:	a1 38 62 94 00       	mov    0x946238,%eax
  8020d1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020d7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020da:	89 d0                	mov    %edx,%eax
  8020dc:	01 c0                	add    %eax,%eax
  8020de:	01 d0                	add    %edx,%eax
  8020e0:	c1 e0 03             	shl    $0x3,%eax
  8020e3:	01 c8                	add    %ecx,%eax
  8020e5:	8b 00                	mov    (%eax),%eax
  8020e7:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8020ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ed:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020f2:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8020f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f7:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8020fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802101:	01 c8                	add    %ecx,%eax
  802103:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802105:	39 c2                	cmp    %eax,%edx
  802107:	75 09                	jne    802112 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802109:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802110:	eb 15                	jmp    802127 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802112:	ff 45 e8             	incl   -0x18(%ebp)
  802115:	a1 38 62 94 00       	mov    0x946238,%eax
  80211a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802120:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802123:	39 c2                	cmp    %eax,%edx
  802125:	77 85                	ja     8020ac <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802127:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80212b:	75 14                	jne    802141 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80212d:	83 ec 04             	sub    $0x4,%esp
  802130:	68 0c 58 80 00       	push   $0x80580c
  802135:	6a 3a                	push   $0x3a
  802137:	68 00 58 80 00       	push   $0x805800
  80213c:	e8 88 fe ff ff       	call   801fc9 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802141:	ff 45 f0             	incl   -0x10(%ebp)
  802144:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802147:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80214a:	0f 8c 2f ff ff ff    	jl     80207f <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802150:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802157:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80215e:	eb 26                	jmp    802186 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802160:	a1 38 62 94 00       	mov    0x946238,%eax
  802165:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80216b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80216e:	89 d0                	mov    %edx,%eax
  802170:	01 c0                	add    %eax,%eax
  802172:	01 d0                	add    %edx,%eax
  802174:	c1 e0 03             	shl    $0x3,%eax
  802177:	01 c8                	add    %ecx,%eax
  802179:	8a 40 04             	mov    0x4(%eax),%al
  80217c:	3c 01                	cmp    $0x1,%al
  80217e:	75 03                	jne    802183 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802180:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802183:	ff 45 e0             	incl   -0x20(%ebp)
  802186:	a1 38 62 94 00       	mov    0x946238,%eax
  80218b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802191:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802194:	39 c2                	cmp    %eax,%edx
  802196:	77 c8                	ja     802160 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802198:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80219b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80219e:	74 14                	je     8021b4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8021a0:	83 ec 04             	sub    $0x4,%esp
  8021a3:	68 60 58 80 00       	push   $0x805860
  8021a8:	6a 44                	push   $0x44
  8021aa:	68 00 58 80 00       	push   $0x805800
  8021af:	e8 15 fe ff ff       	call   801fc9 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021b4:	90                   	nop
  8021b5:	c9                   	leave  
  8021b6:	c3                   	ret    

008021b7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021b7:	55                   	push   %ebp
  8021b8:	89 e5                	mov    %esp,%ebp
  8021ba:	53                   	push   %ebx
  8021bb:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021c1:	8b 00                	mov    (%eax),%eax
  8021c3:	8d 48 01             	lea    0x1(%eax),%ecx
  8021c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021c9:	89 0a                	mov    %ecx,(%edx)
  8021cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8021ce:	88 d1                	mov    %dl,%cl
  8021d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021da:	8b 00                	mov    (%eax),%eax
  8021dc:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021e1:	75 30                	jne    802213 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021e3:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  8021e9:	a0 40 62 94 00       	mov    0x946240,%al
  8021ee:	0f b6 c0             	movzbl %al,%eax
  8021f1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021f4:	8b 09                	mov    (%ecx),%ecx
  8021f6:	89 cb                	mov    %ecx,%ebx
  8021f8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021fb:	83 c1 08             	add    $0x8,%ecx
  8021fe:	52                   	push   %edx
  8021ff:	50                   	push   %eax
  802200:	53                   	push   %ebx
  802201:	51                   	push   %ecx
  802202:	e8 79 17 00 00       	call   803980 <sys_cputs>
  802207:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80220a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80220d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802213:	8b 45 0c             	mov    0xc(%ebp),%eax
  802216:	8b 40 04             	mov    0x4(%eax),%eax
  802219:	8d 50 01             	lea    0x1(%eax),%edx
  80221c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80221f:	89 50 04             	mov    %edx,0x4(%eax)
}
  802222:	90                   	nop
  802223:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802226:	c9                   	leave  
  802227:	c3                   	ret    

00802228 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802228:	55                   	push   %ebp
  802229:	89 e5                	mov    %esp,%ebp
  80222b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802231:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802238:	00 00 00 
	b.cnt = 0;
  80223b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802242:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802245:	ff 75 0c             	pushl  0xc(%ebp)
  802248:	ff 75 08             	pushl  0x8(%ebp)
  80224b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802251:	50                   	push   %eax
  802252:	68 b7 21 80 00       	push   $0x8021b7
  802257:	e8 5a 02 00 00       	call   8024b6 <vprintfmt>
  80225c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80225f:	8b 15 ac 63 b4 00    	mov    0xb463ac,%edx
  802265:	a0 40 62 94 00       	mov    0x946240,%al
  80226a:	0f b6 c0             	movzbl %al,%eax
  80226d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802273:	52                   	push   %edx
  802274:	50                   	push   %eax
  802275:	51                   	push   %ecx
  802276:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80227c:	83 c0 08             	add    $0x8,%eax
  80227f:	50                   	push   %eax
  802280:	e8 fb 16 00 00       	call   803980 <sys_cputs>
  802285:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802288:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  80228f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802295:	c9                   	leave  
  802296:	c3                   	ret    

00802297 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802297:	55                   	push   %ebp
  802298:	89 e5                	mov    %esp,%ebp
  80229a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80229d:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8022a4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ad:	83 ec 08             	sub    $0x8,%esp
  8022b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8022b3:	50                   	push   %eax
  8022b4:	e8 6f ff ff ff       	call   802228 <vcprintf>
  8022b9:	83 c4 10             	add    $0x10,%esp
  8022bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022c2:	c9                   	leave  
  8022c3:	c3                   	ret    

008022c4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022c4:	55                   	push   %ebp
  8022c5:	89 e5                	mov    %esp,%ebp
  8022c7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022ca:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d4:	c1 e0 08             	shl    $0x8,%eax
  8022d7:	a3 ac 63 b4 00       	mov    %eax,0xb463ac
	va_start(ap, fmt);
  8022dc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022df:	83 c0 04             	add    $0x4,%eax
  8022e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022e8:	83 ec 08             	sub    $0x8,%esp
  8022eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8022ee:	50                   	push   %eax
  8022ef:	e8 34 ff ff ff       	call   802228 <vcprintf>
  8022f4:	83 c4 10             	add    $0x10,%esp
  8022f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8022fa:	c7 05 ac 63 b4 00 00 	movl   $0x700,0xb463ac
  802301:	07 00 00 

	return cnt;
  802304:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802307:	c9                   	leave  
  802308:	c3                   	ret    

00802309 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802309:	55                   	push   %ebp
  80230a:	89 e5                	mov    %esp,%ebp
  80230c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80230f:	e8 b0 16 00 00       	call   8039c4 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802314:	8d 45 0c             	lea    0xc(%ebp),%eax
  802317:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80231a:	8b 45 08             	mov    0x8(%ebp),%eax
  80231d:	83 ec 08             	sub    $0x8,%esp
  802320:	ff 75 f4             	pushl  -0xc(%ebp)
  802323:	50                   	push   %eax
  802324:	e8 ff fe ff ff       	call   802228 <vcprintf>
  802329:	83 c4 10             	add    $0x10,%esp
  80232c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80232f:	e8 aa 16 00 00       	call   8039de <sys_unlock_cons>
	return cnt;
  802334:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802337:	c9                   	leave  
  802338:	c3                   	ret    

00802339 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802339:	55                   	push   %ebp
  80233a:	89 e5                	mov    %esp,%ebp
  80233c:	53                   	push   %ebx
  80233d:	83 ec 14             	sub    $0x14,%esp
  802340:	8b 45 10             	mov    0x10(%ebp),%eax
  802343:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802346:	8b 45 14             	mov    0x14(%ebp),%eax
  802349:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80234c:	8b 45 18             	mov    0x18(%ebp),%eax
  80234f:	ba 00 00 00 00       	mov    $0x0,%edx
  802354:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802357:	77 55                	ja     8023ae <printnum+0x75>
  802359:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80235c:	72 05                	jb     802363 <printnum+0x2a>
  80235e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802361:	77 4b                	ja     8023ae <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802363:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802366:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802369:	8b 45 18             	mov    0x18(%ebp),%eax
  80236c:	ba 00 00 00 00       	mov    $0x0,%edx
  802371:	52                   	push   %edx
  802372:	50                   	push   %eax
  802373:	ff 75 f4             	pushl  -0xc(%ebp)
  802376:	ff 75 f0             	pushl  -0x10(%ebp)
  802379:	e8 f6 22 00 00       	call   804674 <__udivdi3>
  80237e:	83 c4 10             	add    $0x10,%esp
  802381:	83 ec 04             	sub    $0x4,%esp
  802384:	ff 75 20             	pushl  0x20(%ebp)
  802387:	53                   	push   %ebx
  802388:	ff 75 18             	pushl  0x18(%ebp)
  80238b:	52                   	push   %edx
  80238c:	50                   	push   %eax
  80238d:	ff 75 0c             	pushl  0xc(%ebp)
  802390:	ff 75 08             	pushl  0x8(%ebp)
  802393:	e8 a1 ff ff ff       	call   802339 <printnum>
  802398:	83 c4 20             	add    $0x20,%esp
  80239b:	eb 1a                	jmp    8023b7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80239d:	83 ec 08             	sub    $0x8,%esp
  8023a0:	ff 75 0c             	pushl  0xc(%ebp)
  8023a3:	ff 75 20             	pushl  0x20(%ebp)
  8023a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a9:	ff d0                	call   *%eax
  8023ab:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8023ae:	ff 4d 1c             	decl   0x1c(%ebp)
  8023b1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023b5:	7f e6                	jg     80239d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023b7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023ba:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023c5:	53                   	push   %ebx
  8023c6:	51                   	push   %ecx
  8023c7:	52                   	push   %edx
  8023c8:	50                   	push   %eax
  8023c9:	e8 b6 23 00 00       	call   804784 <__umoddi3>
  8023ce:	83 c4 10             	add    $0x10,%esp
  8023d1:	05 d4 5a 80 00       	add    $0x805ad4,%eax
  8023d6:	8a 00                	mov    (%eax),%al
  8023d8:	0f be c0             	movsbl %al,%eax
  8023db:	83 ec 08             	sub    $0x8,%esp
  8023de:	ff 75 0c             	pushl  0xc(%ebp)
  8023e1:	50                   	push   %eax
  8023e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e5:	ff d0                	call   *%eax
  8023e7:	83 c4 10             	add    $0x10,%esp
}
  8023ea:	90                   	nop
  8023eb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023ee:	c9                   	leave  
  8023ef:	c3                   	ret    

008023f0 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8023f0:	55                   	push   %ebp
  8023f1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023f3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023f7:	7e 1c                	jle    802415 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8023f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fc:	8b 00                	mov    (%eax),%eax
  8023fe:	8d 50 08             	lea    0x8(%eax),%edx
  802401:	8b 45 08             	mov    0x8(%ebp),%eax
  802404:	89 10                	mov    %edx,(%eax)
  802406:	8b 45 08             	mov    0x8(%ebp),%eax
  802409:	8b 00                	mov    (%eax),%eax
  80240b:	83 e8 08             	sub    $0x8,%eax
  80240e:	8b 50 04             	mov    0x4(%eax),%edx
  802411:	8b 00                	mov    (%eax),%eax
  802413:	eb 40                	jmp    802455 <getuint+0x65>
	else if (lflag)
  802415:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802419:	74 1e                	je     802439 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80241b:	8b 45 08             	mov    0x8(%ebp),%eax
  80241e:	8b 00                	mov    (%eax),%eax
  802420:	8d 50 04             	lea    0x4(%eax),%edx
  802423:	8b 45 08             	mov    0x8(%ebp),%eax
  802426:	89 10                	mov    %edx,(%eax)
  802428:	8b 45 08             	mov    0x8(%ebp),%eax
  80242b:	8b 00                	mov    (%eax),%eax
  80242d:	83 e8 04             	sub    $0x4,%eax
  802430:	8b 00                	mov    (%eax),%eax
  802432:	ba 00 00 00 00       	mov    $0x0,%edx
  802437:	eb 1c                	jmp    802455 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802439:	8b 45 08             	mov    0x8(%ebp),%eax
  80243c:	8b 00                	mov    (%eax),%eax
  80243e:	8d 50 04             	lea    0x4(%eax),%edx
  802441:	8b 45 08             	mov    0x8(%ebp),%eax
  802444:	89 10                	mov    %edx,(%eax)
  802446:	8b 45 08             	mov    0x8(%ebp),%eax
  802449:	8b 00                	mov    (%eax),%eax
  80244b:	83 e8 04             	sub    $0x4,%eax
  80244e:	8b 00                	mov    (%eax),%eax
  802450:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802455:	5d                   	pop    %ebp
  802456:	c3                   	ret    

00802457 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802457:	55                   	push   %ebp
  802458:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80245a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80245e:	7e 1c                	jle    80247c <getint+0x25>
		return va_arg(*ap, long long);
  802460:	8b 45 08             	mov    0x8(%ebp),%eax
  802463:	8b 00                	mov    (%eax),%eax
  802465:	8d 50 08             	lea    0x8(%eax),%edx
  802468:	8b 45 08             	mov    0x8(%ebp),%eax
  80246b:	89 10                	mov    %edx,(%eax)
  80246d:	8b 45 08             	mov    0x8(%ebp),%eax
  802470:	8b 00                	mov    (%eax),%eax
  802472:	83 e8 08             	sub    $0x8,%eax
  802475:	8b 50 04             	mov    0x4(%eax),%edx
  802478:	8b 00                	mov    (%eax),%eax
  80247a:	eb 38                	jmp    8024b4 <getint+0x5d>
	else if (lflag)
  80247c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802480:	74 1a                	je     80249c <getint+0x45>
		return va_arg(*ap, long);
  802482:	8b 45 08             	mov    0x8(%ebp),%eax
  802485:	8b 00                	mov    (%eax),%eax
  802487:	8d 50 04             	lea    0x4(%eax),%edx
  80248a:	8b 45 08             	mov    0x8(%ebp),%eax
  80248d:	89 10                	mov    %edx,(%eax)
  80248f:	8b 45 08             	mov    0x8(%ebp),%eax
  802492:	8b 00                	mov    (%eax),%eax
  802494:	83 e8 04             	sub    $0x4,%eax
  802497:	8b 00                	mov    (%eax),%eax
  802499:	99                   	cltd   
  80249a:	eb 18                	jmp    8024b4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80249c:	8b 45 08             	mov    0x8(%ebp),%eax
  80249f:	8b 00                	mov    (%eax),%eax
  8024a1:	8d 50 04             	lea    0x4(%eax),%edx
  8024a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a7:	89 10                	mov    %edx,(%eax)
  8024a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ac:	8b 00                	mov    (%eax),%eax
  8024ae:	83 e8 04             	sub    $0x4,%eax
  8024b1:	8b 00                	mov    (%eax),%eax
  8024b3:	99                   	cltd   
}
  8024b4:	5d                   	pop    %ebp
  8024b5:	c3                   	ret    

008024b6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024b6:	55                   	push   %ebp
  8024b7:	89 e5                	mov    %esp,%ebp
  8024b9:	56                   	push   %esi
  8024ba:	53                   	push   %ebx
  8024bb:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024be:	eb 17                	jmp    8024d7 <vprintfmt+0x21>
			if (ch == '\0')
  8024c0:	85 db                	test   %ebx,%ebx
  8024c2:	0f 84 c1 03 00 00    	je     802889 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024c8:	83 ec 08             	sub    $0x8,%esp
  8024cb:	ff 75 0c             	pushl  0xc(%ebp)
  8024ce:	53                   	push   %ebx
  8024cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d2:	ff d0                	call   *%eax
  8024d4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8024da:	8d 50 01             	lea    0x1(%eax),%edx
  8024dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8024e0:	8a 00                	mov    (%eax),%al
  8024e2:	0f b6 d8             	movzbl %al,%ebx
  8024e5:	83 fb 25             	cmp    $0x25,%ebx
  8024e8:	75 d6                	jne    8024c0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8024ea:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8024ee:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8024f5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8024fc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802503:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80250a:	8b 45 10             	mov    0x10(%ebp),%eax
  80250d:	8d 50 01             	lea    0x1(%eax),%edx
  802510:	89 55 10             	mov    %edx,0x10(%ebp)
  802513:	8a 00                	mov    (%eax),%al
  802515:	0f b6 d8             	movzbl %al,%ebx
  802518:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80251b:	83 f8 5b             	cmp    $0x5b,%eax
  80251e:	0f 87 3d 03 00 00    	ja     802861 <vprintfmt+0x3ab>
  802524:	8b 04 85 f8 5a 80 00 	mov    0x805af8(,%eax,4),%eax
  80252b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80252d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802531:	eb d7                	jmp    80250a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802533:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802537:	eb d1                	jmp    80250a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802539:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802540:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802543:	89 d0                	mov    %edx,%eax
  802545:	c1 e0 02             	shl    $0x2,%eax
  802548:	01 d0                	add    %edx,%eax
  80254a:	01 c0                	add    %eax,%eax
  80254c:	01 d8                	add    %ebx,%eax
  80254e:	83 e8 30             	sub    $0x30,%eax
  802551:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802554:	8b 45 10             	mov    0x10(%ebp),%eax
  802557:	8a 00                	mov    (%eax),%al
  802559:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80255c:	83 fb 2f             	cmp    $0x2f,%ebx
  80255f:	7e 3e                	jle    80259f <vprintfmt+0xe9>
  802561:	83 fb 39             	cmp    $0x39,%ebx
  802564:	7f 39                	jg     80259f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802566:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802569:	eb d5                	jmp    802540 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80256b:	8b 45 14             	mov    0x14(%ebp),%eax
  80256e:	83 c0 04             	add    $0x4,%eax
  802571:	89 45 14             	mov    %eax,0x14(%ebp)
  802574:	8b 45 14             	mov    0x14(%ebp),%eax
  802577:	83 e8 04             	sub    $0x4,%eax
  80257a:	8b 00                	mov    (%eax),%eax
  80257c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80257f:	eb 1f                	jmp    8025a0 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802581:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802585:	79 83                	jns    80250a <vprintfmt+0x54>
				width = 0;
  802587:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80258e:	e9 77 ff ff ff       	jmp    80250a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802593:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80259a:	e9 6b ff ff ff       	jmp    80250a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80259f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8025a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025a4:	0f 89 60 ff ff ff    	jns    80250a <vprintfmt+0x54>
				width = precision, precision = -1;
  8025aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8025b0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025b7:	e9 4e ff ff ff       	jmp    80250a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025bc:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025bf:	e9 46 ff ff ff       	jmp    80250a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8025c7:	83 c0 04             	add    $0x4,%eax
  8025ca:	89 45 14             	mov    %eax,0x14(%ebp)
  8025cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d0:	83 e8 04             	sub    $0x4,%eax
  8025d3:	8b 00                	mov    (%eax),%eax
  8025d5:	83 ec 08             	sub    $0x8,%esp
  8025d8:	ff 75 0c             	pushl  0xc(%ebp)
  8025db:	50                   	push   %eax
  8025dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025df:	ff d0                	call   *%eax
  8025e1:	83 c4 10             	add    $0x10,%esp
			break;
  8025e4:	e9 9b 02 00 00       	jmp    802884 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8025e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ec:	83 c0 04             	add    $0x4,%eax
  8025ef:	89 45 14             	mov    %eax,0x14(%ebp)
  8025f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8025f5:	83 e8 04             	sub    $0x4,%eax
  8025f8:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8025fa:	85 db                	test   %ebx,%ebx
  8025fc:	79 02                	jns    802600 <vprintfmt+0x14a>
				err = -err;
  8025fe:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802600:	83 fb 64             	cmp    $0x64,%ebx
  802603:	7f 0b                	jg     802610 <vprintfmt+0x15a>
  802605:	8b 34 9d 40 59 80 00 	mov    0x805940(,%ebx,4),%esi
  80260c:	85 f6                	test   %esi,%esi
  80260e:	75 19                	jne    802629 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802610:	53                   	push   %ebx
  802611:	68 e5 5a 80 00       	push   $0x805ae5
  802616:	ff 75 0c             	pushl  0xc(%ebp)
  802619:	ff 75 08             	pushl  0x8(%ebp)
  80261c:	e8 70 02 00 00       	call   802891 <printfmt>
  802621:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802624:	e9 5b 02 00 00       	jmp    802884 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802629:	56                   	push   %esi
  80262a:	68 ee 5a 80 00       	push   $0x805aee
  80262f:	ff 75 0c             	pushl  0xc(%ebp)
  802632:	ff 75 08             	pushl  0x8(%ebp)
  802635:	e8 57 02 00 00       	call   802891 <printfmt>
  80263a:	83 c4 10             	add    $0x10,%esp
			break;
  80263d:	e9 42 02 00 00       	jmp    802884 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802642:	8b 45 14             	mov    0x14(%ebp),%eax
  802645:	83 c0 04             	add    $0x4,%eax
  802648:	89 45 14             	mov    %eax,0x14(%ebp)
  80264b:	8b 45 14             	mov    0x14(%ebp),%eax
  80264e:	83 e8 04             	sub    $0x4,%eax
  802651:	8b 30                	mov    (%eax),%esi
  802653:	85 f6                	test   %esi,%esi
  802655:	75 05                	jne    80265c <vprintfmt+0x1a6>
				p = "(null)";
  802657:	be f1 5a 80 00       	mov    $0x805af1,%esi
			if (width > 0 && padc != '-')
  80265c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802660:	7e 6d                	jle    8026cf <vprintfmt+0x219>
  802662:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802666:	74 67                	je     8026cf <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802668:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80266b:	83 ec 08             	sub    $0x8,%esp
  80266e:	50                   	push   %eax
  80266f:	56                   	push   %esi
  802670:	e8 1e 03 00 00       	call   802993 <strnlen>
  802675:	83 c4 10             	add    $0x10,%esp
  802678:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80267b:	eb 16                	jmp    802693 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80267d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802681:	83 ec 08             	sub    $0x8,%esp
  802684:	ff 75 0c             	pushl  0xc(%ebp)
  802687:	50                   	push   %eax
  802688:	8b 45 08             	mov    0x8(%ebp),%eax
  80268b:	ff d0                	call   *%eax
  80268d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802690:	ff 4d e4             	decl   -0x1c(%ebp)
  802693:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802697:	7f e4                	jg     80267d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802699:	eb 34                	jmp    8026cf <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80269b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80269f:	74 1c                	je     8026bd <vprintfmt+0x207>
  8026a1:	83 fb 1f             	cmp    $0x1f,%ebx
  8026a4:	7e 05                	jle    8026ab <vprintfmt+0x1f5>
  8026a6:	83 fb 7e             	cmp    $0x7e,%ebx
  8026a9:	7e 12                	jle    8026bd <vprintfmt+0x207>
					putch('?', putdat);
  8026ab:	83 ec 08             	sub    $0x8,%esp
  8026ae:	ff 75 0c             	pushl  0xc(%ebp)
  8026b1:	6a 3f                	push   $0x3f
  8026b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b6:	ff d0                	call   *%eax
  8026b8:	83 c4 10             	add    $0x10,%esp
  8026bb:	eb 0f                	jmp    8026cc <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026bd:	83 ec 08             	sub    $0x8,%esp
  8026c0:	ff 75 0c             	pushl  0xc(%ebp)
  8026c3:	53                   	push   %ebx
  8026c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c7:	ff d0                	call   *%eax
  8026c9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026cc:	ff 4d e4             	decl   -0x1c(%ebp)
  8026cf:	89 f0                	mov    %esi,%eax
  8026d1:	8d 70 01             	lea    0x1(%eax),%esi
  8026d4:	8a 00                	mov    (%eax),%al
  8026d6:	0f be d8             	movsbl %al,%ebx
  8026d9:	85 db                	test   %ebx,%ebx
  8026db:	74 24                	je     802701 <vprintfmt+0x24b>
  8026dd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026e1:	78 b8                	js     80269b <vprintfmt+0x1e5>
  8026e3:	ff 4d e0             	decl   -0x20(%ebp)
  8026e6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026ea:	79 af                	jns    80269b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026ec:	eb 13                	jmp    802701 <vprintfmt+0x24b>
				putch(' ', putdat);
  8026ee:	83 ec 08             	sub    $0x8,%esp
  8026f1:	ff 75 0c             	pushl  0xc(%ebp)
  8026f4:	6a 20                	push   $0x20
  8026f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f9:	ff d0                	call   *%eax
  8026fb:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026fe:	ff 4d e4             	decl   -0x1c(%ebp)
  802701:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802705:	7f e7                	jg     8026ee <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802707:	e9 78 01 00 00       	jmp    802884 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80270c:	83 ec 08             	sub    $0x8,%esp
  80270f:	ff 75 e8             	pushl  -0x18(%ebp)
  802712:	8d 45 14             	lea    0x14(%ebp),%eax
  802715:	50                   	push   %eax
  802716:	e8 3c fd ff ff       	call   802457 <getint>
  80271b:	83 c4 10             	add    $0x10,%esp
  80271e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802721:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802724:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802727:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80272a:	85 d2                	test   %edx,%edx
  80272c:	79 23                	jns    802751 <vprintfmt+0x29b>
				putch('-', putdat);
  80272e:	83 ec 08             	sub    $0x8,%esp
  802731:	ff 75 0c             	pushl  0xc(%ebp)
  802734:	6a 2d                	push   $0x2d
  802736:	8b 45 08             	mov    0x8(%ebp),%eax
  802739:	ff d0                	call   *%eax
  80273b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80273e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802741:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802744:	f7 d8                	neg    %eax
  802746:	83 d2 00             	adc    $0x0,%edx
  802749:	f7 da                	neg    %edx
  80274b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80274e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802751:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802758:	e9 bc 00 00 00       	jmp    802819 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80275d:	83 ec 08             	sub    $0x8,%esp
  802760:	ff 75 e8             	pushl  -0x18(%ebp)
  802763:	8d 45 14             	lea    0x14(%ebp),%eax
  802766:	50                   	push   %eax
  802767:	e8 84 fc ff ff       	call   8023f0 <getuint>
  80276c:	83 c4 10             	add    $0x10,%esp
  80276f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802772:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802775:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80277c:	e9 98 00 00 00       	jmp    802819 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802781:	83 ec 08             	sub    $0x8,%esp
  802784:	ff 75 0c             	pushl  0xc(%ebp)
  802787:	6a 58                	push   $0x58
  802789:	8b 45 08             	mov    0x8(%ebp),%eax
  80278c:	ff d0                	call   *%eax
  80278e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802791:	83 ec 08             	sub    $0x8,%esp
  802794:	ff 75 0c             	pushl  0xc(%ebp)
  802797:	6a 58                	push   $0x58
  802799:	8b 45 08             	mov    0x8(%ebp),%eax
  80279c:	ff d0                	call   *%eax
  80279e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027a1:	83 ec 08             	sub    $0x8,%esp
  8027a4:	ff 75 0c             	pushl  0xc(%ebp)
  8027a7:	6a 58                	push   $0x58
  8027a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ac:	ff d0                	call   *%eax
  8027ae:	83 c4 10             	add    $0x10,%esp
			break;
  8027b1:	e9 ce 00 00 00       	jmp    802884 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027b6:	83 ec 08             	sub    $0x8,%esp
  8027b9:	ff 75 0c             	pushl  0xc(%ebp)
  8027bc:	6a 30                	push   $0x30
  8027be:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c1:	ff d0                	call   *%eax
  8027c3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027c6:	83 ec 08             	sub    $0x8,%esp
  8027c9:	ff 75 0c             	pushl  0xc(%ebp)
  8027cc:	6a 78                	push   $0x78
  8027ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d1:	ff d0                	call   *%eax
  8027d3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8027d9:	83 c0 04             	add    $0x4,%eax
  8027dc:	89 45 14             	mov    %eax,0x14(%ebp)
  8027df:	8b 45 14             	mov    0x14(%ebp),%eax
  8027e2:	83 e8 04             	sub    $0x4,%eax
  8027e5:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8027e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027ea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8027f1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8027f8:	eb 1f                	jmp    802819 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8027fa:	83 ec 08             	sub    $0x8,%esp
  8027fd:	ff 75 e8             	pushl  -0x18(%ebp)
  802800:	8d 45 14             	lea    0x14(%ebp),%eax
  802803:	50                   	push   %eax
  802804:	e8 e7 fb ff ff       	call   8023f0 <getuint>
  802809:	83 c4 10             	add    $0x10,%esp
  80280c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80280f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802812:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802819:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80281d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802820:	83 ec 04             	sub    $0x4,%esp
  802823:	52                   	push   %edx
  802824:	ff 75 e4             	pushl  -0x1c(%ebp)
  802827:	50                   	push   %eax
  802828:	ff 75 f4             	pushl  -0xc(%ebp)
  80282b:	ff 75 f0             	pushl  -0x10(%ebp)
  80282e:	ff 75 0c             	pushl  0xc(%ebp)
  802831:	ff 75 08             	pushl  0x8(%ebp)
  802834:	e8 00 fb ff ff       	call   802339 <printnum>
  802839:	83 c4 20             	add    $0x20,%esp
			break;
  80283c:	eb 46                	jmp    802884 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80283e:	83 ec 08             	sub    $0x8,%esp
  802841:	ff 75 0c             	pushl  0xc(%ebp)
  802844:	53                   	push   %ebx
  802845:	8b 45 08             	mov    0x8(%ebp),%eax
  802848:	ff d0                	call   *%eax
  80284a:	83 c4 10             	add    $0x10,%esp
			break;
  80284d:	eb 35                	jmp    802884 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80284f:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802856:	eb 2c                	jmp    802884 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802858:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80285f:	eb 23                	jmp    802884 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802861:	83 ec 08             	sub    $0x8,%esp
  802864:	ff 75 0c             	pushl  0xc(%ebp)
  802867:	6a 25                	push   $0x25
  802869:	8b 45 08             	mov    0x8(%ebp),%eax
  80286c:	ff d0                	call   *%eax
  80286e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802871:	ff 4d 10             	decl   0x10(%ebp)
  802874:	eb 03                	jmp    802879 <vprintfmt+0x3c3>
  802876:	ff 4d 10             	decl   0x10(%ebp)
  802879:	8b 45 10             	mov    0x10(%ebp),%eax
  80287c:	48                   	dec    %eax
  80287d:	8a 00                	mov    (%eax),%al
  80287f:	3c 25                	cmp    $0x25,%al
  802881:	75 f3                	jne    802876 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802883:	90                   	nop
		}
	}
  802884:	e9 35 fc ff ff       	jmp    8024be <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802889:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80288a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80288d:	5b                   	pop    %ebx
  80288e:	5e                   	pop    %esi
  80288f:	5d                   	pop    %ebp
  802890:	c3                   	ret    

00802891 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802891:	55                   	push   %ebp
  802892:	89 e5                	mov    %esp,%ebp
  802894:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802897:	8d 45 10             	lea    0x10(%ebp),%eax
  80289a:	83 c0 04             	add    $0x4,%eax
  80289d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8028a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8028a3:	ff 75 f4             	pushl  -0xc(%ebp)
  8028a6:	50                   	push   %eax
  8028a7:	ff 75 0c             	pushl  0xc(%ebp)
  8028aa:	ff 75 08             	pushl  0x8(%ebp)
  8028ad:	e8 04 fc ff ff       	call   8024b6 <vprintfmt>
  8028b2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028b5:	90                   	nop
  8028b6:	c9                   	leave  
  8028b7:	c3                   	ret    

008028b8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028b8:	55                   	push   %ebp
  8028b9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028be:	8b 40 08             	mov    0x8(%eax),%eax
  8028c1:	8d 50 01             	lea    0x1(%eax),%edx
  8028c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028cd:	8b 10                	mov    (%eax),%edx
  8028cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d2:	8b 40 04             	mov    0x4(%eax),%eax
  8028d5:	39 c2                	cmp    %eax,%edx
  8028d7:	73 12                	jae    8028eb <sprintputch+0x33>
		*b->buf++ = ch;
  8028d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028dc:	8b 00                	mov    (%eax),%eax
  8028de:	8d 48 01             	lea    0x1(%eax),%ecx
  8028e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028e4:	89 0a                	mov    %ecx,(%edx)
  8028e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8028e9:	88 10                	mov    %dl,(%eax)
}
  8028eb:	90                   	nop
  8028ec:	5d                   	pop    %ebp
  8028ed:	c3                   	ret    

008028ee <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8028ee:	55                   	push   %ebp
  8028ef:	89 e5                	mov    %esp,%ebp
  8028f1:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8028f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8028fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028fd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802900:	8b 45 08             	mov    0x8(%ebp),%eax
  802903:	01 d0                	add    %edx,%eax
  802905:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802908:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80290f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802913:	74 06                	je     80291b <vsnprintf+0x2d>
  802915:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802919:	7f 07                	jg     802922 <vsnprintf+0x34>
		return -E_INVAL;
  80291b:	b8 03 00 00 00       	mov    $0x3,%eax
  802920:	eb 20                	jmp    802942 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802922:	ff 75 14             	pushl  0x14(%ebp)
  802925:	ff 75 10             	pushl  0x10(%ebp)
  802928:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80292b:	50                   	push   %eax
  80292c:	68 b8 28 80 00       	push   $0x8028b8
  802931:	e8 80 fb ff ff       	call   8024b6 <vprintfmt>
  802936:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802939:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80293c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80293f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802942:	c9                   	leave  
  802943:	c3                   	ret    

00802944 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802944:	55                   	push   %ebp
  802945:	89 e5                	mov    %esp,%ebp
  802947:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80294a:	8d 45 10             	lea    0x10(%ebp),%eax
  80294d:	83 c0 04             	add    $0x4,%eax
  802950:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802953:	8b 45 10             	mov    0x10(%ebp),%eax
  802956:	ff 75 f4             	pushl  -0xc(%ebp)
  802959:	50                   	push   %eax
  80295a:	ff 75 0c             	pushl  0xc(%ebp)
  80295d:	ff 75 08             	pushl  0x8(%ebp)
  802960:	e8 89 ff ff ff       	call   8028ee <vsnprintf>
  802965:	83 c4 10             	add    $0x10,%esp
  802968:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80296b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80296e:	c9                   	leave  
  80296f:	c3                   	ret    

00802970 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802970:	55                   	push   %ebp
  802971:	89 e5                	mov    %esp,%ebp
  802973:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802976:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80297d:	eb 06                	jmp    802985 <strlen+0x15>
		n++;
  80297f:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802982:	ff 45 08             	incl   0x8(%ebp)
  802985:	8b 45 08             	mov    0x8(%ebp),%eax
  802988:	8a 00                	mov    (%eax),%al
  80298a:	84 c0                	test   %al,%al
  80298c:	75 f1                	jne    80297f <strlen+0xf>
		n++;
	return n;
  80298e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802991:	c9                   	leave  
  802992:	c3                   	ret    

00802993 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802993:	55                   	push   %ebp
  802994:	89 e5                	mov    %esp,%ebp
  802996:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802999:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029a0:	eb 09                	jmp    8029ab <strnlen+0x18>
		n++;
  8029a2:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029a5:	ff 45 08             	incl   0x8(%ebp)
  8029a8:	ff 4d 0c             	decl   0xc(%ebp)
  8029ab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029af:	74 09                	je     8029ba <strnlen+0x27>
  8029b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b4:	8a 00                	mov    (%eax),%al
  8029b6:	84 c0                	test   %al,%al
  8029b8:	75 e8                	jne    8029a2 <strnlen+0xf>
		n++;
	return n;
  8029ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029bd:	c9                   	leave  
  8029be:	c3                   	ret    

008029bf <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029bf:	55                   	push   %ebp
  8029c0:	89 e5                	mov    %esp,%ebp
  8029c2:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029cb:	90                   	nop
  8029cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029cf:	8d 50 01             	lea    0x1(%eax),%edx
  8029d2:	89 55 08             	mov    %edx,0x8(%ebp)
  8029d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029d8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029db:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029de:	8a 12                	mov    (%edx),%dl
  8029e0:	88 10                	mov    %dl,(%eax)
  8029e2:	8a 00                	mov    (%eax),%al
  8029e4:	84 c0                	test   %al,%al
  8029e6:	75 e4                	jne    8029cc <strcpy+0xd>
		/* do nothing */;
	return ret;
  8029e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029eb:	c9                   	leave  
  8029ec:	c3                   	ret    

008029ed <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8029ed:	55                   	push   %ebp
  8029ee:	89 e5                	mov    %esp,%ebp
  8029f0:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8029f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8029f9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802a00:	eb 1f                	jmp    802a21 <strncpy+0x34>
		*dst++ = *src;
  802a02:	8b 45 08             	mov    0x8(%ebp),%eax
  802a05:	8d 50 01             	lea    0x1(%eax),%edx
  802a08:	89 55 08             	mov    %edx,0x8(%ebp)
  802a0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a0e:	8a 12                	mov    (%edx),%dl
  802a10:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802a12:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a15:	8a 00                	mov    (%eax),%al
  802a17:	84 c0                	test   %al,%al
  802a19:	74 03                	je     802a1e <strncpy+0x31>
			src++;
  802a1b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a1e:	ff 45 fc             	incl   -0x4(%ebp)
  802a21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a24:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a27:	72 d9                	jb     802a02 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a29:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a2c:	c9                   	leave  
  802a2d:	c3                   	ret    

00802a2e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a2e:	55                   	push   %ebp
  802a2f:	89 e5                	mov    %esp,%ebp
  802a31:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a34:	8b 45 08             	mov    0x8(%ebp),%eax
  802a37:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a3e:	74 30                	je     802a70 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a40:	eb 16                	jmp    802a58 <strlcpy+0x2a>
			*dst++ = *src++;
  802a42:	8b 45 08             	mov    0x8(%ebp),%eax
  802a45:	8d 50 01             	lea    0x1(%eax),%edx
  802a48:	89 55 08             	mov    %edx,0x8(%ebp)
  802a4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a4e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a51:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a54:	8a 12                	mov    (%edx),%dl
  802a56:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a58:	ff 4d 10             	decl   0x10(%ebp)
  802a5b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a5f:	74 09                	je     802a6a <strlcpy+0x3c>
  802a61:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a64:	8a 00                	mov    (%eax),%al
  802a66:	84 c0                	test   %al,%al
  802a68:	75 d8                	jne    802a42 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6d:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a70:	8b 55 08             	mov    0x8(%ebp),%edx
  802a73:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a76:	29 c2                	sub    %eax,%edx
  802a78:	89 d0                	mov    %edx,%eax
}
  802a7a:	c9                   	leave  
  802a7b:	c3                   	ret    

00802a7c <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a7c:	55                   	push   %ebp
  802a7d:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a7f:	eb 06                	jmp    802a87 <strcmp+0xb>
		p++, q++;
  802a81:	ff 45 08             	incl   0x8(%ebp)
  802a84:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802a87:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8a:	8a 00                	mov    (%eax),%al
  802a8c:	84 c0                	test   %al,%al
  802a8e:	74 0e                	je     802a9e <strcmp+0x22>
  802a90:	8b 45 08             	mov    0x8(%ebp),%eax
  802a93:	8a 10                	mov    (%eax),%dl
  802a95:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a98:	8a 00                	mov    (%eax),%al
  802a9a:	38 c2                	cmp    %al,%dl
  802a9c:	74 e3                	je     802a81 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa1:	8a 00                	mov    (%eax),%al
  802aa3:	0f b6 d0             	movzbl %al,%edx
  802aa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa9:	8a 00                	mov    (%eax),%al
  802aab:	0f b6 c0             	movzbl %al,%eax
  802aae:	29 c2                	sub    %eax,%edx
  802ab0:	89 d0                	mov    %edx,%eax
}
  802ab2:	5d                   	pop    %ebp
  802ab3:	c3                   	ret    

00802ab4 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802ab4:	55                   	push   %ebp
  802ab5:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802ab7:	eb 09                	jmp    802ac2 <strncmp+0xe>
		n--, p++, q++;
  802ab9:	ff 4d 10             	decl   0x10(%ebp)
  802abc:	ff 45 08             	incl   0x8(%ebp)
  802abf:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802ac2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ac6:	74 17                	je     802adf <strncmp+0x2b>
  802ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  802acb:	8a 00                	mov    (%eax),%al
  802acd:	84 c0                	test   %al,%al
  802acf:	74 0e                	je     802adf <strncmp+0x2b>
  802ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad4:	8a 10                	mov    (%eax),%dl
  802ad6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad9:	8a 00                	mov    (%eax),%al
  802adb:	38 c2                	cmp    %al,%dl
  802add:	74 da                	je     802ab9 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802adf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ae3:	75 07                	jne    802aec <strncmp+0x38>
		return 0;
  802ae5:	b8 00 00 00 00       	mov    $0x0,%eax
  802aea:	eb 14                	jmp    802b00 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802aec:	8b 45 08             	mov    0x8(%ebp),%eax
  802aef:	8a 00                	mov    (%eax),%al
  802af1:	0f b6 d0             	movzbl %al,%edx
  802af4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af7:	8a 00                	mov    (%eax),%al
  802af9:	0f b6 c0             	movzbl %al,%eax
  802afc:	29 c2                	sub    %eax,%edx
  802afe:	89 d0                	mov    %edx,%eax
}
  802b00:	5d                   	pop    %ebp
  802b01:	c3                   	ret    

00802b02 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802b02:	55                   	push   %ebp
  802b03:	89 e5                	mov    %esp,%ebp
  802b05:	83 ec 04             	sub    $0x4,%esp
  802b08:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b0b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b0e:	eb 12                	jmp    802b22 <strchr+0x20>
		if (*s == c)
  802b10:	8b 45 08             	mov    0x8(%ebp),%eax
  802b13:	8a 00                	mov    (%eax),%al
  802b15:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b18:	75 05                	jne    802b1f <strchr+0x1d>
			return (char *) s;
  802b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1d:	eb 11                	jmp    802b30 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b1f:	ff 45 08             	incl   0x8(%ebp)
  802b22:	8b 45 08             	mov    0x8(%ebp),%eax
  802b25:	8a 00                	mov    (%eax),%al
  802b27:	84 c0                	test   %al,%al
  802b29:	75 e5                	jne    802b10 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b2b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b30:	c9                   	leave  
  802b31:	c3                   	ret    

00802b32 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b32:	55                   	push   %ebp
  802b33:	89 e5                	mov    %esp,%ebp
  802b35:	83 ec 04             	sub    $0x4,%esp
  802b38:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b3b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b3e:	eb 0d                	jmp    802b4d <strfind+0x1b>
		if (*s == c)
  802b40:	8b 45 08             	mov    0x8(%ebp),%eax
  802b43:	8a 00                	mov    (%eax),%al
  802b45:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b48:	74 0e                	je     802b58 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b4a:	ff 45 08             	incl   0x8(%ebp)
  802b4d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b50:	8a 00                	mov    (%eax),%al
  802b52:	84 c0                	test   %al,%al
  802b54:	75 ea                	jne    802b40 <strfind+0xe>
  802b56:	eb 01                	jmp    802b59 <strfind+0x27>
		if (*s == c)
			break;
  802b58:	90                   	nop
	return (char *) s;
  802b59:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b5c:	c9                   	leave  
  802b5d:	c3                   	ret    

00802b5e <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b5e:	55                   	push   %ebp
  802b5f:	89 e5                	mov    %esp,%ebp
  802b61:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b64:	8b 45 08             	mov    0x8(%ebp),%eax
  802b67:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b6a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b6e:	76 63                	jbe    802bd3 <memset+0x75>
		uint64 data_block = c;
  802b70:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b73:	99                   	cltd   
  802b74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b77:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b80:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802b84:	c1 e0 08             	shl    $0x8,%eax
  802b87:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b8a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802b8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b90:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b93:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802b97:	c1 e0 10             	shl    $0x10,%eax
  802b9a:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b9d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802ba0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ba6:	89 c2                	mov    %eax,%edx
  802ba8:	b8 00 00 00 00       	mov    $0x0,%eax
  802bad:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bb0:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802bb3:	eb 18                	jmp    802bcd <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802bb5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bb8:	8d 41 08             	lea    0x8(%ecx),%eax
  802bbb:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bc4:	89 01                	mov    %eax,(%ecx)
  802bc6:	89 51 04             	mov    %edx,0x4(%ecx)
  802bc9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bcd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bd1:	77 e2                	ja     802bb5 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bd3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bd7:	74 23                	je     802bfc <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802bd9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bdc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802bdf:	eb 0e                	jmp    802bef <memset+0x91>
			*p8++ = (uint8)c;
  802be1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802be4:	8d 50 01             	lea    0x1(%eax),%edx
  802be7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bea:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bed:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802bef:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bf5:	89 55 10             	mov    %edx,0x10(%ebp)
  802bf8:	85 c0                	test   %eax,%eax
  802bfa:	75 e5                	jne    802be1 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802bfc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bff:	c9                   	leave  
  802c00:	c3                   	ret    

00802c01 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802c01:	55                   	push   %ebp
  802c02:	89 e5                	mov    %esp,%ebp
  802c04:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802c07:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c0a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c10:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c13:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c17:	76 24                	jbe    802c3d <memcpy+0x3c>
		while(n >= 8){
  802c19:	eb 1c                	jmp    802c37 <memcpy+0x36>
			*d64 = *s64;
  802c1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c1e:	8b 50 04             	mov    0x4(%eax),%edx
  802c21:	8b 00                	mov    (%eax),%eax
  802c23:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c26:	89 01                	mov    %eax,(%ecx)
  802c28:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c2b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c2f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c33:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c37:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c3b:	77 de                	ja     802c1b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c3d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c41:	74 31                	je     802c74 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c43:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c46:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c49:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c4f:	eb 16                	jmp    802c67 <memcpy+0x66>
			*d8++ = *s8++;
  802c51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c54:	8d 50 01             	lea    0x1(%eax),%edx
  802c57:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c5a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c5d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c60:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c63:	8a 12                	mov    (%edx),%dl
  802c65:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c67:	8b 45 10             	mov    0x10(%ebp),%eax
  802c6a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c6d:	89 55 10             	mov    %edx,0x10(%ebp)
  802c70:	85 c0                	test   %eax,%eax
  802c72:	75 dd                	jne    802c51 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c74:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c77:	c9                   	leave  
  802c78:	c3                   	ret    

00802c79 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c79:	55                   	push   %ebp
  802c7a:	89 e5                	mov    %esp,%ebp
  802c7c:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802c85:	8b 45 08             	mov    0x8(%ebp),%eax
  802c88:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802c8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c8e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c91:	73 50                	jae    802ce3 <memmove+0x6a>
  802c93:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c96:	8b 45 10             	mov    0x10(%ebp),%eax
  802c99:	01 d0                	add    %edx,%eax
  802c9b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c9e:	76 43                	jbe    802ce3 <memmove+0x6a>
		s += n;
  802ca0:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca3:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802ca6:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca9:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802cac:	eb 10                	jmp    802cbe <memmove+0x45>
			*--d = *--s;
  802cae:	ff 4d f8             	decl   -0x8(%ebp)
  802cb1:	ff 4d fc             	decl   -0x4(%ebp)
  802cb4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cb7:	8a 10                	mov    (%eax),%dl
  802cb9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cbc:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cbe:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cc4:	89 55 10             	mov    %edx,0x10(%ebp)
  802cc7:	85 c0                	test   %eax,%eax
  802cc9:	75 e3                	jne    802cae <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802ccb:	eb 23                	jmp    802cf0 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802ccd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cd0:	8d 50 01             	lea    0x1(%eax),%edx
  802cd3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cd6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802cd9:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cdc:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802cdf:	8a 12                	mov    (%edx),%dl
  802ce1:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802ce3:	8b 45 10             	mov    0x10(%ebp),%eax
  802ce6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ce9:	89 55 10             	mov    %edx,0x10(%ebp)
  802cec:	85 c0                	test   %eax,%eax
  802cee:	75 dd                	jne    802ccd <memmove+0x54>
			*d++ = *s++;

	return dst;
  802cf0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cf3:	c9                   	leave  
  802cf4:	c3                   	ret    

00802cf5 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802cf5:	55                   	push   %ebp
  802cf6:	89 e5                	mov    %esp,%ebp
  802cf8:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802d01:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d04:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802d07:	eb 2a                	jmp    802d33 <memcmp+0x3e>
		if (*s1 != *s2)
  802d09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d0c:	8a 10                	mov    (%eax),%dl
  802d0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d11:	8a 00                	mov    (%eax),%al
  802d13:	38 c2                	cmp    %al,%dl
  802d15:	74 16                	je     802d2d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d17:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d1a:	8a 00                	mov    (%eax),%al
  802d1c:	0f b6 d0             	movzbl %al,%edx
  802d1f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d22:	8a 00                	mov    (%eax),%al
  802d24:	0f b6 c0             	movzbl %al,%eax
  802d27:	29 c2                	sub    %eax,%edx
  802d29:	89 d0                	mov    %edx,%eax
  802d2b:	eb 18                	jmp    802d45 <memcmp+0x50>
		s1++, s2++;
  802d2d:	ff 45 fc             	incl   -0x4(%ebp)
  802d30:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d33:	8b 45 10             	mov    0x10(%ebp),%eax
  802d36:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d39:	89 55 10             	mov    %edx,0x10(%ebp)
  802d3c:	85 c0                	test   %eax,%eax
  802d3e:	75 c9                	jne    802d09 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d40:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d45:	c9                   	leave  
  802d46:	c3                   	ret    

00802d47 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d47:	55                   	push   %ebp
  802d48:	89 e5                	mov    %esp,%ebp
  802d4a:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d4d:	8b 55 08             	mov    0x8(%ebp),%edx
  802d50:	8b 45 10             	mov    0x10(%ebp),%eax
  802d53:	01 d0                	add    %edx,%eax
  802d55:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d58:	eb 15                	jmp    802d6f <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5d:	8a 00                	mov    (%eax),%al
  802d5f:	0f b6 d0             	movzbl %al,%edx
  802d62:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d65:	0f b6 c0             	movzbl %al,%eax
  802d68:	39 c2                	cmp    %eax,%edx
  802d6a:	74 0d                	je     802d79 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d6c:	ff 45 08             	incl   0x8(%ebp)
  802d6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d72:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d75:	72 e3                	jb     802d5a <memfind+0x13>
  802d77:	eb 01                	jmp    802d7a <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d79:	90                   	nop
	return (void *) s;
  802d7a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d7d:	c9                   	leave  
  802d7e:	c3                   	ret    

00802d7f <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d7f:	55                   	push   %ebp
  802d80:	89 e5                	mov    %esp,%ebp
  802d82:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802d85:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802d8c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d93:	eb 03                	jmp    802d98 <strtol+0x19>
		s++;
  802d95:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d98:	8b 45 08             	mov    0x8(%ebp),%eax
  802d9b:	8a 00                	mov    (%eax),%al
  802d9d:	3c 20                	cmp    $0x20,%al
  802d9f:	74 f4                	je     802d95 <strtol+0x16>
  802da1:	8b 45 08             	mov    0x8(%ebp),%eax
  802da4:	8a 00                	mov    (%eax),%al
  802da6:	3c 09                	cmp    $0x9,%al
  802da8:	74 eb                	je     802d95 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802daa:	8b 45 08             	mov    0x8(%ebp),%eax
  802dad:	8a 00                	mov    (%eax),%al
  802daf:	3c 2b                	cmp    $0x2b,%al
  802db1:	75 05                	jne    802db8 <strtol+0x39>
		s++;
  802db3:	ff 45 08             	incl   0x8(%ebp)
  802db6:	eb 13                	jmp    802dcb <strtol+0x4c>
	else if (*s == '-')
  802db8:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbb:	8a 00                	mov    (%eax),%al
  802dbd:	3c 2d                	cmp    $0x2d,%al
  802dbf:	75 0a                	jne    802dcb <strtol+0x4c>
		s++, neg = 1;
  802dc1:	ff 45 08             	incl   0x8(%ebp)
  802dc4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802dcb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dcf:	74 06                	je     802dd7 <strtol+0x58>
  802dd1:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802dd5:	75 20                	jne    802df7 <strtol+0x78>
  802dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802dda:	8a 00                	mov    (%eax),%al
  802ddc:	3c 30                	cmp    $0x30,%al
  802dde:	75 17                	jne    802df7 <strtol+0x78>
  802de0:	8b 45 08             	mov    0x8(%ebp),%eax
  802de3:	40                   	inc    %eax
  802de4:	8a 00                	mov    (%eax),%al
  802de6:	3c 78                	cmp    $0x78,%al
  802de8:	75 0d                	jne    802df7 <strtol+0x78>
		s += 2, base = 16;
  802dea:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802dee:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802df5:	eb 28                	jmp    802e1f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802df7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dfb:	75 15                	jne    802e12 <strtol+0x93>
  802dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  802e00:	8a 00                	mov    (%eax),%al
  802e02:	3c 30                	cmp    $0x30,%al
  802e04:	75 0c                	jne    802e12 <strtol+0x93>
		s++, base = 8;
  802e06:	ff 45 08             	incl   0x8(%ebp)
  802e09:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802e10:	eb 0d                	jmp    802e1f <strtol+0xa0>
	else if (base == 0)
  802e12:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e16:	75 07                	jne    802e1f <strtol+0xa0>
		base = 10;
  802e18:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802e22:	8a 00                	mov    (%eax),%al
  802e24:	3c 2f                	cmp    $0x2f,%al
  802e26:	7e 19                	jle    802e41 <strtol+0xc2>
  802e28:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2b:	8a 00                	mov    (%eax),%al
  802e2d:	3c 39                	cmp    $0x39,%al
  802e2f:	7f 10                	jg     802e41 <strtol+0xc2>
			dig = *s - '0';
  802e31:	8b 45 08             	mov    0x8(%ebp),%eax
  802e34:	8a 00                	mov    (%eax),%al
  802e36:	0f be c0             	movsbl %al,%eax
  802e39:	83 e8 30             	sub    $0x30,%eax
  802e3c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e3f:	eb 42                	jmp    802e83 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e41:	8b 45 08             	mov    0x8(%ebp),%eax
  802e44:	8a 00                	mov    (%eax),%al
  802e46:	3c 60                	cmp    $0x60,%al
  802e48:	7e 19                	jle    802e63 <strtol+0xe4>
  802e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e4d:	8a 00                	mov    (%eax),%al
  802e4f:	3c 7a                	cmp    $0x7a,%al
  802e51:	7f 10                	jg     802e63 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e53:	8b 45 08             	mov    0x8(%ebp),%eax
  802e56:	8a 00                	mov    (%eax),%al
  802e58:	0f be c0             	movsbl %al,%eax
  802e5b:	83 e8 57             	sub    $0x57,%eax
  802e5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e61:	eb 20                	jmp    802e83 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e63:	8b 45 08             	mov    0x8(%ebp),%eax
  802e66:	8a 00                	mov    (%eax),%al
  802e68:	3c 40                	cmp    $0x40,%al
  802e6a:	7e 39                	jle    802ea5 <strtol+0x126>
  802e6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6f:	8a 00                	mov    (%eax),%al
  802e71:	3c 5a                	cmp    $0x5a,%al
  802e73:	7f 30                	jg     802ea5 <strtol+0x126>
			dig = *s - 'A' + 10;
  802e75:	8b 45 08             	mov    0x8(%ebp),%eax
  802e78:	8a 00                	mov    (%eax),%al
  802e7a:	0f be c0             	movsbl %al,%eax
  802e7d:	83 e8 37             	sub    $0x37,%eax
  802e80:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e86:	3b 45 10             	cmp    0x10(%ebp),%eax
  802e89:	7d 19                	jge    802ea4 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802e8b:	ff 45 08             	incl   0x8(%ebp)
  802e8e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e91:	0f af 45 10          	imul   0x10(%ebp),%eax
  802e95:	89 c2                	mov    %eax,%edx
  802e97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e9a:	01 d0                	add    %edx,%eax
  802e9c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802e9f:	e9 7b ff ff ff       	jmp    802e1f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802ea4:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802ea5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802ea9:	74 08                	je     802eb3 <strtol+0x134>
		*endptr = (char *) s;
  802eab:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eae:	8b 55 08             	mov    0x8(%ebp),%edx
  802eb1:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802eb3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802eb7:	74 07                	je     802ec0 <strtol+0x141>
  802eb9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ebc:	f7 d8                	neg    %eax
  802ebe:	eb 03                	jmp    802ec3 <strtol+0x144>
  802ec0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ec3:	c9                   	leave  
  802ec4:	c3                   	ret    

00802ec5 <ltostr>:

void
ltostr(long value, char *str)
{
  802ec5:	55                   	push   %ebp
  802ec6:	89 e5                	mov    %esp,%ebp
  802ec8:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ecb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802ed2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ed9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802edd:	79 13                	jns    802ef2 <ltostr+0x2d>
	{
		neg = 1;
  802edf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802ee6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ee9:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802eec:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802eef:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef5:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802efa:	99                   	cltd   
  802efb:	f7 f9                	idiv   %ecx
  802efd:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802f00:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f03:	8d 50 01             	lea    0x1(%eax),%edx
  802f06:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f09:	89 c2                	mov    %eax,%edx
  802f0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f0e:	01 d0                	add    %edx,%eax
  802f10:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f13:	83 c2 30             	add    $0x30,%edx
  802f16:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f18:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f1b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f20:	f7 e9                	imul   %ecx
  802f22:	c1 fa 02             	sar    $0x2,%edx
  802f25:	89 c8                	mov    %ecx,%eax
  802f27:	c1 f8 1f             	sar    $0x1f,%eax
  802f2a:	29 c2                	sub    %eax,%edx
  802f2c:	89 d0                	mov    %edx,%eax
  802f2e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f31:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f35:	75 bb                	jne    802ef2 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f37:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f3e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f41:	48                   	dec    %eax
  802f42:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f45:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f49:	74 3d                	je     802f88 <ltostr+0xc3>
		start = 1 ;
  802f4b:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f52:	eb 34                	jmp    802f88 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f54:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f57:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f5a:	01 d0                	add    %edx,%eax
  802f5c:	8a 00                	mov    (%eax),%al
  802f5e:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f61:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f64:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f67:	01 c2                	add    %eax,%edx
  802f69:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f6f:	01 c8                	add    %ecx,%eax
  802f71:	8a 00                	mov    (%eax),%al
  802f73:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f75:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f78:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f7b:	01 c2                	add    %eax,%edx
  802f7d:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f80:	88 02                	mov    %al,(%edx)
		start++ ;
  802f82:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802f85:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802f88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f8b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f8e:	7c c4                	jl     802f54 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802f90:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802f93:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f96:	01 d0                	add    %edx,%eax
  802f98:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802f9b:	90                   	nop
  802f9c:	c9                   	leave  
  802f9d:	c3                   	ret    

00802f9e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802f9e:	55                   	push   %ebp
  802f9f:	89 e5                	mov    %esp,%ebp
  802fa1:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802fa4:	ff 75 08             	pushl  0x8(%ebp)
  802fa7:	e8 c4 f9 ff ff       	call   802970 <strlen>
  802fac:	83 c4 04             	add    $0x4,%esp
  802faf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802fb2:	ff 75 0c             	pushl  0xc(%ebp)
  802fb5:	e8 b6 f9 ff ff       	call   802970 <strlen>
  802fba:	83 c4 04             	add    $0x4,%esp
  802fbd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fc0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fc7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fce:	eb 17                	jmp    802fe7 <strcconcat+0x49>
		final[s] = str1[s] ;
  802fd0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fd3:	8b 45 10             	mov    0x10(%ebp),%eax
  802fd6:	01 c2                	add    %eax,%edx
  802fd8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  802fde:	01 c8                	add    %ecx,%eax
  802fe0:	8a 00                	mov    (%eax),%al
  802fe2:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802fe4:	ff 45 fc             	incl   -0x4(%ebp)
  802fe7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fea:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802fed:	7c e1                	jl     802fd0 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802fef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802ff6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802ffd:	eb 1f                	jmp    80301e <strcconcat+0x80>
		final[s++] = str2[i] ;
  802fff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803002:	8d 50 01             	lea    0x1(%eax),%edx
  803005:	89 55 fc             	mov    %edx,-0x4(%ebp)
  803008:	89 c2                	mov    %eax,%edx
  80300a:	8b 45 10             	mov    0x10(%ebp),%eax
  80300d:	01 c2                	add    %eax,%edx
  80300f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  803012:	8b 45 0c             	mov    0xc(%ebp),%eax
  803015:	01 c8                	add    %ecx,%eax
  803017:	8a 00                	mov    (%eax),%al
  803019:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80301b:	ff 45 f8             	incl   -0x8(%ebp)
  80301e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803021:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803024:	7c d9                	jl     802fff <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803026:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803029:	8b 45 10             	mov    0x10(%ebp),%eax
  80302c:	01 d0                	add    %edx,%eax
  80302e:	c6 00 00             	movb   $0x0,(%eax)
}
  803031:	90                   	nop
  803032:	c9                   	leave  
  803033:	c3                   	ret    

00803034 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803034:	55                   	push   %ebp
  803035:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803037:	8b 45 14             	mov    0x14(%ebp),%eax
  80303a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803040:	8b 45 14             	mov    0x14(%ebp),%eax
  803043:	8b 00                	mov    (%eax),%eax
  803045:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80304c:	8b 45 10             	mov    0x10(%ebp),%eax
  80304f:	01 d0                	add    %edx,%eax
  803051:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803057:	eb 0c                	jmp    803065 <strsplit+0x31>
			*string++ = 0;
  803059:	8b 45 08             	mov    0x8(%ebp),%eax
  80305c:	8d 50 01             	lea    0x1(%eax),%edx
  80305f:	89 55 08             	mov    %edx,0x8(%ebp)
  803062:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803065:	8b 45 08             	mov    0x8(%ebp),%eax
  803068:	8a 00                	mov    (%eax),%al
  80306a:	84 c0                	test   %al,%al
  80306c:	74 18                	je     803086 <strsplit+0x52>
  80306e:	8b 45 08             	mov    0x8(%ebp),%eax
  803071:	8a 00                	mov    (%eax),%al
  803073:	0f be c0             	movsbl %al,%eax
  803076:	50                   	push   %eax
  803077:	ff 75 0c             	pushl  0xc(%ebp)
  80307a:	e8 83 fa ff ff       	call   802b02 <strchr>
  80307f:	83 c4 08             	add    $0x8,%esp
  803082:	85 c0                	test   %eax,%eax
  803084:	75 d3                	jne    803059 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  803086:	8b 45 08             	mov    0x8(%ebp),%eax
  803089:	8a 00                	mov    (%eax),%al
  80308b:	84 c0                	test   %al,%al
  80308d:	74 5a                	je     8030e9 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80308f:	8b 45 14             	mov    0x14(%ebp),%eax
  803092:	8b 00                	mov    (%eax),%eax
  803094:	83 f8 0f             	cmp    $0xf,%eax
  803097:	75 07                	jne    8030a0 <strsplit+0x6c>
		{
			return 0;
  803099:	b8 00 00 00 00       	mov    $0x0,%eax
  80309e:	eb 66                	jmp    803106 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8030a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8030a3:	8b 00                	mov    (%eax),%eax
  8030a5:	8d 48 01             	lea    0x1(%eax),%ecx
  8030a8:	8b 55 14             	mov    0x14(%ebp),%edx
  8030ab:	89 0a                	mov    %ecx,(%edx)
  8030ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8030b7:	01 c2                	add    %eax,%edx
  8030b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bc:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030be:	eb 03                	jmp    8030c3 <strsplit+0x8f>
			string++;
  8030c0:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c6:	8a 00                	mov    (%eax),%al
  8030c8:	84 c0                	test   %al,%al
  8030ca:	74 8b                	je     803057 <strsplit+0x23>
  8030cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8030cf:	8a 00                	mov    (%eax),%al
  8030d1:	0f be c0             	movsbl %al,%eax
  8030d4:	50                   	push   %eax
  8030d5:	ff 75 0c             	pushl  0xc(%ebp)
  8030d8:	e8 25 fa ff ff       	call   802b02 <strchr>
  8030dd:	83 c4 08             	add    $0x8,%esp
  8030e0:	85 c0                	test   %eax,%eax
  8030e2:	74 dc                	je     8030c0 <strsplit+0x8c>
			string++;
	}
  8030e4:	e9 6e ff ff ff       	jmp    803057 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8030e9:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8030ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8030ed:	8b 00                	mov    (%eax),%eax
  8030ef:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8030f9:	01 d0                	add    %edx,%eax
  8030fb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803101:	b8 01 00 00 00       	mov    $0x1,%eax
}
  803106:	c9                   	leave  
  803107:	c3                   	ret    

00803108 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803108:	55                   	push   %ebp
  803109:	89 e5                	mov    %esp,%ebp
  80310b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80310e:	8b 45 08             	mov    0x8(%ebp),%eax
  803111:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803114:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80311b:	eb 4a                	jmp    803167 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80311d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803120:	8b 45 08             	mov    0x8(%ebp),%eax
  803123:	01 c2                	add    %eax,%edx
  803125:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803128:	8b 45 0c             	mov    0xc(%ebp),%eax
  80312b:	01 c8                	add    %ecx,%eax
  80312d:	8a 00                	mov    (%eax),%al
  80312f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803131:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803134:	8b 45 0c             	mov    0xc(%ebp),%eax
  803137:	01 d0                	add    %edx,%eax
  803139:	8a 00                	mov    (%eax),%al
  80313b:	3c 40                	cmp    $0x40,%al
  80313d:	7e 25                	jle    803164 <str2lower+0x5c>
  80313f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803142:	8b 45 0c             	mov    0xc(%ebp),%eax
  803145:	01 d0                	add    %edx,%eax
  803147:	8a 00                	mov    (%eax),%al
  803149:	3c 5a                	cmp    $0x5a,%al
  80314b:	7f 17                	jg     803164 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80314d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803150:	8b 45 08             	mov    0x8(%ebp),%eax
  803153:	01 d0                	add    %edx,%eax
  803155:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803158:	8b 55 08             	mov    0x8(%ebp),%edx
  80315b:	01 ca                	add    %ecx,%edx
  80315d:	8a 12                	mov    (%edx),%dl
  80315f:	83 c2 20             	add    $0x20,%edx
  803162:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803164:	ff 45 fc             	incl   -0x4(%ebp)
  803167:	ff 75 0c             	pushl  0xc(%ebp)
  80316a:	e8 01 f8 ff ff       	call   802970 <strlen>
  80316f:	83 c4 04             	add    $0x4,%esp
  803172:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803175:	7f a6                	jg     80311d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803177:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80317a:	c9                   	leave  
  80317b:	c3                   	ret    

0080317c <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80317c:	55                   	push   %ebp
  80317d:	89 e5                	mov    %esp,%ebp
  80317f:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  803182:	a1 10 60 80 00       	mov    0x806010,%eax
  803187:	85 c0                	test   %eax,%eax
  803189:	74 2d                	je     8031b8 <uheap_init+0x3c>
	{
		buddy_init();
  80318b:	e8 38 0d 00 00       	call   803ec8 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803190:	e8 e2 0b 00 00       	call   803d77 <sys_get_uheap_strategy>
  803195:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
		uheapPageAllocStart = USER_HEAP_START;
  80319a:	c7 05 a0 63 b4 00 00 	movl   $0x80000000,0xb463a0
  8031a1:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8031a4:	c7 05 d8 62 b4 00 00 	movl   $0x80000000,0xb462d8
  8031ab:	00 00 80 
		__firstTimeFlag = 0;
  8031ae:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  8031b5:	00 00 00 
	}
}
  8031b8:	90                   	nop
  8031b9:	c9                   	leave  
  8031ba:	c3                   	ret    

008031bb <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8031bb:	55                   	push   %ebp
  8031bc:	89 e5                	mov    %esp,%ebp
  8031be:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8031c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8031c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8031ca:	05 00 00 00 80       	add    $0x80000000,%eax
  8031cf:	c1 e8 0c             	shr    $0xc,%eax
  8031d2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8031d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031d8:	c9                   	leave  
  8031d9:	c3                   	ret    

008031da <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8031da:	55                   	push   %ebp
  8031db:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8031dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8031e0:	05 00 00 08 00       	add    $0x80000,%eax
  8031e5:	c1 e0 0c             	shl    $0xc,%eax
}
  8031e8:	5d                   	pop    %ebp
  8031e9:	c3                   	ret    

008031ea <uremgap>:

void uremgap(uint32 curgap)
{
  8031ea:	55                   	push   %ebp
  8031eb:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8031ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8031f0:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8031f7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8031fc:	74 1d                	je     80321b <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  8031fe:	8b 45 08             	mov    0x8(%ebp),%eax
  803201:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803208:	8b 55 08             	mov    0x8(%ebp),%edx
  80320b:	8b 14 95 a0 62 a4 00 	mov    0xa462a0(,%edx,4),%edx
  803212:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
  803219:	eb 0f                	jmp    80322a <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80321b:	8b 45 08             	mov    0x8(%ebp),%eax
  80321e:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803225:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  80322a:	8b 45 08             	mov    0x8(%ebp),%eax
  80322d:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803234:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803239:	74 1d                	je     803258 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80323b:	8b 45 08             	mov    0x8(%ebp),%eax
  80323e:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  803245:	8b 55 08             	mov    0x8(%ebp),%edx
  803248:	8b 14 95 80 62 9c 00 	mov    0x9c6280(,%edx,4),%edx
  80324f:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
  803256:	eb 0f                	jmp    803267 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  803258:	8b 45 08             	mov    0x8(%ebp),%eax
  80325b:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803262:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  803267:	8b 45 08             	mov    0x8(%ebp),%eax
  80326a:	c7 04 85 80 62 9c 00 	movl   $0xa0000000,0x9c6280(,%eax,4)
  803271:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  803275:	8b 45 08             	mov    0x8(%ebp),%eax
  803278:	c7 04 85 a0 62 a4 00 	movl   $0xa0000000,0xa462a0(,%eax,4)
  80327f:	00 00 00 a0 
}
  803283:	90                   	nop
  803284:	5d                   	pop    %ebp
  803285:	c3                   	ret    

00803286 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  803286:	55                   	push   %ebp
  803287:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  803289:	8b 45 0c             	mov    0xc(%ebp),%eax
  80328c:	8b 55 08             	mov    0x8(%ebp),%edx
  80328f:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)

    if (idxafter == UMAXXING)
  803296:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80329d:	75 1a                	jne    8032b9 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80329f:	8b 15 08 60 80 00    	mov    0x806008,%edx
  8032a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032a8:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        UFirstGap = curgap;
  8032af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032b2:	a3 08 60 80 00       	mov    %eax,0x806008
  8032b7:	eb 21                	jmp    8032da <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8032b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8032bc:	8b 14 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%edx
  8032c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032c6:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
        unext[idxafter] = curgap;
  8032cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8032d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032d3:	89 14 85 80 62 9c 00 	mov    %edx,0x9c6280(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8032da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032dd:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032e4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8032e9:	74 16                	je     803301 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8032eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032ee:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  8032f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032f8:	89 14 85 a0 62 a4 00 	mov    %edx,0xa462a0(,%eax,4)
    else
        ULastGap = curgap;
}
  8032ff:	eb 08                	jmp    803309 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803301:	8b 45 0c             	mov    0xc(%ebp),%eax
  803304:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  803309:	90                   	nop
  80330a:	5d                   	pop    %ebp
  80330b:	c3                   	ret    

0080330c <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80330c:	55                   	push   %ebp
  80330d:	89 e5                	mov    %esp,%ebp
  80330f:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803312:	83 ec 0c             	sub    $0xc,%esp
  803315:	68 00 10 00 00       	push   $0x1000
  80331a:	e8 6a 00 00 00       	call   803389 <malloc>
  80331f:	83 c4 10             	add    $0x10,%esp
  803322:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803325:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803329:	75 07                	jne    803332 <create_buddy_space+0x26>
  80332b:	b8 00 00 00 00       	mov    $0x0,%eax
  803330:	eb 22                	jmp    803354 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803332:	83 ec 0c             	sub    $0xc,%esp
  803335:	ff 75 f4             	pushl  -0xc(%ebp)
  803338:	e8 7e fe ff ff       	call   8031bb <ugetindex>
  80333d:	83 c4 10             	add    $0x10,%esp
  803340:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803343:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803346:	c7 04 85 c0 62 ac 00 	movl   $0x1,0xac62c0(,%eax,4)
  80334d:	01 00 00 00 
	return va;
  803351:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803354:	c9                   	leave  
  803355:	c3                   	ret    

00803356 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803356:	55                   	push   %ebp
  803357:	89 e5                	mov    %esp,%ebp
  803359:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80335c:	ff 75 08             	pushl  0x8(%ebp)
  80335f:	e8 57 fe ff ff       	call   8031bb <ugetindex>
  803364:	83 c4 04             	add    $0x4,%esp
  803367:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80336a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80336d:	c7 04 85 c0 62 ac 00 	movl   $0x0,0xac62c0(,%eax,4)
  803374:	00 00 00 00 
	free(va);
  803378:	83 ec 0c             	sub    $0xc,%esp
  80337b:	ff 75 08             	pushl  0x8(%ebp)
  80337e:	e8 4c 02 00 00       	call   8035cf <free>
  803383:	83 c4 10             	add    $0x10,%esp
}
  803386:	90                   	nop
  803387:	c9                   	leave  
  803388:	c3                   	ret    

00803389 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803389:	55                   	push   %ebp
  80338a:	89 e5                	mov    %esp,%ebp
  80338c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80338f:	e8 e8 fd ff ff       	call   80317c <uheap_init>
	if (size == 0) return NULL ;
  803394:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803398:	75 0a                	jne    8033a4 <malloc+0x1b>
  80339a:	b8 00 00 00 00       	mov    $0x0,%eax
  80339f:	e9 29 02 00 00       	jmp    8035cd <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8033a4:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8033ab:	77 13                	ja     8033c0 <malloc+0x37>
  8033ad:	83 ec 0c             	sub    $0xc,%esp
  8033b0:	ff 75 08             	pushl  0x8(%ebp)
  8033b3:	e8 ca 0b 00 00       	call   803f82 <alloc_block>
  8033b8:	83 c4 10             	add    $0x10,%esp
  8033bb:	e9 0d 02 00 00       	jmp    8035cd <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8033c0:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8033c7:	76 0a                	jbe    8033d3 <malloc+0x4a>
  8033c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8033ce:	e9 fa 01 00 00       	jmp    8035cd <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8033d3:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8033da:	8b 55 08             	mov    0x8(%ebp),%edx
  8033dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033e0:	01 d0                	add    %edx,%eax
  8033e2:	48                   	dec    %eax
  8033e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8033e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033e9:	ba 00 00 00 00       	mov    $0x0,%edx
  8033ee:	f7 75 ec             	divl   -0x14(%ebp)
  8033f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f4:	29 d0                	sub    %edx,%eax
  8033f6:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8033f9:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803400:	a1 08 60 80 00       	mov    0x806008,%eax
  803405:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803408:	eb 4b                	jmp    803455 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80340a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80340d:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803414:	3b 45 08             	cmp    0x8(%ebp),%eax
  803417:	75 08                	jne    803421 <malloc+0x98>
			mx = cur;
  803419:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80341c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80341f:	eb 3d                	jmp    80345e <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803421:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803428:	74 18                	je     803442 <malloc+0xb9>
  80342a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80342d:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  803434:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803437:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80343e:	39 c2                	cmp    %eax,%edx
  803440:	73 06                	jae    803448 <malloc+0xbf>
  803442:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803445:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803448:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80344b:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803452:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803455:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80345c:	75 ac                	jne    80340a <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80345e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803465:	0f 84 a3 00 00 00    	je     80350e <malloc+0x185>
  80346b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80346e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803475:	3b 45 08             	cmp    0x8(%ebp),%eax
  803478:	0f 86 90 00 00 00    	jbe    80350e <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80347e:	83 ec 0c             	sub    $0xc,%esp
  803481:	ff 75 f0             	pushl  -0x10(%ebp)
  803484:	e8 51 fd ff ff       	call   8031da <ugetaddr>
  803489:	83 c4 10             	add    $0x10,%esp
  80348c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  80348f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803492:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803499:	2b 45 08             	sub    0x8(%ebp),%eax
  80349c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80349f:	8b 45 08             	mov    0x8(%ebp),%eax
  8034a2:	c1 e8 0c             	shr    $0xc,%eax
  8034a5:	89 c2                	mov    %eax,%edx
  8034a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034aa:	01 d0                	add    %edx,%eax
  8034ac:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8034af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b2:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8034b9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8034bc:	83 ec 0c             	sub    $0xc,%esp
  8034bf:	ff 75 f0             	pushl  -0x10(%ebp)
  8034c2:	e8 23 fd ff ff       	call   8031ea <uremgap>
  8034c7:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8034ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034cd:	8b 55 08             	mov    0x8(%ebp),%edx
  8034d0:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		usz[newadd] = newsz;
  8034d7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8034da:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8034dd:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uaddgap(prv, newadd);
  8034e4:	83 ec 08             	sub    $0x8,%esp
  8034e7:	ff 75 dc             	pushl  -0x24(%ebp)
  8034ea:	ff 75 d8             	pushl  -0x28(%ebp)
  8034ed:	e8 94 fd ff ff       	call   803286 <uaddgap>
  8034f2:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8034f5:	83 ec 08             	sub    $0x8,%esp
  8034f8:	ff 75 08             	pushl  0x8(%ebp)
  8034fb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8034fe:	e8 a9 09 00 00       	call   803eac <sys_allocate_user_mem>
  803503:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803506:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803509:	e9 bf 00 00 00       	jmp    8035cd <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80350e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803515:	74 51                	je     803568 <malloc+0x1df>
  803517:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80351a:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803521:	3b 45 08             	cmp    0x8(%ebp),%eax
  803524:	75 42                	jne    803568 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803526:	83 ec 0c             	sub    $0xc,%esp
  803529:	ff 75 f0             	pushl  -0x10(%ebp)
  80352c:	e8 a9 fc ff ff       	call   8031da <ugetaddr>
  803531:	83 c4 10             	add    $0x10,%esp
  803534:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  803537:	83 ec 0c             	sub    $0xc,%esp
  80353a:	ff 75 f0             	pushl  -0x10(%ebp)
  80353d:	e8 a8 fc ff ff       	call   8031ea <uremgap>
  803542:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803545:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803548:	8b 55 08             	mov    0x8(%ebp),%edx
  80354b:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803552:	83 ec 08             	sub    $0x8,%esp
  803555:	ff 75 08             	pushl  0x8(%ebp)
  803558:	ff 75 d4             	pushl  -0x2c(%ebp)
  80355b:	e8 4c 09 00 00       	call   803eac <sys_allocate_user_mem>
  803560:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803563:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803566:	eb 65                	jmp    8035cd <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  803568:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  80356d:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  803572:	29 c2                	sub    %eax,%edx
  803574:	89 d0                	mov    %edx,%eax
  803576:	3b 45 08             	cmp    0x8(%ebp),%eax
  803579:	73 07                	jae    803582 <malloc+0x1f9>
  80357b:	b8 00 00 00 00       	mov    $0x0,%eax
  803580:	eb 4b                	jmp    8035cd <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  803582:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  803587:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80358a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80358d:	83 ec 0c             	sub    $0xc,%esp
  803590:	50                   	push   %eax
  803591:	e8 25 fc ff ff       	call   8031bb <ugetindex>
  803596:	83 c4 10             	add    $0x10,%esp
  803599:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80359c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80359f:	8b 55 08             	mov    0x8(%ebp),%edx
  8035a2:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
		uheapPageAllocBreak += size;
  8035a9:	8b 15 d8 62 b4 00    	mov    0xb462d8,%edx
  8035af:	8b 45 08             	mov    0x8(%ebp),%eax
  8035b2:	01 d0                	add    %edx,%eax
  8035b4:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		sys_allocate_user_mem(ret, size);
  8035b9:	83 ec 08             	sub    $0x8,%esp
  8035bc:	ff 75 08             	pushl  0x8(%ebp)
  8035bf:	ff 75 d0             	pushl  -0x30(%ebp)
  8035c2:	e8 e5 08 00 00       	call   803eac <sys_allocate_user_mem>
  8035c7:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8035ca:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8035cd:	c9                   	leave  
  8035ce:	c3                   	ret    

008035cf <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8035cf:	55                   	push   %ebp
  8035d0:	89 e5                	mov    %esp,%ebp
  8035d2:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8035d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8035d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8035db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035de:	85 c0                	test   %eax,%eax
  8035e0:	0f 89 fd 01 00 00    	jns    8037e3 <free+0x214>
  8035e6:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8035eb:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8035ee:	0f 83 ef 01 00 00    	jae    8037e3 <free+0x214>
  8035f4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8035f8:	0f 84 e5 01 00 00    	je     8037e3 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8035fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803601:	50                   	push   %eax
  803602:	e8 b4 fb ff ff       	call   8031bb <ugetindex>
  803607:	83 c4 04             	add    $0x4,%esp
  80360a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80360d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803610:	8b 04 85 c0 62 ac 00 	mov    0xac62c0(,%eax,4),%eax
  803617:	85 c0                	test   %eax,%eax
  803619:	74 13                	je     80362e <free+0x5f>
		free_block(virtual_address);
  80361b:	83 ec 0c             	sub    $0xc,%esp
  80361e:	ff 75 08             	pushl  0x8(%ebp)
  803621:	e8 12 0e 00 00       	call   804438 <free_block>
  803626:	83 c4 10             	add    $0x10,%esp
		return;
  803629:	e9 b9 01 00 00       	jmp    8037e7 <free+0x218>
	}
	uint32 size = usz[index];
  80362e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803631:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803638:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80363b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80363e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803641:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803648:	a1 08 60 80 00       	mov    0x806008,%eax
  80364d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803650:	eb 1b                	jmp    80366d <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803652:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803655:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803658:	73 1e                	jae    803678 <free+0xa9>
  80365a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80365d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  803660:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803663:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  80366a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80366d:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  803674:	75 dc                	jne    803652 <free+0x83>
  803676:	eb 01                	jmp    803679 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  803678:	90                   	nop
	}
	uaddgap(insertidx, cur);
  803679:	83 ec 08             	sub    $0x8,%esp
  80367c:	ff 75 e0             	pushl  -0x20(%ebp)
  80367f:	ff 75 f0             	pushl  -0x10(%ebp)
  803682:	e8 ff fb ff ff       	call   803286 <uaddgap>
  803687:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80368a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80368d:	8b 04 85 80 62 9c 00 	mov    0x9c6280(,%eax,4),%eax
  803694:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  803697:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80369a:	8b 04 85 a0 62 a4 00 	mov    0xa462a0(,%eax,4),%eax
  8036a1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8036a4:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8036ab:	74 55                	je     803702 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8036ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036b0:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036b7:	c1 e8 0c             	shr    $0xc,%eax
  8036ba:	89 c2                	mov    %eax,%edx
  8036bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036bf:	01 d0                	add    %edx,%eax
  8036c1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8036c4:	75 3c                	jne    803702 <free+0x133>
			usz[cur] += usz[nxt];
  8036c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036c9:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  8036d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036d3:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  8036da:	01 c2                	add    %eax,%edx
  8036dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036df:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[nxt] = 0;
  8036e6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036e9:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8036f0:	00 00 00 00 
			uremgap(nxt);
  8036f4:	83 ec 0c             	sub    $0xc,%esp
  8036f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8036fa:	e8 eb fa ff ff       	call   8031ea <uremgap>
  8036ff:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803702:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  803709:	74 5b                	je     803766 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80370b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80370e:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803715:	c1 e8 0c             	shr    $0xc,%eax
  803718:	89 c2                	mov    %eax,%edx
  80371a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80371d:	01 d0                	add    %edx,%eax
  80371f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803722:	75 42                	jne    803766 <free+0x197>
			usz[prv] += usz[cur];
  803724:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803727:	8b 14 85 60 62 94 00 	mov    0x946260(,%eax,4),%edx
  80372e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803731:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  803738:	01 c2                	add    %eax,%edx
  80373a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80373d:	89 14 85 60 62 94 00 	mov    %edx,0x946260(,%eax,4)
			usz[cur] = 0;
  803744:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803747:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  80374e:	00 00 00 00 
			uremgap(cur);
  803752:	83 ec 0c             	sub    $0xc,%esp
  803755:	ff 75 e0             	pushl  -0x20(%ebp)
  803758:	e8 8d fa ff ff       	call   8031ea <uremgap>
  80375d:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  803760:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803763:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  803766:	83 ec 08             	sub    $0x8,%esp
  803769:	ff 75 e4             	pushl  -0x1c(%ebp)
  80376c:	ff 75 ec             	pushl  -0x14(%ebp)
  80376f:	e8 1c 07 00 00       	call   803e90 <sys_free_user_mem>
  803774:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  803777:	eb 5c                	jmp    8037d5 <free+0x206>
		uint32 tmp = ULastGap;
  803779:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80377e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803781:	83 ec 0c             	sub    $0xc,%esp
  803784:	ff 75 d4             	pushl  -0x2c(%ebp)
  803787:	e8 4e fa ff ff       	call   8031da <ugetaddr>
  80378c:	83 c4 10             	add    $0x10,%esp
  80378f:	89 c2                	mov    %eax,%edx
  803791:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803794:	8b 04 85 60 62 94 00 	mov    0x946260(,%eax,4),%eax
  80379b:	01 c2                	add    %eax,%edx
  80379d:	a1 d8 62 b4 00       	mov    0xb462d8,%eax
  8037a2:	39 c2                	cmp    %eax,%edx
  8037a4:	75 40                	jne    8037e6 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8037a6:	83 ec 0c             	sub    $0xc,%esp
  8037a9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037ac:	e8 29 fa ff ff       	call   8031da <ugetaddr>
  8037b1:	83 c4 10             	add    $0x10,%esp
  8037b4:	a3 d8 62 b4 00       	mov    %eax,0xb462d8
		uremgap(tmp);
  8037b9:	83 ec 0c             	sub    $0xc,%esp
  8037bc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8037bf:	e8 26 fa ff ff       	call   8031ea <uremgap>
  8037c4:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8037c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037ca:	c7 04 85 60 62 94 00 	movl   $0x0,0x946260(,%eax,4)
  8037d1:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8037d5:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8037da:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8037df:	75 98                	jne    803779 <free+0x1aa>
  8037e1:	eb 04                	jmp    8037e7 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8037e3:	90                   	nop
  8037e4:	eb 01                	jmp    8037e7 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8037e6:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8037e7:	c9                   	leave  
  8037e8:	c3                   	ret    

008037e9 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8037e9:	55                   	push   %ebp
  8037ea:	89 e5                	mov    %esp,%ebp
  8037ec:	83 ec 38             	sub    $0x38,%esp
  8037ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8037f2:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8037f5:	e8 82 f9 ff ff       	call   80317c <uheap_init>
	if (size == 0) return NULL ;
  8037fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8037fe:	75 0a                	jne    80380a <smalloc+0x21>
  803800:	b8 00 00 00 00       	mov    $0x0,%eax
  803805:	e9 87 00 00 00       	jmp    803891 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80380a:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803811:	8b 55 0c             	mov    0xc(%ebp),%edx
  803814:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803817:	01 d0                	add    %edx,%eax
  803819:	48                   	dec    %eax
  80381a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80381d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803820:	ba 00 00 00 00       	mov    $0x0,%edx
  803825:	f7 75 f4             	divl   -0xc(%ebp)
  803828:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80382b:	29 d0                	sub    %edx,%eax
  80382d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803830:	83 ec 0c             	sub    $0xc,%esp
  803833:	ff 75 ec             	pushl  -0x14(%ebp)
  803836:	e8 4e fb ff ff       	call   803389 <malloc>
  80383b:	83 c4 10             	add    $0x10,%esp
  80383e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803841:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803845:	75 07                	jne    80384e <smalloc+0x65>
  803847:	b8 00 00 00 00       	mov    $0x0,%eax
  80384c:	eb 43                	jmp    803891 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80384e:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803852:	ff 75 e8             	pushl  -0x18(%ebp)
  803855:	50                   	push   %eax
  803856:	ff 75 0c             	pushl  0xc(%ebp)
  803859:	ff 75 08             	pushl  0x8(%ebp)
  80385c:	e8 eb 02 00 00       	call   803b4c <sys_create_shared_object>
  803861:	83 c4 10             	add    $0x10,%esp
  803864:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  803867:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80386b:	74 0c                	je     803879 <smalloc+0x90>
  80386d:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  803871:	74 06                	je     803879 <smalloc+0x90>
  803873:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  803877:	75 15                	jne    80388e <smalloc+0xa5>
		free(va);
  803879:	83 ec 0c             	sub    $0xc,%esp
  80387c:	ff 75 e8             	pushl  -0x18(%ebp)
  80387f:	e8 4b fd ff ff       	call   8035cf <free>
  803884:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803887:	b8 00 00 00 00       	mov    $0x0,%eax
  80388c:	eb 03                	jmp    803891 <smalloc+0xa8>
	}
	return va;
  80388e:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  803891:	c9                   	leave  
  803892:	c3                   	ret    

00803893 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803893:	55                   	push   %ebp
  803894:	89 e5                	mov    %esp,%ebp
  803896:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803899:	e8 de f8 ff ff       	call   80317c <uheap_init>
	//==============================================================
	int size = 0;
  80389e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8038a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8038a8:	83 ec 04             	sub    $0x4,%esp
  8038ab:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8038ae:	52                   	push   %edx
  8038af:	ff 75 0c             	pushl  0xc(%ebp)
  8038b2:	50                   	push   %eax
  8038b3:	e8 be 02 00 00       	call   803b76 <sys_get_share_info>
  8038b8:	83 c4 10             	add    $0x10,%esp
  8038bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8038be:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8038c2:	75 07                	jne    8038cb <sget+0x38>
  8038c4:	b8 00 00 00 00       	mov    $0x0,%eax
  8038c9:	eb 6b                	jmp    803936 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8038cb:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8038d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038d5:	89 c2                	mov    %eax,%edx
  8038d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8038da:	01 d0                	add    %edx,%eax
  8038dc:	48                   	dec    %eax
  8038dd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8038e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038e3:	ba 00 00 00 00       	mov    $0x0,%edx
  8038e8:	f7 75 f0             	divl   -0x10(%ebp)
  8038eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8038ee:	29 d0                	sub    %edx,%eax
  8038f0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8038f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8038f6:	83 ec 0c             	sub    $0xc,%esp
  8038f9:	50                   	push   %eax
  8038fa:	e8 8a fa ff ff       	call   803389 <malloc>
  8038ff:	83 c4 10             	add    $0x10,%esp
  803902:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803905:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803909:	75 07                	jne    803912 <sget+0x7f>
  80390b:	b8 00 00 00 00       	mov    $0x0,%eax
  803910:	eb 24                	jmp    803936 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803912:	83 ec 08             	sub    $0x8,%esp
  803915:	ff 75 e8             	pushl  -0x18(%ebp)
  803918:	ff 75 f4             	pushl  -0xc(%ebp)
  80391b:	e8 74 02 00 00       	call   803b94 <sys_get_shared_object>
  803920:	83 c4 10             	add    $0x10,%esp
  803923:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803926:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80392a:	75 05                	jne    803931 <sget+0x9e>
  80392c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80392f:	eb 05                	jmp    803936 <sget+0xa3>
	else return NULL;
  803931:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803936:	c9                   	leave  
  803937:	c3                   	ret    

00803938 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803938:	55                   	push   %ebp
  803939:	89 e5                	mov    %esp,%ebp
  80393b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80393e:	83 ec 04             	sub    $0x4,%esp
  803941:	68 68 5c 80 00       	push   $0x805c68
  803946:	68 0b 01 00 00       	push   $0x10b
  80394b:	68 8c 5c 80 00       	push   $0x805c8c
  803950:	e8 74 e6 ff ff       	call   801fc9 <_panic>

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
  803d8e:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
	return uheapPlaceStrategy ;
  803d93:	a1 bc 62 ac 00       	mov    0xac62bc,%eax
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
  803da0:	a3 bc 62 ac 00       	mov    %eax,0xac62bc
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
  803e7c:	68 98 5c 80 00       	push   $0x805c98
  803e81:	68 0a 01 00 00       	push   $0x10a
  803e86:	68 a8 5c 80 00       	push   $0x805ca8
  803e8b:	e8 39 e1 ff ff       	call   801fc9 <_panic>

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
  803edd:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  803ee2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ee8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803eeb:	c1 e0 04             	shl    $0x4,%eax
  803eee:	05 e4 62 b4 00       	add    $0xb462e4,%eax
  803ef3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ef9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803efc:	c1 e0 04             	shl    $0x4,%eax
  803eff:	05 ec 62 b4 00       	add    $0xb462ec,%eax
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
  803f2b:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  803f30:	8b 00                	mov    (%eax),%eax
  803f32:	83 ec 04             	sub    $0x4,%esp
  803f35:	50                   	push   %eax
  803f36:	ff 75 f4             	pushl  -0xc(%ebp)
  803f39:	68 b8 5c 80 00       	push   $0x805cb8
  803f3e:	e8 54 e3 ff ff       	call   802297 <cprintf>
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
  803fe3:	05 ec 62 b4 00       	add    $0xb462ec,%eax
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
  804010:	e8 f7 f2 ff ff       	call   80330c <create_buddy_space>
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
  804068:	68 c8 5c 80 00       	push   $0x805cc8
  80406d:	6a 5a                	push   $0x5a
  80406f:	68 eb 5c 80 00       	push   $0x805ceb
  804074:	e8 50 df ff ff       	call   801fc9 <_panic>
  804079:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  80407f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804082:	89 50 02             	mov    %edx,0x2(%eax)
  804085:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804088:	8b 40 02             	mov    0x2(%eax),%eax
  80408b:	85 c0                	test   %eax,%eax
  80408d:	74 0d                	je     80409c <alloc_block+0x11a>
  80408f:	a1 90 63 b4 00       	mov    0xb46390,%eax
  804094:	8b 55 cc             	mov    -0x34(%ebp),%edx
  804097:	89 50 06             	mov    %edx,0x6(%eax)
  80409a:	eb 08                	jmp    8040a4 <alloc_block+0x122>
  80409c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80409f:	a3 94 63 b4 00       	mov    %eax,0xb46394
  8040a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040a7:	a3 90 63 b4 00       	mov    %eax,0xb46390
  8040ac:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8040af:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040b6:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  8040bb:	40                   	inc    %eax
  8040bc:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8040c1:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8040c5:	75 14                	jne    8040db <alloc_block+0x159>
  8040c7:	83 ec 04             	sub    $0x4,%esp
  8040ca:	68 c8 5c 80 00       	push   $0x805cc8
  8040cf:	6a 5b                	push   $0x5b
  8040d1:	68 eb 5c 80 00       	push   $0x805ceb
  8040d6:	e8 ee de ff ff       	call   801fc9 <_panic>
  8040db:	8b 15 90 63 b4 00    	mov    0xb46390,%edx
  8040e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040e4:	89 50 02             	mov    %edx,0x2(%eax)
  8040e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040ea:	8b 40 02             	mov    0x2(%eax),%eax
  8040ed:	85 c0                	test   %eax,%eax
  8040ef:	74 0d                	je     8040fe <alloc_block+0x17c>
  8040f1:	a1 90 63 b4 00       	mov    0xb46390,%eax
  8040f6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8040f9:	89 50 06             	mov    %edx,0x6(%eax)
  8040fc:	eb 08                	jmp    804106 <alloc_block+0x184>
  8040fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804101:	a3 94 63 b4 00       	mov    %eax,0xb46394
  804106:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804109:	a3 90 63 b4 00       	mov    %eax,0xb46390
  80410e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804111:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804118:	a1 9c 63 b4 00       	mov    0xb4639c,%eax
  80411d:	40                   	inc    %eax
  80411e:	a3 9c 63 b4 00       	mov    %eax,0xb4639c
		first_free_level=BUDDY_UPPER_LEVEL;
  804123:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80412a:	e9 2f 02 00 00       	jmp    80435e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80412f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804132:	c1 e0 04             	shl    $0x4,%eax
  804135:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80413a:	8b 00                	mov    (%eax),%eax
  80413c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80413f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804143:	75 14                	jne    804159 <alloc_block+0x1d7>
  804145:	83 ec 04             	sub    $0x4,%esp
  804148:	68 03 5d 80 00       	push   $0x805d03
  80414d:	6a 62                	push   $0x62
  80414f:	68 eb 5c 80 00       	push   $0x805ceb
  804154:	e8 70 de ff ff       	call   801fc9 <_panic>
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
  804180:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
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
  8041af:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8041b5:	89 02                	mov    %eax,(%edx)
  8041b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041ba:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8041c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8041c4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041ce:	c1 e0 04             	shl    $0x4,%eax
  8041d1:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8041d6:	8b 00                	mov    (%eax),%eax
  8041d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041de:	c1 e0 04             	shl    $0x4,%eax
  8041e1:	05 ec 62 b4 00       	add    $0xb462ec,%eax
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
  804234:	68 c8 5c 80 00       	push   $0x805cc8
  804239:	6a 69                	push   $0x69
  80423b:	68 eb 5c 80 00       	push   $0x805ceb
  804240:	e8 84 dd ff ff       	call   801fc9 <_panic>
  804245:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804248:	48                   	dec    %eax
  804249:	c1 e0 04             	shl    $0x4,%eax
  80424c:	05 e0 62 b4 00       	add    $0xb462e0,%eax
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
  80426a:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  80426f:	8b 00                	mov    (%eax),%eax
  804271:	8b 55 c0             	mov    -0x40(%ebp),%edx
  804274:	89 50 06             	mov    %edx,0x6(%eax)
  804277:	eb 12                	jmp    80428b <alloc_block+0x309>
  804279:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80427c:	48                   	dec    %eax
  80427d:	c1 e0 04             	shl    $0x4,%eax
  804280:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  804286:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804289:	89 02                	mov    %eax,(%edx)
  80428b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80428e:	48                   	dec    %eax
  80428f:	c1 e0 04             	shl    $0x4,%eax
  804292:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804298:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80429b:	89 02                	mov    %eax,(%edx)
  80429d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8042a0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042aa:	48                   	dec    %eax
  8042ab:	89 c2                	mov    %eax,%edx
  8042ad:	c1 e2 04             	shl    $0x4,%edx
  8042b0:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  8042b6:	8b 12                	mov    (%edx),%edx
  8042b8:	42                   	inc    %edx
  8042b9:	c1 e0 04             	shl    $0x4,%eax
  8042bc:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  8042c1:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8042c3:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8042c7:	75 14                	jne    8042dd <alloc_block+0x35b>
  8042c9:	83 ec 04             	sub    $0x4,%esp
  8042cc:	68 c8 5c 80 00       	push   $0x805cc8
  8042d1:	6a 6a                	push   $0x6a
  8042d3:	68 eb 5c 80 00       	push   $0x805ceb
  8042d8:	e8 ec dc ff ff       	call   801fc9 <_panic>
  8042dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042e0:	48                   	dec    %eax
  8042e1:	c1 e0 04             	shl    $0x4,%eax
  8042e4:	05 e0 62 b4 00       	add    $0xb462e0,%eax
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
  804302:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804307:	8b 00                	mov    (%eax),%eax
  804309:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80430c:	89 50 06             	mov    %edx,0x6(%eax)
  80430f:	eb 12                	jmp    804323 <alloc_block+0x3a1>
  804311:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804314:	48                   	dec    %eax
  804315:	c1 e0 04             	shl    $0x4,%eax
  804318:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80431e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804321:	89 02                	mov    %eax,(%edx)
  804323:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804326:	48                   	dec    %eax
  804327:	c1 e0 04             	shl    $0x4,%eax
  80432a:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804330:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804333:	89 02                	mov    %eax,(%edx)
  804335:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804338:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80433f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804342:	48                   	dec    %eax
  804343:	89 c2                	mov    %eax,%edx
  804345:	c1 e2 04             	shl    $0x4,%edx
  804348:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  80434e:	8b 12                	mov    (%edx),%edx
  804350:	42                   	inc    %edx
  804351:	c1 e0 04             	shl    $0x4,%eax
  804354:	05 ec 62 b4 00       	add    $0xb462ec,%eax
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
  804370:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  804375:	8b 00                	mov    (%eax),%eax
  804377:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80437a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80437e:	75 14                	jne    804394 <alloc_block+0x412>
  804380:	83 ec 04             	sub    $0x4,%esp
  804383:	68 03 5d 80 00       	push   $0x805d03
  804388:	6a 6e                	push   $0x6e
  80438a:	68 eb 5c 80 00       	push   $0x805ceb
  80438f:	e8 35 dc ff ff       	call   801fc9 <_panic>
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
  8043bb:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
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
  8043ea:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
  8043f0:	89 02                	mov    %eax,(%edx)
  8043f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043f5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8043fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8043ff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804406:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804409:	c1 e0 04             	shl    $0x4,%eax
  80440c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
  804411:	8b 00                	mov    (%eax),%eax
  804413:	8d 50 ff             	lea    -0x1(%eax),%edx
  804416:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804419:	c1 e0 04             	shl    $0x4,%eax
  80441c:	05 ec 62 b4 00       	add    $0xb462ec,%eax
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
  8044b0:	68 03 5d 80 00       	push   $0x805d03
  8044b5:	68 83 00 00 00       	push   $0x83
  8044ba:	68 eb 5c 80 00       	push   $0x805ceb
  8044bf:	e8 05 db ff ff       	call   801fc9 <_panic>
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
  8044f0:	81 c2 e4 62 b4 00    	add    $0xb462e4,%edx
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
  804524:	81 c2 e0 62 b4 00    	add    $0xb462e0,%edx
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
  80454d:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804553:	8b 12                	mov    (%edx),%edx
  804555:	4a                   	dec    %edx
  804556:	c1 e0 04             	shl    $0x4,%eax
  804559:	05 ec 62 b4 00       	add    $0xb462ec,%eax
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
  804598:	e8 b9 ed ff ff       	call   803356 <delete_buddy_space>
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
  8045ae:	68 c8 5c 80 00       	push   $0x805cc8
  8045b3:	68 8d 00 00 00       	push   $0x8d
  8045b8:	68 eb 5c 80 00       	push   $0x805ceb
  8045bd:	e8 07 da ff ff       	call   801fc9 <_panic>
  8045c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8045c5:	8a 00                	mov    (%eax),%al
  8045c7:	0f b6 c0             	movzbl %al,%eax
  8045ca:	c1 e0 04             	shl    $0x4,%eax
  8045cd:	05 e0 62 b4 00       	add    $0xb462e0,%eax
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
  8045ef:	05 e0 62 b4 00       	add    $0xb462e0,%eax
  8045f4:	8b 00                	mov    (%eax),%eax
  8045f6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8045f9:	89 50 06             	mov    %edx,0x6(%eax)
  8045fc:	eb 16                	jmp    804614 <free_block+0x1dc>
  8045fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804601:	8a 00                	mov    (%eax),%al
  804603:	0f b6 c0             	movzbl %al,%eax
  804606:	c1 e0 04             	shl    $0x4,%eax
  804609:	8d 90 e4 62 b4 00    	lea    0xb462e4(%eax),%edx
  80460f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804612:	89 02                	mov    %eax,(%edx)
  804614:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804617:	8a 00                	mov    (%eax),%al
  804619:	0f b6 c0             	movzbl %al,%eax
  80461c:	c1 e0 04             	shl    $0x4,%eax
  80461f:	8d 90 e0 62 b4 00    	lea    0xb462e0(%eax),%edx
  804625:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804628:	89 02                	mov    %eax,(%edx)
  80462a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80462d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804634:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804637:	8a 00                	mov    (%eax),%al
  804639:	0f b6 c0             	movzbl %al,%eax
  80463c:	89 c2                	mov    %eax,%edx
  80463e:	c1 e2 04             	shl    $0x4,%edx
  804641:	81 c2 ec 62 b4 00    	add    $0xb462ec,%edx
  804647:	8b 12                	mov    (%edx),%edx
  804649:	42                   	inc    %edx
  80464a:	c1 e0 04             	shl    $0x4,%eax
  80464d:	05 ec 62 b4 00       	add    $0xb462ec,%eax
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
  80465a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80465d:	83 ec 04             	sub    $0x4,%esp
  804660:	68 24 5d 80 00       	push   $0x805d24
  804665:	68 9c 00 00 00       	push   $0x9c
  80466a:	68 eb 5c 80 00       	push   $0x805ceb
  80466f:	e8 55 d9 ff ff       	call   801fc9 <_panic>

00804674 <__udivdi3>:
  804674:	55                   	push   %ebp
  804675:	57                   	push   %edi
  804676:	56                   	push   %esi
  804677:	53                   	push   %ebx
  804678:	83 ec 1c             	sub    $0x1c,%esp
  80467b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80467f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804683:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804687:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80468b:	89 ca                	mov    %ecx,%edx
  80468d:	89 f8                	mov    %edi,%eax
  80468f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804693:	85 f6                	test   %esi,%esi
  804695:	75 2d                	jne    8046c4 <__udivdi3+0x50>
  804697:	39 cf                	cmp    %ecx,%edi
  804699:	77 65                	ja     804700 <__udivdi3+0x8c>
  80469b:	89 fd                	mov    %edi,%ebp
  80469d:	85 ff                	test   %edi,%edi
  80469f:	75 0b                	jne    8046ac <__udivdi3+0x38>
  8046a1:	b8 01 00 00 00       	mov    $0x1,%eax
  8046a6:	31 d2                	xor    %edx,%edx
  8046a8:	f7 f7                	div    %edi
  8046aa:	89 c5                	mov    %eax,%ebp
  8046ac:	31 d2                	xor    %edx,%edx
  8046ae:	89 c8                	mov    %ecx,%eax
  8046b0:	f7 f5                	div    %ebp
  8046b2:	89 c1                	mov    %eax,%ecx
  8046b4:	89 d8                	mov    %ebx,%eax
  8046b6:	f7 f5                	div    %ebp
  8046b8:	89 cf                	mov    %ecx,%edi
  8046ba:	89 fa                	mov    %edi,%edx
  8046bc:	83 c4 1c             	add    $0x1c,%esp
  8046bf:	5b                   	pop    %ebx
  8046c0:	5e                   	pop    %esi
  8046c1:	5f                   	pop    %edi
  8046c2:	5d                   	pop    %ebp
  8046c3:	c3                   	ret    
  8046c4:	39 ce                	cmp    %ecx,%esi
  8046c6:	77 28                	ja     8046f0 <__udivdi3+0x7c>
  8046c8:	0f bd fe             	bsr    %esi,%edi
  8046cb:	83 f7 1f             	xor    $0x1f,%edi
  8046ce:	75 40                	jne    804710 <__udivdi3+0x9c>
  8046d0:	39 ce                	cmp    %ecx,%esi
  8046d2:	72 0a                	jb     8046de <__udivdi3+0x6a>
  8046d4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8046d8:	0f 87 9e 00 00 00    	ja     80477c <__udivdi3+0x108>
  8046de:	b8 01 00 00 00       	mov    $0x1,%eax
  8046e3:	89 fa                	mov    %edi,%edx
  8046e5:	83 c4 1c             	add    $0x1c,%esp
  8046e8:	5b                   	pop    %ebx
  8046e9:	5e                   	pop    %esi
  8046ea:	5f                   	pop    %edi
  8046eb:	5d                   	pop    %ebp
  8046ec:	c3                   	ret    
  8046ed:	8d 76 00             	lea    0x0(%esi),%esi
  8046f0:	31 ff                	xor    %edi,%edi
  8046f2:	31 c0                	xor    %eax,%eax
  8046f4:	89 fa                	mov    %edi,%edx
  8046f6:	83 c4 1c             	add    $0x1c,%esp
  8046f9:	5b                   	pop    %ebx
  8046fa:	5e                   	pop    %esi
  8046fb:	5f                   	pop    %edi
  8046fc:	5d                   	pop    %ebp
  8046fd:	c3                   	ret    
  8046fe:	66 90                	xchg   %ax,%ax
  804700:	89 d8                	mov    %ebx,%eax
  804702:	f7 f7                	div    %edi
  804704:	31 ff                	xor    %edi,%edi
  804706:	89 fa                	mov    %edi,%edx
  804708:	83 c4 1c             	add    $0x1c,%esp
  80470b:	5b                   	pop    %ebx
  80470c:	5e                   	pop    %esi
  80470d:	5f                   	pop    %edi
  80470e:	5d                   	pop    %ebp
  80470f:	c3                   	ret    
  804710:	bd 20 00 00 00       	mov    $0x20,%ebp
  804715:	89 eb                	mov    %ebp,%ebx
  804717:	29 fb                	sub    %edi,%ebx
  804719:	89 f9                	mov    %edi,%ecx
  80471b:	d3 e6                	shl    %cl,%esi
  80471d:	89 c5                	mov    %eax,%ebp
  80471f:	88 d9                	mov    %bl,%cl
  804721:	d3 ed                	shr    %cl,%ebp
  804723:	89 e9                	mov    %ebp,%ecx
  804725:	09 f1                	or     %esi,%ecx
  804727:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80472b:	89 f9                	mov    %edi,%ecx
  80472d:	d3 e0                	shl    %cl,%eax
  80472f:	89 c5                	mov    %eax,%ebp
  804731:	89 d6                	mov    %edx,%esi
  804733:	88 d9                	mov    %bl,%cl
  804735:	d3 ee                	shr    %cl,%esi
  804737:	89 f9                	mov    %edi,%ecx
  804739:	d3 e2                	shl    %cl,%edx
  80473b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80473f:	88 d9                	mov    %bl,%cl
  804741:	d3 e8                	shr    %cl,%eax
  804743:	09 c2                	or     %eax,%edx
  804745:	89 d0                	mov    %edx,%eax
  804747:	89 f2                	mov    %esi,%edx
  804749:	f7 74 24 0c          	divl   0xc(%esp)
  80474d:	89 d6                	mov    %edx,%esi
  80474f:	89 c3                	mov    %eax,%ebx
  804751:	f7 e5                	mul    %ebp
  804753:	39 d6                	cmp    %edx,%esi
  804755:	72 19                	jb     804770 <__udivdi3+0xfc>
  804757:	74 0b                	je     804764 <__udivdi3+0xf0>
  804759:	89 d8                	mov    %ebx,%eax
  80475b:	31 ff                	xor    %edi,%edi
  80475d:	e9 58 ff ff ff       	jmp    8046ba <__udivdi3+0x46>
  804762:	66 90                	xchg   %ax,%ax
  804764:	8b 54 24 08          	mov    0x8(%esp),%edx
  804768:	89 f9                	mov    %edi,%ecx
  80476a:	d3 e2                	shl    %cl,%edx
  80476c:	39 c2                	cmp    %eax,%edx
  80476e:	73 e9                	jae    804759 <__udivdi3+0xe5>
  804770:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804773:	31 ff                	xor    %edi,%edi
  804775:	e9 40 ff ff ff       	jmp    8046ba <__udivdi3+0x46>
  80477a:	66 90                	xchg   %ax,%ax
  80477c:	31 c0                	xor    %eax,%eax
  80477e:	e9 37 ff ff ff       	jmp    8046ba <__udivdi3+0x46>
  804783:	90                   	nop

00804784 <__umoddi3>:
  804784:	55                   	push   %ebp
  804785:	57                   	push   %edi
  804786:	56                   	push   %esi
  804787:	53                   	push   %ebx
  804788:	83 ec 1c             	sub    $0x1c,%esp
  80478b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80478f:	8b 74 24 34          	mov    0x34(%esp),%esi
  804793:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804797:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80479b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80479f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8047a3:	89 f3                	mov    %esi,%ebx
  8047a5:	89 fa                	mov    %edi,%edx
  8047a7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8047ab:	89 34 24             	mov    %esi,(%esp)
  8047ae:	85 c0                	test   %eax,%eax
  8047b0:	75 1a                	jne    8047cc <__umoddi3+0x48>
  8047b2:	39 f7                	cmp    %esi,%edi
  8047b4:	0f 86 a2 00 00 00    	jbe    80485c <__umoddi3+0xd8>
  8047ba:	89 c8                	mov    %ecx,%eax
  8047bc:	89 f2                	mov    %esi,%edx
  8047be:	f7 f7                	div    %edi
  8047c0:	89 d0                	mov    %edx,%eax
  8047c2:	31 d2                	xor    %edx,%edx
  8047c4:	83 c4 1c             	add    $0x1c,%esp
  8047c7:	5b                   	pop    %ebx
  8047c8:	5e                   	pop    %esi
  8047c9:	5f                   	pop    %edi
  8047ca:	5d                   	pop    %ebp
  8047cb:	c3                   	ret    
  8047cc:	39 f0                	cmp    %esi,%eax
  8047ce:	0f 87 ac 00 00 00    	ja     804880 <__umoddi3+0xfc>
  8047d4:	0f bd e8             	bsr    %eax,%ebp
  8047d7:	83 f5 1f             	xor    $0x1f,%ebp
  8047da:	0f 84 ac 00 00 00    	je     80488c <__umoddi3+0x108>
  8047e0:	bf 20 00 00 00       	mov    $0x20,%edi
  8047e5:	29 ef                	sub    %ebp,%edi
  8047e7:	89 fe                	mov    %edi,%esi
  8047e9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8047ed:	89 e9                	mov    %ebp,%ecx
  8047ef:	d3 e0                	shl    %cl,%eax
  8047f1:	89 d7                	mov    %edx,%edi
  8047f3:	89 f1                	mov    %esi,%ecx
  8047f5:	d3 ef                	shr    %cl,%edi
  8047f7:	09 c7                	or     %eax,%edi
  8047f9:	89 e9                	mov    %ebp,%ecx
  8047fb:	d3 e2                	shl    %cl,%edx
  8047fd:	89 14 24             	mov    %edx,(%esp)
  804800:	89 d8                	mov    %ebx,%eax
  804802:	d3 e0                	shl    %cl,%eax
  804804:	89 c2                	mov    %eax,%edx
  804806:	8b 44 24 08          	mov    0x8(%esp),%eax
  80480a:	d3 e0                	shl    %cl,%eax
  80480c:	89 44 24 04          	mov    %eax,0x4(%esp)
  804810:	8b 44 24 08          	mov    0x8(%esp),%eax
  804814:	89 f1                	mov    %esi,%ecx
  804816:	d3 e8                	shr    %cl,%eax
  804818:	09 d0                	or     %edx,%eax
  80481a:	d3 eb                	shr    %cl,%ebx
  80481c:	89 da                	mov    %ebx,%edx
  80481e:	f7 f7                	div    %edi
  804820:	89 d3                	mov    %edx,%ebx
  804822:	f7 24 24             	mull   (%esp)
  804825:	89 c6                	mov    %eax,%esi
  804827:	89 d1                	mov    %edx,%ecx
  804829:	39 d3                	cmp    %edx,%ebx
  80482b:	0f 82 87 00 00 00    	jb     8048b8 <__umoddi3+0x134>
  804831:	0f 84 91 00 00 00    	je     8048c8 <__umoddi3+0x144>
  804837:	8b 54 24 04          	mov    0x4(%esp),%edx
  80483b:	29 f2                	sub    %esi,%edx
  80483d:	19 cb                	sbb    %ecx,%ebx
  80483f:	89 d8                	mov    %ebx,%eax
  804841:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804845:	d3 e0                	shl    %cl,%eax
  804847:	89 e9                	mov    %ebp,%ecx
  804849:	d3 ea                	shr    %cl,%edx
  80484b:	09 d0                	or     %edx,%eax
  80484d:	89 e9                	mov    %ebp,%ecx
  80484f:	d3 eb                	shr    %cl,%ebx
  804851:	89 da                	mov    %ebx,%edx
  804853:	83 c4 1c             	add    $0x1c,%esp
  804856:	5b                   	pop    %ebx
  804857:	5e                   	pop    %esi
  804858:	5f                   	pop    %edi
  804859:	5d                   	pop    %ebp
  80485a:	c3                   	ret    
  80485b:	90                   	nop
  80485c:	89 fd                	mov    %edi,%ebp
  80485e:	85 ff                	test   %edi,%edi
  804860:	75 0b                	jne    80486d <__umoddi3+0xe9>
  804862:	b8 01 00 00 00       	mov    $0x1,%eax
  804867:	31 d2                	xor    %edx,%edx
  804869:	f7 f7                	div    %edi
  80486b:	89 c5                	mov    %eax,%ebp
  80486d:	89 f0                	mov    %esi,%eax
  80486f:	31 d2                	xor    %edx,%edx
  804871:	f7 f5                	div    %ebp
  804873:	89 c8                	mov    %ecx,%eax
  804875:	f7 f5                	div    %ebp
  804877:	89 d0                	mov    %edx,%eax
  804879:	e9 44 ff ff ff       	jmp    8047c2 <__umoddi3+0x3e>
  80487e:	66 90                	xchg   %ax,%ax
  804880:	89 c8                	mov    %ecx,%eax
  804882:	89 f2                	mov    %esi,%edx
  804884:	83 c4 1c             	add    $0x1c,%esp
  804887:	5b                   	pop    %ebx
  804888:	5e                   	pop    %esi
  804889:	5f                   	pop    %edi
  80488a:	5d                   	pop    %ebp
  80488b:	c3                   	ret    
  80488c:	3b 04 24             	cmp    (%esp),%eax
  80488f:	72 06                	jb     804897 <__umoddi3+0x113>
  804891:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804895:	77 0f                	ja     8048a6 <__umoddi3+0x122>
  804897:	89 f2                	mov    %esi,%edx
  804899:	29 f9                	sub    %edi,%ecx
  80489b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80489f:	89 14 24             	mov    %edx,(%esp)
  8048a2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8048a6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8048aa:	8b 14 24             	mov    (%esp),%edx
  8048ad:	83 c4 1c             	add    $0x1c,%esp
  8048b0:	5b                   	pop    %ebx
  8048b1:	5e                   	pop    %esi
  8048b2:	5f                   	pop    %edi
  8048b3:	5d                   	pop    %ebp
  8048b4:	c3                   	ret    
  8048b5:	8d 76 00             	lea    0x0(%esi),%esi
  8048b8:	2b 04 24             	sub    (%esp),%eax
  8048bb:	19 fa                	sbb    %edi,%edx
  8048bd:	89 d1                	mov    %edx,%ecx
  8048bf:	89 c6                	mov    %eax,%esi
  8048c1:	e9 71 ff ff ff       	jmp    804837 <__umoddi3+0xb3>
  8048c6:	66 90                	xchg   %ax,%ax
  8048c8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8048cc:	72 ea                	jb     8048b8 <__umoddi3+0x134>
  8048ce:	89 d9                	mov    %ebx,%ecx
  8048d0:	e9 62 ff ff ff       	jmp    804837 <__umoddi3+0xb3>
