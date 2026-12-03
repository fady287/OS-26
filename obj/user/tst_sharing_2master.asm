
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
  800067:	e8 4b 39 00 00       	call   8039b7 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 8e 39 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 05 32 00 00       	call   8032cc <malloc>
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
  8000df:	e8 d3 38 00 00       	call   8039b7 <sys_calculate_free_frames>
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
  800125:	68 20 48 80 00       	push   $0x804820
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 d6 20 00 00       	call   802207 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 c9 38 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 48 80 00       	push   $0x80489c
  800150:	6a 0c                	push   $0xc
  800152:	e8 b0 20 00 00       	call   802207 <cprintf_colored>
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
  800174:	e8 3e 38 00 00       	call   8039b7 <sys_calculate_free_frames>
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
  8001b9:	e8 f9 37 00 00       	call   8039b7 <sys_calculate_free_frames>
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
  8001f8:	68 14 49 80 00       	push   $0x804914
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 03 20 00 00       	call   802207 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 f6 37 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 49 80 00       	push   $0x8049a0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 d6 1f 00 00       	call   802207 <cprintf_colored>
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
  800270:	e8 cd 3a 00 00       	call   803d42 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 4a 80 00       	push   $0x804a18
  80028f:	6a 0c                	push   $0xc
  800291:	e8 71 1f 00 00       	call   802207 <cprintf_colored>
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
  8002ae:	e8 04 37 00 00       	call   8039b7 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 47 37 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 41 32 00 00       	call   803512 <free>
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
  8002fc:	e8 01 37 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 4a 80 00       	push   $0x804a50
  800318:	6a 0c                	push   $0xc
  80031a:	e8 e8 1e 00 00       	call   802207 <cprintf_colored>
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
  8003b4:	68 9c 4a 80 00       	push   $0x804a9c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 47 1e 00 00       	call   802207 <cprintf_colored>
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
  8003d8:	e8 65 39 00 00       	call   803d42 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 4a 80 00       	push   $0x804ad8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 09 1e 00 00       	call   802207 <cprintf_colored>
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
  800414:	68 10 4b 80 00       	push   $0x804b10
  800419:	6a 03                	push   $0x3
  80041b:	e8 e7 1d 00 00       	call   802207 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 9f 2e 00 00       	call   8032cc <malloc>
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
  800479:	68 5c 4b 80 00       	push   $0x804b5c
  80047e:	6a 03                	push   $0x3
  800480:	e8 82 1d 00 00       	call   802207 <cprintf_colored>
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
  800542:	68 8c 4b 80 00       	push   $0x804b8c
  800547:	6a 0c                	push   $0xc
  800549:	e8 b9 1c 00 00       	call   802207 <cprintf_colored>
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
  80061c:	68 8c 4b 80 00       	push   $0x804b8c
  800621:	6a 0c                	push   $0xc
  800623:	e8 df 1b 00 00       	call   802207 <cprintf_colored>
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
  8006f6:	68 8c 4b 80 00       	push   $0x804b8c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 05 1b 00 00       	call   802207 <cprintf_colored>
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
  8007d0:	68 8c 4b 80 00       	push   $0x804b8c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 2b 1a 00 00       	call   802207 <cprintf_colored>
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
  8008aa:	68 8c 4b 80 00       	push   $0x804b8c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 51 19 00 00       	call   802207 <cprintf_colored>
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
  800984:	68 8c 4b 80 00       	push   $0x804b8c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 77 18 00 00       	call   802207 <cprintf_colored>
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
  800a82:	68 8c 4b 80 00       	push   $0x804b8c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 79 17 00 00       	call   802207 <cprintf_colored>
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
  800b80:	68 8c 4b 80 00       	push   $0x804b8c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 7b 16 00 00       	call   802207 <cprintf_colored>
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
  800c7e:	68 8c 4b 80 00       	push   $0x804b8c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 7d 15 00 00       	call   802207 <cprintf_colored>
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
  800d7c:	68 8c 4b 80 00       	push   $0x804b8c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 7f 14 00 00       	call   802207 <cprintf_colored>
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
  800e69:	68 8c 4b 80 00       	push   $0x804b8c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 92 13 00 00       	call   802207 <cprintf_colored>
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
  800f56:	68 8c 4b 80 00       	push   $0x804b8c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 a5 12 00 00       	call   802207 <cprintf_colored>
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
  801043:	68 8c 4b 80 00       	push   $0x804b8c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 b8 11 00 00       	call   802207 <cprintf_colored>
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
  801066:	68 de 4b 80 00       	push   $0x804bde
  80106b:	6a 03                	push   $0x3
  80106d:	e8 95 11 00 00       	call   802207 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 2c 29 00 00       	call   8039b7 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 6c 29 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 06 22 00 00       	call   8032cc <malloc>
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
  8010f0:	68 fc 4b 80 00       	push   $0x804bfc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 0b 11 00 00       	call   802207 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 fe 28 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 4c 80 00       	push   $0x804c38
  801121:	6a 0c                	push   $0xc
  801123:	e8 df 10 00 00       	call   802207 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 87 28 00 00       	call   8039b7 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 4c 80 00       	push   $0x804ca8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 b3 10 00 00       	call   802207 <cprintf_colored>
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
  80117e:	e8 49 21 00 00       	call   8032cc <malloc>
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
  801225:	68 f0 4c 80 00       	push   $0x804cf0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 d6 0f 00 00       	call   802207 <cprintf_colored>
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
  801256:	e8 e7 2a 00 00       	call   803d42 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 4d 80 00       	push   $0x804d50
  801275:	6a 0c                	push   $0xc
  801277:	e8 8b 0f 00 00       	call   802207 <cprintf_colored>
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
  801297:	e8 05 18 00 00       	call   802aa1 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 fb 26 00 00       	call   8039b7 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 3e 27 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 4d 80 00       	push   $0x804d94
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 15 0f 00 00       	call   802207 <cprintf_colored>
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
  801339:	68 cc 4d 80 00       	push   $0x804dcc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 4d 80 00       	push   $0x804deb
  801348:	e8 bf 0b 00 00       	call   801f0c <_panic>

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
  801391:	68 08 4e 80 00       	push   $0x804e08
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 4d 80 00       	push   $0x804deb
  8013a0:	e8 67 0b 00 00       	call   801f0c <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 4e 80 00       	push   $0x804e28
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 53 0e 00 00       	call   802207 <cprintf_colored>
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
  8013e3:	68 80 4e 80 00       	push   $0x804e80
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 18 0e 00 00       	call   802207 <cprintf_colored>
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
  801420:	68 cc 4e 80 00       	push   $0x804ecc
  801425:	6a 03                	push   $0x3
  801427:	e8 db 0d 00 00       	call   802207 <cprintf_colored>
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
  80149f:	68 0c 4f 80 00       	push   $0x804f0c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 5c 0d 00 00       	call   802207 <cprintf_colored>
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
  80155a:	68 64 4f 80 00       	push   $0x804f64
  80155f:	6a 03                	push   $0x3
  801561:	e8 a1 0c 00 00       	call   802207 <cprintf_colored>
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
  8015fe:	68 8b 4f 80 00       	push   $0x804f8b
  801603:	6a 0c                	push   $0xc
  801605:	e8 fd 0b 00 00       	call   802207 <cprintf_colored>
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
  80162b:	68 a0 4f 80 00       	push   $0x804fa0
  801630:	6a 03                	push   $0x3
  801632:	e8 d0 0b 00 00       	call   802207 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 b5 23 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 4f 80 00       	push   $0x804fcc
  801667:	6a 0c                	push   $0xc
  801669:	e8 99 0b 00 00       	call   802207 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 3e 23 00 00       	call   8039b7 <sys_calculate_free_frames>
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
  8016cd:	68 38 50 80 00       	push   $0x805038
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 2e 0b 00 00       	call   802207 <cprintf_colored>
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
  8016f6:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016fd:	00 00 00 
	 * WE COMPARE THE DIFF IN FREE FRAMES BY "AT LEAST" RULE
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/
	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 90 50 80 00       	push   $0x805090
  801708:	6a 0e                	push   $0xe
  80170a:	e8 f8 0a 00 00       	call   802207 <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 c4 50 80 00       	push   $0x8050c4
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 e6 0a 00 00       	call   802207 <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 20 51 80 00       	push   $0x805120
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 d4 0a 00 00       	call   802207 <cprintf_colored>
  801733:	83 c4 10             	add    $0x10,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801736:	a1 38 62 94 00       	mov    0x946238,%eax
  80173b:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801741:	a1 38 62 94 00       	mov    0x946238,%eax
  801746:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	72 14                	jb     801764 <_main+0x76>
			panic("InitialWSError1: Please increase the WS size");
  801750:	83 ec 04             	sub    $0x4,%esp
  801753:	68 58 51 80 00       	push   $0x805158
  801758:	6a 1b                	push   $0x1b
  80175a:	68 85 51 80 00       	push   $0x805185
  80175f:	e8 a8 07 00 00       	call   801f0c <_panic>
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
  801780:	e8 32 22 00 00       	call   8039b7 <sys_calculate_free_frames>
  801785:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801788:	e8 75 22 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  80178d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	x = smalloc("x", 4, 0);
  801790:	83 ec 04             	sub    $0x4,%esp
  801793:	6a 00                	push   $0x0
  801795:	6a 04                	push   $0x4
  801797:	68 a0 51 80 00       	push   $0x8051a0
  80179c:	e8 8b 1f 00 00       	call   80372c <smalloc>
  8017a1:	83 c4 10             	add    $0x10,%esp
  8017a4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (x != (uint32*)pagealloc_start)
  8017a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017aa:	39 45 dc             	cmp    %eax,-0x24(%ebp)
  8017ad:	74 19                	je     8017c8 <_main+0xda>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  8017af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017b6:	83 ec 08             	sub    $0x8,%esp
  8017b9:	68 a4 51 80 00       	push   $0x8051a4
  8017be:	6a 0c                	push   $0xc
  8017c0:	e8 42 0a 00 00       	call   802207 <cprintf_colored>
  8017c5:	83 c4 10             	add    $0x10,%esp
	expected = 1+1 ; /*1page +1table*/
  8017c8:	c7 45 d8 02 00 00 00 	movl   $0x2,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8017cf:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8017d2:	e8 e0 21 00 00       	call   8039b7 <sys_calculate_free_frames>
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
  80180c:	e8 a6 21 00 00       	call   8039b7 <sys_calculate_free_frames>
  801811:	29 c6                	sub    %eax,%esi
  801813:	89 f0                	mov    %esi,%eax
  801815:	83 ec 0c             	sub    $0xc,%esp
  801818:	53                   	push   %ebx
  801819:	ff 75 d8             	pushl  -0x28(%ebp)
  80181c:	50                   	push   %eax
  80181d:	68 08 52 80 00       	push   $0x805208
  801822:	6a 0c                	push   $0xc
  801824:	e8 de 09 00 00       	call   802207 <cprintf_colored>
  801829:	83 c4 20             	add    $0x20,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80182c:	e8 d1 21 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  801831:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801834:	74 19                	je     80184f <_main+0x161>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801836:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80183d:	83 ec 08             	sub    $0x8,%esp
  801840:	68 a7 52 80 00       	push   $0x8052a7
  801845:	6a 0c                	push   $0xc
  801847:	e8 bb 09 00 00       	call   802207 <cprintf_colored>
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
  80187a:	e8 38 21 00 00       	call   8039b7 <sys_calculate_free_frames>
  80187f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801882:	e8 7b 21 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  801887:	89 45 e0             	mov    %eax,-0x20(%ebp)
	y = smalloc("y", 4, 0);
  80188a:	83 ec 04             	sub    $0x4,%esp
  80188d:	6a 00                	push   $0x0
  80188f:	6a 04                	push   $0x4
  801891:	68 c4 52 80 00       	push   $0x8052c4
  801896:	e8 91 1e 00 00       	call   80372c <smalloc>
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
  8018b8:	68 a4 51 80 00       	push   $0x8051a4
  8018bd:	6a 0c                	push   $0xc
  8018bf:	e8 43 09 00 00       	call   802207 <cprintf_colored>
  8018c4:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8018c7:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8018ce:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8018d1:	e8 e1 20 00 00       	call   8039b7 <sys_calculate_free_frames>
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
  801905:	e8 ad 20 00 00       	call   8039b7 <sys_calculate_free_frames>
  80190a:	29 c3                	sub    %eax,%ebx
  80190c:	89 d8                	mov    %ebx,%eax
  80190e:	ff 75 d8             	pushl  -0x28(%ebp)
  801911:	50                   	push   %eax
  801912:	68 c8 52 80 00       	push   $0x8052c8
  801917:	6a 0c                	push   $0xc
  801919:	e8 e9 08 00 00       	call   802207 <cprintf_colored>
  80191e:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801921:	e8 dc 20 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  801926:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801929:	74 19                	je     801944 <_main+0x256>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  80192b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801932:	83 ec 08             	sub    $0x8,%esp
  801935:	68 a7 52 80 00       	push   $0x8052a7
  80193a:	6a 0c                	push   $0xc
  80193c:	e8 c6 08 00 00       	call   802207 <cprintf_colored>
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
  80196f:	e8 43 20 00 00       	call   8039b7 <sys_calculate_free_frames>
  801974:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801977:	e8 86 20 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  80197c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	z = smalloc("z", 4, 1);
  80197f:	83 ec 04             	sub    $0x4,%esp
  801982:	6a 01                	push   $0x1
  801984:	6a 04                	push   $0x4
  801986:	68 61 53 80 00       	push   $0x805361
  80198b:	e8 9c 1d 00 00       	call   80372c <smalloc>
  801990:	83 c4 10             	add    $0x10,%esp
  801993:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if (z != (uint32*)(pagealloc_start + 2 * PAGE_SIZE)) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  801996:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801999:	05 00 20 00 00       	add    $0x2000,%eax
  80199e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019a1:	74 19                	je     8019bc <_main+0x2ce>
  8019a3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019aa:	83 ec 08             	sub    $0x8,%esp
  8019ad:	68 a4 51 80 00       	push   $0x8051a4
  8019b2:	6a 0c                	push   $0xc
  8019b4:	e8 4e 08 00 00       	call   802207 <cprintf_colored>
  8019b9:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8019bc:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8019c3:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8019c6:	e8 ec 1f 00 00       	call   8039b7 <sys_calculate_free_frames>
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
  8019fa:	e8 b8 1f 00 00       	call   8039b7 <sys_calculate_free_frames>
  8019ff:	29 c3                	sub    %eax,%ebx
  801a01:	89 d8                	mov    %ebx,%eax
  801a03:	ff 75 d8             	pushl  -0x28(%ebp)
  801a06:	50                   	push   %eax
  801a07:	68 c8 52 80 00       	push   $0x8052c8
  801a0c:	6a 0c                	push   $0xc
  801a0e:	e8 f4 07 00 00       	call   802207 <cprintf_colored>
  801a13:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a16:	e8 e7 1f 00 00       	call   803a02 <sys_pf_calculate_allocated_pages>
  801a1b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a1e:	74 19                	je     801a39 <_main+0x34b>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801a20:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a27:	83 ec 08             	sub    $0x8,%esp
  801a2a:	68 a7 52 80 00       	push   $0x8052a7
  801a2f:	6a 0c                	push   $0xc
  801a31:	e8 d1 07 00 00       	call   802207 <cprintf_colored>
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
  801a64:	a1 38 62 94 00       	mov    0x946238,%eax
  801a69:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801a6f:	83 f8 03             	cmp    $0x3,%eax
  801a72:	74 19                	je     801a8d <_main+0x39f>
	{
		is_correct = 0;
  801a74:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801a7b:	83 ec 08             	sub    $0x8,%esp
  801a7e:	68 64 53 80 00       	push   $0x805364
  801a83:	6a 0c                	push   $0xc
  801a85:	e8 7d 07 00 00       	call   802207 <cprintf_colored>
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
  801ab0:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab5:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801abb:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac0:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801ac6:	a1 38 62 94 00       	mov    0x946238,%eax
  801acb:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801ad1:	51                   	push   %ecx
  801ad2:	52                   	push   %edx
  801ad3:	50                   	push   %eax
  801ad4:	68 8f 53 80 00       	push   $0x80538f
  801ad9:	e8 33 20 00 00       	call   803b11 <sys_create_env>
  801ade:	83 c4 10             	add    $0x10,%esp
  801ae1:	89 45 c8             	mov    %eax,-0x38(%ebp)
	id2 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801ae4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae9:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801aef:	a1 38 62 94 00       	mov    0x946238,%eax
  801af4:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801afa:	a1 38 62 94 00       	mov    0x946238,%eax
  801aff:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801b05:	51                   	push   %ecx
  801b06:	52                   	push   %edx
  801b07:	50                   	push   %eax
  801b08:	68 8f 53 80 00       	push   $0x80538f
  801b0d:	e8 ff 1f 00 00       	call   803b11 <sys_create_env>
  801b12:	83 c4 10             	add    $0x10,%esp
  801b15:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	id3 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801b18:	a1 38 62 94 00       	mov    0x946238,%eax
  801b1d:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801b23:	a1 38 62 94 00       	mov    0x946238,%eax
  801b28:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801b2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801b33:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801b39:	51                   	push   %ecx
  801b3a:	52                   	push   %edx
  801b3b:	50                   	push   %eax
  801b3c:	68 8f 53 80 00       	push   $0x80538f
  801b41:	e8 cb 1f 00 00       	call   803b11 <sys_create_env>
  801b46:	83 c4 10             	add    $0x10,%esp
  801b49:	89 45 c0             	mov    %eax,-0x40(%ebp)

	//to check that the slave environments completed successfully
	rsttst();
  801b4c:	e8 d6 20 00 00       	call   803c27 <rsttst>

	sys_run_env(id1);
  801b51:	83 ec 0c             	sub    $0xc,%esp
  801b54:	ff 75 c8             	pushl  -0x38(%ebp)
  801b57:	e8 d3 1f 00 00       	call   803b2f <sys_run_env>
  801b5c:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id2);
  801b5f:	83 ec 0c             	sub    $0xc,%esp
  801b62:	ff 75 c4             	pushl  -0x3c(%ebp)
  801b65:	e8 c5 1f 00 00       	call   803b2f <sys_run_env>
  801b6a:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id3);
  801b6d:	83 ec 0c             	sub    $0xc,%esp
  801b70:	ff 75 c0             	pushl  -0x40(%ebp)
  801b73:	e8 b7 1f 00 00       	call   803b2f <sys_run_env>
  801b78:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environments completed successfully
	while (gettst()!=3) ;// panic("test failed");
  801b7b:	90                   	nop
  801b7c:	e8 20 21 00 00       	call   803ca1 <gettst>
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
  801b9a:	68 9c 53 80 00       	push   $0x80539c
  801b9f:	6a 0c                	push   $0xc
  801ba1:	e8 61 06 00 00       	call   802207 <cprintf_colored>
  801ba6:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801ba9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bad:	74 04                	je     801bb3 <_main+0x4c5>
  801baf:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801bb3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	atomic_cprintf("\n%@Now, attempting to write a ReadOnly variable\n\n\n");
  801bba:	83 ec 0c             	sub    $0xc,%esp
  801bbd:	68 ec 53 80 00       	push   $0x8053ec
  801bc2:	e8 85 06 00 00       	call   80224c <atomic_cprintf>
  801bc7:	83 c4 10             	add    $0x10,%esp

	id1 = sys_create_env("shr2Slave2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  801bca:	a1 38 62 94 00       	mov    0x946238,%eax
  801bcf:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801bd5:	a1 38 62 94 00       	mov    0x946238,%eax
  801bda:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801be0:	a1 38 62 94 00       	mov    0x946238,%eax
  801be5:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801beb:	51                   	push   %ecx
  801bec:	52                   	push   %edx
  801bed:	50                   	push   %eax
  801bee:	68 1f 54 80 00       	push   $0x80541f
  801bf3:	e8 19 1f 00 00       	call   803b11 <sys_create_env>
  801bf8:	83 c4 10             	add    $0x10,%esp
  801bfb:	89 45 c8             	mov    %eax,-0x38(%ebp)

	sys_run_env(id1);
  801bfe:	83 ec 0c             	sub    $0xc,%esp
  801c01:	ff 75 c8             	pushl  -0x38(%ebp)
  801c04:	e8 26 1f 00 00       	call   803b2f <sys_run_env>
  801c09:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environment edits the z variable
	while (gettst() != 4) ;
  801c0c:	90                   	nop
  801c0d:	e8 8f 20 00 00       	call   803ca1 <gettst>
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
  801c2b:	68 9c 53 80 00       	push   $0x80539c
  801c30:	6a 0c                	push   $0xc
  801c32:	e8 d0 05 00 00       	call   802207 <cprintf_colored>
  801c37:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801c3a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c3e:	74 04                	je     801c44 <_main+0x556>
  801c40:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801c44:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	//Signal slave2
	inctst();
  801c4b:	e8 37 20 00 00       	call   803c87 <inctst>

	//to ensure that the slave environment attempt to edit the x variable
	while (gettst()!=6) ;// panic("test failed");
  801c50:	90                   	nop
  801c51:	e8 4b 20 00 00       	call   803ca1 <gettst>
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
  801c6f:	68 9c 53 80 00       	push   $0x80539c
  801c74:	6a 0c                	push   $0xc
  801c76:	e8 8c 05 00 00       	call   802207 <cprintf_colored>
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
  801c95:	68 2c 54 80 00       	push   $0x80542c
  801c9a:	6a 0a                	push   $0xa
  801c9c:	e8 66 05 00 00       	call   802207 <cprintf_colored>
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
  801cb8:	e8 c2 1e 00 00       	call   803b7f <sys_getenvindex>
  801cbd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801cc0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cc3:	89 d0                	mov    %edx,%eax
  801cc5:	c1 e0 03             	shl    $0x3,%eax
  801cc8:	01 d0                	add    %edx,%eax
  801cca:	c1 e0 07             	shl    $0x7,%eax
  801ccd:	29 d0                	sub    %edx,%eax
  801ccf:	c1 e0 02             	shl    $0x2,%eax
  801cd2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801cd7:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801cdc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce1:	8a 40 10             	mov    0x10(%eax),%al
  801ce4:	84 c0                	test   %al,%al
  801ce6:	74 0d                	je     801cf5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801ce8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ced:	83 c0 10             	add    $0x10,%eax
  801cf0:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cf9:	7e 0a                	jle    801d05 <libmain+0x59>
		binaryname = argv[0];
  801cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfe:	8b 00                	mov    (%eax),%eax
  801d00:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801d05:	83 ec 08             	sub    $0x8,%esp
  801d08:	ff 75 0c             	pushl  0xc(%ebp)
  801d0b:	ff 75 08             	pushl  0x8(%ebp)
  801d0e:	e8 db f9 ff ff       	call   8016ee <_main>
  801d13:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801d16:	a1 00 60 80 00       	mov    0x806000,%eax
  801d1b:	85 c0                	test   %eax,%eax
  801d1d:	0f 84 b7 01 00 00    	je     801eda <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801d23:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801d29:	bb b0 55 80 00       	mov    $0x8055b0,%ebx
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
  801d61:	e8 19 20 00 00       	call   803d7f <sys_utilities>
  801d66:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801d69:	e8 99 1b 00 00       	call   803907 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801d6e:	83 ec 0c             	sub    $0xc,%esp
  801d71:	68 8c 54 80 00       	push   $0x80548c
  801d76:	e8 5f 04 00 00       	call   8021da <cprintf>
  801d7b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801d7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d81:	85 c0                	test   %eax,%eax
  801d83:	74 58                	je     801ddd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801d85:	e8 13 20 00 00       	call   803d9d <sys_get_optimal_num_faults>
  801d8a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801d8d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801d93:	bb 14 56 80 00       	mov    $0x805614,%ebx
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
  801dc0:	e8 ba 1f 00 00       	call   803d7f <sys_utilities>
  801dc5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801dc8:	83 ec 08             	sub    $0x8,%esp
  801dcb:	ff 75 dc             	pushl  -0x24(%ebp)
  801dce:	68 b4 54 80 00       	push   $0x8054b4
  801dd3:	e8 02 04 00 00       	call   8021da <cprintf>
  801dd8:	83 c4 10             	add    $0x10,%esp
  801ddb:	eb 59                	jmp    801e36 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801ddd:	a1 38 62 94 00       	mov    0x946238,%eax
  801de2:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  801de8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ded:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  801df3:	83 ec 04             	sub    $0x4,%esp
  801df6:	52                   	push   %edx
  801df7:	50                   	push   %eax
  801df8:	68 d8 54 80 00       	push   $0x8054d8
  801dfd:	e8 d8 03 00 00       	call   8021da <cprintf>
  801e02:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801e05:	a1 38 62 94 00       	mov    0x946238,%eax
  801e0a:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  801e10:	a1 38 62 94 00       	mov    0x946238,%eax
  801e15:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  801e1b:	a1 38 62 94 00       	mov    0x946238,%eax
  801e20:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  801e26:	51                   	push   %ecx
  801e27:	52                   	push   %edx
  801e28:	50                   	push   %eax
  801e29:	68 00 55 80 00       	push   $0x805500
  801e2e:	e8 a7 03 00 00       	call   8021da <cprintf>
  801e33:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  801e36:	a1 38 62 94 00       	mov    0x946238,%eax
  801e3b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801e41:	83 ec 08             	sub    $0x8,%esp
  801e44:	50                   	push   %eax
  801e45:	68 58 55 80 00       	push   $0x805558
  801e4a:	e8 8b 03 00 00       	call   8021da <cprintf>
  801e4f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  801e52:	83 ec 0c             	sub    $0xc,%esp
  801e55:	68 6c 55 80 00       	push   $0x80556c
  801e5a:	e8 7b 03 00 00       	call   8021da <cprintf>
  801e5f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e62:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801e69:	eb 28                	jmp    801e93 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801e6b:	a1 38 62 94 00       	mov    0x946238,%eax
  801e70:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e73:	81 c2 74 04 00 00    	add    $0x474,%edx
  801e79:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801e7c:	83 ec 04             	sub    $0x4,%esp
  801e7f:	50                   	push   %eax
  801e80:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e83:	68 83 55 80 00       	push   $0x805583
  801e88:	e8 4d 03 00 00       	call   8021da <cprintf>
  801e8d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e90:	ff 45 e4             	incl   -0x1c(%ebp)
  801e93:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e97:	7e d2                	jle    801e6b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801e99:	83 ec 0c             	sub    $0xc,%esp
  801e9c:	68 92 55 80 00       	push   $0x805592
  801ea1:	e8 34 03 00 00       	call   8021da <cprintf>
  801ea6:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  801ea9:	a1 38 62 94 00       	mov    0x946238,%eax
  801eae:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  801eb4:	83 ec 08             	sub    $0x8,%esp
  801eb7:	50                   	push   %eax
  801eb8:	68 96 55 80 00       	push   $0x805596
  801ebd:	e8 18 03 00 00       	call   8021da <cprintf>
  801ec2:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ec5:	83 ec 0c             	sub    $0xc,%esp
  801ec8:	68 8c 54 80 00       	push   $0x80548c
  801ecd:	e8 08 03 00 00       	call   8021da <cprintf>
  801ed2:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ed5:	e8 47 1a 00 00       	call   803921 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801eda:	e8 1f 00 00 00       	call   801efe <exit>
}
  801edf:	90                   	nop
  801ee0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ee3:	5b                   	pop    %ebx
  801ee4:	5e                   	pop    %esi
  801ee5:	5f                   	pop    %edi
  801ee6:	5d                   	pop    %ebp
  801ee7:	c3                   	ret    

00801ee8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801ee8:	55                   	push   %ebp
  801ee9:	89 e5                	mov    %esp,%ebp
  801eeb:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801eee:	83 ec 0c             	sub    $0xc,%esp
  801ef1:	6a 00                	push   $0x0
  801ef3:	e8 53 1c 00 00       	call   803b4b <sys_destroy_env>
  801ef8:	83 c4 10             	add    $0x10,%esp
}
  801efb:	90                   	nop
  801efc:	c9                   	leave  
  801efd:	c3                   	ret    

00801efe <exit>:

void
exit(void)
{
  801efe:	55                   	push   %ebp
  801eff:	89 e5                	mov    %esp,%ebp
  801f01:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801f04:	e8 a8 1c 00 00       	call   803bb1 <sys_exit_env>
}
  801f09:	90                   	nop
  801f0a:	c9                   	leave  
  801f0b:	c3                   	ret    

00801f0c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801f0c:	55                   	push   %ebp
  801f0d:	89 e5                	mov    %esp,%ebp
  801f0f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801f12:	8d 45 10             	lea    0x10(%ebp),%eax
  801f15:	83 c0 04             	add    $0x4,%eax
  801f18:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801f1b:	a1 28 63 94 00       	mov    0x946328,%eax
  801f20:	85 c0                	test   %eax,%eax
  801f22:	74 16                	je     801f3a <_panic+0x2e>
		cprintf("%s: ", argv0);
  801f24:	a1 28 63 94 00       	mov    0x946328,%eax
  801f29:	83 ec 08             	sub    $0x8,%esp
  801f2c:	50                   	push   %eax
  801f2d:	68 78 56 80 00       	push   $0x805678
  801f32:	e8 a3 02 00 00       	call   8021da <cprintf>
  801f37:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801f3a:	a1 04 60 80 00       	mov    0x806004,%eax
  801f3f:	83 ec 0c             	sub    $0xc,%esp
  801f42:	ff 75 0c             	pushl  0xc(%ebp)
  801f45:	ff 75 08             	pushl  0x8(%ebp)
  801f48:	50                   	push   %eax
  801f49:	68 80 56 80 00       	push   $0x805680
  801f4e:	6a 74                	push   $0x74
  801f50:	e8 b2 02 00 00       	call   802207 <cprintf_colored>
  801f55:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801f58:	8b 45 10             	mov    0x10(%ebp),%eax
  801f5b:	83 ec 08             	sub    $0x8,%esp
  801f5e:	ff 75 f4             	pushl  -0xc(%ebp)
  801f61:	50                   	push   %eax
  801f62:	e8 04 02 00 00       	call   80216b <vcprintf>
  801f67:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801f6a:	83 ec 08             	sub    $0x8,%esp
  801f6d:	6a 00                	push   $0x0
  801f6f:	68 a8 56 80 00       	push   $0x8056a8
  801f74:	e8 f2 01 00 00       	call   80216b <vcprintf>
  801f79:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801f7c:	e8 7d ff ff ff       	call   801efe <exit>

	// should not return here
	while (1) ;
  801f81:	eb fe                	jmp    801f81 <_panic+0x75>

00801f83 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801f83:	55                   	push   %ebp
  801f84:	89 e5                	mov    %esp,%ebp
  801f86:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801f89:	a1 38 62 94 00       	mov    0x946238,%eax
  801f8e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801f94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f97:	39 c2                	cmp    %eax,%edx
  801f99:	74 14                	je     801faf <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801f9b:	83 ec 04             	sub    $0x4,%esp
  801f9e:	68 ac 56 80 00       	push   $0x8056ac
  801fa3:	6a 26                	push   $0x26
  801fa5:	68 f8 56 80 00       	push   $0x8056f8
  801faa:	e8 5d ff ff ff       	call   801f0c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801faf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801fb6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801fbd:	e9 c5 00 00 00       	jmp    802087 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801fc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcf:	01 d0                	add    %edx,%eax
  801fd1:	8b 00                	mov    (%eax),%eax
  801fd3:	85 c0                	test   %eax,%eax
  801fd5:	75 08                	jne    801fdf <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801fd7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801fda:	e9 a5 00 00 00       	jmp    802084 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801fdf:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fe6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801fed:	eb 69                	jmp    802058 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801fef:	a1 38 62 94 00       	mov    0x946238,%eax
  801ff4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ffa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ffd:	89 d0                	mov    %edx,%eax
  801fff:	01 c0                	add    %eax,%eax
  802001:	01 d0                	add    %edx,%eax
  802003:	c1 e0 03             	shl    $0x3,%eax
  802006:	01 c8                	add    %ecx,%eax
  802008:	8a 40 04             	mov    0x4(%eax),%al
  80200b:	84 c0                	test   %al,%al
  80200d:	75 46                	jne    802055 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80200f:	a1 38 62 94 00       	mov    0x946238,%eax
  802014:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80201a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80201d:	89 d0                	mov    %edx,%eax
  80201f:	01 c0                	add    %eax,%eax
  802021:	01 d0                	add    %edx,%eax
  802023:	c1 e0 03             	shl    $0x3,%eax
  802026:	01 c8                	add    %ecx,%eax
  802028:	8b 00                	mov    (%eax),%eax
  80202a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80202d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802030:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802035:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802037:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80203a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802041:	8b 45 08             	mov    0x8(%ebp),%eax
  802044:	01 c8                	add    %ecx,%eax
  802046:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802048:	39 c2                	cmp    %eax,%edx
  80204a:	75 09                	jne    802055 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80204c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802053:	eb 15                	jmp    80206a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802055:	ff 45 e8             	incl   -0x18(%ebp)
  802058:	a1 38 62 94 00       	mov    0x946238,%eax
  80205d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802063:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802066:	39 c2                	cmp    %eax,%edx
  802068:	77 85                	ja     801fef <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80206a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80206e:	75 14                	jne    802084 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802070:	83 ec 04             	sub    $0x4,%esp
  802073:	68 04 57 80 00       	push   $0x805704
  802078:	6a 3a                	push   $0x3a
  80207a:	68 f8 56 80 00       	push   $0x8056f8
  80207f:	e8 88 fe ff ff       	call   801f0c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802084:	ff 45 f0             	incl   -0x10(%ebp)
  802087:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80208a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80208d:	0f 8c 2f ff ff ff    	jl     801fc2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802093:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80209a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8020a1:	eb 26                	jmp    8020c9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8020a3:	a1 38 62 94 00       	mov    0x946238,%eax
  8020a8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020ae:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8020b1:	89 d0                	mov    %edx,%eax
  8020b3:	01 c0                	add    %eax,%eax
  8020b5:	01 d0                	add    %edx,%eax
  8020b7:	c1 e0 03             	shl    $0x3,%eax
  8020ba:	01 c8                	add    %ecx,%eax
  8020bc:	8a 40 04             	mov    0x4(%eax),%al
  8020bf:	3c 01                	cmp    $0x1,%al
  8020c1:	75 03                	jne    8020c6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8020c3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020c6:	ff 45 e0             	incl   -0x20(%ebp)
  8020c9:	a1 38 62 94 00       	mov    0x946238,%eax
  8020ce:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8020d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d7:	39 c2                	cmp    %eax,%edx
  8020d9:	77 c8                	ja     8020a3 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8020db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020de:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8020e1:	74 14                	je     8020f7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8020e3:	83 ec 04             	sub    $0x4,%esp
  8020e6:	68 58 57 80 00       	push   $0x805758
  8020eb:	6a 44                	push   $0x44
  8020ed:	68 f8 56 80 00       	push   $0x8056f8
  8020f2:	e8 15 fe ff ff       	call   801f0c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8020f7:	90                   	nop
  8020f8:	c9                   	leave  
  8020f9:	c3                   	ret    

008020fa <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8020fa:	55                   	push   %ebp
  8020fb:	89 e5                	mov    %esp,%ebp
  8020fd:	53                   	push   %ebx
  8020fe:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  802101:	8b 45 0c             	mov    0xc(%ebp),%eax
  802104:	8b 00                	mov    (%eax),%eax
  802106:	8d 48 01             	lea    0x1(%eax),%ecx
  802109:	8b 55 0c             	mov    0xc(%ebp),%edx
  80210c:	89 0a                	mov    %ecx,(%edx)
  80210e:	8b 55 08             	mov    0x8(%ebp),%edx
  802111:	88 d1                	mov    %dl,%cl
  802113:	8b 55 0c             	mov    0xc(%ebp),%edx
  802116:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80211a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80211d:	8b 00                	mov    (%eax),%eax
  80211f:	3d ff 00 00 00       	cmp    $0xff,%eax
  802124:	75 30                	jne    802156 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  802126:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  80212c:	a0 40 62 94 00       	mov    0x946240,%al
  802131:	0f b6 c0             	movzbl %al,%eax
  802134:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802137:	8b 09                	mov    (%ecx),%ecx
  802139:	89 cb                	mov    %ecx,%ebx
  80213b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80213e:	83 c1 08             	add    $0x8,%ecx
  802141:	52                   	push   %edx
  802142:	50                   	push   %eax
  802143:	53                   	push   %ebx
  802144:	51                   	push   %ecx
  802145:	e8 79 17 00 00       	call   8038c3 <sys_cputs>
  80214a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80214d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802150:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802156:	8b 45 0c             	mov    0xc(%ebp),%eax
  802159:	8b 40 04             	mov    0x4(%eax),%eax
  80215c:	8d 50 01             	lea    0x1(%eax),%edx
  80215f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802162:	89 50 04             	mov    %edx,0x4(%eax)
}
  802165:	90                   	nop
  802166:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802169:	c9                   	leave  
  80216a:	c3                   	ret    

0080216b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80216b:	55                   	push   %ebp
  80216c:	89 e5                	mov    %esp,%ebp
  80216e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802174:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80217b:	00 00 00 
	b.cnt = 0;
  80217e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802185:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802188:	ff 75 0c             	pushl  0xc(%ebp)
  80218b:	ff 75 08             	pushl  0x8(%ebp)
  80218e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802194:	50                   	push   %eax
  802195:	68 fa 20 80 00       	push   $0x8020fa
  80219a:	e8 5a 02 00 00       	call   8023f9 <vprintfmt>
  80219f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8021a2:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  8021a8:	a0 40 62 94 00       	mov    0x946240,%al
  8021ad:	0f b6 c0             	movzbl %al,%eax
  8021b0:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8021b6:	52                   	push   %edx
  8021b7:	50                   	push   %eax
  8021b8:	51                   	push   %ecx
  8021b9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8021bf:	83 c0 08             	add    $0x8,%eax
  8021c2:	50                   	push   %eax
  8021c3:	e8 fb 16 00 00       	call   8038c3 <sys_cputs>
  8021c8:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8021cb:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  8021d2:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8021d8:	c9                   	leave  
  8021d9:	c3                   	ret    

008021da <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8021da:	55                   	push   %ebp
  8021db:	89 e5                	mov    %esp,%ebp
  8021dd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8021e0:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8021e7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8021ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8021ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f0:	83 ec 08             	sub    $0x8,%esp
  8021f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8021f6:	50                   	push   %eax
  8021f7:	e8 6f ff ff ff       	call   80216b <vcprintf>
  8021fc:	83 c4 10             	add    $0x10,%esp
  8021ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802202:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802205:	c9                   	leave  
  802206:	c3                   	ret    

00802207 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802207:	55                   	push   %ebp
  802208:	89 e5                	mov    %esp,%ebp
  80220a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80220d:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802214:	8b 45 08             	mov    0x8(%ebp),%eax
  802217:	c1 e0 08             	shl    $0x8,%eax
  80221a:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  80221f:	8d 45 0c             	lea    0xc(%ebp),%eax
  802222:	83 c0 04             	add    $0x4,%eax
  802225:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802228:	8b 45 0c             	mov    0xc(%ebp),%eax
  80222b:	83 ec 08             	sub    $0x8,%esp
  80222e:	ff 75 f4             	pushl  -0xc(%ebp)
  802231:	50                   	push   %eax
  802232:	e8 34 ff ff ff       	call   80216b <vcprintf>
  802237:	83 c4 10             	add    $0x10,%esp
  80223a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80223d:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  802244:	07 00 00 

	return cnt;
  802247:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80224a:	c9                   	leave  
  80224b:	c3                   	ret    

0080224c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80224c:	55                   	push   %ebp
  80224d:	89 e5                	mov    %esp,%ebp
  80224f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802252:	e8 b0 16 00 00       	call   803907 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802257:	8d 45 0c             	lea    0xc(%ebp),%eax
  80225a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80225d:	8b 45 08             	mov    0x8(%ebp),%eax
  802260:	83 ec 08             	sub    $0x8,%esp
  802263:	ff 75 f4             	pushl  -0xc(%ebp)
  802266:	50                   	push   %eax
  802267:	e8 ff fe ff ff       	call   80216b <vcprintf>
  80226c:	83 c4 10             	add    $0x10,%esp
  80226f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802272:	e8 aa 16 00 00       	call   803921 <sys_unlock_cons>
	return cnt;
  802277:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80227a:	c9                   	leave  
  80227b:	c3                   	ret    

0080227c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80227c:	55                   	push   %ebp
  80227d:	89 e5                	mov    %esp,%ebp
  80227f:	53                   	push   %ebx
  802280:	83 ec 14             	sub    $0x14,%esp
  802283:	8b 45 10             	mov    0x10(%ebp),%eax
  802286:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802289:	8b 45 14             	mov    0x14(%ebp),%eax
  80228c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80228f:	8b 45 18             	mov    0x18(%ebp),%eax
  802292:	ba 00 00 00 00       	mov    $0x0,%edx
  802297:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80229a:	77 55                	ja     8022f1 <printnum+0x75>
  80229c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80229f:	72 05                	jb     8022a6 <printnum+0x2a>
  8022a1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8022a4:	77 4b                	ja     8022f1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8022a6:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8022a9:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8022ac:	8b 45 18             	mov    0x18(%ebp),%eax
  8022af:	ba 00 00 00 00       	mov    $0x0,%edx
  8022b4:	52                   	push   %edx
  8022b5:	50                   	push   %eax
  8022b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8022b9:	ff 75 f0             	pushl  -0x10(%ebp)
  8022bc:	e8 f7 22 00 00       	call   8045b8 <__udivdi3>
  8022c1:	83 c4 10             	add    $0x10,%esp
  8022c4:	83 ec 04             	sub    $0x4,%esp
  8022c7:	ff 75 20             	pushl  0x20(%ebp)
  8022ca:	53                   	push   %ebx
  8022cb:	ff 75 18             	pushl  0x18(%ebp)
  8022ce:	52                   	push   %edx
  8022cf:	50                   	push   %eax
  8022d0:	ff 75 0c             	pushl  0xc(%ebp)
  8022d3:	ff 75 08             	pushl  0x8(%ebp)
  8022d6:	e8 a1 ff ff ff       	call   80227c <printnum>
  8022db:	83 c4 20             	add    $0x20,%esp
  8022de:	eb 1a                	jmp    8022fa <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8022e0:	83 ec 08             	sub    $0x8,%esp
  8022e3:	ff 75 0c             	pushl  0xc(%ebp)
  8022e6:	ff 75 20             	pushl  0x20(%ebp)
  8022e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ec:	ff d0                	call   *%eax
  8022ee:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8022f1:	ff 4d 1c             	decl   0x1c(%ebp)
  8022f4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8022f8:	7f e6                	jg     8022e0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8022fa:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8022fd:	bb 00 00 00 00       	mov    $0x0,%ebx
  802302:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802305:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802308:	53                   	push   %ebx
  802309:	51                   	push   %ecx
  80230a:	52                   	push   %edx
  80230b:	50                   	push   %eax
  80230c:	e8 b7 23 00 00       	call   8046c8 <__umoddi3>
  802311:	83 c4 10             	add    $0x10,%esp
  802314:	05 d4 59 80 00       	add    $0x8059d4,%eax
  802319:	8a 00                	mov    (%eax),%al
  80231b:	0f be c0             	movsbl %al,%eax
  80231e:	83 ec 08             	sub    $0x8,%esp
  802321:	ff 75 0c             	pushl  0xc(%ebp)
  802324:	50                   	push   %eax
  802325:	8b 45 08             	mov    0x8(%ebp),%eax
  802328:	ff d0                	call   *%eax
  80232a:	83 c4 10             	add    $0x10,%esp
}
  80232d:	90                   	nop
  80232e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802331:	c9                   	leave  
  802332:	c3                   	ret    

00802333 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802333:	55                   	push   %ebp
  802334:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802336:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80233a:	7e 1c                	jle    802358 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80233c:	8b 45 08             	mov    0x8(%ebp),%eax
  80233f:	8b 00                	mov    (%eax),%eax
  802341:	8d 50 08             	lea    0x8(%eax),%edx
  802344:	8b 45 08             	mov    0x8(%ebp),%eax
  802347:	89 10                	mov    %edx,(%eax)
  802349:	8b 45 08             	mov    0x8(%ebp),%eax
  80234c:	8b 00                	mov    (%eax),%eax
  80234e:	83 e8 08             	sub    $0x8,%eax
  802351:	8b 50 04             	mov    0x4(%eax),%edx
  802354:	8b 00                	mov    (%eax),%eax
  802356:	eb 40                	jmp    802398 <getuint+0x65>
	else if (lflag)
  802358:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80235c:	74 1e                	je     80237c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80235e:	8b 45 08             	mov    0x8(%ebp),%eax
  802361:	8b 00                	mov    (%eax),%eax
  802363:	8d 50 04             	lea    0x4(%eax),%edx
  802366:	8b 45 08             	mov    0x8(%ebp),%eax
  802369:	89 10                	mov    %edx,(%eax)
  80236b:	8b 45 08             	mov    0x8(%ebp),%eax
  80236e:	8b 00                	mov    (%eax),%eax
  802370:	83 e8 04             	sub    $0x4,%eax
  802373:	8b 00                	mov    (%eax),%eax
  802375:	ba 00 00 00 00       	mov    $0x0,%edx
  80237a:	eb 1c                	jmp    802398 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80237c:	8b 45 08             	mov    0x8(%ebp),%eax
  80237f:	8b 00                	mov    (%eax),%eax
  802381:	8d 50 04             	lea    0x4(%eax),%edx
  802384:	8b 45 08             	mov    0x8(%ebp),%eax
  802387:	89 10                	mov    %edx,(%eax)
  802389:	8b 45 08             	mov    0x8(%ebp),%eax
  80238c:	8b 00                	mov    (%eax),%eax
  80238e:	83 e8 04             	sub    $0x4,%eax
  802391:	8b 00                	mov    (%eax),%eax
  802393:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802398:	5d                   	pop    %ebp
  802399:	c3                   	ret    

0080239a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80239a:	55                   	push   %ebp
  80239b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80239d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023a1:	7e 1c                	jle    8023bf <getint+0x25>
		return va_arg(*ap, long long);
  8023a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a6:	8b 00                	mov    (%eax),%eax
  8023a8:	8d 50 08             	lea    0x8(%eax),%edx
  8023ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ae:	89 10                	mov    %edx,(%eax)
  8023b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b3:	8b 00                	mov    (%eax),%eax
  8023b5:	83 e8 08             	sub    $0x8,%eax
  8023b8:	8b 50 04             	mov    0x4(%eax),%edx
  8023bb:	8b 00                	mov    (%eax),%eax
  8023bd:	eb 38                	jmp    8023f7 <getint+0x5d>
	else if (lflag)
  8023bf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023c3:	74 1a                	je     8023df <getint+0x45>
		return va_arg(*ap, long);
  8023c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c8:	8b 00                	mov    (%eax),%eax
  8023ca:	8d 50 04             	lea    0x4(%eax),%edx
  8023cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d0:	89 10                	mov    %edx,(%eax)
  8023d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d5:	8b 00                	mov    (%eax),%eax
  8023d7:	83 e8 04             	sub    $0x4,%eax
  8023da:	8b 00                	mov    (%eax),%eax
  8023dc:	99                   	cltd   
  8023dd:	eb 18                	jmp    8023f7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8023df:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e2:	8b 00                	mov    (%eax),%eax
  8023e4:	8d 50 04             	lea    0x4(%eax),%edx
  8023e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ea:	89 10                	mov    %edx,(%eax)
  8023ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ef:	8b 00                	mov    (%eax),%eax
  8023f1:	83 e8 04             	sub    $0x4,%eax
  8023f4:	8b 00                	mov    (%eax),%eax
  8023f6:	99                   	cltd   
}
  8023f7:	5d                   	pop    %ebp
  8023f8:	c3                   	ret    

008023f9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8023f9:	55                   	push   %ebp
  8023fa:	89 e5                	mov    %esp,%ebp
  8023fc:	56                   	push   %esi
  8023fd:	53                   	push   %ebx
  8023fe:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802401:	eb 17                	jmp    80241a <vprintfmt+0x21>
			if (ch == '\0')
  802403:	85 db                	test   %ebx,%ebx
  802405:	0f 84 c1 03 00 00    	je     8027cc <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80240b:	83 ec 08             	sub    $0x8,%esp
  80240e:	ff 75 0c             	pushl  0xc(%ebp)
  802411:	53                   	push   %ebx
  802412:	8b 45 08             	mov    0x8(%ebp),%eax
  802415:	ff d0                	call   *%eax
  802417:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80241a:	8b 45 10             	mov    0x10(%ebp),%eax
  80241d:	8d 50 01             	lea    0x1(%eax),%edx
  802420:	89 55 10             	mov    %edx,0x10(%ebp)
  802423:	8a 00                	mov    (%eax),%al
  802425:	0f b6 d8             	movzbl %al,%ebx
  802428:	83 fb 25             	cmp    $0x25,%ebx
  80242b:	75 d6                	jne    802403 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80242d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802431:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802438:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80243f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802446:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80244d:	8b 45 10             	mov    0x10(%ebp),%eax
  802450:	8d 50 01             	lea    0x1(%eax),%edx
  802453:	89 55 10             	mov    %edx,0x10(%ebp)
  802456:	8a 00                	mov    (%eax),%al
  802458:	0f b6 d8             	movzbl %al,%ebx
  80245b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80245e:	83 f8 5b             	cmp    $0x5b,%eax
  802461:	0f 87 3d 03 00 00    	ja     8027a4 <vprintfmt+0x3ab>
  802467:	8b 04 85 f8 59 80 00 	mov    0x8059f8(,%eax,4),%eax
  80246e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802470:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802474:	eb d7                	jmp    80244d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802476:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80247a:	eb d1                	jmp    80244d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80247c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802483:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802486:	89 d0                	mov    %edx,%eax
  802488:	c1 e0 02             	shl    $0x2,%eax
  80248b:	01 d0                	add    %edx,%eax
  80248d:	01 c0                	add    %eax,%eax
  80248f:	01 d8                	add    %ebx,%eax
  802491:	83 e8 30             	sub    $0x30,%eax
  802494:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802497:	8b 45 10             	mov    0x10(%ebp),%eax
  80249a:	8a 00                	mov    (%eax),%al
  80249c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80249f:	83 fb 2f             	cmp    $0x2f,%ebx
  8024a2:	7e 3e                	jle    8024e2 <vprintfmt+0xe9>
  8024a4:	83 fb 39             	cmp    $0x39,%ebx
  8024a7:	7f 39                	jg     8024e2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8024a9:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8024ac:	eb d5                	jmp    802483 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8024ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8024b1:	83 c0 04             	add    $0x4,%eax
  8024b4:	89 45 14             	mov    %eax,0x14(%ebp)
  8024b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8024ba:	83 e8 04             	sub    $0x4,%eax
  8024bd:	8b 00                	mov    (%eax),%eax
  8024bf:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8024c2:	eb 1f                	jmp    8024e3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8024c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024c8:	79 83                	jns    80244d <vprintfmt+0x54>
				width = 0;
  8024ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8024d1:	e9 77 ff ff ff       	jmp    80244d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8024d6:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8024dd:	e9 6b ff ff ff       	jmp    80244d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8024e2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8024e3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024e7:	0f 89 60 ff ff ff    	jns    80244d <vprintfmt+0x54>
				width = precision, precision = -1;
  8024ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024f3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8024fa:	e9 4e ff ff ff       	jmp    80244d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8024ff:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802502:	e9 46 ff ff ff       	jmp    80244d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802507:	8b 45 14             	mov    0x14(%ebp),%eax
  80250a:	83 c0 04             	add    $0x4,%eax
  80250d:	89 45 14             	mov    %eax,0x14(%ebp)
  802510:	8b 45 14             	mov    0x14(%ebp),%eax
  802513:	83 e8 04             	sub    $0x4,%eax
  802516:	8b 00                	mov    (%eax),%eax
  802518:	83 ec 08             	sub    $0x8,%esp
  80251b:	ff 75 0c             	pushl  0xc(%ebp)
  80251e:	50                   	push   %eax
  80251f:	8b 45 08             	mov    0x8(%ebp),%eax
  802522:	ff d0                	call   *%eax
  802524:	83 c4 10             	add    $0x10,%esp
			break;
  802527:	e9 9b 02 00 00       	jmp    8027c7 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80252c:	8b 45 14             	mov    0x14(%ebp),%eax
  80252f:	83 c0 04             	add    $0x4,%eax
  802532:	89 45 14             	mov    %eax,0x14(%ebp)
  802535:	8b 45 14             	mov    0x14(%ebp),%eax
  802538:	83 e8 04             	sub    $0x4,%eax
  80253b:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80253d:	85 db                	test   %ebx,%ebx
  80253f:	79 02                	jns    802543 <vprintfmt+0x14a>
				err = -err;
  802541:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802543:	83 fb 64             	cmp    $0x64,%ebx
  802546:	7f 0b                	jg     802553 <vprintfmt+0x15a>
  802548:	8b 34 9d 40 58 80 00 	mov    0x805840(,%ebx,4),%esi
  80254f:	85 f6                	test   %esi,%esi
  802551:	75 19                	jne    80256c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802553:	53                   	push   %ebx
  802554:	68 e5 59 80 00       	push   $0x8059e5
  802559:	ff 75 0c             	pushl  0xc(%ebp)
  80255c:	ff 75 08             	pushl  0x8(%ebp)
  80255f:	e8 70 02 00 00       	call   8027d4 <printfmt>
  802564:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802567:	e9 5b 02 00 00       	jmp    8027c7 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80256c:	56                   	push   %esi
  80256d:	68 ee 59 80 00       	push   $0x8059ee
  802572:	ff 75 0c             	pushl  0xc(%ebp)
  802575:	ff 75 08             	pushl  0x8(%ebp)
  802578:	e8 57 02 00 00       	call   8027d4 <printfmt>
  80257d:	83 c4 10             	add    $0x10,%esp
			break;
  802580:	e9 42 02 00 00       	jmp    8027c7 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802585:	8b 45 14             	mov    0x14(%ebp),%eax
  802588:	83 c0 04             	add    $0x4,%eax
  80258b:	89 45 14             	mov    %eax,0x14(%ebp)
  80258e:	8b 45 14             	mov    0x14(%ebp),%eax
  802591:	83 e8 04             	sub    $0x4,%eax
  802594:	8b 30                	mov    (%eax),%esi
  802596:	85 f6                	test   %esi,%esi
  802598:	75 05                	jne    80259f <vprintfmt+0x1a6>
				p = "(null)";
  80259a:	be f1 59 80 00       	mov    $0x8059f1,%esi
			if (width > 0 && padc != '-')
  80259f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025a3:	7e 6d                	jle    802612 <vprintfmt+0x219>
  8025a5:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8025a9:	74 67                	je     802612 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8025ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ae:	83 ec 08             	sub    $0x8,%esp
  8025b1:	50                   	push   %eax
  8025b2:	56                   	push   %esi
  8025b3:	e8 1e 03 00 00       	call   8028d6 <strnlen>
  8025b8:	83 c4 10             	add    $0x10,%esp
  8025bb:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8025be:	eb 16                	jmp    8025d6 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8025c0:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8025c4:	83 ec 08             	sub    $0x8,%esp
  8025c7:	ff 75 0c             	pushl  0xc(%ebp)
  8025ca:	50                   	push   %eax
  8025cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ce:	ff d0                	call   *%eax
  8025d0:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8025d3:	ff 4d e4             	decl   -0x1c(%ebp)
  8025d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025da:	7f e4                	jg     8025c0 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8025dc:	eb 34                	jmp    802612 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8025de:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8025e2:	74 1c                	je     802600 <vprintfmt+0x207>
  8025e4:	83 fb 1f             	cmp    $0x1f,%ebx
  8025e7:	7e 05                	jle    8025ee <vprintfmt+0x1f5>
  8025e9:	83 fb 7e             	cmp    $0x7e,%ebx
  8025ec:	7e 12                	jle    802600 <vprintfmt+0x207>
					putch('?', putdat);
  8025ee:	83 ec 08             	sub    $0x8,%esp
  8025f1:	ff 75 0c             	pushl  0xc(%ebp)
  8025f4:	6a 3f                	push   $0x3f
  8025f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f9:	ff d0                	call   *%eax
  8025fb:	83 c4 10             	add    $0x10,%esp
  8025fe:	eb 0f                	jmp    80260f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  802600:	83 ec 08             	sub    $0x8,%esp
  802603:	ff 75 0c             	pushl  0xc(%ebp)
  802606:	53                   	push   %ebx
  802607:	8b 45 08             	mov    0x8(%ebp),%eax
  80260a:	ff d0                	call   *%eax
  80260c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80260f:	ff 4d e4             	decl   -0x1c(%ebp)
  802612:	89 f0                	mov    %esi,%eax
  802614:	8d 70 01             	lea    0x1(%eax),%esi
  802617:	8a 00                	mov    (%eax),%al
  802619:	0f be d8             	movsbl %al,%ebx
  80261c:	85 db                	test   %ebx,%ebx
  80261e:	74 24                	je     802644 <vprintfmt+0x24b>
  802620:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802624:	78 b8                	js     8025de <vprintfmt+0x1e5>
  802626:	ff 4d e0             	decl   -0x20(%ebp)
  802629:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80262d:	79 af                	jns    8025de <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80262f:	eb 13                	jmp    802644 <vprintfmt+0x24b>
				putch(' ', putdat);
  802631:	83 ec 08             	sub    $0x8,%esp
  802634:	ff 75 0c             	pushl  0xc(%ebp)
  802637:	6a 20                	push   $0x20
  802639:	8b 45 08             	mov    0x8(%ebp),%eax
  80263c:	ff d0                	call   *%eax
  80263e:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802641:	ff 4d e4             	decl   -0x1c(%ebp)
  802644:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802648:	7f e7                	jg     802631 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80264a:	e9 78 01 00 00       	jmp    8027c7 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80264f:	83 ec 08             	sub    $0x8,%esp
  802652:	ff 75 e8             	pushl  -0x18(%ebp)
  802655:	8d 45 14             	lea    0x14(%ebp),%eax
  802658:	50                   	push   %eax
  802659:	e8 3c fd ff ff       	call   80239a <getint>
  80265e:	83 c4 10             	add    $0x10,%esp
  802661:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802664:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802667:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80266a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80266d:	85 d2                	test   %edx,%edx
  80266f:	79 23                	jns    802694 <vprintfmt+0x29b>
				putch('-', putdat);
  802671:	83 ec 08             	sub    $0x8,%esp
  802674:	ff 75 0c             	pushl  0xc(%ebp)
  802677:	6a 2d                	push   $0x2d
  802679:	8b 45 08             	mov    0x8(%ebp),%eax
  80267c:	ff d0                	call   *%eax
  80267e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802681:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802684:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802687:	f7 d8                	neg    %eax
  802689:	83 d2 00             	adc    $0x0,%edx
  80268c:	f7 da                	neg    %edx
  80268e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802691:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802694:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80269b:	e9 bc 00 00 00       	jmp    80275c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8026a0:	83 ec 08             	sub    $0x8,%esp
  8026a3:	ff 75 e8             	pushl  -0x18(%ebp)
  8026a6:	8d 45 14             	lea    0x14(%ebp),%eax
  8026a9:	50                   	push   %eax
  8026aa:	e8 84 fc ff ff       	call   802333 <getuint>
  8026af:	83 c4 10             	add    $0x10,%esp
  8026b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026b5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8026b8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8026bf:	e9 98 00 00 00       	jmp    80275c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8026c4:	83 ec 08             	sub    $0x8,%esp
  8026c7:	ff 75 0c             	pushl  0xc(%ebp)
  8026ca:	6a 58                	push   $0x58
  8026cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cf:	ff d0                	call   *%eax
  8026d1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8026d4:	83 ec 08             	sub    $0x8,%esp
  8026d7:	ff 75 0c             	pushl  0xc(%ebp)
  8026da:	6a 58                	push   $0x58
  8026dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026df:	ff d0                	call   *%eax
  8026e1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8026e4:	83 ec 08             	sub    $0x8,%esp
  8026e7:	ff 75 0c             	pushl  0xc(%ebp)
  8026ea:	6a 58                	push   $0x58
  8026ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ef:	ff d0                	call   *%eax
  8026f1:	83 c4 10             	add    $0x10,%esp
			break;
  8026f4:	e9 ce 00 00 00       	jmp    8027c7 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8026f9:	83 ec 08             	sub    $0x8,%esp
  8026fc:	ff 75 0c             	pushl  0xc(%ebp)
  8026ff:	6a 30                	push   $0x30
  802701:	8b 45 08             	mov    0x8(%ebp),%eax
  802704:	ff d0                	call   *%eax
  802706:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802709:	83 ec 08             	sub    $0x8,%esp
  80270c:	ff 75 0c             	pushl  0xc(%ebp)
  80270f:	6a 78                	push   $0x78
  802711:	8b 45 08             	mov    0x8(%ebp),%eax
  802714:	ff d0                	call   *%eax
  802716:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802719:	8b 45 14             	mov    0x14(%ebp),%eax
  80271c:	83 c0 04             	add    $0x4,%eax
  80271f:	89 45 14             	mov    %eax,0x14(%ebp)
  802722:	8b 45 14             	mov    0x14(%ebp),%eax
  802725:	83 e8 04             	sub    $0x4,%eax
  802728:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80272a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80272d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802734:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80273b:	eb 1f                	jmp    80275c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80273d:	83 ec 08             	sub    $0x8,%esp
  802740:	ff 75 e8             	pushl  -0x18(%ebp)
  802743:	8d 45 14             	lea    0x14(%ebp),%eax
  802746:	50                   	push   %eax
  802747:	e8 e7 fb ff ff       	call   802333 <getuint>
  80274c:	83 c4 10             	add    $0x10,%esp
  80274f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802752:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802755:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80275c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802760:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802763:	83 ec 04             	sub    $0x4,%esp
  802766:	52                   	push   %edx
  802767:	ff 75 e4             	pushl  -0x1c(%ebp)
  80276a:	50                   	push   %eax
  80276b:	ff 75 f4             	pushl  -0xc(%ebp)
  80276e:	ff 75 f0             	pushl  -0x10(%ebp)
  802771:	ff 75 0c             	pushl  0xc(%ebp)
  802774:	ff 75 08             	pushl  0x8(%ebp)
  802777:	e8 00 fb ff ff       	call   80227c <printnum>
  80277c:	83 c4 20             	add    $0x20,%esp
			break;
  80277f:	eb 46                	jmp    8027c7 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802781:	83 ec 08             	sub    $0x8,%esp
  802784:	ff 75 0c             	pushl  0xc(%ebp)
  802787:	53                   	push   %ebx
  802788:	8b 45 08             	mov    0x8(%ebp),%eax
  80278b:	ff d0                	call   *%eax
  80278d:	83 c4 10             	add    $0x10,%esp
			break;
  802790:	eb 35                	jmp    8027c7 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802792:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802799:	eb 2c                	jmp    8027c7 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80279b:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  8027a2:	eb 23                	jmp    8027c7 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8027a4:	83 ec 08             	sub    $0x8,%esp
  8027a7:	ff 75 0c             	pushl  0xc(%ebp)
  8027aa:	6a 25                	push   $0x25
  8027ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8027af:	ff d0                	call   *%eax
  8027b1:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8027b4:	ff 4d 10             	decl   0x10(%ebp)
  8027b7:	eb 03                	jmp    8027bc <vprintfmt+0x3c3>
  8027b9:	ff 4d 10             	decl   0x10(%ebp)
  8027bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8027bf:	48                   	dec    %eax
  8027c0:	8a 00                	mov    (%eax),%al
  8027c2:	3c 25                	cmp    $0x25,%al
  8027c4:	75 f3                	jne    8027b9 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8027c6:	90                   	nop
		}
	}
  8027c7:	e9 35 fc ff ff       	jmp    802401 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8027cc:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8027cd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8027d0:	5b                   	pop    %ebx
  8027d1:	5e                   	pop    %esi
  8027d2:	5d                   	pop    %ebp
  8027d3:	c3                   	ret    

008027d4 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8027d4:	55                   	push   %ebp
  8027d5:	89 e5                	mov    %esp,%ebp
  8027d7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8027da:	8d 45 10             	lea    0x10(%ebp),%eax
  8027dd:	83 c0 04             	add    $0x4,%eax
  8027e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8027e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8027e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8027e9:	50                   	push   %eax
  8027ea:	ff 75 0c             	pushl  0xc(%ebp)
  8027ed:	ff 75 08             	pushl  0x8(%ebp)
  8027f0:	e8 04 fc ff ff       	call   8023f9 <vprintfmt>
  8027f5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8027f8:	90                   	nop
  8027f9:	c9                   	leave  
  8027fa:	c3                   	ret    

008027fb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8027fb:	55                   	push   %ebp
  8027fc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8027fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802801:	8b 40 08             	mov    0x8(%eax),%eax
  802804:	8d 50 01             	lea    0x1(%eax),%edx
  802807:	8b 45 0c             	mov    0xc(%ebp),%eax
  80280a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80280d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802810:	8b 10                	mov    (%eax),%edx
  802812:	8b 45 0c             	mov    0xc(%ebp),%eax
  802815:	8b 40 04             	mov    0x4(%eax),%eax
  802818:	39 c2                	cmp    %eax,%edx
  80281a:	73 12                	jae    80282e <sprintputch+0x33>
		*b->buf++ = ch;
  80281c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80281f:	8b 00                	mov    (%eax),%eax
  802821:	8d 48 01             	lea    0x1(%eax),%ecx
  802824:	8b 55 0c             	mov    0xc(%ebp),%edx
  802827:	89 0a                	mov    %ecx,(%edx)
  802829:	8b 55 08             	mov    0x8(%ebp),%edx
  80282c:	88 10                	mov    %dl,(%eax)
}
  80282e:	90                   	nop
  80282f:	5d                   	pop    %ebp
  802830:	c3                   	ret    

00802831 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802831:	55                   	push   %ebp
  802832:	89 e5                	mov    %esp,%ebp
  802834:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802837:	8b 45 08             	mov    0x8(%ebp),%eax
  80283a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80283d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802840:	8d 50 ff             	lea    -0x1(%eax),%edx
  802843:	8b 45 08             	mov    0x8(%ebp),%eax
  802846:	01 d0                	add    %edx,%eax
  802848:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80284b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802852:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802856:	74 06                	je     80285e <vsnprintf+0x2d>
  802858:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80285c:	7f 07                	jg     802865 <vsnprintf+0x34>
		return -E_INVAL;
  80285e:	b8 03 00 00 00       	mov    $0x3,%eax
  802863:	eb 20                	jmp    802885 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802865:	ff 75 14             	pushl  0x14(%ebp)
  802868:	ff 75 10             	pushl  0x10(%ebp)
  80286b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80286e:	50                   	push   %eax
  80286f:	68 fb 27 80 00       	push   $0x8027fb
  802874:	e8 80 fb ff ff       	call   8023f9 <vprintfmt>
  802879:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80287c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80287f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802882:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802885:	c9                   	leave  
  802886:	c3                   	ret    

00802887 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802887:	55                   	push   %ebp
  802888:	89 e5                	mov    %esp,%ebp
  80288a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80288d:	8d 45 10             	lea    0x10(%ebp),%eax
  802890:	83 c0 04             	add    $0x4,%eax
  802893:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802896:	8b 45 10             	mov    0x10(%ebp),%eax
  802899:	ff 75 f4             	pushl  -0xc(%ebp)
  80289c:	50                   	push   %eax
  80289d:	ff 75 0c             	pushl  0xc(%ebp)
  8028a0:	ff 75 08             	pushl  0x8(%ebp)
  8028a3:	e8 89 ff ff ff       	call   802831 <vsnprintf>
  8028a8:	83 c4 10             	add    $0x10,%esp
  8028ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8028ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8028b1:	c9                   	leave  
  8028b2:	c3                   	ret    

008028b3 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8028b3:	55                   	push   %ebp
  8028b4:	89 e5                	mov    %esp,%ebp
  8028b6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8028b9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8028c0:	eb 06                	jmp    8028c8 <strlen+0x15>
		n++;
  8028c2:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8028c5:	ff 45 08             	incl   0x8(%ebp)
  8028c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cb:	8a 00                	mov    (%eax),%al
  8028cd:	84 c0                	test   %al,%al
  8028cf:	75 f1                	jne    8028c2 <strlen+0xf>
		n++;
	return n;
  8028d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8028d4:	c9                   	leave  
  8028d5:	c3                   	ret    

008028d6 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8028d6:	55                   	push   %ebp
  8028d7:	89 e5                	mov    %esp,%ebp
  8028d9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8028dc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8028e3:	eb 09                	jmp    8028ee <strnlen+0x18>
		n++;
  8028e5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8028e8:	ff 45 08             	incl   0x8(%ebp)
  8028eb:	ff 4d 0c             	decl   0xc(%ebp)
  8028ee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8028f2:	74 09                	je     8028fd <strnlen+0x27>
  8028f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f7:	8a 00                	mov    (%eax),%al
  8028f9:	84 c0                	test   %al,%al
  8028fb:	75 e8                	jne    8028e5 <strnlen+0xf>
		n++;
	return n;
  8028fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802900:	c9                   	leave  
  802901:	c3                   	ret    

00802902 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802902:	55                   	push   %ebp
  802903:	89 e5                	mov    %esp,%ebp
  802905:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802908:	8b 45 08             	mov    0x8(%ebp),%eax
  80290b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80290e:	90                   	nop
  80290f:	8b 45 08             	mov    0x8(%ebp),%eax
  802912:	8d 50 01             	lea    0x1(%eax),%edx
  802915:	89 55 08             	mov    %edx,0x8(%ebp)
  802918:	8b 55 0c             	mov    0xc(%ebp),%edx
  80291b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80291e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802921:	8a 12                	mov    (%edx),%dl
  802923:	88 10                	mov    %dl,(%eax)
  802925:	8a 00                	mov    (%eax),%al
  802927:	84 c0                	test   %al,%al
  802929:	75 e4                	jne    80290f <strcpy+0xd>
		/* do nothing */;
	return ret;
  80292b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80292e:	c9                   	leave  
  80292f:	c3                   	ret    

00802930 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802930:	55                   	push   %ebp
  802931:	89 e5                	mov    %esp,%ebp
  802933:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802936:	8b 45 08             	mov    0x8(%ebp),%eax
  802939:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80293c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802943:	eb 1f                	jmp    802964 <strncpy+0x34>
		*dst++ = *src;
  802945:	8b 45 08             	mov    0x8(%ebp),%eax
  802948:	8d 50 01             	lea    0x1(%eax),%edx
  80294b:	89 55 08             	mov    %edx,0x8(%ebp)
  80294e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802951:	8a 12                	mov    (%edx),%dl
  802953:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802955:	8b 45 0c             	mov    0xc(%ebp),%eax
  802958:	8a 00                	mov    (%eax),%al
  80295a:	84 c0                	test   %al,%al
  80295c:	74 03                	je     802961 <strncpy+0x31>
			src++;
  80295e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802961:	ff 45 fc             	incl   -0x4(%ebp)
  802964:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802967:	3b 45 10             	cmp    0x10(%ebp),%eax
  80296a:	72 d9                	jb     802945 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80296c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80296f:	c9                   	leave  
  802970:	c3                   	ret    

00802971 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802971:	55                   	push   %ebp
  802972:	89 e5                	mov    %esp,%ebp
  802974:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802977:	8b 45 08             	mov    0x8(%ebp),%eax
  80297a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80297d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802981:	74 30                	je     8029b3 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802983:	eb 16                	jmp    80299b <strlcpy+0x2a>
			*dst++ = *src++;
  802985:	8b 45 08             	mov    0x8(%ebp),%eax
  802988:	8d 50 01             	lea    0x1(%eax),%edx
  80298b:	89 55 08             	mov    %edx,0x8(%ebp)
  80298e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802991:	8d 4a 01             	lea    0x1(%edx),%ecx
  802994:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802997:	8a 12                	mov    (%edx),%dl
  802999:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80299b:	ff 4d 10             	decl   0x10(%ebp)
  80299e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029a2:	74 09                	je     8029ad <strlcpy+0x3c>
  8029a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029a7:	8a 00                	mov    (%eax),%al
  8029a9:	84 c0                	test   %al,%al
  8029ab:	75 d8                	jne    802985 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8029ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b0:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8029b3:	8b 55 08             	mov    0x8(%ebp),%edx
  8029b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029b9:	29 c2                	sub    %eax,%edx
  8029bb:	89 d0                	mov    %edx,%eax
}
  8029bd:	c9                   	leave  
  8029be:	c3                   	ret    

008029bf <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8029bf:	55                   	push   %ebp
  8029c0:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8029c2:	eb 06                	jmp    8029ca <strcmp+0xb>
		p++, q++;
  8029c4:	ff 45 08             	incl   0x8(%ebp)
  8029c7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8029ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8029cd:	8a 00                	mov    (%eax),%al
  8029cf:	84 c0                	test   %al,%al
  8029d1:	74 0e                	je     8029e1 <strcmp+0x22>
  8029d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d6:	8a 10                	mov    (%eax),%dl
  8029d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029db:	8a 00                	mov    (%eax),%al
  8029dd:	38 c2                	cmp    %al,%dl
  8029df:	74 e3                	je     8029c4 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8029e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e4:	8a 00                	mov    (%eax),%al
  8029e6:	0f b6 d0             	movzbl %al,%edx
  8029e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029ec:	8a 00                	mov    (%eax),%al
  8029ee:	0f b6 c0             	movzbl %al,%eax
  8029f1:	29 c2                	sub    %eax,%edx
  8029f3:	89 d0                	mov    %edx,%eax
}
  8029f5:	5d                   	pop    %ebp
  8029f6:	c3                   	ret    

008029f7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8029f7:	55                   	push   %ebp
  8029f8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8029fa:	eb 09                	jmp    802a05 <strncmp+0xe>
		n--, p++, q++;
  8029fc:	ff 4d 10             	decl   0x10(%ebp)
  8029ff:	ff 45 08             	incl   0x8(%ebp)
  802a02:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802a05:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a09:	74 17                	je     802a22 <strncmp+0x2b>
  802a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0e:	8a 00                	mov    (%eax),%al
  802a10:	84 c0                	test   %al,%al
  802a12:	74 0e                	je     802a22 <strncmp+0x2b>
  802a14:	8b 45 08             	mov    0x8(%ebp),%eax
  802a17:	8a 10                	mov    (%eax),%dl
  802a19:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1c:	8a 00                	mov    (%eax),%al
  802a1e:	38 c2                	cmp    %al,%dl
  802a20:	74 da                	je     8029fc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802a22:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a26:	75 07                	jne    802a2f <strncmp+0x38>
		return 0;
  802a28:	b8 00 00 00 00       	mov    $0x0,%eax
  802a2d:	eb 14                	jmp    802a43 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802a2f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a32:	8a 00                	mov    (%eax),%al
  802a34:	0f b6 d0             	movzbl %al,%edx
  802a37:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a3a:	8a 00                	mov    (%eax),%al
  802a3c:	0f b6 c0             	movzbl %al,%eax
  802a3f:	29 c2                	sub    %eax,%edx
  802a41:	89 d0                	mov    %edx,%eax
}
  802a43:	5d                   	pop    %ebp
  802a44:	c3                   	ret    

00802a45 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802a45:	55                   	push   %ebp
  802a46:	89 e5                	mov    %esp,%ebp
  802a48:	83 ec 04             	sub    $0x4,%esp
  802a4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a4e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a51:	eb 12                	jmp    802a65 <strchr+0x20>
		if (*s == c)
  802a53:	8b 45 08             	mov    0x8(%ebp),%eax
  802a56:	8a 00                	mov    (%eax),%al
  802a58:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802a5b:	75 05                	jne    802a62 <strchr+0x1d>
			return (char *) s;
  802a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a60:	eb 11                	jmp    802a73 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802a62:	ff 45 08             	incl   0x8(%ebp)
  802a65:	8b 45 08             	mov    0x8(%ebp),%eax
  802a68:	8a 00                	mov    (%eax),%al
  802a6a:	84 c0                	test   %al,%al
  802a6c:	75 e5                	jne    802a53 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802a6e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a73:	c9                   	leave  
  802a74:	c3                   	ret    

00802a75 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802a75:	55                   	push   %ebp
  802a76:	89 e5                	mov    %esp,%ebp
  802a78:	83 ec 04             	sub    $0x4,%esp
  802a7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a7e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a81:	eb 0d                	jmp    802a90 <strfind+0x1b>
		if (*s == c)
  802a83:	8b 45 08             	mov    0x8(%ebp),%eax
  802a86:	8a 00                	mov    (%eax),%al
  802a88:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802a8b:	74 0e                	je     802a9b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802a8d:	ff 45 08             	incl   0x8(%ebp)
  802a90:	8b 45 08             	mov    0x8(%ebp),%eax
  802a93:	8a 00                	mov    (%eax),%al
  802a95:	84 c0                	test   %al,%al
  802a97:	75 ea                	jne    802a83 <strfind+0xe>
  802a99:	eb 01                	jmp    802a9c <strfind+0x27>
		if (*s == c)
			break;
  802a9b:	90                   	nop
	return (char *) s;
  802a9c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a9f:	c9                   	leave  
  802aa0:	c3                   	ret    

00802aa1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802aa1:	55                   	push   %ebp
  802aa2:	89 e5                	mov    %esp,%ebp
  802aa4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  802aaa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802aad:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802ab1:	76 63                	jbe    802b16 <memset+0x75>
		uint64 data_block = c;
  802ab3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab6:	99                   	cltd   
  802ab7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802aba:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802abd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ac3:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802ac7:	c1 e0 08             	shl    $0x8,%eax
  802aca:	09 45 f0             	or     %eax,-0x10(%ebp)
  802acd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802ad0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ad6:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802ada:	c1 e0 10             	shl    $0x10,%eax
  802add:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ae0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802ae3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ae9:	89 c2                	mov    %eax,%edx
  802aeb:	b8 00 00 00 00       	mov    $0x0,%eax
  802af0:	09 45 f0             	or     %eax,-0x10(%ebp)
  802af3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802af6:	eb 18                	jmp    802b10 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802af8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802afb:	8d 41 08             	lea    0x8(%ecx),%eax
  802afe:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b04:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b07:	89 01                	mov    %eax,(%ecx)
  802b09:	89 51 04             	mov    %edx,0x4(%ecx)
  802b0c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802b10:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b14:	77 e2                	ja     802af8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802b16:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b1a:	74 23                	je     802b3f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802b1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b1f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802b22:	eb 0e                	jmp    802b32 <memset+0x91>
			*p8++ = (uint8)c;
  802b24:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b27:	8d 50 01             	lea    0x1(%eax),%edx
  802b2a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b30:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802b32:	8b 45 10             	mov    0x10(%ebp),%eax
  802b35:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b38:	89 55 10             	mov    %edx,0x10(%ebp)
  802b3b:	85 c0                	test   %eax,%eax
  802b3d:	75 e5                	jne    802b24 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802b3f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b42:	c9                   	leave  
  802b43:	c3                   	ret    

00802b44 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802b44:	55                   	push   %ebp
  802b45:	89 e5                	mov    %esp,%ebp
  802b47:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802b4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b4d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802b50:	8b 45 08             	mov    0x8(%ebp),%eax
  802b53:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802b56:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b5a:	76 24                	jbe    802b80 <memcpy+0x3c>
		while(n >= 8){
  802b5c:	eb 1c                	jmp    802b7a <memcpy+0x36>
			*d64 = *s64;
  802b5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b61:	8b 50 04             	mov    0x4(%eax),%edx
  802b64:	8b 00                	mov    (%eax),%eax
  802b66:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b69:	89 01                	mov    %eax,(%ecx)
  802b6b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802b6e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802b72:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802b76:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802b7a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b7e:	77 de                	ja     802b5e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802b80:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b84:	74 31                	je     802bb7 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802b86:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b89:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802b8c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802b92:	eb 16                	jmp    802baa <memcpy+0x66>
			*d8++ = *s8++;
  802b94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b97:	8d 50 01             	lea    0x1(%eax),%edx
  802b9a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802b9d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ba0:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ba3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802ba6:	8a 12                	mov    (%edx),%dl
  802ba8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802baa:	8b 45 10             	mov    0x10(%ebp),%eax
  802bad:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bb0:	89 55 10             	mov    %edx,0x10(%ebp)
  802bb3:	85 c0                	test   %eax,%eax
  802bb5:	75 dd                	jne    802b94 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802bb7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bba:	c9                   	leave  
  802bbb:	c3                   	ret    

00802bbc <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802bbc:	55                   	push   %ebp
  802bbd:	89 e5                	mov    %esp,%ebp
  802bbf:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802bc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bc5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bcb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802bce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bd1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802bd4:	73 50                	jae    802c26 <memmove+0x6a>
  802bd6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bd9:	8b 45 10             	mov    0x10(%ebp),%eax
  802bdc:	01 d0                	add    %edx,%eax
  802bde:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802be1:	76 43                	jbe    802c26 <memmove+0x6a>
		s += n;
  802be3:	8b 45 10             	mov    0x10(%ebp),%eax
  802be6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802be9:	8b 45 10             	mov    0x10(%ebp),%eax
  802bec:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802bef:	eb 10                	jmp    802c01 <memmove+0x45>
			*--d = *--s;
  802bf1:	ff 4d f8             	decl   -0x8(%ebp)
  802bf4:	ff 4d fc             	decl   -0x4(%ebp)
  802bf7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bfa:	8a 10                	mov    (%eax),%dl
  802bfc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bff:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802c01:	8b 45 10             	mov    0x10(%ebp),%eax
  802c04:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c07:	89 55 10             	mov    %edx,0x10(%ebp)
  802c0a:	85 c0                	test   %eax,%eax
  802c0c:	75 e3                	jne    802bf1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802c0e:	eb 23                	jmp    802c33 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802c10:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c13:	8d 50 01             	lea    0x1(%eax),%edx
  802c16:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c19:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c1c:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c1f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802c22:	8a 12                	mov    (%edx),%dl
  802c24:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802c26:	8b 45 10             	mov    0x10(%ebp),%eax
  802c29:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c2c:	89 55 10             	mov    %edx,0x10(%ebp)
  802c2f:	85 c0                	test   %eax,%eax
  802c31:	75 dd                	jne    802c10 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802c33:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c36:	c9                   	leave  
  802c37:	c3                   	ret    

00802c38 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802c38:	55                   	push   %ebp
  802c39:	89 e5                	mov    %esp,%ebp
  802c3b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c41:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802c44:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c47:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802c4a:	eb 2a                	jmp    802c76 <memcmp+0x3e>
		if (*s1 != *s2)
  802c4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c4f:	8a 10                	mov    (%eax),%dl
  802c51:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c54:	8a 00                	mov    (%eax),%al
  802c56:	38 c2                	cmp    %al,%dl
  802c58:	74 16                	je     802c70 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802c5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c5d:	8a 00                	mov    (%eax),%al
  802c5f:	0f b6 d0             	movzbl %al,%edx
  802c62:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c65:	8a 00                	mov    (%eax),%al
  802c67:	0f b6 c0             	movzbl %al,%eax
  802c6a:	29 c2                	sub    %eax,%edx
  802c6c:	89 d0                	mov    %edx,%eax
  802c6e:	eb 18                	jmp    802c88 <memcmp+0x50>
		s1++, s2++;
  802c70:	ff 45 fc             	incl   -0x4(%ebp)
  802c73:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802c76:	8b 45 10             	mov    0x10(%ebp),%eax
  802c79:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c7c:	89 55 10             	mov    %edx,0x10(%ebp)
  802c7f:	85 c0                	test   %eax,%eax
  802c81:	75 c9                	jne    802c4c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802c83:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802c88:	c9                   	leave  
  802c89:	c3                   	ret    

00802c8a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802c8a:	55                   	push   %ebp
  802c8b:	89 e5                	mov    %esp,%ebp
  802c8d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802c90:	8b 55 08             	mov    0x8(%ebp),%edx
  802c93:	8b 45 10             	mov    0x10(%ebp),%eax
  802c96:	01 d0                	add    %edx,%eax
  802c98:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802c9b:	eb 15                	jmp    802cb2 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca0:	8a 00                	mov    (%eax),%al
  802ca2:	0f b6 d0             	movzbl %al,%edx
  802ca5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ca8:	0f b6 c0             	movzbl %al,%eax
  802cab:	39 c2                	cmp    %eax,%edx
  802cad:	74 0d                	je     802cbc <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802caf:	ff 45 08             	incl   0x8(%ebp)
  802cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802cb8:	72 e3                	jb     802c9d <memfind+0x13>
  802cba:	eb 01                	jmp    802cbd <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802cbc:	90                   	nop
	return (void *) s;
  802cbd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cc0:	c9                   	leave  
  802cc1:	c3                   	ret    

00802cc2 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802cc2:	55                   	push   %ebp
  802cc3:	89 e5                	mov    %esp,%ebp
  802cc5:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802cc8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802ccf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cd6:	eb 03                	jmp    802cdb <strtol+0x19>
		s++;
  802cd8:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cde:	8a 00                	mov    (%eax),%al
  802ce0:	3c 20                	cmp    $0x20,%al
  802ce2:	74 f4                	je     802cd8 <strtol+0x16>
  802ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce7:	8a 00                	mov    (%eax),%al
  802ce9:	3c 09                	cmp    $0x9,%al
  802ceb:	74 eb                	je     802cd8 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802ced:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf0:	8a 00                	mov    (%eax),%al
  802cf2:	3c 2b                	cmp    $0x2b,%al
  802cf4:	75 05                	jne    802cfb <strtol+0x39>
		s++;
  802cf6:	ff 45 08             	incl   0x8(%ebp)
  802cf9:	eb 13                	jmp    802d0e <strtol+0x4c>
	else if (*s == '-')
  802cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfe:	8a 00                	mov    (%eax),%al
  802d00:	3c 2d                	cmp    $0x2d,%al
  802d02:	75 0a                	jne    802d0e <strtol+0x4c>
		s++, neg = 1;
  802d04:	ff 45 08             	incl   0x8(%ebp)
  802d07:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802d0e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d12:	74 06                	je     802d1a <strtol+0x58>
  802d14:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802d18:	75 20                	jne    802d3a <strtol+0x78>
  802d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1d:	8a 00                	mov    (%eax),%al
  802d1f:	3c 30                	cmp    $0x30,%al
  802d21:	75 17                	jne    802d3a <strtol+0x78>
  802d23:	8b 45 08             	mov    0x8(%ebp),%eax
  802d26:	40                   	inc    %eax
  802d27:	8a 00                	mov    (%eax),%al
  802d29:	3c 78                	cmp    $0x78,%al
  802d2b:	75 0d                	jne    802d3a <strtol+0x78>
		s += 2, base = 16;
  802d2d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802d31:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802d38:	eb 28                	jmp    802d62 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802d3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d3e:	75 15                	jne    802d55 <strtol+0x93>
  802d40:	8b 45 08             	mov    0x8(%ebp),%eax
  802d43:	8a 00                	mov    (%eax),%al
  802d45:	3c 30                	cmp    $0x30,%al
  802d47:	75 0c                	jne    802d55 <strtol+0x93>
		s++, base = 8;
  802d49:	ff 45 08             	incl   0x8(%ebp)
  802d4c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802d53:	eb 0d                	jmp    802d62 <strtol+0xa0>
	else if (base == 0)
  802d55:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d59:	75 07                	jne    802d62 <strtol+0xa0>
		base = 10;
  802d5b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802d62:	8b 45 08             	mov    0x8(%ebp),%eax
  802d65:	8a 00                	mov    (%eax),%al
  802d67:	3c 2f                	cmp    $0x2f,%al
  802d69:	7e 19                	jle    802d84 <strtol+0xc2>
  802d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d6e:	8a 00                	mov    (%eax),%al
  802d70:	3c 39                	cmp    $0x39,%al
  802d72:	7f 10                	jg     802d84 <strtol+0xc2>
			dig = *s - '0';
  802d74:	8b 45 08             	mov    0x8(%ebp),%eax
  802d77:	8a 00                	mov    (%eax),%al
  802d79:	0f be c0             	movsbl %al,%eax
  802d7c:	83 e8 30             	sub    $0x30,%eax
  802d7f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802d82:	eb 42                	jmp    802dc6 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802d84:	8b 45 08             	mov    0x8(%ebp),%eax
  802d87:	8a 00                	mov    (%eax),%al
  802d89:	3c 60                	cmp    $0x60,%al
  802d8b:	7e 19                	jle    802da6 <strtol+0xe4>
  802d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d90:	8a 00                	mov    (%eax),%al
  802d92:	3c 7a                	cmp    $0x7a,%al
  802d94:	7f 10                	jg     802da6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802d96:	8b 45 08             	mov    0x8(%ebp),%eax
  802d99:	8a 00                	mov    (%eax),%al
  802d9b:	0f be c0             	movsbl %al,%eax
  802d9e:	83 e8 57             	sub    $0x57,%eax
  802da1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802da4:	eb 20                	jmp    802dc6 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802da6:	8b 45 08             	mov    0x8(%ebp),%eax
  802da9:	8a 00                	mov    (%eax),%al
  802dab:	3c 40                	cmp    $0x40,%al
  802dad:	7e 39                	jle    802de8 <strtol+0x126>
  802daf:	8b 45 08             	mov    0x8(%ebp),%eax
  802db2:	8a 00                	mov    (%eax),%al
  802db4:	3c 5a                	cmp    $0x5a,%al
  802db6:	7f 30                	jg     802de8 <strtol+0x126>
			dig = *s - 'A' + 10;
  802db8:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbb:	8a 00                	mov    (%eax),%al
  802dbd:	0f be c0             	movsbl %al,%eax
  802dc0:	83 e8 37             	sub    $0x37,%eax
  802dc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802dc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc9:	3b 45 10             	cmp    0x10(%ebp),%eax
  802dcc:	7d 19                	jge    802de7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802dce:	ff 45 08             	incl   0x8(%ebp)
  802dd1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802dd4:	0f af 45 10          	imul   0x10(%ebp),%eax
  802dd8:	89 c2                	mov    %eax,%edx
  802dda:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ddd:	01 d0                	add    %edx,%eax
  802ddf:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802de2:	e9 7b ff ff ff       	jmp    802d62 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802de7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802de8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802dec:	74 08                	je     802df6 <strtol+0x134>
		*endptr = (char *) s;
  802dee:	8b 45 0c             	mov    0xc(%ebp),%eax
  802df1:	8b 55 08             	mov    0x8(%ebp),%edx
  802df4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802df6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802dfa:	74 07                	je     802e03 <strtol+0x141>
  802dfc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802dff:	f7 d8                	neg    %eax
  802e01:	eb 03                	jmp    802e06 <strtol+0x144>
  802e03:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e06:	c9                   	leave  
  802e07:	c3                   	ret    

00802e08 <ltostr>:

void
ltostr(long value, char *str)
{
  802e08:	55                   	push   %ebp
  802e09:	89 e5                	mov    %esp,%ebp
  802e0b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802e0e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802e15:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802e1c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e20:	79 13                	jns    802e35 <ltostr+0x2d>
	{
		neg = 1;
  802e22:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802e29:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e2c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802e2f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802e32:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802e35:	8b 45 08             	mov    0x8(%ebp),%eax
  802e38:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802e3d:	99                   	cltd   
  802e3e:	f7 f9                	idiv   %ecx
  802e40:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802e43:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e46:	8d 50 01             	lea    0x1(%eax),%edx
  802e49:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802e4c:	89 c2                	mov    %eax,%edx
  802e4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e51:	01 d0                	add    %edx,%eax
  802e53:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e56:	83 c2 30             	add    $0x30,%edx
  802e59:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802e5b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802e5e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802e63:	f7 e9                	imul   %ecx
  802e65:	c1 fa 02             	sar    $0x2,%edx
  802e68:	89 c8                	mov    %ecx,%eax
  802e6a:	c1 f8 1f             	sar    $0x1f,%eax
  802e6d:	29 c2                	sub    %eax,%edx
  802e6f:	89 d0                	mov    %edx,%eax
  802e71:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802e74:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e78:	75 bb                	jne    802e35 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802e7a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802e81:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e84:	48                   	dec    %eax
  802e85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802e88:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802e8c:	74 3d                	je     802ecb <ltostr+0xc3>
		start = 1 ;
  802e8e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802e95:	eb 34                	jmp    802ecb <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802e97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e9d:	01 d0                	add    %edx,%eax
  802e9f:	8a 00                	mov    (%eax),%al
  802ea1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802ea4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eaa:	01 c2                	add    %eax,%edx
  802eac:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802eaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb2:	01 c8                	add    %ecx,%eax
  802eb4:	8a 00                	mov    (%eax),%al
  802eb6:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802eb8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ebb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ebe:	01 c2                	add    %eax,%edx
  802ec0:	8a 45 eb             	mov    -0x15(%ebp),%al
  802ec3:	88 02                	mov    %al,(%edx)
		start++ ;
  802ec5:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ec8:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ecb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ece:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ed1:	7c c4                	jl     802e97 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802ed3:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ed6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ed9:	01 d0                	add    %edx,%eax
  802edb:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ede:	90                   	nop
  802edf:	c9                   	leave  
  802ee0:	c3                   	ret    

00802ee1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ee1:	55                   	push   %ebp
  802ee2:	89 e5                	mov    %esp,%ebp
  802ee4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ee7:	ff 75 08             	pushl  0x8(%ebp)
  802eea:	e8 c4 f9 ff ff       	call   8028b3 <strlen>
  802eef:	83 c4 04             	add    $0x4,%esp
  802ef2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ef5:	ff 75 0c             	pushl  0xc(%ebp)
  802ef8:	e8 b6 f9 ff ff       	call   8028b3 <strlen>
  802efd:	83 c4 04             	add    $0x4,%esp
  802f00:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802f03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802f0a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f11:	eb 17                	jmp    802f2a <strcconcat+0x49>
		final[s] = str1[s] ;
  802f13:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f16:	8b 45 10             	mov    0x10(%ebp),%eax
  802f19:	01 c2                	add    %eax,%edx
  802f1b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f21:	01 c8                	add    %ecx,%eax
  802f23:	8a 00                	mov    (%eax),%al
  802f25:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802f27:	ff 45 fc             	incl   -0x4(%ebp)
  802f2a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f2d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f30:	7c e1                	jl     802f13 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802f32:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802f39:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802f40:	eb 1f                	jmp    802f61 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802f42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f45:	8d 50 01             	lea    0x1(%eax),%edx
  802f48:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802f4b:	89 c2                	mov    %eax,%edx
  802f4d:	8b 45 10             	mov    0x10(%ebp),%eax
  802f50:	01 c2                	add    %eax,%edx
  802f52:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802f55:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f58:	01 c8                	add    %ecx,%eax
  802f5a:	8a 00                	mov    (%eax),%al
  802f5c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802f5e:	ff 45 f8             	incl   -0x8(%ebp)
  802f61:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f64:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f67:	7c d9                	jl     802f42 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802f69:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f6c:	8b 45 10             	mov    0x10(%ebp),%eax
  802f6f:	01 d0                	add    %edx,%eax
  802f71:	c6 00 00             	movb   $0x0,(%eax)
}
  802f74:	90                   	nop
  802f75:	c9                   	leave  
  802f76:	c3                   	ret    

00802f77 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802f77:	55                   	push   %ebp
  802f78:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802f7a:	8b 45 14             	mov    0x14(%ebp),%eax
  802f7d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802f83:	8b 45 14             	mov    0x14(%ebp),%eax
  802f86:	8b 00                	mov    (%eax),%eax
  802f88:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f8f:	8b 45 10             	mov    0x10(%ebp),%eax
  802f92:	01 d0                	add    %edx,%eax
  802f94:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802f9a:	eb 0c                	jmp    802fa8 <strsplit+0x31>
			*string++ = 0;
  802f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f9f:	8d 50 01             	lea    0x1(%eax),%edx
  802fa2:	89 55 08             	mov    %edx,0x8(%ebp)
  802fa5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fab:	8a 00                	mov    (%eax),%al
  802fad:	84 c0                	test   %al,%al
  802faf:	74 18                	je     802fc9 <strsplit+0x52>
  802fb1:	8b 45 08             	mov    0x8(%ebp),%eax
  802fb4:	8a 00                	mov    (%eax),%al
  802fb6:	0f be c0             	movsbl %al,%eax
  802fb9:	50                   	push   %eax
  802fba:	ff 75 0c             	pushl  0xc(%ebp)
  802fbd:	e8 83 fa ff ff       	call   802a45 <strchr>
  802fc2:	83 c4 08             	add    $0x8,%esp
  802fc5:	85 c0                	test   %eax,%eax
  802fc7:	75 d3                	jne    802f9c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802fc9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fcc:	8a 00                	mov    (%eax),%al
  802fce:	84 c0                	test   %al,%al
  802fd0:	74 5a                	je     80302c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802fd2:	8b 45 14             	mov    0x14(%ebp),%eax
  802fd5:	8b 00                	mov    (%eax),%eax
  802fd7:	83 f8 0f             	cmp    $0xf,%eax
  802fda:	75 07                	jne    802fe3 <strsplit+0x6c>
		{
			return 0;
  802fdc:	b8 00 00 00 00       	mov    $0x0,%eax
  802fe1:	eb 66                	jmp    803049 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802fe3:	8b 45 14             	mov    0x14(%ebp),%eax
  802fe6:	8b 00                	mov    (%eax),%eax
  802fe8:	8d 48 01             	lea    0x1(%eax),%ecx
  802feb:	8b 55 14             	mov    0x14(%ebp),%edx
  802fee:	89 0a                	mov    %ecx,(%edx)
  802ff0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ff7:	8b 45 10             	mov    0x10(%ebp),%eax
  802ffa:	01 c2                	add    %eax,%edx
  802ffc:	8b 45 08             	mov    0x8(%ebp),%eax
  802fff:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  803001:	eb 03                	jmp    803006 <strsplit+0x8f>
			string++;
  803003:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  803006:	8b 45 08             	mov    0x8(%ebp),%eax
  803009:	8a 00                	mov    (%eax),%al
  80300b:	84 c0                	test   %al,%al
  80300d:	74 8b                	je     802f9a <strsplit+0x23>
  80300f:	8b 45 08             	mov    0x8(%ebp),%eax
  803012:	8a 00                	mov    (%eax),%al
  803014:	0f be c0             	movsbl %al,%eax
  803017:	50                   	push   %eax
  803018:	ff 75 0c             	pushl  0xc(%ebp)
  80301b:	e8 25 fa ff ff       	call   802a45 <strchr>
  803020:	83 c4 08             	add    $0x8,%esp
  803023:	85 c0                	test   %eax,%eax
  803025:	74 dc                	je     803003 <strsplit+0x8c>
			string++;
	}
  803027:	e9 6e ff ff ff       	jmp    802f9a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80302c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80302d:	8b 45 14             	mov    0x14(%ebp),%eax
  803030:	8b 00                	mov    (%eax),%eax
  803032:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803039:	8b 45 10             	mov    0x10(%ebp),%eax
  80303c:	01 d0                	add    %edx,%eax
  80303e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803044:	b8 01 00 00 00       	mov    $0x1,%eax
}
  803049:	c9                   	leave  
  80304a:	c3                   	ret    

0080304b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80304b:	55                   	push   %ebp
  80304c:	89 e5                	mov    %esp,%ebp
  80304e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  803051:	8b 45 08             	mov    0x8(%ebp),%eax
  803054:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803057:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80305e:	eb 4a                	jmp    8030aa <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  803060:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803063:	8b 45 08             	mov    0x8(%ebp),%eax
  803066:	01 c2                	add    %eax,%edx
  803068:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80306b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80306e:	01 c8                	add    %ecx,%eax
  803070:	8a 00                	mov    (%eax),%al
  803072:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803074:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803077:	8b 45 0c             	mov    0xc(%ebp),%eax
  80307a:	01 d0                	add    %edx,%eax
  80307c:	8a 00                	mov    (%eax),%al
  80307e:	3c 40                	cmp    $0x40,%al
  803080:	7e 25                	jle    8030a7 <str2lower+0x5c>
  803082:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803085:	8b 45 0c             	mov    0xc(%ebp),%eax
  803088:	01 d0                	add    %edx,%eax
  80308a:	8a 00                	mov    (%eax),%al
  80308c:	3c 5a                	cmp    $0x5a,%al
  80308e:	7f 17                	jg     8030a7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803090:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803093:	8b 45 08             	mov    0x8(%ebp),%eax
  803096:	01 d0                	add    %edx,%eax
  803098:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80309b:	8b 55 08             	mov    0x8(%ebp),%edx
  80309e:	01 ca                	add    %ecx,%edx
  8030a0:	8a 12                	mov    (%edx),%dl
  8030a2:	83 c2 20             	add    $0x20,%edx
  8030a5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8030a7:	ff 45 fc             	incl   -0x4(%ebp)
  8030aa:	ff 75 0c             	pushl  0xc(%ebp)
  8030ad:	e8 01 f8 ff ff       	call   8028b3 <strlen>
  8030b2:	83 c4 04             	add    $0x4,%esp
  8030b5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8030b8:	7f a6                	jg     803060 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8030ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8030bd:	c9                   	leave  
  8030be:	c3                   	ret    

008030bf <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8030bf:	55                   	push   %ebp
  8030c0:	89 e5                	mov    %esp,%ebp
  8030c2:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8030c5:	a1 10 60 80 00       	mov    0x806010,%eax
  8030ca:	85 c0                	test   %eax,%eax
  8030cc:	74 2d                	je     8030fb <uheap_init+0x3c>
	{
		buddy_init();
  8030ce:	e8 38 0d 00 00       	call   803e0b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8030d3:	e8 e2 0b 00 00       	call   803cba <sys_get_uheap_strategy>
  8030d8:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  8030dd:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  8030e4:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8030e7:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  8030ee:	00 00 80 
		__firstTimeFlag = 0;
  8030f1:	c7 05 10 60 80 00 00 	movl   $0x0,0x806010
  8030f8:	00 00 00 
	}
}
  8030fb:	90                   	nop
  8030fc:	c9                   	leave  
  8030fd:	c3                   	ret    

008030fe <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8030fe:	55                   	push   %ebp
  8030ff:	89 e5                	mov    %esp,%ebp
  803101:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  803104:	8b 45 08             	mov    0x8(%ebp),%eax
  803107:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80310a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80310d:	05 00 00 00 80       	add    $0x80000000,%eax
  803112:	c1 e8 0c             	shr    $0xc,%eax
  803115:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  803118:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80311b:	c9                   	leave  
  80311c:	c3                   	ret    

0080311d <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80311d:	55                   	push   %ebp
  80311e:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  803120:	8b 45 08             	mov    0x8(%ebp),%eax
  803123:	05 00 00 08 00       	add    $0x80000,%eax
  803128:	c1 e0 0c             	shl    $0xc,%eax
}
  80312b:	5d                   	pop    %ebp
  80312c:	c3                   	ret    

0080312d <uremgap>:

void uremgap(uint32 curgap)
{
  80312d:	55                   	push   %ebp
  80312e:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  803130:	8b 45 08             	mov    0x8(%ebp),%eax
  803133:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80313a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80313f:	74 1d                	je     80315e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  803141:	8b 45 08             	mov    0x8(%ebp),%eax
  803144:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  80314b:	8b 55 08             	mov    0x8(%ebp),%edx
  80314e:	8b 14 95 80 63 a4 00 	mov    0xa46380(,%edx,4),%edx
  803155:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
  80315c:	eb 0f                	jmp    80316d <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80315e:	8b 45 08             	mov    0x8(%ebp),%eax
  803161:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803168:	a3 0c 60 80 00       	mov    %eax,0x80600c

    if (uprev[curgap] != UMAXXING)
  80316d:	8b 45 08             	mov    0x8(%ebp),%eax
  803170:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803177:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80317c:	74 1d                	je     80319b <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80317e:	8b 45 08             	mov    0x8(%ebp),%eax
  803181:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  803188:	8b 55 08             	mov    0x8(%ebp),%edx
  80318b:	8b 14 95 60 63 9c 00 	mov    0x9c6360(,%edx,4),%edx
  803192:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
  803199:	eb 0f                	jmp    8031aa <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80319b:	8b 45 08             	mov    0x8(%ebp),%eax
  80319e:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8031a5:	a3 08 60 80 00       	mov    %eax,0x806008

    unext[curgap] = UMAXXING;
  8031aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ad:	c7 04 85 60 63 9c 00 	movl   $0xa0000000,0x9c6360(,%eax,4)
  8031b4:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8031b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8031bb:	c7 04 85 80 63 a4 00 	movl   $0xa0000000,0xa46380(,%eax,4)
  8031c2:	00 00 00 a0 
}
  8031c6:	90                   	nop
  8031c7:	5d                   	pop    %ebp
  8031c8:	c3                   	ret    

008031c9 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8031c9:	55                   	push   %ebp
  8031ca:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8031cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8031d2:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)

    if (idxafter == UMAXXING)
  8031d9:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8031e0:	75 1a                	jne    8031fc <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8031e2:	8b 15 08 60 80 00    	mov    0x806008,%edx
  8031e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031eb:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
        UFirstGap = curgap;
  8031f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031f5:	a3 08 60 80 00       	mov    %eax,0x806008
  8031fa:	eb 21                	jmp    80321d <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8031fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8031ff:	8b 14 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%edx
  803206:	8b 45 0c             	mov    0xc(%ebp),%eax
  803209:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
        unext[idxafter] = curgap;
  803210:	8b 45 08             	mov    0x8(%ebp),%eax
  803213:	8b 55 0c             	mov    0xc(%ebp),%edx
  803216:	89 14 85 60 63 9c 00 	mov    %edx,0x9c6360(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80321d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803220:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803227:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80322c:	74 16                	je     803244 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80322e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803231:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803238:	8b 55 0c             	mov    0xc(%ebp),%edx
  80323b:	89 14 85 80 63 a4 00 	mov    %edx,0xa46380(,%eax,4)
    else
        ULastGap = curgap;
}
  803242:	eb 08                	jmp    80324c <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  803244:	8b 45 0c             	mov    0xc(%ebp),%eax
  803247:	a3 0c 60 80 00       	mov    %eax,0x80600c
}
  80324c:	90                   	nop
  80324d:	5d                   	pop    %ebp
  80324e:	c3                   	ret    

0080324f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80324f:	55                   	push   %ebp
  803250:	89 e5                	mov    %esp,%ebp
  803252:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  803255:	83 ec 0c             	sub    $0xc,%esp
  803258:	68 00 10 00 00       	push   $0x1000
  80325d:	e8 6a 00 00 00       	call   8032cc <malloc>
  803262:	83 c4 10             	add    $0x10,%esp
  803265:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  803268:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80326c:	75 07                	jne    803275 <create_buddy_space+0x26>
  80326e:	b8 00 00 00 00       	mov    $0x0,%eax
  803273:	eb 22                	jmp    803297 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  803275:	83 ec 0c             	sub    $0xc,%esp
  803278:	ff 75 f4             	pushl  -0xc(%ebp)
  80327b:	e8 7e fe ff ff       	call   8030fe <ugetindex>
  803280:	83 c4 10             	add    $0x10,%esp
  803283:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  803286:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803289:	c7 04 85 a0 63 ac 00 	movl   $0x1,0xac63a0(,%eax,4)
  803290:	01 00 00 00 
	return va;
  803294:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803297:	c9                   	leave  
  803298:	c3                   	ret    

00803299 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803299:	55                   	push   %ebp
  80329a:	89 e5                	mov    %esp,%ebp
  80329c:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80329f:	ff 75 08             	pushl  0x8(%ebp)
  8032a2:	e8 57 fe ff ff       	call   8030fe <ugetindex>
  8032a7:	83 c4 04             	add    $0x4,%esp
  8032aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8032ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b0:	c7 04 85 a0 63 ac 00 	movl   $0x0,0xac63a0(,%eax,4)
  8032b7:	00 00 00 00 
	free(va);
  8032bb:	83 ec 0c             	sub    $0xc,%esp
  8032be:	ff 75 08             	pushl  0x8(%ebp)
  8032c1:	e8 4c 02 00 00       	call   803512 <free>
  8032c6:	83 c4 10             	add    $0x10,%esp
}
  8032c9:	90                   	nop
  8032ca:	c9                   	leave  
  8032cb:	c3                   	ret    

008032cc <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8032cc:	55                   	push   %ebp
  8032cd:	89 e5                	mov    %esp,%ebp
  8032cf:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8032d2:	e8 e8 fd ff ff       	call   8030bf <uheap_init>
	if (size == 0) return NULL ;
  8032d7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8032db:	75 0a                	jne    8032e7 <malloc+0x1b>
  8032dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8032e2:	e9 29 02 00 00       	jmp    803510 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8032e7:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8032ee:	77 13                	ja     803303 <malloc+0x37>
  8032f0:	83 ec 0c             	sub    $0xc,%esp
  8032f3:	ff 75 08             	pushl  0x8(%ebp)
  8032f6:	e8 ca 0b 00 00       	call   803ec5 <alloc_block>
  8032fb:	83 c4 10             	add    $0x10,%esp
  8032fe:	e9 0d 02 00 00       	jmp    803510 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  803303:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80330a:	76 0a                	jbe    803316 <malloc+0x4a>
  80330c:	b8 00 00 00 00       	mov    $0x0,%eax
  803311:	e9 fa 01 00 00       	jmp    803510 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  803316:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80331d:	8b 55 08             	mov    0x8(%ebp),%edx
  803320:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803323:	01 d0                	add    %edx,%eax
  803325:	48                   	dec    %eax
  803326:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803329:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80332c:	ba 00 00 00 00       	mov    $0x0,%edx
  803331:	f7 75 ec             	divl   -0x14(%ebp)
  803334:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803337:	29 d0                	sub    %edx,%eax
  803339:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80333c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  803343:	a1 08 60 80 00       	mov    0x806008,%eax
  803348:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80334b:	eb 4b                	jmp    803398 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80334d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803350:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803357:	3b 45 08             	cmp    0x8(%ebp),%eax
  80335a:	75 08                	jne    803364 <malloc+0x98>
			mx = cur;
  80335c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80335f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  803362:	eb 3d                	jmp    8033a1 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  803364:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80336b:	74 18                	je     803385 <malloc+0xb9>
  80336d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803370:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  803377:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80337a:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803381:	39 c2                	cmp    %eax,%edx
  803383:	73 06                	jae    80338b <malloc+0xbf>
  803385:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803388:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80338b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80338e:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  803395:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803398:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80339f:	75 ac                	jne    80334d <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8033a1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8033a8:	0f 84 a3 00 00 00    	je     803451 <malloc+0x185>
  8033ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b1:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8033b8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8033bb:	0f 86 90 00 00 00    	jbe    803451 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8033c1:	83 ec 0c             	sub    $0xc,%esp
  8033c4:	ff 75 f0             	pushl  -0x10(%ebp)
  8033c7:	e8 51 fd ff ff       	call   80311d <ugetaddr>
  8033cc:	83 c4 10             	add    $0x10,%esp
  8033cf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8033d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033d5:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8033dc:	2b 45 08             	sub    0x8(%ebp),%eax
  8033df:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8033e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8033e5:	c1 e8 0c             	shr    $0xc,%eax
  8033e8:	89 c2                	mov    %eax,%edx
  8033ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ed:	01 d0                	add    %edx,%eax
  8033ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8033f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f5:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8033fc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8033ff:	83 ec 0c             	sub    $0xc,%esp
  803402:	ff 75 f0             	pushl  -0x10(%ebp)
  803405:	e8 23 fd ff ff       	call   80312d <uremgap>
  80340a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80340d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803410:	8b 55 08             	mov    0x8(%ebp),%edx
  803413:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		usz[newadd] = newsz;
  80341a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80341d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803420:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		uaddgap(prv, newadd);
  803427:	83 ec 08             	sub    $0x8,%esp
  80342a:	ff 75 dc             	pushl  -0x24(%ebp)
  80342d:	ff 75 d8             	pushl  -0x28(%ebp)
  803430:	e8 94 fd ff ff       	call   8031c9 <uaddgap>
  803435:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  803438:	83 ec 08             	sub    $0x8,%esp
  80343b:	ff 75 08             	pushl  0x8(%ebp)
  80343e:	ff 75 e4             	pushl  -0x1c(%ebp)
  803441:	e8 a9 09 00 00       	call   803def <sys_allocate_user_mem>
  803446:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  803449:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80344c:	e9 bf 00 00 00       	jmp    803510 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  803451:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  803458:	74 51                	je     8034ab <malloc+0x1df>
  80345a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80345d:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803464:	3b 45 08             	cmp    0x8(%ebp),%eax
  803467:	75 42                	jne    8034ab <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  803469:	83 ec 0c             	sub    $0xc,%esp
  80346c:	ff 75 f0             	pushl  -0x10(%ebp)
  80346f:	e8 a9 fc ff ff       	call   80311d <ugetaddr>
  803474:	83 c4 10             	add    $0x10,%esp
  803477:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80347a:	83 ec 0c             	sub    $0xc,%esp
  80347d:	ff 75 f0             	pushl  -0x10(%ebp)
  803480:	e8 a8 fc ff ff       	call   80312d <uremgap>
  803485:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  803488:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80348b:	8b 55 08             	mov    0x8(%ebp),%edx
  80348e:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		sys_allocate_user_mem(ret, size);
  803495:	83 ec 08             	sub    $0x8,%esp
  803498:	ff 75 08             	pushl  0x8(%ebp)
  80349b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80349e:	e8 4c 09 00 00       	call   803def <sys_allocate_user_mem>
  8034a3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8034a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034a9:	eb 65                	jmp    803510 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8034ab:	a1 54 62 94 00       	mov    0x946254,%eax
  8034b0:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8034b5:	29 c2                	sub    %eax,%edx
  8034b7:	89 d0                	mov    %edx,%eax
  8034b9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8034bc:	73 07                	jae    8034c5 <malloc+0x1f9>
  8034be:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c3:	eb 4b                	jmp    803510 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8034c5:	a1 54 62 94 00       	mov    0x946254,%eax
  8034ca:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8034cd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8034d0:	83 ec 0c             	sub    $0xc,%esp
  8034d3:	50                   	push   %eax
  8034d4:	e8 25 fc ff ff       	call   8030fe <ugetindex>
  8034d9:	83 c4 10             	add    $0x10,%esp
  8034dc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8034df:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034e2:	8b 55 08             	mov    0x8(%ebp),%edx
  8034e5:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		uheapPageAllocBreak += size;
  8034ec:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8034f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f5:	01 d0                	add    %edx,%eax
  8034f7:	a3 54 62 94 00       	mov    %eax,0x946254
		sys_allocate_user_mem(ret, size);
  8034fc:	83 ec 08             	sub    $0x8,%esp
  8034ff:	ff 75 08             	pushl  0x8(%ebp)
  803502:	ff 75 d0             	pushl  -0x30(%ebp)
  803505:	e8 e5 08 00 00       	call   803def <sys_allocate_user_mem>
  80350a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80350d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  803510:	c9                   	leave  
  803511:	c3                   	ret    

00803512 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803512:	55                   	push   %ebp
  803513:	89 e5                	mov    %esp,%ebp
  803515:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  803518:	8b 45 08             	mov    0x8(%ebp),%eax
  80351b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80351e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803521:	85 c0                	test   %eax,%eax
  803523:	0f 89 fd 01 00 00    	jns    803726 <free+0x214>
  803529:	a1 54 62 94 00       	mov    0x946254,%eax
  80352e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  803531:	0f 83 ef 01 00 00    	jae    803726 <free+0x214>
  803537:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80353b:	0f 84 e5 01 00 00    	je     803726 <free+0x214>
	uint32 index = ugetindex((void*)va);
  803541:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803544:	50                   	push   %eax
  803545:	e8 b4 fb ff ff       	call   8030fe <ugetindex>
  80354a:	83 c4 04             	add    $0x4,%esp
  80354d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  803550:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803553:	8b 04 85 a0 63 ac 00 	mov    0xac63a0(,%eax,4),%eax
  80355a:	85 c0                	test   %eax,%eax
  80355c:	74 13                	je     803571 <free+0x5f>
		free_block(virtual_address);
  80355e:	83 ec 0c             	sub    $0xc,%esp
  803561:	ff 75 08             	pushl  0x8(%ebp)
  803564:	e8 12 0e 00 00       	call   80437b <free_block>
  803569:	83 c4 10             	add    $0x10,%esp
		return;
  80356c:	e9 b9 01 00 00       	jmp    80372a <free+0x218>
	}
	uint32 size = usz[index];
  803571:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803574:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80357b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80357e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803581:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  803584:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80358b:	a1 08 60 80 00       	mov    0x806008,%eax
  803590:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803593:	eb 1b                	jmp    8035b0 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  803595:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803598:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80359b:	73 1e                	jae    8035bb <free+0xa9>
  80359d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8035a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8035a6:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8035ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8035b0:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8035b7:	75 dc                	jne    803595 <free+0x83>
  8035b9:	eb 01                	jmp    8035bc <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8035bb:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8035bc:	83 ec 08             	sub    $0x8,%esp
  8035bf:	ff 75 e0             	pushl  -0x20(%ebp)
  8035c2:	ff 75 f0             	pushl  -0x10(%ebp)
  8035c5:	e8 ff fb ff ff       	call   8031c9 <uaddgap>
  8035ca:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8035cd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035d0:	8b 04 85 60 63 9c 00 	mov    0x9c6360(,%eax,4),%eax
  8035d7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8035da:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035dd:	8b 04 85 80 63 a4 00 	mov    0xa46380(,%eax,4),%eax
  8035e4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8035e7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8035ee:	74 55                	je     803645 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8035f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035f3:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8035fa:	c1 e8 0c             	shr    $0xc,%eax
  8035fd:	89 c2                	mov    %eax,%edx
  8035ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803602:	01 d0                	add    %edx,%eax
  803604:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803607:	75 3c                	jne    803645 <free+0x133>
			usz[cur] += usz[nxt];
  803609:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80360c:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  803613:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803616:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80361d:	01 c2                	add    %eax,%edx
  80361f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803622:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			usz[nxt] = 0;
  803629:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80362c:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803633:	00 00 00 00 
			uremgap(nxt);
  803637:	83 ec 0c             	sub    $0xc,%esp
  80363a:	ff 75 dc             	pushl  -0x24(%ebp)
  80363d:	e8 eb fa ff ff       	call   80312d <uremgap>
  803642:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  803645:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80364c:	74 5b                	je     8036a9 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80364e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803651:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803658:	c1 e8 0c             	shr    $0xc,%eax
  80365b:	89 c2                	mov    %eax,%edx
  80365d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803660:	01 d0                	add    %edx,%eax
  803662:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803665:	75 42                	jne    8036a9 <free+0x197>
			usz[prv] += usz[cur];
  803667:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80366a:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  803671:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803674:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80367b:	01 c2                	add    %eax,%edx
  80367d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803680:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			usz[cur] = 0;
  803687:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80368a:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803691:	00 00 00 00 
			uremgap(cur);
  803695:	83 ec 0c             	sub    $0xc,%esp
  803698:	ff 75 e0             	pushl  -0x20(%ebp)
  80369b:	e8 8d fa ff ff       	call   80312d <uremgap>
  8036a0:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8036a3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8036a9:	83 ec 08             	sub    $0x8,%esp
  8036ac:	ff 75 e4             	pushl  -0x1c(%ebp)
  8036af:	ff 75 ec             	pushl  -0x14(%ebp)
  8036b2:	e8 1c 07 00 00       	call   803dd3 <sys_free_user_mem>
  8036b7:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8036ba:	eb 5c                	jmp    803718 <free+0x206>
		uint32 tmp = ULastGap;
  8036bc:	a1 0c 60 80 00       	mov    0x80600c,%eax
  8036c1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8036c4:	83 ec 0c             	sub    $0xc,%esp
  8036c7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8036ca:	e8 4e fa ff ff       	call   80311d <ugetaddr>
  8036cf:	83 c4 10             	add    $0x10,%esp
  8036d2:	89 c2                	mov    %eax,%edx
  8036d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8036d7:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8036de:	01 c2                	add    %eax,%edx
  8036e0:	a1 54 62 94 00       	mov    0x946254,%eax
  8036e5:	39 c2                	cmp    %eax,%edx
  8036e7:	75 40                	jne    803729 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8036e9:	83 ec 0c             	sub    $0xc,%esp
  8036ec:	ff 75 d4             	pushl  -0x2c(%ebp)
  8036ef:	e8 29 fa ff ff       	call   80311d <ugetaddr>
  8036f4:	83 c4 10             	add    $0x10,%esp
  8036f7:	a3 54 62 94 00       	mov    %eax,0x946254
		uremgap(tmp);
  8036fc:	83 ec 0c             	sub    $0xc,%esp
  8036ff:	ff 75 d4             	pushl  -0x2c(%ebp)
  803702:	e8 26 fa ff ff       	call   80312d <uremgap>
  803707:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80370a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80370d:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803714:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  803718:	a1 0c 60 80 00       	mov    0x80600c,%eax
  80371d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  803722:	75 98                	jne    8036bc <free+0x1aa>
  803724:	eb 04                	jmp    80372a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  803726:	90                   	nop
  803727:	eb 01                	jmp    80372a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  803729:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80372a:	c9                   	leave  
  80372b:	c3                   	ret    

0080372c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80372c:	55                   	push   %ebp
  80372d:	89 e5                	mov    %esp,%ebp
  80372f:	83 ec 38             	sub    $0x38,%esp
  803732:	8b 45 10             	mov    0x10(%ebp),%eax
  803735:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803738:	e8 82 f9 ff ff       	call   8030bf <uheap_init>
	if (size == 0) return NULL ;
  80373d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803741:	75 0a                	jne    80374d <smalloc+0x21>
  803743:	b8 00 00 00 00       	mov    $0x0,%eax
  803748:	e9 87 00 00 00       	jmp    8037d4 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80374d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  803754:	8b 55 0c             	mov    0xc(%ebp),%edx
  803757:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80375a:	01 d0                	add    %edx,%eax
  80375c:	48                   	dec    %eax
  80375d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  803760:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803763:	ba 00 00 00 00       	mov    $0x0,%edx
  803768:	f7 75 f4             	divl   -0xc(%ebp)
  80376b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80376e:	29 d0                	sub    %edx,%eax
  803770:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  803773:	83 ec 0c             	sub    $0xc,%esp
  803776:	ff 75 ec             	pushl  -0x14(%ebp)
  803779:	e8 4e fb ff ff       	call   8032cc <malloc>
  80377e:	83 c4 10             	add    $0x10,%esp
  803781:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803784:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803788:	75 07                	jne    803791 <smalloc+0x65>
  80378a:	b8 00 00 00 00       	mov    $0x0,%eax
  80378f:	eb 43                	jmp    8037d4 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  803791:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  803795:	ff 75 e8             	pushl  -0x18(%ebp)
  803798:	50                   	push   %eax
  803799:	ff 75 0c             	pushl  0xc(%ebp)
  80379c:	ff 75 08             	pushl  0x8(%ebp)
  80379f:	e8 eb 02 00 00       	call   803a8f <sys_create_shared_object>
  8037a4:	83 c4 10             	add    $0x10,%esp
  8037a7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8037aa:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8037ae:	74 0c                	je     8037bc <smalloc+0x90>
  8037b0:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8037b4:	74 06                	je     8037bc <smalloc+0x90>
  8037b6:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8037ba:	75 15                	jne    8037d1 <smalloc+0xa5>
		free(va);
  8037bc:	83 ec 0c             	sub    $0xc,%esp
  8037bf:	ff 75 e8             	pushl  -0x18(%ebp)
  8037c2:	e8 4b fd ff ff       	call   803512 <free>
  8037c7:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8037ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8037cf:	eb 03                	jmp    8037d4 <smalloc+0xa8>
	}
	return va;
  8037d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8037d4:	c9                   	leave  
  8037d5:	c3                   	ret    

008037d6 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8037d6:	55                   	push   %ebp
  8037d7:	89 e5                	mov    %esp,%ebp
  8037d9:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8037dc:	e8 de f8 ff ff       	call   8030bf <uheap_init>
	//==============================================================
	int size = 0;
  8037e1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8037e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8037eb:	83 ec 04             	sub    $0x4,%esp
  8037ee:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8037f1:	52                   	push   %edx
  8037f2:	ff 75 0c             	pushl  0xc(%ebp)
  8037f5:	50                   	push   %eax
  8037f6:	e8 be 02 00 00       	call   803ab9 <sys_get_share_info>
  8037fb:	83 c4 10             	add    $0x10,%esp
  8037fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  803801:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  803805:	75 07                	jne    80380e <sget+0x38>
  803807:	b8 00 00 00 00       	mov    $0x0,%eax
  80380c:	eb 6b                	jmp    803879 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80380e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  803815:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803818:	89 c2                	mov    %eax,%edx
  80381a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80381d:	01 d0                	add    %edx,%eax
  80381f:	48                   	dec    %eax
  803820:	89 45 ec             	mov    %eax,-0x14(%ebp)
  803823:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803826:	ba 00 00 00 00       	mov    $0x0,%edx
  80382b:	f7 75 f0             	divl   -0x10(%ebp)
  80382e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803831:	29 d0                	sub    %edx,%eax
  803833:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  803836:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803839:	83 ec 0c             	sub    $0xc,%esp
  80383c:	50                   	push   %eax
  80383d:	e8 8a fa ff ff       	call   8032cc <malloc>
  803842:	83 c4 10             	add    $0x10,%esp
  803845:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  803848:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80384c:	75 07                	jne    803855 <sget+0x7f>
  80384e:	b8 00 00 00 00       	mov    $0x0,%eax
  803853:	eb 24                	jmp    803879 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  803855:	83 ec 08             	sub    $0x8,%esp
  803858:	ff 75 e8             	pushl  -0x18(%ebp)
  80385b:	ff 75 f4             	pushl  -0xc(%ebp)
  80385e:	e8 74 02 00 00       	call   803ad7 <sys_get_shared_object>
  803863:	83 c4 10             	add    $0x10,%esp
  803866:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  803869:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80386d:	75 05                	jne    803874 <sget+0x9e>
  80386f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803872:	eb 05                	jmp    803879 <sget+0xa3>
	else return NULL;
  803874:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803879:	c9                   	leave  
  80387a:	c3                   	ret    

0080387b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80387b:	55                   	push   %ebp
  80387c:	89 e5                	mov    %esp,%ebp
  80387e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803881:	83 ec 04             	sub    $0x4,%esp
  803884:	68 68 5b 80 00       	push   $0x805b68
  803889:	68 10 01 00 00       	push   $0x110
  80388e:	68 8c 5b 80 00       	push   $0x805b8c
  803893:	e8 74 e6 ff ff       	call   801f0c <_panic>

00803898 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803898:	55                   	push   %ebp
  803899:	89 e5                	mov    %esp,%ebp
  80389b:	57                   	push   %edi
  80389c:	56                   	push   %esi
  80389d:	53                   	push   %ebx
  80389e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8038a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8038a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038a7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8038aa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8038ad:	8b 7d 18             	mov    0x18(%ebp),%edi
  8038b0:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8038b3:	cd 30                	int    $0x30
  8038b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8038b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8038bb:	83 c4 10             	add    $0x10,%esp
  8038be:	5b                   	pop    %ebx
  8038bf:	5e                   	pop    %esi
  8038c0:	5f                   	pop    %edi
  8038c1:	5d                   	pop    %ebp
  8038c2:	c3                   	ret    

008038c3 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8038c3:	55                   	push   %ebp
  8038c4:	89 e5                	mov    %esp,%ebp
  8038c6:	83 ec 04             	sub    $0x4,%esp
  8038c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8038cc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8038cf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8038d2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8038d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8038d9:	6a 00                	push   $0x0
  8038db:	51                   	push   %ecx
  8038dc:	52                   	push   %edx
  8038dd:	ff 75 0c             	pushl  0xc(%ebp)
  8038e0:	50                   	push   %eax
  8038e1:	6a 00                	push   $0x0
  8038e3:	e8 b0 ff ff ff       	call   803898 <syscall>
  8038e8:	83 c4 18             	add    $0x18,%esp
}
  8038eb:	90                   	nop
  8038ec:	c9                   	leave  
  8038ed:	c3                   	ret    

008038ee <sys_cgetc>:

int
sys_cgetc(void)
{
  8038ee:	55                   	push   %ebp
  8038ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8038f1:	6a 00                	push   $0x0
  8038f3:	6a 00                	push   $0x0
  8038f5:	6a 00                	push   $0x0
  8038f7:	6a 00                	push   $0x0
  8038f9:	6a 00                	push   $0x0
  8038fb:	6a 02                	push   $0x2
  8038fd:	e8 96 ff ff ff       	call   803898 <syscall>
  803902:	83 c4 18             	add    $0x18,%esp
}
  803905:	c9                   	leave  
  803906:	c3                   	ret    

00803907 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803907:	55                   	push   %ebp
  803908:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80390a:	6a 00                	push   $0x0
  80390c:	6a 00                	push   $0x0
  80390e:	6a 00                	push   $0x0
  803910:	6a 00                	push   $0x0
  803912:	6a 00                	push   $0x0
  803914:	6a 03                	push   $0x3
  803916:	e8 7d ff ff ff       	call   803898 <syscall>
  80391b:	83 c4 18             	add    $0x18,%esp
}
  80391e:	90                   	nop
  80391f:	c9                   	leave  
  803920:	c3                   	ret    

00803921 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803921:	55                   	push   %ebp
  803922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803924:	6a 00                	push   $0x0
  803926:	6a 00                	push   $0x0
  803928:	6a 00                	push   $0x0
  80392a:	6a 00                	push   $0x0
  80392c:	6a 00                	push   $0x0
  80392e:	6a 04                	push   $0x4
  803930:	e8 63 ff ff ff       	call   803898 <syscall>
  803935:	83 c4 18             	add    $0x18,%esp
}
  803938:	90                   	nop
  803939:	c9                   	leave  
  80393a:	c3                   	ret    

0080393b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80393b:	55                   	push   %ebp
  80393c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80393e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803941:	8b 45 08             	mov    0x8(%ebp),%eax
  803944:	6a 00                	push   $0x0
  803946:	6a 00                	push   $0x0
  803948:	6a 00                	push   $0x0
  80394a:	52                   	push   %edx
  80394b:	50                   	push   %eax
  80394c:	6a 08                	push   $0x8
  80394e:	e8 45 ff ff ff       	call   803898 <syscall>
  803953:	83 c4 18             	add    $0x18,%esp
}
  803956:	c9                   	leave  
  803957:	c3                   	ret    

00803958 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803958:	55                   	push   %ebp
  803959:	89 e5                	mov    %esp,%ebp
  80395b:	56                   	push   %esi
  80395c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80395d:	8b 75 18             	mov    0x18(%ebp),%esi
  803960:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803963:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803966:	8b 55 0c             	mov    0xc(%ebp),%edx
  803969:	8b 45 08             	mov    0x8(%ebp),%eax
  80396c:	56                   	push   %esi
  80396d:	53                   	push   %ebx
  80396e:	51                   	push   %ecx
  80396f:	52                   	push   %edx
  803970:	50                   	push   %eax
  803971:	6a 09                	push   $0x9
  803973:	e8 20 ff ff ff       	call   803898 <syscall>
  803978:	83 c4 18             	add    $0x18,%esp
}
  80397b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80397e:	5b                   	pop    %ebx
  80397f:	5e                   	pop    %esi
  803980:	5d                   	pop    %ebp
  803981:	c3                   	ret    

00803982 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803982:	55                   	push   %ebp
  803983:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803985:	6a 00                	push   $0x0
  803987:	6a 00                	push   $0x0
  803989:	6a 00                	push   $0x0
  80398b:	6a 00                	push   $0x0
  80398d:	ff 75 08             	pushl  0x8(%ebp)
  803990:	6a 0a                	push   $0xa
  803992:	e8 01 ff ff ff       	call   803898 <syscall>
  803997:	83 c4 18             	add    $0x18,%esp
}
  80399a:	c9                   	leave  
  80399b:	c3                   	ret    

0080399c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80399c:	55                   	push   %ebp
  80399d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80399f:	6a 00                	push   $0x0
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 00                	push   $0x0
  8039a5:	ff 75 0c             	pushl  0xc(%ebp)
  8039a8:	ff 75 08             	pushl  0x8(%ebp)
  8039ab:	6a 0b                	push   $0xb
  8039ad:	e8 e6 fe ff ff       	call   803898 <syscall>
  8039b2:	83 c4 18             	add    $0x18,%esp
}
  8039b5:	c9                   	leave  
  8039b6:	c3                   	ret    

008039b7 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8039b7:	55                   	push   %ebp
  8039b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8039ba:	6a 00                	push   $0x0
  8039bc:	6a 00                	push   $0x0
  8039be:	6a 00                	push   $0x0
  8039c0:	6a 00                	push   $0x0
  8039c2:	6a 00                	push   $0x0
  8039c4:	6a 0c                	push   $0xc
  8039c6:	e8 cd fe ff ff       	call   803898 <syscall>
  8039cb:	83 c4 18             	add    $0x18,%esp
}
  8039ce:	c9                   	leave  
  8039cf:	c3                   	ret    

008039d0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8039d0:	55                   	push   %ebp
  8039d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8039d3:	6a 00                	push   $0x0
  8039d5:	6a 00                	push   $0x0
  8039d7:	6a 00                	push   $0x0
  8039d9:	6a 00                	push   $0x0
  8039db:	6a 00                	push   $0x0
  8039dd:	6a 0d                	push   $0xd
  8039df:	e8 b4 fe ff ff       	call   803898 <syscall>
  8039e4:	83 c4 18             	add    $0x18,%esp
}
  8039e7:	c9                   	leave  
  8039e8:	c3                   	ret    

008039e9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8039e9:	55                   	push   %ebp
  8039ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8039ec:	6a 00                	push   $0x0
  8039ee:	6a 00                	push   $0x0
  8039f0:	6a 00                	push   $0x0
  8039f2:	6a 00                	push   $0x0
  8039f4:	6a 00                	push   $0x0
  8039f6:	6a 0e                	push   $0xe
  8039f8:	e8 9b fe ff ff       	call   803898 <syscall>
  8039fd:	83 c4 18             	add    $0x18,%esp
}
  803a00:	c9                   	leave  
  803a01:	c3                   	ret    

00803a02 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803a02:	55                   	push   %ebp
  803a03:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803a05:	6a 00                	push   $0x0
  803a07:	6a 00                	push   $0x0
  803a09:	6a 00                	push   $0x0
  803a0b:	6a 00                	push   $0x0
  803a0d:	6a 00                	push   $0x0
  803a0f:	6a 0f                	push   $0xf
  803a11:	e8 82 fe ff ff       	call   803898 <syscall>
  803a16:	83 c4 18             	add    $0x18,%esp
}
  803a19:	c9                   	leave  
  803a1a:	c3                   	ret    

00803a1b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803a1b:	55                   	push   %ebp
  803a1c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803a1e:	6a 00                	push   $0x0
  803a20:	6a 00                	push   $0x0
  803a22:	6a 00                	push   $0x0
  803a24:	6a 00                	push   $0x0
  803a26:	ff 75 08             	pushl  0x8(%ebp)
  803a29:	6a 10                	push   $0x10
  803a2b:	e8 68 fe ff ff       	call   803898 <syscall>
  803a30:	83 c4 18             	add    $0x18,%esp
}
  803a33:	c9                   	leave  
  803a34:	c3                   	ret    

00803a35 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803a35:	55                   	push   %ebp
  803a36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803a38:	6a 00                	push   $0x0
  803a3a:	6a 00                	push   $0x0
  803a3c:	6a 00                	push   $0x0
  803a3e:	6a 00                	push   $0x0
  803a40:	6a 00                	push   $0x0
  803a42:	6a 11                	push   $0x11
  803a44:	e8 4f fe ff ff       	call   803898 <syscall>
  803a49:	83 c4 18             	add    $0x18,%esp
}
  803a4c:	90                   	nop
  803a4d:	c9                   	leave  
  803a4e:	c3                   	ret    

00803a4f <sys_cputc>:

void
sys_cputc(const char c)
{
  803a4f:	55                   	push   %ebp
  803a50:	89 e5                	mov    %esp,%ebp
  803a52:	83 ec 04             	sub    $0x4,%esp
  803a55:	8b 45 08             	mov    0x8(%ebp),%eax
  803a58:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803a5b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803a5f:	6a 00                	push   $0x0
  803a61:	6a 00                	push   $0x0
  803a63:	6a 00                	push   $0x0
  803a65:	6a 00                	push   $0x0
  803a67:	50                   	push   %eax
  803a68:	6a 01                	push   $0x1
  803a6a:	e8 29 fe ff ff       	call   803898 <syscall>
  803a6f:	83 c4 18             	add    $0x18,%esp
}
  803a72:	90                   	nop
  803a73:	c9                   	leave  
  803a74:	c3                   	ret    

00803a75 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803a75:	55                   	push   %ebp
  803a76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803a78:	6a 00                	push   $0x0
  803a7a:	6a 00                	push   $0x0
  803a7c:	6a 00                	push   $0x0
  803a7e:	6a 00                	push   $0x0
  803a80:	6a 00                	push   $0x0
  803a82:	6a 14                	push   $0x14
  803a84:	e8 0f fe ff ff       	call   803898 <syscall>
  803a89:	83 c4 18             	add    $0x18,%esp
}
  803a8c:	90                   	nop
  803a8d:	c9                   	leave  
  803a8e:	c3                   	ret    

00803a8f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803a8f:	55                   	push   %ebp
  803a90:	89 e5                	mov    %esp,%ebp
  803a92:	83 ec 04             	sub    $0x4,%esp
  803a95:	8b 45 10             	mov    0x10(%ebp),%eax
  803a98:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803a9b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a9e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  803aa5:	6a 00                	push   $0x0
  803aa7:	51                   	push   %ecx
  803aa8:	52                   	push   %edx
  803aa9:	ff 75 0c             	pushl  0xc(%ebp)
  803aac:	50                   	push   %eax
  803aad:	6a 15                	push   $0x15
  803aaf:	e8 e4 fd ff ff       	call   803898 <syscall>
  803ab4:	83 c4 18             	add    $0x18,%esp
}
  803ab7:	c9                   	leave  
  803ab8:	c3                   	ret    

00803ab9 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803ab9:	55                   	push   %ebp
  803aba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803abc:	8b 55 10             	mov    0x10(%ebp),%edx
  803abf:	8b 45 0c             	mov    0xc(%ebp),%eax
  803ac2:	6a 00                	push   $0x0
  803ac4:	6a 00                	push   $0x0
  803ac6:	52                   	push   %edx
  803ac7:	50                   	push   %eax
  803ac8:	ff 75 08             	pushl  0x8(%ebp)
  803acb:	6a 16                	push   $0x16
  803acd:	e8 c6 fd ff ff       	call   803898 <syscall>
  803ad2:	83 c4 18             	add    $0x18,%esp
}
  803ad5:	c9                   	leave  
  803ad6:	c3                   	ret    

00803ad7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803ad7:	55                   	push   %ebp
  803ad8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803ada:	8b 55 0c             	mov    0xc(%ebp),%edx
  803add:	8b 45 08             	mov    0x8(%ebp),%eax
  803ae0:	6a 00                	push   $0x0
  803ae2:	6a 00                	push   $0x0
  803ae4:	6a 00                	push   $0x0
  803ae6:	52                   	push   %edx
  803ae7:	50                   	push   %eax
  803ae8:	6a 17                	push   $0x17
  803aea:	e8 a9 fd ff ff       	call   803898 <syscall>
  803aef:	83 c4 18             	add    $0x18,%esp
}
  803af2:	c9                   	leave  
  803af3:	c3                   	ret    

00803af4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803af4:	55                   	push   %ebp
  803af5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803af7:	8b 55 0c             	mov    0xc(%ebp),%edx
  803afa:	8b 45 08             	mov    0x8(%ebp),%eax
  803afd:	6a 00                	push   $0x0
  803aff:	6a 00                	push   $0x0
  803b01:	6a 00                	push   $0x0
  803b03:	52                   	push   %edx
  803b04:	50                   	push   %eax
  803b05:	6a 18                	push   $0x18
  803b07:	e8 8c fd ff ff       	call   803898 <syscall>
  803b0c:	83 c4 18             	add    $0x18,%esp
}
  803b0f:	c9                   	leave  
  803b10:	c3                   	ret    

00803b11 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803b11:	55                   	push   %ebp
  803b12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803b14:	8b 45 08             	mov    0x8(%ebp),%eax
  803b17:	6a 00                	push   $0x0
  803b19:	ff 75 14             	pushl  0x14(%ebp)
  803b1c:	ff 75 10             	pushl  0x10(%ebp)
  803b1f:	ff 75 0c             	pushl  0xc(%ebp)
  803b22:	50                   	push   %eax
  803b23:	6a 19                	push   $0x19
  803b25:	e8 6e fd ff ff       	call   803898 <syscall>
  803b2a:	83 c4 18             	add    $0x18,%esp
}
  803b2d:	c9                   	leave  
  803b2e:	c3                   	ret    

00803b2f <sys_run_env>:

void sys_run_env(int32 envId)
{
  803b2f:	55                   	push   %ebp
  803b30:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803b32:	8b 45 08             	mov    0x8(%ebp),%eax
  803b35:	6a 00                	push   $0x0
  803b37:	6a 00                	push   $0x0
  803b39:	6a 00                	push   $0x0
  803b3b:	6a 00                	push   $0x0
  803b3d:	50                   	push   %eax
  803b3e:	6a 1a                	push   $0x1a
  803b40:	e8 53 fd ff ff       	call   803898 <syscall>
  803b45:	83 c4 18             	add    $0x18,%esp
}
  803b48:	90                   	nop
  803b49:	c9                   	leave  
  803b4a:	c3                   	ret    

00803b4b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803b4b:	55                   	push   %ebp
  803b4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803b4e:	8b 45 08             	mov    0x8(%ebp),%eax
  803b51:	6a 00                	push   $0x0
  803b53:	6a 00                	push   $0x0
  803b55:	6a 00                	push   $0x0
  803b57:	6a 00                	push   $0x0
  803b59:	50                   	push   %eax
  803b5a:	6a 1b                	push   $0x1b
  803b5c:	e8 37 fd ff ff       	call   803898 <syscall>
  803b61:	83 c4 18             	add    $0x18,%esp
}
  803b64:	c9                   	leave  
  803b65:	c3                   	ret    

00803b66 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803b66:	55                   	push   %ebp
  803b67:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803b69:	6a 00                	push   $0x0
  803b6b:	6a 00                	push   $0x0
  803b6d:	6a 00                	push   $0x0
  803b6f:	6a 00                	push   $0x0
  803b71:	6a 00                	push   $0x0
  803b73:	6a 05                	push   $0x5
  803b75:	e8 1e fd ff ff       	call   803898 <syscall>
  803b7a:	83 c4 18             	add    $0x18,%esp
}
  803b7d:	c9                   	leave  
  803b7e:	c3                   	ret    

00803b7f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803b7f:	55                   	push   %ebp
  803b80:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803b82:	6a 00                	push   $0x0
  803b84:	6a 00                	push   $0x0
  803b86:	6a 00                	push   $0x0
  803b88:	6a 00                	push   $0x0
  803b8a:	6a 00                	push   $0x0
  803b8c:	6a 06                	push   $0x6
  803b8e:	e8 05 fd ff ff       	call   803898 <syscall>
  803b93:	83 c4 18             	add    $0x18,%esp
}
  803b96:	c9                   	leave  
  803b97:	c3                   	ret    

00803b98 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803b98:	55                   	push   %ebp
  803b99:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803b9b:	6a 00                	push   $0x0
  803b9d:	6a 00                	push   $0x0
  803b9f:	6a 00                	push   $0x0
  803ba1:	6a 00                	push   $0x0
  803ba3:	6a 00                	push   $0x0
  803ba5:	6a 07                	push   $0x7
  803ba7:	e8 ec fc ff ff       	call   803898 <syscall>
  803bac:	83 c4 18             	add    $0x18,%esp
}
  803baf:	c9                   	leave  
  803bb0:	c3                   	ret    

00803bb1 <sys_exit_env>:


void sys_exit_env(void)
{
  803bb1:	55                   	push   %ebp
  803bb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803bb4:	6a 00                	push   $0x0
  803bb6:	6a 00                	push   $0x0
  803bb8:	6a 00                	push   $0x0
  803bba:	6a 00                	push   $0x0
  803bbc:	6a 00                	push   $0x0
  803bbe:	6a 1c                	push   $0x1c
  803bc0:	e8 d3 fc ff ff       	call   803898 <syscall>
  803bc5:	83 c4 18             	add    $0x18,%esp
}
  803bc8:	90                   	nop
  803bc9:	c9                   	leave  
  803bca:	c3                   	ret    

00803bcb <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803bcb:	55                   	push   %ebp
  803bcc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803bce:	6a 00                	push   $0x0
  803bd0:	6a 00                	push   $0x0
  803bd2:	ff 75 10             	pushl  0x10(%ebp)
  803bd5:	ff 75 0c             	pushl  0xc(%ebp)
  803bd8:	ff 75 08             	pushl  0x8(%ebp)
  803bdb:	6a 13                	push   $0x13
  803bdd:	e8 b6 fc ff ff       	call   803898 <syscall>
  803be2:	83 c4 18             	add    $0x18,%esp
	return ;
  803be5:	90                   	nop
}
  803be6:	c9                   	leave  
  803be7:	c3                   	ret    

00803be8 <sys_rcr2>:
uint32 sys_rcr2()
{
  803be8:	55                   	push   %ebp
  803be9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803beb:	6a 00                	push   $0x0
  803bed:	6a 00                	push   $0x0
  803bef:	6a 00                	push   $0x0
  803bf1:	6a 00                	push   $0x0
  803bf3:	6a 00                	push   $0x0
  803bf5:	6a 1e                	push   $0x1e
  803bf7:	e8 9c fc ff ff       	call   803898 <syscall>
  803bfc:	83 c4 18             	add    $0x18,%esp
}
  803bff:	c9                   	leave  
  803c00:	c3                   	ret    

00803c01 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803c01:	55                   	push   %ebp
  803c02:	89 e5                	mov    %esp,%ebp
  803c04:	83 ec 04             	sub    $0x4,%esp
  803c07:	8b 45 08             	mov    0x8(%ebp),%eax
  803c0a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803c0d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803c11:	6a 00                	push   $0x0
  803c13:	6a 00                	push   $0x0
  803c15:	6a 00                	push   $0x0
  803c17:	6a 00                	push   $0x0
  803c19:	50                   	push   %eax
  803c1a:	6a 1f                	push   $0x1f
  803c1c:	e8 77 fc ff ff       	call   803898 <syscall>
  803c21:	83 c4 18             	add    $0x18,%esp
	return ;
  803c24:	90                   	nop
}
  803c25:	c9                   	leave  
  803c26:	c3                   	ret    

00803c27 <rsttst>:
void rsttst()
{
  803c27:	55                   	push   %ebp
  803c28:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803c2a:	6a 00                	push   $0x0
  803c2c:	6a 00                	push   $0x0
  803c2e:	6a 00                	push   $0x0
  803c30:	6a 00                	push   $0x0
  803c32:	6a 00                	push   $0x0
  803c34:	6a 21                	push   $0x21
  803c36:	e8 5d fc ff ff       	call   803898 <syscall>
  803c3b:	83 c4 18             	add    $0x18,%esp
	return ;
  803c3e:	90                   	nop
}
  803c3f:	c9                   	leave  
  803c40:	c3                   	ret    

00803c41 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803c41:	55                   	push   %ebp
  803c42:	89 e5                	mov    %esp,%ebp
  803c44:	83 ec 04             	sub    $0x4,%esp
  803c47:	8b 45 14             	mov    0x14(%ebp),%eax
  803c4a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803c4d:	8b 55 18             	mov    0x18(%ebp),%edx
  803c50:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803c54:	52                   	push   %edx
  803c55:	50                   	push   %eax
  803c56:	ff 75 10             	pushl  0x10(%ebp)
  803c59:	ff 75 0c             	pushl  0xc(%ebp)
  803c5c:	ff 75 08             	pushl  0x8(%ebp)
  803c5f:	6a 20                	push   $0x20
  803c61:	e8 32 fc ff ff       	call   803898 <syscall>
  803c66:	83 c4 18             	add    $0x18,%esp
	return ;
  803c69:	90                   	nop
}
  803c6a:	c9                   	leave  
  803c6b:	c3                   	ret    

00803c6c <chktst>:
void chktst(uint32 n)
{
  803c6c:	55                   	push   %ebp
  803c6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803c6f:	6a 00                	push   $0x0
  803c71:	6a 00                	push   $0x0
  803c73:	6a 00                	push   $0x0
  803c75:	6a 00                	push   $0x0
  803c77:	ff 75 08             	pushl  0x8(%ebp)
  803c7a:	6a 22                	push   $0x22
  803c7c:	e8 17 fc ff ff       	call   803898 <syscall>
  803c81:	83 c4 18             	add    $0x18,%esp
	return ;
  803c84:	90                   	nop
}
  803c85:	c9                   	leave  
  803c86:	c3                   	ret    

00803c87 <inctst>:

void inctst()
{
  803c87:	55                   	push   %ebp
  803c88:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803c8a:	6a 00                	push   $0x0
  803c8c:	6a 00                	push   $0x0
  803c8e:	6a 00                	push   $0x0
  803c90:	6a 00                	push   $0x0
  803c92:	6a 00                	push   $0x0
  803c94:	6a 23                	push   $0x23
  803c96:	e8 fd fb ff ff       	call   803898 <syscall>
  803c9b:	83 c4 18             	add    $0x18,%esp
	return ;
  803c9e:	90                   	nop
}
  803c9f:	c9                   	leave  
  803ca0:	c3                   	ret    

00803ca1 <gettst>:
uint32 gettst()
{
  803ca1:	55                   	push   %ebp
  803ca2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803ca4:	6a 00                	push   $0x0
  803ca6:	6a 00                	push   $0x0
  803ca8:	6a 00                	push   $0x0
  803caa:	6a 00                	push   $0x0
  803cac:	6a 00                	push   $0x0
  803cae:	6a 24                	push   $0x24
  803cb0:	e8 e3 fb ff ff       	call   803898 <syscall>
  803cb5:	83 c4 18             	add    $0x18,%esp
}
  803cb8:	c9                   	leave  
  803cb9:	c3                   	ret    

00803cba <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803cba:	55                   	push   %ebp
  803cbb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803cbd:	6a 00                	push   $0x0
  803cbf:	6a 00                	push   $0x0
  803cc1:	6a 00                	push   $0x0
  803cc3:	6a 00                	push   $0x0
  803cc5:	6a 00                	push   $0x0
  803cc7:	6a 25                	push   $0x25
  803cc9:	e8 ca fb ff ff       	call   803898 <syscall>
  803cce:	83 c4 18             	add    $0x18,%esp
  803cd1:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803cd6:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803cdb:	c9                   	leave  
  803cdc:	c3                   	ret    

00803cdd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803cdd:	55                   	push   %ebp
  803cde:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  803ce3:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803ce8:	6a 00                	push   $0x0
  803cea:	6a 00                	push   $0x0
  803cec:	6a 00                	push   $0x0
  803cee:	6a 00                	push   $0x0
  803cf0:	ff 75 08             	pushl  0x8(%ebp)
  803cf3:	6a 26                	push   $0x26
  803cf5:	e8 9e fb ff ff       	call   803898 <syscall>
  803cfa:	83 c4 18             	add    $0x18,%esp
	return ;
  803cfd:	90                   	nop
}
  803cfe:	c9                   	leave  
  803cff:	c3                   	ret    

00803d00 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803d00:	55                   	push   %ebp
  803d01:	89 e5                	mov    %esp,%ebp
  803d03:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803d04:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803d07:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803d0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  803d10:	6a 00                	push   $0x0
  803d12:	53                   	push   %ebx
  803d13:	51                   	push   %ecx
  803d14:	52                   	push   %edx
  803d15:	50                   	push   %eax
  803d16:	6a 27                	push   $0x27
  803d18:	e8 7b fb ff ff       	call   803898 <syscall>
  803d1d:	83 c4 18             	add    $0x18,%esp
}
  803d20:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803d23:	c9                   	leave  
  803d24:	c3                   	ret    

00803d25 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803d25:	55                   	push   %ebp
  803d26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803d28:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  803d2e:	6a 00                	push   $0x0
  803d30:	6a 00                	push   $0x0
  803d32:	6a 00                	push   $0x0
  803d34:	52                   	push   %edx
  803d35:	50                   	push   %eax
  803d36:	6a 28                	push   $0x28
  803d38:	e8 5b fb ff ff       	call   803898 <syscall>
  803d3d:	83 c4 18             	add    $0x18,%esp
}
  803d40:	c9                   	leave  
  803d41:	c3                   	ret    

00803d42 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803d42:	55                   	push   %ebp
  803d43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803d45:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803d48:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  803d4e:	6a 00                	push   $0x0
  803d50:	51                   	push   %ecx
  803d51:	ff 75 10             	pushl  0x10(%ebp)
  803d54:	52                   	push   %edx
  803d55:	50                   	push   %eax
  803d56:	6a 29                	push   $0x29
  803d58:	e8 3b fb ff ff       	call   803898 <syscall>
  803d5d:	83 c4 18             	add    $0x18,%esp
}
  803d60:	c9                   	leave  
  803d61:	c3                   	ret    

00803d62 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803d62:	55                   	push   %ebp
  803d63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803d65:	6a 00                	push   $0x0
  803d67:	6a 00                	push   $0x0
  803d69:	ff 75 10             	pushl  0x10(%ebp)
  803d6c:	ff 75 0c             	pushl  0xc(%ebp)
  803d6f:	ff 75 08             	pushl  0x8(%ebp)
  803d72:	6a 12                	push   $0x12
  803d74:	e8 1f fb ff ff       	call   803898 <syscall>
  803d79:	83 c4 18             	add    $0x18,%esp
	return ;
  803d7c:	90                   	nop
}
  803d7d:	c9                   	leave  
  803d7e:	c3                   	ret    

00803d7f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803d7f:	55                   	push   %ebp
  803d80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803d82:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d85:	8b 45 08             	mov    0x8(%ebp),%eax
  803d88:	6a 00                	push   $0x0
  803d8a:	6a 00                	push   $0x0
  803d8c:	6a 00                	push   $0x0
  803d8e:	52                   	push   %edx
  803d8f:	50                   	push   %eax
  803d90:	6a 2a                	push   $0x2a
  803d92:	e8 01 fb ff ff       	call   803898 <syscall>
  803d97:	83 c4 18             	add    $0x18,%esp
	return;
  803d9a:	90                   	nop
}
  803d9b:	c9                   	leave  
  803d9c:	c3                   	ret    

00803d9d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803d9d:	55                   	push   %ebp
  803d9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803da0:	6a 00                	push   $0x0
  803da2:	6a 00                	push   $0x0
  803da4:	6a 00                	push   $0x0
  803da6:	6a 00                	push   $0x0
  803da8:	6a 00                	push   $0x0
  803daa:	6a 2b                	push   $0x2b
  803dac:	e8 e7 fa ff ff       	call   803898 <syscall>
  803db1:	83 c4 18             	add    $0x18,%esp
}
  803db4:	c9                   	leave  
  803db5:	c3                   	ret    

00803db6 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803db6:	55                   	push   %ebp
  803db7:	89 e5                	mov    %esp,%ebp
  803db9:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803dbc:	83 ec 04             	sub    $0x4,%esp
  803dbf:	68 98 5b 80 00       	push   $0x805b98
  803dc4:	68 0a 01 00 00       	push   $0x10a
  803dc9:	68 a8 5b 80 00       	push   $0x805ba8
  803dce:	e8 39 e1 ff ff       	call   801f0c <_panic>

00803dd3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803dd3:	55                   	push   %ebp
  803dd4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803dd6:	6a 00                	push   $0x0
  803dd8:	6a 00                	push   $0x0
  803dda:	6a 00                	push   $0x0
  803ddc:	ff 75 0c             	pushl  0xc(%ebp)
  803ddf:	ff 75 08             	pushl  0x8(%ebp)
  803de2:	6a 33                	push   $0x33
  803de4:	e8 af fa ff ff       	call   803898 <syscall>
  803de9:	83 c4 18             	add    $0x18,%esp
	return;
  803dec:	90                   	nop
}
  803ded:	c9                   	leave  
  803dee:	c3                   	ret    

00803def <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803def:	55                   	push   %ebp
  803df0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803df2:	6a 00                	push   $0x0
  803df4:	6a 00                	push   $0x0
  803df6:	6a 00                	push   $0x0
  803df8:	ff 75 0c             	pushl  0xc(%ebp)
  803dfb:	ff 75 08             	pushl  0x8(%ebp)
  803dfe:	6a 34                	push   $0x34
  803e00:	e8 93 fa ff ff       	call   803898 <syscall>
  803e05:	83 c4 18             	add    $0x18,%esp
	return ;
  803e08:	90                   	nop
}
  803e09:	c9                   	leave  
  803e0a:	c3                   	ret    

00803e0b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803e0b:	55                   	push   %ebp
  803e0c:	89 e5                	mov    %esp,%ebp
  803e0e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803e11:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803e18:	eb 36                	jmp    803e50 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803e1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e1d:	c1 e0 04             	shl    $0x4,%eax
  803e20:	05 60 62 94 00       	add    $0x946260,%eax
  803e25:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803e2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e2e:	c1 e0 04             	shl    $0x4,%eax
  803e31:	05 64 62 94 00       	add    $0x946264,%eax
  803e36:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803e3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e3f:	c1 e0 04             	shl    $0x4,%eax
  803e42:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e47:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803e4d:	ff 45 fc             	incl   -0x4(%ebp)
  803e50:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803e54:	7e c4                	jle    803e1a <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803e56:	90                   	nop
  803e57:	c9                   	leave  
  803e58:	c3                   	ret    

00803e59 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803e59:	55                   	push   %ebp
  803e5a:	89 e5                	mov    %esp,%ebp
  803e5c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e5f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803e66:	eb 24                	jmp    803e8c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803e68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e6b:	c1 e0 04             	shl    $0x4,%eax
  803e6e:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e73:	8b 00                	mov    (%eax),%eax
  803e75:	83 ec 04             	sub    $0x4,%esp
  803e78:	50                   	push   %eax
  803e79:	ff 75 f4             	pushl  -0xc(%ebp)
  803e7c:	68 b8 5b 80 00       	push   $0x805bb8
  803e81:	e8 54 e3 ff ff       	call   8021da <cprintf>
  803e86:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803e89:	ff 45 f4             	incl   -0xc(%ebp)
  803e8c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803e90:	7e d6                	jle    803e68 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803e92:	90                   	nop
  803e93:	c9                   	leave  
  803e94:	c3                   	ret    

00803e95 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803e95:	55                   	push   %ebp
  803e96:	89 e5                	mov    %esp,%ebp
  803e98:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  803e9e:	83 e8 0a             	sub    $0xa,%eax
  803ea1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803ea4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ea7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803eaa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803ead:	8a 00                	mov    (%eax),%al
  803eaf:	0f b6 c0             	movzbl %al,%eax
  803eb2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803eb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803eb8:	ba 01 00 00 00       	mov    $0x1,%edx
  803ebd:	88 c1                	mov    %al,%cl
  803ebf:	d3 e2                	shl    %cl,%edx
  803ec1:	89 d0                	mov    %edx,%eax

}
  803ec3:	c9                   	leave  
  803ec4:	c3                   	ret    

00803ec5 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803ec5:	55                   	push   %ebp
  803ec6:	89 e5                	mov    %esp,%ebp
  803ec8:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  803ecb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803ecf:	75 0a                	jne    803edb <alloc_block+0x16>
  803ed1:	b8 00 00 00 00       	mov    $0x0,%eax
  803ed6:	e9 9e 04 00 00       	jmp    804379 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  803edb:	8b 45 08             	mov    0x8(%ebp),%eax
  803ede:	83 c0 0a             	add    $0xa,%eax
  803ee1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803ee4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803eeb:	eb 1e                	jmp    803f0b <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  803eed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ef0:	ba 01 00 00 00       	mov    $0x1,%edx
  803ef5:	88 c1                	mov    %al,%cl
  803ef7:	d3 e2                	shl    %cl,%edx
  803ef9:	89 d0                	mov    %edx,%eax
  803efb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  803efe:	72 08                	jb     803f08 <alloc_block+0x43>
			level=i;
  803f00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f03:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803f06:	eb 09                	jmp    803f11 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  803f08:	ff 45 f0             	incl   -0x10(%ebp)
  803f0b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803f0f:	7e dc                	jle    803eed <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  803f11:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803f18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f1b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803f1e:	eb 23                	jmp    803f43 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  803f20:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f23:	c1 e0 04             	shl    $0x4,%eax
  803f26:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f2b:	8b 00                	mov    (%eax),%eax
  803f2d:	85 c0                	test   %eax,%eax
  803f2f:	74 0f                	je     803f40 <alloc_block+0x7b>
			found = 1;
  803f31:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803f38:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f3b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  803f3e:	eb 09                	jmp    803f49 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  803f40:	ff 45 e4             	incl   -0x1c(%ebp)
  803f43:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803f47:	7e d7                	jle    803f20 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803f49:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803f4d:	0f 85 4e 03 00 00    	jne    8042a1 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803f53:	e8 f7 f2 ff ff       	call   80324f <create_buddy_space>
  803f58:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803f5b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803f5f:	75 0a                	jne    803f6b <alloc_block+0xa6>
  803f61:	b8 00 00 00 00       	mov    $0x0,%eax
  803f66:	e9 0e 04 00 00       	jmp    804379 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803f6b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f6e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  803f71:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f74:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803f77:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803f7a:	05 00 08 00 00       	add    $0x800,%eax
  803f7f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  803f82:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803f85:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803f88:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f8b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  803f8f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f92:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803f95:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f98:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803f9c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803f9f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  803fa2:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803fa6:	75 14                	jne    803fbc <alloc_block+0xf7>
  803fa8:	83 ec 04             	sub    $0x4,%esp
  803fab:	68 c8 5b 80 00       	push   $0x805bc8
  803fb0:	6a 5a                	push   $0x5a
  803fb2:	68 eb 5b 80 00       	push   $0x805beb
  803fb7:	e8 50 df ff ff       	call   801f0c <_panic>
  803fbc:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803fc2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fc5:	89 50 02             	mov    %edx,0x2(%eax)
  803fc8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fcb:	8b 40 02             	mov    0x2(%eax),%eax
  803fce:	85 c0                	test   %eax,%eax
  803fd0:	74 0d                	je     803fdf <alloc_block+0x11a>
  803fd2:	a1 10 63 94 00       	mov    0x946310,%eax
  803fd7:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803fda:	89 50 06             	mov    %edx,0x6(%eax)
  803fdd:	eb 08                	jmp    803fe7 <alloc_block+0x122>
  803fdf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fe2:	a3 14 63 94 00       	mov    %eax,0x946314
  803fe7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fea:	a3 10 63 94 00       	mov    %eax,0x946310
  803fef:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ff2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ff9:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803ffe:	40                   	inc    %eax
  803fff:	a3 1c 63 94 00       	mov    %eax,0x94631c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  804004:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804008:	75 14                	jne    80401e <alloc_block+0x159>
  80400a:	83 ec 04             	sub    $0x4,%esp
  80400d:	68 c8 5b 80 00       	push   $0x805bc8
  804012:	6a 5b                	push   $0x5b
  804014:	68 eb 5b 80 00       	push   $0x805beb
  804019:	e8 ee de ff ff       	call   801f0c <_panic>
  80401e:	8b 15 10 63 94 00    	mov    0x946310,%edx
  804024:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804027:	89 50 02             	mov    %edx,0x2(%eax)
  80402a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80402d:	8b 40 02             	mov    0x2(%eax),%eax
  804030:	85 c0                	test   %eax,%eax
  804032:	74 0d                	je     804041 <alloc_block+0x17c>
  804034:	a1 10 63 94 00       	mov    0x946310,%eax
  804039:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80403c:	89 50 06             	mov    %edx,0x6(%eax)
  80403f:	eb 08                	jmp    804049 <alloc_block+0x184>
  804041:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804044:	a3 14 63 94 00       	mov    %eax,0x946314
  804049:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80404c:	a3 10 63 94 00       	mov    %eax,0x946310
  804051:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804054:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80405b:	a1 1c 63 94 00       	mov    0x94631c,%eax
  804060:	40                   	inc    %eax
  804061:	a3 1c 63 94 00       	mov    %eax,0x94631c
		first_free_level=BUDDY_UPPER_LEVEL;
  804066:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80406d:	e9 2f 02 00 00       	jmp    8042a1 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  804072:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804075:	c1 e0 04             	shl    $0x4,%eax
  804078:	05 60 62 94 00       	add    $0x946260,%eax
  80407d:	8b 00                	mov    (%eax),%eax
  80407f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  804082:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  804086:	75 14                	jne    80409c <alloc_block+0x1d7>
  804088:	83 ec 04             	sub    $0x4,%esp
  80408b:	68 03 5c 80 00       	push   $0x805c03
  804090:	6a 62                	push   $0x62
  804092:	68 eb 5b 80 00       	push   $0x805beb
  804097:	e8 70 de ff ff       	call   801f0c <_panic>
  80409c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80409f:	8b 40 02             	mov    0x2(%eax),%eax
  8040a2:	85 c0                	test   %eax,%eax
  8040a4:	74 11                	je     8040b7 <alloc_block+0x1f2>
  8040a6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040a9:	8b 40 02             	mov    0x2(%eax),%eax
  8040ac:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8040af:	8b 52 06             	mov    0x6(%edx),%edx
  8040b2:	89 50 06             	mov    %edx,0x6(%eax)
  8040b5:	eb 14                	jmp    8040cb <alloc_block+0x206>
  8040b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040ba:	8b 40 06             	mov    0x6(%eax),%eax
  8040bd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8040c0:	c1 e2 04             	shl    $0x4,%edx
  8040c3:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8040c9:	89 02                	mov    %eax,(%edx)
  8040cb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040ce:	8b 40 06             	mov    0x6(%eax),%eax
  8040d1:	85 c0                	test   %eax,%eax
  8040d3:	74 11                	je     8040e6 <alloc_block+0x221>
  8040d5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040d8:	8b 40 06             	mov    0x6(%eax),%eax
  8040db:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8040de:	8b 52 02             	mov    0x2(%edx),%edx
  8040e1:	89 50 02             	mov    %edx,0x2(%eax)
  8040e4:	eb 14                	jmp    8040fa <alloc_block+0x235>
  8040e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040e9:	8b 40 02             	mov    0x2(%eax),%eax
  8040ec:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8040ef:	c1 e2 04             	shl    $0x4,%edx
  8040f2:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8040f8:	89 02                	mov    %eax,(%edx)
  8040fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8040fd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804104:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804107:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80410e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804111:	c1 e0 04             	shl    $0x4,%eax
  804114:	05 6c 62 94 00       	add    $0x94626c,%eax
  804119:	8b 00                	mov    (%eax),%eax
  80411b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80411e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804121:	c1 e0 04             	shl    $0x4,%eax
  804124:	05 6c 62 94 00       	add    $0x94626c,%eax
  804129:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80412b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80412e:	48                   	dec    %eax
  80412f:	ba 01 00 00 00       	mov    $0x1,%edx
  804134:	88 c1                	mov    %al,%cl
  804136:	d3 e2                	shl    %cl,%edx
  804138:	89 d0                	mov    %edx,%eax
  80413a:	89 c2                	mov    %eax,%edx
  80413c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80413f:	31 d0                	xor    %edx,%eax
  804141:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  804144:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804147:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80414a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80414d:	8d 50 ff             	lea    -0x1(%eax),%edx
  804150:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804153:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  804155:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804158:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80415c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80415f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  804163:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804166:	8d 50 ff             	lea    -0x1(%eax),%edx
  804169:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80416c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80416e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  804172:	75 14                	jne    804188 <alloc_block+0x2c3>
  804174:	83 ec 04             	sub    $0x4,%esp
  804177:	68 c8 5b 80 00       	push   $0x805bc8
  80417c:	6a 69                	push   $0x69
  80417e:	68 eb 5b 80 00       	push   $0x805beb
  804183:	e8 84 dd ff ff       	call   801f0c <_panic>
  804188:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80418b:	48                   	dec    %eax
  80418c:	c1 e0 04             	shl    $0x4,%eax
  80418f:	05 60 62 94 00       	add    $0x946260,%eax
  804194:	8b 10                	mov    (%eax),%edx
  804196:	8b 45 c0             	mov    -0x40(%ebp),%eax
  804199:	89 50 02             	mov    %edx,0x2(%eax)
  80419c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80419f:	8b 40 02             	mov    0x2(%eax),%eax
  8041a2:	85 c0                	test   %eax,%eax
  8041a4:	74 16                	je     8041bc <alloc_block+0x2f7>
  8041a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041a9:	48                   	dec    %eax
  8041aa:	c1 e0 04             	shl    $0x4,%eax
  8041ad:	05 60 62 94 00       	add    $0x946260,%eax
  8041b2:	8b 00                	mov    (%eax),%eax
  8041b4:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8041b7:	89 50 06             	mov    %edx,0x6(%eax)
  8041ba:	eb 12                	jmp    8041ce <alloc_block+0x309>
  8041bc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041bf:	48                   	dec    %eax
  8041c0:	c1 e0 04             	shl    $0x4,%eax
  8041c3:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8041c9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041cc:	89 02                	mov    %eax,(%edx)
  8041ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041d1:	48                   	dec    %eax
  8041d2:	c1 e0 04             	shl    $0x4,%eax
  8041d5:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8041db:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041de:	89 02                	mov    %eax,(%edx)
  8041e0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8041e3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041ed:	48                   	dec    %eax
  8041ee:	89 c2                	mov    %eax,%edx
  8041f0:	c1 e2 04             	shl    $0x4,%edx
  8041f3:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  8041f9:	8b 12                	mov    (%edx),%edx
  8041fb:	42                   	inc    %edx
  8041fc:	c1 e0 04             	shl    $0x4,%eax
  8041ff:	05 6c 62 94 00       	add    $0x94626c,%eax
  804204:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  804206:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80420a:	75 14                	jne    804220 <alloc_block+0x35b>
  80420c:	83 ec 04             	sub    $0x4,%esp
  80420f:	68 c8 5b 80 00       	push   $0x805bc8
  804214:	6a 6a                	push   $0x6a
  804216:	68 eb 5b 80 00       	push   $0x805beb
  80421b:	e8 ec dc ff ff       	call   801f0c <_panic>
  804220:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804223:	48                   	dec    %eax
  804224:	c1 e0 04             	shl    $0x4,%eax
  804227:	05 60 62 94 00       	add    $0x946260,%eax
  80422c:	8b 10                	mov    (%eax),%edx
  80422e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804231:	89 50 02             	mov    %edx,0x2(%eax)
  804234:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804237:	8b 40 02             	mov    0x2(%eax),%eax
  80423a:	85 c0                	test   %eax,%eax
  80423c:	74 16                	je     804254 <alloc_block+0x38f>
  80423e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804241:	48                   	dec    %eax
  804242:	c1 e0 04             	shl    $0x4,%eax
  804245:	05 60 62 94 00       	add    $0x946260,%eax
  80424a:	8b 00                	mov    (%eax),%eax
  80424c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80424f:	89 50 06             	mov    %edx,0x6(%eax)
  804252:	eb 12                	jmp    804266 <alloc_block+0x3a1>
  804254:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804257:	48                   	dec    %eax
  804258:	c1 e0 04             	shl    $0x4,%eax
  80425b:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804261:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804264:	89 02                	mov    %eax,(%edx)
  804266:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804269:	48                   	dec    %eax
  80426a:	c1 e0 04             	shl    $0x4,%eax
  80426d:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804273:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804276:	89 02                	mov    %eax,(%edx)
  804278:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80427b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804282:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804285:	48                   	dec    %eax
  804286:	89 c2                	mov    %eax,%edx
  804288:	c1 e2 04             	shl    $0x4,%edx
  80428b:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804291:	8b 12                	mov    (%edx),%edx
  804293:	42                   	inc    %edx
  804294:	c1 e0 04             	shl    $0x4,%eax
  804297:	05 6c 62 94 00       	add    $0x94626c,%eax
  80429c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80429e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8042a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8042a4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8042a7:	0f 87 c5 fd ff ff    	ja     804072 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8042ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042b0:	c1 e0 04             	shl    $0x4,%eax
  8042b3:	05 60 62 94 00       	add    $0x946260,%eax
  8042b8:	8b 00                	mov    (%eax),%eax
  8042ba:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8042bd:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8042c1:	75 14                	jne    8042d7 <alloc_block+0x412>
  8042c3:	83 ec 04             	sub    $0x4,%esp
  8042c6:	68 03 5c 80 00       	push   $0x805c03
  8042cb:	6a 6e                	push   $0x6e
  8042cd:	68 eb 5b 80 00       	push   $0x805beb
  8042d2:	e8 35 dc ff ff       	call   801f0c <_panic>
  8042d7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042da:	8b 40 02             	mov    0x2(%eax),%eax
  8042dd:	85 c0                	test   %eax,%eax
  8042df:	74 11                	je     8042f2 <alloc_block+0x42d>
  8042e1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042e4:	8b 40 02             	mov    0x2(%eax),%eax
  8042e7:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8042ea:	8b 52 06             	mov    0x6(%edx),%edx
  8042ed:	89 50 06             	mov    %edx,0x6(%eax)
  8042f0:	eb 14                	jmp    804306 <alloc_block+0x441>
  8042f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8042f5:	8b 40 06             	mov    0x6(%eax),%eax
  8042f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8042fb:	c1 e2 04             	shl    $0x4,%edx
  8042fe:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804304:	89 02                	mov    %eax,(%edx)
  804306:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804309:	8b 40 06             	mov    0x6(%eax),%eax
  80430c:	85 c0                	test   %eax,%eax
  80430e:	74 11                	je     804321 <alloc_block+0x45c>
  804310:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804313:	8b 40 06             	mov    0x6(%eax),%eax
  804316:	8b 55 bc             	mov    -0x44(%ebp),%edx
  804319:	8b 52 02             	mov    0x2(%edx),%edx
  80431c:	89 50 02             	mov    %edx,0x2(%eax)
  80431f:	eb 14                	jmp    804335 <alloc_block+0x470>
  804321:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804324:	8b 40 02             	mov    0x2(%eax),%eax
  804327:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80432a:	c1 e2 04             	shl    $0x4,%edx
  80432d:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804333:	89 02                	mov    %eax,(%edx)
  804335:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804338:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80433f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804342:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804349:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80434c:	c1 e0 04             	shl    $0x4,%eax
  80434f:	05 6c 62 94 00       	add    $0x94626c,%eax
  804354:	8b 00                	mov    (%eax),%eax
  804356:	8d 50 ff             	lea    -0x1(%eax),%edx
  804359:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80435c:	c1 e0 04             	shl    $0x4,%eax
  80435f:	05 6c 62 94 00       	add    $0x94626c,%eax
  804364:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  804366:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804369:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80436d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  804370:	83 c0 0a             	add    $0xa,%eax
  804373:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  804376:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  804379:	c9                   	leave  
  80437a:	c3                   	ret    

0080437b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80437b:	55                   	push   %ebp
  80437c:	89 e5                	mov    %esp,%ebp
  80437e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  804381:	8b 45 08             	mov    0x8(%ebp),%eax
  804384:	83 e8 0a             	sub    $0xa,%eax
  804387:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80438a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80438d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  804390:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804393:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  804397:	e9 1a 01 00 00       	jmp    8044b6 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80439c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80439f:	83 c0 0a             	add    $0xa,%eax
  8043a2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8043a5:	ff 75 ec             	pushl  -0x14(%ebp)
  8043a8:	e8 e8 fa ff ff       	call   803e95 <get_block_size>
  8043ad:	83 c4 04             	add    $0x4,%esp
  8043b0:	33 45 f4             	xor    -0xc(%ebp),%eax
  8043b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8043b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043b9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8043bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043bf:	8a 40 01             	mov    0x1(%eax),%al
  8043c2:	3c 01                	cmp    $0x1,%al
  8043c4:	0f 85 f9 00 00 00    	jne    8044c3 <free_block+0x148>
  8043ca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8043cd:	8a 10                	mov    (%eax),%dl
  8043cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043d2:	8a 00                	mov    (%eax),%al
  8043d4:	38 c2                	cmp    %al,%dl
  8043d6:	0f 85 e7 00 00 00    	jne    8044c3 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8043dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043df:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8043e2:	73 06                	jae    8043ea <free_block+0x6f>
  8043e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8043e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8043ea:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8043ee:	75 17                	jne    804407 <free_block+0x8c>
  8043f0:	83 ec 04             	sub    $0x4,%esp
  8043f3:	68 03 5c 80 00       	push   $0x805c03
  8043f8:	68 83 00 00 00       	push   $0x83
  8043fd:	68 eb 5b 80 00       	push   $0x805beb
  804402:	e8 05 db ff ff       	call   801f0c <_panic>
  804407:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80440a:	8b 40 02             	mov    0x2(%eax),%eax
  80440d:	85 c0                	test   %eax,%eax
  80440f:	74 11                	je     804422 <free_block+0xa7>
  804411:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804414:	8b 40 02             	mov    0x2(%eax),%eax
  804417:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80441a:	8b 52 06             	mov    0x6(%edx),%edx
  80441d:	89 50 06             	mov    %edx,0x6(%eax)
  804420:	eb 19                	jmp    80443b <free_block+0xc0>
  804422:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804425:	8a 00                	mov    (%eax),%al
  804427:	0f b6 d0             	movzbl %al,%edx
  80442a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80442d:	8b 40 06             	mov    0x6(%eax),%eax
  804430:	c1 e2 04             	shl    $0x4,%edx
  804433:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804439:	89 02                	mov    %eax,(%edx)
  80443b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80443e:	8b 40 06             	mov    0x6(%eax),%eax
  804441:	85 c0                	test   %eax,%eax
  804443:	74 11                	je     804456 <free_block+0xdb>
  804445:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804448:	8b 40 06             	mov    0x6(%eax),%eax
  80444b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80444e:	8b 52 02             	mov    0x2(%edx),%edx
  804451:	89 50 02             	mov    %edx,0x2(%eax)
  804454:	eb 19                	jmp    80446f <free_block+0xf4>
  804456:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804459:	8a 00                	mov    (%eax),%al
  80445b:	0f b6 d0             	movzbl %al,%edx
  80445e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804461:	8b 40 02             	mov    0x2(%eax),%eax
  804464:	c1 e2 04             	shl    $0x4,%edx
  804467:	81 c2 60 62 94 00    	add    $0x946260,%edx
  80446d:	89 02                	mov    %eax,(%edx)
  80446f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804472:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804479:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80447c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804483:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804486:	8a 00                	mov    (%eax),%al
  804488:	0f b6 c0             	movzbl %al,%eax
  80448b:	89 c2                	mov    %eax,%edx
  80448d:	c1 e2 04             	shl    $0x4,%edx
  804490:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  804496:	8b 12                	mov    (%edx),%edx
  804498:	4a                   	dec    %edx
  804499:	c1 e0 04             	shl    $0x4,%eax
  80449c:	05 6c 62 94 00       	add    $0x94626c,%eax
  8044a1:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8044a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8044a9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8044ac:	8a 00                	mov    (%eax),%al
  8044ae:	8d 50 01             	lea    0x1(%eax),%edx
  8044b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044b4:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8044b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044b9:	8a 00                	mov    (%eax),%al
  8044bb:	3c 0b                	cmp    $0xb,%al
  8044bd:	0f 86 d9 fe ff ff    	jbe    80439c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8044c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044c6:	8a 00                	mov    (%eax),%al
  8044c8:	3c 0b                	cmp    $0xb,%al
  8044ca:	76 1c                	jbe    8044e8 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8044cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044cf:	83 c0 0a             	add    $0xa,%eax
  8044d2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8044d5:	83 ec 0c             	sub    $0xc,%esp
  8044d8:	ff 75 e0             	pushl  -0x20(%ebp)
  8044db:	e8 b9 ed ff ff       	call   803299 <delete_buddy_space>
  8044e0:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8044e3:	e9 af 00 00 00       	jmp    804597 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8044e8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8044ec:	75 17                	jne    804505 <free_block+0x18a>
  8044ee:	83 ec 04             	sub    $0x4,%esp
  8044f1:	68 c8 5b 80 00       	push   $0x805bc8
  8044f6:	68 8d 00 00 00       	push   $0x8d
  8044fb:	68 eb 5b 80 00       	push   $0x805beb
  804500:	e8 07 da ff ff       	call   801f0c <_panic>
  804505:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804508:	8a 00                	mov    (%eax),%al
  80450a:	0f b6 c0             	movzbl %al,%eax
  80450d:	c1 e0 04             	shl    $0x4,%eax
  804510:	05 60 62 94 00       	add    $0x946260,%eax
  804515:	8b 10                	mov    (%eax),%edx
  804517:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80451a:	89 50 02             	mov    %edx,0x2(%eax)
  80451d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804520:	8b 40 02             	mov    0x2(%eax),%eax
  804523:	85 c0                	test   %eax,%eax
  804525:	74 1a                	je     804541 <free_block+0x1c6>
  804527:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80452a:	8a 00                	mov    (%eax),%al
  80452c:	0f b6 c0             	movzbl %al,%eax
  80452f:	c1 e0 04             	shl    $0x4,%eax
  804532:	05 60 62 94 00       	add    $0x946260,%eax
  804537:	8b 00                	mov    (%eax),%eax
  804539:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80453c:	89 50 06             	mov    %edx,0x6(%eax)
  80453f:	eb 16                	jmp    804557 <free_block+0x1dc>
  804541:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804544:	8a 00                	mov    (%eax),%al
  804546:	0f b6 c0             	movzbl %al,%eax
  804549:	c1 e0 04             	shl    $0x4,%eax
  80454c:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804552:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804555:	89 02                	mov    %eax,(%edx)
  804557:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80455a:	8a 00                	mov    (%eax),%al
  80455c:	0f b6 c0             	movzbl %al,%eax
  80455f:	c1 e0 04             	shl    $0x4,%eax
  804562:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804568:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80456b:	89 02                	mov    %eax,(%edx)
  80456d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804570:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804577:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80457a:	8a 00                	mov    (%eax),%al
  80457c:	0f b6 c0             	movzbl %al,%eax
  80457f:	89 c2                	mov    %eax,%edx
  804581:	c1 e2 04             	shl    $0x4,%edx
  804584:	81 c2 6c 62 94 00    	add    $0x94626c,%edx
  80458a:	8b 12                	mov    (%edx),%edx
  80458c:	42                   	inc    %edx
  80458d:	c1 e0 04             	shl    $0x4,%eax
  804590:	05 6c 62 94 00       	add    $0x94626c,%eax
  804595:	89 10                	mov    %edx,(%eax)
}
  804597:	90                   	nop
  804598:	c9                   	leave  
  804599:	c3                   	ret    

0080459a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80459a:	55                   	push   %ebp
  80459b:	89 e5                	mov    %esp,%ebp
  80459d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8045a0:	83 ec 04             	sub    $0x4,%esp
  8045a3:	68 24 5c 80 00       	push   $0x805c24
  8045a8:	68 9c 00 00 00       	push   $0x9c
  8045ad:	68 eb 5b 80 00       	push   $0x805beb
  8045b2:	e8 55 d9 ff ff       	call   801f0c <_panic>
  8045b7:	90                   	nop

008045b8 <__udivdi3>:
  8045b8:	55                   	push   %ebp
  8045b9:	57                   	push   %edi
  8045ba:	56                   	push   %esi
  8045bb:	53                   	push   %ebx
  8045bc:	83 ec 1c             	sub    $0x1c,%esp
  8045bf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8045c3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8045c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8045cb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8045cf:	89 ca                	mov    %ecx,%edx
  8045d1:	89 f8                	mov    %edi,%eax
  8045d3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8045d7:	85 f6                	test   %esi,%esi
  8045d9:	75 2d                	jne    804608 <__udivdi3+0x50>
  8045db:	39 cf                	cmp    %ecx,%edi
  8045dd:	77 65                	ja     804644 <__udivdi3+0x8c>
  8045df:	89 fd                	mov    %edi,%ebp
  8045e1:	85 ff                	test   %edi,%edi
  8045e3:	75 0b                	jne    8045f0 <__udivdi3+0x38>
  8045e5:	b8 01 00 00 00       	mov    $0x1,%eax
  8045ea:	31 d2                	xor    %edx,%edx
  8045ec:	f7 f7                	div    %edi
  8045ee:	89 c5                	mov    %eax,%ebp
  8045f0:	31 d2                	xor    %edx,%edx
  8045f2:	89 c8                	mov    %ecx,%eax
  8045f4:	f7 f5                	div    %ebp
  8045f6:	89 c1                	mov    %eax,%ecx
  8045f8:	89 d8                	mov    %ebx,%eax
  8045fa:	f7 f5                	div    %ebp
  8045fc:	89 cf                	mov    %ecx,%edi
  8045fe:	89 fa                	mov    %edi,%edx
  804600:	83 c4 1c             	add    $0x1c,%esp
  804603:	5b                   	pop    %ebx
  804604:	5e                   	pop    %esi
  804605:	5f                   	pop    %edi
  804606:	5d                   	pop    %ebp
  804607:	c3                   	ret    
  804608:	39 ce                	cmp    %ecx,%esi
  80460a:	77 28                	ja     804634 <__udivdi3+0x7c>
  80460c:	0f bd fe             	bsr    %esi,%edi
  80460f:	83 f7 1f             	xor    $0x1f,%edi
  804612:	75 40                	jne    804654 <__udivdi3+0x9c>
  804614:	39 ce                	cmp    %ecx,%esi
  804616:	72 0a                	jb     804622 <__udivdi3+0x6a>
  804618:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80461c:	0f 87 9e 00 00 00    	ja     8046c0 <__udivdi3+0x108>
  804622:	b8 01 00 00 00       	mov    $0x1,%eax
  804627:	89 fa                	mov    %edi,%edx
  804629:	83 c4 1c             	add    $0x1c,%esp
  80462c:	5b                   	pop    %ebx
  80462d:	5e                   	pop    %esi
  80462e:	5f                   	pop    %edi
  80462f:	5d                   	pop    %ebp
  804630:	c3                   	ret    
  804631:	8d 76 00             	lea    0x0(%esi),%esi
  804634:	31 ff                	xor    %edi,%edi
  804636:	31 c0                	xor    %eax,%eax
  804638:	89 fa                	mov    %edi,%edx
  80463a:	83 c4 1c             	add    $0x1c,%esp
  80463d:	5b                   	pop    %ebx
  80463e:	5e                   	pop    %esi
  80463f:	5f                   	pop    %edi
  804640:	5d                   	pop    %ebp
  804641:	c3                   	ret    
  804642:	66 90                	xchg   %ax,%ax
  804644:	89 d8                	mov    %ebx,%eax
  804646:	f7 f7                	div    %edi
  804648:	31 ff                	xor    %edi,%edi
  80464a:	89 fa                	mov    %edi,%edx
  80464c:	83 c4 1c             	add    $0x1c,%esp
  80464f:	5b                   	pop    %ebx
  804650:	5e                   	pop    %esi
  804651:	5f                   	pop    %edi
  804652:	5d                   	pop    %ebp
  804653:	c3                   	ret    
  804654:	bd 20 00 00 00       	mov    $0x20,%ebp
  804659:	89 eb                	mov    %ebp,%ebx
  80465b:	29 fb                	sub    %edi,%ebx
  80465d:	89 f9                	mov    %edi,%ecx
  80465f:	d3 e6                	shl    %cl,%esi
  804661:	89 c5                	mov    %eax,%ebp
  804663:	88 d9                	mov    %bl,%cl
  804665:	d3 ed                	shr    %cl,%ebp
  804667:	89 e9                	mov    %ebp,%ecx
  804669:	09 f1                	or     %esi,%ecx
  80466b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80466f:	89 f9                	mov    %edi,%ecx
  804671:	d3 e0                	shl    %cl,%eax
  804673:	89 c5                	mov    %eax,%ebp
  804675:	89 d6                	mov    %edx,%esi
  804677:	88 d9                	mov    %bl,%cl
  804679:	d3 ee                	shr    %cl,%esi
  80467b:	89 f9                	mov    %edi,%ecx
  80467d:	d3 e2                	shl    %cl,%edx
  80467f:	8b 44 24 08          	mov    0x8(%esp),%eax
  804683:	88 d9                	mov    %bl,%cl
  804685:	d3 e8                	shr    %cl,%eax
  804687:	09 c2                	or     %eax,%edx
  804689:	89 d0                	mov    %edx,%eax
  80468b:	89 f2                	mov    %esi,%edx
  80468d:	f7 74 24 0c          	divl   0xc(%esp)
  804691:	89 d6                	mov    %edx,%esi
  804693:	89 c3                	mov    %eax,%ebx
  804695:	f7 e5                	mul    %ebp
  804697:	39 d6                	cmp    %edx,%esi
  804699:	72 19                	jb     8046b4 <__udivdi3+0xfc>
  80469b:	74 0b                	je     8046a8 <__udivdi3+0xf0>
  80469d:	89 d8                	mov    %ebx,%eax
  80469f:	31 ff                	xor    %edi,%edi
  8046a1:	e9 58 ff ff ff       	jmp    8045fe <__udivdi3+0x46>
  8046a6:	66 90                	xchg   %ax,%ax
  8046a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8046ac:	89 f9                	mov    %edi,%ecx
  8046ae:	d3 e2                	shl    %cl,%edx
  8046b0:	39 c2                	cmp    %eax,%edx
  8046b2:	73 e9                	jae    80469d <__udivdi3+0xe5>
  8046b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8046b7:	31 ff                	xor    %edi,%edi
  8046b9:	e9 40 ff ff ff       	jmp    8045fe <__udivdi3+0x46>
  8046be:	66 90                	xchg   %ax,%ax
  8046c0:	31 c0                	xor    %eax,%eax
  8046c2:	e9 37 ff ff ff       	jmp    8045fe <__udivdi3+0x46>
  8046c7:	90                   	nop

008046c8 <__umoddi3>:
  8046c8:	55                   	push   %ebp
  8046c9:	57                   	push   %edi
  8046ca:	56                   	push   %esi
  8046cb:	53                   	push   %ebx
  8046cc:	83 ec 1c             	sub    $0x1c,%esp
  8046cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8046d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8046d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8046db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8046df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8046e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8046e7:	89 f3                	mov    %esi,%ebx
  8046e9:	89 fa                	mov    %edi,%edx
  8046eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8046ef:	89 34 24             	mov    %esi,(%esp)
  8046f2:	85 c0                	test   %eax,%eax
  8046f4:	75 1a                	jne    804710 <__umoddi3+0x48>
  8046f6:	39 f7                	cmp    %esi,%edi
  8046f8:	0f 86 a2 00 00 00    	jbe    8047a0 <__umoddi3+0xd8>
  8046fe:	89 c8                	mov    %ecx,%eax
  804700:	89 f2                	mov    %esi,%edx
  804702:	f7 f7                	div    %edi
  804704:	89 d0                	mov    %edx,%eax
  804706:	31 d2                	xor    %edx,%edx
  804708:	83 c4 1c             	add    $0x1c,%esp
  80470b:	5b                   	pop    %ebx
  80470c:	5e                   	pop    %esi
  80470d:	5f                   	pop    %edi
  80470e:	5d                   	pop    %ebp
  80470f:	c3                   	ret    
  804710:	39 f0                	cmp    %esi,%eax
  804712:	0f 87 ac 00 00 00    	ja     8047c4 <__umoddi3+0xfc>
  804718:	0f bd e8             	bsr    %eax,%ebp
  80471b:	83 f5 1f             	xor    $0x1f,%ebp
  80471e:	0f 84 ac 00 00 00    	je     8047d0 <__umoddi3+0x108>
  804724:	bf 20 00 00 00       	mov    $0x20,%edi
  804729:	29 ef                	sub    %ebp,%edi
  80472b:	89 fe                	mov    %edi,%esi
  80472d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804731:	89 e9                	mov    %ebp,%ecx
  804733:	d3 e0                	shl    %cl,%eax
  804735:	89 d7                	mov    %edx,%edi
  804737:	89 f1                	mov    %esi,%ecx
  804739:	d3 ef                	shr    %cl,%edi
  80473b:	09 c7                	or     %eax,%edi
  80473d:	89 e9                	mov    %ebp,%ecx
  80473f:	d3 e2                	shl    %cl,%edx
  804741:	89 14 24             	mov    %edx,(%esp)
  804744:	89 d8                	mov    %ebx,%eax
  804746:	d3 e0                	shl    %cl,%eax
  804748:	89 c2                	mov    %eax,%edx
  80474a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80474e:	d3 e0                	shl    %cl,%eax
  804750:	89 44 24 04          	mov    %eax,0x4(%esp)
  804754:	8b 44 24 08          	mov    0x8(%esp),%eax
  804758:	89 f1                	mov    %esi,%ecx
  80475a:	d3 e8                	shr    %cl,%eax
  80475c:	09 d0                	or     %edx,%eax
  80475e:	d3 eb                	shr    %cl,%ebx
  804760:	89 da                	mov    %ebx,%edx
  804762:	f7 f7                	div    %edi
  804764:	89 d3                	mov    %edx,%ebx
  804766:	f7 24 24             	mull   (%esp)
  804769:	89 c6                	mov    %eax,%esi
  80476b:	89 d1                	mov    %edx,%ecx
  80476d:	39 d3                	cmp    %edx,%ebx
  80476f:	0f 82 87 00 00 00    	jb     8047fc <__umoddi3+0x134>
  804775:	0f 84 91 00 00 00    	je     80480c <__umoddi3+0x144>
  80477b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80477f:	29 f2                	sub    %esi,%edx
  804781:	19 cb                	sbb    %ecx,%ebx
  804783:	89 d8                	mov    %ebx,%eax
  804785:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804789:	d3 e0                	shl    %cl,%eax
  80478b:	89 e9                	mov    %ebp,%ecx
  80478d:	d3 ea                	shr    %cl,%edx
  80478f:	09 d0                	or     %edx,%eax
  804791:	89 e9                	mov    %ebp,%ecx
  804793:	d3 eb                	shr    %cl,%ebx
  804795:	89 da                	mov    %ebx,%edx
  804797:	83 c4 1c             	add    $0x1c,%esp
  80479a:	5b                   	pop    %ebx
  80479b:	5e                   	pop    %esi
  80479c:	5f                   	pop    %edi
  80479d:	5d                   	pop    %ebp
  80479e:	c3                   	ret    
  80479f:	90                   	nop
  8047a0:	89 fd                	mov    %edi,%ebp
  8047a2:	85 ff                	test   %edi,%edi
  8047a4:	75 0b                	jne    8047b1 <__umoddi3+0xe9>
  8047a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8047ab:	31 d2                	xor    %edx,%edx
  8047ad:	f7 f7                	div    %edi
  8047af:	89 c5                	mov    %eax,%ebp
  8047b1:	89 f0                	mov    %esi,%eax
  8047b3:	31 d2                	xor    %edx,%edx
  8047b5:	f7 f5                	div    %ebp
  8047b7:	89 c8                	mov    %ecx,%eax
  8047b9:	f7 f5                	div    %ebp
  8047bb:	89 d0                	mov    %edx,%eax
  8047bd:	e9 44 ff ff ff       	jmp    804706 <__umoddi3+0x3e>
  8047c2:	66 90                	xchg   %ax,%ax
  8047c4:	89 c8                	mov    %ecx,%eax
  8047c6:	89 f2                	mov    %esi,%edx
  8047c8:	83 c4 1c             	add    $0x1c,%esp
  8047cb:	5b                   	pop    %ebx
  8047cc:	5e                   	pop    %esi
  8047cd:	5f                   	pop    %edi
  8047ce:	5d                   	pop    %ebp
  8047cf:	c3                   	ret    
  8047d0:	3b 04 24             	cmp    (%esp),%eax
  8047d3:	72 06                	jb     8047db <__umoddi3+0x113>
  8047d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8047d9:	77 0f                	ja     8047ea <__umoddi3+0x122>
  8047db:	89 f2                	mov    %esi,%edx
  8047dd:	29 f9                	sub    %edi,%ecx
  8047df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8047e3:	89 14 24             	mov    %edx,(%esp)
  8047e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8047ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8047ee:	8b 14 24             	mov    (%esp),%edx
  8047f1:	83 c4 1c             	add    $0x1c,%esp
  8047f4:	5b                   	pop    %ebx
  8047f5:	5e                   	pop    %esi
  8047f6:	5f                   	pop    %edi
  8047f7:	5d                   	pop    %ebp
  8047f8:	c3                   	ret    
  8047f9:	8d 76 00             	lea    0x0(%esi),%esi
  8047fc:	2b 04 24             	sub    (%esp),%eax
  8047ff:	19 fa                	sbb    %edi,%edx
  804801:	89 d1                	mov    %edx,%ecx
  804803:	89 c6                	mov    %eax,%esi
  804805:	e9 71 ff ff ff       	jmp    80477b <__umoddi3+0xb3>
  80480a:	66 90                	xchg   %ax,%ax
  80480c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804810:	72 ea                	jb     8047fc <__umoddi3+0x134>
  804812:	89 d9                	mov    %ebx,%ecx
  804814:	e9 62 ff ff ff       	jmp    80477b <__umoddi3+0xb3>
